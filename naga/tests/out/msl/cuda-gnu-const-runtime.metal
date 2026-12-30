// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef int type_2[1];
typedef uint type_3[1];
struct type_4 {
    uint value;
    char _pad1[12];
};
struct type_6 {
    uint inner[2];
};

int gnu_const_copy_int(
    int value_3
) {
    return value_3;
}

struct gnu_const_runtimeInput {
};
kernel void gnu_const_runtime(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_2 const& input_1 [[buffer(0)]]
, device type_3& output_1 [[buffer(1)]]
, constant type_4& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_6 input = {};
    type_6 output = {};
    int value = {};
    type_6 fixed = {};
    type_6 alias = {};
    uint local = {};
    uint local_1 = {};
    type_6 value_1 = {};
    uint local_2 = {};
    int local_3 = {};
    type_6 value_2 = {};
    uint local_4 = {};
    int local_5 = {};
    type_6 local_6 = {};
    uint local_7 = {};
    type_6 local_8 = {};
    uint local_9 = {};
    type_6 local_10 = {};
    uint local_11 = {};
    type_6 local_12 = {};
    uint local_13 = {};
    type_6 local_14 = {};
    uint local_15 = {};
    type_6 local_16 = {};
    uint local_17 = {};
    uint local_18 = {};
    type_6 local_19 = {};
    uint local_20 = {};
    type_6 local_21 = {};
    uint local_22 = {};
    type_6 local_23 = {};
    uint local_24 = {};
    type_6 local_25 = {};
    uint local_26 = {};
    input = type_6 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    output = type_6 {};
    output.inner[0] = 3u;
    output.inner[1] = 0u;
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    type_6 _e24 = input;
    local_6 = _e24;
    uint _e27 = local_6.inner[1];
    local_6.inner[1] = _e27 + lane;
    uint _e31 = local_6.inner[0];
    local_7 = static_cast<uint>(_e31);
    uint _e35 = local_6.inner[1];
    int frozen = input_1[static_cast<uint>(_e35)];
    value = frozen;
    fixed = type_6 {};
    fixed.inner[0] = 4u;
    fixed.inner[1] = 0u;
    type_6 _e47 = input;
    alias = _e47;
    uint _e50 = alias.inner[1];
    alias.inner[1] = _e50 + lane;
    uint base = 4u + (lane * 12u);
    type_6 _e58 = alias;
    local_2 = uint {};
    local_3 = int {};
    value_1 = _e58;
    type_6 _e65 = value_1;
    local_2 = static_cast<uint>(0);
    local_8 = _e65;
    uint _e70 = local_2;
    uint _e72 = local_8.inner[1];
    local_8.inner[1] = _e72 + _e70;
    uint _e76 = local_8.inner[0];
    local_9 = static_cast<uint>(_e76);
    uint _e80 = local_8.inner[1];
    int _e83 = input_1[static_cast<uint>(_e80)];
    local_3 = _e83;
    int _e85 = local_3;
    type_6 _e88 = output;
    local_10 = _e88;
    uint _e91 = local_10.inner[1];
    local_10.inner[1] = _e91 + base;
    uint _e95 = local_10.inner[0];
    local_11 = static_cast<uint>(_e95);
    uint _e99 = local_10.inner[1];
    output_1[static_cast<uint>(_e99)] = static_cast<uint>(_e85);
    local = 1u;
    uint _e105 = local;
    type_6 _e106 = output;
    local_12 = _e106;
    uint _e112 = local_12.inner[1];
    local_12.inner[1] = _e112 + static_cast<uint>(base + 1u);
    uint _e116 = local_12.inner[0];
    local_13 = static_cast<uint>(_e116);
    uint _e120 = local_12.inner[1];
    output_1[static_cast<uint>(_e120)] = _e105;
    local_1 = 2u;
    uint _e125 = local_1;
    type_6 _e126 = output;
    local_14 = _e126;
    uint _e132 = local_14.inner[1];
    local_14.inner[1] = _e132 + static_cast<uint>(base + 2u);
    uint _e136 = local_14.inner[0];
    local_15 = static_cast<uint>(_e136);
    uint _e140 = local_14.inner[1];
    output_1[static_cast<uint>(_e140)] = _e125;
    type_6 _e144 = fixed;
    local_16 = _e144;
    uint _e147 = local_16.inner[0];
    local_17 = static_cast<uint>(_e147);
    uint _e151 = local_16.inner[1];
    local_18 = static_cast<uint>(_e151);
    int _e154 = value;
    value = as_type<int>(as_type<uint>(_e154) + as_type<uint>(1));
    int _e157 = value;
    type_6 _e159 = output;
    local_19 = _e159;
    uint _e165 = local_19.inner[1];
    local_19.inner[1] = _e165 + static_cast<uint>(base + 3u);
    uint _e169 = local_19.inner[0];
    local_20 = static_cast<uint>(_e169);
    uint _e173 = local_19.inner[1];
    output_1[static_cast<uint>(_e173)] = static_cast<uint>(_e157);
    int _e176 = gnu_const_copy_int(frozen);
    type_6 _e178 = output;
    local_21 = _e178;
    uint _e184 = local_21.inner[1];
    local_21.inner[1] = _e184 + static_cast<uint>(base + 4u);
    uint _e188 = local_21.inner[0];
    local_22 = static_cast<uint>(_e188);
    uint _e192 = local_21.inner[1];
    output_1[static_cast<uint>(_e192)] = static_cast<uint>(_e176);
    type_6 _e195 = input;
    local_4 = uint {};
    local_5 = int {};
    value_2 = _e195;
    uint _e202 = value_2.inner[1];
    value_2.inner[1] = _e202 + lane;
    type_6 _e206 = value_2;
    local_4 = static_cast<uint>(0);
    local_23 = _e206;
    uint _e211 = local_4;
    uint _e213 = local_23.inner[1];
    local_23.inner[1] = _e213 + _e211;
    uint _e217 = local_23.inner[0];
    local_24 = static_cast<uint>(_e217);
    uint _e221 = local_23.inner[1];
    int _e224 = input_1[static_cast<uint>(_e221)];
    local_5 = _e224;
    int _e226 = local_5;
    type_6 _e228 = output;
    local_25 = _e228;
    uint _e234 = local_25.inner[1];
    local_25.inner[1] = _e234 + static_cast<uint>(base + 5u);
    uint _e238 = local_25.inner[0];
    local_26 = static_cast<uint>(_e238);
    uint _e242 = local_25.inner[1];
    output_1[static_cast<uint>(_e242)] = static_cast<uint>(_e226);
}
