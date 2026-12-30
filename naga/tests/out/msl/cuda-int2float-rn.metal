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
    uint base = 4u + (index * 9u);
    int value_1 = input[index];
    counter = 0u;
    uint _e20 = as_type<uint>(value_1);
    uint _e22 = _e20 >> 31u;
    uint _e28 = (_e20 ^ ((_e22 != 0u) ? 4294967295u : 0u)) + _e22;
    uint _e32 = 31u - metal::clz(_e28 | 1u);
    uint _e34 = metal::min(_e32, 23u);
    uint _e36 = _e32 - _e34;
    uint _e38 = (_e28 << (23u - _e34)) >> _e36;
    uint _e46 = 1u << _e36;
    output[base] = as_type<uint>(as_type<float>((_e28 != 0u) ? ((_e22 << 31u) | ((((_e32 + 127u) << 23u) | (_e38 & 8388607u)) + (((((_e28 & (_e46 - 1u)) << 1u) | (_e38 & 1u)) > _e46) ? 1u : 0u))) : 0u));
    int _e62 = forward(value_1);
    uint _e63 = as_type<uint>(_e62);
    uint _e65 = _e63 >> 31u;
    uint _e71 = (_e63 ^ ((_e65 != 0u) ? 4294967295u : 0u)) + _e65;
    uint _e75 = 31u - metal::clz(_e71 | 1u);
    uint _e77 = metal::min(_e75, 23u);
    uint _e79 = _e75 - _e77;
    uint _e81 = (_e71 << (23u - _e77)) >> _e79;
    uint _e89 = 1u << _e79;
    output[static_cast<uint>(base + 1u)] = as_type<uint>(as_type<float>((_e71 != 0u) ? ((_e65 << 31u) | ((((_e75 + 127u) << 23u) | (_e81 & 8388607u)) + (((((_e71 & (_e89 - 1u)) << 1u) | (_e81 & 1u)) > _e89) ? 1u : 0u))) : 0u));
    uint _e107 = counter;
    counter = _e107 + static_cast<uint>(1);
    uint _e111 = as_type<uint>(value_1);
    uint _e113 = _e111 >> 31u;
    uint _e119 = (_e111 ^ ((_e113 != 0u) ? 4294967295u : 0u)) + _e113;
    uint _e123 = 31u - metal::clz(_e119 | 1u);
    uint _e125 = metal::min(_e123, 23u);
    uint _e127 = _e123 - _e125;
    uint _e129 = (_e119 << (23u - _e125)) >> _e127;
    uint _e137 = 1u << _e127;
    output[static_cast<uint>(base + 2u)] = as_type<uint>(as_type<float>((_e119 != 0u) ? ((_e113 << 31u) | ((((_e123 + 127u) << 23u) | (_e129 & 8388607u)) + (((((_e119 & (_e137 - 1u)) << 1u) | (_e129 & 1u)) > _e137) ? 1u : 0u))) : 0u));
    uint _e155 = counter;
    output[static_cast<uint>(base + 3u)] = _e155;
    if ((index & 1u) != 0u) {
        uint _e164 = counter;
        counter = _e164 + static_cast<uint>(1);
        uint _e168 = as_type<uint>(value_1);
        uint _e170 = _e168 >> 31u;
        uint _e176 = (_e168 ^ ((_e170 != 0u) ? 4294967295u : 0u)) + _e170;
        uint _e180 = 31u - metal::clz(_e176 | 1u);
        uint _e182 = metal::min(_e180, 23u);
        uint _e184 = _e180 - _e182;
        uint _e186 = (_e176 << (23u - _e182)) >> _e184;
        uint _e194 = 1u << _e184;
        local = as_type<uint>(as_type<float>((_e176 != 0u) ? ((_e170 << 31u) | ((((_e180 + 127u) << 23u) | (_e186 & 8388607u)) + (((((_e176 & (_e194 - 1u)) << 1u) | (_e186 & 1u)) > _e194) ? 1u : 0u))) : 0u));
    } else {
        uint _e209 = counter;
        counter = _e209 + static_cast<uint>(1);
        uint _e213 = as_type<uint>(value_1);
        uint _e215 = _e213 >> 31u;
        uint _e221 = (_e213 ^ ((_e215 != 0u) ? 4294967295u : 0u)) + _e215;
        uint _e225 = 31u - metal::clz(_e221 | 1u);
        uint _e227 = metal::min(_e225, 23u);
        uint _e229 = _e225 - _e227;
        uint _e231 = (_e221 << (23u - _e227)) >> _e229;
        uint _e239 = 1u << _e229;
        local = as_type<uint>(as_type<float>((_e221 != 0u) ? ((_e215 << 31u) | ((((_e225 + 127u) << 23u) | (_e231 & 8388607u)) + (((((_e221 & (_e239 - 1u)) << 1u) | (_e231 & 1u)) > _e239) ? 1u : 0u))) : 0u));
    }
    uint _e255 = local;
    output[static_cast<uint>(base + 4u)] = _e255;
    uint _e260 = counter;
    output[static_cast<uint>(base + 5u)] = _e260;
    uint _e267 = as_type<uint>(static_cast<int>(4294967295u));
    uint _e269 = _e267 >> 31u;
    uint _e275 = (_e267 ^ ((_e269 != 0u) ? 4294967295u : 0u)) + _e269;
    uint _e279 = 31u - metal::clz(_e275 | 1u);
    uint _e281 = metal::min(_e279, 23u);
    uint _e283 = _e279 - _e281;
    uint _e285 = (_e275 << (23u - _e281)) >> _e283;
    uint _e293 = 1u << _e283;
    output[static_cast<uint>(base + 6u)] = as_type<uint>(as_type<float>((_e275 != 0u) ? ((_e269 << 31u) | ((((_e279 + 127u) << 23u) | (_e285 & 8388607u)) + (((((_e275 & (_e293 - 1u)) << 1u) | (_e285 & 1u)) > _e293) ? 1u : 0u))) : 0u));
    uint _e314 = as_type<uint>(naga_f2i32(-(3.5)));
    uint _e316 = _e314 >> 31u;
    uint _e322 = (_e314 ^ ((_e316 != 0u) ? 4294967295u : 0u)) + _e316;
    uint _e326 = 31u - metal::clz(_e322 | 1u);
    uint _e328 = metal::min(_e326, 23u);
    uint _e330 = _e326 - _e328;
    uint _e332 = (_e322 << (23u - _e328)) >> _e330;
    uint _e340 = 1u << _e330;
    output[static_cast<uint>(base + 7u)] = as_type<uint>(as_type<float>((_e322 != 0u) ? ((_e316 << 31u) | ((((_e326 + 127u) << 23u) | (_e332 & 8388607u)) + (((((_e322 & (_e340 - 1u)) << 1u) | (_e332 & 1u)) > _e340) ? 1u : 0u))) : 0u));
    uint _e358 = as_type<uint>(value_1);
    uint _e360 = _e358 >> 31u;
    uint _e366 = (_e358 ^ ((_e360 != 0u) ? 4294967295u : 0u)) + _e360;
    uint _e370 = 31u - metal::clz(_e366 | 1u);
    uint _e372 = metal::min(_e370, 23u);
    output[static_cast<uint>(base + 8u)] = as_type<uint>(as_type<float>((_e366 != 0u) ? ((_e360 << 31u) | (((_e370 + 127u) << 23u) | (((_e366 << (23u - _e372)) >> (_e370 - _e372)) & 8388607u))) : 0u));
}
