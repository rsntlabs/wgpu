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

int forward(
    int value
) {
    return value;
}
int naga_f2i32(float value) {
    return static_cast<int>(metal::clamp(value, -2147483600.0, 2147483500.0));
}


struct convert_valuesInput {
};
kernel void convert_values(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_2 const& input [[buffer(0)]]
, device type_3& output [[buffer(1)]]
, constant type_4& count [[buffer(2)]]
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
    int value_1 = input[index];
    counter = 0u;
    uint _e20 = as_type<uint>(value_1);
    uint _e22 = _e20 >> 31u;
    uint _e28 = (_e20 ^ ((_e22 != 0u) ? 4294967295u : 0u)) + _e22;
    uint _e32 = 31u - metal::clz(_e28 | 1u);
    uint _e34 = metal::min(_e32, 23u);
    uint _e36 = _e32 - _e34;
    output[base] = as_type<uint>(as_type<float>((_e28 != 0u) ? ((_e22 << 31u) | ((((_e32 + 127u) << 23u) | (((_e28 << (23u - _e34)) >> _e36) & 8388607u)) + (((_e28 & ((1u << _e36) - 1u)) != 0u) ? (1u - _e22) : 0u))) : 0u));
    int _e60 = forward(value_1);
    uint _e61 = as_type<uint>(_e60);
    uint _e63 = _e61 >> 31u;
    uint _e69 = (_e61 ^ ((_e63 != 0u) ? 4294967295u : 0u)) + _e63;
    uint _e73 = 31u - metal::clz(_e69 | 1u);
    uint _e75 = metal::min(_e73, 23u);
    uint _e77 = _e73 - _e75;
    output[static_cast<uint>(base + 1u)] = as_type<uint>(as_type<float>((_e69 != 0u) ? ((_e63 << 31u) | ((((_e73 + 127u) << 23u) | (((_e69 << (23u - _e75)) >> _e77) & 8388607u)) + (((_e69 & ((1u << _e77) - 1u)) != 0u) ? (1u - _e63) : 0u))) : 0u));
    uint _e103 = counter;
    counter = _e103 + static_cast<uint>(1);
    uint _e107 = as_type<uint>(value_1);
    uint _e109 = _e107 >> 31u;
    uint _e115 = (_e107 ^ ((_e109 != 0u) ? 4294967295u : 0u)) + _e109;
    uint _e119 = 31u - metal::clz(_e115 | 1u);
    uint _e121 = metal::min(_e119, 23u);
    uint _e123 = _e119 - _e121;
    output[static_cast<uint>(base + 2u)] = as_type<uint>(as_type<float>((_e115 != 0u) ? ((_e109 << 31u) | ((((_e119 + 127u) << 23u) | (((_e115 << (23u - _e121)) >> _e123) & 8388607u)) + (((_e115 & ((1u << _e123) - 1u)) != 0u) ? (1u - _e109) : 0u))) : 0u));
    uint _e149 = counter;
    output[static_cast<uint>(base + 3u)] = _e149;
    if ((index & 1u) != 0u) {
        uint _e158 = counter;
        counter = _e158 + static_cast<uint>(1);
        uint _e162 = as_type<uint>(value_1);
        uint _e164 = _e162 >> 31u;
        uint _e170 = (_e162 ^ ((_e164 != 0u) ? 4294967295u : 0u)) + _e164;
        uint _e174 = 31u - metal::clz(_e170 | 1u);
        uint _e176 = metal::min(_e174, 23u);
        uint _e178 = _e174 - _e176;
        local = as_type<uint>(as_type<float>((_e170 != 0u) ? ((_e164 << 31u) | ((((_e174 + 127u) << 23u) | (((_e170 << (23u - _e176)) >> _e178) & 8388607u)) + (((_e170 & ((1u << _e178) - 1u)) != 0u) ? (1u - _e164) : 0u))) : 0u));
    } else {
        uint _e201 = counter;
        counter = _e201 + static_cast<uint>(1);
        uint _e205 = as_type<uint>(value_1);
        uint _e207 = _e205 >> 31u;
        uint _e213 = (_e205 ^ ((_e207 != 0u) ? 4294967295u : 0u)) + _e207;
        uint _e217 = 31u - metal::clz(_e213 | 1u);
        uint _e219 = metal::min(_e217, 23u);
        uint _e221 = _e217 - _e219;
        local = as_type<uint>(as_type<float>((_e213 != 0u) ? ((_e207 << 31u) | ((((_e217 + 127u) << 23u) | (((_e213 << (23u - _e219)) >> _e221) & 8388607u)) + (((_e213 & ((1u << _e221) - 1u)) != 0u) ? (1u - _e207) : 0u))) : 0u));
    }
    uint _e245 = local;
    output[static_cast<uint>(base + 4u)] = _e245;
    uint _e250 = counter;
    output[static_cast<uint>(base + 5u)] = _e250;
    uint _e257 = as_type<uint>(static_cast<int>(4294967295u));
    uint _e259 = _e257 >> 31u;
    uint _e265 = (_e257 ^ ((_e259 != 0u) ? 4294967295u : 0u)) + _e259;
    uint _e269 = 31u - metal::clz(_e265 | 1u);
    uint _e271 = metal::min(_e269, 23u);
    uint _e273 = _e269 - _e271;
    output[static_cast<uint>(base + 6u)] = as_type<uint>(as_type<float>((_e265 != 0u) ? ((_e259 << 31u) | ((((_e269 + 127u) << 23u) | (((_e265 << (23u - _e271)) >> _e273) & 8388607u)) + (((_e265 & ((1u << _e273) - 1u)) != 0u) ? (1u - _e259) : 0u))) : 0u));
    uint _e302 = as_type<uint>(naga_f2i32(-(3.5)));
    uint _e304 = _e302 >> 31u;
    uint _e310 = (_e302 ^ ((_e304 != 0u) ? 4294967295u : 0u)) + _e304;
    uint _e314 = 31u - metal::clz(_e310 | 1u);
    uint _e316 = metal::min(_e314, 23u);
    uint _e318 = _e314 - _e316;
    output[static_cast<uint>(base + 7u)] = as_type<uint>(as_type<float>((_e310 != 0u) ? ((_e304 << 31u) | ((((_e314 + 127u) << 23u) | (((_e310 << (23u - _e316)) >> _e318) & 8388607u)) + (((_e310 & ((1u << _e318) - 1u)) != 0u) ? (1u - _e304) : 0u))) : 0u));
    uint _e344 = as_type<uint>(value_1);
    uint _e346 = _e344 >> 31u;
    uint _e352 = (_e344 ^ ((_e346 != 0u) ? 4294967295u : 0u)) + _e346;
    uint _e356 = 31u - metal::clz(_e352 | 1u);
    uint _e358 = metal::min(_e356, 23u);
    output[static_cast<uint>(base + 8u)] = as_type<uint>(as_type<float>((_e352 != 0u) ? ((_e346 << 31u) | (((_e356 + 127u) << 23u) | (((_e352 << (23u - _e358)) >> (_e356 - _e358)) & 8388607u))) : 0u));
    uint _e379 = as_type<uint>(value_1);
    uint _e381 = _e379 >> 31u;
    uint _e387 = (_e379 ^ ((_e381 != 0u) ? 4294967295u : 0u)) + _e381;
    uint _e391 = 31u - metal::clz(_e387 | 1u);
    uint _e393 = metal::min(_e391, 23u);
    uint _e395 = _e391 - _e393;
    uint _e397 = (_e387 << (23u - _e393)) >> _e395;
    uint _e405 = 1u << _e395;
    output[static_cast<uint>(base + 9u)] = as_type<uint>(as_type<float>((_e387 != 0u) ? ((_e381 << 31u) | ((((_e391 + 127u) << 23u) | (_e397 & 8388607u)) + (((((_e387 & (_e405 - 1u)) << 1u) | (_e397 & 1u)) > _e405) ? 1u : 0u))) : 0u));
}
