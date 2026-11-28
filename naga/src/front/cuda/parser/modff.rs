use super::*;

use super::float_helpers::FloatMathFunction;

pub(super) const MODFF_EXPRESSIONS: usize = 20;

impl Parser<'_> {
    pub(super) fn modff_parts(
        &mut self,
        value: Handle<Expression>,
        span: Span,
    ) -> Result<[Handle<Expression>; 2], ParseError> {
        use BinaryOperator as Op;

        self.activate_parameter_expansion(span)?;
        self.prepare_parameter_bindings(span)?;
        self.parameter_expansion_budget
            .preflight_expressions(MODFF_EXPRESSIONS, span)?;
        let literal = |parser: &mut Self, value| {
            parser.append(Expression::Literal(Literal::U32(value)), span)
        };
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
        let magnitude_mask = literal(self, 0x7fff_ffff)?;
        let sign_mask = literal(self, 0x8000_0000)?;
        let infinity = literal(self, 0x7f80_0000)?;
        let quiet_nan = literal(self, 0x7fc0_0000)?;
        let magnitude = binary(self, Op::And, bits, magnitude_mask)?;
        let sign = binary(self, Op::And, bits, sign_mask)?;
        let integral = self.call_float_math_bits(value, FloatMathFunction::Truncate, span)?;
        let negated_integral = binary(self, Op::ExclusiveOr, integral, sign_mask)?;
        let difference = self.call_fadd_rn_bits(bits, negated_integral, span)?;
        let fraction = binary(self, Op::And, difference, magnitude_mask)?;
        let fraction = binary(self, Op::InclusiveOr, fraction, sign)?;
        let is_infinite = binary(self, Op::Equal, magnitude, infinity)?;
        let is_nan = binary(self, Op::Greater, magnitude, infinity)?;
        let fraction = select(self, is_infinite, sign, fraction)?;
        let fraction = select(self, is_nan, quiet_nan, fraction)?;
        let integral = select(self, is_nan, quiet_nan, integral)?;
        let fraction = self.bitcast_scalar(fraction, Scalar::F32, span)?;
        let integral = self.bitcast_scalar(integral, Scalar::F32, span)?;
        Ok([fraction, integral])
    }
}
