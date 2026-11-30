mod deduction;

use core::num::NonZeroU32;

use super::super::lexer::LexerPosition;
use super::functions::{
    ArgumentConversion, FunctionCandidate, FunctionHeader, OverloadResolution, ReturnType,
};
use super::*;

#[derive(Clone, Copy, Debug, Eq, Hash, PartialEq)]
enum TemplateValue {
    Short(i16),
    UnsignedShort(u16),
    Int(i32),
    Uint(u32),
    Long(i64),
    UnsignedLong(u64),
    LongLong(i64),
    UnsignedLongLong(u64),
    Bool(bool),
    Type {
        ty: TypeSpecifier,
        qualifiers: Qualifiers,
    },
    ArrayType {
        ty: Handle<Type>,
        qualifiers: Qualifiers,
    },
}

impl TemplateValue {
    const fn literal(self) -> Literal {
        match self {
            Self::Short(value) => Literal::I16(value),
            Self::UnsignedShort(value) => Literal::U16(value),
            Self::Int(value) => Literal::I32(value),
            Self::Uint(value) => Literal::U32(value),
            Self::Long(value) | Self::LongLong(value) => Literal::I64(value),
            Self::UnsignedLong(value) | Self::UnsignedLongLong(value) => Literal::U64(value),
            Self::Bool(value) => Literal::Bool(value),
            Self::Type { .. } | Self::ArrayType { .. } => unreachable!(),
        }
    }

    fn converted(value: Literal, scalar: SourceScalar) -> Option<Self> {
        let value = match value {
            Literal::I16(value) => i128::from(value),
            Literal::U16(value) => i128::from(value),
            Literal::I32(value) => i128::from(value),
            Literal::U32(value) => i128::from(value),
            Literal::I64(value) => i128::from(value),
            Literal::U64(value) => i128::from(value),
            Literal::Bool(value) => i128::from(value),
            _ => return None,
        };
        if let SourceScalar::Long(kind) = scalar {
            return if kind == ScalarKind::Sint {
                i64::try_from(value).ok().map(Self::Long)
            } else {
                u64::try_from(value).ok().map(Self::UnsignedLong)
            };
        }
        match scalar.scalar() {
            Scalar::I16 => i16::try_from(value).ok().map(Self::Short),
            Scalar::U16 => u16::try_from(value).ok().map(Self::UnsignedShort),
            Scalar::I32 => i32::try_from(value).ok().map(Self::Int),
            Scalar::U32 => u32::try_from(value).ok().map(Self::Uint),
            Scalar::I64 => i64::try_from(value).ok().map(Self::LongLong),
            Scalar::U64 => u64::try_from(value).ok().map(Self::UnsignedLongLong),
            Scalar::BOOL if value == 0 || value == 1 => Some(Self::Bool(value != 0)),
            _ => None,
        }
    }

    fn spelling(self) -> String {
        match self {
            Self::Short(value) => format!("{value}"),
            Self::UnsignedShort(value) => format!("{value}u"),
            Self::Int(value) => format!("{value}"),
            Self::Uint(value) => format!("{value}u"),
            Self::Long(value) => format!("{value}L"),
            Self::UnsignedLong(value) => format!("{value}UL"),
            Self::LongLong(value) => format!("{value}LL"),
            Self::UnsignedLongLong(value) => format!("{value}ULL"),
            Self::Bool(value) => String::from(if value { "true" } else { "false" }),
            Self::Type { .. } | Self::ArrayType { .. } => unreachable!(),
        }
    }
}

#[derive(Clone)]
enum TemplateArgument {
    Type(QualifiedType),
    Value(Literal),
}

#[derive(Clone, Copy, Eq, PartialEq)]
enum TemplateParameterKind {
    Type,
    Value(SourceScalar),
}

#[derive(Clone)]
struct TemplateParameter<'a> {
    name: &'a str,
    index: u32,
    kind: TemplateParameterKind,
    span: Span,
}

#[derive(Clone)]
struct SignatureSource<'a> {
    start: Lexer<'a>,
    end: LexerPosition,
}

struct ResolvedSignature {
    parameters: Vec<SourceParameter>,
    result: Option<Handle<Type>>,
    source_result: ReturnType,
    result_qualifiers: Qualifiers,
}

#[derive(Clone, Copy, Eq, PartialEq)]
enum PatternType {
    Concrete(Handle<Type>),
    NullPointer,
    Parameter(u32),
    ArrayParameter {
        parameter: u32,
        shape: FixedArrayShape,
    },
    IntegralArrayParameter {
        element: TypeSpecifier,
        extent_parameter: u32,
        prefix: Option<Handle<FixedArrayShape>>,
        suffix: Option<Handle<FixedArrayShape>>,
    },
}

#[derive(Clone, Copy, Debug, Eq, Hash, PartialEq)]
struct FixedArrayShape {
    extent: NonZeroU32,
    tail: Option<Handle<FixedArrayShape>>,
    rank: u8,
}

impl FixedArrayShape {
    fn next(self, shapes: &crate::UniqueArena<Self>) -> Option<Self> {
        self.tail.map(|tail| shapes[tail])
    }
}

fn fixed_array_base(
    types: &crate::UniqueArena<Type>,
    shapes: &crate::UniqueArena<FixedArrayShape>,
    mut row: Handle<Type>,
    mut shape: FixedArrayShape,
) -> Option<Handle<Type>> {
    loop {
        let TypeInner::Array {
            base,
            size: ArraySize::Constant(size),
            ..
        } = types[row].inner
        else {
            return None;
        };
        if size != shape.extent {
            return None;
        }
        let Some(next) = shape.next(shapes) else {
            return Some(base);
        };
        row = base;
        shape = next;
    }
}

#[derive(Clone, Copy, Eq, PartialEq)]
enum ParameterPattern {
    Shader {
        ty: PatternType,
        mode: ParameterMode,
    },
    NullPointer {
        mode: ParameterMode,
    },
    ThreadBlock,
}

#[derive(Clone, Copy)]
enum TemplateDefaultValue {
    Fixed(TemplateValue),
    TypeParameter { index: u32, qualifiers: Qualifiers },
    ValueParameter { index: u32, scalar: SourceScalar },
}

#[derive(Clone, Copy)]
struct TemplateParameterDefault {
    value: TemplateDefaultValue,
    position: LexerPosition,
    span: Span,
}

struct FunctionTemplate<'a> {
    header: FunctionHeader<'a>,
    parameters: Vec<TemplateParameter<'a>>,
    template_defaults: Vec<Option<TemplateParameterDefault>>,
    signature: Vec<ParameterPattern>,
    defaults: Vec<Option<ScalarDefault>>,
    is_noexcept: bool,
    result: ReturnType,
    source: SignatureSource<'a>,
    globals: FastHashMap<&'a str, GlobalDeclaration>,
    definition: Option<LexerPosition>,
    launch_bounds: Option<TemplateLaunchBounds<'a>>,
}

struct TemplateLaunchBounds<'a> {
    source: SignatureSource<'a>,
    parameters: Vec<TemplateParameter<'a>>,
    globals: FastHashMap<&'a str, GlobalDeclaration>,
}

#[derive(Clone, Eq, Hash, PartialEq)]
struct InstanceKey {
    template: usize,
    arguments: Vec<TemplateValue>,
}

#[derive(Clone, Copy)]
enum InstanceTarget {
    Device(Handle<Function>),
    Kernel(usize),
}

struct Instance {
    key: InstanceKey,
    target: InstanceTarget,
    queued: bool,
    span: Span,
}

enum CandidateOrigin {
    Ordinary(FunctionCandidate),
    Template {
        template: usize,
        arguments: Vec<TemplateValue>,
    },
}

struct CallCandidate {
    origin: CandidateOrigin,
    conversions: Vec<ArgumentConversion>,
}

#[derive(Clone, Copy, Eq, PartialEq)]
enum PatternTerm {
    Type {
        ty: PatternType,
        qualifiers: Qualifiers,
    },
    Pointer {
        pointee: PatternType,
        qualifiers: Qualifiers,
    },
    ThreadBlock,
    ExtentParameter(u32),
    ExtentValue(NonZeroU32),
    SourceType {
        ty: TypeSpecifier,
        qualifiers: Qualifiers,
    },
}

#[derive(Default)]
pub(super) struct Templates<'a> {
    declarations: Vec<FunctionTemplate<'a>>,
    array_shapes: crate::UniqueArena<FixedArrayShape>,
    instances: Vec<Instance>,
    keys: FastHashMap<InstanceKey, usize>,
    pending: Vec<usize>,
    pub(super) parsing_signature: bool,
}

impl<'a> Parser<'a> {
    pub(super) fn skip_template_default(
        &mut self,
        template: usize,
        index: usize,
    ) -> Result<(), ParseError> {
        let Some(default) = self.templates.declarations[template]
            .defaults
            .get(index)
            .and_then(|value| *value)
        else {
            return self.fail("unexpected function template default argument");
        };
        while self.lexer.position() != default.position {
            let (token, span) = self.lexer.peek()?;
            self.parameter_expansion_budget.charge_work(1, span)?;
            if token == Token::End || !self.lexer.position().precedes(default.position) {
                return self.fail("invalid function template default argument source");
            }
            self.lexer.next()?;
        }
        Ok(())
    }

    fn clone_template_defaults(
        &mut self,
        template: usize,
        span: Span,
    ) -> Result<Vec<Option<ScalarDefault>>, ParseError> {
        let defaults = &self.templates.declarations[template].defaults;
        self.parameter_expansion_budget
            .charge_slice::<Option<ScalarDefault>>(defaults.len(), span)?;
        self.parameter_expansion_budget
            .charge_work(defaults.len(), span)?;
        Ok(defaults.clone())
    }

    fn template_accepts_arity(
        &self,
        template: usize,
        supplied: usize,
        position: LexerPosition,
    ) -> bool {
        let declaration = &self.templates.declarations[template];
        supplied <= declaration.signature.len()
            && (supplied..declaration.signature.len()).all(|index| {
                declaration
                    .defaults
                    .get(index)
                    .and_then(|value| *value)
                    .is_some_and(|default| default.position.precedes(position))
            })
    }

    fn template_parameter_default(
        &mut self,
        pattern: ParameterPattern,
        index: usize,
    ) -> Result<(), ParseError> {
        let (token, span) = self.lexer.peek()?;
        let has_default = token == Token::Operation('=');
        if !has_default && self.function.defaults.is_empty() {
            return Ok(());
        }
        if !has_default {
            return self.fail("default arguments must be trailing");
        }
        let ParameterPattern::Shader {
            ty: PatternType::Concrete(ty),
            mode: ParameterMode::Value,
        } = pattern
        else {
            return self.fail("default arguments require nondependent scalar value parameters");
        };
        if !matches!(self.module.types[ty].inner, TypeInner::Scalar(_)) {
            return self.fail("default arguments require nondependent scalar value parameters");
        }
        let mut source = self.lexer.clone();
        self.prepare_parameter_bindings(span)?;
        self.function.parsing_default = true;
        let parsed = self.constant_initializer(&TypeResolution::Handle(ty));
        self.function.parsing_default = false;
        let literal = parsed?;
        let position = self.lexer.position();
        source = source.bounded(position);
        loop {
            let (token, token_span) = source.next()?;
            self.parameter_expansion_budget.charge_work(1, token_span)?;
            if token == Token::End {
                break;
            }
            if let Token::Word(name) = token {
                if matches!(
                    self.function.symbol_table.lookup(name),
                    Some(Symbol::TemplateParameter { .. } | Symbol::TemplateTypeParameter { .. })
                ) {
                    return Err(ParseError {
                        message: String::from(
                            "dependent default argument expressions are unsupported",
                        ),
                        span: token_span,
                    });
                }
            }
        }
        let count = index + 1 - self.function.defaults.len();
        self.parameter_expansion_budget
            .charge_slice::<Option<ScalarDefault>>(count, span)?;
        self.parameter_expansion_budget.charge_work(count, span)?;
        self.function.defaults.resize(index + 1, None);
        self.function.defaults[index] = Some(ScalarDefault {
            literal,
            ty,
            position,
            span,
        });
        Ok(())
    }

    pub(super) fn template_parameter_value(
        &mut self,
        scalar: SourceScalar,
        literal: Option<Literal>,
        span: Span,
    ) -> Result<ExpressionResult, ParseError> {
        let literal = literal.ok_or_else(|| ParseError {
            message: String::from("dependent template parameter requires an instantiation"),
            span,
        })?;
        let ty = self.source_scalar_resolution(scalar, span)?;
        let handle = self.append(Expression::Literal(literal), span)?;
        Ok(Value {
            category: ValueCategory::Prvalue,
            qualifiers: Qualifiers::NONE,
            handle,
            ty,
            span,
            constant: literal.into(),
        }
        .into())
    }

    pub(super) fn has_function_template(&self, name: &str) -> bool {
        self.lookup_symbol(name).is_none()
            && matches!(self.global_declarations.get(name), Some(GlobalDeclaration::Functions(overloads)) if !overloads.templates.is_empty())
    }

    fn clone_template_environment(
        &mut self,
        span: Span,
    ) -> Result<FastHashMap<&'a str, GlobalDeclaration>, ParseError> {
        Self::charge_template_environment(
            &self.global_declarations,
            &mut self.parameter_expansion_budget,
            span,
        )?;
        Ok(self.global_declarations.clone())
    }

    fn charge_template_environment(
        declarations: &FastHashMap<&'a str, GlobalDeclaration>,
        budget: &mut parameter_expansion::ExpansionBudget,
        span: Span,
    ) -> Result<(), ParseError> {
        budget.charge_map_entry::<&str, GlobalDeclaration>(declarations.len(), span)?;
        budget.charge_work(declarations.len(), span)?;
        for declaration in declarations.values() {
            if let &GlobalDeclaration::Functions(ref overloads) = declaration {
                budget.charge_slice::<Handle<Function>>(overloads.functions.len(), span)?;
                budget.charge_slice::<usize>(overloads.templates.len(), span)?;
                budget.charge_work(overloads.functions.len() + overloads.templates.len(), span)?;
            }
        }
        Ok(())
    }

    fn bind_template_parameters(
        &mut self,
        parameters: &[TemplateParameter<'a>],
        arguments: Option<&[TemplateValue]>,
    ) -> Result<(), ParseError> {
        for (index, parameter) in parameters.iter().enumerate() {
            self.parameter_expansion_budget
                .charge_work(1, parameter.span)?;
            self.parameter_expansion_budget
                .charge_map_entry::<&str, Symbol>(1, parameter.span)?;
            let symbol = match parameter.kind {
                TemplateParameterKind::Value(scalar) => Symbol::TemplateParameter {
                    index: parameter.index,
                    scalar,
                    literal: arguments.map(|arguments| arguments[index].literal()),
                },
                TemplateParameterKind::Type => {
                    let ty = match arguments.map(|arguments| arguments[index]) {
                        Some(TemplateValue::Type { ty, qualifiers }) => {
                            QualifiedType { ty, qualifiers }
                        }
                        Some(TemplateValue::ArrayType { .. }) => return Err(ParseError {
                            message: String::from("template array types and array reference parameters are unsupported"),
                            span: parameter.span,
                        }),
                        None => QualifiedType {
                            ty: TypeSpecifier::TemplateParameter(parameter.index),
                            qualifiers: Qualifiers::NONE,
                        },
                        _ => unreachable!(),
                    };
                    Symbol::TemplateTypeParameter { ty }
                }
            };
            self.insert_symbol(parameter.name, symbol, parameter.span)?;
        }
        Ok(())
    }

    pub(super) fn template_declaration(&mut self) -> Result<(), ParseError> {
        let span = self.lexer.expect_span(Token::Word("template"))?;
        self.activate_parameter_expansion(span)?;
        if !self.lexer.next_if(Token::Paren('<'))? {
            return self.explicit_kernel_instantiation(span);
        }
        let saved = core::mem::replace(
            &mut self.function,
            FunctionContext::new(FunctionKind::Device),
        );
        self.templates.parsing_signature = true;
        let signature_result = self.template_signature(span);
        self.templates.parsing_signature = false;
        self.function = saved;
        let declaration = signature_result?;
        let FunctionTemplate {
            mut header,
            parameters,
            template_defaults,
            signature,
            defaults,
            is_noexcept,
            result,
            source,
            ..
        } = declaration;
        let bounds_source = header.launch_bounds.map(|_| source.clone());
        let mut source = Some(source);
        let is_definition = self.lexer.peek()?.0 == Token::Paren('{');
        if is_definition {
            self.skip_template_body()?;
        } else {
            self.lexer.expect_span(Token::Separator(';'))?;
        }
        let end = self.lexer.position();
        if let Some(&GlobalDeclaration::Functions(ref overloads)) =
            self.global_declarations.get(header.name)
        {
            let comparison_work = parameters
                .len()
                .checked_add(signature.len())
                .and_then(|count| count.checked_add(3))
                .and_then(|count| count.checked_mul(overloads.templates.len()))
                .ok_or_else(|| ParseError {
                    message: String::from("CUDA template declaration limit exceeded"),
                    span,
                })?;
            self.parameter_expansion_budget
                .charge_work(comparison_work, span)?;
        }
        let previous = match self.global_declarations.get(header.name) {
            Some(&GlobalDeclaration::Functions(ref overloads)) => {
                overloads.templates.iter().copied().find(|&id| {
                    let previous = &self.templates.declarations[id];
                    previous.parameters.len() == parameters.len()
                        && previous
                            .parameters
                            .iter()
                            .zip(&parameters)
                            .all(|(left, right)| left.kind == right.kind)
                        && previous.signature == signature
                        && previous.result == result
                        && previous.header.result_qualifiers == header.result_qualifiers
                })
            }
            Some(_) => {
                return Err(ParseError {
                    message: format!("incompatible template declaration `{}`", header.name),
                    span: header.name_span,
                })
            }
            None => None,
        };
        let id = if let Some(id) = previous {
            if !defaults.is_empty() {
                return self.fail(
                    "default arguments must appear on the initial function template declaration",
                );
            }
            let previous = &mut self.templates.declarations[id];
            if previous.header.kind != header.kind || previous.result != result {
                return Err(ParseError {
                    message: String::from("incompatible function template redeclaration"),
                    span: header.name_span,
                });
            }
            let inlining = function_declarations::check_redeclaration(
                previous.header.has_host,
                previous.header.is_static,
                previous.header.inlining,
                header.has_host,
                header.is_static,
                header.inlining,
                header.name_span,
            )?;
            if previous.is_noexcept != is_noexcept {
                return Err(ParseError {
                    message: String::from(
                        "incompatible noexcept specification in function template redeclaration",
                    ),
                    span: header.name_span,
                });
            }
            if is_definition && previous.definition.is_some() {
                return Err(ParseError {
                    message: String::from("duplicate function template definition"),
                    span: header.name_span,
                });
            }
            header.is_static = previous.header.is_static;
            header.inlining = inlining;
            previous.header.inlining = header.inlining;
            self.merge_template_parameter_defaults(id, template_defaults, header.name_span)?;
            id
        } else {
            if let Some(&GlobalDeclaration::Functions(ref overloads)) =
                self.global_declarations.get(header.name)
            {
                if header.kind == FunctionKind::Kernel
                    && (!overloads.functions.is_empty() || !overloads.templates.is_empty())
                    || overloads.templates.iter().any(|&id| {
                        self.templates.declarations[id].header.kind == FunctionKind::Kernel
                    })
                {
                    return Err(ParseError {
                        message: String::from("kernel template overloading is unsupported"),
                        span: header.name_span,
                    });
                }
            }
            self.parameter_expansion_budget
                .charge_slice::<FunctionTemplate<'_>>(1, span)?;
            self.parameter_expansion_budget
                .charge_slice::<usize>(1, span)?;
            self.parameter_expansion_budget
                .charge_map_entry::<&str, GlobalDeclaration>(1, span)?;
            let id = self.templates.declarations.len();
            self.templates.declarations.push(FunctionTemplate {
                header: header.clone(),
                parameters: Vec::new(),
                template_defaults,
                signature,
                defaults,
                is_noexcept,
                result,
                source: source.take().unwrap(),
                globals: FastHashMap::default(),
                definition: None,
                launch_bounds: None,
            });
            let &mut GlobalDeclaration::Functions(ref mut overloads) = self
                .global_declarations
                .entry(header.name)
                .or_insert_with(|| GlobalDeclaration::Functions(FunctionOverloads::default()))
            else {
                unreachable!()
            };
            overloads.templates.push(id);
            id
        };
        if self.templates.declarations[id].definition.is_none() {
            if let Some(source) = bounds_source {
                self.parameter_expansion_budget
                    .charge_slice::<TemplateLaunchBounds<'_>>(1, span)?;
                self.parameter_expansion_budget
                    .charge_slice::<TemplateParameter<'_>>(parameters.len(), span)?;
                let globals = self.clone_template_environment(span)?;
                self.templates.declarations[id].launch_bounds = Some(TemplateLaunchBounds {
                    source,
                    parameters: parameters.clone(),
                    globals,
                });
            }
        }
        if previous.is_none() || is_definition {
            let globals = self.clone_template_environment(span)?;
            let declaration = &mut self.templates.declarations[id];
            declaration.parameters = parameters;
            declaration.globals = globals;
            if let Some(source) = source {
                declaration.source = source;
            }
        }
        if is_definition {
            let declaration = &mut self.templates.declarations[id];
            declaration.header = header;
            declaration.definition = Some(end);
        }
        Ok(())
    }

    fn merge_template_parameter_defaults(
        &mut self,
        template: usize,
        incoming: Vec<Option<TemplateParameterDefault>>,
        span: Span,
    ) -> Result<(), ParseError> {
        if incoming.is_empty() {
            return Ok(());
        }
        if self.templates.declarations[template]
            .template_defaults
            .is_empty()
        {
            self.parameter_expansion_budget.charge_work(1, span)?;
            self.templates.declarations[template].template_defaults = incoming;
            return Ok(());
        }
        self.parameter_expansion_budget
            .charge_work(incoming.len(), span)?;
        self.parameter_expansion_budget
            .charge_work(incoming.len(), span)?;
        let stored = &mut self.templates.declarations[template].template_defaults;
        for (old, new) in stored.iter().zip(&incoming) {
            if old.is_some() {
                if let Some(default) = *new {
                    return Err(ParseError {
                        message: String::from("repeated default template argument"),
                        span: default.span,
                    });
                }
            }
        }
        for (old, new) in stored.iter_mut().zip(incoming) {
            if new.is_some() {
                *old = new;
            }
        }
        Ok(())
    }

    fn parse_template_argument_default(
        &mut self,
        kind: TemplateParameterKind,
        span: Span,
    ) -> Result<TemplateParameterDefault, ParseError> {
        let value = match kind {
            TemplateParameterKind::Type => {
                let mut prefix = self.lexer.clone();
                while matches!(prefix.peek()?.0, Token::Word("const" | "volatile")) {
                    self.parameter_expansion_budget.charge_work(1, span)?;
                    prefix.next()?;
                }
                let (token, token_span) = prefix.next()?;
                if let Token::Word(name) = token {
                    if matches!(
                        self.function.symbol_table.lookup(name),
                        Some(&Symbol::TemplateTypeParameter { .. })
                    ) && prefix.peek()?.0 == Token::ScopeResolution
                    {
                        return Err(ParseError {
                            message: String::from(
                                "dependent qualified template type defaults are unsupported",
                            ),
                            span: token_span,
                        });
                    }
                }
                let ty = self.parse_type()?;
                if let TypeSpecifier::TemplateParameter(index) = ty.ty {
                    if !matches!(
                        self.lexer.peek()?.0,
                        Token::Separator(',') | Token::Paren('>')
                    ) {
                        return self.fail("dependent template type declarators are unsupported");
                    }
                    TemplateDefaultValue::TypeParameter {
                        index,
                        qualifiers: ty.qualifiers,
                    }
                } else {
                    let ty = self.alias_declarator(ty)?;
                    if matches!(ty.ty, TypeSpecifier::Array(_)) {
                        return self.fail("array template type defaults are unsupported");
                    }
                    TemplateDefaultValue::Fixed(TemplateValue::Type {
                        ty: ty.ty,
                        qualifiers: ty.qualifiers,
                    })
                }
            }
            TemplateParameterKind::Value(scalar) => {
                self.parameter_expansion_budget.charge_work(1, span)?;
                let mut end = self.lexer.clone();
                let parameter = match end.next()?.0 {
                    Token::Word(name) => match self.function.symbol_table.lookup(name) {
                        Some(&Symbol::TemplateParameter { index, .. })
                            if matches!(
                                end.peek()?.0,
                                Token::Separator(',') | Token::Paren('>')
                            ) =>
                        {
                            Some(index)
                        }
                        _ => None,
                    },
                    _ => None,
                };
                if let Some(index) = parameter {
                    self.lexer = end;
                    return Ok(TemplateParameterDefault {
                        value: TemplateDefaultValue::ValueParameter { index, scalar },
                        position: self.lexer.position(),
                        span,
                    });
                }
                self.activate_parameter_expansion(span)?;
                self.prepare_parameter_bindings(span)?;
                let start = self.lexer.clone();
                let end = self.template_argument_end(&start, true)?;
                self.lexer = start.bounded(end.position());
                let previous =
                    core::mem::replace(&mut self.function.parsing_template_argument_default, true);
                let parsed = self.capture_block(|parser| {
                    let expression = parser.conditional_expression()?;
                    let value = parser.rvalue(expression)?;
                    let literal = Self::required_constant(&value)?;
                    parser.lexer.expect_span(Token::End)?;
                    TemplateValue::converted(literal, scalar).ok_or_else(|| ParseError {
                        message: String::from("default template argument is not representable in its integral parameter type"),
                        span: value.span,
                    })
                });
                self.function.parsing_template_argument_default = previous;
                self.lexer = end;
                TemplateDefaultValue::Fixed(parsed?.0)
            }
        };
        Ok(TemplateParameterDefault {
            value,
            position: self.lexer.position(),
            span,
        })
    }

    fn template_default_value(
        &self,
        template: usize,
        index: usize,
        position: LexerPosition,
        prior: impl FnOnce(usize) -> Option<TemplateValue>,
    ) -> Option<TemplateValue> {
        let default = self.templates.declarations[template]
            .template_defaults
            .get(index)
            .and_then(|default| *default)
            .filter(|default| default.position.precedes(position))?;
        match default.value {
            TemplateDefaultValue::Fixed(value) => Some(value),
            TemplateDefaultValue::ValueParameter {
                index: parameter,
                scalar,
            } => {
                let parameter = parameter as usize;
                if parameter >= index {
                    return None;
                }
                let value = prior(parameter)?;
                match value {
                    TemplateValue::Type { .. } | TemplateValue::ArrayType { .. } => None,
                    _ => TemplateValue::converted(value.literal(), scalar),
                }
            }
            TemplateDefaultValue::TypeParameter {
                index: parameter,
                qualifiers,
            } => {
                let parameter = parameter as usize;
                if parameter >= index {
                    return None;
                }
                match prior(parameter)? {
                    TemplateValue::Type {
                        ty,
                        qualifiers: existing,
                    } => Some(TemplateValue::Type {
                        ty,
                        qualifiers: existing.union(qualifiers),
                    }),
                    TemplateValue::ArrayType {
                        ty,
                        qualifiers: existing,
                    } => Some(TemplateValue::ArrayType {
                        ty,
                        qualifiers: existing.union(qualifiers),
                    }),
                    _ => None,
                }
            }
        }
    }

    fn template_signature(&mut self, span: Span) -> Result<FunctionTemplate<'a>, ParseError> {
        self.prepare_parameter_bindings(span)?;
        if self.lexer.peek()?.0 == Token::Paren('>') {
            return self.fail("explicit template specializations are unsupported");
        }
        let mut parameters = Vec::new();
        let mut template_defaults = Vec::new();
        loop {
            let parameter_span = self.lexer.peek()?.1;
            let kind = if self.lexer.next_if(Token::Word("typename"))?
                || self.lexer.next_if(Token::Word("class"))?
            {
                TemplateParameterKind::Type
            } else {
                let ty = self.parse_type()?;
                let Some(scalar) = ty
                    .ty
                    .source_scalar()
                    .filter(|scalar| scalar.scalar().kind != ScalarKind::Float)
                else {
                    return Err(ParseError {
                        message: String::from(
                            "non-type template parameters require a supported integral scalar type",
                        ),
                        span: parameter_span,
                    });
                };
                TemplateParameterKind::Value(scalar)
            };
            let (name, name_span) = self.identifier()?;
            self.check_name(name, name_span)?;
            self.parameter_expansion_budget
                .charge_slice::<TemplateParameter<'_>>(1, name_span)?;
            let parameter = TemplateParameter {
                name,
                index: u32::try_from(parameters.len()).map_err(|_| ParseError {
                    message: String::from("CUDA template parameter limit exceeded"),
                    span: name_span,
                })?,
                kind,
                span: name_span,
            };
            let default = if self.lexer.peek()?.0 == Token::Operation('=') {
                let span = self.lexer.next()?.1;
                Some(self.parse_template_argument_default(kind, span)?)
            } else {
                None
            };
            if default.is_some() || !template_defaults.is_empty() {
                let count = parameters.len() + 1 - template_defaults.len();
                self.parameter_expansion_budget
                    .charge_slice::<Option<TemplateParameterDefault>>(count, name_span)?;
                self.parameter_expansion_budget
                    .charge_work(count, name_span)?;
                template_defaults.resize(parameters.len() + 1, None);
                template_defaults[parameters.len()] = default;
            }
            self.bind_template_parameters(core::slice::from_ref(&parameter), None)?;
            parameters.push(parameter);
            if self.lexer.next_if(Token::Paren('>'))? {
                break;
            }
            self.lexer.expect_span(Token::Separator(','))?;
        }
        let source = self.lexer.clone();
        let mut header = self.function_header(false)?;
        if header.operator.is_some() {
            return self.fail("operator templates are unsupported");
        }
        self.check_name(header.name, header.name_span)?;
        self.check_dynamic_shared_linkage(header.name, header.name_span)?;
        self.function.symbol_table.push_scope();
        let has_integral_parameter = parameters
            .iter()
            .any(|parameter| matches!(parameter.kind, TemplateParameterKind::Value(_)));
        let signature = self.template_parameter_patterns(has_integral_parameter)?;
        let defaults = core::mem::take(&mut self.function.defaults);
        if header.kind == FunctionKind::Kernel && !defaults.is_empty() {
            return self.fail("kernel template default arguments are unsupported");
        }
        self.trailing_launch_bounds(&mut header.launch_bounds)?;
        let is_noexcept = self.template_noexcept(header.kind)?.unwrap_or(false);
        let end = self.lexer.position();
        Ok(FunctionTemplate {
            result: header.result,
            header,
            parameters,
            template_defaults,
            signature,
            defaults,
            is_noexcept,
            source: SignatureSource { start: source, end },
            globals: FastHashMap::default(),
            definition: None,
            launch_bounds: None,
        })
    }

    pub(super) fn template_noexcept(
        &mut self,
        kind: FunctionKind,
    ) -> Result<Option<bool>, ParseError> {
        if kind == FunctionKind::Kernel {
            self.reject_noexcept("kernel templates")?;
            return Ok(None);
        }
        let (token, span) = self.lexer.peek()?;
        if token != Token::Word("noexcept") {
            return Ok(None);
        }
        self.parameter_expansion_budget.charge_work(1, span)?;
        self.lexer.next()?;
        let value = if self.lexer.next_if(Token::Paren('('))? {
            let (token, span) = self.lexer.next()?;
            let value = match token {
                Token::Word("true") => true,
                Token::Word("false") => false,
                _ => {
                    return Err(ParseError {
                        message: String::from("template noexcept requires `true` or `false`"),
                        span,
                    })
                }
            };
            self.lexer.expect_span(Token::Paren(')'))?;
            value
        } else {
            true
        };
        if self.lexer.peek()?.0 == Token::Word("noexcept") {
            return self.fail("duplicate noexcept specification");
        }
        Ok(Some(value))
    }

    fn bind_template_function_parameter(
        &mut self,
        name: &'a str,
        pattern: ParameterPattern,
        span: Span,
    ) -> Result<(), ParseError> {
        self.parameter_expansion_budget.charge_work(1, span)?;
        self.parameter_expansion_budget
            .charge_map_entry::<&str, Symbol>(1, span)?;
        let ty = match pattern {
            ParameterPattern::Shader {
                ty: PatternType::Concrete(ty),
                mode,
            } => {
                let ty = if matches!(mode, ParameterMode::Pointer { .. }) {
                    self.query_parameter_pointer_type(ty, span)?
                } else {
                    ty
                };
                Some(SourceType::Shader(ty))
            }
            ParameterPattern::NullPointer { .. } => Some(SourceType::NullPointer),
            _ => None,
        };
        self.insert_symbol(name, Symbol::TemplateFunctionParameter(ty), span)
    }

    fn template_parameter_patterns(
        &mut self,
        has_integral_parameter: bool,
    ) -> Result<Vec<ParameterPattern>, ParseError> {
        self.lexer.expect_span(Token::Paren('('))?;
        let mut parameters = Vec::new();
        if self.lexer.next_if(Token::Paren(')'))? {
            return Ok(parameters);
        }
        if self.take_ident("void")? {
            self.lexer.expect_span(Token::Paren(')'))?;
            return Ok(parameters);
        }
        loop {
            let declaration = self.parameter_type()?;
            let (name, pattern) = if declaration.grouped_declarator {
                let prefix = self.grouped_row_pointer_declarator()?;
                let element = declaration.ty.ty;
                let integral_pattern = if has_integral_parameter {
                    self.integral_array_parameter_pattern(element, declaration.type_span)?
                } else {
                    None
                };
                let ty = match integral_pattern {
                    Some(pattern) => pattern,
                    None => match element {
                        TypeSpecifier::TemplateParameter(parameter) => {
                            self.template_array_pattern(parameter)?
                        }
                        _ => PatternType::Concrete(self.grouped_row_pointer_pointee(
                            element,
                            declaration.type_span,
                            prefix.span,
                        )?),
                    },
                };
                let pattern = ParameterPattern::Shader {
                    ty,
                    mode: ParameterMode::Pointer {
                        qualifiers: declaration.ty.qualifiers,
                    },
                };
                (prefix.name.map(|name| (name, prefix.span)), pattern)
            } else {
                let name = if !matches!(
                    self.lexer.peek()?.0,
                    Token::Separator(',')
                        | Token::Paren(')')
                        | Token::Paren('[')
                        | Token::Operation('=')
                ) {
                    let (name, span) = self.identifier()?;
                    self.check_name(name, span)?;
                    Some((name, span))
                } else {
                    None
                };
                let is_array = self.lexer.next_if(Token::Paren('['))?;
                if is_array {
                    self.skip_template_array_bound()?;
                    self.lexer.expect_span(Token::Paren(']'))?;
                }
                (
                    name,
                    self.parameter_pattern(declaration, is_array, has_integral_parameter)?,
                )
            };
            if let Some((name, span)) = name {
                self.bind_template_function_parameter(name, pattern, span)?;
            }
            self.template_parameter_default(pattern, parameters.len())?;
            self.parameter_expansion_budget
                .charge_slice::<ParameterPattern>(1, self.lexer.peek()?.1)?;
            parameters.push(pattern);
            if self.lexer.next_if(Token::Paren(')'))? {
                return Ok(parameters);
            }
            self.lexer.expect_span(Token::Separator(','))?;
        }
    }

    fn integral_array_parameter_pattern(
        &mut self,
        element: TypeSpecifier,
        type_span: Span,
    ) -> Result<Option<PatternType>, ParseError> {
        let Some((start, mut bounds, index, span)) = self.find_integral_array_bound()? else {
            return Ok(None);
        };
        if matches!(
            element,
            TypeSpecifier::Pointer { .. } | TypeSpecifier::NullPointer | TypeSpecifier::ThreadBlock
        ) {
            return Err(ParseError {
                message: String::from("unsupported row element type"),
                span,
            });
        }
        let (prefix, reserved_rank) = if self.lexer.position() == start {
            (None, 1)
        } else {
            self.lexer = self.lexer.bounded(start);
            let shape = self.template_array_shape(63)?;
            (
                Some(self.intern_fixed_array_shape(shape, type_span)?),
                usize::from(shape.rank) + 1,
            )
        };
        let (next, next_span) = bounds.peek()?;
        self.lexer = bounds;
        let has_suffix = next == Token::Paren('[');
        let (element, suffix) = match element {
            TypeSpecifier::TemplateParameter(_) if has_suffix => {
                let shape = self.template_array_shape(64 - reserved_rank)?;
                (
                    element,
                    Some(self.intern_fixed_array_shape(shape, next_span)?),
                )
            }
            TypeSpecifier::TemplateParameter(_) => (element, None),
            _ if has_suffix || matches!(element, TypeSpecifier::Array(_)) => {
                self.prepare_parameter_bindings(span)?;
                let base = self.lower_type(element, type_span)?;
                // Store a concrete suffix as its source array type so an alias for
                // the same suffix can share this declaration's signature.
                let row = self.adjusted_array_pointee(&base, reserved_rank, type_span)?;
                (TypeSpecifier::Array(row), None)
            }
            _ => (element, None),
        };
        Ok(Some(PatternType::IntegralArrayParameter {
            element,
            extent_parameter: index,
            prefix,
            suffix,
        }))
    }

    fn find_integral_array_bound(
        &mut self,
    ) -> Result<Option<(LexerPosition, Lexer<'a>, u32, Span)>, ParseError> {
        let mut bounds = self.lexer.clone();
        for _ in 0..64 {
            let start = bounds.position();
            if !bounds.next_if(Token::Paren('['))? {
                break;
            }
            let (mut token, mut span) = bounds.next()?;
            self.parameter_expansion_budget.charge_work(2, span)?;
            if let Token::Word(name) = token {
                if let Some(&Symbol::TemplateParameter { index, .. }) =
                    self.function.symbol_table.lookup(name)
                {
                    self.parameter_expansion_budget.charge_work(1, span)?;
                    if bounds.next_if(Token::Paren(']'))? {
                        return Ok(Some((start, bounds, index, span)));
                    }
                }
            }
            // Retained bounds may contain nested array type queries.
            let mut depth = 1;
            loop {
                match token {
                    Token::Paren('[') => depth += 1,
                    Token::Paren(']') => {
                        depth -= 1;
                        if depth == 0 {
                            break;
                        }
                    }
                    Token::End | Token::Separator(';') => return Ok(None),
                    _ => {}
                }
                (token, span) = bounds.next()?;
                self.parameter_expansion_budget.charge_work(1, span)?;
            }
        }
        Ok(None)
    }

    fn template_array_pattern(&mut self, parameter: u32) -> Result<PatternType, ParseError> {
        Ok(PatternType::ArrayParameter {
            parameter,
            shape: self.template_array_shape(64)?,
        })
    }

    fn template_array_shape(&mut self, max_rank: usize) -> Result<FixedArrayShape, ParseError> {
        if max_rank == 0 {
            return self.fail("CUDA array rank limit exceeded");
        }
        let span = self.lexer.expect_span(Token::Paren('['))?;
        self.prepare_parameter_bindings(span)?;
        self.parameter_expansion_budget.charge_work(1, span)?;
        let (extent, _) = self.array_size()?;
        self.lexer.expect_span(Token::Paren(']'))?;
        let mut extents = Vec::new();
        while self.lexer.next_if(Token::Paren('['))? {
            if extents.len() + 1 == max_rank {
                return self.fail("CUDA array rank limit exceeded");
            }
            self.parameter_expansion_budget.charge_work(2, span)?;
            self.parameter_expansion_budget
                .charge_slice::<(NonZeroU32, Span)>(1, span)?;
            let extent = self.array_size()?;
            self.lexer.expect_span(Token::Paren(']'))?;
            extents.push(extent);
        }
        let rank = 1 + extents.len() as u8;
        let mut tail = None;
        for (index, (extent, span)) in extents.into_iter().rev().enumerate() {
            let shape = FixedArrayShape {
                extent,
                tail,
                rank: index as u8 + 1,
            };
            tail = Some(self.intern_fixed_array_shape(shape, span)?);
        }
        Ok(FixedArrayShape { extent, tail, rank })
    }

    fn intern_fixed_array_shape(
        &mut self,
        shape: FixedArrayShape,
        span: Span,
    ) -> Result<Handle<FixedArrayShape>, ParseError> {
        if let Some(handle) = self.templates.array_shapes.get(&shape) {
            return Ok(handle);
        }
        self.parameter_expansion_budget.charge_nodes(1, span)?;
        self.parameter_expansion_budget
            .charge_slice::<(FixedArrayShape, Span)>(1, span)?;
        Ok(self.templates.array_shapes.insert(shape, span))
    }

    fn parameter_pattern(
        &mut self,
        declaration: signatures::ParameterType,
        is_array: bool,
        has_integral_parameter: bool,
    ) -> Result<ParameterPattern, ParseError> {
        let signatures::ParameterType {
            ty,
            pointer_qualifiers,
            is_reference,
            type_span,
            declarator_span,
            ..
        } = declaration;
        let pointer = pointer_qualifiers.is_some() || is_array;
        if is_array && (pointer_qualifiers.is_some() || is_reference) {
            return Err(ParseError {
                message: String::from("array pointer and reference parameters are unsupported"),
                span: declarator_span,
            });
        }
        if pointer_qualifiers.is_some() && is_reference {
            return Err(ParseError {
                message: String::from("pointer reference parameters are unsupported"),
                span: declarator_span,
            });
        }
        let has_inner_bounds = is_array && self.lexer.peek()?.0 == Token::Paren('[');
        if has_inner_bounds && has_integral_parameter {
            if let Some(pattern) = self.integral_array_parameter_pattern(ty.ty, type_span)? {
                return Ok(ParameterPattern::Shader {
                    ty: pattern,
                    mode: ParameterMode::Pointer {
                        qualifiers: ty.qualifiers,
                    },
                });
            }
        }
        let (base, qualifiers, is_pointer) = match ty.ty {
            TypeSpecifier::NullPointer => {
                if pointer || ty.qualifiers.is_volatile {
                    return Err(ParseError {
                        message: String::from(
                            "pointers, arrays and volatile nullptr_t parameters are unsupported",
                        ),
                        span: type_span,
                    });
                }
                let mode = if is_reference {
                    ParameterMode::Reference {
                        qualifiers: ty.qualifiers,
                    }
                } else {
                    ParameterMode::Value
                };
                return Ok(ParameterPattern::NullPointer { mode });
            }
            TypeSpecifier::ThreadBlock => {
                if pointer || is_reference || ty.qualifiers.is_volatile {
                    return Err(ParseError {
                        message: String::from("thread_block parameters must be passed by value"),
                        span: type_span,
                    });
                }
                return Ok(ParameterPattern::ThreadBlock);
            }
            TypeSpecifier::TemplateParameter(index) => {
                let base = if has_inner_bounds {
                    self.template_array_pattern(index)?
                } else {
                    PatternType::Parameter(index)
                };
                (base, ty.qualifiers, pointer)
            }
            TypeSpecifier::Pointer {
                pointee,
                pointee_qualifiers,
            } => {
                if pointer || is_reference {
                    return Err(ParseError {
                        message: String::from(
                            "nested pointer and pointer reference parameters are unsupported",
                        ),
                        span: declarator_span,
                    });
                }
                (PatternType::Concrete(pointee), pointee_qualifiers, true)
            }
            specifier => {
                let resolution = self.lower_type(specifier, type_span)?;
                let base = if has_inner_bounds {
                    self.adjusted_array_pointee(&resolution, 0, type_span)?
                } else {
                    self.type_handle(&resolution, type_span)
                };
                (PatternType::Concrete(base), ty.qualifiers, pointer)
            }
        };
        let mode = if is_pointer {
            ParameterMode::Pointer { qualifiers }
        } else if is_reference {
            ParameterMode::Reference { qualifiers }
        } else {
            ParameterMode::Value
        };
        Ok(ParameterPattern::Shader { ty: base, mode })
    }

    pub(super) fn has_kernel_template(&self, name: &str) -> bool {
        match self.global_declarations.get(name) {
            Some(&GlobalDeclaration::Functions(ref overloads)) => {
                overloads.templates.first().is_some_and(|&id| {
                    self.templates.declarations[id].header.kind == FunctionKind::Kernel
                })
            }
            _ => false,
        }
    }

    fn skip_template_body(&mut self) -> Result<(), ParseError> {
        let start = self.lexer.expect_span(Token::Paren('{'))?;
        let mut delimiters = Vec::new();
        self.parameter_expansion_budget
            .charge_slice::<char>(1, start)?;
        delimiters.push('}');
        while let Some(&expected) = delimiters.last() {
            let (token, span) = self.lexer.next()?;
            self.parameter_expansion_budget.charge_work(1, span)?;
            match token {
                Token::Paren(open @ ('(' | '[' | '{')) => {
                    if delimiters.len() >= 64 {
                        return Err(ParseError {
                            message: String::from("CUDA template source nesting limit exceeded"),
                            span,
                        });
                    }
                    self.parameter_expansion_budget
                        .charge_slice::<char>(1, span)?;
                    delimiters.push(match open {
                        '(' => ')',
                        '[' => ']',
                        _ => '}',
                    });
                }
                Token::Paren(close @ (')' | ']' | '}')) => {
                    if close != expected {
                        return Err(ParseError {
                            message: String::from("mismatched template body delimiter"),
                            span,
                        });
                    }
                    delimiters.pop();
                }
                Token::End => {
                    return Err(ParseError {
                        message: String::from("unterminated function template body"),
                        span,
                    })
                }
                _ => {}
            }
        }
        Ok(())
    }

    pub(super) fn skip_template_array_bound(&mut self) -> Result<(), ParseError> {
        let mut delimiters = Vec::new();
        loop {
            let (token, span) = self.lexer.peek()?;
            self.parameter_expansion_budget.charge_work(1, span)?;
            match token {
                Token::Paren(']') if delimiters.is_empty() => return Ok(()),
                Token::Paren(open @ ('(' | '[')) => {
                    if delimiters.len() >= 64 {
                        return self.fail("CUDA template source nesting limit exceeded");
                    }
                    self.parameter_expansion_budget
                        .charge_slice::<char>(1, span)?;
                    delimiters.push(if open == '(' { ')' } else { ']' });
                }
                Token::Paren(close @ (')' | ']')) => {
                    if delimiters.pop() != Some(close) {
                        return Err(ParseError {
                            message: String::from("mismatched template array bound delimiter"),
                            span,
                        });
                    }
                }
                Token::End | Token::Separator(';') | Token::Paren('{' | '}') => {
                    return self.fail("unsupported template array bound")
                }
                _ => {}
            }
            self.lexer.next()?;
        }
    }

    fn template_argument_end(
        &mut self,
        start: &Lexer<'a>,
        reject_dependent: bool,
    ) -> Result<Lexer<'a>, ParseError> {
        let mut end = start.clone();
        let mut delimiters = Vec::new();
        let mut cast_angle = false;
        let mut qualified_word = false;
        loop {
            let (token, span) = end.peek()?;
            self.parameter_expansion_budget.charge_work(1, span)?;
            if delimiters.is_empty() && matches!(token, Token::Separator(',') | Token::Paren('>')) {
                break;
            }
            if delimiters.is_empty() && token == Token::ShiftOperation('>') {
                return Err(ParseError {
                    message: String::from("right shifts in template arguments require parentheses"),
                    span,
                });
            }
            if reject_dependent && !qualified_word {
                if let Token::Word(name) = token {
                    let dependent = match self.function.symbol_table.lookup(name) {
                        Some(&Symbol::TemplateTypeParameter { .. }) => true,
                        Some(&Symbol::TemplateParameter { .. }) => {
                            self.parameter_expansion_budget.charge_work(1, span)?;
                            let mut next = end.clone();
                            next.next()?;
                            next.peek()?.0 != Token::ScopeResolution
                        }
                        _ => false,
                    };
                    if dependent {
                        return Err(ParseError {
                            message: String::from(
                                "dependent template argument defaults are unsupported",
                            ),
                            span,
                        });
                    }
                }
            }
            match token {
                Token::Word("static_cast") => cast_angle = true,
                Token::Paren('<') if cast_angle => {
                    if delimiters.len() >= 64 {
                        return Err(ParseError {
                            message: String::from("CUDA template argument nesting limit exceeded"),
                            span,
                        });
                    }
                    self.parameter_expansion_budget
                        .charge_slice::<char>(1, span)?;
                    delimiters.push('>');
                    cast_angle = false;
                }
                Token::Paren(open @ ('(' | '[' | '{')) => {
                    if delimiters.len() >= 64 {
                        return Err(ParseError {
                            message: String::from("CUDA template argument nesting limit exceeded"),
                            span,
                        });
                    }
                    self.parameter_expansion_budget
                        .charge_slice::<char>(1, span)?;
                    delimiters.push(match open {
                        '(' => ')',
                        '[' => ']',
                        _ => '}',
                    });
                }
                Token::Paren(close @ (')' | ']' | '}' | '>')) => {
                    if delimiters.last() == Some(&close) {
                        delimiters.pop();
                    } else if close != '>' {
                        return Err(ParseError {
                            message: String::from("mismatched template argument delimiter"),
                            span,
                        });
                    }
                }
                Token::End | Token::Separator(';') => {
                    return Err(ParseError {
                        message: String::from("unterminated template argument list"),
                        span,
                    })
                }
                _ => {}
            }
            qualified_word = matches!(
                token,
                Token::Separator('.') | Token::Arrow | Token::ScopeResolution
            );
            end.next()?;
        }
        Ok(end)
    }

    fn template_arguments(&mut self) -> Result<Vec<TemplateArgument>, ParseError> {
        self.lexer.expect_span(Token::Paren('<'))?;
        let mut arguments = Vec::new();
        if self.lexer.next_if(Token::Paren('>'))? {
            return Ok(arguments);
        }
        loop {
            let start = self.lexer.clone();
            let end = self.template_argument_end(&start, false)?;
            self.lexer = start.bounded(end.position());
            let parsed = self.capture_block(|parser| {
                if let Some(ty) = parser.template_type_argument()? {
                    return Ok(TemplateArgument::Type(ty));
                }
                let value = parser.conditional_expression()?;
                let value = parser.rvalue(value)?;
                let literal = Self::required_constant(&value)?;
                parser.lexer.expect_span(Token::End)?;
                Ok(TemplateArgument::Value(literal))
            });
            self.lexer = end;
            let (literal, _) = parsed?;
            let span = self.lexer.peek()?.1;
            self.parameter_expansion_budget
                .charge_slice::<TemplateArgument>(1, span)?;
            arguments.push(literal);
            if self.lexer.next_if(Token::Paren('>'))? {
                return Ok(arguments);
            }
            self.lexer.expect_span(Token::Separator(','))?;
        }
    }

    fn template_type_argument(&mut self) -> Result<Option<QualifiedType>, ParseError> {
        let mut lookahead = self.lexer.clone();
        let Ok(_) = self.parse_type_from(&mut lookahead) else {
            return Ok(None);
        };
        let is_pointer = lookahead.next_if(Token::Operation('*'))?;
        if is_pointer {
            types::pointer_qualifiers(&mut lookahead)?;
        }
        if lookahead.peek()?.0 != Token::End {
            return Ok(None);
        }
        let ty = self.parse_type()?;
        let ty = self.alias_declarator(ty)?;
        self.lexer.expect_span(Token::End)?;
        Ok(Some(ty))
    }

    fn normalized_template_arguments(
        &mut self,
        template: usize,
        arguments: &[TemplateArgument],
        span: Span,
    ) -> Result<Option<Vec<TemplateValue>>, ParseError> {
        let parameters = &self.templates.declarations[template].parameters;
        self.parameter_expansion_budget
            .charge_work(parameters.len(), span)?;
        if arguments.len() > parameters.len() {
            return Ok(None);
        }
        self.parameter_expansion_budget
            .charge_slice::<TemplateValue>(parameters.len(), span)?;
        let mut converted = Vec::with_capacity(parameters.len());
        for (parameter, argument) in parameters.iter().zip(arguments) {
            let value = match (parameter.kind, argument) {
                (TemplateParameterKind::Type, &TemplateArgument::Type(ref ty)) => {
                    if matches!(ty.ty, TypeSpecifier::Array(_)) {
                        return Err(ParseError {
                            message: String::from(
                                "explicit array template type arguments are unsupported",
                            ),
                            span,
                        });
                    }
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
            converted.push(value);
        }
        for index in converted.len()..parameters.len() {
            let Some(value) =
                self.template_default_value(template, index, self.lexer.position(), |prior| {
                    converted.get(prior).copied()
                })
            else {
                return Ok(None);
            };
            converted.push(value);
        }
        Ok(Some(converted))
    }

    fn template_selector(
        &mut self,
        name: &str,
        arguments: &[TemplateValue],
        span: Span,
    ) -> Result<String, ParseError> {
        let bytes = arguments
            .len()
            .checked_mul(24)
            .and_then(|bytes| bytes.checked_add(name.len() + 2))
            .ok_or_else(|| ParseError {
                message: String::from("CUDA template specialization limit exceeded"),
                span,
            })?;
        self.parameter_expansion_budget.charge_bytes(bytes, span)?;
        self.parameter_expansion_budget
            .charge_work(arguments.len(), span)?;
        let mut name = String::from(name);
        name.push('<');
        for (index, &argument) in arguments.iter().enumerate() {
            if index != 0 {
                name.push(',');
            }
            match argument {
                TemplateValue::Type { ty, qualifiers } => {
                    name.push_str(&self.template_type_spelling(ty, qualifiers, span)?);
                }
                value => name.push_str(&value.spelling()),
            }
        }
        name.push('>');
        Ok(name)
    }

    fn template_type_spelling(
        &mut self,
        ty: TypeSpecifier,
        qualifiers: Qualifiers,
        span: Span,
    ) -> Result<String, ParseError> {
        self.parameter_expansion_budget.charge_bytes(32, span)?;
        self.parameter_expansion_budget.charge_work(1, span)?;
        let mut name = match ty {
            TypeSpecifier::Scalar(Scalar::I16) => String::from("short"),
            TypeSpecifier::Scalar(Scalar::U16) => String::from("unsigned short"),
            TypeSpecifier::Scalar(Scalar::I32) => String::from("int"),
            TypeSpecifier::Scalar(Scalar::U32) => String::from("unsigned"),
            TypeSpecifier::Long {
                kind: ScalarKind::Sint,
            } => String::from("long"),
            TypeSpecifier::Long {
                kind: ScalarKind::Uint,
            } => String::from("unsigned long"),
            TypeSpecifier::Scalar(Scalar::I64) => String::from("long long"),
            TypeSpecifier::Scalar(Scalar::U64) => String::from("unsigned long long"),
            TypeSpecifier::Scalar(Scalar::F32) => String::from("float"),
            TypeSpecifier::Scalar(Scalar::BOOL) => String::from("bool"),
            TypeSpecifier::Dim3 => String::from("dim3"),
            TypeSpecifier::NullPointer => String::from("decltype(nullptr)"),
            TypeSpecifier::ThreadBlock => String::from("cooperative_groups::thread_block"),
            TypeSpecifier::Vector {
                component_count,
                scalar,
            } => {
                let name = types::VECTOR_TYPES
                    .iter()
                    .find(|entry| entry.2 == component_count && entry.3 == scalar)
                    .unwrap()
                    .0;
                String::from(name)
            }
            TypeSpecifier::Structure(handle) => {
                let name = self
                    .structures
                    .get(&handle)
                    .and_then(|structure| structure.source_name.as_ref())
                    .ok_or_else(|| ParseError {
                        message: String::from("type has no CUDA source name"),
                        span,
                    })?;
                self.parameter_expansion_budget
                    .charge_bytes(name.len(), span)?;
                String::from(name)
            }
            TypeSpecifier::Pointer {
                pointee,
                pointee_qualifiers,
            } => {
                let pointee = self.template_type_from_handle(pointee, span)?;
                let mut name = self.template_type_spelling(pointee, pointee_qualifiers, span)?;
                self.parameter_expansion_budget
                    .charge_bytes(name.len() + 16, span)?;
                name.push('*');
                if qualifiers.is_const {
                    name.push_str(" const");
                }
                if qualifiers.is_volatile {
                    name.push_str(" volatile");
                }
                return Ok(name);
            }
            _ => {
                return Err(ParseError {
                    message: String::from("unsupported template type argument"),
                    span,
                })
            }
        };
        self.parameter_expansion_budget
            .charge_bytes(name.len() + 16, span)?;
        if qualifiers.is_volatile {
            name.insert_str(0, "volatile ");
        }
        if qualifiers.is_const {
            name.insert_str(0, "const ");
        }
        Ok(name)
    }

    fn template_type_from_handle(
        &self,
        ty: Handle<Type>,
        span: Span,
    ) -> Result<TypeSpecifier, ParseError> {
        self.row_element_source_type(ty)
            .filter(|&ty| !matches!(ty, TypeSpecifier::Array(_)))
            .ok_or_else(|| ParseError {
                message: String::from("unsupported template source type"),
                span,
            })
    }

    fn row_element_source_type(&self, ty: Handle<Type>) -> Option<TypeSpecifier> {
        if Some(ty) == self.dim3_type {
            return Some(TypeSpecifier::Dim3);
        }
        if let Some(SourceScalar::Long(kind)) = self.source_scalar(&TypeResolution::Handle(ty)) {
            return Some(TypeSpecifier::Long { kind });
        }
        match self.module.types[ty].inner {
            TypeInner::Scalar(scalar) => Some(TypeSpecifier::Scalar(scalar)),
            TypeInner::Vector { size, scalar } => Some(TypeSpecifier::Vector {
                component_count: u8::from(size),
                scalar,
            }),
            TypeInner::Array { .. } => Some(TypeSpecifier::Array(ty)),
            TypeInner::Struct { .. } => {
                if self.structures.contains_key(&ty) {
                    return Some(TypeSpecifier::Structure(ty));
                }
                let name = self.module.types[ty].name.as_deref();
                if let Some(&(_, _, component_count, scalar)) = types::VECTOR_TYPES
                    .iter()
                    .find(|entry| Some(entry.0) == name)
                {
                    return Some(TypeSpecifier::Vector {
                        component_count,
                        scalar,
                    });
                }
                None
            }
            _ => None,
        }
    }

    fn resolved_template_signature(
        &mut self,
        template: usize,
        arguments: &[TemplateValue],
        span: Span,
    ) -> Result<ResolvedSignature, ParseError> {
        let declaration = &self.templates.declarations[template];
        self.parameter_expansion_budget
            .charge_slice::<TemplateParameter<'_>>(declaration.parameters.len(), span)?;
        Self::charge_template_environment(
            &declaration.globals,
            &mut self.parameter_expansion_budget,
            span,
        )?;
        let lexer = declaration.source.start.bounded(declaration.source.end);
        let parameters = declaration.parameters.clone();
        let globals = declaration.globals.clone();
        let previous_globals = core::mem::replace(&mut self.global_declarations, globals);
        let previous_lexer = core::mem::replace(&mut self.lexer, lexer);
        let previous_function = core::mem::replace(
            &mut self.function,
            FunctionContext::new(FunctionKind::Device),
        );
        let previous_signature = core::mem::replace(&mut self.templates.parsing_signature, true);
        let parsed = (|| {
            self.prepare_parameter_bindings(span)?;
            self.bind_template_parameters(&parameters, Some(arguments))?;
            let mut header = self.function_header(false)?;
            self.parameter_expansion_budget
                .charge_bytes(header.name.len(), span)?;
            self.initialize_function_header(&header)?;
            self.function.replay_default_header = Some(template);
            self.parameters_with_launch_bounds(&mut header.launch_bounds)?;
            self.template_noexcept(header.kind)?;
            self.lexer.expect_span(Token::End)?;
            let result = self.function.ir.result.as_ref().map(|result| result.ty);
            Ok(ResolvedSignature {
                parameters: core::mem::take(&mut self.function.parameters),
                result,
                source_result: self.function.source_result,
                result_qualifiers: header.result_qualifiers,
            })
        })();
        self.templates.parsing_signature = previous_signature;
        self.function = previous_function;
        self.lexer = previous_lexer;
        self.global_declarations = previous_globals;
        parsed
    }

    fn template_instance(
        &mut self,
        template: usize,
        arguments: Vec<TemplateValue>,
        span: Span,
    ) -> Result<usize, ParseError> {
        if arguments
            .iter()
            .any(|argument| matches!(argument, &TemplateValue::ArrayType { .. }))
        {
            return Err(ParseError {
                message: String::from(
                    "template array types and array reference parameters are unsupported",
                ),
                span,
            });
        }
        let key = InstanceKey {
            template,
            arguments,
        };
        self.parameter_expansion_budget
            .charge_work(key.arguments.len() + 1, span)?;
        if let Some(&instance) = self.templates.keys.get(&key) {
            return Ok(instance);
        }
        let name = self.templates.declarations[template].header.name;
        let name = self.template_selector(name, &key.arguments, span)?;
        let ResolvedSignature {
            parameters: signature,
            result,
            source_result,
            result_qualifiers,
        } = self.resolved_template_signature(template, &key.arguments, span)?;
        let declaration = &self.templates.declarations[template];
        let kind = declaration.header.kind;
        let has_host = declaration.header.has_host;
        let is_static = declaration.header.is_static;
        let inlining = declaration.header.inlining;
        let is_noexcept = declaration.is_noexcept;
        self.parameter_expansion_budget
            .charge_slice::<Instance>(1, span)?;
        self.parameter_expansion_budget
            .charge_slice::<TemplateValue>(key.arguments.len(), span)?;
        self.parameter_expansion_budget
            .charge_map_entry::<InstanceKey, usize>(1, span)?;
        let target = if kind == FunctionKind::Device {
            self.parameter_expansion_budget
                .charge_slice::<Function>(1, span)?;
            self.parameter_expansion_budget
                .charge_slice::<SourceParameter>(signature.len(), span)?;
            self.parameter_expansion_budget
                .charge_slice::<FunctionArgument>(signature.len(), span)?;
            self.parameter_expansion_budget
                .charge_map_entry::<Handle<Function>, FunctionDeclaration>(1, span)?;
            let mut arguments = Vec::with_capacity(signature.len());
            for &parameter in &signature {
                if let SourceParameter::Shader { ty, mode } = parameter {
                    let ty = self.physical_parameter_type(ty, mode, span)?;
                    arguments.push(FunctionArgument {
                        name: None,
                        ty,
                        binding: None,
                    });
                }
            }
            let defaults = self.clone_template_defaults(template, span)?;
            let function = self.module.functions.append(
                Function {
                    name: Some(name),
                    arguments,
                    result: result.map(|ty| crate::FunctionResult { ty, binding: None }),
                    ..Function::default()
                },
                span,
            );
            self.function_declarations.insert(
                function,
                FunctionDeclaration {
                    parameters: signature,
                    defaults,
                    is_noexcept,
                    source_result,
                    result_qualifiers,
                    has_host,
                    is_static,
                    inlining,
                    is_defined: false,
                    calls: Vec::new(),
                },
            );
            InstanceTarget::Device(function)
        } else {
            self.parameter_expansion_budget
                .charge_slice::<Kernel<'_>>(1, span)?;
            self.parameter_expansion_budget
                .charge_slice::<EntryPoint>(1, span)?;
            let index = self.kernels.len();
            self.module.entry_points.push(EntryPoint {
                name,
                stage: ShaderStage::Compute,
                early_depth_test: None,
                workgroup_size: self.workgroup_size,
                workgroup_size_overrides: None,
                function: Function::default(),
                mesh_info: None,
                task_payload: None,
                incoming_ray_payload: None,
            });
            self.kernels.push(Kernel {
                context: None,
                parameter_state: None,
                calls: Vec::new(),
            });
            InstanceTarget::Kernel(index)
        };
        let instance = self.templates.instances.len();
        self.templates.keys.insert(key.clone(), instance);
        self.templates.instances.push(Instance {
            key,
            target,
            queued: false,
            span,
        });
        Ok(instance)
    }

    fn queue_template_instance(&mut self, instance: usize) -> Result<(), ParseError> {
        let index = instance;
        let instance = &mut self.templates.instances[instance];
        if !instance.queued {
            self.parameter_expansion_budget
                .charge_slice::<usize>(1, instance.span)?;
            self.parameter_expansion_budget
                .charge_work(1, instance.span)?;
            instance.queued = true;
            self.templates.pending.push(index);
        }
        Ok(())
    }

    fn template_candidate_conversions(
        &mut self,
        template: usize,
        values: &[TemplateValue],
        arguments: &[CapturedArgument],
        span: Span,
    ) -> Result<Option<Vec<ArgumentConversion>>, ParseError> {
        let parameter_count = self.templates.declarations[template].signature.len();
        self.parameter_expansion_budget
            .charge_work(parameter_count, span)?;
        if !self.template_accepts_arity(template, arguments.len(), self.lexer.position()) {
            return Ok(None);
        }
        self.parameter_expansion_budget
            .charge_slice::<ArgumentConversion>(arguments.len(), span)?;
        let mut conversions = Vec::with_capacity(arguments.len());
        for (index, argument) in arguments.iter().enumerate() {
            let pattern = self.templates.declarations[template].signature[index];
            let Some(conversion) =
                self.template_argument_conversion(pattern, values, argument, span)?
            else {
                return Ok(None);
            };
            conversions.push(conversion);
        }
        Ok(Some(conversions))
    }

    fn template_argument_conversion(
        &mut self,
        pattern: ParameterPattern,
        values: &[TemplateValue],
        argument: &CapturedArgument,
        span: Span,
    ) -> Result<Option<ArgumentConversion>, ParseError> {
        if let ParameterPattern::NullPointer { mode } = pattern {
            return Ok(self
                .null_pointer_argument_conversion(mode, argument)
                .map(|rank| ArgumentConversion { rank, mode }));
        }
        let ParameterPattern::Shader { ty, mode } = pattern else {
            return Ok(argument.is_thread_block().then_some(ArgumentConversion {
                rank: 0,
                mode: ParameterMode::Value,
            }));
        };
        let (target, mode) = match ty {
            PatternType::NullPointer => {
                return Ok(self
                    .null_pointer_argument_conversion(mode, argument)
                    .map(|rank| ArgumentConversion { rank, mode }))
            }
            PatternType::Concrete(ty) => (TypeResolution::Handle(ty), mode),
            PatternType::IntegralArrayParameter {
                element,
                extent_parameter,
                prefix,
                suffix,
            } => {
                let ParameterMode::Pointer { qualifiers } = mode else {
                    unreachable!()
                };
                let Some(extent) =
                    statements::positive_array_extent(values[extent_parameter as usize].literal())
                else {
                    return Ok(None);
                };
                let prefix = prefix.map(|shape| self.templates.array_shapes[shape]);
                let suffix_rank = suffix.map_or(0, |shape| self.templates.array_shapes[shape].rank);
                self.parameter_expansion_budget.charge_work(
                    prefix.map_or(0, |shape| usize::from(shape.rank)) + usize::from(suffix_rank),
                    span,
                )?;
                return self.template_array_argument_conversion(
                    match element {
                        TypeSpecifier::TemplateParameter(parameter) => values[parameter as usize],
                        _ => TemplateValue::Type {
                            ty: element,
                            qualifiers: Qualifiers::NONE,
                        },
                    },
                    prefix,
                    FixedArrayShape {
                        extent,
                        tail: suffix,
                        rank: 1 + suffix_rank,
                    },
                    qualifiers,
                    argument,
                    span,
                );
            }
            PatternType::ArrayParameter { parameter, shape } => {
                let ParameterMode::Pointer { qualifiers } = mode else {
                    unreachable!()
                };
                self.parameter_expansion_budget
                    .charge_work(usize::from(shape.rank - 1), span)?;
                return self.template_array_argument_conversion(
                    values[parameter as usize],
                    None,
                    shape,
                    qualifiers,
                    argument,
                    span,
                );
            }
            PatternType::Parameter(parameter) => {
                if let TemplateValue::ArrayType { ty, qualifiers } = values[parameter as usize] {
                    let mode = match mode {
                        ParameterMode::Reference { qualifiers: formal } => {
                            ParameterMode::Reference {
                                qualifiers: formal.union(qualifiers),
                            }
                        }
                        ParameterMode::Pointer { qualifiers: formal } => ParameterMode::Pointer {
                            qualifiers: formal.union(qualifiers),
                        },
                        ParameterMode::Value => ParameterMode::Value,
                    };
                    if argument.is_thread_block() {
                        return Ok(None);
                    }
                    let rank = match mode {
                        ParameterMode::Pointer { qualifiers } => self.pointer_argument_conversion(
                            &TypeResolution::Handle(ty),
                            qualifiers,
                            argument,
                        ),
                        ParameterMode::Reference { .. } => self.value_argument_conversion(
                            &TypeResolution::Handle(ty),
                            mode,
                            argument,
                        ),
                        ParameterMode::Value => {
                            let TypeInner::Array { base, .. } = self.module.types[ty].inner else {
                                unreachable!()
                            };
                            self.pointer_argument_conversion(
                                &TypeResolution::Handle(base),
                                qualifiers,
                                argument,
                            )
                        }
                    };
                    return Ok(rank.map(|rank| ArgumentConversion { rank, mode }));
                }
                let TemplateValue::Type { ty, qualifiers } = values[parameter as usize] else {
                    unreachable!()
                };
                let mode = match mode {
                    ParameterMode::Reference { qualifiers: formal } => ParameterMode::Reference {
                        qualifiers: formal.union(qualifiers),
                    },
                    ParameterMode::Pointer { qualifiers: formal } => ParameterMode::Pointer {
                        qualifiers: formal.union(qualifiers),
                    },
                    ParameterMode::Value => ParameterMode::Value,
                };
                if ty == TypeSpecifier::ThreadBlock {
                    return Ok((argument.is_thread_block()
                        && !matches!(mode, ParameterMode::Pointer { .. }))
                    .then_some(ArgumentConversion { rank: 0, mode }));
                }
                if ty == TypeSpecifier::NullPointer {
                    return Ok(self
                        .null_pointer_argument_conversion(mode, argument)
                        .map(|rank| ArgumentConversion { rank, mode }));
                }
                if let (
                    ParameterMode::Reference { qualifiers },
                    TypeSpecifier::Pointer {
                        pointee,
                        pointee_qualifiers,
                    },
                ) = (mode, ty)
                {
                    return Ok(self
                        .pointer_reference_conversion(
                            pointee,
                            pointee_qualifiers,
                            qualifiers,
                            argument,
                        )
                        .map(|rank| ArgumentConversion { rank, mode }));
                }
                if let (
                    ParameterMode::Value,
                    TypeSpecifier::Pointer {
                        pointee,
                        pointee_qualifiers,
                    },
                ) = (mode, ty)
                {
                    (
                        TypeResolution::Handle(pointee),
                        ParameterMode::Pointer {
                            qualifiers: pointee_qualifiers,
                        },
                    )
                } else {
                    (self.lower_type(ty, span)?, mode)
                }
            }
        };
        if argument.is_thread_block() {
            return Ok(None);
        }
        let rank = match mode {
            ParameterMode::Pointer { qualifiers } => {
                self.pointer_argument_conversion(&target, qualifiers, argument)
            }
            _ => self.value_argument_conversion(&target, mode, argument),
        };
        Ok(rank.map(|rank| ArgumentConversion { rank, mode }))
    }

    fn template_array_argument_conversion(
        &self,
        element: TemplateValue,
        prefix: Option<FixedArrayShape>,
        shape: FixedArrayShape,
        qualifiers: Qualifiers,
        argument: &CapturedArgument,
        span: Span,
    ) -> Result<Option<ArgumentConversion>, ParseError> {
        let (element, element_qualifiers) = match element {
            TemplateValue::Type {
                ty:
                    ty @ (TypeSpecifier::Scalar(_)
                    | TypeSpecifier::Long { .. }
                    | TypeSpecifier::Vector { .. }
                    | TypeSpecifier::Structure(_)
                    | TypeSpecifier::Array(_)
                    | TypeSpecifier::Dim3),
                qualifiers,
            } => (ty, qualifiers),
            TemplateValue::ArrayType { ty, qualifiers } => (TypeSpecifier::Array(ty), qualifiers),
            _ => return Ok(None),
        };
        let qualifiers = qualifiers.union(element_qualifiers);
        let rank = if argument.is_null_pointer_constant() {
            Some(2)
        } else {
            let Some(pointer) = argument.pointer_type(&self.module) else {
                return Ok(None);
            };
            let mut base = pointer.pointee;
            for part in prefix.into_iter().chain(core::iter::once(shape)) {
                let Some(element) =
                    fixed_array_base(&self.module.types, &self.templates.array_shapes, base, part)
                else {
                    return Ok(None);
                };
                base = element;
            }
            let source = self.row_element_type(base, span)?;
            if source != element {
                return Ok(None);
            }
            qualifiers.qualification_rank(pointer.qualifiers)
        };
        Ok(rank.map(|rank| ArgumentConversion {
            rank,
            mode: ParameterMode::Pointer { qualifiers },
        }))
    }

    fn row_element_type(&self, ty: Handle<Type>, span: Span) -> Result<TypeSpecifier, ParseError> {
        if matches!(self.module.types[ty].inner, TypeInner::Array { .. }) {
            Ok(TypeSpecifier::Array(ty))
        } else {
            self.template_type_from_handle(ty, span)
        }
    }

    pub(super) fn template_call(
        &mut self,
        name: &str,
        span: Span,
    ) -> Result<ExpressionResult, ParseError> {
        let arguments = self.template_arguments()?;
        self.template_call_inner(name, span, Some(arguments))
    }

    pub(super) fn deduced_template_call(
        &mut self,
        name: &str,
        span: Span,
    ) -> Result<ExpressionResult, ParseError> {
        self.template_call_inner(name, span, None)
    }

    fn template_call_inner(
        &mut self,
        name: &str,
        span: Span,
        explicit: Option<Vec<TemplateArgument>>,
    ) -> Result<ExpressionResult, ParseError> {
        self.lexer.expect_span(Token::Paren('('))?;
        let mut arguments = Vec::new();
        if self.lexer.peek()?.0 != Token::Paren(')') {
            loop {
                arguments.push(self.capture_call_argument()?);
                if self.lexer.peek()?.0 == Token::Paren(')') {
                    break;
                }
                self.lexer.expect_span(Token::Separator(','))?;
            }
        }
        let end = self.lexer.expect_span(Token::Paren(')'))?;
        self.lower_template_call(name, span, end, explicit, arguments)
    }

    fn lower_template_call(
        &mut self,
        name: &str,
        span: Span,
        end: Span,
        explicit: Option<Vec<TemplateArgument>>,
        arguments: Vec<CapturedArgument>,
    ) -> Result<ExpressionResult, ParseError> {
        let call_position = self.lexer.position();
        let ids = match &self.global_declarations[name] {
            &GlobalDeclaration::Functions(ref overloads) => {
                self.parameter_expansion_budget
                    .charge_slice::<usize>(overloads.templates.len(), span)?;
                self.parameter_expansion_budget
                    .charge_work(overloads.templates.len(), span)?;
                overloads.templates.clone()
            }
            _ => unreachable!(),
        };
        let mut candidates = Vec::new();
        if explicit.is_none() {
            let ordinary_count = self.function_candidates(name).count() + 1;
            self.parameter_expansion_budget
                .charge_slice::<FunctionCandidate>(ordinary_count, span)?;
            let ordinary: Vec<_> = self
                .function_candidates(name)
                .chain(self.integral_double_candidate(name, &arguments))
                .collect();
            for candidate in ordinary {
                self.parameter_expansion_budget
                    .charge_work(arguments.len() + 1, span)?;
                self.parameter_expansion_budget.charge_work(
                    self.candidate_arity(candidate)
                        .saturating_sub(arguments.len()),
                    span,
                )?;
                if !self.candidate_accepts_arity(candidate, arguments.len(), call_position) {
                    continue;
                }
                self.parameter_expansion_budget
                    .charge_slice::<ArgumentConversion>(arguments.len(), span)?;
                let conversions: Option<Vec<_>> = arguments
                    .iter()
                    .enumerate()
                    .map(|(index, argument)| {
                        self.candidate_conversion(candidate, index, argument)
                            .map(|rank| ArgumentConversion {
                                rank,
                                mode: self.candidate_mode(candidate, index),
                            })
                    })
                    .collect();
                if let Some(conversions) = conversions {
                    self.parameter_expansion_budget
                        .charge_slice::<CallCandidate>(1, span)?;
                    candidates.push(CallCandidate {
                        origin: CandidateOrigin::Ordinary(candidate),
                        conversions,
                    });
                }
            }
        }
        let mut maximum_parameters = 0;
        let mut maximum_additional_dimensions = 0;
        for id in ids {
            if self.templates.declarations[id].header.kind != FunctionKind::Device {
                continue;
            }
            let Some(values) = self.template_call_arguments(
                id,
                explicit.as_deref().unwrap_or(&[]),
                &arguments,
                call_position,
                span,
            )?
            else {
                continue;
            };
            let Some(conversions) =
                self.template_candidate_conversions(id, &values, &arguments, span)?
            else {
                continue;
            };
            maximum_parameters =
                maximum_parameters.max(self.templates.declarations[id].parameters.len());
            self.parameter_expansion_budget
                .charge_slice::<CallCandidate>(1, span)?;
            self.parameter_expansion_budget
                .charge_work(arguments.len() * 3 + 1, span)?;
            let additional_dimensions = self.templates.declarations[id].signature
                [..arguments.len()]
                .iter()
                .map(|&pattern| match pattern {
                    ParameterPattern::Shader {
                        ty: PatternType::ArrayParameter { shape, .. },
                        ..
                    } => usize::from(shape.rank - 1),
                    ParameterPattern::Shader {
                        ty:
                            PatternType::IntegralArrayParameter {
                                element,
                                prefix,
                                suffix,
                                ..
                            },
                        ..
                    } => {
                        1 + usize::from(matches!(element, TypeSpecifier::TemplateParameter(_)))
                            + prefix
                                .into_iter()
                                .chain(suffix)
                                .map(|shape| usize::from(self.templates.array_shapes[shape].rank))
                                .sum::<usize>()
                    }
                    _ => 0,
                })
                .sum();
            maximum_additional_dimensions =
                maximum_additional_dimensions.max(additional_dimensions);
            candidates.push(CallCandidate {
                origin: CandidateOrigin::Template {
                    template: id,
                    arguments: values,
                },
                conversions,
            });
        }
        self.parameter_expansion_budget
            .charge_slice::<Option<PatternTerm>>(maximum_parameters * 2, span)?;
        let comparison_work = candidates
            .len()
            .saturating_sub(1)
            .checked_mul(4)
            .and_then(|count| {
                count.checked_mul(
                    maximum_parameters + arguments.len() + 2 * maximum_additional_dimensions,
                )
            })
            .ok_or_else(|| ParseError {
                message: String::from("CUDA template ordering limit exceeded"),
                span,
            })?;
        self.parameter_expansion_budget
            .charge_work(comparison_work, span)?;
        let mut left_bindings = alloc::vec![None; maximum_parameters];
        let mut right_bindings = alloc::vec![None; maximum_parameters];
        let selected =
            match functions::select_ranked_candidate(0..candidates.len(), |left, right| {
                self.source_candidate_better(
                    &candidates[left],
                    &candidates[right],
                    &mut left_bindings,
                    &mut right_bindings,
                )
            }) {
                OverloadResolution::Selected(index) => index,
                OverloadResolution::NoViable => {
                    return Err(ParseError {
                        message: format!(
                            "no matching function template or ordinary overload `{name}`"
                        ),
                        span,
                    })
                }
                OverloadResolution::Ambiguous => {
                    return Err(ParseError {
                        message: format!(
                            "ambiguous function template or ordinary overload `{name}`"
                        ),
                        span,
                    })
                }
            };
        let selected = candidates.into_iter().nth(selected).unwrap();
        let candidate = match selected.origin {
            CandidateOrigin::Ordinary(FunctionCandidate::Current) => {
                return Err(ParseError {
                    message: String::from("recursive device helper calls are unsupported"),
                    span,
                })
            }
            CandidateOrigin::Ordinary(FunctionCandidate::IntegralDouble { .. }) => {
                return Err(ParseError {
                    message: format!("integral {name} requires unsupported double precision"),
                    span,
                })
            }
            CandidateOrigin::Ordinary(candidate) => candidate,
            CandidateOrigin::Template {
                template,
                arguments,
            } => {
                if self.function.parsing_exception_specification
                    || self.function.parsing_template_argument_default
                {
                    let context = if self.function.parsing_exception_specification {
                        "noexcept specifications"
                    } else {
                        "template parameter defaults"
                    };
                    return Err(ParseError {
                        message: format!("function template calls in {context} are unsupported"),
                        span,
                    });
                }
                let instance = self.template_instance(template, arguments, span)?;
                let InstanceTarget::Device(function) = self.templates.instances[instance].target
                else {
                    unreachable!()
                };
                self.queue_template_instance(instance)?;
                FunctionCandidate::Defined(function)
            }
        };
        let mut arguments = arguments;
        self.append_captured_defaults(candidate, &mut arguments, span.until(&end))?;
        self.lower_captured_call(candidate, arguments, span.until(&end))
    }

    fn explicit_kernel_instantiation(&mut self, span: Span) -> Result<(), ParseError> {
        let mut header = self.function_header(false)?;
        if header.kind != FunctionKind::Kernel || !matches!(header.result, ReturnType::Void) {
            return self.fail("only explicit kernel instantiation declarations are supported");
        }
        if !self.has_function_template(header.name) {
            return Err(ParseError {
                message: String::from("unknown kernel template"),
                span: header.name_span,
            });
        }
        let arguments = self.template_arguments()?;
        let saved = core::mem::replace(
            &mut self.function,
            FunctionContext::new(FunctionKind::Device),
        );
        let parsed = (|| {
            self.prepare_parameter_bindings(span)?;
            self.parameters_with_launch_bounds(&mut header.launch_bounds)?;
            self.reject_noexcept("function templates")?;
            if !self.function.defaults.is_empty() {
                return self.fail("kernel template default arguments are unsupported");
            }
            Ok::<_, ParseError>(core::mem::take(&mut self.function.parameters))
        })();
        self.function = saved;
        let signature = parsed?;
        self.lexer.expect_span(Token::Separator(';'))?;
        let ids = match &self.global_declarations[header.name] {
            &GlobalDeclaration::Functions(ref overloads) => {
                self.parameter_expansion_budget
                    .charge_slice::<usize>(overloads.templates.len(), span)?;
                overloads.templates.clone()
            }
            _ => unreachable!(),
        };
        let mut selected = None;
        for id in ids {
            if self.templates.declarations[id].header.kind != FunctionKind::Kernel {
                continue;
            }
            let Some(values) = self.normalized_template_arguments(id, &arguments, span)? else {
                continue;
            };
            let instantiated = self.resolved_template_signature(id, &values, span)?;
            if instantiated.parameters == signature {
                selected = Some((id, values));
                break;
            }
        }
        let (id, values) = selected.ok_or_else(|| ParseError {
            message: String::from(
                "incompatible explicit kernel instantiation signature or arguments",
            ),
            span: header.name_span,
        })?;
        let instance = self.template_instance(id, values, header.name_span)?;
        if self.templates.instances[instance].queued {
            return Err(ParseError {
                message: String::from("duplicate explicit kernel instantiation"),
                span: header.name_span,
            });
        }
        self.queue_template_instance(instance)
    }

    pub(super) fn finish_templates(&mut self) -> Result<(), ParseError> {
        let mut cursor = 0;
        while let Some(&instance) = self.templates.pending.get(cursor) {
            self.materialize_template_instance(instance)?;
            cursor += 1;
        }
        Ok(())
    }

    fn check_template_launch_bounds(&mut self, instance: usize) -> Result<(), ParseError> {
        let instance = &self.templates.instances[instance];
        let span = instance.span;
        let is_kernel = matches!(instance.target, InstanceTarget::Kernel(_));
        let Some(bounds) = self.templates.declarations[instance.key.template]
            .launch_bounds
            .as_ref()
        else {
            return Ok(());
        };
        self.parameter_expansion_budget
            .charge_slice::<TemplateParameter<'_>>(bounds.parameters.len(), span)?;
        self.parameter_expansion_budget
            .charge_slice::<TemplateValue>(instance.key.arguments.len(), span)?;
        Self::charge_template_environment(
            &bounds.globals,
            &mut self.parameter_expansion_budget,
            span,
        )?;
        let lexer = bounds.source.start.bounded(bounds.source.end);
        let parameters = bounds.parameters.clone();
        let arguments = instance.key.arguments.clone();
        let globals = bounds.globals.clone();
        let previous_globals = core::mem::replace(&mut self.global_declarations, globals);
        let previous_lexer = core::mem::replace(&mut self.lexer, lexer);
        let previous_function = core::mem::replace(
            &mut self.function,
            FunctionContext::new(FunctionKind::Device),
        );
        let previous_signature = core::mem::replace(&mut self.templates.parsing_signature, true);
        let result = (|| {
            self.prepare_parameter_bindings(span)?;
            self.bind_template_parameters(&parameters, Some(&arguments))?;
            let mut header = self.function_header(false)?;
            self.parameter_expansion_budget
                .charge_bytes(header.name.len(), span)?;
            self.initialize_function_header(&header)?;
            self.parameters_with_launch_bounds(&mut header.launch_bounds)?;
            self.template_noexcept(header.kind)?;
            self.lexer.expect_span(Token::End)?;
            Ok::<_, ParseError>(header.launch_bounds)
        })();
        self.templates.parsing_signature = previous_signature;
        self.function = previous_function;
        self.lexer = previous_lexer;
        self.global_declarations = previous_globals;
        let bounds = result?;
        if is_kernel {
            self.check_launch_bounds(bounds)?;
        }
        Ok(())
    }

    fn materialize_template_instance(&mut self, instance: usize) -> Result<(), ParseError> {
        self.check_template_launch_bounds(instance)?;
        let instance = &self.templates.instances[instance];
        let span = instance.span;
        let template = instance.key.template;
        let declaration = &self.templates.declarations[template];
        let end = declaration.definition.ok_or_else(|| ParseError {
            message: format!(
                "function template `{}` has no definition",
                declaration.header.name
            ),
            span,
        })?;
        self.parameter_expansion_budget.charge_work(1, span)?;
        self.parameter_expansion_budget
            .charge_slice::<TemplateValue>(instance.key.arguments.len(), span)?;
        self.parameter_expansion_budget
            .charge_slice::<TemplateParameter<'_>>(declaration.parameters.len(), span)?;
        Self::charge_template_environment(
            &declaration.globals,
            &mut self.parameter_expansion_budget,
            span,
        )?;
        let arguments = instance.key.arguments.clone();
        let target = instance.target;
        let metadata = declaration.header.clone();
        let parameters = declaration.parameters.clone();
        let lexer = declaration.source.start.bounded(end);
        let globals = declaration.globals.clone();
        let previous_globals = core::mem::replace(&mut self.global_declarations, globals);
        let previous_lexer = core::mem::replace(&mut self.lexer, lexer);
        let previous_function =
            core::mem::replace(&mut self.function, FunctionContext::new(metadata.kind));
        let result = (|| {
            self.prepare_parameter_bindings(span)?;
            self.bind_template_parameters(&parameters, Some(&arguments))?;
            let mut header = self.function_header(false)?;
            header.is_static = metadata.is_static;
            header.inlining = metadata.inlining;
            self.parameter_expansion_budget
                .charge_bytes(header.name.len(), span)?;
            self.function.replay_default_header = Some(template);
            match target {
                InstanceTarget::Device(function) => {
                    self.device_function_with_target(header, Some(function))?
                }
                InstanceTarget::Kernel(index) => {
                    self.kernel_body(&header)?;
                    let function = core::mem::replace(
                        &mut self.function,
                        FunctionContext::new(FunctionKind::Kernel),
                    );
                    self.kernels[index].context = Some(function);
                }
            }
            self.lexer.expect_span(Token::End)?;
            Ok(())
        })();
        self.function = previous_function;
        self.lexer = previous_lexer;
        self.global_declarations = previous_globals;
        result
    }
}

#[cfg(test)]
mod tests {
    use super::super::function_declarations::Inlining;
    use super::*;

    #[test]
    fn cuda_template_noexcept_checks_work_budget_before_consuming_specification() {
        let source = "noexcept(true)";
        let mut parser = Parser::new(Lexer::new(source).unwrap(), &Options::default());
        parser.parameter_expansion_budget.activate();
        let span = Span::new(0, 8);
        for bit in (0..usize::BITS).rev() {
            let _ = parser
                .parameter_expansion_budget
                .charge_work(1usize << bit, span);
        }
        assert!(parser.template_noexcept(FunctionKind::Device).is_err());
        assert!(parser.parameter_expansion_budget.is_exhausted());
        assert_eq!(parser.lexer.peek().unwrap().0, Token::Word("noexcept"));
        assert!(parser.function.ir.expressions.is_empty());
        assert!(parser.module.types.is_empty());
    }

    #[test]
    fn cuda_template_noexcept_stores_the_primary_specification_in_instances() {
        let source = "template<class T = int> __device__ T copy(T value) noexcept;
            template<class U> __device__ U copy(U renamed) noexcept(true) { return renamed; }";
        let mut parser = Parser::new(Lexer::new(source).unwrap(), &Options::default());
        parser.template_declaration().unwrap();

        let span = Span::new(0, 8);
        let arguments = parser
            .normalized_template_arguments(0, &[], span)
            .unwrap()
            .unwrap();
        let instance = parser.template_instance(0, arguments, span).unwrap();
        let InstanceTarget::Device(function) = parser.templates.instances[instance].target else {
            panic!("expected a device helper");
        };
        assert!(parser.function_declarations[&function].is_noexcept);

        parser.template_declaration().unwrap();
        parser.queue_template_instance(instance).unwrap();
        parser.finish_templates().unwrap();
        let declaration = &parser.function_declarations[&function];
        assert!(declaration.is_defined);
        assert!(declaration.is_noexcept);
    }

    #[test]
    fn cuda_template_inline_hint_merges_before_deferred_instance_body_replay() {
        let source = "template<class T = int> __device__ __inline_hint__ T copied(T value);
            template<class U> __device__ inline U copied(U renamed) { return renamed; }";
        let mut parser = Parser::new(Lexer::new(source).unwrap(), &Options::default());
        parser.template_declaration().unwrap();
        let hinted = Some(Inlining::Hint);
        assert_eq!(parser.templates.declarations[0].header.inlining, hinted);

        let span = Span::new(0, 8);
        let arguments = parser
            .normalized_template_arguments(0, &[], span)
            .unwrap()
            .unwrap();
        let instance = parser.template_instance(0, arguments, span).unwrap();
        let InstanceTarget::Device(function) = parser.templates.instances[instance].target else {
            panic!("expected a device helper");
        };
        assert_eq!(parser.function_declarations[&function].inlining, hinted);

        parser.template_declaration().unwrap();
        let combined = Some(Inlining::InlineHint);
        assert_eq!(parser.templates.declarations[0].header.inlining, combined);

        parser.queue_template_instance(instance).unwrap();
        parser.finish_templates().unwrap();
        let declaration = &parser.function_declarations[&function];
        assert!(declaration.is_defined);
        assert_eq!(declaration.inlining, combined);
    }
}
