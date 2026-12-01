use super::*;

use core::num::NonZeroU32;

#[derive(Clone, Default)]
pub(super) struct ResultObjects {
    values: FastHashMap<Handle<Expression>, Handle<LocalVariable>>,
    destinations: FastHashMap<Handle<LocalVariable>, Handle<Expression>>,
}

impl ResultObjects {
    pub(super) fn is_empty(&self) -> bool {
        self.destinations.is_empty()
    }

    pub(super) fn redirects(&self, local: Handle<LocalVariable>) -> bool {
        self.destinations.contains_key(&local)
    }

    pub(super) fn initializes(
        &self,
        pointer: Handle<Expression>,
        value: Handle<Expression>,
    ) -> bool {
        self.values
            .get(&value)
            .and_then(|local| self.destinations.get(local))
            .is_some_and(|&destination| destination == pointer)
    }

    pub(super) fn inventory(
        &self,
        budget: &mut parameter_expansion::ExpansionBudget,
        span: Span,
    ) -> Result<(), ParseError> {
        budget.charge_nodes(self.values.len() + self.destinations.len(), span)?;
        budget.charge_map_entry::<Handle<Expression>, Handle<LocalVariable>>(
            self.values.len(),
            span,
        )?;
        budget.charge_map_entry::<Handle<LocalVariable>, Handle<Expression>>(
            self.destinations.len(),
            span,
        )?;
        budget.charge_work(self.values.len() + self.destinations.len(), span)
    }

    pub(super) fn destination(
        &self,
        local: Handle<LocalVariable>,
        expressions: &Arena<Expression>,
        budget: &mut parameter_expansion::ExpansionBudget,
        span: Span,
    ) -> Result<Option<Handle<Expression>>, ParseError> {
        let Some(&destination) = self.destinations.get(&local) else {
            return Ok(None);
        };
        let mut current = local;
        let mut remaining_depth = 64_usize;
        loop {
            let Some(&pointer) = self.destinations.get(&current) else {
                return Ok(Some(destination));
            };
            budget.charge_work(1, span)?;
            remaining_depth = remaining_depth
                .checked_sub(1)
                .ok_or_else(|| result_object_limit(span))?;
            let mut root = pointer;
            while let Expression::AccessIndex { base, .. } = expressions[root] {
                budget.charge_work(1, span)?;
                remaining_depth = remaining_depth
                    .checked_sub(1)
                    .ok_or_else(|| result_object_limit(span))?;
                root = base;
            }
            let Expression::LocalVariable(next) = expressions[root] else {
                return Err(ParseError {
                    message: String::from(
                        "CUDA result-object destinations require static local projections",
                    ),
                    span,
                });
            };
            if next == local {
                return Err(result_object_limit(span));
            }
            current = next;
        }
    }
}

fn result_object_limit(span: Span) -> ParseError {
    ParseError {
        message: String::from("CUDA result-object destination cycle or nesting limit exceeded"),
        span,
    }
}

#[derive(Clone, Copy, PartialEq)]
enum AggregateInitialization {
    Braced,
    Elided,
    ElidedParenthesized,
    Parenthesized,
    SingleExpression,
}

impl AggregateInitialization {
    const fn closing(self) -> Option<char> {
        match self {
            Self::Braced => Some('}'),
            Self::Parenthesized => Some(')'),
            Self::Elided | Self::ElidedParenthesized | Self::SingleExpression => None,
        }
    }

    const fn ordinary_conversions(self) -> bool {
        matches!(
            self,
            Self::Parenthesized | Self::ElidedParenthesized | Self::SingleExpression
        )
    }
}

impl Parser<'_> {
    pub(super) fn record_constructed_result(
        &mut self,
        value: Handle<Expression>,
        pointer: Handle<Expression>,
        span: Span,
    ) -> Result<(), ParseError> {
        self.activate_parameter_expansion(span)?;
        self.prepare_parameter_bindings(span)?;
        let Expression::LocalVariable(local) = self.function.ir.expressions[pointer] else {
            return Err(result_object_limit(span));
        };
        self.parameter_expansion_budget.charge_nodes(1, span)?;
        self.parameter_expansion_budget
            .charge_map_entry::<Handle<Expression>, Handle<LocalVariable>>(1, span)?;
        self.function.result_objects.values.insert(value, local);
        Ok(())
    }

    pub(super) fn store_initializer(
        &mut self,
        pointer: Handle<Expression>,
        value: Handle<Expression>,
        span: Span,
    ) -> Result<(), ParseError> {
        if let Some(&local) = self.function.result_objects.values.get(&value) {
            if let Some(&previous) = self.function.result_objects.destinations.get(&local) {
                if previous != pointer {
                    return Err(result_object_limit(span));
                }
            } else {
                self.parameter_expansion_budget.charge_nodes(1, span)?;
                self.parameter_expansion_budget
                    .charge_map_entry::<Handle<LocalVariable>, Handle<Expression>>(1, span)?;
                self.function
                    .result_objects
                    .destinations
                    .insert(local, pointer);
                self.function.result_objects.destination(
                    local,
                    &self.function.ir.expressions,
                    &mut self.parameter_expansion_budget,
                    span,
                )?;
            }
        }
        self.push_statement(Statement::Store { pointer, value }, span);
        Ok(())
    }

    pub(super) fn starts_list_initializer(&self) -> Result<bool, ParseError> {
        let mut lookahead = self.lexer.clone();
        lookahead.next_if(Token::Operation('='))?;
        Ok(lookahead.peek()?.0 == Token::Paren('{'))
    }

    pub(super) fn parenthesized_initializer(&mut self) -> Result<ExpressionValue, ParseError> {
        if declarations::parenthesized_function_declaration(self, self.lexer.clone())? {
            return self.fail("local function declarations are unsupported");
        }
        self.lexer.expect_span(Token::Paren('('))?;
        let value = self.expression(0)?;
        self.lexer.expect_span(Token::Paren(')'))?;
        Ok(value)
    }

    pub(super) fn value_initializer(
        &mut self,
        target: &TypeResolution,
    ) -> Result<Value, ParseError> {
        let has_equals = self.lexer.next_if(Token::Operation('='))?;
        if self.lexer.peek()?.0 == Token::Paren('{') {
            let span = self.lexer.peek()?.1;
            let scalar = self.require_source_scalar_type(target, span)?;
            return self.source_scalar_list_initializer(scalar, !has_equals);
        }
        let parenthesized = !has_equals && self.lexer.peek()?.0 == Token::Paren('(');
        let value = if parenthesized {
            self.parenthesized_initializer()?
        } else {
            if !has_equals {
                self.lexer.expect_span(Token::Operation('='))?;
            }
            self.expression(0)?
        };
        let constant = value.constant();
        let target_inner = target.inner_with(&self.module.types);
        let scalar = matches!(*target_inner, TypeInner::Scalar(_));
        let value = if constant.is_discardable
            && matches!(constant.literal, Some(Literal::I64(_) | Literal::U64(_)))
            && matches!(*target_inner, TypeInner::Scalar(Scalar::I32 | Scalar::U32))
        {
            let value = self.rvalue(value)?;
            self.narrow_exact_wide_integer(value, target)?.into()
        } else {
            value
        };
        if parenthesized && scalar {
            self.cast_value(value, target)
        } else {
            self.convert_value(value, target)
        }
    }

    pub(super) fn aggregate_initializer(
        &mut self,
        pointer: Handle<Expression>,
        specifier: TypeSpecifier,
        actual_ty: Handle<Type>,
        array_count: Option<NonZeroU32>,
    ) -> Result<(), ParseError> {
        let (initialization, span) = self.aggregate_initializer_opening(array_count.is_some())?;
        let closing = initialization.closing().unwrap();
        if array_count.is_some() {
            self.activate_parameter_expansion(span)?;
            self.prepare_parameter_bindings(span)?;
        }
        if self.lexer.next_if(Token::Paren(closing))? {
            if self.requires_default_constructor(actual_ty) {
                return self.store_default_initializer(pointer, actual_ty, span);
            }
            match self.module.types[actual_ty].inner {
                TypeInner::Array {
                    base,
                    size: ArraySize::Constant(count),
                    ..
                } if matches!(self.module.types[base].inner, TypeInner::Array { .. }) => {
                    self.zero_array_tail(pointer, base, 0, count, span)?;
                }
                _ => {
                    let value = self.append(Expression::ZeroValue(actual_ty), span)?;
                    self.push_statement(Statement::Store { pointer, value }, span);
                }
            }
            return Ok(());
        }

        let Some(array_count) = array_count else {
            if matches!(specifier, TypeSpecifier::Structure(_)) {
                return self.record_aggregate_initializer(pointer, actual_ty, true, span, None);
            }
            return self.vector_list_initializer(pointer, specifier, actual_ty, true, span);
        };
        let element_ty = match self.module.types[actual_ty].inner {
            TypeInner::Array { base, .. } => base,
            _ => return self.fail("expected an array initializer"),
        };
        let initialized_count = self.array_initializer_clauses(
            pointer,
            specifier,
            element_ty,
            Some(array_count),
            initialization,
            span,
        )?;
        let end = self.lexer.expect_span(Token::Paren(closing))?;
        if initialized_count < array_count.get() {
            self.zero_array_tail(
                pointer,
                element_ty,
                initialized_count,
                array_count,
                span.until(&end),
            )?;
        }
        Ok(())
    }

    pub(super) fn inferred_array_initializer(
        &mut self,
        pointer: Handle<Expression>,
        specifier: TypeSpecifier,
        element_ty: Handle<Type>,
    ) -> Result<NonZeroU32, ParseError> {
        let (initialization, span) = self.aggregate_initializer_opening(true)?;
        let closing = initialization.closing().unwrap();
        if self.lexer.peek()?.0 == Token::Paren(closing) {
            return self.fail("cannot infer an array bound from an empty initializer list");
        }
        let count = self.array_initializer_clauses(
            pointer,
            specifier,
            element_ty,
            None,
            initialization,
            span,
        )?;
        let end = self.lexer.expect_span(Token::Paren(closing))?;
        NonZeroU32::new(count).ok_or_else(|| ParseError {
            message: String::from("array initializer requires at least one element"),
            span: span.until(&end),
        })
    }

    fn aggregate_initializer_opening(
        &mut self,
        allow_parenthesized: bool,
    ) -> Result<(AggregateInitialization, Span), ParseError> {
        let has_equals = self.lexer.next_if(Token::Operation('='))?;
        if allow_parenthesized && !has_equals && self.lexer.peek()?.0 == Token::Paren('(') {
            if declarations::parenthesized_function_declaration(self, self.lexer.clone())? {
                return self.fail("local function declarations are unsupported");
            }
            let span = self.lexer.next()?.1;
            Ok((AggregateInitialization::Parenthesized, span))
        } else {
            let span = self.lexer.expect_span(Token::Paren('{'))?;
            Ok((AggregateInitialization::Braced, span))
        }
    }

    fn array_initializer_clauses(
        &mut self,
        pointer: Handle<Expression>,
        specifier: TypeSpecifier,
        element_ty: Handle<Type>,
        known_count: Option<NonZeroU32>,
        initialization: AggregateInitialization,
        span: Span,
    ) -> Result<u32, ParseError> {
        self.activate_parameter_expansion(span)?;
        self.prepare_parameter_bindings(span)?;
        self.function.expression_depth += 1;
        let result = if self.function.expression_depth > 64 {
            self.fail("CUDA initializer nesting limit exceeded")
        } else {
            self.array_initializer_clauses_inner(
                pointer,
                specifier,
                element_ty,
                known_count,
                initialization,
                span,
            )
        };
        self.function.expression_depth -= 1;
        result
    }

    fn array_initializer_clauses_inner(
        &mut self,
        pointer: Handle<Expression>,
        specifier: TypeSpecifier,
        element_ty: Handle<Type>,
        known_count: Option<NonZeroU32>,
        initialization: AggregateInitialization,
        span: Span,
    ) -> Result<u32, ParseError> {
        let mut initialized_count = 0;
        loop {
            if known_count.is_some_and(|count| initialized_count == count.get()) {
                return self.fail("too many array initializer clauses");
            }
            let element = self.append(
                Expression::AccessIndex {
                    base: pointer,
                    index: initialized_count,
                },
                span,
            )?;
            if initialization == AggregateInitialization::Parenthesized {
                self.record_initializer_clause(element, element_ty, None, initialization)?;
            } else {
                self.array_initializer_clause(element, specifier, element_ty)?;
            }
            initialized_count = initialized_count.checked_add(1).ok_or_else(|| ParseError {
                message: String::from("too many array initializer clauses"),
                span,
            })?;
            if initialization == AggregateInitialization::Elided
                && known_count.is_some_and(|count| initialized_count == count.get())
            {
                break;
            }
            if !self.lexer.next_if(Token::Separator(','))?
                || (initialization != AggregateInitialization::Parenthesized
                    && self.lexer.peek()?.0 == Token::Paren('}'))
            {
                break;
            }
        }
        Ok(initialized_count)
    }

    fn array_initializer_clause(
        &mut self,
        pointer: Handle<Expression>,
        specifier: TypeSpecifier,
        actual_ty: Handle<Type>,
    ) -> Result<(), ParseError> {
        if let TypeInner::Array {
            base,
            size: ArraySize::Constant(count),
            ..
        } = self.module.types[actual_ty].inner
        {
            let opening = self.lexer.peek()?.1;
            let has_braces = self.lexer.next_if(Token::Paren('{'))?;
            let initialized_count = if has_braces && self.lexer.next_if(Token::Paren('}'))? {
                0
            } else {
                let initialization = if has_braces {
                    AggregateInitialization::Braced
                } else {
                    AggregateInitialization::Elided
                };
                let initialized_count = self.array_initializer_clauses(
                    pointer,
                    specifier,
                    base,
                    Some(count),
                    initialization,
                    opening,
                )?;
                if has_braces {
                    self.lexer.expect_span(Token::Paren('}'))?;
                }
                initialized_count
            };
            if initialized_count < count.get() {
                self.zero_array_tail(pointer, base, initialized_count, count, opening)?;
            }
        } else {
            match specifier {
                TypeSpecifier::Array(_) => {
                    self.record_initializer_clause(
                        pointer,
                        actual_ty,
                        None,
                        AggregateInitialization::Braced,
                    )?;
                }
                TypeSpecifier::TemplateParameter(_) => {
                    return self.fail("dependent type requires an instantiation");
                }
                TypeSpecifier::Scalar(_) | TypeSpecifier::Long { .. } => {
                    let value =
                        self.source_scalar_initializer_clause(specifier.source_scalar().unwrap())?;
                    self.push_statement(
                        Statement::Store {
                            pointer,
                            value: value.handle,
                        },
                        value.span,
                    );
                }
                TypeSpecifier::Vector { .. } => {
                    let opening = self.lexer.peek()?.1;
                    let has_braces = self.lexer.next_if(Token::Paren('{'))?;
                    self.vector_list_initializer(
                        pointer, specifier, actual_ty, has_braces, opening,
                    )?;
                }
                TypeSpecifier::Dim3 | TypeSpecifier::Structure(_) => {
                    let opening = self.lexer.peek()?.1;
                    let has_braces = self.lexer.next_if(Token::Paren('{'))?;
                    self.record_aggregate_initializer(
                        pointer, actual_ty, has_braces, opening, None,
                    )?;
                }
                TypeSpecifier::ThreadBlock | TypeSpecifier::NullPointer => {
                    return self.fail("arrays of thread_block handles are unsupported");
                }
                TypeSpecifier::Pointer { .. } => {
                    return self.fail("arrays of pointers are unsupported");
                }
            }
        }
        Ok(())
    }

    pub(super) fn record_aggregate_initializer(
        &mut self,
        pointer: Handle<Expression>,
        ty: Handle<Type>,
        has_braces: bool,
        span: Span,
        pending_value: Option<Value>,
    ) -> Result<(), ParseError> {
        let initialization = if has_braces {
            AggregateInitialization::Braced
        } else {
            AggregateInitialization::Elided
        };
        self.initialize_aggregate(pointer, ty, initialization, span, pending_value)
            .map(|_| ())
    }

    pub(super) fn parenthesized_aggregate_initializer(
        &mut self,
        pointer: Handle<Expression>,
        ty: Handle<Type>,
        span: Span,
        pending_value: Option<Value>,
    ) -> Result<ConstantValue, ParseError> {
        if pending_value.is_none() && self.lexer.peek()?.0 == Token::Paren('{') {
            let mut lookahead = self.lexer.clone();
            if declarations::balanced(&mut lookahead, 0)?
                && lookahead.peek()?.0 == Token::Paren(')')
            {
                let target = TypeResolution::Handle(ty);
                let temporary = self.temporary_pointer(&target, span)?;
                let opening = self.lexer.expect_span(Token::Paren('{'))?;
                let constant = self.initialize_aggregate(
                    temporary,
                    ty,
                    AggregateInitialization::Braced,
                    opening,
                    None,
                )?;
                let end = self.lexer.expect_span(Token::Paren(')'))?;
                let value = self.load_pointer(temporary, &target, span.until(&end))?;
                self.record_constructed_result(value.handle, temporary, value.span)?;
                self.store_initializer(pointer, value.handle, value.span)?;
                return Ok(constant);
            }
        }
        self.initialize_aggregate(
            pointer,
            ty,
            AggregateInitialization::Parenthesized,
            span,
            pending_value,
        )
    }

    pub(super) fn aggregate_cast_value(
        &mut self,
        value: Value,
        target: &TypeResolution,
    ) -> Result<Value, ParseError> {
        let span = value.span;
        let ty = self.type_handle(target, span);
        let pointer = self.temporary_pointer(target, span)?;
        let constant = self.initialize_aggregate(
            pointer,
            ty,
            AggregateInitialization::SingleExpression,
            span,
            Some(value),
        )?;
        let mut value = self.load_pointer(pointer, target, span)?;
        self.record_constructed_result(value.handle, pointer, span)?;
        value.constant = constant;
        Ok(value)
    }

    fn initialize_aggregate(
        &mut self,
        pointer: Handle<Expression>,
        ty: Handle<Type>,
        initialization: AggregateInitialization,
        span: Span,
        pending_value: Option<Value>,
    ) -> Result<ConstantValue, ParseError> {
        self.activate_parameter_expansion(span)?;
        self.prepare_parameter_bindings(span)?;
        self.function.expression_depth += 1;
        let result = if self.function.expression_depth > 64 {
            self.fail("CUDA initializer nesting limit exceeded")
        } else {
            self.record_aggregate_initializer_inner(
                pointer,
                ty,
                initialization,
                span,
                pending_value,
            )
        };
        self.function.expression_depth -= 1;
        result
    }

    fn record_aggregate_initializer_inner(
        &mut self,
        pointer: Handle<Expression>,
        ty: Handle<Type>,
        initialization: AggregateInitialization,
        span: Span,
        pending_value: Option<Value>,
    ) -> Result<ConstantValue, ParseError> {
        if Some(ty) == self.dim3_type {
            let value = if initialization == AggregateInitialization::Braced {
                self.dim3_list_initializer(span, pending_value)?
            } else {
                let value = match pending_value {
                    Some(value) => value,
                    None => {
                        let value = self.expression(0)?;
                        self.rvalue(value)?
                    }
                };
                let span = value.span;
                self.construct_dim3(alloc::vec![value], false, span)?
            };
            self.push_statement(
                Statement::Store {
                    pointer,
                    value: value.handle,
                },
                value.span,
            );
            return Ok(value.constant);
        }
        let closing = initialization.closing();
        let is_empty = if let Some(closing) = closing {
            pending_value.is_none() && self.lexer.next_if(Token::Paren(closing))?
        } else {
            false
        };
        if is_empty {
            self.store_default_initializer(pointer, ty, span)?;
            return Ok(ConstantValue {
                literal: None,
                is_discardable: !self.requires_default_constructor(ty)
                    || self.const_default_constructible(ty),
                is_null_pointer_constant: false,
            });
        }
        let mut pending_value =
            if pending_value.is_some() || self.lexer.peek()?.0 == Token::Paren('{') {
                pending_value
            } else {
                let expression = self.expression(0)?;
                Some(self.rvalue(expression)?)
            };
        if let Some(ref value) = pending_value {
            if !matches!(self.module.types[ty].inner, TypeInner::Array { .. })
                && (self.source_types_equal(&value.ty, &TypeResolution::Handle(ty))
                    || (initialization != AggregateInitialization::Braced
                        && self.dimension_conversion(&value.ty, &TypeResolution::Handle(ty))))
            {
                let value = pending_value.take().unwrap();
                let value = self.convert_value(value.into(), &TypeResolution::Handle(ty))?;
                self.store_initializer(pointer, value.handle, value.span)?;
                if initialization == AggregateInitialization::Braced {
                    self.lexer.next_if(Token::Separator(','))?;
                }
                if let Some(closing) = closing {
                    self.lexer.expect_span(Token::Paren(closing))?;
                }
                return Ok(value.constant.non_literal());
            }
        }
        let count = match self.module.types[ty].inner {
            TypeInner::Struct { ref members, .. } => members.len() as u32,
            TypeInner::Array {
                size: ArraySize::Constant(count),
                ..
            } => count.get(),
            TypeInner::Vector { size, .. } => size as u32,
            _ => return self.fail("expected an aggregate initializer"),
        };
        let mut initialized_count = 0;
        let mut is_discardable = true;
        loop {
            let member_ty = self.record_initializer_member(ty, initialized_count, span);
            let member = self.append(
                Expression::AccessIndex {
                    base: pointer,
                    index: initialized_count,
                },
                span,
            )?;
            let constant = self.record_initializer_clause(
                member,
                member_ty,
                pending_value.take(),
                initialization,
            )?;
            is_discardable &= constant.is_discardable;
            initialized_count += 1;
            if initialized_count == count
                || initialization == AggregateInitialization::SingleExpression
            {
                break;
            }
            if !self.lexer.next_if(Token::Separator(','))?
                || (initialization != AggregateInitialization::Parenthesized
                    && self.lexer.peek()?.0 == Token::Paren('}'))
            {
                break;
            }
        }
        if let Some(closing) = closing {
            if initialization == AggregateInitialization::Braced && initialized_count == count {
                self.lexer.next_if(Token::Separator(','))?;
            }
            self.lexer.expect_span(Token::Paren(closing))?;
        }
        if let TypeInner::Array {
            base,
            size: ArraySize::Constant(count),
            ..
        } = self.module.types[ty].inner
        {
            if initialized_count < count.get() {
                self.zero_array_tail(pointer, base, initialized_count, count, span)?;
            }
        } else {
            for index in initialized_count..count {
                let member_ty = self.record_initializer_member(ty, index, span);
                let member = self.append(
                    Expression::AccessIndex {
                        base: pointer,
                        index,
                    },
                    span,
                )?;
                self.store_default_initializer(member, member_ty, span)?;
                is_discardable &= !self.requires_default_constructor(member_ty)
                    || self.const_default_constructible(member_ty);
            }
        }
        Ok(ConstantValue {
            literal: None,
            is_discardable,
            is_null_pointer_constant: false,
        })
    }

    fn record_initializer_member(
        &mut self,
        ty: Handle<Type>,
        index: u32,
        span: Span,
    ) -> Handle<Type> {
        match self.module.types[ty].inner {
            TypeInner::Struct { ref members, .. } => members[index as usize].ty,
            TypeInner::Array { base, .. } => base,
            TypeInner::Vector { scalar, .. } => self.scalar_handle(scalar, span),
            _ => unreachable!(),
        }
    }

    fn record_initializer_clause(
        &mut self,
        pointer: Handle<Expression>,
        ty: Handle<Type>,
        pending_value: Option<Value>,
        initialization: AggregateInitialization,
    ) -> Result<ConstantValue, ParseError> {
        let ordinary_conversions = initialization.ordinary_conversions()
            && (pending_value.is_some() || self.lexer.peek()?.0 != Token::Paren('{'));
        let value = if ordinary_conversions {
            let expression = match pending_value {
                Some(value) => value.into(),
                None => self.expression(0)?,
            };
            let target = TypeResolution::Handle(ty);
            if !matches!(self.module.types[ty].inner, TypeInner::Scalar(_))
                && !self.source_types_equal(expression.shader_type()?, &target)
                && !self.dimension_conversion(expression.shader_type()?, &target)
            {
                let initialization = if initialization == AggregateInitialization::SingleExpression
                {
                    AggregateInitialization::SingleExpression
                } else {
                    AggregateInitialization::ElidedParenthesized
                };
                let span = expression.span();
                let value = self.rvalue(expression)?;
                return self.initialize_aggregate(pointer, ty, initialization, span, Some(value));
            }
            self.convert_value(expression, &target)?
        } else if let Some(scalar) = self.source_scalar(&TypeResolution::Handle(ty)) {
            match pending_value {
                Some(value) => self.list_convert_source_scalar(value, scalar)?,
                None => self.source_scalar_initializer_clause(scalar)?,
            }
        } else {
            let opening = self.lexer.peek()?.1;
            let has_braces = pending_value.is_none() && self.lexer.next_if(Token::Paren('{'))?;
            let initialization = if has_braces {
                AggregateInitialization::Braced
            } else {
                AggregateInitialization::Elided
            };
            return self.initialize_aggregate(pointer, ty, initialization, opening, pending_value);
        };
        self.store_initializer(pointer, value.handle, value.span)?;
        Ok(value.constant)
    }

    fn scalar_initializer_clause(&mut self, scalar: Scalar) -> Result<Value, ParseError> {
        self.source_scalar_initializer_clause(SourceScalar::Scalar(scalar))
    }

    fn source_scalar_initializer_clause(
        &mut self,
        scalar: SourceScalar,
    ) -> Result<Value, ParseError> {
        if self.lexer.peek()?.0 == Token::Paren('{') {
            self.source_scalar_list_initializer(scalar, false)
        } else {
            let expression = self.expression(0)?;
            let value = self.rvalue(expression)?;
            self.list_convert_source_scalar(value, scalar)
        }
    }

    pub(super) fn zero_source_scalar_value(
        &mut self,
        scalar: SourceScalar,
        span: Span,
    ) -> Result<Value, ParseError> {
        let literal = Literal::zero(scalar.scalar()).ok_or_else(|| ParseError {
            message: String::from("unsupported scalar value initialization"),
            span,
        })?;
        let ty = self.source_scalar_resolution(scalar, span)?;
        Ok(Value {
            category: ValueCategory::Prvalue,
            qualifiers: Qualifiers::NONE,
            handle: self.append(Expression::Literal(literal), span)?,
            ty,
            span,
            constant: literal.into(),
        })
    }

    pub(super) fn source_scalar_list_initializer(
        &mut self,
        scalar: SourceScalar,
        direct: bool,
    ) -> Result<Value, ParseError> {
        let start = self.lexer.expect_span(Token::Paren('{'))?;
        let mut value = if self.lexer.peek()?.0 == Token::Paren('}') {
            self.zero_source_scalar_value(scalar, start)?
        } else {
            if self.lexer.peek()?.0 == Token::Paren('{') {
                return self.fail("nested scalar initializer lists are unsupported");
            }
            let expression = self.expression(0)?;
            let value = if direct && scalar.scalar() == Scalar::BOOL {
                if let ExpressionValue::NullPointer(value) = expression {
                    self.null_pointer_boolean(value)?
                } else {
                    let value = self.rvalue(expression)?;
                    self.list_convert_source_scalar(value, scalar)?
                }
            } else {
                let value = self.rvalue(expression)?;
                self.list_convert_source_scalar(value, scalar)?
            };
            self.lexer.next_if(Token::Separator(','))?;
            value
        };
        let end = self.lexer.expect_span(Token::Paren('}'))?;
        value.span = start.until(&end);
        Ok(value)
    }

    pub(super) fn list_convert_source_scalar(
        &mut self,
        value: Value,
        target: SourceScalar,
    ) -> Result<Value, ParseError> {
        let value = self.list_convert_scalar(value, target.scalar())?;
        self.convert_source_scalar(value.into(), target)
    }

    pub(super) fn list_convert_scalar(
        &mut self,
        value: Value,
        target: Scalar,
    ) -> Result<Value, ParseError> {
        let source = self.require_scalar_type(&value.ty, value.span)?;
        let integer_range = |scalar| match scalar {
            Scalar::BOOL => Some((0, 1)),
            Scalar::I16 => Some((i128::from(i16::MIN), i128::from(i16::MAX))),
            Scalar::U16 => Some((0, i128::from(u16::MAX))),
            Scalar::I32 => Some((i128::from(i32::MIN), i128::from(i32::MAX))),
            Scalar::U32 => Some((0, i128::from(u32::MAX))),
            Scalar::I64 => Some((i128::from(i64::MIN), i128::from(i64::MAX))),
            Scalar::U64 => Some((0, i128::from(u64::MAX))),
            _ => None,
        };
        let integer = match value.constant.literal {
            Some(Literal::Bool(boolean)) => Some(i128::from(boolean)),
            Some(Literal::I16(integer)) => Some(i128::from(integer)),
            Some(Literal::U16(integer)) => Some(i128::from(integer)),
            Some(Literal::I32(integer)) => Some(i128::from(integer)),
            Some(Literal::U32(integer)) => Some(i128::from(integer)),
            Some(Literal::I64(integer)) => Some(i128::from(integer)),
            Some(Literal::U64(integer)) => Some(i128::from(integer)),
            _ => None,
        };
        let is_representable = source == target
            || match target {
                Scalar::F32 => integer.is_some_and(|integer| (integer as f32) as i128 == integer),
                _ => integer_range(source)
                    .zip(integer_range(target))
                    .is_some_and(|((source_min, source_max), (target_min, target_max))| {
                        (source_min >= target_min && source_max <= target_max)
                            || integer
                                .is_some_and(|integer| (target_min..=target_max).contains(&integer))
                    }),
            };
        if !is_representable {
            return Err(ParseError {
                message: String::from("narrowing conversion in initializer list"),
                span: value.span,
            });
        }
        self.convert_scalar(value.into(), target)
    }

    fn vector_list_initializer(
        &mut self,
        pointer: Handle<Expression>,
        specifier: TypeSpecifier,
        actual_ty: Handle<Type>,
        has_braces: bool,
        span: Span,
    ) -> Result<(), ParseError> {
        let TypeSpecifier::Vector {
            component_count,
            scalar,
        } = specifier
        else {
            return self.fail("expected a vector initializer");
        };
        let component_count = u32::from(component_count);
        if has_braces && self.lexer.next_if(Token::Paren('}'))? {
            let value = self.append(Expression::ZeroValue(actual_ty), span)?;
            self.push_statement(Statement::Store { pointer, value }, span);
            return Ok(());
        }

        let mut pending_value = if self.lexer.peek()?.0 == Token::Paren('{') {
            None
        } else {
            let expression = self.expression(0)?;
            let value = self.rvalue(expression)?;
            if self.source_types_equal(&value.ty, &TypeResolution::Handle(actual_ty))
                || (!has_braces
                    && self.dimension_conversion(&value.ty, &TypeResolution::Handle(actual_ty)))
            {
                let value = self.convert_value(value.into(), &TypeResolution::Handle(actual_ty))?;
                self.store_initializer(pointer, value.handle, value.span)?;
                if has_braces {
                    self.lexer.next_if(Token::Separator(','))?;
                    self.lexer.expect_span(Token::Paren('}'))?;
                }
                return Ok(());
            }
            Some(value)
        };

        let mut initialized_count = 0;
        loop {
            let value = match pending_value.take() {
                Some(value) => self.list_convert_scalar(value, scalar)?,
                None => self.scalar_initializer_clause(scalar)?,
            };
            let field = self.append(
                Expression::AccessIndex {
                    base: pointer,
                    index: initialized_count,
                },
                span,
            )?;
            self.push_statement(
                Statement::Store {
                    pointer: field,
                    value: value.handle,
                },
                value.span,
            );
            initialized_count += 1;
            if initialized_count == component_count {
                break;
            }
            if !self.lexer.next_if(Token::Separator(','))?
                || self.lexer.peek()?.0 == Token::Paren('}')
            {
                break;
            }
        }

        if has_braces {
            if initialized_count == component_count {
                self.lexer.next_if(Token::Separator(','))?;
            }
            self.lexer.expect_span(Token::Paren('}'))?;
        }
        let scalar_ty = self.scalar_handle(scalar, span);
        for index in initialized_count..component_count {
            let field = self.append(
                Expression::AccessIndex {
                    base: pointer,
                    index,
                },
                span,
            )?;
            let value = self.append(Expression::ZeroValue(scalar_ty), span)?;
            self.push_statement(
                Statement::Store {
                    pointer: field,
                    value,
                },
                span,
            );
        }
        Ok(())
    }

    pub(super) fn store_default_initializer(
        &mut self,
        pointer: Handle<Expression>,
        ty: Handle<Type>,
        span: Span,
    ) -> Result<(), ParseError> {
        let value = self.default_initializer_value(ty, span)?;
        self.push_statement(Statement::Store { pointer, value }, span);
        Ok(())
    }

    pub(super) fn default_initializer_value(
        &mut self,
        ty: Handle<Type>,
        span: Span,
    ) -> Result<Handle<Expression>, ParseError> {
        if self.requires_default_constructor(ty) {
            self.activate_parameter_expansion(span)?;
            self.prepare_parameter_bindings(span)?;
            self.constructor_default_value(ty, &mut FastHashMap::default(), span)
        } else {
            self.append(Expression::ZeroValue(ty), span)
        }
    }

    fn constructor_default_value(
        &mut self,
        ty: Handle<Type>,
        values: &mut FastHashMap<Handle<Type>, Handle<Expression>>,
        span: Span,
    ) -> Result<Handle<Expression>, ParseError> {
        self.parameter_expansion_budget.charge_work(1, span)?;
        if let Some(&value) = values.get(&ty) {
            return Ok(value);
        }
        let value = if Some(ty) == self.dim3_type {
            self.construct_dim3(Vec::new(), false, span)?.handle
        } else if self.requires_default_constructor(ty) {
            match self.module.types[ty].inner {
                TypeInner::Array {
                    base,
                    size: ArraySize::Constant(count),
                    ..
                } => {
                    let value = self.constructor_default_value(base, values, span)?;
                    let pointer = self.temporary_pointer(&TypeResolution::Handle(ty), span)?;
                    self.fill_array_tail(pointer, base, 0..count.get(), Some(value), span)?;
                    self.append(Expression::Load { pointer }, span)?
                }
                TypeInner::Struct { ref members, .. } => {
                    self.parameter_expansion_budget
                        .charge_slice::<Handle<Type>>(members.len(), span)?;
                    self.parameter_expansion_budget
                        .charge_slice::<Handle<Expression>>(members.len(), span)?;
                    let member_types: Vec<_> = members.iter().map(|member| member.ty).collect();
                    let mut components = Vec::with_capacity(member_types.len());
                    for member in member_types {
                        components.push(self.constructor_default_value(member, values, span)?);
                    }
                    self.append(Expression::Compose { ty, components }, span)?
                }
                _ => unreachable!(),
            }
        } else {
            self.append(Expression::ZeroValue(ty), span)?
        };
        self.parameter_expansion_budget
            .charge_map_entry::<Handle<Type>, Handle<Expression>>(1, span)?;
        values.insert(ty, value);
        Ok(value)
    }

    fn zero_array_tail(
        &mut self,
        pointer: Handle<Expression>,
        element_ty: Handle<Type>,
        initialized_count: u32,
        array_count: NonZeroU32,
        span: Span,
    ) -> Result<(), ParseError> {
        self.fill_array_tail(
            pointer,
            element_ty,
            initialized_count..array_count.get(),
            None,
            span,
        )
    }

    fn fill_array_tail(
        &mut self,
        pointer: Handle<Expression>,
        element_ty: Handle<Type>,
        indices: core::ops::Range<u32>,
        default_value: Option<Handle<Expression>>,
        span: Span,
    ) -> Result<(), ParseError> {
        let counter = self.temporary_pointer(&scalar_resolution(Scalar::U32), span)?;
        let initial = self.append(Expression::Literal(Literal::U32(indices.start)), span)?;
        self.push_statement(
            Statement::Store {
                pointer: counter,
                value: initial,
            },
            span,
        );
        let limit = self.append(Expression::Literal(Literal::U32(indices.end)), span)?;
        let ((), body) = self.capture_block(|parser| {
            let index = parser.append(Expression::Load { pointer: counter }, span)?;
            let condition = parser.append(
                Expression::Binary {
                    op: BinaryOperator::GreaterEqual,
                    left: index,
                    right: limit,
                },
                span,
            )?;
            let mut accept = crate::Block::new();
            accept.push(Statement::Break, span);
            parser.push_statement(
                Statement::If {
                    condition,
                    accept,
                    reject: crate::Block::new(),
                },
                span,
            );
            let element = parser.append(
                Expression::Access {
                    base: pointer,
                    index,
                },
                span,
            )?;
            if let Some(value) = default_value {
                parser.push_statement(
                    Statement::Store {
                        pointer: element,
                        value,
                    },
                    span,
                );
            } else {
                match parser.module.types[element_ty].inner {
                    TypeInner::Array {
                        base,
                        size: ArraySize::Constant(count),
                        ..
                    } => parser.zero_array_tail(element, base, 0, count, span)?,
                    _ => parser.store_default_initializer(element, element_ty, span)?,
                }
            }
            Ok(())
        })?;
        let ((), continuing) = self.capture_block(|parser| {
            let index = parser.append(Expression::Load { pointer: counter }, span)?;
            let one = parser.append(Expression::Literal(Literal::U32(1)), span)?;
            let value = parser.append(
                Expression::Binary {
                    op: BinaryOperator::Add,
                    left: index,
                    right: one,
                },
                span,
            )?;
            parser.push_statement(
                Statement::Store {
                    pointer: counter,
                    value,
                },
                span,
            );
            Ok(())
        })?;
        self.push_statement(
            Statement::Loop {
                body,
                continuing,
                break_if: None,
            },
            span,
        );
        Ok(())
    }
}
