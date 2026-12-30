// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
};

struct Pair_cuda_record_0_ {
    uint first;
    uint second;
};
typedef uint type_1[1];
struct type_3 {
    uint inner[3];
};

uint advance(
    uint value
) {
    return value + 3u;
}

struct function_macrosInput {
};
kernel void function_macros(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1& out [[user(fake0)]]
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    Pair_cuda_record_0_ pair = {};
    type_3 values = {};
    metal::uint2 vector = {};
    uint counter = {};
    uint local = {};
    uint declared = {};
    uint lane = threadIdx.x;
    if (lane >= 2u) {
        return;
    }
    uint start = lane * 24u;
    pair.first = 11u;
    pair.second = 13u;
    values.inner[0] = 2u;
    values.inner[1] = 3u;
    values.inner[2] = 5u;
    vector = metal::uint2(17u, 19u);
    counter = 0u;
    out[start] = 7u;
    out[static_cast<uint>(start + 1u)] = 11u;
    out[static_cast<uint>(start + 2u)] = 2u + 3u;
    out[static_cast<uint>(start + 3u)] = (1u + 2u) * 3u;
    out[static_cast<uint>(start + 4u)] = 5u + 6u;
    out[static_cast<uint>(start + 5u)] = 7u + 8u;
    uint _e63 = pair.first;
    out[static_cast<uint>(start + 6u)] = _e63;
    uint _e69 = pair.second;
    out[static_cast<uint>(start + 7u)] = _e69;
    out[static_cast<uint>(start + 8u)] = static_cast<uint>(3);
    uint _e81 = values.inner[lane];
    out[static_cast<uint>(start + 9u)] = _e81;
    uint _e87 = vector.x;
    out[static_cast<uint>(start + 10u)] = _e87;
    uint _e93 = vector.y;
    out[static_cast<uint>(start + 11u)] = _e93;
    uint _e98 = counter;
    counter = _e98 + static_cast<uint>(1);
    uint _e102 = counter;
    counter = _e102 + static_cast<uint>(1);
    out[static_cast<uint>(start + 12u)] = _e102;
    uint _e110 = counter;
    out[static_cast<uint>(start + 13u)] = _e110;
    out[static_cast<uint>(start + 14u)] = 19u;
    uint _e120 = counter;
    out[static_cast<uint>(start + 15u)] = _e120;
    values.inner[0] = 23u;
    uint _e128 = values.inner[0];
    out[static_cast<uint>(start + 16u)] = _e128;
    uint _e135 = values.inner[0];
    out[static_cast<uint>(start + 17u)] = _e135;
    if (lane == 0u) {
        local = 29u;
    } else {
        local = 31u;
    }
    uint _e147 = local;
    out[static_cast<uint>(start + 18u)] = _e147;
    uint _e152 = advance(lane);
    out[static_cast<uint>(start + 19u)] = _e152;
    declared = 37u;
    uint _e159 = declared;
    out[static_cast<uint>(start + 20u)] = _e159;
    out[static_cast<uint>(start + 21u)] = as_type<uint>(-(0.0));
    out[static_cast<uint>(start + 22u)] = 4294967295u;
    out[static_cast<uint>(start + 23u)] = 41u + lane;
}
