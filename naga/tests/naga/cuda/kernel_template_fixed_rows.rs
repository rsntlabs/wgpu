use super::helpers::validate_with_options;
use naga::front::cuda::{parse_str, Options};

fn options() -> Options {
    Options {
        workgroup_size: [4, 1, 1],
        ..Default::default()
    }
}
fn validate(source: &str) -> naga::Module {
    validate_with_options(source, &options()).0
}
fn reject(source: &str) -> naga::front::cuda::ParseError {
    let error = parse_str(source, &options()).unwrap_err();
    let range = error.span.to_range().unwrap();
    assert!(
        !range.is_empty() && source.get(range).is_some(),
        "{source}: {error}"
    );
    error
}
fn assert_row(
    module: &naga::Module,
    binding: u32,
    count: u32,
    stride: u32,
    access: naga::StorageAccess,
) {
    let matches: Vec<_> = module
        .global_variables
        .iter()
        .filter(|(_, g)| g.binding == Some(naga::ResourceBinding { group: 0, binding }))
        .collect();
    assert_eq!(matches.len(), 1);
    let (_, global) = matches[0];
    assert_eq!(global.space, naga::AddressSpace::Storage { access });
    let naga::TypeInner::Array {
        base,
        stride: actual,
        size: naga::ArraySize::Dynamic,
    } = module.types[global.ty].inner
    else {
        panic!("expected runtime outer array");
    };
    assert_eq!(actual, stride);
    let naga::TypeInner::Array {
        base: scalar,
        stride: 4,
        size: naga::ArraySize::Constant(n),
    } = module.types[base].inner
    else {
        panic!("expected fixed retained row");
    };
    assert_eq!(n.get(), count);
    assert_eq!(
        module.types[scalar].inner,
        naga::TypeInner::Scalar(naga::Scalar::I32)
    );
}

#[test]
fn cuda_kernel_template_fixed_rows_keep_existing_alias_pointer_control() {
    let module=validate("using In=int[3];using Out=int[2];template<int Bias> __global__ void tile_rows(const In*input,Out*output){output[threadIdx.x][0]=input[threadIdx.x][2]+Bias;}template __global__ void tile_rows<7>(const In*,Out*);");
    assert_eq!(module.entry_points[0].name, "tile_rows<7>");
    assert_row(&module, 0, 3, 12, naga::StorageAccess::LOAD);
    assert_row(
        &module,
        1,
        2,
        8,
        naga::StorageAccess::LOAD | naga::StorageAccess::STORE,
    );
}

#[test]
fn cuda_kernel_template_fixed_rows_merge_raw_alias_signatures_and_preserve_storage_abi() {
    let module = validate(
        r#"
        #define INNER_WIDTH 3
        using In=int[3];using Out=int[2];
        template<int Bias> __global__ void tile_rows(const int input[][INNER_WIDTH],int output[][2]);
        template<int Renamed> __global__ void tile_rows(const In*source,Out*destination){destination[threadIdx.x][0]=source[threadIdx.x][2]+Renamed;destination[threadIdx.x][1]=source[threadIdx.x][0];}
        #undef INNER_WIDTH
        #define INNER_WIDTH 9
        template __global__ void tile_rows<7>(const int[999][3],int[123][2]);
    "#,
    );
    assert_eq!(module.entry_points.len(), 1);
    assert_eq!(module.entry_points[0].name, "tile_rows<7>");
    assert_eq!(module.entry_points[0].workgroup_size, [4, 1, 1]);
    assert_row(&module, 0, 3, 12, naga::StorageAccess::LOAD);
    assert_row(
        &module,
        1,
        2,
        8,
        naga::StorageAccess::LOAD | naga::StorageAccess::STORE,
    );
}

#[test]
fn cuda_kernel_template_fixed_rows_normalize_default_selectors_in_request_order() {
    let module = validate(
        r#"
        using In=int[3];using Out=int[2];
        template<int Bias=7> __global__ void tile_rows(const int input[][3],int output[][2]){output[threadIdx.x][0]=input[threadIdx.x][2]+Bias;}
        template __global__ void tile_rows<11>(const In*,Out*);
        template __global__ void tile_rows<>(const int[][3],int[][2]);
    "#,
    );
    assert_eq!(
        module
            .entry_points
            .iter()
            .map(|entry| entry.name.as_str())
            .collect::<Vec<_>>(),
        ["tile_rows<11>", "tile_rows<7>"]
    );
    let error=reject("using In=int[3];using Out=int[2];template<int Bias=7> __global__ void tile_rows(const int input[][3],int output[][2]){}template __global__ void tile_rows<>(const In*,Out*);template __global__ void tile_rows<(3+4)>(const int[999][3],int[123][2]);");
    assert!(
        error
            .message
            .contains("duplicate explicit kernel instantiation"),
        "{error}"
    );
}

#[test]
fn cuda_kernel_template_fixed_rows_check_dependent_launch_bounds_after_adjustment() {
    let prefix="template<int Limit> __global__ __launch_bounds__(Limit,2) void tile_rows(const int input[][3],int output[][2]){output[threadIdx.x][0]=input[threadIdx.x][2];}";
    let module = validate(&format!(
        "{prefix}template __global__ void tile_rows<4>(const int[][3],int[][2]);"
    ));
    assert_eq!(module.entry_points[0].name, "tile_rows<4>");
    let error = reject(&format!(
        "{prefix}template __global__ void tile_rows<3>(const int[][3],int[][2]);"
    ));
    assert!(
        error.message.contains("workgroup contains 4 threads")
            && error.message.contains("at most 3"),
        "{error}"
    );
}

#[test]
fn cuda_kernel_template_fixed_rows_reject_wrong_explicit_inner_shape_or_cv() {
    for signature in [
        "const int[][2],int[][2]",
        "int[][3],int[][2]",
        "const int[][3],const int[][2]",
    ] {
        let source=format!("template<int Bias> __global__ void tile_rows(const int input[][3],int output[][2]){{output[threadIdx.x][0]=input[threadIdx.x][2]+Bias;}}template __global__ void tile_rows<7>({signature});");
        let error = reject(&source);
        assert!(
            error
                .message
                .contains("incompatible explicit kernel instantiation"),
            "{error}"
        );
    }
}

#[test]
fn cuda_kernel_template_fixed_rows_keep_dependent_and_incomplete_inner_types_unsupported() {
    for source in [
        "template<class T,int N,int M> __global__ void tile_rows(T values[][N][M+0]){}template __global__ void tile_rows<int,2,3>(int[][2][3]);",
        "template<int Width> __global__ void tile_rows(int values[][Width+1]){}",
        "template<int Tag> __global__ void tile_rows(int values[][]){}",
        "template<int Tag> __global__ void tile_rows(int values[][0]){}",
        "template<int Tag> __global__ void tile_rows(int values[][-1]){}",
        "template<int Tag> __global__ void tile_rows(int(&values)[2][3]){}",
    ] {
        reject(source);
    }
}
