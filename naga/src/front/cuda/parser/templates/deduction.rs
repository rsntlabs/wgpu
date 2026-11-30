use super::*;

impl Parser<'_> {
    pub(super) fn template_call_arguments(
        &mut self,
        template: usize,
        explicit: &[TemplateArgument],
        arguments: &[CapturedArgument],
        position: LexerPosition,
        span: Span,
    ) -> Result<Option<Vec<TemplateValue>>, ParseError> {
        let declaration = &self.templates.declarations[template];
        let parameter_count = declaration.parameters.len();
        self.parameter_expansion_budget.charge_work(
            declaration.signature.len().saturating_sub(arguments.len()),
            span,
        )?;
        if explicit.len() > parameter_count
            || !self.template_accepts_arity(template, arguments.len(), position)
        {
            return Ok(None);
        }
        self.parameter_expansion_budget
            .charge_slice::<Option<TemplateValue>>(parameter_count, span)?;
        self.parameter_expansion_budget
            .charge_work(parameter_count + arguments.len(), span)?;
        let mut values = alloc::vec![None; parameter_count];
        for (index, argument) in explicit.iter().enumerate() {
            let kind = self.templates.declarations[template].parameters[index].kind;
            let value = match (kind, argument) {
                (TemplateParameterKind::Type, &TemplateArgument::Type(ref ty)) => {
                    TemplateValue::Type {
                        ty: ty.ty,
                        qualifiers: ty.qualifiers,
                    }
                }
                (TemplateParameterKind::Value(scalar), &TemplateArgument::Value(literal)) => {
                    let Some(value) = TemplateValue::converted(literal, scalar) else {
                        return Ok(None);
                    };
                    value
                }
                _ => return Ok(None),
            };
            values[index] = Some(value);
        }
        for (index, argument) in arguments.iter().enumerate() {
            let ParameterPattern::Shader { ty, mode } =
                self.templates.declarations[template].signature[index]
            else {
                continue;
            };
            let parameter = match ty {
                PatternType::Parameter(parameter)
                | PatternType::ArrayParameter { parameter, .. } => parameter,
                PatternType::IntegralArrayParameter {
                    extent_parameter, ..
                } => extent_parameter,
                _ => continue,
            };
            let parameter = parameter as usize;
            if parameter < explicit.len() {
                continue;
            }
            let value = match ty {
                PatternType::Parameter(_) => self.deduced_argument_type(argument, mode, span)?,
                PatternType::ArrayParameter { shape, .. } => {
                    self.deduced_array_argument_type(argument, mode, shape, span)?
                }
                PatternType::IntegralArrayParameter { .. } => {
                    let kind = self.templates.declarations[template].parameters[parameter].kind;
                    self.deduced_array_extent(argument, kind, span)?
                }
                _ => unreachable!(),
            };
            let Some(value) = value else {
                return Ok(None);
            };
            if values[parameter].is_some_and(|previous| previous != value) {
                return Ok(None);
            }
            values[parameter] = Some(value);
        }
        for index in 0..values.len() {
            if values[index].is_none() {
                values[index] = self.template_default_value(template, index, position, |prior| {
                    values.get(prior).and_then(|value| *value)
                });
                if values[index].is_none() {
                    return Ok(None);
                }
            }
        }
        self.parameter_expansion_budget
            .charge_slice::<TemplateValue>(parameter_count, span)?;
        Ok(Some(values.into_iter().map(Option::unwrap).collect()))
    }

    fn deduced_array_extent(
        &mut self,
        argument: &CapturedArgument,
        kind: TemplateParameterKind,
        span: Span,
    ) -> Result<Option<TemplateValue>, ParseError> {
        self.parameter_expansion_budget.charge_work(1, span)?;
        let TemplateParameterKind::Value(scalar) = kind else {
            return Ok(None);
        };
        let Some(pointer) = argument.pointer_type(&self.module) else {
            return Ok(None);
        };
        let TypeInner::Array {
            size: ArraySize::Constant(extent),
            ..
        } = self.module.types[pointer.pointee].inner
        else {
            return Ok(None);
        };
        Ok(TemplateValue::converted(Literal::U32(extent.get()), scalar))
    }

    fn deduced_array_argument_type(
        &mut self,
        argument: &CapturedArgument,
        mode: ParameterMode,
        shape: FixedArrayShape,
        span: Span,
    ) -> Result<Option<TemplateValue>, ParseError> {
        self.parameter_expansion_budget
            .charge_work(usize::from(shape.rank), span)?;
        let ParameterMode::Pointer { qualifiers } = mode else {
            return Ok(None);
        };
        let Some(pointer) = argument.pointer_type(&self.module) else {
            return Ok(None);
        };
        let Some(base) = fixed_array_base(
            &self.module.types,
            &self.templates.array_shapes,
            pointer.pointee,
            shape,
        ) else {
            return Ok(None);
        };
        let qualifiers = pointer.qualifiers.without(qualifiers);
        if matches!(self.module.types[base].inner, TypeInner::Array { .. }) {
            return Ok(Some(TemplateValue::ArrayType {
                ty: base,
                qualifiers,
            }));
        }
        let ty = self.template_type_from_handle(base, span)?;
        Ok(Some(TemplateValue::Type { ty, qualifiers }))
    }

    fn deduced_argument_type(
        &mut self,
        argument: &CapturedArgument,
        mode: ParameterMode,
        span: Span,
    ) -> Result<Option<TemplateValue>, ParseError> {
        if let ParameterMode::Reference { qualifiers } = mode {
            if let Some(ty) = argument.ty() {
                if matches!(ty.inner_with(&self.module.types), &TypeInner::Array { .. }) {
                    let ty = self.type_handle(ty, span);
                    let qualifiers = argument
                        .reference_qualifiers()
                        .or_else(|| argument.value_qualifiers())
                        .unwrap_or(Qualifiers::NONE)
                        .without(qualifiers);
                    return Ok(Some(TemplateValue::ArrayType { ty, qualifiers }));
                }
            }
        }
        if let ParameterMode::Pointer { qualifiers } = mode {
            let Some(pointer) = argument.pointer_type(&self.module) else {
                return Ok(None);
            };
            if matches!(
                self.module.types[pointer.pointee].inner,
                TypeInner::Array { .. }
            ) {
                return Ok(Some(TemplateValue::ArrayType {
                    ty: pointer.pointee,
                    qualifiers: pointer.qualifiers.without(qualifiers),
                }));
            }
            let ty = self.template_type_from_handle(pointer.pointee, span)?;
            return Ok(Some(TemplateValue::Type {
                ty,
                qualifiers: pointer.qualifiers.without(qualifiers),
            }));
        }
        if argument.is_thread_block() {
            return Ok(
                matches!(mode, ParameterMode::Value).then_some(TemplateValue::Type {
                    ty: TypeSpecifier::ThreadBlock,
                    qualifiers: Qualifiers::NONE,
                }),
            );
        }
        let qualifiers = if let ParameterMode::Reference { qualifiers } = mode {
            if let Some(source) = argument
                .pointer_object_qualifiers()
                .or_else(|| argument.reference_qualifiers())
            {
                source.without(qualifiers)
            } else {
                let source = argument.value_qualifiers().unwrap_or(Qualifiers::NONE);
                let reference = qualifiers.union(source);
                if !reference.is_const || reference.is_volatile {
                    return Ok(None);
                }
                source.without(qualifiers)
            }
        } else {
            Qualifiers::NONE
        };
        if argument.is_null_pointer() {
            return Ok(Some(TemplateValue::Type {
                ty: TypeSpecifier::NullPointer,
                qualifiers,
            }));
        }
        if let Some(pointer) = argument.pointer_type(&self.module) {
            return Ok(Some(TemplateValue::Type {
                ty: TypeSpecifier::Pointer {
                    pointee: pointer.pointee,
                    pointee_qualifiers: pointer.qualifiers,
                },
                qualifiers,
            }));
        }
        let Some(ty) = argument.ty() else {
            return Ok(None);
        };
        let ty = match *ty {
            TypeResolution::Handle(handle) => self.template_type_from_handle(handle, span)?,
            TypeResolution::Value(TypeInner::Scalar(scalar)) => TypeSpecifier::Scalar(scalar),
            TypeResolution::Value(TypeInner::Vector { size, scalar }) => TypeSpecifier::Vector {
                component_count: u8::from(size),
                scalar,
            },
            TypeResolution::Value(_) => {
                return Err(ParseError {
                    message: String::from("unsupported source type in template argument deduction"),
                    span,
                })
            }
        };
        Ok(Some(TemplateValue::Type { ty, qualifiers }))
    }

    pub(super) fn source_candidate_better(
        &self,
        left: &CallCandidate,
        right: &CallCandidate,
        left_bindings: &mut [Option<PatternTerm>],
        right_bindings: &mut [Option<PatternTerm>],
    ) -> bool {
        if functions::better_conversion_sequences(
            left.conversions
                .iter()
                .zip(&right.conversions)
                .map(|(&left, &right)| Some((left, right))),
        ) {
            return true;
        }
        if !left
            .conversions
            .iter()
            .zip(&right.conversions)
            .all(|(left, right)| {
                left.rank == right.rank
                    && match (left.mode, right.mode) {
                        (
                            ParameterMode::Reference { qualifiers: left },
                            ParameterMode::Reference { qualifiers: right },
                        ) => left == right || (!left.contains(right) && !right.contains(left)),
                        _ => true,
                    }
            })
        {
            return false;
        }
        let supplied = left.conversions.len();
        match (&left.origin, &right.origin) {
            (&CandidateOrigin::Ordinary(_), &CandidateOrigin::Template { .. }) => true,
            (
                &CandidateOrigin::Template { template: left, .. },
                &CandidateOrigin::Template {
                    template: right, ..
                },
            ) => {
                self.pattern_deducible_from(right, left, right_bindings, supplied)
                    && !self.pattern_deducible_from(left, right, left_bindings, supplied)
            }
            _ => false,
        }
    }

    fn pattern_deducible_from(
        &self,
        formal: usize,
        actual: usize,
        bindings: &mut [Option<PatternTerm>],
        supplied: usize,
    ) -> bool {
        bindings.fill(None);
        let formal = &self.templates.declarations[formal].signature[..supplied];
        let actual = &self.templates.declarations[actual].signature[..supplied];
        formal.len() == actual.len()
            && formal.iter().zip(actual).all(|(&formal, &actual)| {
                let both_references = matches!(
                    formal,
                    ParameterPattern::Shader {
                        mode: ParameterMode::Reference { .. },
                        ..
                    } | ParameterPattern::NullPointer {
                        mode: ParameterMode::Reference { .. }
                    }
                ) && matches!(
                    actual,
                    ParameterPattern::Shader {
                        mode: ParameterMode::Reference { .. },
                        ..
                    } | ParameterPattern::NullPointer {
                        mode: ParameterMode::Reference { .. }
                    }
                );
                match_pattern(
                    self,
                    pattern_term(formal, both_references),
                    pattern_term(actual, both_references),
                    bindings,
                )
            })
    }
}

const fn pattern_term(pattern: ParameterPattern, reference_qualifiers: bool) -> PatternTerm {
    match pattern {
        ParameterPattern::NullPointer { mode } => PatternTerm::Type {
            ty: PatternType::NullPointer,
            qualifiers: if reference_qualifiers {
                match mode {
                    ParameterMode::Reference { qualifiers } => qualifiers,
                    _ => Qualifiers::NONE,
                }
            } else {
                Qualifiers::NONE
            },
        },
        ParameterPattern::ThreadBlock => PatternTerm::ThreadBlock,
        ParameterPattern::Shader {
            ty,
            mode: ParameterMode::Pointer { qualifiers },
        } => PatternTerm::Pointer {
            pointee: ty,
            qualifiers,
        },
        ParameterPattern::Shader { ty, mode } => PatternTerm::Type {
            ty,
            qualifiers: if reference_qualifiers {
                match mode {
                    ParameterMode::Reference { qualifiers } => qualifiers,
                    _ => Qualifiers::NONE,
                }
            } else {
                Qualifiers::NONE
            },
        },
    }
}

fn match_pattern(
    parser: &Parser<'_>,
    formal: PatternTerm,
    actual: PatternTerm,
    bindings: &mut [Option<PatternTerm>],
) -> bool {
    match formal {
        PatternTerm::ThreadBlock => actual == PatternTerm::ThreadBlock,
        PatternTerm::Type {
            ty: PatternType::Parameter(parameter),
            qualifiers,
        } => {
            let value = match actual {
                PatternTerm::Type {
                    ty,
                    qualifiers: actual,
                } => {
                    if !actual.contains(qualifiers) {
                        return false;
                    }
                    PatternTerm::Type {
                        ty,
                        qualifiers: actual.without(qualifiers),
                    }
                }
                actual if qualifiers == Qualifiers::NONE => actual,
                _ => return false,
            };
            bind_pattern(&mut bindings[parameter as usize], value)
        }
        PatternTerm::Type {
            ty:
                PatternType::IntegralArrayParameter {
                    element,
                    extent_parameter,
                },
            qualifiers,
        } => {
            let PatternTerm::Type {
                ty: actual,
                qualifiers: actual_qualifiers,
            } = actual
            else {
                return false;
            };
            if qualifiers != actual_qualifiers {
                return false;
            }
            let bound = match actual {
                PatternType::IntegralArrayParameter {
                    element: actual_element,
                    extent_parameter,
                } if element == actual_element => PatternTerm::ExtentParameter(extent_parameter),
                PatternType::Concrete(row) => {
                    let TypeInner::Array {
                        base,
                        size: ArraySize::Constant(extent),
                        ..
                    } = parser.module.types[row].inner
                    else {
                        return false;
                    };
                    if parser.row_element_type(base, Span::UNDEFINED).ok() != Some(element) {
                        return false;
                    }
                    PatternTerm::ExtentValue(extent)
                }
                _ => return false,
            };
            bind_pattern(&mut bindings[extent_parameter as usize], bound)
        }
        PatternTerm::Type {
            ty:
                PatternType::ArrayParameter {
                    parameter,
                    mut shape,
                },
            qualifiers,
        } => {
            let PatternTerm::Type {
                ty: mut actual,
                qualifiers: actual_qualifiers,
            } = actual
            else {
                return false;
            };
            loop {
                actual = match actual {
                    PatternType::ArrayParameter {
                        parameter,
                        shape: actual_shape,
                    } if shape.extent == actual_shape.extent => {
                        match actual_shape.next(&parser.templates.array_shapes) {
                            Some(shape) => PatternType::ArrayParameter { parameter, shape },
                            None => PatternType::Parameter(parameter),
                        }
                    }
                    PatternType::Concrete(row) => {
                        let Some(base) = fixed_array_base(
                            &parser.module.types,
                            &parser.templates.array_shapes,
                            row,
                            shape,
                        ) else {
                            return false;
                        };
                        actual = PatternType::Concrete(base);
                        break;
                    }
                    _ => return false,
                };
                let Some(next) = shape.next(&parser.templates.array_shapes) else {
                    break;
                };
                shape = next;
            }
            match_pattern(
                parser,
                PatternTerm::Type {
                    ty: PatternType::Parameter(parameter),
                    qualifiers,
                },
                PatternTerm::Type {
                    ty: actual,
                    qualifiers: actual_qualifiers,
                },
                bindings,
            )
        }
        PatternTerm::Type { .. }
        | PatternTerm::ExtentParameter(_)
        | PatternTerm::ExtentValue(_) => formal == actual,
        PatternTerm::Pointer {
            pointee,
            qualifiers,
        } => {
            let PatternTerm::Pointer {
                pointee: actual,
                qualifiers: actual_qualifiers,
            } = actual
            else {
                return false;
            };
            actual_qualifiers.contains(qualifiers)
                && match_pattern(
                    parser,
                    PatternTerm::Type {
                        ty: pointee,
                        qualifiers: Qualifiers::NONE,
                    },
                    PatternTerm::Type {
                        ty: actual,
                        qualifiers: actual_qualifiers.without(qualifiers),
                    },
                    bindings,
                )
        }
    }
}

fn bind_pattern(slot: &mut Option<PatternTerm>, value: PatternTerm) -> bool {
    if slot.is_some_and(|previous| previous != value) {
        return false;
    }
    *slot = Some(value);
    true
}
