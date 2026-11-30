use super::*;

impl Parser<'_> {
    fn pointer_object(
        &mut self,
        name: &str,
        pointee: Handle<Type>,
        pointee_qualifiers: Qualifiers,
        pointer_const: bool,
        span: Span,
    ) -> Result<(Handle<LocalVariable>, Handle<BoundReference>), ParseError> {
        let cell = self.pointer_cell(
            pointee,
            pointee_qualifiers,
            PointerCellKind::Object {
                writable: !pointer_const,
            },
            span,
        )?;
        self.parameter_expansion_budget
            .charge_bytes(name.len(), span)?;
        self.function.ir.local_variables[cell].name = Some(String::from(name));
        let expression = self.function.pointers.cells[&cell].expression;
        let binding = self.freeze_reference(ReferenceValue {
            discard_read: true,
            reference: Reference::Pointer(expression),
            qualifiers: Qualifiers::NONE,
            ty: scalar_resolution(Scalar::U32),
            span,
            constant: ConstantValue::default(),
        })?;
        Ok((cell, binding))
    }

    pub(super) fn uninitialized_pointer_variable(
        &mut self,
        name: &str,
        ty: &TypeResolution,
        qualifiers: Qualifiers,
        span: Span,
    ) -> Result<PointerValue, ParseError> {
        let Some(pointee) = self.source_pointer_pointee(ty) else {
            return Err(ParseError {
                message: String::from("expected a CUDA source pointer type"),
                span,
            });
        };
        let (_, binding) = self.pointer_object(name, pointee, qualifiers, false, span)?;
        let expression =
            self.retain_pointer_expression(PointerExpressionKind::Object(binding), pointee, span)?;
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
            category: PointerValueCategory::Variable {
                binding,
                writable: true,
            },
        })
    }

    pub(in super::super) fn source_pointer_variable(
        &mut self,
        name: &str,
        pointer: PointerValue,
        is_const: bool,
        span: Span,
    ) -> Result<PointerValue, ParseError> {
        let mut pointer = self.pointer_rvalue(pointer)?;
        let pointee = self.function.pointers.expressions[pointer.expression].pointee;
        let (cell, binding) =
            self.pointer_object(name, pointee, pointer.qualifiers, is_const, span)?;
        self.pointer_operation(
            PointerOperation::Initialize {
                destination: cell,
                value: pointer.clone(),
            },
            span,
        )?;
        pointer.expression =
            self.retain_pointer_expression(PointerExpressionKind::Object(binding), pointee, span)?;
        pointer.category = PointerValueCategory::Variable {
            binding,
            writable: !is_const,
        };
        pointer.span = span;
        pointer.constant = ConstantValue {
            literal: None,
            is_discardable: true,
            is_null_pointer_constant: false,
        };
        pointer.constant_address = None;
        Ok(pointer)
    }

    fn mutable_pointer_binding(
        &self,
        pointer: &PointerValue,
    ) -> Result<Handle<BoundReference>, ParseError> {
        match pointer.category {
            PointerValueCategory::Variable {
                binding,
                writable: true,
            } => Ok(binding),
            PointerValueCategory::Variable {
                writable: false, ..
            } => Err(ParseError {
                message: String::from("cannot modify a const pointer"),
                span: pointer.span,
            }),
            PointerValueCategory::Value { .. } => Err(ParseError {
                message: String::from("update requires a modifiable pointer lvalue"),
                span: pointer.span,
            }),
        }
    }

    pub(in super::super) fn pointer_update(
        &mut self,
        mut pointer: PointerValue,
        increment: bool,
        postfix: bool,
        span: Span,
    ) -> Result<ExpressionValue, ParseError> {
        if self.is_incomplete_array(self.function.pointers.expressions[pointer.expression].pointee)
        {
            return Err(ParseError {
                message: String::from("pointer arithmetic requires a complete array type"),
                span,
            });
        }
        let binding = self.mutable_pointer_binding(&pointer)?;
        let previous = if postfix {
            Some(self.pointer_rvalue(pointer.clone())?)
        } else {
            None
        };
        let amount = self.append(Expression::Literal(Literal::U32(1)), span)?;
        self.pointer_operation(
            PointerOperation::Update {
                destination: binding,
                amount,
                subtract: !increment,
            },
            span,
        )?;
        pointer = previous.unwrap_or(pointer);
        pointer.span = span;
        pointer.constant = ConstantValue::default();
        pointer.constant_address = None;
        Ok(ExpressionValue::Pointer(self.boxed_pointer_value(pointer)?))
    }

    pub(in super::super) fn pointer_assignment(
        &mut self,
        mut pointer: PointerValue,
        operator: Option<BinaryOperator>,
        right: CapturedArgument,
    ) -> Result<ExpressionValue, ParseError> {
        if operator.is_some_and(|operator| {
            !matches!(operator, BinaryOperator::Add | BinaryOperator::Subtract)
        }) {
            return Err(ParseError {
                message: String::from("CUDA pointers support only += and -= compound assignment"),
                span: pointer.span,
            });
        }
        if operator.is_some()
            && self
                .is_incomplete_array(self.function.pointers.expressions[pointer.expression].pointee)
        {
            return Err(ParseError {
                message: String::from("pointer arithmetic requires a complete array type"),
                span: pointer.span,
            });
        }
        let binding = self.mutable_pointer_binding(&pointer)?;
        if operator.is_none() {
            let (right, body) = self.capture_block(|parser| {
                parser.append_block(right.body);
                let right = right.value.require_value()?;
                let span = right.span();
                parser.convert_pointer(right, &pointer.ty, pointer.qualifiers, span)
            })?;
            let span = pointer.span.until(&right.span);
            self.prepend_block(body);
            self.pointer_operation(
                PointerOperation::Assign {
                    destination: binding,
                    value: right,
                },
                span,
            )?;
            pointer.span = span;
            pointer.constant = ConstantValue::default();
            pointer.constant_address = None;
            return Ok(ExpressionValue::Pointer(self.boxed_pointer_value(pointer)?));
        }
        let (right, body) = self.capture_block(|parser| {
            parser.append_block(right.body);
            let right = right.value.require_value()?;
            let mut right = parser.integral_operand(right)?;
            if let Some(literal) = narrowed_pointer_offset_literal(right.constant) {
                right.handle = parser.materialize_literal(literal, right.span)?;
                right.ty = scalar_resolution(literal.scalar());
                right.constant = literal.into();
            }
            parser.convert_value(right.into(), &scalar_resolution(Scalar::U32))
        })?;
        let span = pointer.span.until(&right.span);
        self.prepend_block(body);
        self.pointer_operation(
            PointerOperation::Update {
                destination: binding,
                amount: right.handle,
                subtract: operator == Some(BinaryOperator::Subtract),
            },
            span,
        )?;
        pointer.span = span;
        pointer.constant = ConstantValue::default();
        pointer.constant_address = None;
        Ok(ExpressionValue::Pointer(self.boxed_pointer_value(pointer)?))
    }

    pub(super) fn load_pointer_position(
        &mut self,
        position: Option<Handle<Expression>>,
        span: Span,
    ) -> Result<Handle<Expression>, ParseError> {
        self.append(
            match position {
                Some(pointer) => Expression::Load { pointer },
                None => Expression::Literal(Literal::U32(0)),
            },
            span,
        )
    }

    pub(super) fn combine_pointer_positions(
        &mut self,
        left: Option<Handle<Expression>>,
        right: Option<Handle<Expression>>,
        span: Span,
    ) -> Result<Option<Handle<Expression>>, ParseError> {
        match (left, right) {
            (Some(left), Some(right)) => {
                let left = self.load_pointer_position(Some(left), span)?;
                let right = self.load_pointer_position(Some(right), span)?;
                let value = self.append(
                    Expression::Binary {
                        op: BinaryOperator::Add,
                        left,
                        right,
                    },
                    span,
                )?;
                self.freeze_reference_index(value, span).map(Some)
            }
            (position, None) | (None, position) => Ok(position),
        }
    }
}
