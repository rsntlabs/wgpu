use super::*;

/// Postfix terms used only to compare dependent kernel parameter declarations.
#[derive(Clone, Copy, Debug, Eq, Hash, PartialEq)]
pub(super) enum ExtentExpressionTerm {
    Parameter(u32),
    Literal(TemplateValue),
    GlobalConstant(Handle<crate::Constant>),
    TypeQuery {
        operator: ExtentTypeQueryOperator,
        ty: TypeSpecifier,
        qualifiers: Qualifiers,
    },
    Unary(char),
    Binary(BinaryOperator),
    Conditional,
}

impl ExtentExpressionTerm {
    pub(super) const fn is_dependent(self) -> bool {
        matches!(
            self,
            Self::Parameter(_)
                | Self::TypeQuery {
                    ty: TypeSpecifier::TemplateParameter(_),
                    ..
                }
        )
    }
}

#[derive(Clone, Copy, Debug, Eq, Hash, PartialEq)]
pub(super) enum ExtentTypeQueryOperator {
    SizeOf,
    AlignOf,
}

pub(super) const fn kernel_extent_token(token: Token<'_>) -> bool {
    matches!(
        token,
        Token::Number(_)
            | Token::Paren('(' | ')')
            | Token::Operation('~' | '!' | '?')
            | Token::Separator(':')
    ) || expressions::binary_operator(token).is_some()
}

impl<'a> Parser<'a> {
    pub(super) fn kernel_extent_word(&self, name: &str) -> Option<ExtentExpressionTerm> {
        if matches!(name, "true" | "false") {
            return Some(ExtentExpressionTerm::Literal(TemplateValue::Bool(
                name == "true",
            )));
        }
        match self.function.symbol_table.lookup(name) {
            Some(&Symbol::TemplateParameter { index, .. }) => {
                return Some(ExtentExpressionTerm::Parameter(index));
            }
            Some(_) => return None,
            None => {}
        }
        let &GlobalDeclaration::Constant {
            handle: Some(handle),
            literal: Some(literal),
            ..
        } = self.global_declarations.get(name)?
        else {
            return None;
        };
        matches!(
            literal.scalar().kind,
            ScalarKind::Bool | ScalarKind::Sint | ScalarKind::Uint
        )
        .then_some(ExtentExpressionTerm::GlobalConstant(handle))
    }

    pub(super) fn kernel_extent_type_query(
        &mut self,
        name: &str,
        lexer: &Lexer<'a>,
    ) -> Result<Option<(Lexer<'a>, ExtentExpressionTerm)>, ParseError> {
        let operator = match name {
            "sizeof" => ExtentTypeQueryOperator::SizeOf,
            "alignof" => ExtentTypeQueryOperator::AlignOf,
            _ => return Ok(None),
        };
        let mut end = lexer.clone();
        let (token, span) = end.next()?;
        self.parameter_expansion_budget.charge_work(1, span)?;
        if token != Token::Paren('(') {
            return Ok(None);
        }

        let start = end.clone();
        let mut count = 0;
        let close = loop {
            let position = end.position();
            let (token, span) = end.next()?;
            self.parameter_expansion_budget.charge_work(1, span)?;
            match token {
                Token::Word(_) | Token::ScopeResolution => count += 1,
                Token::Paren(')') if count != 0 => break position,
                _ => return Ok(None),
            }
        };

        self.parameter_expansion_budget.charge_work(count, span)?;
        let mut operand = start.bounded(close);
        let ty = if count == 1 {
            let (Token::Word(name), _) = operand.next()? else {
                return Ok(None);
            };
            let Some(ty) = self.type_name(name) else {
                return Ok(None);
            };
            ty
        } else {
            let Ok(ty) = self.parse_type_from(&mut operand) else {
                return Ok(None);
            };
            if operand.next()?.0 != Token::End {
                return Ok(None);
            }
            ty
        };
        let supported = match ty.ty {
            TypeSpecifier::TemplateParameter(_) => count == 1 && ty.qualifiers == Qualifiers::NONE,
            TypeSpecifier::Array(array)
                if operator == ExtentTypeQueryOperator::SizeOf
                    && self.is_incomplete_array(array) =>
            {
                return Err(ParseError {
                    message: String::from("sizeof requires a complete object type"),
                    span,
                });
            }
            TypeSpecifier::Array(_)
            | TypeSpecifier::Structure(_)
            | TypeSpecifier::Vector { .. }
            | TypeSpecifier::Dim3 => true,
            ty => ty.source_scalar().is_some(),
        };
        Ok(supported.then_some((
            end,
            ExtentExpressionTerm::TypeQuery {
                operator,
                ty: ty.ty,
                qualifiers: ty.qualifiers,
            },
        )))
    }

    pub(super) fn kernel_extent_expression(&mut self) -> Result<ArrayExtent, ParseError> {
        let span = self.lexer.peek()?.1;
        let mut terms = Vec::new();
        self.kernel_extent_terms(0, 0, &mut terms)?;
        let end = self.lexer.expect_span(Token::Paren(']'))?;
        self.parameter_expansion_budget.charge_work(1, end)?;
        if let &[ExtentExpressionTerm::Parameter(index)] = terms.as_slice() {
            return Ok(ArrayExtent::Parameter(index));
        }

        self.parameter_expansion_budget
            .charge_work(terms.len().saturating_mul(2), span)?;
        let handle = match self.templates.extent_expressions.get(&terms) {
            Some(handle) => handle,
            None => {
                self.parameter_expansion_budget.charge_nodes(1, span)?;
                self.parameter_expansion_budget
                    .charge_slice::<(Vec<ExtentExpressionTerm>, Span)>(1, span)?;
                self.templates.extent_expressions.insert(terms, span)
            }
        };
        Ok(ArrayExtent::Expression(handle))
    }

    fn kernel_extent_terms(
        &mut self,
        minimum_precedence: u8,
        depth: u8,
        terms: &mut Vec<ExtentExpressionTerm>,
    ) -> Result<(), ParseError> {
        self.kernel_extent_operand(depth, terms)?;
        while let Some((operator, precedence)) = expressions::binary_operator(self.lexer.peek()?.0)
        {
            if precedence < minimum_precedence {
                break;
            }
            let span = self.lexer.next()?.1;
            self.parameter_expansion_budget.charge_work(1, span)?;
            self.kernel_extent_terms(precedence + 1, depth + 1, terms)?;
            self.push_extent_term(terms, ExtentExpressionTerm::Binary(operator), span)?;
        }
        if minimum_precedence == 0 && self.lexer.peek()?.0 == Token::Operation('?') {
            let question = self.lexer.next()?.1;
            self.parameter_expansion_budget.charge_work(1, question)?;
            self.kernel_extent_terms(0, depth + 1, terms)?;
            let colon = self.lexer.expect_span(Token::Separator(':'))?;
            self.parameter_expansion_budget.charge_work(1, colon)?;
            self.kernel_extent_terms(0, depth + 1, terms)?;
            self.push_extent_term(terms, ExtentExpressionTerm::Conditional, question)?;
        }
        Ok(())
    }

    fn kernel_extent_operand(
        &mut self,
        depth: u8,
        terms: &mut Vec<ExtentExpressionTerm>,
    ) -> Result<(), ParseError> {
        if depth >= 64 {
            return self.fail("CUDA expression nesting limit exceeded");
        }
        let (token, span) = self.lexer.next()?;
        self.parameter_expansion_budget.charge_work(1, span)?;
        let invalid = || ParseError {
            message: String::from("expected an integral operand in dependent kernel array extent"),
            span,
        };
        let term = match token {
            Token::Word(name @ ("sizeof" | "alignof")) => {
                let Some((end, term)) = self.kernel_extent_type_query(name, &self.lexer.clone())?
                else {
                    return Err(invalid());
                };
                self.lexer = end;
                term
            }
            Token::Word(name) => self.kernel_extent_word(name).ok_or_else(invalid)?,
            Token::Number(text) => {
                self.parameter_expansion_budget
                    .charge_work(text.len(), span)?;
                if text.contains('\'') {
                    self.parameter_expansion_budget
                        .charge_bytes(text.len(), span)?;
                }
                let value = number::parse_integer(text)
                    .and_then(|number| TemplateValue::converted(number.literal, number.scalar))
                    .ok_or_else(invalid)?;
                ExtentExpressionTerm::Literal(value)
            }
            Token::Operation(operator @ ('+' | '-' | '~' | '!')) => {
                self.kernel_extent_operand(depth + 1, terms)?;
                ExtentExpressionTerm::Unary(operator)
            }
            Token::Paren('(') => {
                self.kernel_extent_terms(0, depth + 1, terms)?;
                let end = self.lexer.expect_span(Token::Paren(')'))?;
                return self.parameter_expansion_budget.charge_work(1, end);
            }
            _ => return Err(invalid()),
        };
        self.push_extent_term(terms, term, span)
    }

    fn push_extent_term(
        &mut self,
        terms: &mut Vec<ExtentExpressionTerm>,
        term: ExtentExpressionTerm,
        span: Span,
    ) -> Result<(), ParseError> {
        self.parameter_expansion_budget
            .charge_slice::<ExtentExpressionTerm>(1, span)?;
        terms.push(term);
        Ok(())
    }
}
