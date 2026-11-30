use super::*;

/// Postfix terms used only to compare dependent kernel parameter declarations.
#[derive(Clone, Copy, Debug, Eq, Hash, PartialEq)]
pub(super) enum ExtentExpressionTerm {
    Parameter(u32),
    Literal(TemplateValue),
    GlobalConstant(Handle<crate::Constant>),
    Unary(char),
    Binary(BinaryOperator),
    Conditional,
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

impl Parser<'_> {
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
