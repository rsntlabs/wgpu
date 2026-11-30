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

fn read_only_row_strides(module: &naga::Module) -> Vec<u32> {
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
    strides
}

#[test]
fn cuda_kernel_named_layout_extents_merge_array_and_record_aliases() {
    let (module, _) = validate(
        r#"
        struct Record{float3 point;int label;};
        using ReadOnlyTail=const int[2];
        using Row=float3[2];
        typedef float3 EquivalentRow[2];
        using NamedRecord=Record;
        template<int N=1>
        __global__ void read(ReadOnlyTail (*rows)[N+sizeof(Row)][N+alignof(Record)],int*out);
        #define SHAPE(N) [N+sizeof(EquivalentRow)][N+alignof(NamedRecord)][2]
        template<int Width>
        __global__ void read(const int rows[] SHAPE(Width),int*out){
            out[0]=rows[0][Width+23][Width+3][1];
        }
        #undef SHAPE
        template __global__ void read<>(const int (*)[25][5][2],int*);
        template __global__ void read<2>(const int[][26][6][2],int*);
        "#,
    );
    assert_eq!(read_only_row_strides(&module), [1000, 1248]);
}

#[test]
fn cuda_kernel_named_layout_extents_replay_vector_and_dim3_source_layouts() {
    let (module, _) = validate(
        r#"
        using Wide=float4;
        using Dimensions=dim3;
        template<class T=int,unsigned N=1u>
        __global__ void read(const T (*rows)[N+alignof(Wide)][N+sizeof(Dimensions)][N+alignof(dim3)],T*out);
        template<class U,unsigned Width>
        __global__ void read(const U rows[][Width+alignof(float4)][Width+sizeof(dim3)][Width+alignof(Dimensions)],U*out){
            out[0]=rows[0][Width+15u][Width+11u][Width+3u];
        }
        template __global__ void read<>(const int (*)[17][13][5],int*);
        template __global__ void read<float,2u>(const float[][18][14][6],float*);
        "#,
    );
    assert_eq!(read_only_row_strides(&module), [4420, 6048]);
}

#[test]
fn cuda_kernel_named_layout_extents_distinguish_equal_layout_source_types() {
    let types = "struct A{int x,y,z;};struct B{int x,y,z;};using ConstA=const A;using SignedRow=int[3];using FloatRow=float[3];using LongRow=long[2];using LongLongRow=long long[2];";
    for (first, second) in [
        ("N+sizeof(A)", "M+sizeof(B)"),
        ("N+sizeof(A)", "M+sizeof(ConstA)"),
        ("N+sizeof(SignedRow)", "M+sizeof(FloatRow)"),
        ("N+sizeof(LongRow)", "M+sizeof(LongLongRow)"),
        ("N+sizeof(float3)", "M+sizeof(int3)"),
        ("N+sizeof(dim3)", "M+sizeof(uint3)"),
        ("N+sizeof(float3)", "M+12UL"),
    ] {
        let grouped = format!("template<int N> __global__ void read(int(*rows)[{first}]);");
        let adjusted = format!("template<int M> __global__ void read(int rows[][{second}]);");
        for declarations in [
            format!("{grouped}{adjusted}"),
            format!("{adjusted}{grouped}"),
        ] {
            reject(
                &format!("{types}{declarations}__global__ void kernel(){{}}"),
                Some("kernel template overloading is unsupported"),
            );
        }
    }
}

#[test]
fn cuda_kernel_named_layout_extents_preserve_ordinary_fixed_type_queries() {
    validate(
        r#"
        struct Record{float3 point;int label;};
        using Open=float3[][2];
        template<int N>
        __global__ void read(const int (*rows)[sizeof(float3[2])][alignof(Record*)][alignof(Open)],int*out){
            out[0]=rows[0][23][7][3]+N;
        }
        template __global__ void read<2>(const int(*)[24][8][4],int*);
        template<int N>
        __global__ void named_align(int (*rows)[N+alignof(Open)]){rows[0][4]=1;}
        template __global__ void named_align<1>(int(*)[5]);
        template<class T>
        __global__ void pointer_size(int (*rows)[sizeof(T*)]){rows[0][7]=1;}
        template __global__ void pointer_size<Record>(int(*)[8]);
        "#,
    );
}

#[test]
fn cuda_kernel_named_layout_extents_match_explicit_selectors_and_count_rank() {
    let prefix = "using Row=int[2];struct R{float4 aligned;};template<int N=2> __global__ void read(const int(*rows)[N+sizeof(Row)][N+alignof(R)]){}";
    validate(&format!(
        "{prefix}template __global__ void read<>(const int(*)[10][18]);template __global__ void read<1>(const int[][9][17]);"
    ));
    for selector in [
        "read<>(const int(*)[9][18]);",
        "read<2>(const int[][10][17]);",
        "read<2>(int(*)[10][18]);",
    ] {
        reject(
            &format!("{prefix}template __global__ void {selector}"),
            Some("incompatible explicit kernel instantiation signature or arguments"),
        );
    }

    let with_tail = |rank: usize| {
        format!(
            "using Row=int[2];using Tail=int{};template<int N> __global__ void read(Tail(*rows)[N+sizeof(Row)]){{}}template __global__ void read<0>(Tail(*)[8]);",
            "[1]".repeat(rank),
        )
    };
    validate(&with_tail(63));
    reject(&with_tail(64), Some("CUDA array rank limit exceeded"));
}

#[test]
fn cuda_kernel_named_layout_extents_check_complete_types_and_layout_limits() {
    for source in [
        "using Open=float3[][2];template<int N> __global__ void read(int(*rows)[sizeof(Open)+N]){}template __global__ void read<1>(int(*)[25]);",
        "using Open=float3[][2];template<int N> __global__ void read(int(*rows)[N==0?2:sizeof(Open)]){}",
    ] {
        reject(source, Some("sizeof requires a complete object type"));
    }
    reject(
        "using Pair=int[2];template<int N> __global__ void read(int(*rows)[sizeof(Pair)*(N+536870912UL)]){}template __global__ void read<0>(int(*)[8]);",
        Some("array extent must be a positive integral constant expression"),
    );
    reject(
        "using Pair=int[2];template<int N> __global__ void read(int(*rows)[sizeof(Pair)*(N+268435456UL)]){}template __global__ void read<0>(int(*)[8]);",
        Some("array exceeds Naga's type size limit"),
    );
}

#[test]
fn cuda_kernel_named_layout_extents_keep_objects_direct_declarators_and_devices_unsupported() {
    for source in [
        "using Layout=float4;template<int N> __global__ void read(int Layout,int(*rows)[N+sizeof(Layout)]){}template __global__ void read<1>(int,int(*)[5]);",
        "__constant__ float3 Value;template<int N> __global__ void read(int(*rows)[N+sizeof(Value)]){}template __global__ void read<1>(int(*)[13]);",
        "template<int N> __global__ void read(int(*rows)[N+sizeof(float3[2])]){}template __global__ void read<1>(int(*)[25]);",
        "struct Record{float4 point;};template<int N> __global__ void read(int(*rows)[N+alignof(Record*)]){}template __global__ void read<1>(int(*)[9]);",
        "template<int N> __global__ void read(int(*rows)[N+sizeof(Later)]){}using Later=float3[2];template __global__ void read<1>(int(*)[25]);",
        "using Row=float3[2];template<int N> __device__ void read(int(*rows)[N+sizeof(Row)]){}__global__ void kernel(){}",
        "template<class T,int N> __device__ void read(T rows[][N+alignof(dim3)]){}__global__ void kernel(){}",
    ] {
        reject(source, None);
    }
}
