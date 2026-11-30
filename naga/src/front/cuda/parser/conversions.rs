use super::float_helpers::FloatMathFunction;
use super::*;

impl Parser<'_> {
    pub(super) fn lower_float_to_integer_call(
        &mut self,
        destination: Scalar,
        rounding: Option<FloatMathFunction>,
        arguments: Vec<Value>,
        span: Span,
    ) -> Result<ExpressionResult, ParseError> {
        self.activate_parameter_expansion(span)?;
        self.prepare_parameter_bindings(span)?;
        let mut argument = arguments.into_iter().next().unwrap();
        let needs_float_conversion =
            self.source_scalar(&argument.ty) != Some(SourceScalar::Scalar(Scalar::F32));
        self.parameter_expansion_budget
            .preflight_expressions(1 + usize::from(needs_float_conversion), span)?;
        // The intrinsic is not a source constant expression, even for literal arguments.
        argument.constant = ConstantValue::default();
        let mut argument = self.convert_scalar(argument.into(), Scalar::F32)?;
        if let Some(rounding) = rounding {
            argument.handle = self.call_float_math(argument.handle, rounding, span)?;
        }
        let mut result = self.convert_scalar(argument.into(), destination)?;
        result.span = span;
        Ok(result.into())
    }

    pub(super) fn bitcast_scalar(
        &mut self,
        expr: Handle<Expression>,
        scalar: Scalar,
        span: Span,
    ) -> Result<Handle<Expression>, ParseError> {
        let depth = self.function.expression_graph_depths[expr.index()] + 1;
        self.prepare_append(depth, span)?;
        let target = Type {
            name: None,
            inner: TypeInner::Scalar(scalar),
        };
        let ty = match self.module.types.get(&target) {
            Some(ty) => ty,
            None => {
                self.parameter_expansion_budget.charge_nodes(1, span)?;
                self.parameter_expansion_budget
                    .charge_slice::<(Type, Span)>(1, span)?;
                self.module.types.insert(target, span)
            }
        };
        Ok(self.append_prepared(Expression::Bitcast { expr, ty }, depth, span))
    }

    pub(super) fn narrow_exact_wide_integer(
        &mut self,
        mut value: Value,
        target: &TypeResolution,
    ) -> Result<Value, ParseError> {
        if !value.constant.is_discardable {
            return Ok(value);
        }
        let integer = match value.constant.literal {
            Some(Literal::I64(integer)) => i128::from(integer),
            Some(Literal::U64(integer)) => i128::from(integer),
            _ => return Ok(value),
        };
        let literal = match *target.inner_with(&self.module.types) {
            TypeInner::Scalar(Scalar::I32) => i32::try_from(integer).ok().map(Literal::I32),
            TypeInner::Scalar(Scalar::U32) => u32::try_from(integer).ok().map(Literal::U32),
            _ => None,
        };
        if let Some(literal) = literal {
            value.handle = self.materialize_literal(literal, value.span)?;
            value.ty = target.clone();
            value.constant = literal.into();
        }
        Ok(value)
    }

    pub(super) fn convert_value(
        &mut self,
        value: ExpressionValue,
        target: &TypeResolution,
    ) -> Result<Value, ParseError> {
        if *target.inner_with(&self.module.types) == TypeInner::Scalar(Scalar::BOOL)
            && self.is_pointer_operand(&value)
        {
            return self.truthy(value);
        }
        if self.source_types_equal(value.shader_type()?, target) {
            return self.rvalue(value);
        }
        if self.dimension_conversion(value.shader_type()?, target) {
            return self.convert_dimension(value, target);
        }
        let scalar = self.require_source_scalar_type(target, value.span())?;
        self.convert_source_scalar(value, scalar)
    }

    pub(super) fn convert_scalar(
        &mut self,
        value: ExpressionValue,
        target: Scalar,
    ) -> Result<Value, ParseError> {
        self.convert_source_scalar(value, SourceScalar::Scalar(target))
    }

    pub(super) fn convert_source_scalar(
        &mut self,
        value: ExpressionValue,
        target: SourceScalar,
    ) -> Result<Value, ParseError> {
        let scalar = target.scalar();
        if scalar == Scalar::BOOL && self.is_pointer_operand(&value) {
            return self.truthy(value);
        }
        let mut value = self.rvalue(value)?;
        let ty = self.source_scalar_resolution(target, value.span)?;
        if self.require_scalar_type(&value.ty, value.span)? == scalar {
            value.ty = ty;
            return Ok(value);
        }
        if scalar == Scalar::BOOL {
            return self.truthy(value.into());
        }
        if ![
            Scalar::I16,
            Scalar::U16,
            Scalar::I32,
            Scalar::U32,
            Scalar::I64,
            Scalar::U64,
            Scalar::F32,
        ]
        .contains(&scalar)
        {
            return Err(ParseError {
                message: String::from("unsupported scalar conversion"),
                span: value.span,
            });
        }
        let constant = value
            .constant
            .literal
            .and_then(|literal| constant_evaluation::convert(literal, scalar));
        let handle = if let Some(literal) = constant.filter(|_| value.constant.is_nonfinite()) {
            self.materialize_literal(literal, value.span)?
        } else {
            self.append(
                Expression::As {
                    expr: value.handle,
                    target: scalar,
                },
                value.span,
            )?
        };
        Ok(Value {
            category: ValueCategory::Prvalue,
            qualifiers: Qualifiers::NONE,
            handle,
            ty,
            span: value.span,
            constant: ConstantValue::evaluated(constant),
        })
    }

    pub(super) fn usual_arithmetic(
        &mut self,
        left: ExpressionValue,
        right: ExpressionValue,
    ) -> Result<(Value, Value), ParseError> {
        let common = Self::arithmetic_scalar(
            self.require_source_scalar_type(left.shader_type()?, left.span())?,
            self.require_source_scalar_type(right.shader_type()?, right.span())?,
        );
        Ok((
            self.convert_source_scalar(left, common)?,
            self.convert_source_scalar(right, common)?,
        ))
    }

    pub(super) fn arithmetic_scalar(left: SourceScalar, right: SourceScalar) -> SourceScalar {
        if left.scalar() == Scalar::F32 || right.scalar() == Scalar::F32 {
            return SourceScalar::Scalar(Scalar::F32);
        }
        let promote = |scalar: SourceScalar| {
            if matches!(scalar.scalar(), Scalar::BOOL | Scalar::I16 | Scalar::U16) {
                SourceScalar::Scalar(Scalar::I32)
            } else {
                scalar
            }
        };
        let left = promote(left);
        let right = promote(right);
        let rank = |scalar| match scalar {
            SourceScalar::Long(_) => 4,
            SourceScalar::Scalar(Scalar::I64 | Scalar::U64) => 5,
            SourceScalar::Scalar(_) => 3,
        };
        if left.scalar().kind == right.scalar().kind {
            return if rank(left) >= rank(right) {
                left
            } else {
                right
            };
        }
        let (signed, unsigned) = if left.scalar().kind == ScalarKind::Sint {
            (left, right)
        } else {
            (right, left)
        };
        if rank(unsigned) >= rank(signed) {
            unsigned
        } else if signed.scalar().width > unsigned.scalar().width {
            signed
        } else {
            match signed {
                SourceScalar::Long(_) => SourceScalar::Long(ScalarKind::Uint),
                SourceScalar::Scalar(scalar) => SourceScalar::Scalar(Scalar {
                    kind: ScalarKind::Uint,
                    width: scalar.width,
                }),
            }
        }
    }

    pub(super) fn promote_integral(&mut self, value: ExpressionValue) -> Result<Value, ParseError> {
        let value = self.rvalue(value)?;
        if matches!(
            self.require_scalar_type(&value.ty, value.span)?,
            Scalar::BOOL | Scalar::I16 | Scalar::U16
        ) {
            self.convert_scalar(value.into(), Scalar::I32)
        } else {
            Ok(value)
        }
    }

    pub(super) fn integral_operand(&mut self, value: ExpressionValue) -> Result<Value, ParseError> {
        if self
            .require_scalar_type(value.shader_type()?, value.span())?
            .kind
            == ScalarKind::Float
        {
            return Err(ParseError {
                message: String::from("operator requires integral operands"),
                span: value.span(),
            });
        }
        self.promote_integral(value)
    }

    pub(super) fn binary_value(
        &mut self,
        operator: BinaryOperator,
        left: ExpressionValue,
        right: ExpressionValue,
    ) -> Result<Value, ParseError> {
        let span = left.span().until(&right.span());
        let shift = matches!(
            operator,
            BinaryOperator::ShiftLeft | BinaryOperator::ShiftRight
        );
        let mut constant = None;
        let (left, right) =
            match operator {
                BinaryOperator::ShiftLeft | BinaryOperator::ShiftRight => {
                    let left = self.integral_operand(left)?;
                    let right = self.integral_operand(right)?;
                    constant = left.constant.literal.zip(right.constant.literal).and_then(
                        |(left, right)| constant_evaluation::binary(operator, left, right),
                    );
                    let mut right = self.convert_scalar(right.into(), Scalar::U32)?;
                    if operator == BinaryOperator::ShiftLeft {
                        // Keep wrapping shifts out of WGSL constant evaluation.
                        let ty = self.scalar_handle(Scalar::U32, right.span);
                        let local = self.function.ir.local_variables.append(
                            LocalVariable {
                                name: None,
                                ty,
                                init: None,
                            },
                            right.span,
                        );
                        let pointer = self.append(Expression::LocalVariable(local), right.span)?;
                        self.push_statement(
                            Statement::Store {
                                pointer,
                                value: right.handle,
                            },
                            right.span,
                        );
                        right.handle = self.append(Expression::Load { pointer }, right.span)?;
                    }
                    (left, right)
                }
                BinaryOperator::Modulo
                | BinaryOperator::And
                | BinaryOperator::InclusiveOr
                | BinaryOperator::ExclusiveOr => {
                    let left = self.integral_operand(left)?;
                    let right = self.integral_operand(right)?;
                    self.usual_arithmetic(left.into(), right.into())?
                }
                _ => self.usual_arithmetic(left, right)?,
            };
        if !shift {
            constant = left
                .constant
                .literal
                .zip(right.constant.literal)
                .and_then(|(left, right)| constant_evaluation::binary(operator, left, right));
        }
        let scalar = match operator {
            BinaryOperator::Equal
            | BinaryOperator::NotEqual
            | BinaryOperator::Less
            | BinaryOperator::LessEqual
            | BinaryOperator::Greater
            | BinaryOperator::GreaterEqual => Scalar::BOOL,
            _ => self.require_scalar_type(&left.ty, left.span)?,
        };
        let folded = constant.filter(|literal| {
            left.constant.is_nonfinite()
                || right.constant.is_nonfinite()
                || ConstantValue::from(*literal).is_nonfinite()
        });
        let handle = if let Some(literal) = folded {
            self.materialize_literal(literal, span)?
        } else if operator == BinaryOperator::Divide && scalar == Scalar::F32 {
            if let Some(literal @ Literal::F32(_)) = constant {
                self.materialize_literal(literal, span)?
            } else {
                self.divide_f32(left.handle, right.handle, span)?
            }
        } else {
            self.append(
                Expression::Binary {
                    op: operator,
                    left: left.handle,
                    right: right.handle,
                },
                span,
            )?
        };
        Ok(Value {
            category: ValueCategory::Prvalue,
            qualifiers: Qualifiers::NONE,
            handle,
            ty: if scalar == Scalar::BOOL {
                scalar_resolution(scalar)
            } else {
                left.ty
            },
            span,
            constant: ConstantValue::evaluated(constant),
        })
    }

    pub(super) fn cast_type(&mut self) -> Result<QualifiedType, ParseError> {
        let span = self.lexer.peek()?.1;
        let target = self.parse_type()?;
        let target = self.alias_declarator(target)?;
        if !matches!(
            target.ty,
            TypeSpecifier::NullPointer
                | TypeSpecifier::Scalar(_)
                | TypeSpecifier::Long { .. }
                | TypeSpecifier::Vector { .. }
                | TypeSpecifier::Structure(_)
                | TypeSpecifier::Dim3
                | TypeSpecifier::Pointer { .. }
        ) {
            return Err(ParseError {
                message: String::from("unsupported cast target"),
                span,
            });
        }
        if target.qualifiers.is_volatile
            && matches!(
                target.ty,
                TypeSpecifier::Vector { .. } | TypeSpecifier::Structure(_) | TypeSpecifier::Dim3
            )
        {
            return Err(ParseError {
                message: String::from("volatile class value construction is unsupported"),
                span,
            });
        }
        Ok(target)
    }

    pub(super) fn cast_source_value(
        &mut self,
        value: ExpressionValue,
        target: QualifiedType,
        span: Span,
    ) -> Result<ExpressionValue, ParseError> {
        if matches!(target.ty, TypeSpecifier::NullPointer) {
            let mut value = self.require_null_pointer_value(value)?;
            value.span = span;
            return Ok(ExpressionValue::NullPointer(value.rvalue()));
        }
        if let TypeSpecifier::Pointer {
            pointee,
            pointee_qualifiers,
        } = target.ty
        {
            let target = self.pointer_type(pointee, span)?;
            let pointer = self.cast_pointer(value, &target, pointee_qualifiers, span)?;
            return self
                .boxed_pointer_value(pointer)
                .map(ExpressionValue::Pointer);
        }
        let ty = self.lower_type(target.ty, span)?;
        let mut value = self.cast_value(value, &ty)?;
        value.qualifiers = self.prvalue_qualifiers(&ty, target.qualifiers);
        value.span = span;
        Ok(value.into())
    }

    pub(super) fn cast_value(
        &mut self,
        value: ExpressionValue,
        target: &TypeResolution,
    ) -> Result<Value, ParseError> {
        if self.is_source_class(target) {
            let value = self.rvalue(value)?;
            self.require_volatile_scalar(value.qualifiers, &value.ty, value.span)?;
            let mut value = if self.source_types_equal(&value.ty, target)
                || self.dimension_conversion(&value.ty, target)
            {
                self.convert_value(value.into(), target)?
            } else {
                self.aggregate_cast_value(value, target)?
            };
            value.category = ValueCategory::Prvalue;
            value.qualifiers = Qualifiers::NONE;
            value.constant = value.constant.non_literal();
            return Ok(value);
        }
        if *target.inner_with(&self.module.types) == TypeInner::Scalar(Scalar::BOOL) {
            if let ExpressionValue::NullPointer(value) = value {
                return self.null_pointer_boolean(value);
            }
        }
        if *target.inner_with(&self.module.types) != TypeInner::Scalar(Scalar::BOOL)
            || !self.is_pointer_operand(&value)
        {
            self.require_scalar_type(value.shader_type()?, value.span())?;
        }
        let mut value = self.convert_value(value, target)?;
        value.constant = value.constant.non_literal();
        Ok(value)
    }
}
