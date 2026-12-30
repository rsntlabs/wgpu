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
    uint base = 4u + (index * 9u);
    uint value_1 = input[index];
    counter = 0u;
    uint _e24 = 31u - metal::clz(value_1 | 1u);
    uint _e26 = metal::min(_e24, 23u);
    uint _e28 = _e24 - _e26;
    uint _e30 = (value_1 << (23u - _e26)) >> _e28;
    uint _e37 = 1u << _e28;
    output[base] = as_type<uint>(as_type<float>((value_1 != 0u) ? ((((_e24 + 127u) << 23u) | (_e30 & 8388607u)) + (((((value_1 & (_e37 - 1u)) << 1u) | (_e30 & 1u)) > _e37) ? 1u : 0u)) : 0u));
    uint _e53 = forward(value_1);
    uint _e58 = 31u - metal::clz(_e53 | 1u);
    uint _e60 = metal::min(_e58, 23u);
    uint _e62 = _e58 - _e60;
    uint _e64 = (_e53 << (23u - _e60)) >> _e62;
    uint _e71 = 1u << _e62;
    output[static_cast<uint>(base + 1u)] = as_type<uint>(as_type<float>((_e53 != 0u) ? ((((_e58 + 127u) << 23u) | (_e64 & 8388607u)) + (((((_e53 & (_e71 - 1u)) << 1u) | (_e64 & 1u)) > _e71) ? 1u : 0u)) : 0u));
    uint _e89 = counter;
    counter = _e89 + static_cast<uint>(1);
    uint _e97 = 31u - metal::clz(value_1 | 1u);
    uint _e99 = metal::min(_e97, 23u);
    uint _e101 = _e97 - _e99;
    uint _e103 = (value_1 << (23u - _e99)) >> _e101;
    uint _e110 = 1u << _e101;
    output[static_cast<uint>(base + 2u)] = as_type<uint>(as_type<float>((value_1 != 0u) ? ((((_e97 + 127u) << 23u) | (_e103 & 8388607u)) + (((((value_1 & (_e110 - 1u)) << 1u) | (_e103 & 1u)) > _e110) ? 1u : 0u)) : 0u));
    uint _e128 = counter;
    output[static_cast<uint>(base + 3u)] = _e128;
    if ((index & 1u) != 0u) {
        uint _e137 = counter;
        counter = _e137 + static_cast<uint>(1);
        uint _e145 = 31u - metal::clz(value_1 | 1u);
        uint _e147 = metal::min(_e145, 23u);
        uint _e149 = _e145 - _e147;
        uint _e151 = (value_1 << (23u - _e147)) >> _e149;
        uint _e158 = 1u << _e149;
        local = as_type<uint>(as_type<float>((value_1 != 0u) ? ((((_e145 + 127u) << 23u) | (_e151 & 8388607u)) + (((((value_1 & (_e158 - 1u)) << 1u) | (_e151 & 1u)) > _e158) ? 1u : 0u)) : 0u));
    } else {
        uint _e173 = counter;
        counter = _e173 + static_cast<uint>(1);
        uint _e181 = 31u - metal::clz(value_1 | 1u);
        uint _e183 = metal::min(_e181, 23u);
        uint _e185 = _e181 - _e183;
        uint _e187 = (value_1 << (23u - _e183)) >> _e185;
        uint _e194 = 1u << _e185;
        local = as_type<uint>(as_type<float>((value_1 != 0u) ? ((((_e181 + 127u) << 23u) | (_e187 & 8388607u)) + (((((value_1 & (_e194 - 1u)) << 1u) | (_e187 & 1u)) > _e194) ? 1u : 0u)) : 0u));
    }
    uint _e210 = local;
    output[static_cast<uint>(base + 4u)] = _e210;
    uint _e215 = counter;
    output[static_cast<uint>(base + 5u)] = _e215;
    uint _e222 = static_cast<uint>(naga_neg(1));
    uint _e227 = 31u - metal::clz(_e222 | 1u);
    uint _e229 = metal::min(_e227, 23u);
    uint _e231 = _e227 - _e229;
    uint _e233 = (_e222 << (23u - _e229)) >> _e231;
    uint _e240 = 1u << _e231;
    output[static_cast<uint>(base + 6u)] = as_type<uint>(as_type<float>((_e222 != 0u) ? ((((_e227 + 127u) << 23u) | (_e233 & 8388607u)) + (((((_e222 & (_e240 - 1u)) << 1u) | (_e233 & 1u)) > _e240) ? 1u : 0u)) : 0u));
    uint _e259 = naga_f2u32(3.5);
    uint _e264 = 31u - metal::clz(_e259 | 1u);
    uint _e266 = metal::min(_e264, 23u);
    uint _e268 = _e264 - _e266;
    uint _e270 = (_e259 << (23u - _e266)) >> _e268;
    uint _e277 = 1u << _e268;
    output[static_cast<uint>(base + 7u)] = as_type<uint>(as_type<float>((_e259 != 0u) ? ((((_e264 + 127u) << 23u) | (_e270 & 8388607u)) + (((((_e259 & (_e277 - 1u)) << 1u) | (_e270 & 1u)) > _e277) ? 1u : 0u)) : 0u));
    uint _e299 = 31u - metal::clz(value_1 | 1u);
    uint _e301 = metal::min(_e299, 23u);
    output[static_cast<uint>(base + 8u)] = as_type<uint>(as_type<float>((value_1 != 0u) ? (((_e299 + 127u) << 23u) | (((value_1 << (23u - _e301)) >> (_e299 - _e301)) & 8388607u)) : 0u));
}
