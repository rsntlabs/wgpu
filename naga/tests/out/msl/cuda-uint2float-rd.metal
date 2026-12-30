// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_1[1];
struct type_2 {
    uint value;
    char _pad1[12];
};

uint forward(
    uint value
) {
    return value;
}
int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}

uint naga_f2u32(float value) {
    return static_cast<uint>(metal::clamp(value, 0.0, 4294967000.0));
}


struct convert_valuesInput {
};
kernel void convert_values(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_1 const& input [[buffer(0)]]
, device type_1& output [[buffer(1)]]
, constant type_2& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    uint counter = {};
    uint local = {};
    uint count_1 = count.value;
    uint index = threadIdx.x + (blockIdx.x * 4u);
    if (index >= count_1) {
        return;
    }
    uint base = 4u + (index * 10u);
    uint value_1 = input[index];
    counter = 0u;
    uint _e24 = 31u - metal::clz(value_1 | 1u);
    uint _e26 = metal::min(_e24, 23u);
    output[base] = as_type<uint>(as_type<float>((value_1 != 0u) ? (((_e24 + 127u) << 23u) | (((value_1 << (23u - _e26)) >> (_e24 - _e26)) & 8388607u)) : 0u));
    uint _e44 = forward(value_1);
    uint _e49 = 31u - metal::clz(_e44 | 1u);
    uint _e51 = metal::min(_e49, 23u);
    output[static_cast<uint>(base + 1u)] = as_type<uint>(as_type<float>((_e44 != 0u) ? (((_e49 + 127u) << 23u) | (((_e44 << (23u - _e51)) >> (_e49 - _e51)) & 8388607u)) : 0u));
    uint _e71 = counter;
    counter = _e71 + static_cast<uint>(1);
    uint _e79 = 31u - metal::clz(value_1 | 1u);
    uint _e81 = metal::min(_e79, 23u);
    output[static_cast<uint>(base + 2u)] = as_type<uint>(as_type<float>((value_1 != 0u) ? (((_e79 + 127u) << 23u) | (((value_1 << (23u - _e81)) >> (_e79 - _e81)) & 8388607u)) : 0u));
    uint _e101 = counter;
    output[static_cast<uint>(base + 3u)] = _e101;
    if ((index & 1u) != 0u) {
        uint _e110 = counter;
        counter = _e110 + static_cast<uint>(1);
        uint _e118 = 31u - metal::clz(value_1 | 1u);
        uint _e120 = metal::min(_e118, 23u);
        local = as_type<uint>(as_type<float>((value_1 != 0u) ? (((_e118 + 127u) << 23u) | (((value_1 << (23u - _e120)) >> (_e118 - _e120)) & 8388607u)) : 0u));
    } else {
        uint _e137 = counter;
        counter = _e137 + static_cast<uint>(1);
        uint _e145 = 31u - metal::clz(value_1 | 1u);
        uint _e147 = metal::min(_e145, 23u);
        local = as_type<uint>(as_type<float>((value_1 != 0u) ? (((_e145 + 127u) << 23u) | (((value_1 << (23u - _e147)) >> (_e145 - _e147)) & 8388607u)) : 0u));
    }
    uint _e165 = local;
    output[static_cast<uint>(base + 4u)] = _e165;
    uint _e170 = counter;
    output[static_cast<uint>(base + 5u)] = _e170;
    uint _e177 = static_cast<uint>(naga_neg(1));
    uint _e182 = 31u - metal::clz(_e177 | 1u);
    uint _e184 = metal::min(_e182, 23u);
    output[static_cast<uint>(base + 6u)] = as_type<uint>(as_type<float>((_e177 != 0u) ? (((_e182 + 127u) << 23u) | (((_e177 << (23u - _e184)) >> (_e182 - _e184)) & 8388607u)) : 0u));
    uint _e205 = naga_f2u32(3.5);
    uint _e210 = 31u - metal::clz(_e205 | 1u);
    uint _e212 = metal::min(_e210, 23u);
    output[static_cast<uint>(base + 7u)] = as_type<uint>(as_type<float>((_e205 != 0u) ? (((_e210 + 127u) << 23u) | (((_e205 << (23u - _e212)) >> (_e210 - _e212)) & 8388607u)) : 0u));
    uint _e236 = 31u - metal::clz(value_1 | 1u);
    uint _e238 = metal::min(_e236, 23u);
    uint _e240 = _e236 - _e238;
    output[static_cast<uint>(base + 8u)] = as_type<uint>(as_type<float>((value_1 != 0u) ? ((((_e236 + 127u) << 23u) | (((value_1 << (23u - _e238)) >> _e240) & 8388607u)) + (((value_1 & ((1u << _e240) - 1u)) != 0u) ? 1u : 0u)) : 0u));
    uint _e268 = 31u - metal::clz(value_1 | 1u);
    uint _e270 = metal::min(_e268, 23u);
    uint _e272 = _e268 - _e270;
    uint _e274 = (value_1 << (23u - _e270)) >> _e272;
    uint _e281 = 1u << _e272;
    output[static_cast<uint>(base + 9u)] = as_type<uint>(as_type<float>((value_1 != 0u) ? ((((_e268 + 127u) << 23u) | (_e274 & 8388607u)) + (((((value_1 & (_e281 - 1u)) << 1u) | (_e274 & 1u)) > _e281) ? 1u : 0u)) : 0u));
}
