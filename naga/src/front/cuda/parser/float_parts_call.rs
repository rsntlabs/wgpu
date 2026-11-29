use super::*;

impl Parser<'_> {
    pub(super) fn lower_float_parts_call(
        &mut self,
        candidate: functions::FunctionCandidate,
        arguments: Vec<CapturedArgument>,
        span: Span,
        order: parameter_calls::ArgumentEvaluationOrder,
    ) -> Result<ExpressionResult, ParseError> {
        let (name, output_name, input_count) = match candidate {
            functions::FunctionCandidate::Frexp => ("frexpf", "int", 1),
            functions::FunctionCandidate::Modf => ("modff", "float", 1),
            functions::FunctionCandidate::Remquo => ("remquof", "int", 2),
            _ => unreachable!(),
        };
        if arguments.len() != input_count + 1 {
            return Err(ParseError {
                message: format!("invalid {name} argument count"),
                span,
            });
        }
        self.activate_parameter_expansion(span)?;
        self.prepare_parameter_bindings(span)?;
        let conversions = arguments[..input_count]
            .iter()
            .filter(|argument| {
                argument.ty().and_then(|ty| self.source_scalar(ty))
                    != Some(SourceScalar::Scalar(Scalar::F32))
            })
            .count();
        self.parameter_expansion_budget.preflight(|budget| {
            let expressions = match candidate {
                functions::FunctionCandidate::Frexp => float_exponent::FREXPF_EXPRESSIONS,
                functions::FunctionCandidate::Modf => modff::MODFF_EXPRESSIONS,
                functions::FunctionCandidate::Remquo => fmodf::REMQUOF_EXPRESSIONS,
                _ => unreachable!(),
            };
            budget.charge_expressions(expressions + conversions, span)?;
            budget.charge_nodes(
                if candidate == functions::FunctionCandidate::Remquo {
                    2
                } else {
                    3
                },
                span,
            )?;
            match candidate {
                functions::FunctionCandidate::Frexp => {
                    budget.charge_slice::<LocalVariable>(1, span)?;
                    budget.charge_slice::<(Statement, Span)>(2, span)
                }
                functions::FunctionCandidate::Modf => {
                    budget.charge_slice::<Handle<Expression>>(3, span)?;
                    budget.charge_slice::<(Statement, Span)>(3, span)
                }
                functions::FunctionCandidate::Remquo => {
                    budget.charge_slice::<Handle<Expression>>(2, span)?;
                    budget.charge_slice::<(Statement, Span)>(2, span)
                }
                _ => unreachable!(),
            }
        })?;
        self.parameter_expansion_budget.charge_nodes(1, span)?;
        self.parameter_expansion_budget
            .charge_slice::<(Statement, Span)>(1, span)?;
        let mut inputs = [None, None];
        let mut output = None;
        let mut arguments = arguments.into_iter().enumerate();
        while let Some((index, argument)) = match order {
            parameter_calls::ArgumentEvaluationOrder::LeftToRight => arguments.next(),
            parameter_calls::ArgumentEvaluationOrder::RightToLeft => arguments.next_back(),
        } {
            self.parameter_expansion_budget.charge_work(1, span)?;
            self.append_block(argument.body);
            let value = argument.value.require_value()?;
            if index < input_count {
                inputs[index] = Some(self.convert_scalar(value, Scalar::F32)?.handle);
            } else {
                let target = self
                    .candidate_type(candidate, index)
                    .ok_or_else(|| ParseError {
                        message: format!("invalid {name} output pointer type"),
                        span,
                    })?;
                let pointer = self.convert_pointer(value, &target, Qualifiers::NONE, span)?;
                let reference = self.pointer_reference(pointer)?;
                if !reference.writable() {
                    return Err(ParseError {
                        message: format!("{name} requires a writable {output_name} output pointer"),
                        span,
                    });
                }
                output = Some(reference);
            }
        }
        let input = inputs[0].ok_or_else(|| ParseError {
            message: format!("invalid {name} argument count"),
            span,
        })?;
        let mut output = output.ok_or_else(|| ParseError {
            message: format!("invalid {name} argument count"),
            span,
        })?;
        let [fraction, stored] = match candidate {
            functions::FunctionCandidate::Frexp => self.frexpf_parts(input, span)?,
            functions::FunctionCandidate::Modf => self.modff_parts(input, span)?,
            functions::FunctionCandidate::Remquo => {
                let divisor = inputs[1].ok_or_else(|| ParseError {
                    message: format!("invalid {name} argument count"),
                    span,
                })?;
                self.remquof_parts([input, divisor], span)?
            }
            _ => unreachable!(),
        };
        self.decorate_reference(&mut output, &mut |parser, pointer, _, _| {
            parser.push_statement(
                Statement::Store {
                    pointer,
                    value: stored,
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
