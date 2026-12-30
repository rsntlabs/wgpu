// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size2;
    uint size3;
    uint size5;
    uint size6;
};

typedef uint type_2[1];
struct type_3 {
    uint value;
    char _pad1[12];
};
struct type_4 {
    uint inner[2];
};

uint shifted_7u(
    uint value
) {
    return (value * 3u) + 7u;
}

struct boundedInput {
};
kernel void bounded(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_2& output_4 [[user(fake0)]]
, device type_2 const& input_4 [[user(fake0)]]
, constant type_3& count_2 [[user(fake0)]]
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    metal::uint3 threadIdx_2 = {};
    metal::uint3 blockIdx_2 = {};
    type_4 output = {};
    type_4 input = {};
    type_4 output_1 = {};
    type_4 input_1 = {};
    uint count = {};
    uint block_size = {};
    uint local_index = {};
    uint index = {};
    uint offset = {};
    uint local = {};
    uint local_1 = {};
    uint local_2 = {};
    uint local_3 = {};
    uint local_4 = {};
    uint local_5 = {};
    type_4 local_6 = {};
    uint local_7 = {};
    type_4 local_8 = {};
    uint local_9 = {};
    type_4 local_10 = {};
    uint local_11 = {};
    type_4 local_12 = {};
    uint local_13 = {};
    type_4 local_14 = {};
    uint local_15 = {};
    output = type_4 {};
    output.inner[0] = 2u;
    output.inner[1] = 0u;
    input = type_4 {};
    input.inner[0] = 3u;
    input.inner[1] = 0u;
    uint count_4 = count_2.value;
    threadIdx_2 = threadIdx;
    blockIdx_2 = blockIdx;
    type_4 _e20 = output;
    type_4 _e22 = input;
    count = uint {};
    block_size = uint {};
    local_index = uint {};
    index = uint {};
    offset = uint {};
    local = uint {};
    local_1 = uint {};
    local_2 = uint {};
    local_3 = uint {};
    local_4 = uint {};
    local_5 = uint {};
    output_1 = _e20;
    input_1 = _e22;
    count = count_4;
    block_size = (2u * 3u) * 2u;
    metal::uint3 _e55 = threadIdx_2;
    metal::uint3 _e58 = threadIdx_2;
    metal::uint3 _e61 = threadIdx_2;
    local_index = _e55.x + (2u * (_e58.y + (3u * _e61.z)));
    metal::uint3 _e71 = blockIdx_2;
    uint _e73 = block_size;
    uint _e75 = local_index;
    index = (_e71.x * _e73) + _e75;
    uint _e78 = index;
    uint _e79 = count;
    if (_e78 < _e79) {
        uint _e81 = index;
        offset = _e81 * 4u;
        type_4 _e86 = input_1;
        uint _e87 = index;
        local_1 = _e87;
        local_6 = _e86;
        uint _e90 = local_1;
        uint _e92 = local_6.inner[1];
        local_6.inner[1] = _e92 + _e90;
        uint _e96 = local_6.inner[0];
        local_7 = static_cast<uint>(_e96);
        uint _e100 = local_6.inner[1];
        uint _e104 = input_4[static_cast<uint>(_e100)];
        local_5 = _e104;
        uint _e106 = local_5;
        uint _e107 = shifted_7u(_e106);
        type_4 _e109 = output_1;
        uint _e110 = offset;
        local = _e110;
        local_8 = _e109;
        uint _e113 = local;
        uint _e115 = local_8.inner[1];
        local_8.inner[1] = _e115 + _e113;
        uint _e119 = local_8.inner[0];
        local_9 = static_cast<uint>(_e119);
        uint _e123 = local_8.inner[1];
        output_4[static_cast<uint>(_e123)] = _e107;
        uint _e127 = block_size;
        type_4 _e128 = output_1;
        uint _e129 = offset;
        local_2 = static_cast<uint>(_e129 + 1u);
        local_10 = _e128;
        uint _e135 = local_2;
        uint _e137 = local_10.inner[1];
        local_10.inner[1] = _e137 + _e135;
        uint _e141 = local_10.inner[0];
        local_11 = static_cast<uint>(_e141);
        uint _e145 = local_10.inner[1];
        output_4[static_cast<uint>(_e145)] = _e127;
        uint _e148 = local_index;
        type_4 _e149 = output_1;
        uint _e150 = offset;
        local_3 = static_cast<uint>(_e150 + 2u);
        local_12 = _e149;
        uint _e156 = local_3;
        uint _e158 = local_12.inner[1];
        local_12.inner[1] = _e158 + _e156;
        uint _e162 = local_12.inner[0];
        local_13 = static_cast<uint>(_e162);
        uint _e166 = local_12.inner[1];
        output_4[static_cast<uint>(_e166)] = _e148;
        metal::uint3 _e170 = blockIdx_2;
        type_4 _e172 = output_1;
        uint _e173 = offset;
        local_4 = static_cast<uint>(_e173 + 3u);
        local_14 = _e172;
        uint _e179 = local_4;
        uint _e181 = local_14.inner[1];
        local_14.inner[1] = _e181 + _e179;
        uint _e185 = local_14.inner[0];
        local_15 = static_cast<uint>(_e185);
        uint _e189 = local_14.inner[1];
        output_4[static_cast<uint>(_e189)] = _e170.x;
    }
}


struct bounded_template_12uInput {
};
kernel void bounded_template_12u(
  metal::uint3 threadIdx_1 [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx_1 [[threadgroup_position_in_grid]]
, device type_2& output_5 [[user(fake0)]]
, device type_2 const& input_5 [[user(fake0)]]
, constant type_3& count_3 [[user(fake0)]]
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    metal::uint3 threadIdx_2 = {};
    metal::uint3 blockIdx_2 = {};
    type_4 output_2 = {};
    type_4 input_2 = {};
    type_4 output_3 = {};
    type_4 input_3 = {};
    uint count_1 = {};
    uint block_size_1 = {};
    uint local_index_1 = {};
    uint index_1 = {};
    uint offset_1 = {};
    uint local_16 = {};
    uint local_17 = {};
    uint local_18 = {};
    uint local_19 = {};
    uint local_20 = {};
    uint local_21 = {};
    type_4 local_22 = {};
    uint local_23 = {};
    type_4 local_24 = {};
    uint local_25 = {};
    type_4 local_26 = {};
    uint local_27 = {};
    type_4 local_28 = {};
    uint local_29 = {};
    type_4 local_30 = {};
    uint local_31 = {};
    output_2 = type_4 {};
    output_2.inner[0] = 2u;
    output_2.inner[1] = 0u;
    input_2 = type_4 {};
    input_2.inner[0] = 3u;
    input_2.inner[1] = 0u;
    uint count_5 = count_3.value;
    threadIdx_2 = threadIdx_1;
    blockIdx_2 = blockIdx_1;
    type_4 _e20 = output_2;
    type_4 _e22 = input_2;
    count_1 = uint {};
    block_size_1 = uint {};
    local_index_1 = uint {};
    index_1 = uint {};
    offset_1 = uint {};
    local_16 = uint {};
    local_17 = uint {};
    local_18 = uint {};
    local_19 = uint {};
    local_20 = uint {};
    local_21 = uint {};
    output_3 = _e20;
    input_3 = _e22;
    count_1 = count_5;
    block_size_1 = (2u * 3u) * 2u;
    metal::uint3 _e55 = threadIdx_2;
    metal::uint3 _e58 = threadIdx_2;
    metal::uint3 _e61 = threadIdx_2;
    local_index_1 = _e55.x + (2u * (_e58.y + (3u * _e61.z)));
    metal::uint3 _e71 = blockIdx_2;
    uint _e73 = block_size_1;
    uint _e75 = local_index_1;
    index_1 = (_e71.x * _e73) + _e75;
    uint _e78 = index_1;
    uint _e79 = count_1;
    if (_e78 < _e79) {
        uint _e81 = index_1;
        offset_1 = _e81 * 4u;
        type_4 _e86 = input_3;
        uint _e87 = index_1;
        local_17 = _e87;
        local_22 = _e86;
        uint _e90 = local_17;
        uint _e92 = local_22.inner[1];
        local_22.inner[1] = _e92 + _e90;
        uint _e96 = local_22.inner[0];
        local_23 = static_cast<uint>(_e96);
        uint _e100 = local_22.inner[1];
        uint _e104 = input_5[static_cast<uint>(_e100)];
        local_21 = _e104;
        uint _e106 = local_21;
        uint _e107 = shifted_7u(_e106);
        type_4 _e109 = output_3;
        uint _e110 = offset_1;
        local_16 = _e110;
        local_24 = _e109;
        uint _e113 = local_16;
        uint _e115 = local_24.inner[1];
        local_24.inner[1] = _e115 + _e113;
        uint _e119 = local_24.inner[0];
        local_25 = static_cast<uint>(_e119);
        uint _e123 = local_24.inner[1];
        output_5[static_cast<uint>(_e123)] = _e107;
        uint _e127 = block_size_1;
        type_4 _e128 = output_3;
        uint _e129 = offset_1;
        local_18 = static_cast<uint>(_e129 + 1u);
        local_26 = _e128;
        uint _e135 = local_18;
        uint _e137 = local_26.inner[1];
        local_26.inner[1] = _e137 + _e135;
        uint _e141 = local_26.inner[0];
        local_27 = static_cast<uint>(_e141);
        uint _e145 = local_26.inner[1];
        output_5[static_cast<uint>(_e145)] = _e127;
        uint _e148 = local_index_1;
        type_4 _e149 = output_3;
        uint _e150 = offset_1;
        local_19 = static_cast<uint>(_e150 + 2u);
        local_28 = _e149;
        uint _e156 = local_19;
        uint _e158 = local_28.inner[1];
        local_28.inner[1] = _e158 + _e156;
        uint _e162 = local_28.inner[0];
        local_29 = static_cast<uint>(_e162);
        uint _e166 = local_28.inner[1];
        output_5[static_cast<uint>(_e166)] = _e148;
        metal::uint3 _e170 = blockIdx_2;
        type_4 _e172 = output_3;
        uint _e173 = offset_1;
        local_20 = static_cast<uint>(_e173 + 3u);
        local_30 = _e172;
        uint _e179 = local_20;
        uint _e181 = local_30.inner[1];
        local_30.inner[1] = _e181 + _e179;
        uint _e185 = local_30.inner[0];
        local_31 = static_cast<uint>(_e185);
        uint _e189 = local_30.inner[1];
        output_5[static_cast<uint>(_e189)] = _e170.x;
    }
}
