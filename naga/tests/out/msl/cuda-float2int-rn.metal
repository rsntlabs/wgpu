// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_3[1];
typedef int type_4[1];
struct type_5 {
    uint value;
    char _pad1[12];
};

float forward(
    float value
) {
    return value;
}

uint _naga_rintf(
    uint input_bits
) {
    uint _e5 = input_bits & 2147483647u;
    uint _e13 = 1u << ((150u - (_e5 >> 23u)) & 31u);
    uint _e14 = _e13 - 1u;
    uint _e15 = input_bits & _e14;
    uint _e18 = input_bits & ~(_e14);
    uint _e20 = _e13 >> 1u;
    return (_e5 > 2139095040u) ? 2143289344u : ((_e5 >= 1258291200u) ? input_bits : ((_e5 < 1065353216u) ? ((_e5 == 0u) ? input_bits : ((input_bits & 2147483648u) | (((_e5 > 1056964608u) ? 1u : 0u) * 1065353216u))) : ((((_e15 > _e20) || ((_e15 == _e20) && ((_e18 & _e13) != 0u))) && (_e15 != 0u)) ? (_e18 + _e13) : _e18)));
}
int naga_f2i32(float value) {
    return static_cast<int>(metal::clamp(value, -2147483600.0, 2147483500.0));
}


struct convert_valuesInput {
};
kernel void convert_values(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_3 const& input [[buffer(0)]]
, device type_4& output [[buffer(1)]]
, constant type_5& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    uint counter = {};
    int local = {};
    int local_1 = {};
    int extra = {};
    uint count_1 = count.value;
    uint index = threadIdx.x + (blockIdx.x * 4u);
    if (index >= count_1) {
        return;
    }
    uint base = 4u + (index * 8u);
    uint _e17 = input[index];
    float value_1 = as_type<float>(_e17);
    counter = 0u;
    uint _e22 = _naga_rintf(as_type<uint>(value_1));
    output[base] = naga_f2i32(as_type<float>(_e22));
    float _e27 = forward(value_1);
    uint _e29 = _naga_rintf(as_type<uint>(_e27));
    output[static_cast<uint>(base + 1u)] = naga_f2i32(as_type<float>(_e29));
    uint _e36 = counter;
    counter = _e36 + static_cast<uint>(1);
    uint _e41 = _naga_rintf(as_type<uint>(value_1));
    output[static_cast<uint>(base + 2u)] = naga_f2i32(as_type<float>(_e41));
    uint _e48 = counter;
    output[static_cast<uint>(base + 3u)] = static_cast<int>(_e48);
    if ((index & 1u) != 0u) {
        uint _e58 = counter;
        counter = _e58 + static_cast<uint>(1);
        uint _e63 = _naga_rintf(as_type<uint>(value_1));
        local = naga_f2i32(as_type<float>(_e63));
    } else {
        uint _e67 = counter;
        counter = _e67 + static_cast<uint>(1);
        uint _e72 = _naga_rintf(as_type<uint>(value_1));
        local = naga_f2i32(as_type<float>(_e72));
    }
    int _e77 = local;
    output[static_cast<uint>(base + 4u)] = _e77;
    uint _e82 = counter;
    output[static_cast<uint>(base + 5u)] = static_cast<int>(_e82);
    uint _e91 = _naga_rintf(as_type<uint>(static_cast<float>(16777217)));
    output[static_cast<uint>(base + 6u)] = naga_f2i32(as_type<float>(_e91));
    local_1 = 7;
    extra = int {};
    extra = 3;
    int _e104 = local_1;
    int _e105 = extra;
    output[static_cast<uint>(base + 7u)] = as_type<int>(as_type<uint>(_e104) + as_type<uint>(_e105));
}
