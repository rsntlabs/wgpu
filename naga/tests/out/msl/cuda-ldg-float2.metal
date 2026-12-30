// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef metal::float2 type_2[1];
typedef uint type_3[1];
struct type_5 {
    uint inner[2];
};

uint kind(
    metal::float2 value
) {
    metal::float2 value_1 = {};
    value_1 = value;
    return 2u;
}

struct load_pairsInput {
};
kernel void load_pairs(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_2 const& input_1 [[buffer(0)]]
, device type_3& output_1 [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    type_5 input = {};
    type_5 output = {};
    type_5 alias = {};
    uint cursor = {};
    metal::float2 direct = {};
    metal::float2 wrapped = {};
    metal::float2 reversed = {};
    type_5 pointer = {};
    metal::float2 local = {};
    type_5 pointer_1 = {};
    metal::float2 local_1 = {};
    type_5 local_2 = {};
    uint local_3 = {};
    type_5 local_4 = {};
    uint local_5 = {};
    type_5 local_6 = {};
    type_5 local_7 = {};
    uint local_8 = {};
    type_5 local_9 = {};
    uint local_10 = {};
    type_5 local_11 = {};
    uint local_12 = {};
    type_5 local_13 = {};
    uint local_14 = {};
    type_5 local_15 = {};
    uint local_16 = {};
    type_5 local_17 = {};
    uint local_18 = {};
    type_5 local_19 = {};
    uint local_20 = {};
    type_5 local_21 = {};
    uint local_22 = {};
    type_5 local_23 = {};
    uint local_24 = {};
    input = type_5 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    output = type_5 {};
    output.inner[0] = 3u;
    output.inner[1] = 0u;
    uint index = threadIdx.x + (blockIdx.x * 4u);
    if (index >= 32u) {
        return;
    }
    uint base = 4u + (index * 8u);
    type_5 _e26 = input;
    alias = _e26;
    cursor = index;
    type_5 _e29 = input;
    uint _e30 = cursor;
    cursor = _e30 + static_cast<uint>(1);
    local_2 = _e29;
    uint _e36 = local_2.inner[1];
    local_2.inner[1] = _e36 + _e30;
    uint _e40 = local_2.inner[0];
    local_3 = static_cast<uint>(_e40);
    uint _e44 = local_2.inner[1];
    metal::float2 _e48 = input_1[static_cast<uint>(_e44)];
    direct = _e48;
    type_5 _e51 = alias;
    local = metal::float2 {};
    pointer = _e51;
    uint _e56 = pointer.inner[1];
    pointer.inner[1] = _e56 + index;
    type_5 _e60 = pointer;
    local_4 = _e60;
    uint _e63 = local_4.inner[0];
    local_5 = static_cast<uint>(_e63);
    uint _e67 = local_4.inner[1];
    metal::float2 _e70 = input_1[static_cast<uint>(_e67)];
    local = _e70;
    metal::float2 _e72 = local;
    wrapped = _e72;
    type_5 _e74 = input;
    uint _e80 = local_6.inner[1];
    local_6.inner[1] = _e80 + static_cast<uint>(31u - index);
    alias = _e74;
    type_5 _e83 = alias;
    local_1 = metal::float2 {};
    pointer_1 = _e83;
    type_5 _e88 = pointer_1;
    local_7 = _e88;
    uint _e91 = local_7.inner[0];
    local_8 = static_cast<uint>(_e91);
    uint _e95 = local_7.inner[1];
    metal::float2 _e98 = input_1[static_cast<uint>(_e95)];
    local_1 = _e98;
    metal::float2 _e100 = local_1;
    reversed = _e100;
    float _e103 = direct.x;
    type_5 _e106 = output;
    local_9 = _e106;
    uint _e109 = local_9.inner[1];
    local_9.inner[1] = _e109 + base;
    uint _e113 = local_9.inner[0];
    local_10 = static_cast<uint>(_e113);
    uint _e117 = local_9.inner[1];
    output_1[static_cast<uint>(_e117)] = as_type<uint>(_e103);
    float _e122 = direct.y;
    type_5 _e124 = output;
    local_11 = _e124;
    uint _e130 = local_11.inner[1];
    local_11.inner[1] = _e130 + static_cast<uint>(base + 1u);
    uint _e134 = local_11.inner[0];
    local_12 = static_cast<uint>(_e134);
    uint _e138 = local_11.inner[1];
    output_1[static_cast<uint>(_e138)] = as_type<uint>(_e122);
    float _e142 = wrapped.x;
    type_5 _e144 = output;
    local_13 = _e144;
    uint _e150 = local_13.inner[1];
    local_13.inner[1] = _e150 + static_cast<uint>(base + 2u);
    uint _e154 = local_13.inner[0];
    local_14 = static_cast<uint>(_e154);
    uint _e158 = local_13.inner[1];
    output_1[static_cast<uint>(_e158)] = as_type<uint>(_e142);
    float _e162 = wrapped.y;
    type_5 _e164 = output;
    local_15 = _e164;
    uint _e170 = local_15.inner[1];
    local_15.inner[1] = _e170 + static_cast<uint>(base + 3u);
    uint _e174 = local_15.inner[0];
    local_16 = static_cast<uint>(_e174);
    uint _e178 = local_15.inner[1];
    output_1[static_cast<uint>(_e178)] = as_type<uint>(_e162);
    float _e182 = reversed.x;
    type_5 _e184 = output;
    local_17 = _e184;
    uint _e190 = local_17.inner[1];
    local_17.inner[1] = _e190 + static_cast<uint>(base + 4u);
    uint _e194 = local_17.inner[0];
    local_18 = static_cast<uint>(_e194);
    uint _e198 = local_17.inner[1];
    output_1[static_cast<uint>(_e198)] = as_type<uint>(_e182);
    float _e202 = reversed.y;
    type_5 _e204 = output;
    local_19 = _e204;
    uint _e210 = local_19.inner[1];
    local_19.inner[1] = _e210 + static_cast<uint>(base + 5u);
    uint _e214 = local_19.inner[0];
    local_20 = static_cast<uint>(_e214);
    uint _e218 = local_19.inner[1];
    output_1[static_cast<uint>(_e218)] = as_type<uint>(_e202);
    uint _e221 = cursor;
    type_5 _e222 = output;
    local_21 = _e222;
    uint _e228 = local_21.inner[1];
    local_21.inner[1] = _e228 + static_cast<uint>(base + 6u);
    uint _e232 = local_21.inner[0];
    local_22 = static_cast<uint>(_e232);
    uint _e236 = local_21.inner[1];
    output_1[static_cast<uint>(_e236)] = _e221;
    metal::float2 _e239 = direct;
    uint _e240 = kind(_e239);
    type_5 _e241 = output;
    local_23 = _e241;
    uint _e247 = local_23.inner[1];
    local_23.inner[1] = _e247 + static_cast<uint>(base + 7u);
    uint _e251 = local_23.inner[0];
    local_24 = static_cast<uint>(_e251);
    uint _e255 = local_23.inner[1];
    output_1[static_cast<uint>(_e255)] = _e240;
}
