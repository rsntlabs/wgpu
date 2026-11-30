use super::parameter_calls::MappedExpression;
use super::reference_bindings::{AddressProjection, BoundTarget, ReferenceAddressKind};
use super::*;

mod bound_references;
mod construction;
mod immutable;
mod origins;
mod queries;
mod remapping;
pub(super) mod runtime;
mod state;
mod state_validation;
mod updates;
mod validation;

pub(super) use immutable::ImmutablePointers;
use origins::PointerOrigin;
pub(super) use state::{PointerCell, PointerCellKind, PointerOperation};

#[cfg(test)]
mod origins_tests;
#[cfg(test)]
mod state_tests;

fn narrowed_pointer_offset_literal(constant: ConstantValue) -> Option<Literal> {
    if !constant.is_discardable {
        return None;
    }
    match constant.literal {
        Some(Literal::I64(value)) => i32::try_from(value).ok().map(Literal::I32),
        Some(Literal::U64(value)) => u32::try_from(value).ok().map(Literal::U32),
        _ => None,
    }
}

pub(super) struct GroupedRowPointerPrefix<'a> {
    pub(super) name: Option<&'a str>,
    pub(super) span: Span,
    pub(super) qualifiers: Qualifiers,
}

#[derive(Clone, Copy, Debug, PartialEq)]
pub(super) enum PointerValueCategory {
    Variable {
        binding: Handle<BoundReference>,
        writable: bool,
    },
    Value {
        position: Option<Handle<Expression>>,
    },
}

#[derive(Clone, Copy, Debug)]
pub(super) struct ConstantPointerAddress {
    pub(super) extent: Option<u32>,
    pub(super) offset: Option<i64>,
    pub(super) has_static_lifetime: bool,
}

#[derive(Clone, Debug)]
pub(super) struct PointerValue {
    pub(super) expression: Handle<PointerExpression>,
    pub(super) ty: TypeResolution,
    pub(super) qualifiers: Qualifiers,
    pub(super) span: Span,
    pub(super) constant: ConstantValue,
    pub(super) constant_address: Option<ConstantPointerAddress>,
    pub(super) category: PointerValueCategory,
}

#[derive(Clone, Debug)]
pub(super) struct PointerExpression {
    pub(super) kind: PointerExpressionKind,
    pub(super) pointee: Handle<Type>,
    pub(super) depth: u32,
}

#[derive(Clone, Debug)]
pub(super) enum PointerExpressionKind {
    Null,
    Parameter(u32),
    Object(Handle<BoundReference>),
    Snapshot(Handle<LocalVariable>),
    Array(Handle<BoundReference>),
    Address(Handle<BoundReference>),
    ArrayView {
        base: Handle<PointerExpression>,
    },
    Offset {
        base: Handle<PointerExpression>,
        offset: Handle<Expression>,
        subtract: bool,
    },
    Select {
        selector: Handle<Expression>,
        accept: Handle<PointerExpression>,
        reject: Handle<PointerExpression>,
    },
}

#[derive(Clone, Debug)]
pub(super) struct PointerAccess {
    pub(super) pointer: PointerValue,
    pub(super) projections: Vec<AddressProjection>,
    pub(super) ty: TypeResolution,
    requires_read_only_storage: bool,
}

fn read_only_storage_error(span: Span) -> ParseError {
    ParseError {
        message: String::from(
            "__ldg requires a pointer into read-only storage from a kernel buffer",
        ),
        span,
    }
}

#[derive(Clone, Default)]
pub(super) struct PointerState {
    pub(super) expressions: Arena<PointerExpression>,
    pub(super) accesses: Arena<PointerAccess>,
    pub(super) validation_addresses: FastHashMap<Handle<LocalVariable>, Handle<PointerAccess>>,
    pub(super) access_addresses: FastHashMap<Handle<PointerAccess>, Handle<LocalVariable>>,
    pub(super) cells: FastHashMap<Handle<LocalVariable>, PointerCell>,
    pub(super) operations: FastHashMap<Handle<Expression>, PointerOperation>,
    pub(super) operation_markers: crate::FastHashSet<Handle<Expression>>,
    pub(super) immutable: Option<Box<ImmutablePointers>>,
    pub(super) runtime: Option<Box<runtime::PointerRuntime>>,
}

impl PointerState {
    pub(super) fn needs_materialization(&self) -> bool {
        !self.cells.is_empty() || !self.operations.is_empty()
    }

    pub(super) fn is_empty(&self) -> bool {
        self.expressions.is_empty()
            && self.accesses.is_empty()
            && self.cells.is_empty()
            && self.operations.is_empty()
            && self.operation_markers.is_empty()
            && self.immutable.is_none()
            && self.runtime.is_none()
    }
}

pub(super) trait PointerRemapper {
    fn expression(
        &mut self,
        parser: &mut Parser<'_>,
        source: Handle<Expression>,
    ) -> Result<MappedExpression, ParseError>;
    fn parameter(&self, index: u32) -> Result<PointerValue, ParseError>;

    fn checkpoint(&self) -> usize {
        0
    }

    fn restore(&mut self, _parser: &mut Parser<'_>, _checkpoint: usize) -> Result<(), ParseError> {
        Ok(())
    }
}

impl<'a> Parser<'a> {
    pub(super) fn local_pointer_declaration(
        &mut self,
        specifier: TypeSpecifier,
        pointee_qualifiers: Qualifiers,
        pointer_const: bool,
    ) -> Result<(Span, bool), ParseError> {
        if matches!(
            self.lexer.peek()?.0,
            Token::Operation('*' | '&') | Token::LogicalOperation('&') | Token::Paren('(')
        ) {
            return self.fail("nested pointer and pointer reference declarators are unsupported");
        }
        let (name, span) = self.identifier()?;
        self.check_name(name, span)?;
        if self.lexer.peek()?.0 == Token::Paren('[') {
            return self.fail("arrays of pointers are unsupported");
        }
        self.insert_symbol(name, Symbol::PendingPointer, span)?;
        let pointee = match specifier {
            TypeSpecifier::Pointer { pointee, .. } => pointee,
            _ => {
                let pointee = self.lower_type(specifier, span)?;
                self.type_handle(&pointee, span)
            }
        };
        let has_initializer =
            self.local_pointer_initializer(name, span, pointee, pointee_qualifiers, pointer_const)?;
        Ok((span, has_initializer))
    }

    pub(super) fn local_pointer_initializer(
        &mut self,
        name: &'a str,
        span: Span,
        pointee: Handle<Type>,
        pointee_qualifiers: Qualifiers,
        pointer_const: bool,
    ) -> Result<bool, ParseError> {
        let ty = self.pointer_type(pointee, span)?;
        let has_equals = self.lexer.next_if(Token::Operation('='))?;
        let has_braces = self.lexer.peek()?.0 == Token::Paren('{');
        let has_parentheses =
            !has_equals && !has_braces && self.lexer.peek()?.0 == Token::Paren('(');
        let has_initializer = has_equals || has_braces || has_parentheses;
        let pointer = if has_initializer {
            let pointer = if has_braces {
                self.pointer_list_initializer(&ty, pointee_qualifiers)?
            } else {
                let value = if has_parentheses {
                    self.parenthesized_initializer()?
                } else {
                    self.expression(0)?
                };
                let value_span = value.span();
                self.convert_pointer(value, &ty, pointee_qualifiers, value_span)?
            };
            self.bind_local_pointer(name, pointer, pointer_const, span)?;
            return Ok(true);
        } else {
            if pointer_const {
                return self.fail("pointer declaration requires an initializer");
            }
            self.uninitialized_pointer_variable(name, &ty, pointee_qualifiers, span)?
        };
        let pointer = self.retain_pointer_symbol(pointer)?;
        self.function
            .symbol_table
            .add(name, Symbol::Pointer(pointer));
        Ok(false)
    }

    pub(super) fn bind_local_pointer(
        &mut self,
        name: &'a str,
        pointer: PointerValue,
        is_const: bool,
        span: Span,
    ) -> Result<(), ParseError> {
        let pointer = self.source_pointer_variable(name, pointer, is_const, span)?;
        let pointer = self.retain_pointer_symbol(pointer)?;
        self.function
            .symbol_table
            .add(name, Symbol::Pointer(pointer));
        Ok(())
    }

    pub(super) fn boxed_pointer_value(
        &mut self,
        pointer: PointerValue,
    ) -> Result<Box<PointerValue>, ParseError> {
        self.parameter_expansion_budget
            .charge_slice::<PointerValue>(1, pointer.span)?;
        Ok(Box::new(pointer))
    }

    pub(super) fn pointer_result(
        &mut self,
        pointer: PointerValue,
    ) -> Result<ExpressionResult, ParseError> {
        let pointer = self.boxed_pointer_value(pointer)?;
        Ok(ExpressionResult::Value(ExpressionValue::Pointer(pointer)))
    }

    pub(super) fn retain_pointer_symbol(
        &mut self,
        pointer: PointerValue,
    ) -> Result<Handle<PointerValue>, ParseError> {
        let span = pointer.span;
        self.parameter_expansion_budget.charge_nodes(1, span)?;
        self.parameter_expansion_budget
            .charge_slice::<(PointerValue, Span)>(1, span)?;
        Ok(self.function.pointer_symbols.append(pointer, span))
    }

    pub(super) fn pointer_symbol_value(
        &mut self,
        symbol: Handle<PointerValue>,
        span: Span,
    ) -> Result<ExpressionResult, ParseError> {
        let mut pointer = self.function.pointer_symbols[symbol].clone();
        pointer.span = span;
        self.pointer_result(pointer)
    }

    pub(super) fn borrowed_array_value(
        &mut self,
        pointer: Handle<Expression>,
        qualifiers: Qualifiers,
        span: Span,
    ) -> Result<ExpressionResult, ParseError> {
        let array_ty = match self.function.ir.expressions[pointer] {
            Expression::LocalVariable(local) => self.function.ir.local_variables[local].ty,
            Expression::GlobalVariable(global) => self.module.global_variables[global].ty,
            _ => unreachable!(),
        };
        let constant = self.pointer_constant(pointer);
        let reference = ReferenceValue {
            discard_read: true,
            reference: Reference::Pointer(pointer),
            qualifiers,
            ty: TypeResolution::Handle(array_ty),
            span,
            constant,
        };
        Ok(ExpressionResult::Value(ExpressionValue::Reference(
            reference,
        )))
    }

    pub(super) fn pointer_operator(
        &mut self,
        token: Token<'_>,
        value: ExpressionValue,
        operator_span: Span,
    ) -> Result<ExpressionResult, ParseError> {
        match token {
            Token::Operation('&') => {
                let span = operator_span.until(&value.span());
                let pointer = self.address_of(value, span)?;
                self.pointer_result(pointer)
            }
            Token::Operation('*') => {
                let pointer = self.borrowed_pointer(value)?;
                let reference = self.pointer_reference(pointer)?;
                Ok(ExpressionResult::Value(ExpressionValue::Reference(
                    reference,
                )))
            }
            Token::Operation('+') => {
                let pointer = self.borrowed_pointer(value)?;
                self.pointer_result(pointer)
            }
            _ => unreachable!(),
        }
    }

    pub(super) fn grouped_row_pointer_prefix(
        &mut self,
        lexer: &mut Lexer<'a>,
    ) -> Result<Option<GroupedRowPointerPrefix<'a>>, ParseError> {
        let start = lexer.peek()?.1;
        if !lexer.next_if(Token::Paren('('))? || !lexer.next_if(Token::Operation('*'))? {
            return Ok(None);
        }
        self.activate_parameter_expansion(start)?;
        self.parameter_expansion_budget.charge_work(2, start)?;
        let qualifiers =
            types::declaration_qualifiers_with_work(lexer, Qualifiers::NONE, true, |span| {
                self.parameter_expansion_budget.charge_work(1, span)
            })?;
        let (name, span) = match lexer.peek()? {
            (Token::Word(name), span) => {
                lexer.next()?;
                self.parameter_expansion_budget.charge_work(1, span)?;
                (Some(name), span)
            }
            _ => (None, start),
        };
        self.parameter_expansion_budget.charge_work(2, span)?;
        if name.is_some_and(Self::reserved_name)
            || !lexer.next_if(Token::Paren(')'))?
            || lexer.peek()?.0 != Token::Paren('[')
        {
            return Ok(None);
        }
        Ok(Some(GroupedRowPointerPrefix {
            name,
            span,
            qualifiers,
        }))
    }

    pub(super) fn grouped_row_pointer_parameter(
        &mut self,
        parameter_index: u32,
        specifier: TypeSpecifier,
        qualifiers: Qualifiers,
        type_span: Span,
    ) -> Result<(), ParseError> {
        let prefix = self.grouped_row_pointer_declarator()?;
        let pointee = self.grouped_row_pointer_pointee(specifier, type_span, prefix.span)?;
        let GroupedRowPointerPrefix {
            name,
            span,
            qualifiers: pointer_qualifiers,
        } = prefix;
        self.note_volatile_parameter_object(pointer_qualifiers, span)?;
        let pointer_const = pointer_qualifiers.is_const;
        if self.function.kind == FunctionKind::Kernel {
            let Some(name) = name else {
                return self.fail("kernel pointer parameters require a name");
            };
            return self.kernel_pointer_parameter(
                parameter_index,
                (name, span),
                type_span,
                &TypeResolution::Handle(pointee),
                qualifiers,
                pointer_const,
            );
        }
        let pointer_ty =
            TypeResolution::Handle(self.query_parameter_pointer_type(pointee, type_span)?);
        self.device_parameter(
            name,
            type_span,
            &pointer_ty,
            pointer_const,
            ParameterMode::Pointer { qualifiers },
        )
    }

    pub(super) fn grouped_row_pointer_pointee(
        &mut self,
        specifier: TypeSpecifier,
        type_span: Span,
        span: Span,
    ) -> Result<Handle<Type>, ParseError> {
        if matches!(specifier, TypeSpecifier::Pointer { .. }) {
            return self.fail("arrays of pointers are unsupported");
        }
        self.prepare_parameter_bindings(span)?;
        let base = self.lower_type(specifier, type_span)?;
        self.adjusted_array_pointee(&base, 0, type_span)
    }

    pub(super) fn grouped_row_pointer_declarator(
        &mut self,
    ) -> Result<GroupedRowPointerPrefix<'a>, ParseError> {
        let mut declarator = self.lexer.clone();
        let Some(prefix) = self.grouped_row_pointer_prefix(&mut declarator)? else {
            return self.fail("expected a grouped pointer-to-array parameter");
        };
        self.lexer = declarator;
        if let Some(name) = prefix.name {
            self.check_name(name, prefix.span)?;
        }
        Ok(prefix)
    }

    pub(super) fn array_parameter(
        &mut self,
        name: Option<&'a str>,
        span: Span,
        ty: &TypeResolution,
        qualifiers: Qualifiers,
        mode: ParameterMode,
        parameter_index: u32,
    ) -> Result<(), ParseError> {
        self.activate_parameter_expansion(span)?;
        self.prepare_parameter_bindings(span)?;
        if matches!(
            *ty.inner_with(&self.module.types),
            TypeInner::Array {
                size: ArraySize::Dynamic,
                ..
            }
        ) {
            return Err(ParseError {
                message: String::from("array elements require a complete type"),
                span,
            });
        }
        if mode != ParameterMode::Value {
            return Err(ParseError {
                message: String::from("array reference parameters are unsupported"),
                span,
            });
        }
        self.lexer.expect_span(Token::Paren('['))?;
        if self.lexer.peek()?.0 != Token::Paren(']') {
            if self.templates.parsing_signature {
                self.skip_template_array_bound()?;
            } else {
                self.array_size()?;
            }
        }
        self.lexer.expect_span(Token::Paren(']'))?;
        let pointee = self.adjusted_array_pointee(ty, 0, span)?;
        if self.function.kind == FunctionKind::Kernel {
            let Some(name) = name else {
                return self.fail("kernel array parameters require a name");
            };
            return self.kernel_pointer_parameter(
                parameter_index,
                (name, span),
                span,
                &TypeResolution::Handle(pointee),
                qualifiers,
                false,
            );
        }
        let pointer_ty = TypeResolution::Handle(self.query_parameter_pointer_type(pointee, span)?);
        self.device_parameter(
            name,
            span,
            &pointer_ty,
            false,
            ParameterMode::Pointer { qualifiers },
        )
    }

    pub(super) fn adjusted_array_pointee(
        &mut self,
        ty: &TypeResolution,
        reserved_rank: usize,
        span: Span,
    ) -> Result<Handle<Type>, ParseError> {
        self.parameter_expansion_budget.charge_work(1, span)?;
        let base = match *ty {
            TypeResolution::Handle(handle) => handle,
            TypeResolution::Value(ref inner) => {
                let ty = Type {
                    name: None,
                    inner: inner.clone(),
                };
                match self.module.types.get(&ty) {
                    Some(handle) => handle,
                    None => {
                        self.parameter_expansion_budget.charge_nodes(1, span)?;
                        self.parameter_expansion_budget
                            .charge_slice::<(Type, Span)>(1, span)?;
                        self.module.types.insert(ty, span)
                    }
                }
            }
        };
        if self.lexer.next_if(Token::Paren('['))? {
            return Ok(self
                .array_declaration_with_groups(base, false, 0, reserved_rank, span)?
                .ty);
        }
        if reserved_rank != 0 {
            if self.is_incomplete_array(base) {
                return self.fail("array elements require a complete type");
            }
            let (_, base_rank) = self.array_shape(base, span)?;
            if reserved_rank + base_rank > 64 {
                return self.fail("CUDA array rank limit exceeded");
            }
        }
        Ok(base)
    }

    pub(super) fn pointer_index(
        &mut self,
        value: ExpressionValue,
    ) -> Result<ExpressionValue, ParseError> {
        let span = value.span();
        let left_pointer = self.is_pointer_operand(&value);
        let (pointer, index) = if left_pointer {
            let pointer = self.borrowed_pointer(value)?;
            self.lexer.expect_span(Token::Paren('['))?;
            let index = if pointer
                .constant_address
                .is_some_and(|address| address.has_static_lifetime && address.extent.is_none())
            {
                self.dynamic_shared_index()?
            } else {
                let index = self.expression(0)?;
                self.integral_operand(index)?
            };
            (pointer, index)
        } else {
            let index = self.integral_operand(value)?;
            self.lexer.expect_span(Token::Paren('['))?;
            let pointer = self.expression(0)?;
            (self.borrowed_pointer(pointer)?, index)
        };
        let end = self.lexer.expect_span(Token::Paren(']'))?;
        let pointer = self.offset_pointer(pointer, index, false, span.until(&end))?;
        self.pointer_reference(pointer)
            .map(ExpressionValue::Reference)
    }

    pub(super) fn pointer_binary(
        &mut self,
        left: ExpressionValue,
        right: ExpressionValue,
        right_body: crate::Block,
        operator: BinaryOperator,
    ) -> Result<ExpressionResult, ParseError> {
        let span = left.span().until(&right.span());
        let left_pointer = self.is_pointer_operand(&left);
        let right_pointer = self.is_pointer_operand(&right);
        if matches!(operator, BinaryOperator::Equal | BinaryOperator::NotEqual) {
            return self.pointer_null_comparison(left, right, right_body, operator, span);
        }
        if !matches!(operator, BinaryOperator::Add | BinaryOperator::Subtract)
            || (left_pointer && right_pointer)
            || (operator == BinaryOperator::Subtract && right_pointer)
        {
            return Err(ParseError {
                message: String::from("unsupported CUDA pointer arithmetic"),
                span,
            });
        }
        let pointer = if left_pointer {
            let pointer = self.borrowed_pointer(left)?;
            let pure_offset = pointer
                .constant_address
                .is_some_and(|address| address.has_static_lifetime && address.extent.is_none())
                && self.dynamic_shared_index_is_pure(&right_body)?;
            self.append_block(right_body);
            let mut offset = self.integral_operand(right)?;
            offset.constant.is_discardable |= pure_offset;
            self.offset_pointer(pointer, offset, operator == BinaryOperator::Subtract, span)?
        } else {
            let offset = self.integral_operand(left)?;
            self.append_block(right_body);
            let pointer = self.borrowed_pointer(right)?;
            self.offset_pointer(pointer, offset, false, span)?
        };
        self.pointer_result(pointer)
    }

    pub(super) fn pointer_type(
        &mut self,
        pointee: Handle<Type>,
        span: Span,
    ) -> Result<TypeResolution, ParseError> {
        if self.is_incomplete_array(pointee) {
            self.activate_parameter_expansion(span)?;
            self.prepare_parameter_bindings(span)?;
            self.parameter_expansion_budget.charge_nodes(1, span)?;
            self.parameter_expansion_budget
                .charge_slice::<(Type, Span)>(1, span)?;
        }
        let space = self.source_pointer_space(pointee);
        Ok(TypeResolution::Handle(self.module.types.insert(
            Type {
                name: None,
                inner: TypeInner::Pointer {
                    base: pointee,
                    space,
                },
            },
            span,
        )))
    }

    pub(super) fn query_parameter_pointer_type(
        &mut self,
        pointee: Handle<Type>,
        span: Span,
    ) -> Result<Handle<Type>, ParseError> {
        self.parameter_expansion_budget.charge_work(1, span)?;
        let ty = Type {
            name: None,
            inner: TypeInner::Pointer {
                base: pointee,
                space: self.source_pointer_space(pointee),
            },
        };
        if let Some(handle) = self.module.types.get(&ty) {
            return Ok(handle);
        }
        self.parameter_expansion_budget.charge_nodes(1, span)?;
        self.parameter_expansion_budget
            .charge_slice::<(Type, Span)>(1, span)?;
        Ok(self.module.types.insert(ty, span))
    }

    pub(super) fn source_pointer_space(&self, pointee: Handle<Type>) -> AddressSpace {
        if self.is_incomplete_array(pointee) {
            // Source descriptors need a valid address space even before pointer lowering.
            AddressSpace::Storage {
                access: StorageAccess::LOAD | StorageAccess::STORE,
            }
        } else {
            AddressSpace::Function
        }
    }

    pub(super) fn source_pointer_pointee(&self, ty: &TypeResolution) -> Option<Handle<Type>> {
        let inner = match *ty {
            TypeResolution::Handle(handle) => &self.module.types.get_handle(handle).ok()?.inner,
            TypeResolution::Value(ref inner) => inner,
        };
        let &TypeInner::Pointer { base, space } = inner else {
            return None;
        };
        self.module.types.check_contains_handle(base).ok()?;
        (space == self.source_pointer_space(base)).then_some(base)
    }

    pub(super) fn pointer_pointee_compatible(
        &self,
        physical: Handle<Type>,
        source: Handle<Type>,
    ) -> bool {
        let (Ok(physical_type), Ok(source_type)) = (
            self.module.types.get_handle(physical),
            self.module.types.get_handle(source),
        ) else {
            return false;
        };
        if physical == source {
            return true;
        }
        matches!(
            (&physical_type.inner, &source_type.inner),
            (
                TypeInner::Array { base: physical_base, size: ArraySize::Constant(_), stride: physical_stride },
                TypeInner::Array { base: source_base, size: ArraySize::Dynamic, stride: source_stride }
            ) if physical_base == source_base && physical_stride == source_stride
        )
    }

    pub(super) fn pointer_validation_type(
        &mut self,
        ty: &TypeResolution,
        span: Span,
    ) -> Result<Handle<Type>, ParseError> {
        if let TypeInner::Array {
            base,
            size: ArraySize::Dynamic,
            ..
        } = *ty.inner_with(&self.module.types)
        {
            self.activate_parameter_expansion(span)?;
            self.prepare_parameter_bindings(span)?;
            // Validation slots are sized while source accesses retain their unknown bound.
            self.array_type(
                base,
                ArraySize::Constant(core::num::NonZeroU32::new(1).unwrap()),
                span,
                span,
            )
        } else {
            Ok(self.type_handle(ty, span))
        }
    }

    fn pointer_validation_type_matches(
        &self,
        source: &TypeResolution,
        physical: Handle<Type>,
    ) -> bool {
        let Ok(physical_type) = self.module.types.get_handle(physical) else {
            return false;
        };
        let source_inner = match *source {
            TypeResolution::Handle(handle) => match self.module.types.get_handle(handle) {
                Ok(ty) => &ty.inner,
                Err(_) => return false,
            },
            TypeResolution::Value(ref inner) => inner,
        };
        if let &TypeInner::Array {
            base,
            size: ArraySize::Dynamic,
            stride,
        } = source_inner
        {
            return matches!(physical_type.inner, TypeInner::Array { base: actual_base, size: ArraySize::Constant(count), stride: actual_stride } if actual_base == base && count.get() == 1 && actual_stride == stride);
        }
        self.module
            .compare_types(source, &TypeResolution::Handle(physical))
    }

    pub(super) fn retain_pointer_expression(
        &mut self,
        kind: PointerExpressionKind,
        pointee: Handle<Type>,
        span: Span,
    ) -> Result<Handle<PointerExpression>, ParseError> {
        self.activate_parameter_expansion(span)?;
        self.prepare_parameter_bindings(span)?;
        let depth = match kind {
            PointerExpressionKind::Offset { base, .. }
            | PointerExpressionKind::ArrayView { base } => {
                self.function.pointers.expressions[base].depth + 1
            }
            PointerExpressionKind::Select { accept, reject, .. } => {
                1 + self.function.pointers.expressions[accept]
                    .depth
                    .max(self.function.pointers.expressions[reject].depth)
            }
            _ => 1,
        };
        if depth > 64 {
            return Err(ParseError {
                message: String::from("CUDA pointer expression nesting limit exceeded"),
                span,
            });
        }
        self.parameter_expansion_budget.charge_nodes(1, span)?;
        self.parameter_expansion_budget
            .charge_slice::<(PointerExpression, Span)>(1, span)?;
        Ok(self.function.pointers.expressions.append(
            PointerExpression {
                kind,
                pointee,
                depth,
            },
            span,
        ))
    }

    pub(super) fn parameter_pointer(
        &mut self,
        index: u32,
        ty: &TypeResolution,
        qualifiers: Qualifiers,
        span: Span,
    ) -> Result<PointerValue, ParseError> {
        let TypeInner::Pointer { base, .. } = *ty.inner_with(&self.module.types) else {
            return Err(ParseError {
                message: String::from("expected a CUDA source pointer type"),
                span,
            });
        };
        let expression =
            self.retain_pointer_expression(PointerExpressionKind::Parameter(index), base, span)?;
        Ok(PointerValue {
            expression,
            ty: ty.clone(),
            qualifiers,
            span,
            constant: ConstantValue {
                literal: None,
                is_discardable: true,
                is_null_pointer_constant: false,
            },
            constant_address: None,
            category: PointerValueCategory::Value { position: None },
        })
    }

    pub(super) fn pointer_rvalue(
        &mut self,
        mut pointer: PointerValue,
    ) -> Result<PointerValue, ParseError> {
        if let PointerValueCategory::Variable { binding, .. } = pointer.category {
            let pointee = self.function.pointers.expressions[pointer.expression].pointee;
            let snapshot = self.pointer_cell(
                pointee,
                pointer.qualifiers,
                PointerCellKind::Snapshot,
                pointer.span,
            )?;
            self.pointer_operation(
                PointerOperation::Capture {
                    destination: snapshot,
                    source: binding,
                },
                pointer.span,
            )?;
            pointer.expression = self.retain_pointer_expression(
                PointerExpressionKind::Snapshot(snapshot),
                pointee,
                pointer.span,
            )?;
            pointer.constant = ConstantValue::default();
            pointer.constant_address = None;
            pointer.category = PointerValueCategory::Value { position: None };
        }
        Ok(pointer)
    }

    pub(super) fn borrowed_pointer(
        &mut self,
        value: ExpressionValue,
    ) -> Result<PointerValue, ParseError> {
        match value {
            ExpressionValue::Pointer(pointer) => self.pointer_rvalue(*pointer),
            ExpressionValue::Reference(reference)
                if matches!(
                    *reference.ty.inner_with(&self.module.types),
                    TypeInner::Array { .. }
                ) =>
            {
                self.decay_array(reference)
            }
            value => Err(ParseError {
                message: String::from("expected a borrowed CUDA pointer or array lvalue"),
                span: value.span(),
            }),
        }
    }

    pub(super) fn is_pointer_operand(&self, value: &ExpressionValue) -> bool {
        matches!(value, ExpressionValue::Pointer(_))
            || matches!(value.source_type(), SourceType::Shader(ty) if matches!(*ty.inner_with(&self.module.types), TypeInner::Array { .. }))
    }

    pub(super) fn decay_array(
        &mut self,
        reference: ReferenceValue,
    ) -> Result<PointerValue, ParseError> {
        let TypeInner::Array { base, .. } = *reference.ty.inner_with(&self.module.types) else {
            return Err(ParseError {
                message: String::from("pointer decay requires an array lvalue"),
                span: reference.span,
            });
        };
        let span = reference.span;
        let qualifiers = reference.qualifiers;
        let dynamic = self.reference_is_dynamic_shared(&reference)?;
        let address_kind = self.reference_address_kind(&reference)?;
        let constant_address = if let Some(address_kind) = address_kind {
            match *reference.ty.inner_with(&self.module.types) {
                TypeInner::Array {
                    size: ArraySize::Constant(extent),
                    ..
                } => Some(ConstantPointerAddress {
                    extent: (!dynamic).then_some(extent.get()),
                    offset: Some(0),
                    has_static_lifetime: address_kind == ReferenceAddressKind::Static,
                }),
                _ => None,
            }
        } else {
            None
        };
        let constant = ConstantValue {
            literal: None,
            is_discardable: constant_address.is_some(),
            is_null_pointer_constant: false,
        };
        let binding = self.freeze_reference(reference)?;
        let expression =
            self.retain_pointer_expression(PointerExpressionKind::Array(binding), base, span)?;
        let ty = self.pointer_type(base, span)?;
        Ok(PointerValue {
            expression,
            ty,
            qualifiers,
            span,
            constant,
            constant_address,
            category: PointerValueCategory::Value { position: None },
        })
    }

    pub(super) fn address_of(
        &mut self,
        value: ExpressionValue,
        span: Span,
    ) -> Result<PointerValue, ParseError> {
        let ExpressionValue::Reference(reference) = value else {
            return Err(ParseError {
                message: String::from("address-of requires an object lvalue"),
                span,
            });
        };
        if let Reference::PointerAccess(access) = reference.reference {
            self.charge_pointer_access_clone(access, span)?;
            let access = self.function.pointers.accesses[access].clone();
            if access.projections.is_empty() {
                let mut pointer = access.pointer;
                pointer.span = span;
                // Assignment and prefix update results still evaluate their writes.
                pointer.constant.is_discardable &= reference.discard_read;
                return Ok(pointer);
            }
        }
        let pointee = self.type_handle(&reference.ty, span);
        let qualifiers = reference.qualifiers;
        let dynamic = self.reference_is_dynamic_shared(&reference)?;
        let constant_address = self
            .reference_address_kind(&reference)?
            .map(|address_kind| ConstantPointerAddress {
                extent: (!dynamic).then_some(1),
                offset: Some(0),
                has_static_lifetime: address_kind == ReferenceAddressKind::Static,
            });
        let constant = ConstantValue {
            literal: None,
            is_discardable: constant_address.is_some(),
            is_null_pointer_constant: false,
        };
        let binding = self.freeze_reference(reference)?;
        let expression =
            self.retain_pointer_expression(PointerExpressionKind::Address(binding), pointee, span)?;
        let ty = self.pointer_type(pointee, span)?;
        Ok(PointerValue {
            expression,
            ty,
            qualifiers,
            span,
            constant,
            constant_address,
            category: PointerValueCategory::Value { position: None },
        })
    }

    pub(super) fn offset_pointer(
        &mut self,
        pointer: PointerValue,
        offset: Value,
        subtract: bool,
        span: Span,
    ) -> Result<PointerValue, ParseError> {
        let pointee = self.function.pointers.expressions[pointer.expression].pointee;
        if self.is_incomplete_array(pointee) {
            return Err(ParseError {
                message: String::from("pointer arithmetic requires a complete array type"),
                span,
            });
        }
        let mut pointer = self.pointer_rvalue(pointer)?;
        let had_known_extent = pointer
            .constant_address
            .is_some_and(|address| address.extent.is_some());
        pointer.constant_address = pointer.constant_address.and_then(|address| {
            let delta = match offset.constant.literal {
                Some(Literal::I32(value)) => Some(i64::from(value)),
                Some(Literal::U32(value)) => Some(i64::from(value)),
                Some(Literal::I64(value)) => Some(value),
                Some(Literal::U64(value)) => i64::try_from(value).ok(),
                _ => None,
            };
            let position = address.offset.zip(delta).and_then(|(position, delta)| {
                if subtract {
                    position.checked_sub(delta)
                } else {
                    position.checked_add(delta)
                }
            });
            if let Some(extent) = address.extent {
                if !position.is_some_and(|position| position >= 0 && position <= i64::from(extent))
                {
                    return None;
                }
            }
            Some(ConstantPointerAddress {
                offset: position,
                ..address
            })
        });
        let narrow = if !had_known_extent || pointer.constant_address.is_some() {
            narrowed_pointer_offset_literal(offset.constant)
        } else {
            None
        };
        let offset_handle = match narrow {
            Some(literal) => self.materialize_literal(literal, offset.span)?,
            None => offset.handle,
        };
        let captured = self.freeze_reference_index(offset_handle, offset.span)?;
        let pointee = self.function.pointers.expressions[pointer.expression].pointee;
        pointer.expression = self.retain_pointer_expression(
            PointerExpressionKind::Offset {
                base: pointer.expression,
                offset: captured,
                subtract,
            },
            pointee,
            span,
        )?;
        pointer.span = span;
        pointer.constant = ConstantValue {
            literal: None,
            is_discardable: pointer.constant.is_discardable
                && offset.constant.is_discardable
                && pointer.constant_address.is_some(),
            is_null_pointer_constant: false,
        };
        Ok(pointer)
    }

    fn retain_pointer_access(
        &mut self,
        access: PointerAccess,
        span: Span,
    ) -> Result<ReferenceValue, ParseError> {
        self.parameter_expansion_budget.charge_nodes(1, span)?;
        self.parameter_expansion_budget
            .charge_slice::<(PointerAccess, Span)>(1, span)?;
        self.parameter_expansion_budget
            .charge_slice::<AddressProjection>(access.projections.len(), span)?;
        let pointer = &access.pointer;
        let qualifiers = pointer.qualifiers;
        let constant = ConstantValue {
            literal: None,
            is_discardable: pointer.constant.is_discardable
                && pointer.constant_address.is_some_and(|address| {
                    address.has_static_lifetime
                        && address.extent.is_none_or(|extent| {
                            address
                                .offset
                                .is_some_and(|offset| offset < i64::from(extent))
                        })
                }),
            is_null_pointer_constant: false,
        };
        let ty = access.ty.clone();
        let access = self.function.pointers.accesses.append(access, span);
        Ok(ReferenceValue {
            discard_read: true,
            reference: Reference::PointerAccess(access),
            qualifiers,
            ty,
            span,
            constant,
        })
    }

    pub(super) fn pointer_reference(
        &mut self,
        pointer: PointerValue,
    ) -> Result<ReferenceValue, ParseError> {
        let pointer = self.pointer_rvalue(pointer)?;
        let pointee = self.function.pointers.expressions[pointer.expression].pointee;
        let span = pointer.span;
        let discardable = pointer.constant.is_discardable
            && pointer.constant_address.is_some_and(|address| {
                address.has_static_lifetime
                    && address.extent.is_none_or(|extent| {
                        address
                            .offset
                            .is_some_and(|offset| offset < i64::from(extent))
                    })
            });
        let mut reference = self.retain_pointer_access(
            PointerAccess {
                pointer,
                projections: Vec::new(),
                ty: TypeResolution::Handle(pointee),
                requires_read_only_storage: false,
            },
            span,
        )?;
        reference.constant.is_discardable = discardable;
        Ok(reference)
    }

    pub(super) fn read_only_storage_load(
        &mut self,
        argument: CapturedArgument,
        span: Span,
    ) -> Result<Value, ParseError> {
        self.append_block(argument.body);
        let operand = argument.value.require_value()?;
        if operand.is_null_pointer_constant() {
            return Err(read_only_storage_error(span));
        }
        let mut pointer = self.borrowed_pointer(operand)?;
        pointer.span = span;
        let mut reference = self.pointer_reference(pointer)?;
        let Reference::PointerAccess(access) = reference.reference else {
            unreachable!();
        };
        self.function.pointers.accesses[access].requires_read_only_storage = true;
        reference.constant = ConstantValue::default();
        self.rvalue(ExpressionValue::Reference(reference))
    }

    pub(super) fn project_pointer_access(
        &mut self,
        access: Handle<PointerAccess>,
        projection: AddressProjection,
        ty: &TypeResolution,
        constant: ConstantValue,
        span: Span,
    ) -> Result<ReferenceValue, ParseError> {
        self.charge_pointer_access_clone(access, span)?;
        let mut access = self.function.pointers.accesses[access].clone();
        access.pointer.constant = access.pointer.constant.after(constant);
        access.projections.push(projection);
        access.ty = ty.clone();
        let mut reference = self.retain_pointer_access(access, span)?;
        reference.constant = constant;
        Ok(reference)
    }

    pub(super) fn sequence_value(
        &mut self,
        value: &mut ExpressionValue,
        earlier: ConstantValue,
    ) -> Result<(), ParseError> {
        match *value {
            ExpressionValue::NullPointer(ref mut value) => {
                value.is_constant &= earlier.is_discardable;
                value.constant = value.constant.after(earlier);
            }
            ExpressionValue::Plain(ref mut value) => value.constant = value.constant.after(earlier),
            ExpressionValue::Pointer(ref mut pointer) => {
                pointer.constant = pointer.constant.after(earlier)
            }
            ExpressionValue::Reference(ref mut reference) => {
                if !earlier.is_discardable {
                    if let Reference::PointerAccess(access) = reference.reference {
                        self.charge_pointer_access_clone(access, reference.span)?;
                        let mut access = self.function.pointers.accesses[access].clone();
                        access.pointer.constant = access.pointer.constant.after(earlier);
                        let sequenced = self.retain_pointer_access(access, reference.span)?;
                        reference.reference = sequenced.reference;
                    }
                }
                reference.constant = reference.constant.after(earlier);
            }
        }
        Ok(())
    }

    pub(super) fn validation_pointer(
        &mut self,
        access: Handle<PointerAccess>,
        span: Span,
    ) -> Result<Handle<Expression>, ParseError> {
        if let Some(&local) = self.function.pointers.access_addresses.get(&access) {
            return self.append(Expression::LocalVariable(local), span);
        }
        let ty = self.function.pointers.accesses[access].ty.clone();
        let physical = self.pointer_validation_type(&ty, span)?;
        let pointer = self.temporary_pointer(&TypeResolution::Handle(physical), span)?;
        let Expression::LocalVariable(local) = self.function.ir.expressions[pointer] else {
            unreachable!()
        };
        self.parameter_expansion_budget
            .charge_map_entry::<Handle<LocalVariable>, Handle<PointerAccess>>(2, span)?;
        self.function
            .pointers
            .validation_addresses
            .insert(local, access);
        self.function
            .pointers
            .access_addresses
            .insert(access, local);
        Ok(pointer)
    }

    pub(super) fn select_pointer(
        &mut self,
        condition: Value,
        accept: ExpressionValue,
        accept_body: crate::Block,
        reject: ExpressionValue,
        reject_body: crate::Block,
        span: Span,
    ) -> Result<PointerValue, ParseError> {
        self.activate_parameter_expansion(span)?;
        self.prepare_parameter_bindings(span)?;
        let null_operand = if accept.is_null_pointer_constant() {
            Some(&reject)
        } else if reject.is_null_pointer_constant() {
            Some(&accept)
        } else {
            None
        };
        let null_target = if let Some(other) = null_operand {
            Some(match *other.shader_type()?.inner_with(&self.module.types) {
                TypeInner::Array { base, .. } => self.pointer_type(base, span)?,
                _ => other.shader_type()?.clone(),
            })
        } else {
            None
        };
        let source_type = |value: &ExpressionValue| match *value {
            ExpressionValue::Pointer(ref pointer) => self
                .source_pointer_pointee(&pointer.ty)
                .map(|pointee| (pointee, pointer.qualifiers)),
            ExpressionValue::Reference(ref reference) => {
                match *reference.ty.inner_with(&self.module.types) {
                    TypeInner::Array { base, .. } => Some((base, reference.qualifiers)),
                    _ => None,
                }
            }
            _ => None,
        };
        let common_target = match (source_type(&accept), source_type(&reject)) {
            (Some((accept, accept_qualifiers)), Some((reject, reject_qualifiers)))
                if accept != reject =>
            {
                let pointee = if self.pointer_pointee_compatible(accept, reject) {
                    Some(reject)
                } else if self.pointer_pointee_compatible(reject, accept) {
                    Some(accept)
                } else {
                    None
                };
                match pointee {
                    Some(pointee) => Some((
                        self.pointer_type(pointee, span)?,
                        accept_qualifiers.union(reject_qualifiers),
                    )),
                    None => None,
                }
            }
            _ => None,
        };
        let variable = matches!((&accept, &reject), (ExpressionValue::Pointer(accept), ExpressionValue::Pointer(reject)) if matches!(accept.category, PointerValueCategory::Variable { .. }) && matches!(reject.category, PointerValueCategory::Variable { .. }) && accept.qualifiers == reject.qualifiers && self.source_types_equal(&accept.ty, &reject.ty));
        let selector = self.temporary_pointer(&scalar_resolution(Scalar::U32), span)?;
        let selected = self.temporary_pointer(&scalar_resolution(Scalar::U32), span)?;
        let mut addresses = Vec::new();
        let mut branch = |parser: &mut Self, value, body, tag| {
            parser.capture_block(|parser| {
                parser.append_block(body);
                let pointer = if variable {
                    let ExpressionValue::Pointer(pointer) = value else {
                        unreachable!()
                    };
                    *pointer
                } else if let Some((ref target, qualifiers)) = common_target {
                    parser.convert_pointer(value, target, qualifiers, span)?
                } else if let Some(ref target) = null_target {
                    let qualifiers = match value {
                        ExpressionValue::Pointer(ref pointer) => pointer.qualifiers,
                        ExpressionValue::Reference(ref reference) => reference.qualifiers,
                        ExpressionValue::Plain(_) | ExpressionValue::NullPointer(_) => {
                            Qualifiers::NONE
                        }
                    };
                    parser.convert_pointer(value, target, qualifiers, span)?
                } else {
                    parser.borrowed_pointer(value)?
                };
                match pointer.category {
                    PointerValueCategory::Variable { binding, .. } => {
                        parser.with_bound_target(binding, span, &mut |parser, address| {
                            parser
                                .parameter_expansion_budget
                                .charge_slice::<Handle<BoundAddress>>(1, span)?;
                            addresses.push(address);
                            let value = parser.append(
                                Expression::Literal(Literal::U32(address.index() as u32)),
                                span,
                            )?;
                            parser.generated_pointer_statement(
                                Statement::Store {
                                    pointer: selected,
                                    value,
                                },
                                span,
                            )
                        })?;
                    }
                    PointerValueCategory::Value { position } => {
                        let value = parser.load_pointer_position(position, span)?;
                        parser.generated_pointer_statement(
                            Statement::Store {
                                pointer: selected,
                                value,
                            },
                            span,
                        )?;
                    }
                }
                let value = parser.append(Expression::Literal(Literal::U32(tag)), span)?;
                parser.parameter_expansion_budget.charge_nodes(1, span)?;
                parser
                    .parameter_expansion_budget
                    .charge_slice::<(Statement, Span)>(1, span)?;
                parser.push_statement(
                    Statement::Store {
                        pointer: selector,
                        value,
                    },
                    span,
                );
                Ok(pointer)
            })
        };
        let (accept, accept_body) = branch(self, accept, accept_body, 1)?;
        let (reject, reject_body) = branch(self, reject, reject_body, 0)?;
        if !self.source_types_equal(&accept.ty, &reject.ty) {
            return Err(ParseError {
                message: String::from("conditional pointer arms require the same pointee type"),
                span,
            });
        }
        let constant = match condition.constant.literal {
            Some(Literal::Bool(true)) => accept.constant,
            Some(Literal::Bool(false)) => reject.constant,
            _ => ConstantValue::default(),
        };
        let constant_address = match condition.constant.literal {
            Some(Literal::Bool(true)) => accept.constant_address,
            Some(Literal::Bool(false)) => reject.constant_address,
            _ => None,
        };
        self.parameter_expansion_budget.charge_nodes(1, span)?;
        self.parameter_expansion_budget
            .charge_slice::<(Statement, Span)>(1, span)?;
        self.push_statement(
            Statement::If {
                condition: condition.handle,
                accept: accept_body,
                reject: reject_body,
            },
            span,
        );
        let pointee = self.function.pointers.expressions[accept.expression].pointee;
        let expression = self.retain_pointer_expression(
            PointerExpressionKind::Select {
                selector,
                accept: accept.expression,
                reject: reject.expression,
            },
            pointee,
            span,
        )?;
        let category = if variable {
            let sorting_work = addresses
                .len()
                .saturating_mul((usize::BITS - addresses.len().leading_zeros()) as usize + 1);
            self.parameter_expansion_budget
                .charge_work(sorting_work, span)?;
            addresses.sort_unstable_by_key(|address| address.index());
            addresses.dedup();
            self.parameter_expansion_budget
                .charge_slice::<BoundTarget>(addresses.len(), span)?;
            let targets = addresses
                .into_iter()
                .map(|address| BoundTarget {
                    selector: address.index() as u32,
                    address,
                })
                .collect();
            let binding = self.retain_bound_reference(Some(selected), targets, span)?;
            let writable = matches!(
                accept.category,
                PointerValueCategory::Variable { writable: true, .. }
            ) && matches!(
                reject.category,
                PointerValueCategory::Variable { writable: true, .. }
            );
            PointerValueCategory::Variable { binding, writable }
        } else {
            PointerValueCategory::Value {
                position: Some(selected),
            }
        };
        Ok(PointerValue {
            expression,
            ty: accept.ty,
            qualifiers: accept.qualifiers.union(reject.qualifiers),
            span,
            constant,
            constant_address,
            category,
        })
    }

    fn pointer_origin_is_known(
        &mut self,
        expression: Handle<PointerExpression>,
        requires_read_only_storage: bool,
        span: Span,
    ) -> Result<bool, ParseError> {
        self.parameter_expansion_budget.charge_work(1, span)?;
        match self.function.pointers.expressions[expression].kind.clone() {
            PointerExpressionKind::Null if requires_read_only_storage => {
                Err(read_only_storage_error(span))
            }
            PointerExpressionKind::Null
            | PointerExpressionKind::Parameter(_)
            | PointerExpressionKind::Object(_)
            | PointerExpressionKind::Snapshot(_) => Ok(false),
            PointerExpressionKind::Offset { base, .. }
            | PointerExpressionKind::ArrayView { base } => {
                self.pointer_origin_is_known(base, requires_read_only_storage, span)
            }
            PointerExpressionKind::Select { accept, reject, .. } => Ok(self
                .pointer_origin_is_known(accept, requires_read_only_storage, span)?
                && self.pointer_origin_is_known(reject, requires_read_only_storage, span)?),
            PointerExpressionKind::Array(binding) | PointerExpressionKind::Address(binding) => {
                let view = self.bound_reference_view(binding, span)?;
                if requires_read_only_storage && view.is_nullable {
                    return Err(read_only_storage_error(span));
                }
                for target in view.targets {
                    let root = self.function.bound_addresses[target.address].root;
                    match self.function.ir.expressions[root] {
                        Expression::GlobalVariable(global) => {
                            if requires_read_only_storage
                                && !self.is_read_only_kernel_buffer(global)
                            {
                                return Err(read_only_storage_error(span));
                            }
                        }
                        Expression::LocalVariable(local)
                            if !self
                                .function
                                .pointers
                                .validation_addresses
                                .contains_key(&local) =>
                        {
                            if requires_read_only_storage {
                                return Err(read_only_storage_error(span));
                            }
                        }
                        _ => return Ok(false),
                    }
                }
                Ok(true)
            }
        }
    }

    fn is_read_only_kernel_buffer(&self, global: Handle<GlobalVariable>) -> bool {
        self.module.global_variables[global].space
            == AddressSpace::Storage {
                access: StorageAccess::LOAD,
            }
            && !self.constant_memory.globals.contains(&global)
    }

    pub(super) fn materialize_pointer_reference(
        &mut self,
        reference: ReferenceValue,
    ) -> Result<ReferenceValue, ParseError> {
        let Reference::PointerAccess(access) = reference.reference else {
            return Ok(reference);
        };
        self.charge_pointer_access_clone(access, reference.span)?;
        let access = self.function.pointers.accesses[access].clone();
        if !self.pointer_origin_is_known(
            access.pointer.expression,
            access.requires_read_only_storage,
            reference.span,
        )? {
            return Ok(reference);
        }
        let PointerValueCategory::Value { position } = access.pointer.category else {
            return Err(ParseError {
                message: String::from("unresolved CUDA pointer object"),
                span: reference.span,
            });
        };
        let offset = position
            .map(|pointer| self.append(Expression::Load { pointer }, reference.span))
            .transpose()?;
        let root =
            self.resolve_pointer_expression(access.pointer.expression, offset, reference.span)?;
        let mut binding = self.freeze_reference(root)?;
        for projection in access.projections {
            binding = self.project_bound_reference(binding, projection, reference.span)?;
        }
        Ok(ReferenceValue {
            discard_read: true,
            reference: Reference::Bound(binding),
            ..reference
        })
    }

    fn address_root_type(&self, root: Handle<Expression>) -> Option<Handle<Type>> {
        match self.function.ir.expressions[root] {
            Expression::LocalVariable(local) => Some(self.function.ir.local_variables[local].ty),
            Expression::GlobalVariable(global) => Some(self.module.global_variables[global].ty),
            _ => None,
        }
    }

    fn projected_address_type(
        &mut self,
        ty: Handle<Type>,
        projection: &AddressProjection,
        span: Span,
    ) -> Result<Handle<Type>, ParseError> {
        match self.module.types[ty].inner {
            TypeInner::Array { base, .. } => Ok(base),
            TypeInner::Struct { ref members, .. } => match *projection {
                AddressProjection::Field(index) => members
                    .get(index as usize)
                    .map(|member| member.ty)
                    .ok_or_else(|| ParseError {
                        message: String::from("invalid CUDA address field"),
                        span,
                    }),
                AddressProjection::Index(_) => Err(ParseError {
                    message: String::from("invalid CUDA structure address index"),
                    span,
                }),
            },
            TypeInner::Vector { scalar, .. } => {
                Ok(self.type_handle(&scalar_resolution(scalar), span))
            }
            _ => Err(ParseError {
                message: String::from("invalid CUDA address projection"),
                span,
            }),
        }
    }

    fn resolve_pointer_expression(
        &mut self,
        expression: Handle<PointerExpression>,
        offset: Option<Handle<Expression>>,
        span: Span,
    ) -> Result<ReferenceValue, ParseError> {
        self.parameter_expansion_budget.charge_work(1, span)?;
        let source = self.function.pointers.expressions[expression].clone();
        let ty = TypeResolution::Handle(source.pointee);
        match source.kind {
            PointerExpressionKind::ArrayView { base } => {
                let mut reference = self.resolve_pointer_expression(base, offset, span)?;
                reference.ty = ty;
                Ok(reference)
            }
            PointerExpressionKind::Null
            | PointerExpressionKind::Parameter(_)
            | PointerExpressionKind::Object(_)
            | PointerExpressionKind::Snapshot(_) => Err(ParseError {
                message: String::from("unresolved CUDA pointer parameter"),
                span,
            }),
            PointerExpressionKind::Offset {
                base,
                offset: captured,
                subtract,
            } => {
                let value = self.append(Expression::Load { pointer: captured }, span)?;
                let offset = if subtract {
                    let left = match offset {
                        Some(value) => value,
                        None => self.append(Expression::Literal(Literal::U32(0)), span)?,
                    };
                    self.append(
                        Expression::Binary {
                            op: BinaryOperator::Subtract,
                            left,
                            right: value,
                        },
                        span,
                    )?
                } else if let Some(left) = offset {
                    self.append(
                        Expression::Binary {
                            op: BinaryOperator::Add,
                            left,
                            right: value,
                        },
                        span,
                    )?
                } else {
                    value
                };
                self.resolve_pointer_expression(base, Some(offset), span)
            }
            PointerExpressionKind::Select {
                selector,
                accept,
                reject,
            } => {
                let selector = self.append(Expression::Load { pointer: selector }, span)?;
                let zero = self.append(Expression::Literal(Literal::U32(0)), span)?;
                let condition = self.append(
                    Expression::Binary {
                        op: BinaryOperator::NotEqual,
                        left: selector,
                        right: zero,
                    },
                    span,
                )?;
                let (accept, accept_body) = self.capture_block(|parser| {
                    parser.resolve_pointer_expression(accept, offset, span)
                })?;
                let (reject, reject_body) = self.capture_block(|parser| {
                    parser.resolve_pointer_expression(reject, offset, span)
                })?;
                self.parameter_expansion_budget.charge_nodes(1, span)?;
                self.parameter_expansion_budget
                    .charge_slice::<Option<ConditionalReference>>(1, span)?;
                let handle = self.function.conditional_references.append(
                    Some(ConditionalReference {
                        condition,
                        constant_condition: None,
                        accept: ReferenceBranch {
                            body: accept_body,
                            reference: accept,
                        },
                        reject: ReferenceBranch {
                            body: reject_body,
                            reference: reject,
                        },
                        depth: source.depth,
                    }),
                    span,
                );
                Ok(ReferenceValue {
                    discard_read: true,
                    reference: Reference::Conditional(handle),
                    qualifiers: Qualifiers::NONE,
                    ty,
                    span,
                    constant: ConstantValue::default(),
                })
            }
            kind @ (PointerExpressionKind::Array(_) | PointerExpressionKind::Address(_)) => {
                let is_array = matches!(kind, PointerExpressionKind::Array(_));
                let (PointerExpressionKind::Array(binding)
                | PointerExpressionKind::Address(binding)) = kind
                else {
                    unreachable!()
                };
                let view = self.bound_reference_view(binding, span)?;
                self.parameter_expansion_budget
                    .charge_slice::<BoundTarget>(view.targets.len(), span)?;
                let mut targets = Vec::with_capacity(view.targets.len());
                for target in view.targets {
                    let count = self.function.bound_addresses[target.address]
                        .projections
                        .len();
                    self.parameter_expansion_budget
                        .charge_work(count + 1, span)?;
                    self.parameter_expansion_budget
                        .charge_slice::<AddressProjection>(count + 1, span)?;
                    let address = self.function.bound_addresses[target.address].clone();
                    let address = match self.analyze_pointer_origin(address, is_array, span)? {
                        PointerOrigin::Array {
                            mut address,
                            initial_index,
                        } => {
                            let initial = match initial_index {
                                Some(AddressProjection::Index(pointer)) => {
                                    Some(self.append(Expression::Load { pointer }, span)?)
                                }
                                Some(AddressProjection::Field(index)) => Some(
                                    self.append(Expression::Literal(Literal::U32(index)), span)?,
                                ),
                                None => None,
                            };
                            let index = match (initial, offset) {
                                (Some(left), Some(right)) => self.append(
                                    Expression::Binary {
                                        op: BinaryOperator::Add,
                                        left,
                                        right,
                                    },
                                    span,
                                )?,
                                (Some(value), None) | (None, Some(value)) => value,
                                (None, None) => {
                                    self.append(Expression::Literal(Literal::U32(0)), span)?
                                }
                            };
                            let index = self.freeze_reference_index(index, span)?;
                            address.projections.push(AddressProjection::Index(index));
                            address
                        }
                        PointerOrigin::Object(address) => address,
                    };
                    let address = self.retain_bound_address(address, span)?;
                    targets.push(BoundTarget {
                        selector: target.selector,
                        address,
                    });
                }
                let binding = self.retain_bound_reference(view.selector, targets, span)?;
                Ok(ReferenceValue {
                    discard_read: true,
                    reference: Reference::Bound(binding),
                    qualifiers: Qualifiers::NONE,
                    ty,
                    span,
                    constant: ConstantValue::default(),
                })
            }
        }
    }

    fn charge_pointer_access_clone(
        &mut self,
        access: Handle<PointerAccess>,
        span: Span,
    ) -> Result<(), ParseError> {
        let count = self.function.pointers.accesses[access].projections.len();
        self.parameter_expansion_budget
            .charge_work(count + 1, span)?;
        self.parameter_expansion_budget
            .charge_slice::<AddressProjection>(count + 1, span)
    }
}
