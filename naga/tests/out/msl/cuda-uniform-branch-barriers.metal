// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_1[1];
struct type_2 {
    uint value;
    char _pad1[12];
};
struct type_3 {
    uint inner[4];
};
uint naga_mod(uint lhs, uint rhs) {
    return lhs % metal::select(rhs, 1u, rhs == 0u);
}


struct exchangeInput {
};
kernel void exchange(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, uint __local_invocation_index [[thread_index_in_threadgroup]]
, device type_1 const& input [[user(fake0)]]
, device type_1& output [[user(fake0)]]
, constant type_2& mode [[user(fake0)]]
, threadgroup type_3& values
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    if (__local_invocation_index == 0u) {
        values = {};
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint transformed = {};
    uint mode_1 = mode.value;
    uint lane = threadIdx.x;
    uint base = blockIdx.x * 4u;
    uint _e13 = input[static_cast<uint>(base + lane)];
    values.inner[lane] = _e13;
    if (mode_1 != 0u) {
        metal::threadgroup_barrier(metal::mem_flags::mem_device);
        metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
        uint _e23 = values.inner[naga_mod(lane + 1u, 4u)];
        transformed = _e23 + 10u;
    } else {
        metal::threadgroup_barrier(metal::mem_flags::mem_device);
        metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
        uint _e32 = values.inner[naga_mod(lane + 2u, 4u)];
        transformed = _e32 + 20u;
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint _e37 = transformed;
    values.inner[lane] = _e37;
    switch(naga_mod(blockIdx.x + mode_1, 3u)) {
        case 0u: {
            metal::threadgroup_barrier(metal::mem_flags::mem_device);
            metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
            uint _e44 = values.inner[lane];
            values.inner[lane] = _e44 + 1u;
            break;
        }
        case 1u: {
            metal::threadgroup_barrier(metal::mem_flags::mem_device);
            metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
            uint _e48 = values.inner[lane];
            values.inner[lane] = _e48 * 2u;
            metal::threadgroup_barrier(metal::mem_flags::mem_device);
            metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
            uint _e52 = values.inner[lane];
            values.inner[lane] = _e52 + 3u;
            break;
        }
        default: {
            metal::threadgroup_barrier(metal::mem_flags::mem_device);
            metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
            uint _e56 = values.inner[lane];
            values.inner[lane] = _e56 + 3u;
            break;
        }
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint _e64 = values.inner[naga_mod(lane + 3u, 4u)];
    output[static_cast<uint>(base + lane)] = _e64;
}
