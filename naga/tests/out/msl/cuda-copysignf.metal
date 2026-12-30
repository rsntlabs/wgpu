// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_4[1];

float copied(
    float value,
    float sign
) {
    return as_type<float>((as_type<uint>(value) & 2147483647u) | (as_type<uint>(sign) & 2147483648u));
}

int copysignf(
    bool value_1,
    bool sign_1
) {
    int local_5 = {};
    if (value_1) {
        local_5 = 7;
    } else {
        local_5 = 9;
    }
    int _e6 = local_5;
    return _e6;
}

uint _naga_fabsf(
    uint input_bits
) {
    uint _e2 = input_bits & 2147483647u;
    return (_e2 > 2139095040u) ? 2143289344u : _e2;
}
int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}


struct copy_signsInput {
};
kernel void copy_signs(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_4 const& input [[buffer(0)]]
, device type_4& output [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    uint local = {};
    uint local_1 = {};
    int cursor = {};
    bool run = {};
    bool local_2 = {};
    bool local_3 = {};
    float local_4 = {};
    uint index = threadIdx.x + (blockIdx.x * 32u);
    if (index >= 912u) {
        return;
    }
    uint base = 4u + (index * 14u);
    uint _e18 = input[static_cast<uint>(index * 2u)];
    float value_2 = as_type<float>(_e18);
    uint _e26 = input[static_cast<uint>((index * 2u) + 1u)];
    float sign_2 = as_type<float>(_e26);
    output[base] = as_type<uint>(as_type<float>((as_type<uint>(value_2) & 2147483647u) | (as_type<uint>(sign_2) & 2147483648u)));
    float _e39 = copied(value_2, sign_2);
    output[static_cast<uint>(base + 1u)] = as_type<uint>(_e39);
    output[static_cast<uint>(base + 2u)] = as_type<uint>(as_type<float>((as_type<uint>(0.0) & 2147483647u) | (as_type<uint>(-(0.0)) & 2147483648u)));
    output[static_cast<uint>(base + 3u)] = as_type<uint>(as_type<float>((as_type<uint>(-(0.0)) & 2147483647u) | (as_type<uint>(0.0) & 2147483648u)));
    local = 4286578689u;
    uint _e79 = local;
    output[static_cast<uint>(base + 4u)] = as_type<uint>(as_type<float>((as_type<uint>(as_type<float>(_e79)) & 2147483647u) | (as_type<uint>(0.0) & 2147483648u)));
    local_1 = 2143363909u;
    uint _e97 = local_1;
    output[static_cast<uint>(base + 5u)] = as_type<uint>(as_type<float>((as_type<uint>(as_type<float>(_e97)) & 2147483647u) | (as_type<uint>(-(0.0)) & 2147483648u)));
    float _e119 = copied(static_cast<float>(naga_neg(3)), static_cast<float>(0u));
    output[static_cast<uint>(base + 6u)] = as_type<uint>(_e119);
    float _e130 = copied(static_cast<float>(5u), static_cast<float>(naga_neg(1)));
    output[static_cast<uint>(base + 7u)] = as_type<uint>(_e130);
    int _e138 = copysignf(true, false);
    output[static_cast<uint>(base + 8u)] = static_cast<uint>(_e138);
    cursor = 0;
    int _e148 = cursor;
    cursor = as_type<int>(as_type<uint>(_e148) + as_type<uint>(1));
    uint _e155 = input[static_cast<uint>((index * 2u) + static_cast<uint>(_e148))];
    int _e159 = cursor;
    cursor = as_type<int>(as_type<uint>(_e159) + as_type<uint>(1));
    uint _e166 = input[static_cast<uint>((index * 2u) + static_cast<uint>(_e159))];
    float _e168 = copied(as_type<float>(_e155), as_type<float>(_e166));
    output[static_cast<uint>(base + 9u)] = as_type<uint>(_e168);
    run = false;
    bool _e176 = run;
    local_2 = _e176;
    if (_e176) {
        int _e178 = cursor;
        cursor = as_type<int>(as_type<uint>(_e178) + as_type<uint>(1));
        uint _e191 = _naga_fabsf(as_type<uint>(as_type<float>((as_type<uint>(static_cast<float>(_e178)) & 2147483647u) | (as_type<uint>(sign_2) & 2147483648u))));
        local_2 = _e191 != 0u;
    }
    run = true;
    bool _e195 = run;
    local_3 = _e195;
    if (_e195) {
    } else {
        int _e197 = cursor;
        cursor = as_type<int>(as_type<uint>(_e197) + as_type<uint>(1));
        uint _e210 = _naga_fabsf(as_type<uint>(as_type<float>((as_type<uint>(static_cast<float>(_e197)) & 2147483647u) | (as_type<uint>(sign_2) & 2147483648u))));
        local_3 = _e210 != 0u;
    }
    int _e213 = cursor;
    output[static_cast<uint>(base + 10u)] = static_cast<uint>(_e213);
    bool _e219 = run;
    if (_e219) {
        local_4 = as_type<float>((as_type<uint>(value_2) & 2147483647u) | (as_type<uint>(sign_2) & 2147483648u));
    } else {
        int _e229 = cursor;
        cursor = as_type<int>(as_type<uint>(_e229) + as_type<uint>(1));
        local_4 = as_type<float>((as_type<uint>(static_cast<float>(_e229)) & 2147483647u) | (as_type<uint>(sign_2) & 2147483648u));
    }
    float _e243 = local_4;
    output[static_cast<uint>(base + 11u)] = as_type<uint>(_e243);
    float _e253 = copied(static_cast<float>(true), -(1.0));
    output[static_cast<uint>(base + 12u)] = as_type<uint>(_e253);
    int _e259 = cursor;
    output[static_cast<uint>(base + 13u)] = static_cast<uint>(_e259);
}
