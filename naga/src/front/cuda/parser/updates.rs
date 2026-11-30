use super::*;

impl Parser<'_> {
    fn mutable_reference(&self, expression: ExpressionValue) -> Result<ReferenceValue, ParseError> {
        match expression {
            ExpressionValue::NullPointer(value) => Err(ParseError {
                message: String::from("nullptr_t does not support this object operation"),
                span: value.span,
            }),
            ExpressionValue::Reference(reference) if reference.writable() => Ok(reference),
            ExpressionValue::Reference(reference) => Err(ParseError {
                message: String::from("cannot modify a const value"),
                span: reference.span,
            }),
            ExpressionValue::Pointer(pointer) => Err(ParseError {
                message: String::from("expected an object lvalue"),
                span: pointer.span,
            }),
            ExpressionValue::Plain(value) => Err(ParseError {
                message: String::from("update requires a modifiable lvalue"),
                span: value.span,
            }),
        }
    }

    pub(super) fn assignment(
        &mut self,
        left: ExpressionValue,
        operator: Option<BinaryOperator>,
    ) -> Result<ExpressionResult, ParseError> {
        let operator_span = self.lexer.next()?.1;
        let (right, right_body) = self.capture_block(|parser| {
            let (token, span) = parser.lexer.peek()?;
            if let (None, Token::Paren('{'), &ExpressionValue::NullPointer(_)) =
                (operator, token, &left)
            {
                return parser.null_pointer_constructor(span)?.require_value();
            }
            if let (None, Token::Paren('{'), &ExpressionValue::Pointer(ref pointer)) =
                (operator, token, &left)
            {
                let value = parser.pointer_list_initializer(&pointer.ty, pointer.qualifiers)?;
                return Ok(ExpressionValue::Pointer(parser.boxed_pointer_value(value)?));
            }
            if let (None, Token::Paren('{'), &ExpressionValue::Reference(ref reference)) =
                (operator, token, &left)
            {
                if let Some(
                    scalar @ (SourceScalar::Scalar(
                        Scalar::BOOL
                        | Scalar::I16
                        | Scalar::U16
                        | Scalar::I32
                        | Scalar::U32
                        | Scalar::I64
                        | Scalar::U64
                        | Scalar::F32,
                    )
                    | SourceScalar::Long(ScalarKind::Sint | ScalarKind::Uint)),
                ) = parser.source_scalar(&reference.ty)
                {
                    return parser
                        .source_scalar_list_initializer(scalar, false)
                        .map(Into::into);
                }
                if parser.is_dim3(&reference.ty) {
                    return parser.dim3_constructor(span).map(Into::into);
                }
                if let Some(specifier) =
                    parser.braced_assignment_aggregate_type(&reference.ty, span)
                {
                    return parser.aggregate_value(specifier, span).map(Into::into);
                }
            }
            parser.expression(0)
        })?;
        if let Some(operator) = operator {
            if self.is_source_class_value(&left) || self.is_source_class_value(&right) {
                let name = operators::Operator::from_assignment(operator)
                    .unwrap()
                    .name();
                let span = left.span().until(&right.span());
                self.parameter_expansion_budget
                    .charge_slice::<CapturedArgument>(2, span)?;
                self.flush_emitter();
                let left_body = core::mem::take(&mut self.function.ir.body);
                return self.call_with_captured_arguments_in_order(
                    name,
                    alloc::vec![
                        CapturedArgument {
                            value: left.into(),
                            body: left_body
                        },
                        CapturedArgument {
                            value: right.into(),
                            body: right_body
                        },
                    ],
                    operator_span,
                    span,
                    parameter_calls::ArgumentEvaluationOrder::RightToLeft,
                );
            }
        }
        if let ExpressionValue::NullPointer(value) = left {
            return self
                .null_pointer_assignment(
                    value,
                    operator,
                    CapturedArgument {
                        value: right.into(),
                        body: right_body,
                    },
                )
                .map(Into::into);
        }
        if let ExpressionValue::Pointer(pointer) = left {
            return self
                .pointer_assignment(
                    *pointer,
                    operator,
                    CapturedArgument {
                        value: right.into(),
                        body: right_body,
                    },
                )
                .map(Into::into);
        }
        let mut left = self.mutable_reference(left)?;
        self.require_volatile_scalar(left.qualifiers, &left.ty, left.span)?;
        let volatile = left.qualifiers.is_volatile;
        let (right, right_body) = self.capture_block(|parser| {
            parser.append_block(right_body);
            if operator.is_none()
                && *left.ty.inner_with(&parser.module.types) == TypeInner::Scalar(Scalar::BOOL)
            {
                return parser.convert_value(right, &left.ty);
            }
            let right = parser.rvalue(right)?;
            if operator.is_none() {
                parser.narrow_exact_wide_integer(right, &left.ty)
            } else {
                Ok(right)
            }
        })?;
        let span = left.span.until(&right.span);
        self.prepend_block(right_body);
        self.decorate_reference(&mut left, &mut |parser, pointer, ty, reference_span| {
            let value = if let Some(op) = operator {
                let previous_value = parser.load_pointer(pointer, ty, reference_span)?;
                if volatile {
                    parser.record_volatile_load(previous_value.handle, reference_span)?;
                }
                parser.binary_value(op, previous_value.into(), right.clone().into())?
            } else {
                right.clone()
            };
            let value = parser.convert_value(value.into(), ty)?;
            if volatile {
                parser.record_volatile_store(pointer, value.handle, span)?;
            }
            parser.push_statement(
                Statement::Store {
                    pointer,
                    value: value.handle,
                },
                span,
            );
            Ok(())
        })?;
        Ok(ExpressionValue::Reference(ReferenceValue {
            discard_read: false,
            span,
            constant: ConstantValue::default(),
            ..left
        })
        .into())
    }

    pub(super) fn update(
        &mut self,
        value: ExpressionValue,
        increment: bool,
        postfix: bool,
        span: Span,
    ) -> Result<ExpressionValue, ParseError> {
        if let ExpressionValue::Pointer(pointer) = value {
            return self.pointer_update(*pointer, increment, postfix, span);
        }
        let mut value = self.mutable_reference(value)?;
        let qualifiers = value.qualifiers;
        if self.require_scalar_type(&value.ty, value.span)? == Scalar::BOOL {
            return Err(ParseError {
                message: String::from("boolean increment and decrement are invalid"),
                span,
            });
        }
        if !postfix {
            self.decorate_reference(&mut value, &mut |parser, pointer, ty, reference_span| {
                parser.update_pointer(pointer, ty, qualifiers, increment, reference_span, span)?;
                Ok(())
            })?;
            return Ok(ExpressionValue::Reference(ReferenceValue {
                discard_read: false,
                span,
                constant: ConstantValue::default(),
                ..value
            }));
        }
        if let Reference::Pointer(pointer) = value.reference {
            let previous_value =
                self.update_pointer(pointer, &value.ty, qualifiers, increment, value.span, span)?;
            return Ok(Value {
                category: ValueCategory::Prvalue,
                qualifiers: Qualifiers::NONE,
                span,
                ..previous_value
            }
            .into());
        }
        let ty = value.ty.clone();
        let pointer = self.temporary_pointer(&ty, span)?;
        self.consume_reference(value, &mut |parser, source| {
            let Reference::Pointer(source_pointer) = source.reference else {
                return Err(ParseError {
                    message: String::from("cannot modify a const value"),
                    span: source.span,
                });
            };
            let previous_value = parser.update_pointer(
                source_pointer,
                &source.ty,
                qualifiers,
                increment,
                source.span,
                span,
            )?;
            parser.push_statement(
                Statement::Store {
                    pointer,
                    value: previous_value.handle,
                },
                span,
            );
            Ok(())
        })?;
        let handle = self.append(Expression::Load { pointer }, span)?;
        Ok(Value {
            category: ValueCategory::Prvalue,
            qualifiers: Qualifiers::NONE,
            handle,
            ty,
            span,
            constant: ConstantValue::default(),
        }
        .into())
    }

    pub(super) fn update_pointer(
        &mut self,
        pointer: Handle<Expression>,
        ty: &TypeResolution,
        qualifiers: Qualifiers,
        increment: bool,
        reference_span: Span,
        span: Span,
    ) -> Result<Value, ParseError> {
        self.check_writable_pointer(pointer, span)?;
        let previous_value = self.load_pointer(pointer, ty, reference_span)?;
        if qualifiers.is_volatile {
            self.record_volatile_load(previous_value.handle, reference_span)?;
        }
        let one = self.append(Expression::Literal(Literal::I32(1)), span)?;
        let one = Value {
            category: ValueCategory::Prvalue,
            qualifiers: Qualifiers::NONE,
            handle: one,
            ty: scalar_resolution(Scalar::I32),
            span,
            constant: Literal::I32(1).into(),
        };
        let (left, right) = self.usual_arithmetic(previous_value.clone().into(), one.into())?;
        let handle = self.append(
            Expression::Binary {
                op: if increment {
                    BinaryOperator::Add
                } else {
                    BinaryOperator::Subtract
                },
                left: left.handle,
                right: right.handle,
            },
            span,
        )?;
        let updated_value = self.convert_value(
            Value {
                category: ValueCategory::Prvalue,
                qualifiers: Qualifiers::NONE,
                handle,
                ty: left.ty,
                span,
                constant: ConstantValue::default(),
            }
            .into(),
            ty,
        )?;
        if qualifiers.is_volatile {
            self.record_volatile_store(pointer, updated_value.handle, span)?;
        }
        self.push_statement(
            Statement::Store {
                pointer,
                value: updated_value.handle,
            },
            span,
        );
        Ok(previous_value)
    }
}
