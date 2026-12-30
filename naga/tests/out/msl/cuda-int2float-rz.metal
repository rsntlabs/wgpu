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
    uint base = 4u + (index * 8u);
    int value_1 = input[index];
    counter = 0u;
    uint _e20 = as_type<uint>(value_1);
    uint _e22 = _e20 >> 31u;
    uint _e28 = (_e20 ^ ((_e22 != 0u) ? 4294967295u : 0u)) + _e22;
    uint _e32 = 31u - metal::clz(_e28 | 1u);
    uint _e34 = metal::min(_e32, 23u);
    output[base] = as_type<uint>(as_type<float>((_e28 != 0u) ? ((_e22 << 31u) | (((_e32 + 127u) << 23u) | (((_e28 << (23u - _e34)) >> (_e32 - _e34)) & 8388607u))) : 0u));
    int _e53 = forward(value_1);
    uint _e54 = as_type<uint>(_e53);
    uint _e56 = _e54 >> 31u;
    uint _e62 = (_e54 ^ ((_e56 != 0u) ? 4294967295u : 0u)) + _e56;
    uint _e66 = 31u - metal::clz(_e62 | 1u);
    uint _e68 = metal::min(_e66, 23u);
    output[static_cast<uint>(base + 1u)] = as_type<uint>(as_type<float>((_e62 != 0u) ? ((_e56 << 31u) | (((_e66 + 127u) << 23u) | (((_e62 << (23u - _e68)) >> (_e66 - _e68)) & 8388607u))) : 0u));
    uint _e89 = counter;
    counter = _e89 + static_cast<uint>(1);
    uint _e93 = as_type<uint>(value_1);
    uint _e95 = _e93 >> 31u;
    uint _e101 = (_e93 ^ ((_e95 != 0u) ? 4294967295u : 0u)) + _e95;
    uint _e105 = 31u - metal::clz(_e101 | 1u);
    uint _e107 = metal::min(_e105, 23u);
    output[static_cast<uint>(base + 2u)] = as_type<uint>(as_type<float>((_e101 != 0u) ? ((_e95 << 31u) | (((_e105 + 127u) << 23u) | (((_e101 << (23u - _e107)) >> (_e105 - _e107)) & 8388607u))) : 0u));
    uint _e128 = counter;
    output[static_cast<uint>(base + 3u)] = _e128;
    if ((index & 1u) != 0u) {
        uint _e137 = counter;
        counter = _e137 + static_cast<uint>(1);
        uint _e141 = as_type<uint>(value_1);
        uint _e143 = _e141 >> 31u;
        uint _e149 = (_e141 ^ ((_e143 != 0u) ? 4294967295u : 0u)) + _e143;
        uint _e153 = 31u - metal::clz(_e149 | 1u);
        uint _e155 = metal::min(_e153, 23u);
        local = as_type<uint>(as_type<float>((_e149 != 0u) ? ((_e143 << 31u) | (((_e153 + 127u) << 23u) | (((_e149 << (23u - _e155)) >> (_e153 - _e155)) & 8388607u))) : 0u));
    } else {
        uint _e173 = counter;
        counter = _e173 + static_cast<uint>(1);
        uint _e177 = as_type<uint>(value_1);
        uint _e179 = _e177 >> 31u;
        uint _e185 = (_e177 ^ ((_e179 != 0u) ? 4294967295u : 0u)) + _e179;
        uint _e189 = 31u - metal::clz(_e185 | 1u);
        uint _e191 = metal::min(_e189, 23u);
        local = as_type<uint>(as_type<float>((_e185 != 0u) ? ((_e179 << 31u) | (((_e189 + 127u) << 23u) | (((_e185 << (23u - _e191)) >> (_e189 - _e191)) & 8388607u))) : 0u));
    }
    uint _e210 = local;
    output[static_cast<uint>(base + 4u)] = _e210;
    uint _e215 = counter;
    output[static_cast<uint>(base + 5u)] = _e215;
    uint _e222 = as_type<uint>(static_cast<int>(4294967295u));
    uint _e224 = _e222 >> 31u;
    uint _e230 = (_e222 ^ ((_e224 != 0u) ? 4294967295u : 0u)) + _e224;
    uint _e234 = 31u - metal::clz(_e230 | 1u);
    uint _e236 = metal::min(_e234, 23u);
    output[static_cast<uint>(base + 6u)] = as_type<uint>(as_type<float>((_e230 != 0u) ? ((_e224 << 31u) | (((_e234 + 127u) << 23u) | (((_e230 << (23u - _e236)) >> (_e234 - _e236)) & 8388607u))) : 0u));
    uint _e260 = as_type<uint>(naga_f2i32(-(3.5)));
    uint _e262 = _e260 >> 31u;
    uint _e268 = (_e260 ^ ((_e262 != 0u) ? 4294967295u : 0u)) + _e262;
    uint _e272 = 31u - metal::clz(_e268 | 1u);
    uint _e274 = metal::min(_e272, 23u);
    output[static_cast<uint>(base + 7u)] = as_type<uint>(as_type<float>((_e268 != 0u) ? ((_e262 << 31u) | (((_e272 + 127u) << 23u) | (((_e268 << (23u - _e274)) >> (_e272 - _e274)) & 8388607u))) : 0u));
}
