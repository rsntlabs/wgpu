//! Post-parse cleanup that removes redundant copy temporaries.
//!
//! The parser lowers CUDA lvalues through scratch local variables, producing
//! chains like `tmp1 = load(a); tmp2 = load(tmp1); store(b, load(tmp2))`.
//! Naga IR has no phi instructions, but those chains read like phis in backend
//! output. This pass promotes every local that is stored exactly once, in a
//! statement dominating all of its loads, to the stored expression itself, and
//! then drops the store and the local. Reusing the stored expression's handle
//! preserves evaluation timing: the value is still computed exactly where the
//! store computed it.

use alloc::vec::Vec;

use crate::arena::Handle;
use crate::{Block, Expression, FastHashMap, Function, LocalVariable, Module, Statement};

/// Clean every function and entry point in `module`.
pub(super) fn clean_module(module: &mut Module) {
    // Compaction keeps volatile reads even when they appear only in `Emit`
    // ranges, so liveness here must account for them too. Compute the effects
    // up front, while the module is still immutably borrowed.
    let mut effects = Vec::new();
    for (_, function) in module.functions.iter() {
        effects.push(crate::proc::ExpressionEffects::new(
            function,
            &module.global_variables,
        ));
    }
    for entry_point in module.entry_points.iter() {
        effects.push(crate::proc::ExpressionEffects::new(
            &entry_point.function,
            &module.global_variables,
        ));
    }
    let mut effects = effects.into_iter();
    for (_, function) in module.functions.iter_mut() {
        clean_function(function, &effects.next().unwrap());
    }
    for entry_point in module.entry_points.iter_mut() {
        clean_function(&mut entry_point.function, &effects.next().unwrap());
    }
}

/// A path to a block in the function body: for each step, the index of a
/// statement within its block and which of that statement's nested blocks to
/// descend into.
type Path = Vec<(usize, usize)>;

/// A `Store` statement whose pointer is directly a local variable.
struct StoreSite {
    /// Path of the block containing the statement.
    path: Path,
    /// Index of the statement within its block.
    index: usize,
    /// The stored value.
    value: Handle<Expression>,
}

fn clean_function(function: &mut Function, effects: &crate::proc::ExpressionEffects) {
    let stores = collect_stores(function);
    if stores.is_empty() {
        return;
    }

    // Map each local to the loads that read it directly.
    let mut loads: FastHashMap<Handle<LocalVariable>, Vec<Handle<Expression>>> =
        FastHashMap::default();
    // Map each local to every expression that references it.
    let mut references: FastHashMap<Handle<LocalVariable>, Vec<Handle<Expression>>> =
        FastHashMap::default();
    for (handle, expression) in function.expressions.iter() {
        match *expression {
            Expression::LocalVariable(local) => {
                references.entry(local).or_default().push(handle);
            }
            Expression::Load { pointer } => {
                if let Expression::LocalVariable(local) = function.expressions[pointer] {
                    loads.entry(local).or_default().push(handle);
                }
            }
            _ => {}
        }
    }

    let parents = expression_parents(function);

    let mut promotions: FastHashMap<Handle<LocalVariable>, Handle<Expression>> =
        FastHashMap::default();
    for (local, local_stores) in stores.iter() {
        if local_stores.len() != 1 {
            continue;
        }
        let store = &local_stores[0];
        // Named locals are user variables; the frontend deliberately keeps
        // their storage when mutation, aliases, or control flow require it.
        // Only unnamed scratch locals are promoted.
        if function.local_variables[*local].name.is_some()
            || function.local_variables[*local].init.is_some()
        {
            continue;
        }
        // The stored value must not depend on the local itself.
        if depends_on_local(function, store.value, *local) {
            continue;
        }
        // A fully constant stored value must keep its storage: the frontend
        // materializes some results as runtime loads on purpose, and exposing
        // a constant at the use site can trip validation (for example a
        // constant out-of-bounds array index).
        if is_constant(function, store.value) {
            continue;
        }
        let Some(load_list) = loads.get(local) else {
            continue;
        };
        // Every reference to the local must be the single store's pointer or a
        // direct load; anything else (aggregate accesses, calls, atomics)
        // keeps the local.
        let store_pointer = pointer_of_store(function, store);
        if references[local]
            .iter()
            .any(|reference| *reference != store_pointer && !load_list.contains(reference))
        {
            continue;
        }
        // The stored expression must precede every load in the arena, and the
        // store must dominate every statement that transitively uses a load.
        if !load_list.iter().all(|load| *load > store.value) {
            continue;
        }
        if !store_dominates_uses(function, &parents, store, load_list) {
            continue;
        }
        promotions.insert(*local, store.value);
    }

    if promotions.is_empty() {
        return;
    }

    // Re-point each load of a promoted local at the stored expression, so the
    // stored value is still evaluated exactly once, where the store was. The
    // load expressions become dead and are dropped by the module compaction
    // that follows parsing.
    let mut remap: FastHashMap<Handle<Expression>, Handle<Expression>> = FastHashMap::default();
    for (handle, expression) in function.expressions.iter() {
        if let Expression::Load { pointer } = *expression {
            if let Expression::LocalVariable(local) = function.expressions[pointer] {
                if let Some(&value) = promotions.get(&local) {
                    // Arena order means `value` was already resolved through
                    // any chain of promoted loads.
                    let target = remap.get(&value).copied().unwrap_or(value);
                    remap.insert(handle, target);
                }
            }
        }
    }
    for (_, expression) in function.expressions.iter_mut() {
        map_expression_children(expression, &|child| {
            remap.get(&child).copied().unwrap_or(child)
        });
    }
    map_statement_expressions(&mut function.body, &|handle| {
        remap.get(&handle).copied().unwrap_or(handle)
    });

    // Remove the stores of promoted locals.
    remove_promoted_stores(&mut function.body, &promotions, &function.expressions);

    // Rebuild the local variable arena without the promoted locals. A local is
    // kept only if a live expression still references it. Liveness matches what
    // the module compaction that follows parsing will keep: expressions
    // reachable from non-`Emit` statements, plus volatile reads that appear
    // only in `Emit` ranges. Only live expressions are remapped; other dead
    // expressions keep stale handles, and compaction drops them.
    let live = live_expressions(function, effects);
    let old_named = core::mem::take(&mut function.named_expressions);
    for (handle, name) in old_named {
        let handle = remap.get(&handle).copied().unwrap_or(handle);
        if live.contains(&handle) {
            function.named_expressions.insert(handle, name);
        }
    }
    let mut remap: FastHashMap<Handle<LocalVariable>, Handle<LocalVariable>> =
        FastHashMap::default();
    let old_locals = core::mem::take(&mut function.local_variables);
    for (handle, local) in old_locals.iter() {
        let used = live.iter().any(|&expression| {
            matches!(function.expressions[expression], Expression::LocalVariable(l) if l == handle)
        });
        if used {
            let span = old_locals.get_span(handle);
            let new_handle = function.local_variables.append(local.clone(), span);
            remap.insert(handle, new_handle);
        }
    }
    if remap.len() != old_locals.len() {
        for &handle in &live {
            if let Expression::LocalVariable(local) = function.expressions[handle] {
                function.expressions[handle] = Expression::LocalVariable(remap[&local]);
            }
        }
    }
}

/// The expressions compaction will keep: those reachable from non-`Emit`
/// statements, plus volatile reads appearing only in `Emit` ranges.
fn live_expressions(
    function: &Function,
    effects: &crate::proc::ExpressionEffects,
) -> Vec<Handle<Expression>> {
    let mut live = Vec::new();
    let mut stack = Vec::new();
    let mut path = Vec::new();
    walk_statements(&function.body, &mut path, &mut |_, _, statement| {
        match *statement {
            Statement::Emit(ref range) => {
                for handle in range.clone() {
                    if effects.must_evaluate(handle) {
                        stack.push(handle);
                    }
                }
            }
            _ => statement_expressions(statement, &mut stack),
        }
        true
    });
    let mut children = Vec::new();
    while let Some(handle) = stack.pop() {
        if live.contains(&handle) {
            continue;
        }
        live.push(handle);
        children.clear();
        expression_children(&function.expressions[handle], &mut children);
        stack.extend(children.iter().copied());
    }
    live
}

/// The pointer expression of a store site, recovered from the store statement.
fn pointer_of_store(function: &Function, store: &StoreSite) -> Handle<Expression> {
    match *statement_at(&function.body, &store.path, store.index) {
        Statement::Store { pointer, .. } => pointer,
        _ => unreachable!("store site does not point at a store"),
    }
}

/// The statement at `path`/`index` in the block tree.
fn statement_at<'a>(body: &'a Block, path: &Path, index: usize) -> &'a Statement {
    let mut block = body;
    for &(statement_index, sub) in path {
        block = child_block(block, statement_index, sub);
    }
    &block[index]
}

/// The `sub`-th nested block of the statement at `statement_index` in `block`.
fn child_block(block: &Block, statement_index: usize, sub: usize) -> &Block {
    match block[statement_index] {
        Statement::Block(ref body) => body,
        Statement::If {
            ref accept,
            ref reject,
            ..
        } => {
            if sub == 0 {
                accept
            } else {
                reject
            }
        }
        Statement::Loop {
            ref body,
            ref continuing,
            ..
        } => {
            if sub == 0 {
                body
            } else {
                continuing
            }
        }
        Statement::Switch { ref cases, .. } => &cases[sub].body,
        _ => unreachable!("statement has no nested blocks"),
    }
}

/// The nested blocks of a statement, each paired with its sub-block index.
fn nested_blocks(statement: &Statement) -> Vec<(usize, &Block)> {
    match *statement {
        Statement::Block(ref body) => alloc::vec![(0, body)],
        Statement::If {
            ref accept,
            ref reject,
            ..
        } => alloc::vec![(0, accept), (1, reject)],
        Statement::Loop {
            ref body,
            ref continuing,
            ..
        } => alloc::vec![(0, body), (1, continuing)],
        Statement::Switch { ref cases, .. } => cases
            .iter()
            .enumerate()
            .map(|(index, case)| (index, &case.body))
            .collect(),
        _ => Vec::new(),
    }
}

fn collect_stores(function: &Function) -> FastHashMap<Handle<LocalVariable>, Vec<StoreSite>> {
    let mut stores: FastHashMap<Handle<LocalVariable>, Vec<StoreSite>> = FastHashMap::default();
    fn walk(
        block: &Block,
        path: &mut Path,
        expressions: &crate::Arena<Expression>,
        stores: &mut FastHashMap<Handle<LocalVariable>, Vec<StoreSite>>,
    ) {
        for (index, statement) in block.iter().enumerate() {
            if let Statement::Store { pointer, value } = *statement {
                if let Expression::LocalVariable(local) = expressions[pointer] {
                    stores.entry(local).or_default().push(StoreSite {
                        path: path.clone(),
                        index,
                        value,
                    });
                }
            }
            for (sub, body) in nested_blocks(statement) {
                path.push((index, sub));
                walk(body, path, expressions, stores);
                path.pop();
            }
        }
    }
    walk(
        &function.body,
        &mut Vec::new(),
        &function.expressions,
        &mut stores,
    );
    stores
}

/// For each expression, the expressions that directly reference it.
fn expression_parents(function: &Function) -> Vec<Vec<Handle<Expression>>> {
    let mut parents: Vec<Vec<Handle<Expression>>> = Vec::new();
    parents.resize_with(function.expressions.len(), Vec::new);
    let mut scratch = Vec::new();
    for (handle, expression) in function.expressions.iter() {
        scratch.clear();
        expression_children(expression, &mut scratch);
        for child in scratch.iter() {
            parents[child.index()].push(handle);
        }
    }
    parents
}

pub(super) fn expression_children(expression: &Expression, out: &mut Vec<Handle<Expression>>) {
    match *expression {
        Expression::Compose { ref components, .. } => out.extend(components.iter().copied()),
        Expression::Access { base, index } => {
            out.push(base);
            out.push(index);
        }
        Expression::AccessIndex { base, .. } => out.push(base),
        Expression::Splat { value, .. } => out.push(value),
        Expression::Swizzle { vector, .. } => out.push(vector),
        Expression::Load { pointer } => out.push(pointer),
        Expression::ImageSample {
            image,
            sampler,
            coordinate,
            array_index,
            offset,
            depth_ref,
            ..
        } => {
            out.push(image);
            out.push(sampler);
            out.push(coordinate);
            out.extend(array_index);
            out.extend(offset);
            out.extend(depth_ref);
        }
        Expression::ImageLoad {
            image,
            coordinate,
            array_index,
            sample,
            level,
        } => {
            out.push(image);
            out.push(coordinate);
            out.extend(array_index);
            out.extend(sample);
            out.extend(level);
        }
        Expression::ImageQuery { image, .. } => out.push(image),
        Expression::Unary { expr, .. } => out.push(expr),
        Expression::Binary { left, right, .. } => {
            out.push(left);
            out.push(right);
        }
        Expression::Select {
            condition,
            accept,
            reject,
        } => {
            out.push(condition);
            out.push(accept);
            out.push(reject);
        }
        Expression::Derivative { expr, .. } => out.push(expr),
        Expression::Relational { argument, .. } => out.push(argument),
        Expression::Math {
            arg,
            arg1,
            arg2,
            arg3,
            ..
        } => {
            out.push(arg);
            out.extend(arg1);
            out.extend(arg2);
            out.extend(arg3);
        }
        Expression::As { expr, .. } => out.push(expr),
        Expression::Bitcast { expr, .. } => out.push(expr),
        Expression::ArrayLength(expr) => out.push(expr),
        Expression::RayQueryVertexPositions { query, .. } => out.push(query),
        Expression::RayQueryGetIntersection { query, .. } => out.push(query),
        _ => {}
    }
}

/// Replace every expression handle inside `expression` using `f`.
pub(super) fn map_expression_children(
    expression: &mut Expression,
    f: &impl Fn(Handle<Expression>) -> Handle<Expression>,
) {
    match *expression {
        Expression::Compose {
            ref mut components, ..
        } => {
            for component in components.iter_mut() {
                *component = f(*component);
            }
        }
        Expression::Access {
            ref mut base,
            ref mut index,
        } => {
            *base = f(*base);
            *index = f(*index);
        }
        Expression::AccessIndex { ref mut base, .. } => *base = f(*base),
        Expression::Splat { ref mut value, .. } => *value = f(*value),
        Expression::Swizzle { ref mut vector, .. } => *vector = f(*vector),
        Expression::Load { ref mut pointer } => *pointer = f(*pointer),
        Expression::ImageSample {
            ref mut image,
            ref mut sampler,
            ref mut coordinate,
            ref mut array_index,
            ref mut offset,
            ref mut depth_ref,
            ..
        } => {
            *image = f(*image);
            *sampler = f(*sampler);
            *coordinate = f(*coordinate);
            if let Some(ref mut handle) = *array_index {
                *handle = f(*handle);
            }
            if let Some(ref mut handle) = *offset {
                *handle = f(*handle);
            }
            if let Some(ref mut handle) = *depth_ref {
                *handle = f(*handle);
            }
        }
        Expression::ImageLoad {
            ref mut image,
            ref mut coordinate,
            ref mut array_index,
            ref mut sample,
            ref mut level,
        } => {
            *image = f(*image);
            *coordinate = f(*coordinate);
            if let Some(ref mut handle) = *array_index {
                *handle = f(*handle);
            }
            if let Some(ref mut handle) = *sample {
                *handle = f(*handle);
            }
            if let Some(ref mut handle) = *level {
                *handle = f(*handle);
            }
        }
        Expression::ImageQuery { ref mut image, .. } => *image = f(*image),
        Expression::Unary { ref mut expr, .. } => *expr = f(*expr),
        Expression::Binary {
            ref mut left,
            ref mut right,
            ..
        } => {
            *left = f(*left);
            *right = f(*right);
        }
        Expression::Select {
            ref mut condition,
            ref mut accept,
            ref mut reject,
        } => {
            *condition = f(*condition);
            *accept = f(*accept);
            *reject = f(*reject);
        }
        Expression::Derivative { ref mut expr, .. } => *expr = f(*expr),
        Expression::Relational {
            ref mut argument, ..
        } => *argument = f(*argument),
        Expression::Math {
            ref mut arg,
            ref mut arg1,
            ref mut arg2,
            ref mut arg3,
            ..
        } => {
            *arg = f(*arg);
            if let Some(ref mut handle) = *arg1 {
                *handle = f(*handle);
            }
            if let Some(ref mut handle) = *arg2 {
                *handle = f(*handle);
            }
            if let Some(ref mut handle) = *arg3 {
                *handle = f(*handle);
            }
        }
        Expression::As { ref mut expr, .. } => *expr = f(*expr),
        Expression::Bitcast { ref mut expr, .. } => *expr = f(*expr),
        Expression::ArrayLength(ref mut expr) => *expr = f(*expr),
        Expression::RayQueryVertexPositions { ref mut query, .. } => *query = f(*query),
        Expression::RayQueryGetIntersection { ref mut query, .. } => *query = f(*query),
        _ => {}
    }
}

/// Replace every expression handle referenced by the statements of `block`,
/// except the members of `Emit` ranges, which are left for compaction.
/// Replace expression handles in a single statement, without recursing.
pub(super) fn map_statement_expressions_once(
    statement: &mut Statement,
    f: &impl Fn(Handle<Expression>) -> Handle<Expression>,
) {
    match *statement {
        Statement::If {
            ref mut condition, ..
        } => *condition = f(*condition),
        Statement::Switch {
            ref mut selector, ..
        } => *selector = f(*selector),
        Statement::Loop {
            break_if: Some(ref mut handle),
            ..
        } => *handle = f(*handle),
        Statement::Return {
            value: Some(ref mut handle),
        } => *handle = f(*handle),
        Statement::Loop { .. } | Statement::Return { .. } => {}
        Statement::Store {
            ref mut pointer,
            ref mut value,
        } => {
            *pointer = f(*pointer);
            *value = f(*value);
        }
        Statement::ImageStore {
            ref mut image,
            ref mut coordinate,
            ref mut array_index,
            ref mut value,
        } => {
            *image = f(*image);
            *coordinate = f(*coordinate);
            if let Some(ref mut handle) = *array_index {
                *handle = f(*handle);
            }
            *value = f(*value);
        }
        Statement::Atomic {
            ref mut pointer,
            ref mut value,
            ref mut result,
            ..
        } => {
            *pointer = f(*pointer);
            *value = f(*value);
            if let Some(ref mut handle) = *result {
                *handle = f(*handle);
            }
        }
        Statement::ImageAtomic {
            ref mut image,
            ref mut coordinate,
            ref mut array_index,
            ref mut value,
            ..
        } => {
            *image = f(*image);
            *coordinate = f(*coordinate);
            if let Some(ref mut handle) = *array_index {
                *handle = f(*handle);
            }
            *value = f(*value);
        }
        Statement::WorkGroupUniformLoad {
            ref mut pointer,
            ref mut result,
        } => {
            *pointer = f(*pointer);
            *result = f(*result);
        }
        Statement::Call {
            ref mut arguments,
            ref mut result,
            ..
        } => {
            for argument in arguments.iter_mut() {
                *argument = f(*argument);
            }
            if let Some(ref mut handle) = *result {
                *handle = f(*handle);
            }
        }
        Statement::RayQuery { ref mut query, .. } => *query = f(*query),
        Statement::HitObject {
            ref mut hit_object, ..
        } => *hit_object = f(*hit_object),
        Statement::SubgroupBallot { ref mut result, .. } => *result = f(*result),
        _ => {}
    }
}

pub(super) fn map_statement_expressions(
    block: &mut Block,
    f: &impl Fn(Handle<Expression>) -> Handle<Expression>,
) {
    for statement in block.iter_mut() {
        map_statement_expressions_once(statement, f);
        for (_, body) in nested_blocks_mut(statement) {
            map_statement_expressions(body, f);
        }
    }
}

/// The nested blocks of a statement, mutably.
pub(super) fn nested_blocks_mut(statement: &mut Statement) -> Vec<(usize, &mut Block)> {
    match *statement {
        Statement::Block(ref mut body) => alloc::vec![(0, body)],
        Statement::If {
            ref mut accept,
            ref mut reject,
            ..
        } => alloc::vec![(0, accept), (1, reject)],
        Statement::Loop {
            ref mut body,
            ref mut continuing,
            ..
        } => alloc::vec![(0, body), (1, continuing)],
        Statement::Switch { ref mut cases, .. } => cases
            .iter_mut()
            .enumerate()
            .map(|(index, case)| (index, &mut case.body))
            .collect(),
        _ => Vec::new(),
    }
}

pub(super) fn statement_expressions(statement: &Statement, out: &mut Vec<Handle<Expression>>) {
    match *statement {
        Statement::Emit(ref range) => out.extend(range.clone()),
        Statement::If { condition, .. } => out.push(condition),
        Statement::Switch { selector, .. } => out.push(selector),
        Statement::Loop { break_if, .. } => out.extend(break_if),
        Statement::Return { value } => out.extend(value),
        Statement::Store { pointer, value } => {
            out.push(pointer);
            out.push(value);
        }
        Statement::ImageStore {
            image,
            coordinate,
            array_index,
            value,
        } => {
            out.push(image);
            out.push(coordinate);
            out.extend(array_index);
            out.push(value);
        }
        Statement::Atomic {
            pointer,
            value,
            result,
            ..
        } => {
            out.push(pointer);
            out.push(value);
            out.extend(result);
        }
        Statement::ImageAtomic {
            image,
            coordinate,
            array_index,
            value,
            ..
        } => {
            out.push(image);
            out.push(coordinate);
            out.extend(array_index);
            out.push(value);
        }
        Statement::WorkGroupUniformLoad { pointer, result } => {
            out.push(pointer);
            out.push(result);
        }
        Statement::Call {
            ref arguments,
            result,
            ..
        } => {
            out.extend(arguments.iter().copied());
            out.extend(result);
        }
        Statement::RayQuery { query, .. } => out.push(query),
        Statement::HitObject { hit_object, .. } => out.push(hit_object),
        _ => {}
    }
}

/// Whether `value` is a fully constant expression, i.e. it would be folded by
/// the constant evaluator at its use site.
fn is_constant(function: &Function, value: Handle<Expression>) -> bool {
    fn check(
        function: &Function,
        handle: Handle<Expression>,
        seen: &mut Vec<Handle<Expression>>,
    ) -> bool {
        if seen.contains(&handle) {
            return true;
        }
        seen.push(handle);
        let mut children = Vec::new();
        expression_children(&function.expressions[handle], &mut children);
        let constant = match function.expressions[handle] {
            Expression::Literal(_)
            | Expression::Constant(_)
            | Expression::Override(_)
            | Expression::ZeroValue(_) => children.is_empty(),
            _ => !children.is_empty() && children.iter().all(|&child| check(function, child, seen)),
        };
        seen.pop();
        constant
    }
    check(function, value, &mut Vec::new())
}

fn depends_on_local(
    function: &Function,
    value: Handle<Expression>,
    local: Handle<LocalVariable>,
) -> bool {
    function
        .expressions
        .iter()
        .take_while(|&(handle, _)| handle < value)
        .any(|(_, expression)| matches!(*expression, Expression::LocalVariable(l) if l == local))
}

/// Whether the store at `store` dominates every statement that transitively
/// uses one of `loads`.
fn store_dominates_uses(
    function: &Function,
    parents: &[Vec<Handle<Expression>>],
    store: &StoreSite,
    loads: &[Handle<Expression>],
) -> bool {
    // Collect the ancestors of each load, including the load itself; a
    // statement uses a load if it directly uses one of its ancestors.
    let mut ancestors: Vec<Handle<Expression>> = loads.to_vec();
    for index in 0..ancestors.len() {
        let mut queue: Vec<Handle<Expression>> = parents[ancestors[index].index()].clone();
        while let Some(parent) = queue.pop() {
            if !ancestors.contains(&parent) {
                ancestors.push(parent);
                queue.extend(parents[parent.index()].iter().copied());
            }
        }
    }
    let mut used = Vec::new();
    let mut path = Vec::new();
    walk_statements(&function.body, &mut path, &mut |path, index, statement| {
        used.clear();
        statement_expressions(statement, &mut used);
        !used.iter().any(|handle| ancestors.contains(handle))
            || dominates(&store.path, store.index, path, index)
    })
}

pub(super) fn walk_statements(
    block: &Block,
    path: &mut Path,
    visit: &mut impl FnMut(&Path, usize, &Statement) -> bool,
) -> bool {
    for (index, statement) in block.iter().enumerate() {
        if !visit(path, index, statement) {
            return false;
        }
        for (sub, body) in nested_blocks(statement) {
            path.push((index, sub));
            let ok = walk_statements(body, path, visit);
            path.pop();
            if !ok {
                return false;
            }
        }
    }
    true
}

/// Whether a statement at `store_path`/`store_index` dominates one at
/// `use_path`/`use_index` in a structured block tree.
fn dominates(store_path: &Path, store_index: usize, use_path: &Path, use_index: usize) -> bool {
    if store_path.len() > use_path.len() || store_path != &use_path[..store_path.len()] {
        return false;
    }
    store_path.len() < use_path.len() || store_index < use_index
}

fn remove_promoted_stores(
    block: &mut Block,
    promotions: &FastHashMap<Handle<LocalVariable>, Handle<Expression>>,
    expressions: &crate::Arena<Expression>,
) {
    let mut removed = Vec::new();
    for (index, statement) in block.iter().enumerate() {
        if let Statement::Store { pointer, .. } = *statement {
            if matches!(expressions[pointer], Expression::LocalVariable(local) if promotions.contains_key(&local))
            {
                removed.push(index);
            }
        }
    }
    for index in removed.into_iter().rev() {
        block.cull(index..index + 1);
    }
    for statement in block.iter_mut() {
        match *statement {
            Statement::Block(ref mut body) => remove_promoted_stores(body, promotions, expressions),
            Statement::If {
                ref mut accept,
                ref mut reject,
                ..
            } => {
                remove_promoted_stores(accept, promotions, expressions);
                remove_promoted_stores(reject, promotions, expressions);
            }
            Statement::Loop {
                ref mut body,
                ref mut continuing,
                ..
            } => {
                remove_promoted_stores(body, promotions, expressions);
                remove_promoted_stores(continuing, promotions, expressions);
            }
            Statement::Switch { ref mut cases, .. } => {
                for case in cases.iter_mut() {
                    remove_promoted_stores(&mut case.body, promotions, expressions);
                }
            }
            _ => {}
        }
    }
}
