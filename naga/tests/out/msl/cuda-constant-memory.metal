// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size3;
    uint size4;
    uint size6;
    uint size7;
};

struct Settings_cuda_record_0_ {
    uint scale;
    uint bias;
};
struct type_1 {
    uint inner[4];
};
typedef uint type_2[1];
struct type_3 {
    uint value;
    char _pad1[12];
};
struct type_5 {
    uint inner[2];
};

uint weighted_unsigned(
    uint input_2,
    uint index_1,
    device uint const& addend,
    device type_1 const& weights,
    device Settings_cuda_record_0_ const& settings
) {
    uint index_2 = {};
    uint local_16 = {};
    uint local_17 = {};
    uint _e4 = settings.scale;
    index_2 = uint {};
    local_16 = uint {};
    local_17 = uint {};
    index_2 = index_1;
    uint _e13 = index_2;
    local_16 = _e13;
    uint _e15 = local_16;
    uint _e18 = weights.inner[_e15];
    local_17 = _e18;
    uint _e20 = local_17;
    uint _e23 = addend;
    return ((input_2 * _e4) + _e20) + _e23;
}
uint naga_mod(uint lhs, uint rhs) {
    return lhs % metal::select(rhs, 1u, rhs == 0u);
}


struct constant_memoryInput {
};
kernel void constant_memory(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device uint const& addend [[buffer(3)]]
, device type_1 const& weights [[buffer(4)]]
, device Settings_cuda_record_0_ const& settings [[buffer(5)]]
, device type_2& output_2 [[buffer(0)]]
, device type_2 const& input_3 [[buffer(1)]]
, constant type_3& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(6)]]
) {
    type_5 output = {};
    type_5 input = {};
    uint local = {};
    uint local_1 = {};
    type_5 value = {};
    type_5 local_2 = {};
    uint local_3 = {};
    type_5 local_4 = {};
    uint local_5 = {};
    output = type_5 {};
    output.inner[0] = 2u;
    output.inner[1] = 0u;
    input = type_5 {};
    input.inner[0] = 3u;
    input.inner[1] = 0u;
    uint count_2 = count.value;
    uint index_3 = (blockIdx.x * 4u) + threadIdx.x;
    if (index_3 < count_2) {
        type_5 _e24 = input;
        local_2 = _e24;
        uint _e27 = local_2.inner[1];
        local_2.inner[1] = _e27 + index_3;
        uint _e31 = local_2.inner[0];
        local_3 = static_cast<uint>(_e31);
        uint _e35 = local_2.inner[1];
        uint _e39 = input_3[static_cast<uint>(_e35)];
        uint _e42 = weighted_unsigned(_e39, naga_mod(index_3, 4u), addend, weights, settings);
        uint _e45 = settings.bias;
        value = type_5 {};
        value.inner[0] = 4u;
        value.inner[1] = 0u;
        local = 31u;
        uint _e55 = local;
        local_1 = 41u;
        uint _e59 = local_1;
        type_5 _e62 = output;
        local_4 = _e62;
        uint _e65 = local_4.inner[1];
        local_4.inner[1] = _e65 + index_3;
        uint _e69 = local_4.inner[0];
        local_5 = static_cast<uint>(_e69);
        uint _e73 = local_4.inner[1];
        output_2[static_cast<uint>(_e73)] = ((_e42 + _e45) + _e55) + _e59;
    }
}


struct constant_referencesInput {
};
kernel void constant_references(
  metal::uint3 blockIdx_1 [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx_1 [[thread_position_in_threadgroup]]
, device uint const& addend [[buffer(3)]]
, device type_1 const& weights [[buffer(4)]]
, device Settings_cuda_record_0_ const& settings [[buffer(5)]]
, device type_2& output_3 [[buffer(0)]]
, device type_2 const& input_4 [[buffer(1)]]
, constant type_3& count_1 [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(6)]]
) {
    type_5 output_1 = {};
    type_5 input_1 = {};
    Settings_cuda_record_0_ current = {};
    type_5 view = {};
    uint local_6 = {};
    uint local_7 = {};
    type_5 values = {};
    uint index = {};
    uint local_8 = {};
    uint local_9 = {};
    type_5 value_1 = {};
    type_5 local_10 = {};
    uint local_11 = {};
    type_5 local_12 = {};
    uint local_13 = {};
    type_5 local_14 = {};
    uint local_15 = {};
    output_1 = type_5 {};
    output_1.inner[0] = 2u;
    output_1.inner[1] = 0u;
    input_1 = type_5 {};
    input_1.inner[0] = 3u;
    input_1.inner[1] = 0u;
    uint count_3 = count_1.value;
    uint index_4 = (blockIdx_1.x * 4u) + threadIdx_1.x;
    if (index_4 >= count_3) {
        return;
    }
    Settings_cuda_record_0_ _e24 = settings;
    current = _e24;
    view = type_5 {};
    view.inner[0] = 4u;
    view.inner[1] = 0u;
    type_5 _e33 = input_1;
    index = uint {};
    local_8 = uint {};
    local_9 = uint {};
    values = type_5 {};
    values.inner[0] = 4u;
    values.inner[1] = 0u;
    index = naga_mod(index_4 + 1u, 4u);
    type_5 _e52 = values;
    uint _e53 = index;
    local_8 = _e53;
    local_10 = _e52;
    uint _e56 = local_8;
    uint _e58 = local_10.inner[1];
    local_10.inner[1] = _e58 + _e56;
    uint _e62 = local_10.inner[0];
    local_11 = static_cast<uint>(_e62);
    uint _e66 = local_10.inner[1];
    uint _e70 = weights.inner[static_cast<uint>(_e66)];
    local_9 = _e70;
    uint _e72 = local_9;
    local_12 = _e33;
    uint _e75 = local_12.inner[1];
    local_12.inner[1] = _e75 + index_4;
    uint _e79 = local_12.inner[0];
    local_13 = static_cast<uint>(_e79);
    uint _e83 = local_12.inner[1];
    uint _e87 = input_4[static_cast<uint>(_e83)];
    uint _e90 = addend;
    uint _e93 = current.scale;
    uint _e96 = current.bias;
    type_5 _e99 = view;
    value_1 = _e99;
    local_6 = 37u;
    uint _e103 = local_6;
    local_7 = 43u;
    uint _e107 = local_7;
    type_5 _e110 = output_1;
    local_14 = _e110;
    uint _e113 = local_14.inner[1];
    local_14.inner[1] = _e113 + index_4;
    uint _e117 = local_14.inner[0];
    local_15 = static_cast<uint>(_e117);
    uint _e121 = local_14.inner[1];
    output_3[static_cast<uint>(_e121)] = (((((_e87 + _e72) + _e90) + _e93) + _e96) + _e103) + _e107;
}
