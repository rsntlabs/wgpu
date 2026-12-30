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
    uint _e28 = _e24 - _e26;
    output[base] = as_type<uint>(as_type<float>((value_1 != 0u) ? ((((_e24 + 127u) << 23u) | (((value_1 << (23u - _e26)) >> _e28) & 8388607u)) + (((value_1 & ((1u << _e28) - 1u)) != 0u) ? 1u : 0u)) : 0u));
    uint _e50 = forward(value_1);
    uint _e55 = 31u - metal::clz(_e50 | 1u);
    uint _e57 = metal::min(_e55, 23u);
    uint _e59 = _e55 - _e57;
    output[static_cast<uint>(base + 1u)] = as_type<uint>(as_type<float>((_e50 != 0u) ? ((((_e55 + 127u) << 23u) | (((_e50 << (23u - _e57)) >> _e59) & 8388607u)) + (((_e50 & ((1u << _e59) - 1u)) != 0u) ? 1u : 0u)) : 0u));
    uint _e83 = counter;
    counter = _e83 + static_cast<uint>(1);
    uint _e91 = 31u - metal::clz(value_1 | 1u);
    uint _e93 = metal::min(_e91, 23u);
    uint _e95 = _e91 - _e93;
    output[static_cast<uint>(base + 2u)] = as_type<uint>(as_type<float>((value_1 != 0u) ? ((((_e91 + 127u) << 23u) | (((value_1 << (23u - _e93)) >> _e95) & 8388607u)) + (((value_1 & ((1u << _e95) - 1u)) != 0u) ? 1u : 0u)) : 0u));
    uint _e119 = counter;
    output[static_cast<uint>(base + 3u)] = _e119;
    if ((index & 1u) != 0u) {
        uint _e128 = counter;
        counter = _e128 + static_cast<uint>(1);
        uint _e136 = 31u - metal::clz(value_1 | 1u);
        uint _e138 = metal::min(_e136, 23u);
        uint _e140 = _e136 - _e138;
        local = as_type<uint>(as_type<float>((value_1 != 0u) ? ((((_e136 + 127u) << 23u) | (((value_1 << (23u - _e138)) >> _e140) & 8388607u)) + (((value_1 & ((1u << _e140) - 1u)) != 0u) ? 1u : 0u)) : 0u));
    } else {
        uint _e161 = counter;
        counter = _e161 + static_cast<uint>(1);
        uint _e169 = 31u - metal::clz(value_1 | 1u);
        uint _e171 = metal::min(_e169, 23u);
        uint _e173 = _e169 - _e171;
        local = as_type<uint>(as_type<float>((value_1 != 0u) ? ((((_e169 + 127u) << 23u) | (((value_1 << (23u - _e171)) >> _e173) & 8388607u)) + (((value_1 & ((1u << _e173) - 1u)) != 0u) ? 1u : 0u)) : 0u));
    }
    uint _e195 = local;
    output[static_cast<uint>(base + 4u)] = _e195;
    uint _e200 = counter;
    output[static_cast<uint>(base + 5u)] = _e200;
    uint _e207 = static_cast<uint>(naga_neg(1));
    uint _e212 = 31u - metal::clz(_e207 | 1u);
    uint _e214 = metal::min(_e212, 23u);
    uint _e216 = _e212 - _e214;
    output[static_cast<uint>(base + 6u)] = as_type<uint>(as_type<float>((_e207 != 0u) ? ((((_e212 + 127u) << 23u) | (((_e207 << (23u - _e214)) >> _e216) & 8388607u)) + (((_e207 & ((1u << _e216) - 1u)) != 0u) ? 1u : 0u)) : 0u));
    uint _e241 = naga_f2u32(3.5);
    uint _e246 = 31u - metal::clz(_e241 | 1u);
    uint _e248 = metal::min(_e246, 23u);
    uint _e250 = _e246 - _e248;
    output[static_cast<uint>(base + 7u)] = as_type<uint>(as_type<float>((_e241 != 0u) ? ((((_e246 + 127u) << 23u) | (((_e241 << (23u - _e248)) >> _e250) & 8388607u)) + (((_e241 & ((1u << _e250) - 1u)) != 0u) ? 1u : 0u)) : 0u));
    uint _e278 = 31u - metal::clz(value_1 | 1u);
    uint _e280 = metal::min(_e278, 23u);
    output[static_cast<uint>(base + 8u)] = as_type<uint>(as_type<float>((value_1 != 0u) ? (((_e278 + 127u) << 23u) | (((value_1 << (23u - _e280)) >> (_e278 - _e280)) & 8388607u)) : 0u));
    uint _e304 = 31u - metal::clz(value_1 | 1u);
    uint _e306 = metal::min(_e304, 23u);
    uint _e308 = _e304 - _e306;
    uint _e310 = (value_1 << (23u - _e306)) >> _e308;
    uint _e317 = 1u << _e308;
    output[static_cast<uint>(base + 9u)] = as_type<uint>(as_type<float>((value_1 != 0u) ? ((((_e304 + 127u) << 23u) | (_e310 & 8388607u)) + (((((value_1 & (_e317 - 1u)) << 1u) | (_e310 & 1u)) > _e317) ? 1u : 0u)) : 0u));
}
