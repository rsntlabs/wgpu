use naga::front::cuda::{parse_str, Options};

use super::helpers::validate;

fn reject(source: &str, expected: Option<&str>) {
    let error = parse_str(source, &Options::default()).unwrap_err();
    let range = error.span.to_range().unwrap();
    assert!(!range.is_empty() && source.get(range).is_some(), "{error}");
    if let Some(expected) = expected {
        assert_eq!(error.message, expected, "{source}");
    }
}

#[test]
fn cuda_kernel_global_extent_operands_merge_grouped_adjusted_and_renamed_declarations() {
    let (module, _) = validate(
        r#"
        constexpr auto Padding=1u;
        constexpr bool Enabled=true;
        constexpr unsigned Fallback=4u,Slabs=2u;
        template<class T=int,unsigned N=2u,unsigned M=3u>
        __global__ void read(const T (*rows)[Enabled&&N>0?N+Padding:Fallback][M*Slabs][3],T*out);
        #define SHAPE(A,B) [Enabled&&A>0?A+Padding:Fallback][B*Slabs][3]
        template<class U,unsigned Width,unsigned Height>
        __global__ void read(const U rows[] SHAPE(Width,Height),U*out){
            out[0]=rows[0][0][0][2];
        }
        #undef SHAPE
        template __global__ void read<>(const int (*)[3][6][3],int*);
        template __global__ void read<float,0u,2u>(const float[][4][4][3],float*);
        "#,
    );
    assert_eq!(
        module
            .entry_points
            .iter()
            .map(|entry| entry.name.as_str())
            .collect::<Vec<_>>(),
        ["read<int,2u,3u>", "read<float,0u,2u>"]
    );
    let mut strides = module
        .global_variables
        .iter()
        .filter_map(|(_, global)| {
            if global.binding.as_ref()?.binding != 0 {
                return None;
            }
            assert_eq!(
                global.space,
                naga::AddressSpace::Storage {
                    access: naga::StorageAccess::LOAD,
                }
            );
            let naga::TypeInner::Array {
                size: naga::ArraySize::Dynamic,
                stride,
                ..
            } = module.types[global.ty].inner
            else {
                panic!("expected row storage");
            };
            Some(stride)
        })
        .collect::<Vec<_>>();
    strides.sort_unstable();
    assert_eq!(strides, [192, 216]);
}

#[test]
fn cuda_kernel_global_extent_operands_preserve_template_and_body_scope_with_aliases() {
    validate(
        r#"
        constexpr int Padding=7;
        constexpr int Offset=2;
        constexpr unsigned Threshold=2u;
        using Tail=const int[3];
        template<int Padding=3>
        __global__ void shadow(Tail (*rows)[Padding+Offset],int*out);
        template<int Width>
        __global__ void shadow(const int rows[][Width+Offset][3],int*out){
            constexpr int Offset=13;
            out[0]=rows[0][Width+1][2]+Offset;
        }
        template __global__ void shadow<>(const int (*)[5][3],int*);
        template __global__ void shadow<1>(const int[][3][3],int*);
        template<int N>
        __global__ void compare(int (*rows)[N<Threshold?2:3]){rows[0][0]=N;}
        template __global__ void compare<1>(int(*)[2]);
        template __global__ void compare<-1>(int(*)[3]);
        template<int N=0> __global__ void fixed(const int(*rows)[Offset],int*out);
        template<int M> __global__ void fixed(const int rows[][2],int*out){out[0]=rows[0][0];}
        template __global__ void fixed<>(const int(*)[2],int*);
        "#,
    );
}

#[test]
fn cuda_kernel_global_extent_operands_preserve_global_identity_for_equal_values() {
    let globals =
        "constexpr int Width=2, Same=2, Derived=Width;constexpr bool Enabled=true, Active=true;";
    for (first_params, first, second_params, second) in [
        ("int N", "N+Width", "int M", "M+Same"),
        ("int N", "N+Width", "int M", "M+Derived"),
        ("int N", "N+Width", "int M", "M+2"),
        ("int N", "Enabled?N:2", "int M", "Active?M:2"),
        ("int N", "Enabled?N:2", "int M", "true?M:2"),
        ("int Width,int N", "Width+N", "int Extent,int M", "Width+M"),
    ] {
        let grouped =
            format!("template<{first_params}> __global__ void read(int(*rows)[{first}]);");
        let adjusted = format!("template<{second_params}> __global__ void read(int[][{second}]);");
        for declarations in [
            format!("{grouped}{adjusted}"),
            format!("{adjusted}{grouped}"),
        ] {
            reject(
                &format!("{globals}{declarations}__global__ void kernel(){{}}"),
                Some("kernel template overloading is unsupported"),
            );
        }
    }
}

#[test]
fn cuda_kernel_global_extent_operands_use_completed_defaults_for_explicit_selectors() {
    let prefix = "constexpr int Offset=2;constexpr unsigned Slabs=3u;template<int N=1,unsigned M=2u> __global__ void read(const int(*rows)[N+Offset][M*Slabs]){}";
    validate(&format!(
        "{prefix}template __global__ void read<>(const int(*)[3][6]);template __global__ void read<2,1u>(const int[][4][3]);"
    ));
    let incompatible = Some("incompatible explicit kernel instantiation signature or arguments");
    for signature in [
        "read<>(const int(*)[4][6]);",
        "read<1,2u>(const int[][3][3]);",
        "read<2,1u>(int(*)[4][3]);",
    ] {
        reject(
            &format!("{prefix}template __global__ void {signature}"),
            incompatible,
        );
    }
    for value in ["-2", "-3"] {
        reject(
            &format!("{prefix}template __global__ void read<{value},1u>(const int(*)[1][3]);"),
            Some("array extent must be a positive integral constant expression"),
        );
    }
}

#[test]
fn cuda_kernel_global_extent_operands_reject_late_names_and_shadowing_by_non_values() {
    for source in [
        "template<int N> __global__ void read(int(*rows)[N+Later]){}constexpr int Later=2;template __global__ void read<1>(int(*)[3]);",
        "constexpr int Width=2;template<int N> __global__ void read(int Width,int(*rows)[N+Width]){}template __global__ void read<1>(int,int(*)[3]);",
        "constexpr int Width=2;template<class Width,int N> __global__ void read(int(*rows)[N+Width]){}template __global__ void read<int,1>(int(*)[3]);",
    ] {
        reject(source, None);
    }
}

#[test]
fn cuda_kernel_global_extent_operands_reject_floats_and_runtime_constant_memory() {
    for source in [
        "constexpr float Width=2.0f;template<int N> __global__ void read(int(*rows)[N==1||Width>0?2:3]){}template __global__ void read<1>(int(*)[2]);",
        "__constant__ unsigned Width;template<int N> __global__ void read(int(*rows)[N==1?2:N+Width]){}template __global__ void read<1>(int(*)[2]);",
    ] {
        reject(source, None);
    }
}

#[test]
fn cuda_kernel_global_extent_operands_keep_dependent_devices_calls_and_casts_unsupported() {
    for source in [
        "constexpr int Width=2;template<int N> __device__ void read(int(*rows)[N+Width]){}__global__ void kernel(){}",
        "constexpr bool Enabled=true;template<class T,int N> __device__ void read(T values[][Enabled?N:2]){}__global__ void kernel(){}",
        "__device__ int width(int n){return n;}constexpr int Base=2;template<int N> __global__ void read(int(*rows)[N<3?Base:width(N)]){}template __global__ void read<1>(int(*)[2]);",
        "constexpr int Base=2;template<int N> __global__ void read(int(*rows)[N<3?Base:(int)N]){}template __global__ void read<1>(int(*)[2]);",
    ] {
        reject(source, None);
    }
}
