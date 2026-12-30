// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
};

typedef uint type_2[1];

struct indexed_offsetsInput {
};
kernel void indexed_offsets(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_2& output [[buffer(0)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(1)]]
) {
    int cursor = {};
    uint LeafValue = {};
    uint GridFirst = {};
    uint GridLast = {};
    uint Row = {};
    uint LeafObject = {};
    uint Hex = {};
    uint Octal = {};
    uint WideZero = {};
    uint Pair = {};
    uint Quad = {};
    uint Triple = {};
    uint lane = threadIdx.x;
    uint base = 4u + (lane * 12u);
    cursor = 7;
    LeafValue = 32u;
    GridFirst = 40u;
    GridLast = 56u;
    Row = 48u;
    LeafObject = 20u;
    Hex = 32u;
    Octal = 56u;
    WideZero = 8u;
    Pair = 16u;
    Quad = 48u;
    Triple = 76u;
    uint _e30 = LeafValue;
    output[base] = _e30;
    uint _e33 = GridFirst;
    output[static_cast<uint>(base + 1u)] = _e33;
    uint _e38 = GridLast;
    output[static_cast<uint>(base + 2u)] = _e38;
    uint _e43 = Row;
    output[static_cast<uint>(base + 3u)] = _e43;
    uint _e48 = LeafObject;
    output[static_cast<uint>(base + 4u)] = _e48;
    uint _e53 = Hex;
    output[static_cast<uint>(base + 5u)] = _e53;
    uint _e58 = Octal;
    output[static_cast<uint>(base + 6u)] = _e58;
    uint _e63 = WideZero;
    output[static_cast<uint>(base + 7u)] = _e63;
    uint _e68 = Pair;
    output[static_cast<uint>(base + 8u)] = _e68;
    uint _e73 = Quad;
    output[static_cast<uint>(base + 9u)] = _e73;
    uint _e78 = Triple;
    output[static_cast<uint>(base + 10u)] = _e78;
    int _e83 = cursor;
    output[static_cast<uint>(base + 11u)] = static_cast<uint>(_e83) + lane;
}
