#![cfg(feature = "cuda-in")]

mod adversarial;
mod array_aliases;
mod arrow_members;
mod atomic_add;
mod atomic_cas;
mod atomic_operations;
mod atomic_wrap;
mod auto_declarations;
mod barriers;
mod bitcasts;
mod boolean_parameters;
mod brevll;
mod byte_perm;
mod byte_swap32;
mod cached_math;
mod ceilf;
mod class_values;
mod cleanup;
mod clzll;
mod comma;
mod conditional_array_subscripts;
mod conditionals;
mod constant_expressions;
mod constant_memory;
mod control_flow;
mod conversions;
mod copysign;
mod cstdint_header;
mod declarations;
mod decltype_objects;
mod decltype_pointer_arrays;
mod default_arguments;
mod default_template_arguments;
mod dependent_integral_defaults;
mod dependent_type_defaults;
mod device_functions;
mod device_helper_barriers;
mod device_shared;
mod dim3;
mod direct_aggregate_initialization;
mod direct_borrowed_initialization;
mod direct_initialization;
mod division;
mod dp2a;
mod dp4a;
mod dual_execution;
mod dynamic_shared;
mod empty_scalar_construction;
mod fabs;
mod fadd_rn;
mod fadd_rz;
mod fadd_sub_directed;
mod fdiv_rn;
mod fdiv_rz;
mod ffsll;
mod float2int_rd;
mod float2int_rz;
mod float2uint_rz;
mod float_classification;
mod float_math;
mod float_separators;
mod float_truthiness;
mod floorf;
mod fmaf;
mod fmaf_rn;
mod fmaf_rz;
mod fmodf;
mod fmul_rn;
mod fmul_rz;
mod fns;
mod for_declaration_conditions;
mod frcp_rn;
mod frcp_rz;
mod frsqrt_rn;
mod fsqrt_rn;
mod fsqrt_rz;
mod fsub_rn;
mod fsub_rz;
mod function_macros;
mod funnel_shifts;
mod funnel_shifts_clamped;
mod half_add;
mod helper_builtins;
mod helper_parameters;
mod helpers;
mod hex_float_literals;
mod if_initializers;
mod immutable_pointers;
mod incomplete_array_aliases;
mod incomplete_array_pointers;
mod inferred_arrays;
mod inferred_selection_conditions;
mod inline;
mod int2float_rd;
mod int2float_rn;
mod int2float_ru;
mod int2float_rz;
mod integer16;
mod integer16_vectors;
mod integer64;
mod integer_intrinsics;
mod integer_math;
mod integer_operators;
mod integral_template_defaults;
mod integral_templates;
mod kernel_dim3_values;
mod kernel_named_vector_values;
mod kernel_record_values;
mod kernel_template_fixed_rows;
mod kernel_vector_values;
mod launch_bounds;
mod ldg;
mod list_initialization;
mod literals;
mod local_arrays;
mod local_declarators;
mod local_pointers;
mod logical_operators;
mod long_types;
mod loops;
mod multidimensional_arrays;
mod multidimensional_parameters;
mod multiple_kernels;
mod multiply24;
mod multiply_high;
mod nearbyintf;
mod nextafterf;
mod noexcept;
mod nonfinite_constants;
mod null_pointers;
mod nullptr;
mod operator_addition;
mod operator_assignments;
mod operator_functions;
mod operator_null_constants;
mod overloads;
mod packed_absolute;
mod packed_absolute_differences;
mod packed_arithmetic;
mod packed_averages;
mod packed_equality;
mod packed_greater_equal;
mod packed_greater_than;
mod packed_half_sums;
mod packed_less_equal;
mod packed_less_than;
mod packed_min_max;
mod packed_negation;
mod packed_sad;
mod parameters;
mod parenthesized_aggregates;
mod parenthesized_arrays;
mod pointer_aliases;
mod pointer_assignments;
mod pointer_names;
mod pointer_parameters;
mod pointer_updates;
mod pointer_values;
mod popcll;
mod pragma_unroll;
mod preprocessing;
mod preprocessing_conditions;
mod prototypes;
mod record_static_assertions;
mod reference_bindings;
mod reference_categories;
mod restrict;
mod rintf;
mod roundf;
mod rsqrtf;
mod sad;
mod saturate;
mod scalar_braces;
mod scalar_promotion;
mod selection_declaration_conditions;
mod shared;
mod shared_vectors;
mod signature_matrix;
mod signed;
mod signed_saturating_arithmetic;
mod single_component_vectors;
mod sizeof_binary;
mod specifiers;
mod sqrt;
mod sqrtf;
mod static_assertions;
mod stdint16_constant_macros;
mod stdint16_header;
mod stdint16_limits;
mod stdint_constant_macros;
mod stdint_header;
mod stdint_limits;
mod streaming;
mod structures;
mod switch_initializers;
mod switches;
mod template_default_arguments;
mod template_default_merging;
mod template_default_type_queries;
mod template_fixed_row_parameters;
mod template_noexcept;
mod thread_block;
mod thread_block_dimensions;
mod thread_block_parameters;
mod token_pasting;
mod trigonometry;
mod truncf;
mod type_aliases;
mod type_queries;
mod type_templates;
mod typedef_structures;
mod uint2float_rn;
mod uint2float_ru;
mod uint2float_rz;
mod uniform_branch_barriers;
mod uniform_loop_barriers;
mod uniform_math_barriers;
mod uniform_return_barriers;
mod uninitialized;
mod uninitialized_pointers;
mod unsigned_saturating_arithmetic;
mod updates;
mod vector_resources;
mod vector_values;
mod void_casts;
mod void_forms;
mod void_functions;
mod volatile;
mod while_declaration_conditions;

use naga::front::cuda::{parse_str, Options};

const VECTOR_ADD: &str = include_str!("../../in/cuda/vector-add.cu");

use helpers::validate_with_options as validate;

#[test]
fn cuda_vector_add_has_compute_entry_and_storage_bindings() {
    let options = Options {
        workgroup_size: [64, 1, 1],
        ..Options::default()
    };
    let (module, _) = validate(VECTOR_ADD, &options);
    assert_eq!(module.entry_points.len(), 1);
    let entry = &module.entry_points[0];
    assert_eq!(entry.name, "add");
    assert_eq!(entry.stage, naga::ShaderStage::Compute);
    assert_eq!(entry.workgroup_size, options.workgroup_size);
    assert_eq!(module.global_variables.len(), 3);
    for (index, (_, global)) in module.global_variables.iter().enumerate() {
        assert_eq!(
            global.binding,
            Some(naga::ResourceBinding {
                group: 0,
                binding: index as u32
            })
        );
        let access = if index == 2 {
            naga::StorageAccess::LOAD | naga::StorageAccess::STORE
        } else {
            naga::StorageAccess::LOAD
        };
        assert_eq!(global.space, naga::AddressSpace::Storage { access });
    }
}

#[test]
fn cuda_grid_builtins_map_to_compute_inputs() {
    let (module, _) = validate(
        "__global__ void ids(unsigned int *out) { out[threadIdx.z] = blockIdx.y + gridDim.z + blockDim.y; }",
        &Options { workgroup_size: [4, 8, 2], ..Options::default() },
    );
    let arguments = &module.entry_points[0].function.arguments;
    for builtin in [
        naga::BuiltIn::LocalInvocationId,
        naga::BuiltIn::WorkGroupId,
        naga::BuiltIn::NumWorkGroups,
    ] {
        assert!(arguments
            .iter()
            .any(|argument| argument.binding == Some(naga::Binding::BuiltIn(builtin))));
    }
    assert!(!arguments
        .iter()
        .any(|argument| argument.binding
            == Some(naga::Binding::BuiltIn(naga::BuiltIn::WorkGroupSize))));
}

#[test]
fn cuda_empty_kernel_comments_and_return() {
    validate(
        "/* kernel */ __global__ void empty(void) { // done\n return; }",
        &Options::default(),
    );
}

#[test]
fn cuda_integer_arithmetic_and_parentheses() {
    validate(
        "__global__ void calculate(int *out) { int value = (8 - 2) / 3; out[0] = value; }",
        &Options::default(),
    );
}

#[test]
fn cuda_sequential_buffer_stores_validate() {
    validate(
        "__global__ void update(unsigned int *out) { out[0] = 1u; out[1] = out[0] + 2u; }",
        &Options::default(),
    );
}

#[test]
fn cuda_rejects_unsupported_or_invalid_source() {
    for (source, literal, scalar) in [
        (
            "__global__ void bad(float *out) { out[0] = 1L; }",
            naga::Literal::I64(1),
            naga::Scalar::F32,
        ),
        (
            "__global__ void bad(unsigned int *out) { out[0] = 4294967296u; }",
            naga::Literal::U64(4_294_967_296),
            naga::Scalar::U32,
        ),
    ] {
        let capabilities = naga::valid::Capabilities::SHADER_INT64;
        let (module, info) = helpers::validate_with_options_and_capabilities(
            source,
            &Options::default(),
            capabilities,
        );
        let function = &module.entry_points[0].function;
        let mut stores = Vec::new();
        naga::proc::any_statement(&function.body, &mut |statement| {
            if let naga::Statement::Store { value, .. } = *statement {
                stores.push(value);
            }
            false
        });
        assert_eq!(stores.len(), 1);
        let naga::Expression::As { expr, target } = function.expressions[stores[0]] else {
            panic!("expected a numeric conversion");
        };
        assert_eq!(target, scalar);
        assert_eq!(
            function.expressions[expr],
            naga::Expression::Literal(literal)
        );
        #[cfg(all(feature = "wgsl-in", feature = "wgsl-out"))]
        helpers::wgsl_roundtrip_with_capabilities(
            &module,
            &info,
            naga::back::wgsl::WriterFlags::EXPLICIT_TYPES,
            capabilities,
        );
        let _ = (module, info);
    }
    for source in [
        "",
        "__device__ void helper() {}",
        "__global__ int value() { return 1; }",
        "__global__ void scalar(double value) {}",
        "__global__ void bad(float **out) {}",
        "__global__ void bad(double *out) {}",
        "#include <cuda_runtime.h>\n__global__ void empty() {}",
        "__global__ void bad(float *out) { out[0] = 1.0; }",
        "__global__ void bad(const float *out) { out[0] = 1.0f; }",
        "__global__ void bad(float *out, float *out) {}",
        "__global__ void bad(unsigned int *out) { unsigned int out = 1u; }",
        "__global__ void bad(unsigned int *out) { out[0] = missing; }",
        "__global__ void bad(unsigned int *out) { out[0] = threadIdx.w; }",
        "__global__ void bad(unsigned int *out) { out[0.5f] = 1u; }",
        "__global__ void bad(unsigned int *out) { out[0] = threadIdx.x ? 1u 2u; }",
        "__global__ void bad(unsigned int *out) { out[0] = 08u; }",
        "__global__ void bad(unsigned int *out) { switch (1.0f) { case 0: out[0] = 1u; } }",
        "__global__ void bad(unsigned int *out) { out[0] = atomicAdd_system(out, 1u); }",
        "__global__ void bad(unsigned int *out) { return 1u; }",
        "__global__ void empty() {} trailing",
        "__global__ void repeated() {} __global__ void repeated() {}",
        "__global__ void empty() { /* unterminated",
    ] {
        assert!(
            parse_str(source, &Options::default()).is_err(),
            "accepted unsupported source: {source}"
        );
    }
}

#[test]
fn cuda_error_span_points_into_original_source() {
    let source = "__global__ void bad(unsigned int *out) { out[0] = missing; }";
    let error = parse_str(source, &Options::default()).unwrap_err();
    let range = error.span.to_range().unwrap();
    assert_eq!(&source[range], "missing");
    assert!(!error.message.is_empty());
}

#[test]
fn cuda_rejects_zero_workgroup_dimension() {
    for workgroup_size in [[0, 1, 1], [1, 0, 1], [1, 1, 0]] {
        assert!(parse_str(
            "__global__ void empty() {}",
            &Options {
                workgroup_size,
                ..Options::default()
            }
        )
        .is_err());
    }
}

#[cfg(all(feature = "wgsl-out", feature = "wgsl-in"))]
#[test]
fn cuda_emits_wgsl_that_roundtrips() {
    let (module, info) = validate(VECTOR_ADD, &Options::default());
    helpers::wgsl_roundtrip(&module, &info, naga::back::wgsl::WriterFlags::empty());
}

#[cfg(feature = "hlsl-out")]
#[test]
fn cuda_hlsl_grid_dimensions_require_dispatch_constants() {
    let (module, info) = validate(
        "__global__ void grid(unsigned int *out) { out[0] = gridDim.x; }",
        &Options::default(),
    );
    let mut output = String::new();
    let options = naga::back::hlsl::Options::default();
    let pipeline = naga::back::hlsl::PipelineOptions::default();
    let result =
        naga::back::hlsl::Writer::new(&mut output, &options, &pipeline).write(&module, &info, None);
    assert!(matches!(
        result,
        Err(naga::back::hlsl::Error::MissingSpecialConstantsBinding)
    ));
}

#[cfg(feature = "hlsl-out")]
#[test]
fn cuda_hlsl_grid_dimensions_use_dispatch_constants() {
    let (module, info) = validate(
        "__global__ void grid(unsigned int *out) { out[0] = gridDim.x; out[1] = gridDim.y; out[2] = gridDim.z; out[3] = blockIdx.x; }",
        &Options::default(),
    );
    let mut output = String::new();
    let options = naga::back::hlsl::Options {
        special_constants_binding: Some(naga::back::hlsl::BindTarget {
            register: 7,
            space: 3,
            ..Default::default()
        }),
        ..Default::default()
    };
    let pipeline = naga::back::hlsl::PipelineOptions::default();
    let reflection = naga::back::hlsl::Writer::new(&mut output, &options, &pipeline)
        .write(&module, &info, None)
        .unwrap();
    for name in reflection.entry_point_names {
        name.unwrap();
    }
    assert!(output.contains("register(b7, space3)"));
    for component in ["x", "y", "z"] {
        assert!(output.contains(&format!(
            "uint3(_NagaConstants.first_vertex, _NagaConstants.first_instance, _NagaConstants.other).{component}"
        )));
    }
    assert!(output.contains("asuint(blockIdx.x)"));
}

#[cfg(all(feature = "hlsl-out", feature = "wgsl-in"))]
#[test]
fn hlsl_dispatch_constants_are_required_only_for_selected_entry_points() {
    let module = naga::front::wgsl::parse_str(
        "struct Input { @builtin(num_workgroups) counts: vec3<u32> }\n\
         @compute @workgroup_size(1) fn grid(input: Input) {}\n\
         @compute @workgroup_size(1) fn empty() {}",
    )
    .unwrap();
    let info = naga::valid::Validator::new(
        naga::valid::ValidationFlags::all(),
        naga::valid::Capabilities::empty(),
    )
    .validate(&module)
    .unwrap();
    let options = naga::back::hlsl::Options::default();
    for entry_point in ["grid", "empty"] {
        let mut output = String::new();
        let pipeline = naga::back::hlsl::PipelineOptions {
            entry_point: Some((naga::ShaderStage::Compute, entry_point.into())),
            ..Default::default()
        };
        let result = naga::back::hlsl::Writer::new(&mut output, &options, &pipeline)
            .write(&module, &info, None);
        assert_eq!(result.is_ok(), entry_point == "empty");
    }
}

mod fdimf;

mod ilogbf;
mod logbf;

mod float2int_ru;

mod float2int_rn;

mod float2uint_rd;

mod float2uint_ru;

mod float2uint_rn;

mod ldexpf;

mod scalbnf;

mod remainderf;

mod fdiv_rd;
mod frcp_rd;

mod fdiv_ru;
mod frcp_ru;

mod fsqrt_rd;
mod fsqrt_ru;

mod fmul_rd;
mod fmul_ru;

mod fmaf_directed;

mod fdividef;

mod fmaf_ieee;

mod libdevice_float_classification;

mod libdevice_binary_float;
mod libdevice_bitcasts;
mod libdevice_exponents;
mod libdevice_trigonometry;
mod libdevice_unary_float;

mod ffma2;

mod fadd2;

mod fmul2;

mod fast_trigonometry;

mod sincosf;

mod fast_sincosf;

mod frexpf;
mod libdevice_float_parts;
mod modff;

mod remquof;

mod libdevice_remquof;

mod signed_minmax_relu;

mod packed_minmax_relu;

mod signed_minmax3_relu;

mod packed_minmax3_relu;

mod signed_minmax3;

mod packed_minmax3;

mod signed_add_minmax;

mod signed_add_minmax_relu;

mod stdint64_constant_macros;
mod stdint64_header;
mod stdint64_limits;

mod vector_braced_assignment;

mod vector1_braced_assignment;
mod vector3_braced_assignment;

mod vector16_braced_assignment;

mod scalar_braced_assignment;

mod scalar16_braced_assignment;

mod scalar64_braced_assignment;

mod scalar_braced_returns;

mod scalar16_braced_returns;

mod scalar64_braced_returns;

mod vector_braced_returns;

mod vector3_braced_returns;

mod vector1_braced_returns;

mod vector16_braced_returns;

mod dim3_braced_returns;

mod record_braced_returns;

mod dim3_braced_assignment;

mod record_braced_assignment;

mod nullptr_braced_returns;

mod nullptr_braced_assignment;

mod pointer_braced_assignment;

mod alternate_const;
mod alternate_inline;

mod inline_hint;

mod limits_header;

mod float_header;

mod grouped_row_pointers;

mod grouped_row_parameters;

mod alternate_volatile;

mod grouped_template_row_parameters;

mod alternate_signed;

mod dependent_row_elements;

mod dependent_multirank_rows;

mod kernel_dependent_row_bounds;

mod device_dependent_row_bounds;

mod device_dependent_row_types;

mod dependent_row_tail_bounds;

mod dependent_inner_axis;

mod multiple_dependent_axes;

mod kernel_dependent_extent_expressions;

mod kernel_conditional_extents;

mod kernel_global_extent_operands;

mod kernel_type_query_extents;

mod kernel_named_layout_extents;

mod portable_constant_indices;

mod portable_constant_pointer_offsets;
mod portable_constant_scalar_assignments;
mod portable_constant_scalar_initializers;
mod portable_wide_pointer_updates;
