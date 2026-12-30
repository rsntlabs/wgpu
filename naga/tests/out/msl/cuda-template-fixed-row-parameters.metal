// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

struct type_1 {
    int inner[3];
};
struct type_3 {
    int inner[2];
};
typedef type_1 type_4[1];
typedef uint type_5[1];
struct type_6 {
    uint value;
    char _pad1[12];
};
struct type_8 {
    type_3 inner[1];
};
struct type_9 {
    uint inner[2];
};

struct template_fixed_row_parametersInput {
};
kernel void template_fixed_row_parameters(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_4 const& input_1 [[buffer(0)]]
, device type_5& output_1 [[buffer(1)]]
, constant type_6& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_9 input = {};
    type_9 output = {};
    uint cursor = {};
    type_8 pairs = {};
    uint local = {};
    uint local_1 = {};
    type_9 renamed = {};
    uint row = {};
    uint col = {};
    uint local_2 = {};
    uint local_3 = {};
    int local_4 = {};
    type_9 values = {};
    uint row_1 = {};
    uint col_1 = {};
    uint local_5 = {};
    uint local_6 = {};
    int local_7 = {};
    type_9 renamed_1 = {};
    uint row_2 = {};
    uint col_2 = {};
    uint local_8 = {};
    uint local_9 = {};
    int local_10 = {};
    type_9 values_1 = {};
    type_9 values_2 = {};
    type_9 local_11 = {};
    uint local_12 = {};
    type_9 local_13 = {};
    uint local_14 = {};
    type_9 local_15 = {};
    uint local_16 = {};
    type_9 local_17 = {};
    uint local_18 = {};
    type_9 local_19 = {};
    uint local_20 = {};
    type_9 local_21 = {};
    uint local_22 = {};
    type_9 local_23 = {};
    uint local_24 = {};
    type_9 local_25 = {};
    uint local_26 = {};
    type_9 local_27 = {};
    uint local_28 = {};
    input = type_9 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    output = type_9 {};
    output.inner[0] = 3u;
    output.inner[1] = 0u;
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    uint base = 4u + (lane * 8u);
    type_9 _e28 = input;
    row = uint {};
    col = uint {};
    local_2 = uint {};
    local_3 = uint {};
    local_4 = int {};
    renamed = _e28;
    row = lane;
    col = 2u;
    type_9 _e44 = renamed;
    uint _e45 = row;
    local_2 = _e45;
    uint _e47 = col;
    local_3 = _e47;
    local_11 = _e44;
    uint _e50 = local_2;
    uint _e52 = local_11.inner[1];
    local_11.inner[1] = _e52 + _e50;
    uint _e56 = local_11.inner[0];
    local_12 = static_cast<uint>(_e56);
    uint _e60 = local_11.inner[1];
    uint _e64 = local_3;
    int _e66 = input_1[static_cast<uint>(_e60)].inner[_e64];
    local_4 = _e66;
    int _e68 = local_4;
    type_9 _e73 = output;
    local_13 = _e73;
    uint _e76 = local_13.inner[1];
    local_13.inner[1] = _e76 + base;
    uint _e80 = local_13.inner[0];
    local_14 = static_cast<uint>(_e80);
    uint _e84 = local_13.inner[1];
    output_1[static_cast<uint>(_e84)] = static_cast<uint>(as_type<int>(as_type<uint>(_e68) + as_type<uint>(7)));
    type_9 _e88 = input;
    row_1 = uint {};
    col_1 = uint {};
    local_5 = uint {};
    local_6 = uint {};
    local_7 = int {};
    values = _e88;
    row_1 = lane;
    col_1 = 2u;
    type_9 _e104 = values;
    uint _e105 = row_1;
    local_5 = _e105;
    uint _e107 = col_1;
    local_6 = _e107;
    local_15 = _e104;
    uint _e110 = local_5;
    uint _e112 = local_15.inner[1];
    local_15.inner[1] = _e112 + _e110;
    uint _e116 = local_15.inner[0];
    local_16 = static_cast<uint>(_e116);
    uint _e120 = local_15.inner[1];
    uint _e123 = local_6;
    int _e125 = input_1[static_cast<uint>(_e120)].inner[_e123];
    local_7 = _e125;
    int _e127 = local_7;
    type_9 _e131 = output;
    local_17 = _e131;
    uint _e137 = local_17.inner[1];
    local_17.inner[1] = _e137 + static_cast<uint>(base + 1u);
    uint _e141 = local_17.inner[0];
    local_18 = static_cast<uint>(_e141);
    uint _e145 = local_17.inner[1];
    output_1[static_cast<uint>(_e145)] = static_cast<uint>(as_type<int>(as_type<uint>(_e127) + as_type<uint>(11)));
    cursor = lane;
    type_9 _e149 = input;
    uint _e150 = cursor;
    cursor = _e150 + static_cast<uint>(1);
    row_2 = uint {};
    col_2 = uint {};
    local_8 = uint {};
    local_9 = uint {};
    local_10 = int {};
    renamed_1 = _e149;
    row_2 = _e150;
    col_2 = 0u;
    type_9 _e169 = renamed_1;
    uint _e170 = row_2;
    local_8 = _e170;
    uint _e172 = col_2;
    local_9 = _e172;
    local_19 = _e169;
    uint _e175 = local_8;
    uint _e177 = local_19.inner[1];
    local_19.inner[1] = _e177 + _e175;
    uint _e181 = local_19.inner[0];
    local_20 = static_cast<uint>(_e181);
    uint _e185 = local_19.inner[1];
    uint _e188 = local_9;
    int _e190 = input_1[static_cast<uint>(_e185)].inner[_e188];
    local_10 = _e190;
    int _e192 = local_10;
    type_9 _e196 = output;
    local_21 = _e196;
    uint _e202 = local_21.inner[1];
    local_21.inner[1] = _e202 + static_cast<uint>(base + 2u);
    uint _e206 = local_21.inner[0];
    local_22 = static_cast<uint>(_e206);
    uint _e210 = local_21.inner[1];
    output_1[static_cast<uint>(_e210)] = static_cast<uint>(as_type<int>(as_type<uint>(_e192) + as_type<uint>(3)));
    uint _e213 = cursor;
    type_9 _e214 = output;
    local_23 = _e214;
    uint _e220 = local_23.inner[1];
    local_23.inner[1] = _e220 + static_cast<uint>(base + 3u);
    uint _e224 = local_23.inner[0];
    local_24 = static_cast<uint>(_e224);
    uint _e228 = local_23.inner[1];
    output_1[static_cast<uint>(_e228)] = _e213;
    pairs.inner[0].inner[0] = 31;
    pairs.inner[0].inner[1] = 37;
    values_1 = type_9 {};
    values_1.inner[0] = 4u;
    values_1.inner[1] = 0u;
    local = 2u;
    uint _e245 = local;
    type_9 _e246 = output;
    local_25 = _e246;
    uint _e252 = local_25.inner[1];
    local_25.inner[1] = _e252 + static_cast<uint>(base + 4u);
    uint _e256 = local_25.inner[0];
    local_26 = static_cast<uint>(_e256);
    uint _e260 = local_25.inner[1];
    output_1[static_cast<uint>(_e260)] = _e245;
    type_9 _e263 = input;
    values_2 = _e263;
    local_1 = 3u;
    uint _e267 = local_1;
    type_9 _e268 = output;
    local_27 = _e268;
    uint _e274 = local_27.inner[1];
    local_27.inner[1] = _e274 + static_cast<uint>(base + 5u);
    uint _e278 = local_27.inner[0];
    local_28 = static_cast<uint>(_e278);
    uint _e282 = local_27.inner[1];
    output_1[static_cast<uint>(_e282)] = _e267;
}
