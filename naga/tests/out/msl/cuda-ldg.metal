// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_1[1];
struct type_3 {
    uint inner[2];
};

struct load_valuesInput {
};
kernel void load_values(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1 const& input_1 [[buffer(0)]]
, device type_1& output_1 [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    type_3 input = {};
    type_3 output = {};
    type_3 alias = {};
    type_3 selected = {};
    uint cursor = {};
    type_3 pointer = {};
    uint local = {};
    type_3 local_1 = {};
    uint local_2 = {};
    type_3 local_3 = {};
    uint local_4 = {};
    type_3 local_5 = {};
    uint local_6 = {};
    type_3 local_7 = {};
    uint local_8 = {};
    type_3 local_9 = {};
    uint local_10 = {};
    type_3 local_11 = {};
    uint local_12 = {};
    type_3 local_13 = {};
    uint local_14 = {};
    type_3 local_15 = {};
    type_3 local_16 = {};
    uint local_17 = {};
    type_3 local_18 = {};
    uint local_19 = {};
    type_3 local_20 = {};
    uint local_21 = {};
    type_3 local_22 = {};
    uint local_23 = {};
    input = type_3 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    output = type_3 {};
    output.inner[0] = 3u;
    output.inner[1] = 0u;
    uint lane = threadIdx.x;
    uint base = 4u + (lane * 6u);
    type_3 _e19 = input;
    alias = _e19;
    type_3 _e21 = input;
    selected = _e21;
    uint _e24 = selected.inner[1];
    selected.inner[1] = _e24 + lane;
    cursor = lane;
    type_3 _e28 = input;
    local_1 = _e28;
    uint _e31 = local_1.inner[1];
    local_1.inner[1] = _e31 + lane;
    uint _e35 = local_1.inner[0];
    local_2 = static_cast<uint>(_e35);
    uint _e39 = local_1.inner[1];
    uint _e43 = input_1[static_cast<uint>(_e39)];
    type_3 _e45 = output;
    local_3 = _e45;
    uint _e48 = local_3.inner[1];
    local_3.inner[1] = _e48 + base;
    uint _e52 = local_3.inner[0];
    local_4 = static_cast<uint>(_e52);
    uint _e56 = local_3.inner[1];
    output_1[static_cast<uint>(_e56)] = _e43;
    type_3 _e61 = alias;
    local = uint {};
    pointer = _e61;
    uint _e66 = pointer.inner[1];
    pointer.inner[1] = _e66 + lane;
    type_3 _e70 = pointer;
    local_5 = _e70;
    uint _e73 = local_5.inner[0];
    local_6 = static_cast<uint>(_e73);
    uint _e77 = local_5.inner[1];
    uint _e80 = input_1[static_cast<uint>(_e77)];
    local = _e80;
    uint _e82 = local;
    type_3 _e83 = output;
    local_7 = _e83;
    uint _e89 = local_7.inner[1];
    local_7.inner[1] = _e89 + static_cast<uint>(base + 1u);
    uint _e93 = local_7.inner[0];
    local_8 = static_cast<uint>(_e93);
    uint _e97 = local_7.inner[1];
    output_1[static_cast<uint>(_e97)] = _e82;
    type_3 _e100 = input;
    uint _e101 = cursor;
    cursor = _e101 + static_cast<uint>(1);
    local_9 = _e100;
    uint _e107 = local_9.inner[1];
    local_9.inner[1] = _e107 + _e101;
    uint _e111 = local_9.inner[0];
    local_10 = static_cast<uint>(_e111);
    uint _e115 = local_9.inner[1];
    uint _e118 = input_1[static_cast<uint>(_e115)];
    type_3 _e119 = output;
    local_11 = _e119;
    uint _e125 = local_11.inner[1];
    local_11.inner[1] = _e125 + static_cast<uint>(base + 2u);
    uint _e129 = local_11.inner[0];
    local_12 = static_cast<uint>(_e129);
    uint _e133 = local_11.inner[1];
    output_1[static_cast<uint>(_e133)] = _e118;
    uint _e136 = cursor;
    type_3 _e137 = output;
    local_13 = _e137;
    uint _e143 = local_13.inner[1];
    local_13.inner[1] = _e143 + static_cast<uint>(base + 3u);
    uint _e147 = local_13.inner[0];
    local_14 = static_cast<uint>(_e147);
    uint _e151 = local_13.inner[1];
    output_1[static_cast<uint>(_e151)] = _e136;
    type_3 _e154 = alias;
    uint _e160 = local_15.inner[1];
    local_15.inner[1] = _e160 + static_cast<uint>(3u - lane);
    selected = _e154;
    type_3 _e164 = selected;
    local_16 = _e164;
    uint _e167 = local_16.inner[0];
    local_17 = static_cast<uint>(_e167);
    uint _e171 = local_16.inner[1];
    uint _e174 = input_1[static_cast<uint>(_e171)];
    type_3 _e175 = output;
    local_18 = _e175;
    uint _e181 = local_18.inner[1];
    local_18.inner[1] = _e181 + static_cast<uint>(base + 4u);
    uint _e185 = local_18.inner[0];
    local_19 = static_cast<uint>(_e185);
    uint _e189 = local_18.inner[1];
    output_1[static_cast<uint>(_e189)] = _e174;
    type_3 _e192 = input;
    local_20 = _e192;
    uint _e195 = local_20.inner[1];
    local_20.inner[1] = _e195 + lane;
    uint _e199 = local_20.inner[0];
    local_21 = static_cast<uint>(_e199);
    uint _e203 = local_20.inner[1];
    uint _e206 = input_1[static_cast<uint>(_e203)];
    type_3 _e207 = output;
    local_22 = _e207;
    uint _e213 = local_22.inner[1];
    local_22.inner[1] = _e213 + static_cast<uint>(base + 5u);
    uint _e217 = local_22.inner[0];
    local_23 = static_cast<uint>(_e217);
    uint _e221 = local_22.inner[1];
    output_1[static_cast<uint>(_e221)] = _e206;
}
