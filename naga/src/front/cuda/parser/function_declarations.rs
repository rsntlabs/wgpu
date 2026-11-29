use super::functions::ReturnType;
use super::*;

#[derive(Clone, Copy, Debug, PartialEq)]
pub(super) enum Inlining {
    Inline,
    Hint,
    InlineHint,
    ForceInline,
    NoInline,
}

#[derive(Clone, Copy)]
pub(super) struct FunctionCall {
    pub(super) function: Handle<Function>,
    pub(super) span: Span,
}

#[derive(Clone, Copy)]
pub(super) struct ScalarDefault {
    pub(super) literal: Literal,
    pub(super) ty: Handle<Type>,
    pub(super) position: super::super::lexer::LexerPosition,
    pub(super) span: Span,
}

pub(super) struct FunctionDeclaration {
    pub(super) parameters: Vec<SourceParameter>,
    pub(super) defaults: Vec<Option<ScalarDefault>>,
    pub(super) is_noexcept: bool,
    pub(super) source_result: ReturnType,
    pub(super) result_qualifiers: Qualifiers,
    pub(super) has_host: bool,
    pub(super) is_static: bool,
    pub(super) inlining: Option<Inlining>,
    pub(super) is_defined: bool,
    pub(super) calls: Vec<FunctionCall>,
}

pub(super) struct IntrinsicDeclaration<'a> {
    pub(super) name: &'a str,
    pub(super) parameters: Vec<Handle<Type>>,
    pub(super) has_host: bool,
    pub(super) is_static: bool,
    pub(super) inlining: Option<Inlining>,
}

pub(super) fn check_redeclaration(
    previous_has_host: bool,
    previous_is_static: bool,
    previous_inlining: Option<Inlining>,
    has_host: bool,
    is_static: bool,
    inlining: Option<Inlining>,
    span: Span,
) -> Result<Option<Inlining>, ParseError> {
    if previous_has_host != has_host {
        return Err(ParseError {
            message: String::from("incompatible CUDA execution spaces in helper redeclaration"),
            span,
        });
    }
    if is_static && !previous_is_static {
        return Err(ParseError {
            message: String::from(
                "static helper redeclaration conflicts with prior external linkage",
            ),
            span,
        });
    }
    use Inlining::{Hint, Inline, InlineHint};
    match (previous_inlining, inlining) {
        (None, inlining) | (inlining, None) => Ok(inlining),
        (Some(previous), Some(current)) if previous == current => Ok(Some(current)),
        (Some(Inline | Hint | InlineHint), Some(Inline | Hint | InlineHint)) => {
            Ok(Some(InlineHint))
        }
        _ => Err(ParseError {
            message: String::from("incompatible inlining specifiers in helper redeclaration"),
            span,
        }),
    }
}
