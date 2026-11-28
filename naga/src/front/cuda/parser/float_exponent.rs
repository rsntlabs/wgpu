use super::*;

pub(super) const FREXPF_EXPRESSIONS: usize = 40;

#[derive(Clone, Copy, PartialEq)]
pub(super) enum ExponentResult {
    Integer,
    Float,
}

impl ExponentResult {
    pub(super) const fn scalar(self) -> Scalar {
        match self {
            Self::Integer => Scalar::I32,
            Self::Float => Scalar::F32,
        }
    }
}

impl Parser<'_> {
    pub(super) fn frexpf_parts(
        &mut self,
        value: Handle<Expression>,
        span: Span,
    ) -> Result<[Handle<Expression>; 2], ParseError> {
        use BinaryOperator as Op;

        let literal = |parser: &mut Self, value| parser.append(Expression::Literal(value), span);
        let binary = |parser: &mut Self, op, left, right| {
            parser.append(Expression::Binary { op, left, right }, span)
        };
        let select = |parser: &mut Self, condition, accept, reject| {
            parser.append(
                Expression::Select {
                    condition,
                    accept,
                    reject,
                },
                span,
            )
        };
        let bits = self.bitcast_scalar(value, Scalar::U32, span)?;
        let zero = literal(self, Literal::U32(0))?;
        let integer_zero = literal(self, Literal::I32(0))?;
        let magnitude_mask = literal(self, Literal::U32(0x7fff_ffff))?;
        let sign_mask = literal(self, Literal::U32(0x8000_0000))?;
        let fraction_mask = literal(self, Literal::U32(0x007f_ffff))?;
        let infinity = literal(self, Literal::U32(0x7f80_0000))?;
        let quiet_nan = literal(self, Literal::U32(0x7fc0_0000))?;
        let half = literal(self, Literal::U32(0x3f00_0000))?;
        let width = literal(self, Literal::U32(23))?;
        let eight = literal(self, Literal::U32(8))?;
        let bias = literal(self, Literal::I32(126))?;
        let subnormal_base = literal(self, Literal::I32(-125))?;

        let magnitude = binary(self, Op::And, bits, magnitude_mask)?;
        let sign = binary(self, Op::And, bits, sign_mask)?;
        let fraction = binary(self, Op::And, bits, fraction_mask)?;
        let raw_exponent = binary(self, Op::ShiftRight, magnitude, width)?;
        let is_subnormal = binary(self, Op::Equal, raw_exponent, zero)?;
        let is_zero = binary(self, Op::Equal, magnitude, zero)?;
        let is_special = binary(self, Op::GreaterEqual, magnitude, infinity)?;
        let is_nan = binary(self, Op::Greater, magnitude, infinity)?;
        let zero_or_special = binary(self, Op::LogicalOr, is_zero, is_special)?;
        let leading_zeros = self.append(
            Expression::Math {
                fun: crate::MathFunction::CountLeadingZeros,
                arg: fraction,
                arg1: None,
                arg2: None,
                arg3: None,
            },
            span,
        )?;
        // The fraction has at most 23 bits, so this shift is always in 1..=24.
        let shift = binary(self, Op::Subtract, leading_zeros, eight)?;
        let normalized = binary(self, Op::ShiftLeft, fraction, shift)?;
        let normalized_fraction = binary(self, Op::And, normalized, fraction_mask)?;
        let fraction = select(self, is_subnormal, normalized_fraction, fraction)?;
        let fraction = binary(self, Op::InclusiveOr, fraction, half)?;
        let fraction = binary(self, Op::InclusiveOr, fraction, sign)?;
        let preserved = select(self, is_nan, quiet_nan, bits)?;

        let raw_exponent = self.append(
            Expression::As {
                expr: raw_exponent,
                target: Scalar::I32,
            },
            span,
        )?;
        let normal_exponent = binary(self, Op::Subtract, raw_exponent, bias)?;
        let shift = self.append(
            Expression::As {
                expr: shift,
                target: Scalar::I32,
            },
            span,
        )?;
        let subnormal_exponent = binary(self, Op::Subtract, subnormal_base, shift)?;
        let exponent = select(self, is_subnormal, subnormal_exponent, normal_exponent)?;
        let exponent = select(self, zero_or_special, integer_zero, exponent)?;
        let fraction = self.materialize_float_bits(
            Expression::Select {
                condition: zero_or_special,
                accept: preserved,
                reject: fraction,
            },
            span,
        )?;
        Ok([fraction, exponent])
    }

    pub(super) fn lower_float_exponent_call(
        &mut self,
        result_kind: ExponentResult,
        arguments: Vec<Value>,
        span: Span,
    ) -> Result<ExpressionResult, ParseError> {
        use BinaryOperator as Op;

        self.activate_parameter_expansion(span)?;
        self.prepare_parameter_bindings(span)?;
        let value =
            self.convert_scalar(arguments.into_iter().next().unwrap().into(), Scalar::F32)?;
        let bits = self.bitcast_scalar(value.handle, Scalar::U32, span)?;

        let literal = |parser: &mut Self, value| parser.append(Expression::Literal(value), span);
        let binary = |parser: &mut Self, op, left, right| {
            parser.append(Expression::Binary { op, left, right }, span)
        };
        let select = |parser: &mut Self, condition, accept, reject| {
            parser.append(
                Expression::Select {
                    condition,
                    accept,
                    reject,
                },
                span,
            )
        };
        let zero = literal(self, Literal::U32(0))?;
        let magnitude_mask = literal(self, Literal::U32(0x7fff_ffff))?;
        let infinity = literal(self, Literal::U32(0x7f80_0000))?;
        let exponent_shift = literal(self, Literal::U32(23))?;
        let exponent_bias = literal(self, Literal::I32(127))?;
        // A subnormal with highest set bit p has exponent p - 149.
        let subnormal_base = literal(self, Literal::I32(31 - 149))?;
        let (zero_value, infinity_value) = match result_kind {
            ExponentResult::Integer => (Literal::I32(i32::MIN), Literal::I32(i32::MAX)),
            ExponentResult::Float => (Literal::U32(0xff80_0000), Literal::U32(0x7f80_0000)),
        };
        let zero_value = literal(self, zero_value)?;
        let infinity_value = literal(self, infinity_value)?;

        let magnitude = binary(self, Op::And, bits, magnitude_mask)?;
        let biased = binary(self, Op::ShiftRight, magnitude, exponent_shift)?;
        let exponent_is_zero = binary(self, Op::Equal, biased, zero)?;
        let biased = self.append(
            Expression::As {
                expr: biased,
                target: Scalar::I32,
            },
            span,
        )?;
        let normal = binary(self, Op::Subtract, biased, exponent_bias)?;
        let leading_zeros = self.append(
            Expression::Math {
                fun: crate::MathFunction::CountLeadingZeros,
                arg: magnitude,
                arg1: None,
                arg2: None,
                arg3: None,
            },
            span,
        )?;
        let leading_zeros = self.append(
            Expression::As {
                expr: leading_zeros,
                target: Scalar::I32,
            },
            span,
        )?;
        let subnormal = binary(self, Op::Subtract, subnormal_base, leading_zeros)?;
        let finite = select(self, exponent_is_zero, subnormal, normal)?;

        let is_zero = binary(self, Op::Equal, magnitude, zero)?;
        let is_nan = binary(self, Op::Greater, magnitude, infinity)?;
        let is_infinite = binary(self, Op::Equal, magnitude, infinity)?;
        let zero_or_nan = binary(self, Op::LogicalOr, is_zero, is_nan)?;
        let (finite, zero_or_nan_value) = match result_kind {
            ExponentResult::Integer => (finite, zero_value),
            ExponentResult::Float => {
                let finite = self.append(
                    Expression::As {
                        expr: finite,
                        target: Scalar::F32,
                    },
                    span,
                )?;
                let finite = self.bitcast_scalar(finite, Scalar::U32, span)?;
                let quiet_nan = literal(self, Literal::U32(0x7fc0_0000))?;
                (finite, select(self, is_nan, quiet_nan, zero_value)?)
            }
        };
        let regular_value = select(self, is_infinite, infinity_value, finite)?;
        let result = Expression::Select {
            condition: zero_or_nan,
            accept: zero_or_nan_value,
            reject: regular_value,
        };
        let handle = match result_kind {
            ExponentResult::Integer => self.append(result, span)?,
            ExponentResult::Float => self.materialize_float_bits(result, span)?,
        };
        Ok(Value {
            category: ValueCategory::Prvalue,
            qualifiers: Qualifiers::NONE,
            constant: ConstantValue::default(),
            handle,
            ty: scalar_resolution(result_kind.scalar()),
            span,
        }
        .into())
    }
}
