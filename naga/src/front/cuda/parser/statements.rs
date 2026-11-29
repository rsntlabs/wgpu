use super::functions::ReturnType;
use super::*;

use core::num::NonZeroU32;

use super::super::preprocess::UnrollPragma;

pub(super) struct ArrayDeclaration {
    pub(super) ty: Handle<Type>,
    pub(super) element_ty: Handle<Type>,
    pub(super) count: Option<NonZeroU32>,
}

impl<'a> Parser<'a> {
    pub(super) fn block_contents(&mut self) -> Result<bool, ParseError> {
        let mut terminated = false;
        while !self.lexer.next_if(Token::Paren('}'))? {
            if self.lexer.peek()?.0 == Token::End {
                return self.fail("expected `}`");
            }
            if terminated {
                self.capture_block(Self::statement)?;
            } else {
                terminated = self.statement()?;
            }
        }
        Ok(terminated)
    }

    pub(super) fn scoped_statement(&mut self) -> Result<(crate::Block, bool), ParseError> {
        let compound = self.lexer.next_if(Token::Paren('{'))?;
        let initialization_start = self.function.push_scope();
        let result = self.capture_block(|parser| {
            if compound {
                parser.block_contents()
            } else {
                parser.statement()
            }
        });
        self.function.pop_scope(initialization_start);
        result.map(|(terminated, body)| (body, terminated))
    }

    fn selection_header_has_initializer(
        &mut self,
        kind: &str,
        span: Span,
    ) -> Result<bool, ParseError> {
        self.activate_parameter_expansion(span)?;
        let mut lookahead = self.lexer.clone();
        let mut depth = 0u32;
        loop {
            let (token, span) = lookahead.next()?;
            self.parameter_expansion_budget.charge_work(1, span)?;
            match token {
                Token::Separator(';') if depth == 0 => return Ok(true),
                Token::Paren(')') if depth == 0 => return Ok(false),
                Token::Paren('(' | '[' | '{') => {
                    depth += 1;
                    if depth > 64 {
                        return Err(ParseError {
                            message: format!("CUDA {kind} header nesting limit exceeded"),
                            span,
                        });
                    }
                }
                Token::Paren(')' | ']' | '}') if depth != 0 => depth -= 1,
                Token::End => return Ok(false),
                _ => {}
            }
        }
    }

    pub(super) fn selection_header_expression(
        &mut self,
        kind: &str,
        start: Span,
    ) -> Result<ExpressionValue, ParseError> {
        self.lexer.expect_span(Token::Paren('('))?;
        if matches!(
            self.lexer.peek()?.0,
            Token::Word("using" | "namespace" | "static_assert")
        ) {
            return self.fail(&format!(
                "unsupported declaration in C++17 {kind} initializer"
            ));
        }
        let has_initializer = self.selection_header_has_initializer(kind, start)?;
        if !has_initializer || self.lexer.next_if(Token::Separator(';'))? {
            return self.selection_condition_expression();
        }
        if self.starts_declaration()? {
            self.local_declaration()?;
            return self.selection_condition_expression();
        }
        let first = self.comma_expression_result()?;
        if self.lexer.next_if(Token::Separator(';'))? {
            self.discard_result(first)?;
            self.selection_condition_expression()
        } else {
            first.require_value()
        }
    }

    fn selection_condition_expression(&mut self) -> Result<ExpressionValue, ParseError> {
        let span = self.lexer.peek()?.1;
        self.parameter_expansion_budget.charge_work(1, span)?;
        let declaration = self.condition_declaration_follows()?;
        if declaration {
            self.scalar_condition_declaration()
        } else {
            self.comma_expression()
        }
    }

    pub(super) fn condition_declaration_follows(&self) -> Result<bool, ParseError> {
        let mut lookahead = self.lexer.clone();
        Ok(self.declaration_type_from(&mut lookahead).is_ok()
            && matches!(
                lookahead.peek()?.0,
                Token::Word(_) | Token::Operation('*' | '&') | Token::LogicalOperation('&')
            ))
    }

    pub(super) fn prepare_condition_local(
        &mut self,
        name: &str,
        span: Span,
    ) -> Result<(), ParseError> {
        self.parameter_expansion_budget.charge_nodes(2, span)?;
        self.parameter_expansion_budget
            .charge_slice::<(LocalVariable, Span)>(1, span)?;
        self.parameter_expansion_budget
            .charge_slice::<(Statement, Span)>(1, span)?;
        self.parameter_expansion_budget
            .charge_bytes(name.len(), span)?;
        Ok(())
    }

    pub(super) fn scalar_condition_declaration(&mut self) -> Result<ExpressionValue, ParseError> {
        let (declaration, is_constexpr) = self.declaration_type()?;
        let QualifiedType {
            ty: specifier,
            qualifiers,
        } = match declaration {
            DeclarationType::Explicit(ty) => ty,
            DeclarationType::Inferred { qualifiers } => {
                return self.inferred_condition_declaration(qualifiers, is_constexpr)
            }
        };
        let Some(scalar) = specifier.source_scalar() else {
            return self.fail("condition declarations require an explicit scalar value type");
        };
        if qualifiers.is_volatile {
            return self.fail("volatile automatic objects are unsupported");
        }
        let (name, span) = self.identifier()?;
        self.check_name(name, span)?;
        if !matches!(
            self.lexer.peek()?.0,
            Token::Operation('=') | Token::Paren('{')
        ) {
            return self.fail("condition declarations require an equals or brace initializer");
        }
        self.activate_parameter_expansion(span)?;
        self.prepare_parameter_bindings(span)?;
        self.parameter_expansion_budget.charge_work(1, span)?;
        self.prepare_condition_local(name, span)?;
        self.parameter_expansion_budget
            .charge_map_entry::<&str, Symbol>(1, span)?;
        self.parameter_expansion_budget
            .charge_slice::<Span>(1, span)?;
        if qualifiers.is_const && (is_constexpr || scalar.scalar().kind != ScalarKind::Float) {
            self.parameter_expansion_budget.charge_nodes(1, span)?;
            self.parameter_expansion_budget
                .charge_map_entry::<Handle<LocalVariable>, Literal>(1, span)?;
        }
        let declared_ty = self.lower_type(specifier, span)?;
        let ty = match declared_ty {
            TypeResolution::Handle(handle) => handle,
            TypeResolution::Value(ref inner) => {
                let ty = Type {
                    name: None,
                    inner: inner.clone(),
                };
                match self.module.types.get(&ty) {
                    Some(handle) => handle,
                    None => {
                        self.parameter_expansion_budget.charge_nodes(1, span)?;
                        self.parameter_expansion_budget
                            .charge_slice::<(Type, Span)>(1, span)?;
                        self.module.types.insert(ty, span)
                    }
                }
            }
        };
        let (local, pointer) = self.allocate_local(name, ty, span)?;
        self.insert_symbol(
            name,
            Symbol::Variable {
                pointer,
                ty: declared_ty.clone(),
                qualifiers,
            },
            span,
        )?;
        let initializer = if is_constexpr {
            let literal = self.constant_initializer(&declared_ty)?;
            self.function.constant_locals.insert(local, literal);
            self.materialize_literal(literal, span)?
        } else if qualifiers.is_const && scalar.scalar().kind != ScalarKind::Float {
            let (value, body) =
                self.capture_block(|parser| parser.value_initializer(&declared_ty))?;
            self.constant_local_initializer(local, value, body)?
        } else {
            self.value_initializer(&declared_ty)?.handle
        };
        if self.lexer.peek()?.0 == Token::Separator(',') {
            return self.fail("condition declarations support exactly one declarator");
        }
        let end = self.lexer.peek()?.1;
        self.store_initializer(pointer, initializer, span.until(&end))?;
        self.function.initialized_declarations.push(span);
        self.variable_expression(name, span)?.require_value()
    }

    fn if_statement(&mut self, start: Span) -> Result<bool, ParseError> {
        let initialization_start = self.function.push_scope();
        let previous_guard = self.function.protected_if_header_scope.take();
        let result = (|| {
            let condition = self.selection_header_expression("if", start)?;
            let condition = self.truthy(condition)?;
            self.lexer.expect_span(Token::Paren(')'))?;
            self.function.protected_if_header_scope =
                Some(self.function.symbol_table.scope_depth());
            let (accept, accept_terminated) = self.scoped_statement()?;
            let (reject, reject_terminated) = if self.take_ident("else")? {
                self.scoped_statement()?
            } else {
                (crate::Block::new(), false)
            };
            self.push_statement(
                Statement::If {
                    condition: condition.handle,
                    accept,
                    reject,
                },
                start,
            );
            Ok(accept_terminated && reject_terminated)
        })();
        self.function.protected_if_header_scope = previous_guard;
        self.function.pop_scope(initialization_start);
        result
    }

    pub(super) fn statement(&mut self) -> Result<bool, ParseError> {
        self.function.statement_depth += 1;
        if self.function.statement_depth > 64 {
            self.function.statement_depth -= 1;
            return self.fail("CUDA statement nesting limit exceeded");
        }
        let result = self.statement_inner();
        self.function.statement_depth -= 1;
        result
    }

    fn statement_inner(&mut self) -> Result<bool, ParseError> {
        let token = self.lexer.peek()?;
        if matches!(token.0, Token::Word("for" | "while" | "do")) {
            for pragma in self.lexer.pragmas_before() {
                self.unroll_pragma(pragma)?;
            }
        }
        let start = token.1;
        if self.lexer.next_if(Token::Separator(';'))? {
            return Ok(false);
        }
        if self.lexer.peek()?.0 == Token::Paren('{') {
            let (body, terminated) = self.scoped_statement()?;
            self.push_statement(Statement::Block(body), start);
            return Ok(terminated);
        }
        if self.lexer.peek()?.0 == Token::Word("static_assert") {
            self.static_assert_declaration()?;
            return Ok(false);
        }
        if self.take_ident("if")? {
            return self.if_statement(start);
        }
        if self.take_ident("switch")? {
            return self.switch_statement(start);
        }
        if matches!(token.0, Token::Word("case" | "default")) {
            return Err(ParseError {
                message: String::from("case and default labels require a direct switch body"),
                span: start,
            });
        }
        if self.take_ident("return")? {
            let value = if self.function.source_result
                == ReturnType::Value(TypeSpecifier::NullPointer)
            {
                if let (Token::Paren('{'), span) = self.lexer.peek()? {
                    self.null_pointer_constructor(span)?;
                } else {
                    let value = self.comma_expression()?;
                    self.require_null_pointer_value(value)?;
                }
                None
            } else if let Some(ref result) = self.function.ir.result {
                let ty = TypeResolution::Handle(result.ty);
                let source_scalar = match self.function.source_result {
                    ReturnType::Value(specifier) => specifier.source_scalar(),
                    ReturnType::Void => None,
                };
                let (token, span) = self.lexer.peek()?;
                let value = match (token, source_scalar, self.function.source_result) {
                    (
                        Token::Paren('{'),
                        Some(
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
                        ),
                        _,
                    ) => self.source_scalar_list_initializer(scalar, false)?.into(),
                    (
                        Token::Paren('{'),
                        _,
                        ReturnType::Value(
                            specifier @ (TypeSpecifier::Vector {
                                component_count: 1..=4,
                                scalar:
                                    Scalar::I16 | Scalar::U16 | Scalar::I32 | Scalar::U32 | Scalar::F32,
                            }
                            | TypeSpecifier::Structure(_)),
                        ),
                    ) => self.aggregate_value(specifier, span)?.into(),
                    (Token::Paren('{'), _, ReturnType::Value(TypeSpecifier::Dim3)) => {
                        self.dim3_constructor(span)?.into()
                    }
                    _ => self.comma_expression()?,
                };
                Some(self.convert_value(value, &ty)?.handle)
            } else {
                if self.lexer.peek()?.0 != Token::Separator(';') {
                    match self.comma_expression_result()? {
                        ExpressionResult::Value(value) => {
                            return Err(ParseError {
                                message: String::from("cannot return a value from a void function"),
                                span: value.span(),
                            })
                        }
                        ExpressionResult::ThreadBlock(value) => {
                            return Err(ParseError {
                                message: String::from(
                                    "cannot return a thread_block handle from a void function",
                                ),
                                span: value.span,
                            })
                        }
                        ExpressionResult::Void(_) => {}
                    }
                }
                None
            };
            let end = self.lexer.expect_span(Token::Separator(';'))?;
            self.push_statement(Statement::Return { value }, start.until(&end));
            return Ok(true);
        }
        if self.take_ident("__syncthreads")? {
            self.lexer.expect_span(Token::Paren('('))?;
            self.lexer.expect_span(Token::Paren(')'))?;
            let end = self.lexer.expect_span(Token::Separator(';'))?;
            self.emit_workgroup_barrier(start.until(&end))?;
            return Ok(false);
        }
        if self.take_ident("for")? {
            self.for_loop(start)?;
            return Ok(false);
        }
        if self.take_ident("while")? {
            self.while_loop(start)?;
            return Ok(false);
        }
        if self.take_ident("do")? {
            self.do_loop(start)?;
            return Ok(false);
        }
        if matches!(token.0, Token::Word("break" | "continue")) {
            self.lexer.next()?;
            if self.function.loop_depth == 0
                && (token.0 == Token::Word("continue") || self.function.switch_depth == 0)
            {
                return Err(ParseError {
                    message: if token.0 == Token::Word("continue") {
                        String::from("continue requires an enclosing loop")
                    } else {
                        String::from("break requires an enclosing loop or switch")
                    },
                    span: start,
                });
            }
            let statement = if token.0 == Token::Word("break") {
                Statement::Break
            } else {
                Statement::Continue
            };
            let end = self.lexer.expect_span(Token::Separator(';'))?;
            self.push_statement(statement, start.until(&end));
            return Ok(true);
        }
        if self.starts_declaration()? {
            self.local_declaration()?;
            return Ok(false);
        }
        self.discard_expression()?;
        self.lexer.expect_span(Token::Separator(';'))?;
        Ok(false)
    }

    fn unroll_pragma(&mut self, pragma: &'a UnrollPragma) -> Result<(), ParseError> {
        let payload = self.lexer.pragma_payload(pragma);
        let caller = core::mem::replace(&mut self.lexer, payload);
        let result = self.capture_block(|parser| {
            if parser.lexer.next_if(Token::End)? {
                return Ok(());
            }
            let expression = parser.conditional_expression()?;
            let value = parser.rvalue(expression)?;
            let literal = Self::required_constant(&value)?;
            if !matches!(
                literal,
                Literal::Bool(_)
                    | Literal::I16(_)
                    | Literal::U16(_)
                    | Literal::I32(_)
                    | Literal::U32(_)
                    | Literal::I64(_)
                    | Literal::U64(_)
            ) {
                return Err(ParseError {
                    message: String::from("unroll factor requires an integral constant expression"),
                    span: value.span,
                });
            }
            while parser.lexer.next()?.0 != Token::End {}
            Ok(())
        });
        self.lexer = caller;
        result.map(|_| ())
    }

    pub(super) fn starts_declaration(&mut self) -> Result<bool, ParseError> {
        if self.starts_alias()?
            || matches!(
                self.lexer.peek()?.0,
                Token::Word("extern" | "__shared__" | "struct" | "auto")
            )
        {
            return Ok(true);
        }
        let mut lookahead = self.lexer.clone();
        if !lookahead.next_if(Token::Word("void"))? {
            if !self.starts_type()? {
                return Ok(false);
            }
            if cooperative_groups::try_qualified_name(
                &mut lookahead,
                &self.function.symbol_table,
                &self.global_declarations,
            )?
            .is_none()
            {
                if lookahead.next()?.0 == Token::Word("decltype") {
                    self.decltype_operand_type_from(&mut lookahead)?;
                }
            }
        }
        let next = lookahead.peek()?;
        if next.0 == Token::Paren('{') {
            return Ok(false);
        }
        if next.0 != Token::Paren('(') {
            return Ok(true);
        }
        if declarations::parenthesized_declaration(self, lookahead.clone())? {
            if self.grouped_row_pointer_prefix(&mut lookahead)?.is_some() {
                return Ok(true);
            }
            return Err(ParseError {
                message: String::from("parenthesized declarators are unsupported"),
                span: next.1,
            });
        }
        Ok(false)
    }

    fn grouped_row_pointer_prefix(
        &mut self,
        lexer: &mut Lexer<'a>,
    ) -> Result<Option<(&'a str, Span, Qualifiers)>, ParseError> {
        let (token, start) = lexer.peek()?;
        if token != Token::Paren('(') {
            return Ok(None);
        }
        lexer.next()?;
        if !lexer.next_if(Token::Operation('*'))? {
            return Ok(None);
        }
        self.activate_parameter_expansion(start)?;
        self.parameter_expansion_budget.charge_work(2, start)?;
        let qualifiers =
            types::declaration_qualifiers_with_work(lexer, Qualifiers::NONE, true, |span| {
                self.parameter_expansion_budget.charge_work(1, span)
            })?;
        let (Token::Word(name), span) = lexer.next()? else {
            return Ok(None);
        };
        self.parameter_expansion_budget.charge_work(3, span)?;
        if Self::reserved_name(name)
            || !lexer.next_if(Token::Paren(')'))?
            || lexer.peek()?.0 != Token::Paren('[')
        {
            return Ok(None);
        }
        Ok(Some((name, span, qualifiers)))
    }

    pub(super) fn local_declaration(&mut self) -> Result<(), ParseError> {
        if self.starts_dynamic_shared_declaration()? {
            return self.dynamic_shared_declaration(false);
        }
        if self.lexer.peek()?.0 == Token::Word("struct") {
            return self.structure_declaration(false);
        }
        if self.starts_alias()? {
            return self.alias_declaration(false);
        }
        if self.take_ident("__shared__")? {
            return self.shared_declaration();
        }
        let (declaration, is_constexpr) = self.declaration_type()?;
        let QualifiedType {
            ty: specifier,
            qualifiers,
        } = match declaration {
            DeclarationType::Explicit(ty) => ty,
            DeclarationType::Inferred { qualifiers } => {
                return self.inferred_local_declaration(qualifiers, is_constexpr);
            }
        };
        let is_const = qualifiers.is_const;
        if matches!(specifier, TypeSpecifier::NullPointer) {
            return self.null_pointer_declaration(qualifiers, is_constexpr);
        }
        if is_constexpr && specifier.source_scalar().is_none() {
            return self.fail("constexpr requires a scalar variable");
        }
        if matches!(specifier, TypeSpecifier::ThreadBlock) {
            if qualifiers.is_volatile {
                return self.fail("volatile thread_block objects are unsupported");
            }
            return self.thread_block_declaration();
        }
        loop {
            let grouped_pointer = if self.lexer.peek()?.0 == Token::Paren('(') {
                let mut lookahead = self.lexer.clone();
                let grouped = self.grouped_row_pointer_prefix(&mut lookahead)?;
                if grouped.is_some() {
                    self.lexer = lookahead;
                }
                grouped
            } else {
                None
            };
            let explicit_pointer =
                grouped_pointer.is_some() || self.lexer.next_if(Token::Operation('*'))?;
            let pointer_alias = match specifier {
                TypeSpecifier::Pointer {
                    pointee_qualifiers, ..
                } => Some(pointee_qualifiers),
                _ => None,
            };
            if explicit_pointer && pointer_alias.is_some() {
                return self.fail("nested pointer declarations are unsupported");
            }
            if explicit_pointer || pointer_alias.is_some() {
                if is_constexpr {
                    return self.fail("constexpr pointer declarations are unsupported");
                }
                let (pointee_qualifiers, pointer_qualifiers) =
                    if let Some(pointee_qualifiers) = pointer_alias {
                        (pointee_qualifiers, qualifiers)
                    } else if let Some((_, _, pointer_qualifiers)) = grouped_pointer {
                        (qualifiers, pointer_qualifiers)
                    } else {
                        (qualifiers, types::pointer_qualifiers(&mut self.lexer)?)
                    };
                if pointer_qualifiers.is_volatile {
                    return self.fail("volatile pointer objects are unsupported");
                }
                let (span, has_initializer) = if let Some((name, span, _)) = grouped_pointer {
                    self.check_name(name, span)?;
                    let ty = self.lower_type(specifier, span)?;
                    let pointee = self.adjusted_array_pointee(&ty, span)?;
                    self.insert_symbol(name, Symbol::PendingPointer, span)?;
                    let has_initializer = self.local_pointer_initializer(
                        name,
                        span,
                        pointee,
                        pointee_qualifiers,
                        pointer_qualifiers.is_const,
                    )?;
                    (span, has_initializer)
                } else {
                    self.local_pointer_declaration(
                        specifier,
                        pointee_qualifiers,
                        pointer_qualifiers.is_const,
                    )?
                };
                if has_initializer {
                    self.function.initialized_declarations.push(span);
                }
                if self.lexer.next_if(Token::Separator(','))? {
                    continue;
                }
                self.lexer.expect_span(Token::Separator(';'))?;
                return Ok(());
            }
            if self.lexer.next_if(Token::Operation('&'))? {
                if is_constexpr {
                    return self.fail("constexpr reference declarations are unsupported");
                }
                let (name, span) = self.identifier()?;
                self.check_name(name, span)?;
                self.local_reference_declaration(name, span, specifier, qualifiers)?;
                self.function.initialized_declarations.push(span);
                if self.lexer.next_if(Token::Separator(','))? {
                    continue;
                }
                self.lexer.expect_span(Token::Separator(';'))?;
                return Ok(());
            }
            if qualifiers.is_volatile {
                return self.fail("volatile automatic objects are unsupported");
            }
            let (name, span) = self.identifier()?;
            self.check_name(name, span)?;
            let declared_ty = self.lower_type(specifier, span)?;
            let base = self.type_handle(&declared_ty, span);
            let array = self.array_declarator(base, true, span)?;
            let is_array = array.is_some();
            if is_constexpr && is_array {
                return self.fail("constexpr arrays are unsupported");
            }
            let ty = array.as_ref().map_or(base, |array| array.ty);
            let array_count = array.as_ref().and_then(|array| array.count);
            let has_initializer = !matches!(self.lexer.peek()?.0, Token::Separator(',' | ';'));
            if is_array && array_count.is_none() && !has_initializer {
                return Err(ParseError {
                    message: String::from("incomplete arrays require an initializer"),
                    span: self.lexer.peek()?.1,
                });
            }
            let requires_default_constructor = self.requires_default_constructor(ty);
            if matches!(specifier, TypeSpecifier::Array(_)) {
                self.activate_parameter_expansion(span)?;
                self.prepare_parameter_bindings(span)?;
                self.parameter_expansion_budget.charge_nodes(1, span)?;
                self.parameter_expansion_budget
                    .charge_slice::<(LocalVariable, Span)>(1, span)?;
                self.parameter_expansion_budget
                    .charge_bytes(name.len(), span)?;
                self.parameter_expansion_budget
                    .charge_map_entry::<&str, Symbol>(1, span)?;
            }
            let (local, pointer) = self.allocate_local(name, ty, span)?;
            let symbol = if is_array {
                Symbol::Array {
                    pointer,
                    ty: TypeResolution::Handle(array.as_ref().unwrap().element_ty),
                    qualifiers: Qualifiers {
                        is_const,
                        ..Qualifiers::NONE
                    },
                }
            } else {
                Symbol::Variable {
                    pointer,
                    ty: declared_ty.clone(),
                    qualifiers: Qualifiers {
                        is_const,
                        ..Qualifiers::NONE
                    },
                }
            };
            self.insert_symbol(name, symbol, span)?;
            let initializer = if is_array && array_count.is_none() {
                self.function.pending_array = Some(local);
                let element_ty = array.as_ref().unwrap().element_ty;
                let count = self.inferred_array_initializer(pointer, specifier, element_ty)?;
                let ty = self.array_type(element_ty, ArraySize::Constant(count), span, span)?;
                self.function.ir.local_variables[local].ty = ty;
                self.function.pending_array = None;
                None
            } else if is_constexpr {
                let literal = self.constant_initializer(&declared_ty)?;
                self.function.constant_locals.insert(local, literal);
                Some(self.materialize_literal(literal, span)?)
            } else if !has_initializer && requires_default_constructor {
                if is_const && !self.const_default_constructible(ty) {
                    return Err(ParseError {
                        message: String::from("const variable requires an initializer"),
                        span,
                    });
                }
                self.store_default_initializer(pointer, ty, span)?;
                None
            } else if !is_array && matches!(specifier, TypeSpecifier::Dim3) {
                Some(self.dim3_initializer()?.handle)
            } else if !is_const && matches!(self.lexer.peek()?.0, Token::Separator(',' | ';')) {
                None
            } else if is_array
                || (matches!(
                    specifier,
                    TypeSpecifier::Vector { .. } | TypeSpecifier::Structure(_)
                ) && self.starts_list_initializer()?)
            {
                self.aggregate_initializer(pointer, specifier, ty, array_count)?;
                None
            } else if !is_array
                && matches!(
                    specifier,
                    TypeSpecifier::Vector { .. } | TypeSpecifier::Structure(_)
                )
                && self.lexer.peek()?.0 == Token::Paren('(')
            {
                if declarations::parenthesized_function_declaration(self, self.lexer.clone())? {
                    return self.fail("local function declarations are unsupported");
                }
                let opening = self.lexer.expect_span(Token::Paren('('))?;
                self.parenthesized_aggregate_initializer(pointer, ty, opening, None)?;
                None
            } else if is_const
                && specifier
                    .source_scalar()
                    .is_some_and(|scalar| scalar.scalar().kind != ScalarKind::Float)
            {
                let (value, body) =
                    self.capture_block(|parser| parser.value_initializer(&declared_ty))?;
                Some(self.constant_local_initializer(local, value, body)?)
            } else {
                Some(self.value_initializer(&declared_ty)?.handle)
            };
            if has_initializer || requires_default_constructor {
                self.function.initialized_declarations.push(span);
            }
            let end = self.lexer.peek()?.1;
            let has_next_declarator = self.lexer.next_if(Token::Separator(','))?;
            if !has_next_declarator {
                self.lexer.expect_span(Token::Separator(';'))?;
            }
            if let Some(initializer) = initializer {
                self.store_initializer(pointer, initializer, span.until(&end))?;
            }
            if !has_next_declarator {
                return Ok(());
            }
        }
    }

    pub(super) fn allocate_local(
        &mut self,
        name: &str,
        ty: Handle<Type>,
        span: Span,
    ) -> Result<(Handle<LocalVariable>, Handle<Expression>), ParseError> {
        let local = self.function.ir.local_variables.append(
            LocalVariable {
                name: Some(String::from(name)),
                ty,
                init: None,
            },
            span,
        );
        let pointer = self.append(Expression::LocalVariable(local), span)?;
        Ok((local, pointer))
    }

    pub(super) fn constant_local_initializer(
        &mut self,
        local: Handle<LocalVariable>,
        value: Value,
        body: crate::Block,
    ) -> Result<Handle<Expression>, ParseError> {
        if let Some(literal) = value.constant.literal {
            self.function.constant_locals.insert(local, literal);
            self.materialize_literal(literal, value.span)
        } else {
            self.append_block(body);
            Ok(value.handle)
        }
    }

    fn shared_declaration(&mut self) -> Result<(), ParseError> {
        let type_span = self.lexer.peek()?.1;
        if self.function.kind == FunctionKind::Device {
            self.activate_parameter_expansion(type_span)?;
            self.prepare_parameter_bindings(type_span)?;
        }
        let QualifiedType {
            ty: specifier,
            qualifiers,
        } = self.parse_type()?;
        let is_const = qualifiers.is_const;
        if matches!(specifier, TypeSpecifier::Array(_)) {
            self.activate_parameter_expansion(type_span)?;
            self.prepare_parameter_bindings(type_span)?;
            self.parameter_expansion_budget
                .charge_map_entry::<&str, Symbol>(1, type_span)?;
        }
        if matches!(specifier, TypeSpecifier::Pointer { .. }) {
            return Err(ParseError {
                message: String::from("shared pointer variables are unsupported"),
                span: type_span,
            });
        }
        let declared_ty = self.lower_type(specifier, type_span)?;
        let base = self.type_handle(&declared_ty, type_span);
        let (element, _) = self.array_shape(base, type_span)?;
        if matches!(
            self.module.types[element].inner,
            TypeInner::Scalar(Scalar::BOOL)
        ) || is_const
        {
            return Err(ParseError {
                message: String::from(
                    "shared storage requires a non-const numeric scalar or vector type",
                ),
                span: type_span,
            });
        }
        let (name, span) = self.identifier()?;
        self.check_name(name, span)?;
        if self.requires_default_constructor(base) {
            return Err(ParseError {
                message: String::from("shared variables cannot require a constructor"),
                span: type_span,
            });
        }
        let array = self.array_declarator(base, false, span)?;
        let is_array = array.is_some();
        let ty = array.as_ref().map_or(base, |array| array.ty);
        if self.lexer.peek()?.0 == Token::Operation('=') {
            return self.fail("shared variables cannot have initializers");
        }
        self.lexer.expect_span(Token::Separator(';'))?;
        self.parameter_expansion_budget.charge_nodes(1, span)?;
        self.parameter_expansion_budget
            .charge_slice::<(GlobalVariable, Span)>(1, span)?;
        self.parameter_expansion_budget
            .charge_bytes(name.len(), span)?;
        let global = self.module.global_variables.append(
            GlobalVariable {
                name: Some(String::from(name)),
                space: AddressSpace::WorkGroup,
                binding: None,
                ty,
                init: None,
                memory_decorations: Default::default(),
            },
            span,
        );
        let pointer = self.append(Expression::GlobalVariable(global), span)?;
        let symbol = if is_array {
            Symbol::Array {
                pointer,
                ty: TypeResolution::Handle(array.as_ref().unwrap().element_ty),
                qualifiers,
            }
        } else {
            Symbol::Variable {
                pointer,
                ty: declared_ty,
                qualifiers,
            }
        };
        self.insert_symbol(name, symbol, span)
    }

    pub(super) fn array_declarator(
        &mut self,
        base: Handle<Type>,
        allow_inferred: bool,
        span: Span,
    ) -> Result<Option<ArrayDeclaration>, ParseError> {
        if self.lexer.next_if(Token::Paren('['))? {
            return self.array_declaration(base, allow_inferred, span).map(Some);
        }
        Ok(match self.module.types[base].inner {
            TypeInner::Array {
                base: element_ty,
                size: ArraySize::Constant(count),
                ..
            } => Some(ArrayDeclaration {
                ty: base,
                element_ty,
                count: Some(count),
            }),
            TypeInner::Array {
                base: element_ty,
                size: ArraySize::Dynamic,
                ..
            } => {
                if !allow_inferred {
                    return Err(ParseError {
                        message: String::from("this declaration requires a complete array bound"),
                        span,
                    });
                }
                self.activate_parameter_expansion(span)?;
                self.prepare_parameter_bindings(span)?;
                Some(ArrayDeclaration {
                    ty: element_ty,
                    element_ty,
                    count: None,
                })
            }
            _ => None,
        })
    }

    pub(super) fn array_declaration(
        &mut self,
        base: Handle<Type>,
        allow_inferred: bool,
        span: Span,
    ) -> Result<ArrayDeclaration, ParseError> {
        self.array_declaration_with_groups(base, allow_inferred, 0, span)
    }

    pub(super) fn array_declaration_with_groups(
        &mut self,
        base: Handle<Type>,
        allow_inferred: bool,
        mut groups: usize,
        span: Span,
    ) -> Result<ArrayDeclaration, ParseError> {
        self.activate_parameter_expansion(span)?;
        self.prepare_parameter_bindings(span)?;
        if self.is_incomplete_array(base) {
            return Err(ParseError {
                message: String::from("array elements require a complete type"),
                span,
            });
        }
        let (_, base_rank) = self.array_shape(base, span)?;
        let mut dimensions = Vec::new();
        loop {
            if dimensions.len() + base_rank == 64 {
                return self.fail("CUDA array rank limit exceeded");
            }
            let extent = if self.lexer.peek()?.0 == Token::Paren(']') {
                if !allow_inferred || !dimensions.is_empty() {
                    return self.fail("only the outermost local array bound may be inferred");
                }
                (None, self.lexer.next()?.1)
            } else {
                let (count, extent_span) = self.array_size()?;
                self.lexer.expect_span(Token::Paren(']'))?;
                (Some(count), extent_span)
            };
            self.parameter_expansion_budget
                .charge_slice::<(Option<NonZeroU32>, Span)>(1, span)?;
            self.parameter_expansion_budget.charge_work(1, span)?;
            dimensions.push(extent);
            if self.next_array_dimension(&mut groups)?.is_none() {
                break;
            }
        }
        let mut element_ty = base;
        for &(count, extent_span) in dimensions[1..].iter().rev() {
            element_ty = self.array_type(
                element_ty,
                ArraySize::Constant(count.unwrap()),
                extent_span,
                span,
            )?;
        }
        let (count, extent_span) = dimensions[0];
        let ty = match count {
            Some(count) => {
                self.array_type(element_ty, ArraySize::Constant(count), extent_span, span)?
            }
            None => element_ty,
        };
        Ok(ArrayDeclaration {
            ty,
            element_ty,
            count,
        })
    }

    pub(super) fn next_array_dimension(
        &mut self,
        groups: &mut usize,
    ) -> Result<Option<Span>, ParseError> {
        loop {
            let (token, span) = self.lexer.peek()?;
            if token == Token::Paren('[') {
                self.lexer.next()?;
                return Ok(Some(span));
            }
            if *groups == 0 {
                return Ok(None);
            }
            self.lexer.expect_span(Token::Paren(')'))?;
            *groups -= 1;
        }
    }

    pub(super) fn array_size(&mut self) -> Result<(NonZeroU32, Span), ParseError> {
        let (value, _) = self.capture_block(|parser| {
            let value = parser.expression(0)?;
            parser.rvalue(value)
        })?;
        let invalid = || ParseError {
            message: String::from("array extent must be a positive integral constant expression"),
            span: value.span,
        };
        let size = match value.constant.literal {
            Some(Literal::Bool(value)) => u32::from(value),
            Some(Literal::I16(value)) => u32::try_from(value).map_err(|_| invalid())?,
            Some(Literal::U16(value)) => u32::from(value),
            Some(Literal::I32(value)) => u32::try_from(value).map_err(|_| invalid())?,
            Some(Literal::U32(value)) => value,
            Some(Literal::I64(value)) => u32::try_from(value).map_err(|_| invalid())?,
            Some(Literal::U64(value)) => u32::try_from(value).map_err(|_| invalid())?,
            _ => return Err(invalid()),
        };
        let size = NonZeroU32::new(size).ok_or_else(invalid)?;
        Ok((size, value.span))
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn inferred_scalar_conditions_preserve_source_types_and_explicit_cv() {
        for (source, has_prefix, expected, is_const) in [
            (
                "auto header = 1L)",
                false,
                SourceScalar::Long(ScalarKind::Sint),
                false,
            ),
            (
                "constexpr auto header = 1L)",
                false,
                SourceScalar::Long(ScalarKind::Sint),
                true,
            ),
            (
                "const auto header{1})",
                false,
                SourceScalar::Scalar(Scalar::I32),
                true,
            ),
            (
                "const short original = 2; auto header = original)",
                true,
                SourceScalar::Scalar(Scalar::I16),
                false,
            ),
            (
                "const short original = 2; const auto header = original)",
                true,
                SourceScalar::Scalar(Scalar::I16),
                true,
            ),
        ] {
            let mut parser = Parser::new(Lexer::new(source).unwrap(), &Options::default());
            if has_prefix {
                parser.local_declaration().unwrap();
            }
            let value = parser.scalar_condition_declaration().unwrap();
            assert_eq!(
                parser.source_scalar(value.shader_type().unwrap()),
                Some(expected)
            );
            assert!(
                matches!(&value, &ExpressionValue::Reference(ref reference) if reference.qualifiers.is_const == is_const)
            );
            assert!(
                matches!(parser.function.symbol_table.lookup("header"), Some(&Symbol::Variable { qualifiers, .. }) if qualifiers.is_const == is_const)
            );
            if is_const {
                assert!(
                    matches!(&value, &ExpressionValue::Reference(ref reference) if reference.constant.literal.is_some())
                );
            }
            assert_eq!(parser.lexer.peek().unwrap().0, Token::Paren(')'));
        }
    }

    #[test]
    fn inferred_condition_initializer_cannot_read_its_own_shadowed_name() {
        let source = "int header = 1; if (auto header = header) {}";
        let mut parser = Parser::new(Lexer::new(source).unwrap(), &Options::default());
        parser.local_declaration().unwrap();
        let depth = parser.function.symbol_table.scope_depth();
        let outer = format!("{:?}", parser.function.symbol_table.lookup("header"));
        let initialized = parser.function.initialized_declarations.clone();
        let error = parser.statement().unwrap_err();
        assert_eq!(error.message, "auto initializer cannot use its own binding");
        assert_eq!(parser.function.symbol_table.scope_depth(), depth);
        assert_eq!(
            format!("{:?}", parser.function.symbol_table.lookup("header")),
            outer
        );
        assert_eq!(parser.function.initialized_declarations, initialized);
        assert_eq!(parser.function.protected_if_header_scope, None);
        assert_eq!(parser.function.statement_depth, 0);
    }

    #[test]
    fn inferred_condition_errors_restore_header_metadata() {
        for source in [
            "if (auto header = {1}) {}",
            "if (auto header{}) {}",
            "if (auto header{1, 2}) {}",
            "if (auto header = 1, branch = 2) {}",
            "if (auto header = 1) { int header = 2; }",
            "if (int header = 1; auto header = 2) {}",
            "if (constexpr auto header = threadIdx.x) {}",
            "switch (auto header = 1) { case 0: int branch = 2; case 1: break; }",
        ] {
            let mut parser = Parser::new(Lexer::new(source).unwrap(), &Options::default());
            let marker = Span::new(0, 1);
            let depth = parser.function.symbol_table.scope_depth();
            parser.function.protected_if_header_scope = Some(depth);
            parser.function.initialized_declarations.push(marker);
            parser
                .function
                .symbol_table
                .add("outer", Symbol::PendingAuto);
            assert!(parser.statement().is_err(), "{source}");
            assert_if_scope_restored(&parser, depth, marker);
            assert_eq!(parser.function.switch_depth, 0);
        }
    }

    #[test]
    fn scalar_condition_binding_preserves_constexpr_long_and_defers_its_read() {
        let source = "constexpr long header = 3L)";
        let mut parser = Parser::new(Lexer::new(source).unwrap(), &Options::default());
        let value = parser.scalar_condition_declaration().unwrap();
        assert_eq!(
            parser.source_scalar(value.shader_type().unwrap()),
            Some(SourceScalar::Long(ScalarKind::Sint))
        );
        assert!(
            matches!(&value, &ExpressionValue::Reference(ref reference) if reference.qualifiers.is_const && reference.constant.literal == Some(Literal::I64(3)))
        );
        assert_eq!(parser.function.ir.local_variables.len(), 1);
        assert_eq!(parser.function.initialized_declarations.len(), 1);
        assert!(!parser
            .function
            .ir
            .expressions
            .iter()
            .any(|(_, expression)| matches!(expression, &Expression::Load { .. })));
        assert!(
            matches!(parser.function.symbol_table.lookup("header"), Some(&Symbol::Variable { qualifiers, .. }) if qualifiers.is_const)
        );
        assert_eq!(parser.lexer.peek().unwrap().0, Token::Paren(')'));
    }

    #[test]
    fn scalar_condition_declarations_preflight_exhausted_budgets() {
        for source in ["int header = 1)", "auto header = 1)"] {
            for prepared in [false, true] {
                for resource in 0..3 {
                    let span = Span::new(0, 1);
                    let mut parser = Parser::new(Lexer::new(source).unwrap(), &Options::default());
                    parser.parameter_expansion_budget.activate();
                    if prepared {
                        parser.prepare_parameter_bindings(span).unwrap();
                    }
                    for bit in (0..usize::BITS).rev() {
                        let count = 1usize << bit;
                        let _ = match resource {
                            0 => parser.parameter_expansion_budget.charge_nodes(count, span),
                            1 => parser.parameter_expansion_budget.charge_bytes(count, span),
                            _ => parser.parameter_expansion_budget.charge_work(count, span),
                        };
                    }
                    assert!(parser.scalar_condition_declaration().is_err());
                    assert!(parser.parameter_expansion_budget.is_exhausted());
                    assert!(parser.module.types.is_empty());
                    assert!(parser.module.global_variables.is_empty());
                    assert!(parser.module.functions.is_empty());
                    assert!(parser.function.ir.local_variables.is_empty());
                    assert!(parser.function.ir.expressions.is_empty());
                    assert!(parser.function.initialized_declarations.is_empty());
                    assert!(parser.function.symbol_table.lookup("header").is_none());
                }
            }
        }
    }

    #[test]
    fn selection_declaration_condition_errors_restore_header_metadata() {
        for source in [
            "if (int header) {}",
            "if (int header = 1, branch = 2) {}",
            "if (int header = 1) { int header = 2; }",
            "if (int header = 1; int header = 2) {}",
            "if (constexpr int header = threadIdx.x) {}",
            "switch (int header = 1) { case 0: int branch = 2; case 1: break; }",
        ] {
            let mut parser = Parser::new(Lexer::new(source).unwrap(), &Options::default());
            let marker = Span::new(0, 1);
            let depth = parser.function.symbol_table.scope_depth();
            parser.function.protected_if_header_scope = Some(depth);
            parser.function.initialized_declarations.push(marker);
            parser
                .function
                .symbol_table
                .add("outer", Symbol::PendingAuto);
            assert!(parser.statement().is_err(), "{source}");
            assert_if_scope_restored(&parser, depth, marker);
            assert_eq!(parser.function.switch_depth, 0);
        }
    }

    #[test]
    fn statement_depth_limit_restores_depth_after_error() {
        let mut parser = Parser::new(Lexer::new(";").unwrap(), &Options::default());
        parser.function.statement_depth = 64;
        let error = parser.statement().unwrap_err();
        assert_eq!(error.message, "CUDA statement nesting limit exceeded");
        assert_eq!(parser.function.statement_depth, 64);
    }

    fn assert_if_scope_restored(parser: &Parser<'_>, depth: usize, marker: Span) {
        assert_eq!(parser.function.symbol_table.scope_depth(), depth);
        assert_eq!(parser.function.protected_if_header_scope, Some(depth));
        assert_eq!(parser.function.initialized_declarations, [marker]);
        assert!(parser.function.symbol_table.lookup("header").is_none());
        assert!(parser.function.symbol_table.lookup("branch").is_none());
        assert!(parser.function.symbol_table.lookup("inner").is_none());
        assert!(parser.function.symbol_table.lookup("outer").is_some());
        assert_eq!(parser.function.statement_depth, 0);
    }

    #[test]
    fn if_initializer_errors_restore_scope_guard_and_initialized_declarations() {
        for source in [
            "if (int header = 1; ) {}",
            "if (int header = 1; header) { int branch = 2;",
            "if (int header = 1; header) { int header = 2; }",
            "if (int header = 1; header) {} else if (int inner = 2; ) {}",
        ] {
            let mut parser = Parser::new(Lexer::new(source).unwrap(), &Options::default());
            let marker = Span::new(0, 1);
            let depth = parser.function.symbol_table.scope_depth();
            parser.function.protected_if_header_scope = Some(depth);
            parser.function.initialized_declarations.push(marker);
            parser
                .function
                .symbol_table
                .add("outer", Symbol::PendingAuto);
            parser.statement().unwrap_err();
            assert_if_scope_restored(&parser, depth, marker);
        }
    }

    #[test]
    fn if_header_lookahead_preserves_lexer_and_tracks_nested_delimiters() {
        for (source, expected) in [
            ("f(a[0], {1, 2}); ready)", true),
            ("struct Header { int member; }; ready)", true),
            ("int(value), ready)", false),
            ("f(a[0], {1, 2}))", false),
            ("unterminated", false),
        ] {
            let mut parser = Parser::new(Lexer::new(source).unwrap(), &Options::default());
            let position = parser.lexer.position();
            assert_eq!(
                parser
                    .selection_header_has_initializer("if", Span::new(0, 1))
                    .unwrap(),
                expected
            );
            assert_eq!(parser.lexer.position(), position);
        }
    }

    #[test]
    fn if_header_work_exhaustion_restores_scope_and_guard() {
        let source = "if (int header = 1; header) {}";
        let mut parser = Parser::new(Lexer::new(source).unwrap(), &Options::default());
        let marker = Span::new(0, 1);
        parser.parameter_expansion_budget.activate();
        parser.prepare_parameter_bindings(marker).unwrap();
        let depth = parser.function.symbol_table.scope_depth();
        parser.function.protected_if_header_scope = Some(depth);
        parser.function.initialized_declarations.push(marker);
        parser
            .function
            .symbol_table
            .add("outer", Symbol::PendingAuto);
        for bit in (0..usize::BITS).rev() {
            let _ = parser
                .parameter_expansion_budget
                .charge_work(1usize << bit, marker);
        }
        parser.statement().unwrap_err();
        assert!(parser.parameter_expansion_budget.is_exhausted());
        assert_if_scope_restored(&parser, depth, marker);
    }

    #[test]
    fn if_initializer_resource_errors_restore_scope_and_header_guard() {
        for exhaust_bytes in [false, true] {
            let source = "if (int header = 1; header) {}";
            let mut parser = Parser::new(Lexer::new(source).unwrap(), &Options::default());
            let marker = Span::new(0, 1);
            parser.parameter_expansion_budget.activate();
            parser.prepare_parameter_bindings(marker).unwrap();
            let depth = parser.function.symbol_table.scope_depth();
            parser.function.protected_if_header_scope = Some(depth);
            parser.function.initialized_declarations.push(marker);
            parser
                .function
                .symbol_table
                .add("outer", Symbol::PendingAuto);
            for bit in (0..usize::BITS).rev() {
                let count = 1usize << bit;
                let _ = if exhaust_bytes {
                    parser
                        .parameter_expansion_budget
                        .charge_bytes(count, marker)
                } else {
                    parser
                        .parameter_expansion_budget
                        .charge_nodes(count, marker)
                };
            }
            parser.statement().unwrap_err();
            assert!(parser.parameter_expansion_budget.is_exhausted());
            assert_if_scope_restored(&parser, depth, marker);
        }
    }
}
