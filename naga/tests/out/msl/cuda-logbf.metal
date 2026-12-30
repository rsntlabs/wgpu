// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_2[1];
struct type_3 {
    uint value;
    char _pad1[12];
};

uint kind(
    float value_1
) {
    return 1u;
}

struct exponent_valuesInput {
};
kernel void exponent_values(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_2 const& input [[buffer(0)]]
, device type_2& output [[buffer(1)]]
, constant type_3& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    uint counter = {};
    float value = {};
    uint count_1 = count.value;
    uint index = threadIdx.x + (blockIdx.x * 4u);
    if (index >= count_1) {
        return;
    }
    uint base = 4u + (index * 4u);
    uint _e17 = input[index];
    float value_2 = as_type<float>(_e17);
    counter = 0u;
    uint _e23 = as_type<uint>(value_2) & 2147483647u;
    uint _e25 = _e23 >> 23u;
    bool _e38 = _e23 > 2139095040u;
    output[base] = as_type<uint>(as_type<float>(((_e23 == 0u) || _e38) ? (_e38 ? 2143289344u : 4286578688u) : ((_e23 == 2139095040u) ? 2139095040u : as_type<uint>(static_cast<float>((_e25 == 0u) ? as_type<int>(as_type<uint>(-118) - as_type<uint>(static_cast<int>(metal::clz(_e23)))) : as_type<int>(as_type<uint>(static_cast<int>(_e25)) - as_type<uint>(127)))))));
    value = float {};
    value = value_2;
    uint _e56 = counter;
    counter = _e56 + static_cast<uint>(1);
    float _e60 = value;
    uint _e63 = as_type<uint>(_e60) & 2147483647u;
    uint _e65 = _e63 >> 23u;
    bool _e78 = _e63 > 2139095040u;
    output[static_cast<uint>(base + 1u)] = as_type<uint>(as_type<float>(((_e63 == 0u) || _e78) ? (_e78 ? 2143289344u : 4286578688u) : ((_e63 == 2139095040u) ? 2139095040u : as_type<uint>(static_cast<float>((_e65 == 0u) ? as_type<int>(as_type<uint>(-118) - as_type<uint>(static_cast<int>(metal::clz(_e63)))) : as_type<int>(as_type<uint>(static_cast<int>(_e65)) - as_type<uint>(127)))))));
    uint _e95 = counter;
    output[static_cast<uint>(base + 2u)] = _e95;
    uint _e102 = as_type<uint>(value_2) & 2147483647u;
    uint _e104 = _e102 >> 23u;
    bool _e117 = _e102 > 2139095040u;
    uint _e129 = kind(as_type<float>(((_e102 == 0u) || _e117) ? (_e117 ? 2143289344u : 4286578688u) : ((_e102 == 2139095040u) ? 2139095040u : as_type<uint>(static_cast<float>((_e104 == 0u) ? as_type<int>(as_type<uint>(-118) - as_type<uint>(static_cast<int>(metal::clz(_e102)))) : as_type<int>(as_type<uint>(static_cast<int>(_e104)) - as_type<uint>(127)))))));
    output[static_cast<uint>(base + 3u)] = _e129;
}
