use super::*;

mod helpers;

use helpers::CallUniformity;

type PureIntrinsicFunctions = [Option<Handle<Function>>; 33];

impl Parser<'_> {
    const fn pure_intrinsic_functions(&self) -> PureIntrinsicFunctions {
        let [floor, ceil, absolute, round, truncate, nearest_even] = self.float_math_functions;
        [
            floor,
            ceil,
            absolute,
            round,
            truncate,
            nearest_even,
            self.sqrtf_function,
            self.sqrtf_rz_function,
            self.sqrtf_ru_function,
            self.division_function,
            self.division_rz_function,
            self.division_rd_function,
            self.division_ru_function,
            self.fmodf_function,
            self.remainderf_function,
            self.remquof_function,
            self.nextafterf_function,
            self.ldexpf_function,
            self.fadd_rn_function,
            self.fadd_rz_function,
            self.fadd_rd_function,
            self.fadd_ru_function,
            self.fmul_rn_function,
            self.fmul_rz_function,
            self.fmul_rd_function,
            self.fmul_ru_function,
            self.fmaf_rn_function,
            self.fmaf_rz_function,
            self.fmaf_rd_function,
            self.fmaf_ru_function,
            self.frsqrt_rn_function,
            self.trigonometry_function,
            self.fns_function,
        ]
    }

    pub(super) fn emit_workgroup_barrier(&mut self, span: Span) -> Result<(), ParseError> {
        if self.function.kind == FunctionKind::Device {
            self.activate_parameter_expansion(span)?;
            self.has_helper_barriers = true;
        }
        self.push_statement(
            Statement::ControlBarrier(crate::Barrier::WORK_GROUP | crate::Barrier::STORAGE),
            span,
        );
        Ok(())
    }

    pub(super) fn check_workgroup_barriers(&mut self) -> Result<(), ParseError> {
        if self.has_helper_barriers {
            return self.check_helper_barriers();
        }
        for index in 0..self.module.entry_points.len() {
            self.parameter_expansion_budget
                .charge_work(1, self.lexer.span_from(0))?;
            let error = match check_control_flow(
                &self.module.entry_points[index].function.body,
                false,
                false,
            ) {
                Ok(_) => continue,
                Err(error) => error,
            };
            self.activate_parameter_expansion(error.span)?;
            if self.parameter_expansion_budget.is_exhausted() {
                return Err(ParseError {
                    message: String::from(
                        "CUDA barrier uniformity analysis resource limit exceeded",
                    ),
                    span: error.span,
                });
            }
            let function = &self.module.entry_points[index].function;
            let mut proof = UniformControlFlow::new(
                &self.module,
                function,
                self.pure_intrinsic_functions(),
                &mut self.parameter_expansion_budget,
                error.span,
            )?;
            proof.analyze()?;
            proof.check(&function.body, false, false, &mut 0)?;
        }
        Ok(())
    }
}

struct LoopUniformity<'a> {
    body: &'a crate::Block,
    continuing: &'a crate::Block,
    break_if: Option<Handle<Expression>>,
    uniform: bool,
}

struct UniformControlFlow<'a> {
    module: &'a Module,
    function: &'a Function,
    budget: &'a mut parameter_expansion::ExpansionBudget,
    span: Span,
    locals: Vec<bool>,
    values: Vec<bool>,
    pure_functions: PureIntrinsicFunctions,
    loops: Vec<LoopUniformity<'a>>,
    changed: bool,
    calls: Option<CallUniformity<'a>>,
}

impl<'a> UniformControlFlow<'a> {
    fn new(
        module: &'a Module,
        function: &'a Function,
        pure_functions: PureIntrinsicFunctions,
        budget: &'a mut parameter_expansion::ExpansionBudget,
        span: Span,
    ) -> Result<Self, ParseError> {
        budget.charge_slice::<bool>(function.local_variables.len(), span)?;
        budget.charge_work(function.local_variables.len(), span)?;
        // All supported backends zero-initialize scalar locals.
        let locals = function
            .local_variables
            .iter()
            .map(|(_, local)| matches!(module.types[local.ty].inner, TypeInner::Scalar(_)))
            .collect();
        budget.charge_slice::<bool>(function.expressions.len(), span)?;
        budget.charge_work(function.expressions.len(), span)?;
        let values = function
            .expressions
            .iter()
            .map(|(_, expression)| {
                matches!(*expression, Expression::CallResult(callee) if pure_functions.contains(&Some(callee)))
            })
            .collect();
        let mut proof = Self {
            module,
            function,
            budget,
            span,
            locals,
            values,
            pure_functions,
            loops: Vec::new(),
            changed: false,
            calls: None,
        };
        proof.inventory(&function.body, 1)?;
        Ok(proof)
    }

    fn inventory(&mut self, block: &'a crate::Block, depth: u32) -> Result<(), ParseError> {
        if depth > 127 {
            return Err(ParseError {
                message: String::from("CUDA barrier uniformity analysis nesting limit exceeded"),
                span: self.span,
            });
        }
        for statement in block {
            self.budget.charge_work(1, self.span)?;
            match *statement {
                Statement::Block(ref body) => self.inventory(body, depth + 1)?,
                Statement::If {
                    ref accept,
                    ref reject,
                    ..
                } => {
                    self.inventory(accept, depth + 1)?;
                    self.inventory(reject, depth + 1)?;
                }
                Statement::Switch { ref cases, .. } => {
                    for case in cases {
                        self.budget.charge_work(1, self.span)?;
                        self.inventory(&case.body, depth + 3)?;
                    }
                }
                Statement::Loop {
                    ref body,
                    ref continuing,
                    break_if,
                } => {
                    self.budget
                        .charge_slice::<LoopUniformity<'_>>(1, self.span)?;
                    self.loops.push(LoopUniformity {
                        body,
                        continuing,
                        break_if,
                        uniform: true,
                    });
                    self.inventory(body, depth + 1)?;
                    self.inventory(continuing, depth + 2)?;
                }
                _ => {}
            }
        }
        Ok(())
    }

    fn taint(&mut self, local: Handle<LocalVariable>) {
        if self.locals[local.index()] {
            self.locals[local.index()] = false;
            self.changed = true;
        }
    }

    fn value(&self, handle: Handle<Expression>) -> bool {
        self.values[handle.index()]
    }

    fn read(&mut self, handle: Handle<Expression>) -> bool {
        if let Expression::LocalVariable(local) = self.function.expressions[handle] {
            self.taint(local);
        }
        self.value(handle)
    }

    fn expressions(&mut self) -> Result<(), ParseError> {
        let function = self.function;
        for (handle, expression) in function.expressions.iter() {
            self.budget.charge_work(1, self.span)?;
            let uniform = match *expression {
                Expression::Literal(_)
                | Expression::Constant(_)
                | Expression::Override(_)
                | Expression::ZeroValue(_) => true,
                Expression::FunctionArgument(index) => self
                    .calls
                    .as_ref()
                    .and_then(|calls| calls.arguments.get(index as usize))
                    .copied()
                    .unwrap_or_else(|| {
                        matches!(
                            self.function.arguments[index as usize].binding,
                            Some(Binding::BuiltIn(
                                BuiltIn::WorkGroupId
                                    | BuiltIn::WorkGroupSize
                                    | BuiltIn::NumWorkGroups
                            ))
                        )
                    }),
                Expression::GlobalVariable(global) => {
                    match self.module.global_variables[global].space {
                        AddressSpace::Uniform | AddressSpace::Immediate => true,
                        AddressSpace::Storage { access } => !access.contains(StorageAccess::STORE),
                        _ => false,
                    }
                }
                Expression::LocalVariable(_) => false,
                Expression::Load { pointer } => {
                    let uniform = match self.function.expressions[pointer] {
                        Expression::LocalVariable(local) => self.locals[local.index()],
                        _ => self.value(pointer),
                    };
                    uniform && !self.volatile_pointer(pointer)?
                }
                Expression::Access { base, index } => self.read(base) & self.read(index),
                Expression::AccessIndex { base, .. } => self.read(base),
                Expression::Unary { expr, .. }
                | Expression::As { expr, .. }
                | Expression::Bitcast { expr, .. }
                | Expression::Relational { argument: expr, .. }
                | Expression::Splat { value: expr, .. }
                | Expression::Swizzle { vector: expr, .. } => self.read(expr),
                Expression::Binary { left, right, .. } => self.read(left) & self.read(right),
                Expression::Select {
                    condition,
                    accept,
                    reject,
                } => self.read(condition) & self.read(accept) & self.read(reject),
                Expression::Compose { ref components, .. } => {
                    self.budget.charge_work(components.len(), self.span)?;
                    let mut uniform = true;
                    for &component in components {
                        uniform &= self.read(component);
                    }
                    uniform
                }
                Expression::Math {
                    arg,
                    arg1,
                    arg2,
                    arg3,
                    ..
                } => {
                    let mut uniform = self.read(arg);
                    for argument in [arg1, arg2, arg3].into_iter().flatten() {
                        uniform &= self.read(argument);
                    }
                    uniform
                }
                Expression::CallResult(function)
                    if self.pure_functions.contains(&Some(function)) =>
                {
                    self.value(handle)
                }
                Expression::CallResult(_) | Expression::AtomicResult { .. } => false,
                _ => return Err(barrier_error(self.span)),
            };
            self.values[handle.index()] = uniform;
        }
        for (handle, local) in function.local_variables.iter() {
            self.budget.charge_work(1, self.span)?;
            if local.init.is_some_and(|init| !self.value(init)) {
                self.taint(handle);
            }
        }
        Ok(())
    }

    fn volatile_pointer(&mut self, mut pointer: Handle<Expression>) -> Result<bool, ParseError> {
        for _ in 0..=64 {
            self.budget.charge_work(1, self.span)?;
            match self.function.expressions[pointer] {
                Expression::Access { base, .. } | Expression::AccessIndex { base, .. } => {
                    pointer = base
                }
                Expression::GlobalVariable(global) => {
                    return Ok(self.module.global_variables[global]
                        .memory_decorations
                        .contains(crate::MemoryDecorations::VOLATILE));
                }
                _ => return Ok(false),
            }
        }
        Err(barrier_error(self.span))
    }

    fn exits_uniform(
        &mut self,
        block: &crate::Block,
        uniform: bool,
        nested_breakable: u32,
        nested_loops: u32,
        allow_uniform_return: bool,
    ) -> Result<bool, ParseError> {
        let mut result = true;
        for statement in block {
            self.budget.charge_work(1, self.span)?;
            match *statement {
                Statement::Block(ref body) => {
                    result &= self.exits_uniform(
                        body,
                        uniform,
                        nested_breakable,
                        nested_loops,
                        allow_uniform_return,
                    )?;
                }
                Statement::If {
                    condition,
                    ref accept,
                    ref reject,
                } => {
                    let branch_uniform = uniform && self.value(condition);
                    result &= self.exits_uniform(
                        accept,
                        branch_uniform,
                        nested_breakable,
                        nested_loops,
                        allow_uniform_return,
                    )?;
                    result &= self.exits_uniform(
                        reject,
                        branch_uniform,
                        nested_breakable,
                        nested_loops,
                        allow_uniform_return,
                    )?;
                }
                Statement::Switch {
                    selector,
                    ref cases,
                } => {
                    let branch_uniform = uniform && self.value(selector);
                    for case in cases {
                        self.budget.charge_work(1, self.span)?;
                        result &= self.exits_uniform(
                            &case.body,
                            branch_uniform,
                            nested_breakable + 1,
                            nested_loops,
                            allow_uniform_return,
                        )?;
                    }
                }
                Statement::Loop {
                    ref body,
                    ref continuing,
                    ..
                } => {
                    result &= self.exits_uniform(
                        body,
                        uniform,
                        nested_breakable + 1,
                        nested_loops + 1,
                        false,
                    )?;
                    result &= self.exits_uniform(
                        continuing,
                        uniform,
                        nested_breakable + 1,
                        nested_loops + 1,
                        false,
                    )?;
                }
                Statement::Break if nested_breakable == 0 => result &= uniform,
                Statement::Continue if nested_loops == 0 => result &= uniform,
                Statement::Return { .. } => result &= allow_uniform_return && uniform,
                _ => {}
            }
        }
        Ok(result)
    }

    fn switch_exits_uniform(&mut self, cases: &[crate::SwitchCase]) -> Result<bool, ParseError> {
        let mut uniform = true;
        for case in cases {
            self.budget.charge_work(1, self.span)?;
            uniform &= self.exits_uniform(&case.body, true, 0, 0, true)?;
        }
        Ok(uniform)
    }

    fn stores(
        &mut self,
        block: &crate::Block,
        uniform: bool,
        mut divergent_return: bool,
        loop_index: &mut usize,
    ) -> Result<bool, ParseError> {
        for statement in block {
            self.budget.charge_work(1, self.span)?;
            match *statement {
                Statement::Block(ref body) => {
                    divergent_return = self.stores(body, uniform, divergent_return, loop_index)?
                }
                Statement::If {
                    condition,
                    ref accept,
                    ref reject,
                } => {
                    let branch_uniform = uniform && self.value(condition);
                    let accept_divergent_return =
                        self.stores(accept, branch_uniform, divergent_return, loop_index)?;
                    let reject_divergent_return =
                        self.stores(reject, branch_uniform, divergent_return, loop_index)?;
                    divergent_return |= accept_divergent_return || reject_divergent_return;
                }
                Statement::Switch {
                    selector,
                    ref cases,
                } => {
                    let exits_uniform = self.switch_exits_uniform(cases)?;
                    let branch_uniform = uniform && self.value(selector) && exits_uniform;
                    for case in cases {
                        self.budget.charge_work(1, self.span)?;
                        divergent_return |=
                            self.stores(&case.body, branch_uniform, divergent_return, loop_index)?;
                    }
                }
                Statement::Loop {
                    ref body,
                    ref continuing,
                    ..
                } => {
                    let loop_uniform = uniform && self.loops[*loop_index].uniform;
                    *loop_index += 1;
                    divergent_return |=
                        self.stores(body, loop_uniform, divergent_return, loop_index)?;
                    divergent_return |=
                        self.stores(continuing, loop_uniform, divergent_return, loop_index)?;
                }
                Statement::Store { pointer, value } => {
                    let value_uniform = self.read(value);
                    match self.function.expressions[pointer] {
                        Expression::LocalVariable(local) => {
                            if !uniform || divergent_return || !value_uniform {
                                self.taint(local);
                            }
                        }
                        _ => {
                            self.read(pointer);
                        }
                    }
                }
                Statement::Call {
                    function,
                    ref arguments,
                    result,
                } => {
                    self.budget.charge_work(arguments.len(), self.span)?;
                    let mut arguments_uniform = true;
                    for &argument in arguments {
                        arguments_uniform &= self.read(argument);
                    }
                    if let Some(result) = result {
                        if self.pure_functions.contains(&Some(function))
                            && !arguments_uniform
                            && self.values[result.index()]
                        {
                            self.values[result.index()] = false;
                            self.changed = true;
                        }
                    }
                }
                Statement::Atomic {
                    pointer,
                    fun,
                    value,
                    ..
                } => {
                    self.read(pointer);
                    self.read(value);
                    if let crate::AtomicFunction::Exchange {
                        compare: Some(compare),
                    } = fun
                    {
                        self.read(compare);
                    }
                }
                Statement::Return { .. } => divergent_return |= !uniform,
                Statement::Emit(_)
                | Statement::Break
                | Statement::Continue
                | Statement::ControlBarrier(_)
                | Statement::MemoryBarrier(_) => {}
                _ => return Err(barrier_error(self.span)),
            }
        }
        Ok(divergent_return)
    }

    fn analyze(&mut self) -> Result<(), ParseError> {
        loop {
            self.changed = false;
            self.expressions()?;
            for index in 0..self.loops.len() {
                self.budget.charge_work(1, self.span)?;
                let body = self.loops[index].body;
                let continuing = self.loops[index].continuing;
                let mut uniform = self.exits_uniform(body, true, 0, 0, false)?;
                uniform &= self.exits_uniform(continuing, true, 0, 0, false)?;
                uniform &= self.loops[index]
                    .break_if
                    .is_none_or(|condition| self.value(condition));
                if self.loops[index].uniform && !uniform {
                    self.loops[index].uniform = false;
                    self.changed = true;
                }
            }
            let function = self.function;
            self.stores(&function.body, true, false, &mut 0)?;
            if !self.changed {
                return Ok(());
            }
        }
    }

    fn check(
        &mut self,
        block: &crate::Block,
        conditional: bool,
        mut divergent_return: bool,
        loop_index: &mut usize,
    ) -> Result<bool, ParseError> {
        for (statement, &span) in block.span_iter() {
            self.budget.charge_work(1, span)?;
            match *statement {
                Statement::ControlBarrier(_) if conditional || divergent_return => {
                    return Err(barrier_error(span))
                }
                Statement::Block(ref body) => {
                    divergent_return =
                        self.check(body, conditional, divergent_return, loop_index)?
                }
                Statement::If {
                    condition,
                    ref accept,
                    ref reject,
                } => {
                    let conditional = conditional || !self.value(condition);
                    let accept_divergent_return =
                        self.check(accept, conditional, divergent_return, loop_index)?;
                    let reject_divergent_return =
                        self.check(reject, conditional, divergent_return, loop_index)?;
                    divergent_return |= accept_divergent_return || reject_divergent_return;
                }
                Statement::Switch {
                    selector,
                    ref cases,
                } => {
                    let exits_uniform = self.switch_exits_uniform(cases)?;
                    let conditional = conditional || !self.value(selector) || !exits_uniform;
                    for case in cases {
                        self.budget.charge_work(1, self.span)?;
                        divergent_return |=
                            self.check(&case.body, conditional, divergent_return, loop_index)?;
                    }
                }
                Statement::Loop {
                    ref body,
                    ref continuing,
                    ..
                } => {
                    let conditional = conditional || !self.loops[*loop_index].uniform;
                    *loop_index += 1;
                    divergent_return |=
                        self.check(body, conditional, divergent_return, loop_index)?;
                    divergent_return |=
                        self.check(continuing, conditional, divergent_return, loop_index)?;
                }
                Statement::Return { .. } => divergent_return |= conditional,
                Statement::Call {
                    function,
                    ref arguments,
                    ..
                } => {
                    if let Some(calls) = self.calls.as_mut() {
                        if calls.synchronizes(function, span)? {
                            if conditional
                                || divergent_return
                                || arguments.len()
                                    != self.module.functions[function].arguments.len()
                            {
                                return Err(barrier_error(span));
                            }
                            calls.join(function, arguments, &self.values, self.budget, span)?;
                        }
                    }
                }
                _ => {}
            }
        }
        Ok(divergent_return)
    }
}

fn barrier_error(span: Span) -> ParseError {
    ParseError {
        message: String::from("CUDA barriers require straight-line or proved uniform control flow without a potentially divergent earlier return"),
        span,
    }
}

// Naga's uniformity analysis does not yet validate control barriers.
pub(super) fn check_control_flow(
    block: &crate::Block,
    conditional: bool,
    mut may_have_returned: bool,
) -> Result<bool, ParseError> {
    for (statement, &span) in block.span_iter() {
        match *statement {
            Statement::ControlBarrier(_) if conditional || may_have_returned => {
                return Err(ParseError {
                    message: String::from(
                        "CUDA barriers require straight-line control flow with no prior possible return",
                    ),
                    span,
                });
            }
            Statement::Block(ref body) => {
                may_have_returned = check_control_flow(body, conditional, may_have_returned)?;
            }
            Statement::If {
                ref accept,
                ref reject,
                ..
            } => {
                let accept_returned = check_control_flow(accept, true, may_have_returned)?;
                let reject_returned = check_control_flow(reject, true, may_have_returned)?;
                may_have_returned |= accept_returned || reject_returned;
            }
            Statement::Loop {
                ref body,
                ref continuing,
                ..
            } => {
                may_have_returned |= check_control_flow(body, true, may_have_returned)?;
                may_have_returned |= check_control_flow(continuing, true, may_have_returned)?;
            }
            Statement::Switch { ref cases, .. } => {
                for case in cases {
                    may_have_returned |= check_control_flow(&case.body, true, may_have_returned)?;
                }
            }
            Statement::Return { .. } => may_have_returned = true,
            _ => {}
        }
    }
    Ok(may_have_returned)
}
