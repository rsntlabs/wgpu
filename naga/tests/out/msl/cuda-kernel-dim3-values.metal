// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
};

struct dim3_ {
    uint x;
    uint y;
    uint z;
};
struct uint3_ {
    uint x;
    uint y;
    uint z;
};
typedef uint type_1[1];
struct type_2 {
    dim3_ value;
    char _pad1[4];
};

uint kind(
    dim3_ param
) {
    return 11u;
}

uint kind_1(
    uint3_ param_1
) {
    return 22u;
}

struct dim3_valuesInput {
};
kernel void dim3_values(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_1& output [[buffer(0)]]
, constant type_2& shape_1 [[buffer(1)]]
, constant type_2& fixed_1 [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    dim3_ shape = {};
    dim3_ fixed = {};
    dim3_ original = {};
    uint3_ packed = {};
    dim3_ restored = {};
    dim3_ local = {};
    dim3_ partial = {};
    uint lane = {};
    dim3_ _e4 = shape_1.value;
    shape = _e4;
    dim3_ _e8 = fixed_1.value;
    fixed = _e8;
    uint lane_1 = threadIdx.x + (blockIdx.x * 4u);
    if (lane_1 >= 4u) {
        return;
    }
    uint base = 4u + (lane_1 * 14u);
    dim3_ _e21 = shape;
    original = _e21;
    dim3_ _e23 = original;
    packed = uint3_ {_e23.x, _e23.y, _e23.z};
    uint3_ _e29 = packed;
    restored = dim3_ {_e29.x, _e29.y, _e29.z};
    lane = uint {};
    lane = lane_1;
    uint _e38 = lane;
    uint _e40 = shape.x;
    shape.x = _e40 + _e38;
    uint _e44 = shape.y;
    shape.y = _e44 + 2u;
    uint _e49 = shape.x;
    uint _e51 = shape.y;
    shape = dim3_ {_e49, _e51, 1u};
    local = dim3_ {1u, 1u, 1u};
    partial = dim3_ {2u, 1u, 1u};
    uint _e65 = original.x;
    output[base] = _e65;
    uint _e69 = original.y;
    output[static_cast<uint>(base + 1u)] = _e69;
    uint _e75 = original.z;
    output[static_cast<uint>(base + 2u)] = _e75;
    uint _e81 = shape.x;
    output[static_cast<uint>(base + 3u)] = _e81;
    uint _e87 = shape.y;
    output[static_cast<uint>(base + 4u)] = _e87;
    uint _e93 = shape.z;
    output[static_cast<uint>(base + 5u)] = _e93;
    uint _e100 = local.x;
    uint _e101 = local.y;
    uint _e104 = local.z;
    output[static_cast<uint>(base + 6u)] = (_e100 + _e101) + _e104;
    uint _e111 = fixed.x;
    output[static_cast<uint>(base + 7u)] = _e111;
    uint _e117 = fixed.y;
    output[static_cast<uint>(base + 8u)] = _e117;
    uint _e123 = fixed.z;
    output[static_cast<uint>(base + 9u)] = _e123;
    dim3_ _e128 = shape;
    uint _e129 = kind(_e128);
    uint3_ _e130 = packed;
    uint _e131 = kind_1(_e130);
    output[static_cast<uint>(base + 10u)] = _e129 + _e131;
    uint _e139 = restored.x;
    uint _e140 = restored.y;
    uint _e143 = restored.z;
    output[static_cast<uint>(base + 11u)] = (_e139 ^ _e140) ^ _e143;
    output[static_cast<uint>(base + 12u)] = 4u;
    uint _e156 = partial.y;
    uint _e157 = partial.z;
    output[static_cast<uint>(base + 13u)] = _e156 + _e157;
}
