// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
};

struct float3_ {
    float x;
    float y;
    float z;
};
typedef float type_1[1];
struct type_2 {
    float3_ inner[8];
};

float3_ shift(
    float3_ value
) {
    float3_ value_1 = {};
    value_1 = value;
    float _e4 = value_1.x;
    value_1.x = _e4 + 1.0;
    float _e9 = value_1.z;
    float _e10 = value_1.y;
    value_1.y = _e9 - _e10;
    float3_ _e12 = value_1;
    return _e12;
}
uint naga_mod(uint lhs, uint rhs) {
    return lhs % metal::select(rhs, 1u, rhs == 0u);
}


struct shared_vectorsInput {
};
kernel void shared_vectors(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, uint __local_invocation_index [[thread_index_in_threadgroup]]
, device type_1& output [[user(fake0)]]
, threadgroup type_2& values
, threadgroup float3_& broadcast
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    if (__local_invocation_index == 0u) {
        values = {};
        broadcast = {};
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    float3_ copied = {};
    int offset = {};
    uint lane = threadIdx.x;
    uint group = blockIdx.x;
    float base = static_cast<float>((group * 16u) + lane);
    values.inner[lane] = float3_ {base + 0.5, -(base) - 1.25, base + 2.5};
    if (lane == 0u) {
        broadcast = float3_ {static_cast<float>(group) + 0.25, static_cast<float>(group) + 0.5, static_cast<float>(group) + 0.75};
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint next = naga_mod(lane + 1u, 8u);
    float3_ _e36 = values.inner[next];
    float3_ _e37 = shift(_e36);
    copied = _e37;
    {
        offset = 1;
        int _e41 = offset;
        float _e43 = copied.x;
        copied.x = _e43 + static_cast<float>(_e41);
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    bool choose_shared = (lane & 1u) != 0u;
    float _e52 = broadcast.x;
    if (choose_shared) {
        float _e55 = values.inner[lane].y;
        values.inner[lane].y = _e55 + _e52;
    } else {
        float _e58 = copied.y;
        copied.y = _e58 + _e52;
    }
    float _e61 = copied.x;
    values.inner[lane].z = _e61;
    uint row = ((group * 8u) + lane) * 9u;
    float _e70 = copied.x;
    output[row] = _e70;
    float _e74 = copied.y;
    output[static_cast<uint>(row + 1u)] = _e74;
    float _e80 = copied.z;
    output[static_cast<uint>(row + 2u)] = _e80;
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    float _e87 = values.inner[next].x;
    output[static_cast<uint>(row + 3u)] = _e87;
    float _e94 = values.inner[next].y;
    output[static_cast<uint>(row + 4u)] = _e94;
    float _e101 = values.inner[next].z;
    output[static_cast<uint>(row + 5u)] = _e101;
    float _e107 = broadcast.x;
    output[static_cast<uint>(row + 6u)] = _e107;
    float _e113 = broadcast.y;
    output[static_cast<uint>(row + 7u)] = _e113;
    float _e119 = broadcast.z;
    output[static_cast<uint>(row + 8u)] = _e119;
}
