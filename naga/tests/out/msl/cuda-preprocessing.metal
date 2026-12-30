// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
};

struct Packet_cuda_record_0_ {
    uint first;
    uint second;
};
typedef uint type_1[1];
struct type_3 {
    uint inner[3];
};

uint later(
    uint value
) {
    return value + 5u;
}

struct preprocessingInput {
};
kernel void preprocessing(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1& out [[user(fake0)]]
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    uint local = {};
    Packet_cuda_record_0_ original = {};
    Packet_cuda_record_0_ copied = {};
    uint SELF = {};
    uint LEFT = {};
    uint RIGHT = {};
    uint counter = {};
    Packet_cuda_record_0_ ordered = {};
    type_3 values = {};
    uint index = {};
    uint lane = threadIdx.x;
    if (lane >= 2u) {
        return;
    }
    uint start = lane * 24u;
    out[static_cast<uint>(start + 0u)] = 7u;
    out[static_cast<uint>(start + 1u)] = 11u;
    out[static_cast<uint>(start + 2u)] = 22u;
    out[static_cast<uint>(start + 3u)] = 2u + (3u * 4u);
    out[static_cast<uint>(start + 4u)] = 2u + 3u;
    local = 2u;
    uint _e40 = local;
    out[static_cast<uint>(start + 5u)] = 3u << _e40;
    uint _e47 = later(lane);
    out[static_cast<uint>(start + 6u)] = _e47;
    original.first = lane + 1u;
    original.second = lane + 2u;
    Packet_cuda_record_0_ _e59 = original;
    copied = _e59;
    uint _e62 = copied.first;
    out[static_cast<uint>(start + 7u)] = _e62;
    uint _e68 = copied.second;
    out[static_cast<uint>(start + 8u)] = _e68;
    SELF = 17u;
    LEFT = 19u;
    RIGHT = 23u;
    uint _e79 = SELF;
    out[static_cast<uint>(start + 9u)] = _e79;
    uint _e84 = LEFT;
    out[static_cast<uint>(start + 10u)] = _e84;
    uint _e89 = RIGHT;
    out[static_cast<uint>(start + 11u)] = _e89;
    counter = 0u;
    uint _e96 = counter;
    counter = _e96 + static_cast<uint>(1);
    uint _e100 = counter;
    ordered.first = _e100;
    uint _e104 = counter;
    counter = _e104 + static_cast<uint>(1);
    uint _e108 = counter;
    ordered.second = _e108;
    uint _e110 = ordered.first;
    out[static_cast<uint>(start + 12u)] = _e110;
    uint _e116 = ordered.second;
    out[static_cast<uint>(start + 13u)] = _e116;
    uint _e121 = counter;
    out[static_cast<uint>(start + 14u)] = _e121;
    out[static_cast<uint>(start + 15u)] = 31u;
    values.inner[0] = 2u;
    values.inner[1] = 4u;
    values.inner[2] = 6u;
    uint _e139 = values.inner[lane];
    out[static_cast<uint>(start + 16u)] = _e139;
    index = 0u;
    uint _e146 = index;
    index = _e146 + static_cast<uint>(1);
    uint _e151 = values.inner[_e146];
    out[static_cast<uint>(start + 17u)] = _e151;
    uint _e156 = index;
    out[static_cast<uint>(start + 18u)] = _e156;
    out[static_cast<uint>(start + 19u)] = static_cast<uint>(true);
    out[static_cast<uint>(start + 20u)] = 61u;
    out[static_cast<uint>(start + 21u)] = lane;
    out[static_cast<uint>(start + 22u)] = as_type<uint>(-(0.0));
    out[static_cast<uint>(start + 23u)] = 4294967295u;
}
