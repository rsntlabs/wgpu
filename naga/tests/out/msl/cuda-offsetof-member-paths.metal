// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
};

typedef uint type_2[1];

struct nested_offsetsInput {
};
kernel void nested_offsets(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_2& output [[buffer(0)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(1)]]
) {
    int pair = {};
    uint MiddleStart = {};
    uint LeafStart = {};
    uint First = {};
    uint Pair = {};
    uint Tail = {};
    uint Last = {};
    uint End = {};
    uint LocalPair = {};
    uint LeafPair = {};
    uint Sum = {};
    uint lane = threadIdx.x;
    uint base = 4u + (lane * 12u);
    pair = 7;
    MiddleStart = 16u;
    LeafStart = 32u;
    First = 32u;
    Pair = 40u;
    Tail = 48u;
    Last = 64u;
    End = 80u;
    LocalPair = 56u;
    LeafPair = 8u;
    Sum = 40u;
    uint _e28 = MiddleStart;
    output[base] = _e28;
    uint _e31 = LeafStart;
    output[static_cast<uint>(base + 1u)] = _e31;
    uint _e36 = First;
    output[static_cast<uint>(base + 2u)] = _e36;
    uint _e41 = Pair;
    output[static_cast<uint>(base + 3u)] = _e41;
    uint _e46 = Tail;
    output[static_cast<uint>(base + 4u)] = _e46;
    uint _e51 = Last;
    output[static_cast<uint>(base + 5u)] = _e51;
    uint _e56 = End;
    output[static_cast<uint>(base + 6u)] = _e56;
    uint _e61 = LocalPair;
    output[static_cast<uint>(base + 7u)] = _e61;
    uint _e66 = LeafPair;
    output[static_cast<uint>(base + 8u)] = _e66;
    uint _e71 = Sum;
    output[static_cast<uint>(base + 9u)] = _e71;
    int _e76 = pair;
    output[static_cast<uint>(base + 10u)] = static_cast<uint>(_e76);
    output[static_cast<uint>(base + 11u)] = lane;
}
