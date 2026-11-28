use super::*;

impl Parser<'_> {
    pub(super) fn lower_frexpf_call(
        &mut self,
        arguments: Vec<CapturedArgument>,
        span: Span,
        order: parameter_calls::ArgumentEvaluationOrder,
    ) -> Result<ExpressionResult, ParseError> {
        if arguments.len() != 2 {
            return Err(ParseError {
                message: String::from("invalid frexpf argument count"),
                span,
            });
        }
        self.activate_parameter_expansion(span)?;
        self.prepare_parameter_bindings(span)?;
        let converts_input = arguments[0].ty().and_then(|ty| self.source_scalar(ty))
            != Some(SourceScalar::Scalar(Scalar::F32));
        self.parameter_expansion_budget.preflight(|budget| {
            budget.charge_expressions(
                float_exponent::FREXPF_EXPRESSIONS + usize::from(converts_input),
                span,
            )?;
            // The mantissa uses a temporary and a store. The exponent uses one store.
            budget.charge_nodes(3, span)?;
            budget.charge_slice::<LocalVariable>(1, span)?;
            budget.charge_slice::<(Statement, Span)>(2, span)
        })?;
        self.parameter_expansion_budget.charge_nodes(1, span)?;
        self.parameter_expansion_budget
            .charge_slice::<(Statement, Span)>(1, span)?;
        let mut input = None;
        let mut output = None;
        let mut arguments = arguments.into_iter().enumerate();
        while let Some((index, argument)) = match order {
            parameter_calls::ArgumentEvaluationOrder::LeftToRight => arguments.next(),
            parameter_calls::ArgumentEvaluationOrder::RightToLeft => arguments.next_back(),
        } {
            self.parameter_expansion_budget.charge_work(1, span)?;
            self.append_block(argument.body);
            let value = argument.value.require_value()?;
            if index == 0 {
                input = Some(self.convert_scalar(value, Scalar::F32)?.handle);
            } else {
                let target = self
                    .candidate_type(functions::FunctionCandidate::Frexp, index)
                    .ok_or_else(|| ParseError {
                        message: String::from("invalid frexpf output pointer type"),
                        span,
                    })?;
                let pointer = self.convert_pointer(value, &target, Qualifiers::NONE, span)?;
                let reference = self.pointer_reference(pointer)?;
                if !reference.writable() {
                    return Err(ParseError {
                        message: String::from("frexpf requires a writable int output pointer"),
                        span,
                    });
                }
                output = Some(reference);
            }
        }
        let input = input.ok_or_else(|| ParseError {
            message: String::from("invalid frexpf argument count"),
            span,
        })?;
        let mut output = output.ok_or_else(|| ParseError {
            message: String::from("invalid frexpf argument count"),
            span,
        })?;
        let [fraction, exponent] = self.frexpf_parts(input, span)?;
        self.decorate_reference(&mut output, &mut |parser, pointer, _, _| {
            parser.push_statement(
                Statement::Store {
                    pointer,
                    value: exponent,
                },
                span,
            );
            Ok(())
        })?;
        Ok(Value {
            category: ValueCategory::Prvalue,
            qualifiers: Qualifiers::NONE,
            constant: ConstantValue::default(),
            handle: fraction,
            ty: scalar_resolution(Scalar::F32),
            span,
        }
        .into())
    }
}
