use naga::front::cuda::{parse_str, Options};
use naga::valid::Capabilities;

use super::helpers::validate_with_options_and_capabilities;
use super::stdint64_header::call_tags;

fn validate(source: &str) -> naga::Module {
    validate_with_options_and_capabilities(source, &Options::default(), Capabilities::SHADER_INT64)
        .0
}

#[test]
fn cuda_scalar64_braced_assignment_preserves_all_four_source_identities() {
    let module = validate(
        r#"
        #include <cstdint>
        __device__ int kind(long value){return 1;}
        __device__ int kind(unsigned long value){return 2;}
        __device__ int kind(long long value){return 3;}
        __device__ int kind(unsigned long long value){return 4;}
        __global__ void kernel(int*out) {
            long a=0L;unsigned long b=0UL;
            long long c=0LL;unsigned long long d=0ULL;
            out[0]=kind(a={1});out[1]=kind(b={1});
            out[2]=kind(c={1});out[3]=kind(d={1});
            std::int64_t alias=0L;std::uint64_t word=0UL;
            out[4]=kind(alias={c});out[5]=kind(word={d});
            decltype(a) copy=0L;copy={a};out[6]=kind(copy);
            a={};b={};c={};d={};
        }
    "#,
    );
    assert_eq!(
        call_tags(&module, &module.entry_points[0].function.body),
        [1, 2, 3, 4, 1, 2, 1]
    );
}

#[test]
fn cuda_scalar64_braced_assignment_accepts_extrema_and_representable_widening() {
    validate(
        r#"
        __global__ void kernel(unsigned long long*out,int signed_input,unsigned unsigned_input) {
            long a=0L;a={-9223372036854775807L-1L};out[0]=static_cast<unsigned long long>(a);
            a={9223372036854775807L};out[1]=static_cast<unsigned long long>(a);
            unsigned long b=0UL;b={18446744073709551615UL};out[2]=b;
            long long c=0LL;c={-9223372036854775807LL-1LL};out[3]=static_cast<unsigned long long>(c);
            c={9223372036854775807LL};out[4]=static_cast<unsigned long long>(c);
            unsigned long long d=0ULL;d={18446744073709551615ULL};out[5]=d;
            a={signed_input};c={unsigned_input};b={unsigned_input};d={unsigned_input};
            out[6]=static_cast<unsigned long long>(a);out[7]=static_cast<unsigned long long>(c);
            out[8]=b;out[9]=d;
            a={9223372036854775807ULL};c={9223372036854775807UL};
            b={7LL};d={11L};
        }
    "#,
    );
}

#[test]
fn cuda_scalar64_braced_assignment_keeps_eight_byte_storage_and_capability() {
    let module = validate(
        r#"
        __global__ void kernel(long*a,unsigned long*b,long long*c,unsigned long long*d) {
            a[1]={-7};b[1]={11};c[1]={-13};d[1]={17};
        }
    "#,
    );
    for (binding, scalar) in [
        (0, naga::Scalar::I64),
        (1, naga::Scalar::U64),
        (2, naga::Scalar::I64),
        (3, naga::Scalar::U64),
    ] {
        let (_, global) = module
            .global_variables
            .iter()
            .find(|(_, global)| global.binding == Some(naga::ResourceBinding { group: 0, binding }))
            .unwrap();
        let naga::TypeInner::Array {
            base,
            stride: 8,
            size: naga::ArraySize::Dynamic,
        } = module.types[global.ty].inner
        else {
            panic!("expected8byte runtime stride");
        };
        assert_eq!(module.types[base].inner, naga::TypeInner::Scalar(scalar));
    }
    let error =
        naga::valid::Validator::new(naga::valid::ValidationFlags::all(), Capabilities::empty())
            .validate(&module)
            .unwrap_err();
    assert!(format!("{error:?}").contains("SHADER_INT64"), "{error:?}");
}

#[test]
fn cuda_scalar64_braced_assignment_sequences_rhs_and_returns_exact_destination_reference() {
    validate(
        r#"
        __device__ long next(unsigned&counter){return long(++counter)*3L;}
        __global__ void kernel(long*out,unsigned flag) {
            long values[3]={31L,37L,41L};unsigned cursor=0u,counter=0u;
            values[cursor++]={(cursor=1u,next(counter))};
            out[0]=long(cursor);out[1]=long(counter);out[2]=values[0];out[3]=values[1];
            long a=1L,b=2L;long&result=(a=b={7LL});result=11L;
            out[4]=a;out[5]=b;(flag?a:b)={13LL};out[6]=a;out[7]=b;
            (void)(a={next(counter)});out[8]=a;out[9]=long(counter);
            long long c=0LL;long long&wide=(c={a});wide=17LL;out[10]=long(c);
        }
    "#,
    );
}

#[test]
fn cuda_scalar64_braced_assignment_rejects_narrowing_and_invalid_lists() {
    for body in [
        "long a=0L;a={18446744073709551615ULL};",
        "long long a=0LL;a={18446744073709551615UL};",
        "unsigned long a=0UL;a={-1};",
        "unsigned long long a=0ULL;a={signed_input};",
        "long a=0L;a={unsigned_input};",
        "long long a=0LL;a={1.0f};",
        "long a=0L;a={1,2};",
        "long a=0L;a={{1}};",
        "const long a=1L;a={2};",
        "long a=0L;a+={1};",
    ] {
        let source=format!("__global__ void kernel(long long signed_input,unsigned long long unsigned_input){{{body}}}");
        let error = parse_str(&source, &Options::default()).unwrap_err();
        let range = error.span.to_range().unwrap();
        assert!(
            !range.is_empty() && source.get(range).is_some(),
            "{source}: {error}"
        );
    }
}
