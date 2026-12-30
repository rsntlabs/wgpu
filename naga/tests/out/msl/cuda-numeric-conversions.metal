// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef float type_1[1];
struct type_3 {
    uint value;
    char _pad1[12];
};

struct convertInput {
};
kernel void convert(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1 const& input [[user(fake0)]]
, device type_1& output [[user(fake0)]]
, constant type_3& n [[user(fake0)]]
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    float offset = {};
    uint n_1 = n.value;
    int i = static_cast<int>((blockIdx.x * 1u) + threadIdx.x);
    if (static_cast<uint>(i) < n_1) {
        offset = static_cast<float>(i);
        float _e18 = input[static_cast<uint>(i)];
        float _e19 = offset;
        output[static_cast<uint>(i)] = _e18 + _e19;
    }
}
