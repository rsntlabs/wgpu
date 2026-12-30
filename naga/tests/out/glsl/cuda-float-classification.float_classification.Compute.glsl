#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 32, local_size_y = 1, local_size_z = 1) in;

layout(std430) readonly buffer type_4_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) buffer type_4_block_1Compute { uint _group_0_binding_1_cs[]; };


int finite_value(float value) {
    return int(((floatBitsToUint(value) & 2147483647u) < 2139095040u));
}

int infinite_value(float value_1) {
    return int(((floatBitsToUint(value_1) & 2147483647u) == 2139095040u));
}

int nan_value(float value_2) {
    return int(((floatBitsToUint(value_2) & 2147483647u) > 2139095040u));
}

int sign_value(float value_3) {
    return int(((floatBitsToUint(value_3) & 2147483648u) != 0u));
}

uint result_kind(int value_4) {
    return (10u + uint(value_4));
}

int signbit(bool value_5) {
    int local_5 = 0;
    if (value_5) {
        local_5 = 7;
    } else {
        local_5 = 9;
    }
    int _e6 = local_5;
    return _e6;
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    int cursor = 0;
    bool local = false;
    uint local_1 = 0u;
    uint local_2 = 0u;
    uint local_3 = 0u;
    uint local_4 = 0u;
    int alias_cursor = 0;
    uint index = (threadIdx.x + (blockIdx.x * 32u));
    if ((index >= 544u)) {
        return;
    }
    uint bits = _group_0_binding_0_cs[index];
    uint base = (4u + (index * 33u));
    float value_6 = uintBitsToFloat(bits);
    _group_0_binding_1_cs[base] = uint(int(((floatBitsToUint(value_6) & 2147483647u) < 2139095040u)));
    _group_0_binding_1_cs[uint((base + 1u))] = uint(int(((floatBitsToUint(value_6) & 2147483647u) == 2139095040u)));
    _group_0_binding_1_cs[uint((base + 2u))] = uint(int(((floatBitsToUint(value_6) & 2147483647u) > 2139095040u)));
    _group_0_binding_1_cs[uint((base + 3u))] = uint(int(((floatBitsToUint(value_6) & 2147483648u) != 0u)));
    int _e59 = finite_value(value_6);
    _group_0_binding_1_cs[uint((base + 4u))] = uint(_e59);
    int _e65 = infinite_value(value_6);
    _group_0_binding_1_cs[uint((base + 5u))] = uint(_e65);
    int _e71 = nan_value(value_6);
    _group_0_binding_1_cs[uint((base + 6u))] = uint(_e71);
    int _e77 = sign_value(value_6);
    _group_0_binding_1_cs[uint((base + 7u))] = uint(_e77);
    uint _e89 = result_kind(int(((floatBitsToUint(value_6) & 2147483647u) > 2139095040u)));
    _group_0_binding_1_cs[uint((base + 8u))] = _e89;
    cursor = 0;
    int _e96 = cursor;
    cursor = (_e96 + 1);
    uint _e103 = _group_0_binding_0_cs[uint((index + uint(_e96)))];
    _group_0_binding_1_cs[uint((base + 9u))] = uint(int(((floatBitsToUint(uintBitsToFloat(_e103)) & 2147483648u) != 0u)));
    int _e116 = cursor;
    _group_0_binding_1_cs[uint((base + 10u))] = uint(_e116);
    int _e123 = signbit(true);
    _group_0_binding_1_cs[uint((base + 11u))] = uint(_e123);
    if ((int(((floatBitsToUint(value_6) & 2147483647u) < 2139095040u)) != 0)) {
        _group_0_binding_1_cs[uint((base + 12u))] = 2u;
    } else {
        if ((int(((floatBitsToUint(value_6) & 2147483647u) == 2139095040u)) != 0)) {
            _group_0_binding_1_cs[uint((base + 12u))] = 3u;
        } else {
            _group_0_binding_1_cs[uint((base + 12u))] = 4u;
        }
    }
    local = false;
    if (false) {
        int _e162 = cursor;
        cursor = (_e162 + 1);
        local = (int(((floatBitsToUint((value_6 + float(_e162))) & 2147483647u) > 2139095040u)) != 0);
    }
    bool _e175 = local;
    _group_0_binding_1_cs[uint((base + 13u))] = uint(_e175);
    int _e181 = cursor;
    _group_0_binding_1_cs[uint((base + 14u))] = uint(_e181);
    _group_0_binding_1_cs[uint((base + 15u))] = uint(int(((floatBitsToUint(float(3)) & 2147483647u) < 2139095040u)));
    _group_0_binding_1_cs[uint((base + 16u))] = uint(int(((floatBitsToUint(0.0) & 2147483648u) != 0u)));
    _group_0_binding_1_cs[uint((base + 17u))] = uint(int(((floatBitsToUint(-(0.0)) & 2147483648u) != 0u)));
    int _e227 = sign_value(-(0.0));
    _group_0_binding_1_cs[uint((base + 18u))] = uint(_e227);
    local_1 = 2139095040u;
    uint _e235 = local_1;
    _group_0_binding_1_cs[uint((base + 19u))] = uint(int(((floatBitsToUint(uintBitsToFloat(_e235)) & 2147483647u) < 2139095040u)));
    local_2 = 2139095040u;
    uint _e250 = local_2;
    _group_0_binding_1_cs[uint((base + 20u))] = uint(int(((floatBitsToUint(uintBitsToFloat(_e250)) & 2147483647u) == 2139095040u)));
    local_3 = 4286578689u;
    uint _e265 = local_3;
    _group_0_binding_1_cs[uint((base + 21u))] = uint(int(((floatBitsToUint(uintBitsToFloat(_e265)) & 2147483647u) > 2139095040u)));
    local_4 = 4286578689u;
    uint _e280 = local_4;
    _group_0_binding_1_cs[uint((base + 22u))] = uint(int(((floatBitsToUint(uintBitsToFloat(_e280)) & 2147483648u) != 0u)));
    _group_0_binding_1_cs[uint((base + 23u))] = uint(int(((floatBitsToUint(value_6) & 2147483647u) < 2139095040u)));
    _group_0_binding_1_cs[uint((base + 24u))] = uint(int(((floatBitsToUint(value_6) & 2147483647u) == 2139095040u)));
    _group_0_binding_1_cs[uint((base + 25u))] = uint(int(((floatBitsToUint(value_6) & 2147483647u) > 2139095040u)));
    _group_0_binding_1_cs[uint((base + 26u))] = uint(int(((floatBitsToUint(value_6) & 2147483648u) != 0u)));
    _group_0_binding_1_cs[uint((base + 27u))] = uint(int(((floatBitsToUint(float(3)) & 2147483647u) < 2139095040u)));
    _group_0_binding_1_cs[uint((base + 28u))] = uint(int(((floatBitsToUint(float(0u)) & 2147483647u) == 2139095040u)));
    _group_0_binding_1_cs[uint((base + 29u))] = uint(int(((floatBitsToUint(float(true)) & 2147483647u) > 2139095040u)));
    _group_0_binding_1_cs[uint((base + 30u))] = uint(int(((floatBitsToUint(float(-(3))) & 2147483648u) != 0u)));
    alias_cursor = 0;
    int _e392 = alias_cursor;
    alias_cursor = (_e392 + 1);
    uint _e399 = _group_0_binding_0_cs[uint((index + uint(_e392)))];
    _group_0_binding_1_cs[uint((base + 31u))] = uint(int(((floatBitsToUint(uintBitsToFloat(_e399)) & 2147483648u) != 0u)));
    int _e412 = alias_cursor;
    _group_0_binding_1_cs[uint((base + 32u))] = uint(_e412);
}

