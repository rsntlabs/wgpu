// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
};

typedef uint type_2[1];

struct record_offsetsInput {
};
kernel void record_offsets(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_2& output [[buffer(0)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(1)]]
) {
    int counter = {};
    uint First = {};
    uint Second = {};
    uint Third = {};
    uint Pair = {};
    uint Triple = {};
    uint Quad = {};
    uint Tail = {};
    uint Items = {};
    uint ArrayTail = {};
    uint LocalSecond = {};
    uint lane = threadIdx.x;
    uint base = 4u + (lane * 12u);
    counter = 7;
    First = 0u;
    Second = 4u;
    Third = 8u;
    Pair = 8u;
    Triple = 16u;
    Quad = 32u;
    Tail = 48u;
    Items = 4u;
    ArrayTail = 16u;
    LocalSecond = 4u;
    uint _e28 = First;
    output[base] = _e28;
    uint _e31 = Second;
    output[static_cast<uint>(base + 1u)] = _e31;
    uint _e36 = Third;
    output[static_cast<uint>(base + 2u)] = _e36;
    uint _e41 = Pair;
    output[static_cast<uint>(base + 3u)] = _e41;
    uint _e46 = Triple;
    output[static_cast<uint>(base + 4u)] = _e46;
    uint _e51 = Quad;
    output[static_cast<uint>(base + 5u)] = _e51;
    uint _e56 = Tail;
    output[static_cast<uint>(base + 6u)] = _e56;
    uint _e61 = Items;
    output[static_cast<uint>(base + 7u)] = _e61;
    uint _e66 = ArrayTail;
    output[static_cast<uint>(base + 8u)] = _e66;
    uint _e71 = LocalSecond;
    output[static_cast<uint>(base + 9u)] = _e71;
    int _e76 = counter;
    output[static_cast<uint>(base + 10u)] = static_cast<uint>(_e76);
    output[static_cast<uint>(base + 11u)] = lane;
}
