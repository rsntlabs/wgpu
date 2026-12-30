// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
};

typedef uint type_1[1];
struct type_2 {
    uint inner[64];
};
uint naga_mod(uint lhs, uint rhs) {
    return lhs % metal::select(rhs, 1u, rhs == 0u);
}


struct barriersInput {
};
kernel void barriers(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, uint __local_invocation_index [[thread_index_in_threadgroup]]
, device type_1& out [[user(fake0)]]
, threadgroup type_2& values
, threadgroup uint& broadcast
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    if (__local_invocation_index == 0u) {
        values = {};
        broadcast = {};
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint lane = threadIdx.x;
    uint base = blockIdx.x * 256u;
    values.inner[lane] = ((blockIdx.x * 2000u) + lane) + 7u;
    out[static_cast<uint>(base + lane)] = (blockIdx.x * 1000u) + lane;
    if (lane == 0u) {
        broadcast = (blockIdx.x * 100u) + 11u;
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint _e33 = values.inner[63u - lane];
    out[static_cast<uint>((base + 64u) + lane)] = _e33;
    uint _e46 = out[static_cast<uint>(base + naga_mod(lane + 1u, 64u))];
    out[static_cast<uint>((base + 128u) + lane)] = _e46;
    uint _e53 = broadcast;
    out[static_cast<uint>((base + 192u) + lane)] = _e53;
}
