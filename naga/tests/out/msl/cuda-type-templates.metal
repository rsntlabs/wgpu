// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
    uint size3;
    uint size4;
};

typedef uint type_2[1];
struct type_3 {
    uint value;
    char _pad1[12];
};
typedef float type_5[1];

uint copied_unsigned(
    uint value
) {
    return value;
}

float copied_float(
    float value_1
) {
    return value_1;
}

struct copy_typed_unsignedInput {
};
kernel void copy_typed_unsigned(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_2& output [[user(fake0)]]
, device type_2 const& input [[user(fake0)]]
, constant type_3& count [[user(fake0)]]
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    uint count_2 = count.value;
    uint index = (blockIdx.x * 4u) + threadIdx.x;
    if (index < count_2) {
        uint _e13 = input[index];
        uint _e14 = copied_unsigned(_e13);
        output[index] = _e14;
    }
}


struct copy_typed_floatInput {
};
kernel void copy_typed_float(
  metal::uint3 blockIdx_1 [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx_1 [[thread_position_in_threadgroup]]
, device type_5& output_1 [[user(fake0)]]
, device type_5 const& input_1 [[user(fake0)]]
, constant type_3& count_1 [[user(fake0)]]
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    uint count_3 = count_1.value;
    uint index_1 = (blockIdx_1.x * 4u) + threadIdx_1.x;
    if (index_1 < count_3) {
        float _e13 = input_1[index_1];
        float _e14 = copied_float(_e13);
        output_1[index_1] = _e14;
    }
}
