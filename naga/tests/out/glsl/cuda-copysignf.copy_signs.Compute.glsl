#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 32, local_size_y = 1, local_size_z = 1) in;

layout(std430) readonly buffer type_4_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) buffer type_4_block_1Compute { uint _group_0_binding_1_cs[]; };


float copied(float value, float sign_) {
    return uintBitsToFloat(((floatBitsToUint(value) & 2147483647u) | (floatBitsToUint(sign_) & 2147483648u)));
}

int copysignf(bool value_1, bool sign_1) {
    int local_5 = 0;
    if (value_1) {
        local_5 = 7;
    } else {
        local_5 = 9;
    }
    int _e6 = local_5;
    return _e6;
}

uint _naga_fabsf(uint input_bits) {
    uint _e2 = (input_bits & 2147483647u);
    return ((_e2 > 2139095040u) ? 2143289344u : _e2);
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    uint local = 0u;
    uint local_1 = 0u;
    int cursor = 0;
    bool run = false;
    bool local_2 = false;
    bool local_3 = false;
    float local_4 = 0.0;
    uint index = (threadIdx.x + (blockIdx.x * 32u));
    if ((index >= 912u)) {
        return;
    }
    uint base = (4u + (index * 14u));
    uint _e18 = _group_0_binding_0_cs[uint((index * 2u))];
    float value_2 = uintBitsToFloat(_e18);
    uint _e26 = _group_0_binding_0_cs[uint(((index * 2u) + 1u))];
    float sign_2 = uintBitsToFloat(_e26);
    _group_0_binding_1_cs[base] = floatBitsToUint(uintBitsToFloat(((floatBitsToUint(value_2) & 2147483647u) | (floatBitsToUint(sign_2) & 2147483648u))));
    float _e39 = copied(value_2, sign_2);
    _group_0_binding_1_cs[uint((base + 1u))] = floatBitsToUint(_e39);
    _group_0_binding_1_cs[uint((base + 2u))] = floatBitsToUint(uintBitsToFloat(((floatBitsToUint(0.0) & 2147483647u) | (floatBitsToUint(-(0.0)) & 2147483648u))));
    _group_0_binding_1_cs[uint((base + 3u))] = floatBitsToUint(uintBitsToFloat(((floatBitsToUint(-(0.0)) & 2147483647u) | (floatBitsToUint(0.0) & 2147483648u))));
    local = 4286578689u;
    uint _e79 = local;
    _group_0_binding_1_cs[uint((base + 4u))] = floatBitsToUint(uintBitsToFloat(((floatBitsToUint(uintBitsToFloat(_e79)) & 2147483647u) | (floatBitsToUint(0.0) & 2147483648u))));
    local_1 = 2143363909u;
    uint _e97 = local_1;
    _group_0_binding_1_cs[uint((base + 5u))] = floatBitsToUint(uintBitsToFloat(((floatBitsToUint(uintBitsToFloat(_e97)) & 2147483647u) | (floatBitsToUint(-(0.0)) & 2147483648u))));
    float _e119 = copied(float(-(3)), float(0u));
    _group_0_binding_1_cs[uint((base + 6u))] = floatBitsToUint(_e119);
    float _e130 = copied(float(5u), float(-(1)));
    _group_0_binding_1_cs[uint((base + 7u))] = floatBitsToUint(_e130);
    int _e138 = copysignf(true, false);
    _group_0_binding_1_cs[uint((base + 8u))] = uint(_e138);
    cursor = 0;
    int _e148 = cursor;
    cursor = (_e148 + 1);
    uint _e155 = _group_0_binding_0_cs[uint(((index * 2u) + uint(_e148)))];
    int _e159 = cursor;
    cursor = (_e159 + 1);
    uint _e166 = _group_0_binding_0_cs[uint(((index * 2u) + uint(_e159)))];
    float _e168 = copied(uintBitsToFloat(_e155), uintBitsToFloat(_e166));
    _group_0_binding_1_cs[uint((base + 9u))] = floatBitsToUint(_e168);
    run = false;
    bool _e176 = run;
    local_2 = _e176;
    if (_e176) {
        int _e178 = cursor;
        cursor = (_e178 + 1);
        uint _e191 = _naga_fabsf(floatBitsToUint(uintBitsToFloat(((floatBitsToUint(float(_e178)) & 2147483647u) | (floatBitsToUint(sign_2) & 2147483648u)))));
        local_2 = (_e191 != 0u);
    }
    run = true;
    bool _e195 = run;
    local_3 = _e195;
    if (_e195) {
    } else {
        int _e197 = cursor;
        cursor = (_e197 + 1);
        uint _e210 = _naga_fabsf(floatBitsToUint(uintBitsToFloat(((floatBitsToUint(float(_e197)) & 2147483647u) | (floatBitsToUint(sign_2) & 2147483648u)))));
        local_3 = (_e210 != 0u);
    }
    int _e213 = cursor;
    _group_0_binding_1_cs[uint((base + 10u))] = uint(_e213);
    bool _e219 = run;
    if (_e219) {
        local_4 = uintBitsToFloat(((floatBitsToUint(value_2) & 2147483647u) | (floatBitsToUint(sign_2) & 2147483648u)));
    } else {
        int _e229 = cursor;
        cursor = (_e229 + 1);
        local_4 = uintBitsToFloat(((floatBitsToUint(float(_e229)) & 2147483647u) | (floatBitsToUint(sign_2) & 2147483648u)));
    }
    float _e243 = local_4;
    _group_0_binding_1_cs[uint((base + 11u))] = floatBitsToUint(_e243);
    float _e253 = copied(float(true), -(1.0));
    _group_0_binding_1_cs[uint((base + 12u))] = floatBitsToUint(_e253);
    int _e259 = cursor;
    _group_0_binding_1_cs[uint((base + 13u))] = uint(_e259);
}

