// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
};

typedef uint type_1[1];

uint later(
    uint value
) {
    return value + 73u;
}

struct preprocessing_conditionsInput {
};
kernel void preprocessing_conditions(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1& out [[user(fake0)]]
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    uint counter = {};
    uint lane = threadIdx.x;
    if (lane >= 2u) {
        return;
    }
    uint start = lane * 24u;
    out[start] = 7u;
    out[static_cast<uint>(start + 1u)] = 11u;
    out[static_cast<uint>(start + 2u)] = 13u;
    out[static_cast<uint>(start + 3u)] = 17u;
    out[static_cast<uint>(start + 4u)] = 19u;
    out[static_cast<uint>(start + 5u)] = 23u;
    out[static_cast<uint>(start + 6u)] = 29u;
    out[static_cast<uint>(start + 7u)] = 31u;
    out[static_cast<uint>(start + 8u)] = 37u;
    out[static_cast<uint>(start + 9u)] = 41u;
    out[static_cast<uint>(start + 10u)] = 43u;
    out[static_cast<uint>(start + 11u)] = 47u;
    out[static_cast<uint>(start + 12u)] = 53u;
    out[static_cast<uint>(start + 13u)] = 59u;
    out[static_cast<uint>(start + 14u)] = 61u;
    out[static_cast<uint>(start + 15u)] = 67u;
    out[static_cast<uint>(start + 16u)] = 71u;
    uint _e89 = later(lane);
    out[static_cast<uint>(start + 17u)] = _e89;
    counter = 0u;
    uint _e96 = counter;
    counter = _e96 + static_cast<uint>(1);
    out[static_cast<uint>(start + 18u)] = _e96;
    uint _e104 = counter;
    out[static_cast<uint>(start + 19u)] = _e104;
    out[static_cast<uint>(start + 20u)] = static_cast<uint>(true);
    out[static_cast<uint>(start + 21u)] = lane;
    out[static_cast<uint>(start + 22u)] = as_type<uint>(-(0.0));
    out[static_cast<uint>(start + 23u)] = 4294967295u;
}
