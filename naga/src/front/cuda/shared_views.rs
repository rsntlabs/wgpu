//! Heterogeneous dynamic shared memory views.
//!
//! CUDA allows several `extern __shared__` arrays of different element types
//! to alias one dynamic shared allocation. Naga IR has no aliasing globals, so
//! this pass rewrites the typed per-view workgroup globals of a module into a
//! single `array<u32>` backing global: view indices are unchanged for 32-bit
//! scalar elements, loads are wrapped in a bitcast to the element type, and
//! stores bitcast the value back to `u32`.

use alloc::vec::Vec;

use crate::arena::Handle;
use crate::{
    ArraySize, Expression, FastHashMap, FastHashSet, Function, GlobalVariable, Module, Scalar,
    Statement, Type, TypeInner,
};
use core::num::NonZeroU32;

use super::cleanup;

/// A dynamic shared global that aliases the shared backing allocation.
pub(super) struct SharedView {
    pub(super) global: Handle<GlobalVariable>,
    /// The view's element type; always a 32-bit scalar (`i32`, `u32`, `f32`).
    pub(super) element: Handle<Type>,
}

/// Rewrite all `views` to share one `array<u32>` workgroup backing global.
pub(super) fn convert_views(
    module: &mut Module,
    views: &[SharedView],
    byte_count: u32,
) -> Result<(), crate::Span> {
    if views.is_empty() {
        return Ok(());
    }
    let count = byte_count.div_ceil(4).max(1);
    let u32_ty = module.types.insert(
        Type {
            name: None,
            inner: TypeInner::Scalar(Scalar::U32),
        },
        crate::Span::UNDEFINED,
    );
    let backing_ty = module.types.insert(
        Type {
            name: None,
            inner: TypeInner::Array {
                base: u32_ty,
                size: ArraySize::Constant(NonZeroU32::new(count).unwrap()),
                stride: 4,
            },
        },
        crate::Span::UNDEFINED,
    );
    let backing = module.global_variables.append(
        GlobalVariable {
            name: None,
            space: crate::AddressSpace::WorkGroup,
            binding: None,
            ty: backing_ty,
            init: None,
            memory_decorations: Default::default(),
        },
        crate::Span::UNDEFINED,
    );

    // Globals to convert, and which of their element types are already `u32`.
    let mut element_of: FastHashMap<Handle<GlobalVariable>, Handle<Type>> = FastHashMap::default();
    let mut u32_elements: FastHashSet<Handle<Type>> = FastHashSet::default();
    for view in views {
        if module.types[view.element].inner == TypeInner::Scalar(Scalar::U32) {
            u32_elements.insert(view.element);
        }
        element_of.insert(view.global, view.element);
    }

    let mut functions: Vec<&mut Function> = module
        .functions
        .iter_mut()
        .map(|(_, function)| function)
        .collect();
    for entry_point in module.entry_points.iter_mut() {
        functions.push(&mut entry_point.function);
    }
    for function in functions {
        convert_function(function, &element_of, &u32_elements, backing, u32_ty)?;
    }

    // Drop the converted typed view globals; expressions already reference the
    // backing global, so keep it (and everything else) and remap all handles.
    let old_globals = core::mem::take(&mut module.global_variables);
    let mut global_remap: FastHashMap<Handle<GlobalVariable>, Handle<GlobalVariable>> =
        FastHashMap::default();
    for (handle, global) in old_globals.iter() {
        if !element_of.contains_key(&handle) {
            let span = old_globals.get_span(handle);
            let new_handle = module.global_variables.append(global.clone(), span);
            global_remap.insert(handle, new_handle);
        }
    }
    debug_assert!(global_remap.contains_key(&backing));
    if global_remap.len() != old_globals.len() {
        for (_, expression) in module.global_expressions.iter_mut() {
            if let Expression::GlobalVariable(global) = *expression {
                if let Some(&new_global) = global_remap.get(&global) {
                    *expression = Expression::GlobalVariable(new_global);
                }
            }
        }
        let mut functions: Vec<&mut Function> = module
            .functions
            .iter_mut()
            .map(|(_, function)| function)
            .collect();
        for entry_point in module.entry_points.iter_mut() {
            functions.push(&mut entry_point.function);
        }
        for function in functions {
            for (_, expression) in function.expressions.iter_mut() {
                if let Expression::GlobalVariable(global) = *expression {
                    if let Some(&new_global) = global_remap.get(&global) {
                        *expression = Expression::GlobalVariable(new_global);
                    }
                }
            }
        }
    }
    Ok(())
}

/// The element type of the dynamic shared view rooted at `pointer`, if any.
/// `root_element` maps a rewritten root expression (now `GlobalVariable(backing)`)
/// to the view's element type.
fn view_element(
    expressions: &crate::Arena<Expression>,
    root_element: &FastHashMap<Handle<Expression>, Handle<Type>>,
    mut pointer: Handle<Expression>,
) -> Option<Handle<Type>> {
    loop {
        match expressions[pointer] {
            Expression::Access { base, .. } | Expression::AccessIndex { base, .. } => {
                pointer = base
            }
            _ => return root_element.get(&pointer).copied(),
        }
    }
}

fn convert_function(
    function: &mut Function,
    element_of: &FastHashMap<Handle<GlobalVariable>, Handle<Type>>,
    u32_elements: &FastHashSet<Handle<Type>>,
    backing: Handle<GlobalVariable>,
    u32_ty: Handle<Type>,
) -> Result<(), crate::Span> {
    // Re-point view roots at the backing global, remembering each root's
    // element type.
    let mut root_element: FastHashMap<Handle<Expression>, Handle<Type>> = FastHashMap::default();
    for (handle, expression) in function.expressions.iter_mut() {
        if let Expression::GlobalVariable(global) = *expression {
            if let Some(&element) = element_of.get(&global) {
                *expression = Expression::GlobalVariable(backing);
                root_element.insert(handle, element);
            }
        }
    }
    if root_element.is_empty() {
        return Ok(());
    }

    // Compute the live expression set: everything reachable from statements,
    // including `Emit` ranges.
    let mut live: Vec<bool> = alloc::vec![false; function.expressions.len()];
    {
        let mut stack: Vec<Handle<Expression>> = Vec::new();
        let mut path = Vec::new();
        cleanup::walk_statements(&function.body, &mut path, &mut |_, _, statement| {
            cleanup::statement_expressions(statement, &mut stack);
            true
        });
        let mut children = Vec::new();
        while let Some(handle) = stack.pop() {
            if live[handle.index()] {
                continue;
            }
            live[handle.index()] = true;
            children.clear();
            cleanup::expression_children(&function.expressions[handle], &mut children);
            stack.extend(children.iter().copied());
        }
    }

    // Rebuild the expression arena in order, wrapping view loads in bitcasts.
    let old_expressions = core::mem::take(&mut function.expressions);
    let mut remap: FastHashMap<Handle<Expression>, Handle<Expression>> = FastHashMap::default();
    let mut new_root_element: FastHashMap<Handle<Expression>, Handle<Type>> =
        FastHashMap::default();
    let mut new_handles: Vec<Handle<Expression>> = Vec::new();
    for (old_handle, expression) in old_expressions.iter() {
        if !live[old_handle.index()] {
            continue;
        }
        let span = old_expressions.get_span(old_handle);
        let mut expression = expression.clone();
        cleanup::map_expression_children(&mut expression, &|child| {
            remap.get(&child).copied().unwrap_or(child)
        });
        let new_handle = function.expressions.append(expression, span);
        remap.insert(old_handle, new_handle);
        if let Some(&element) = root_element.get(&old_handle) {
            new_root_element.insert(new_handle, element);
        }
        // A load of a non-`u32` view becomes a bitcast of the rebuilt load.
        if let Expression::Load { pointer } = function.expressions[new_handle] {
            if let Some(element) = view_element(&function.expressions, &root_element, pointer) {
                if !u32_elements.contains(&element) {
                    let bitcast = function.expressions.append(
                        Expression::Bitcast {
                            expr: new_handle,
                            ty: element,
                        },
                        span,
                    );
                    new_handles.push(bitcast);
                    remap.insert(old_handle, bitcast);
                }
            }
        }
    }

    // Rebuild the body, remapping expression handles and `Emit` ranges.
    rebuild_block(
        &mut function.body,
        &mut function.expressions,
        &remap,
        &new_root_element,
        u32_elements,
        u32_ty,
        &mut new_handles,
    )?;

    // Emit every newly appended expression before its first use.
    emit_new_expressions(function, &new_handles);
    Ok(())
}

/// Rebuild a block's statements with remapped handles, converting stores to
/// `u32` views and splitting `Emit` ranges over remapped handles.
fn rebuild_block(
    block: &mut crate::Block,
    expressions: &mut crate::Arena<Expression>,
    remap: &FastHashMap<Handle<Expression>, Handle<Expression>>,
    root_element: &FastHashMap<Handle<Expression>, Handle<Type>>,
    u32_elements: &FastHashSet<Handle<Type>>,
    u32_ty: Handle<Type>,
    new_handles: &mut Vec<Handle<Expression>>,
) -> Result<(), crate::Span> {
    let map = |handle: Handle<Expression>| remap.get(&handle).copied().unwrap_or(handle);
    let old = core::mem::take(block);
    let mut rebuilt: Vec<Statement> = Vec::with_capacity(old.len());
    for (mut statement, _) in old.span_into_iter() {
        match statement {
            Statement::Emit(range) => {
                // Split the range over remapped handles into contiguous runs.
                let mut runs: Vec<(Handle<Expression>, Handle<Expression>)> = Vec::new();
                for old in range.clone() {
                    let Some(&new) = remap.get(&old) else {
                        continue;
                    };
                    let extend =
                        matches!(runs.last(), Some((_, last)) if last.index() + 1 == new.index());
                    if extend {
                        runs.last_mut().unwrap().1 = new;
                    } else {
                        runs.push((new, new));
                    }
                }
                for (first, last) in runs {
                    rebuilt.push(Statement::Emit(crate::arena::Range::new_from_bounds(
                        first, last,
                    )));
                }
            }
            Statement::Store { pointer, value } => {
                let pointer = map(pointer);
                let mut value = map(value);
                if let Some(element) = view_element(expressions, root_element, pointer) {
                    if !u32_elements.contains(&element) {
                        let span = expressions.get_span(value);
                        let bitcast = expressions.append(
                            Expression::Bitcast {
                                expr: value,
                                ty: u32_ty,
                            },
                            span,
                        );
                        new_handles.push(bitcast);
                        value = bitcast;
                    }
                }
                rebuilt.push(Statement::Store { pointer, value });
            }
            Statement::Atomic { .. } | Statement::WorkGroupUniformLoad { .. } => {
                if let Statement::Atomic { pointer, .. }
                | Statement::WorkGroupUniformLoad { pointer, .. } = statement
                {
                    if view_element(expressions, root_element, map(pointer)).is_some() {
                        return Err(expressions.get_span(pointer));
                    }
                }
                cleanup::map_statement_expressions_once(&mut statement, &map);
                rebuilt.push(statement);
            }
            _ => {
                cleanup::map_statement_expressions_once(&mut statement, &map);
                rebuilt.push(statement);
            }
        }
    }
    *block = crate::Block::from_vec(rebuilt);
    for statement in block.iter_mut() {
        for (_, body) in cleanup::nested_blocks_mut(statement) {
            rebuild_block(
                body,
                expressions,
                remap,
                root_element,
                u32_elements,
                u32_ty,
                new_handles,
            )?;
        }
    }
    Ok(())
}

/// Insert an `Emit` for each new expression before the first statement that
/// transitively uses it, so the validator sees it in scope.
fn emit_new_expressions(function: &mut Function, new_handles: &[Handle<Expression>]) {
    if new_handles.is_empty() {
        return;
    }
    // Skip handles already covered by an existing `Emit` range.
    let mut covered: Vec<bool> = alloc::vec![false; function.expressions.len()];
    {
        let mut path = Vec::new();
        cleanup::walk_statements(&function.body, &mut path, &mut |_, _, statement| {
            if let Statement::Emit(ref range) = *statement {
                for handle in range.clone() {
                    covered[handle.index()] = true;
                }
            }
            true
        });
    }
    let wanted: Vec<Handle<Expression>> = new_handles
        .iter()
        .copied()
        .filter(|handle| !covered[handle.index()])
        .collect();
    if wanted.is_empty() {
        return;
    }
    let mut parents: Vec<Vec<Handle<Expression>>> = Vec::new();
    parents.resize_with(function.expressions.len(), Vec::new);
    let mut scratch = Vec::new();
    for (handle, expression) in function.expressions.iter() {
        scratch.clear();
        cleanup::expression_children(expression, &mut scratch);
        for child in scratch.iter() {
            parents[child.index()].push(handle);
        }
    }
    let mut emitted: Vec<Handle<Expression>> = Vec::new();
    walk_for_emit(&mut function.body, &parents, &wanted, &mut emitted);
}

fn walk_for_emit(
    block: &mut crate::Block,
    parents: &[Vec<Handle<Expression>>],
    wanted: &[Handle<Expression>],
    emitted: &mut Vec<Handle<Expression>>,
) {
    let mut direct = Vec::new();
    let mut closure = Vec::new();
    let mut index = 0;
    while index < block.len() {
        {
            let statement = &block[index];
            direct.clear();
            cleanup::statement_expressions(statement, &mut direct);
            closure.clear();
            closure.extend(direct.iter().copied());
            for i in 0..closure.len() {
                let mut queue = parents[closure[i].index()].clone();
                while let Some(parent) = queue.pop() {
                    if !closure.contains(&parent) {
                        closure.push(parent);
                        queue.extend(parents[parent.index()].iter().copied());
                    }
                }
            }
            let needed: Vec<Handle<Expression>> = wanted
                .iter()
                .copied()
                .filter(|handle| closure.contains(handle) && !emitted.contains(handle))
                .collect();
            for handle in needed {
                block.splice(
                    index..index,
                    crate::Block::from_vec(alloc::vec![Statement::Emit(
                        crate::arena::Range::new_from_bounds(handle, handle),
                    )]),
                );
                emitted.push(handle);
                index += 1;
            }
        }
        let statement = &mut block[index];
        for (_, body) in cleanup::nested_blocks_mut(statement) {
            walk_for_emit(body, parents, wanted, emitted);
        }
        index += 1;
    }
}
