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

struct float_separatorsInput {
};
kernel void float_separators(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1& out [[user(fake0)]]
, device type_1 const& input [[user(fake0)]]
, constant type_3& n [[user(fake0)]]
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    uint base = {};
    uint n_1 = n.value;
    uint i = (blockIdx.x * 64u) + threadIdx.x;
    if (i < n_1) {
        base = i * 12u;
        uint _e14 = base;
        out[_e14] = 1024.5;
        uint _e18 = base;
        out[static_cast<uint>(_e18 + 1u)] = 0.125;
        uint _e24 = base;
        out[static_cast<uint>(_e24 + 2u)] = 12.0;
        uint _e30 = base;
        out[static_cast<uint>(_e30 + 3u)] = 25.0;
        uint _e36 = base;
        out[static_cast<uint>(_e36 + 4u)] = 0.5;
        uint _e42 = base;
        out[static_cast<uint>(_e42 + 5u)] = 6.25;
        uint _e50 = base;
        out[static_cast<uint>(_e50 + 6u)] = -(1024.5);
        uint _e55 = base;
        out[static_cast<uint>(_e55 + 7u)] = 0.125;
        uint _e61 = base;
        out[static_cast<uint>(_e61 + 8u)] = 3.1415927;
        uint _e67 = base;
        out[static_cast<uint>(_e67 + 9u)] = 1.0;
        uint _e73 = base;
        out[static_cast<uint>(_e73 + 10u)] = 1.0000002;
        float _e81 = input[i];
        uint _e86 = base;
        out[static_cast<uint>(_e86 + 11u)] = (_e81 * 0.25) + 10.0;
    }
}
