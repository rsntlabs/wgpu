#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

const bool Safe = true;

layout(std430) buffer type_3_block_0Compute { uint _group_0_binding_0_cs[]; };


int choose_noexcept(int value_1) {
    return (10 + value_1);
}

int choose_noexcept_1(uint value_2) {
    return (20 + int(value_2));
}

uint combined_noexcept(uint a, uint b) {
    return ((((a & 65535u) + (b & 65535u)) & 65535u) | (((((a >> 16u) & 65535u) + ((b >> 16u) & 65535u)) & 65535u) << 16u));
}

int skipped_noexcept() {
    bool local_3 = false;
    return 7;
}

int converted_noexcept() {
    return 9;
}

int false_noexcept() {
    return 13;
}

int reverse_noexcept() {
    return 14;
}

int default_noexcept(int value_3) {
    return (value_3 + 4);
}

int float_bool_noexcept() {
    return 15;
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    int value = 0;
    bool local = false;
    bool local_1 = false;
    int local_2 = 0;
    int amount = 0;
    int old = 0;
    int amount_1 = 0;
    int old_1 = 0;
    uint scale = 0u;
    uint scale_1 = 0u;
    int amount_2 = 0;
    int old_2 = 0;
    int amount_3 = 0;
    int old_3 = 0;
    int amount_4 = 0;
    int old_4 = 0;
    int amount_5 = 0;
    int old_5 = 0;
    int amount_6 = 0;
    int old_6 = 0;
    uint lane = threadIdx.x;
    uint base = (4u + (lane * 18u));
    value = (int(lane) + 1);
    amount = 0;
    old = 0;
    amount = 2;
    int _e16 = value;
    old = _e16;
    int _e18 = amount;
    int _e19 = value;
    value = (_e19 + _e18);
    int _e21 = old;
    _group_0_binding_0_cs[base] = uint(_e21);
    amount_1 = 0;
    old_1 = 0;
    amount_1 = 5;
    int _e31 = value;
    old_1 = _e31;
    int _e33 = amount_1;
    int _e34 = value;
    value = (_e34 + _e33);
    int _e36 = old_1;
    _group_0_binding_0_cs[uint((base + 1u))] = uint(_e36);
    int _e42 = value;
    _group_0_binding_0_cs[uint((base + 2u))] = uint(_e42);
    int _e49 = choose_noexcept(1);
    _group_0_binding_0_cs[uint((base + 3u))] = uint(_e49);
    int _e56 = choose_noexcept_1(1u);
    _group_0_binding_0_cs[uint((base + 4u))] = uint(_e56);
    scale = 0u;
    scale = 3u;
    int _e66 = value;
    value = (_e66 + 1);
    uint _e70 = scale;
    scale_1 = 0u;
    scale_1 = 5u;
    int _e76 = value;
    value = (_e76 + 1);
    uint _e80 = scale_1;
    uint _e82 = combined_noexcept((uint(_e66) * _e70), (uint(_e76) * _e80));
    _group_0_binding_0_cs[uint((base + 5u))] = _e82;
    int _e87 = value;
    _group_0_binding_0_cs[uint((base + 6u))] = uint(_e87);
    local = false;
    if (false) {
        amount_2 = 0;
        old_2 = 0;
        amount_2 = 2;
        int _e101 = value;
        old_2 = _e101;
        int _e103 = amount_2;
        int _e104 = value;
        value = (_e104 + _e103);
        int _e106 = old_2;
        local = (_e106 != 0);
    }
    local_1 = true;
    if (true) {
    } else {
        amount_3 = 0;
        old_3 = 0;
        amount_3 = 2;
        int _e117 = value;
        old_3 = _e117;
        int _e119 = amount_3;
        int _e120 = value;
        value = (_e120 + _e119);
        int _e122 = old_3;
        local_1 = (_e122 != 0);
    }
    if (((lane & 1u) == 0u)) {
        amount_4 = 0;
        old_4 = 0;
        amount_4 = 2;
        int _e135 = value;
        old_4 = _e135;
        int _e137 = amount_4;
        int _e138 = value;
        value = (_e138 + _e137);
        int _e140 = old_4;
        local_2 = _e140;
    } else {
        amount_5 = 0;
        old_5 = 0;
        amount_5 = 3;
        int _e148 = value;
        old_5 = _e148;
        int _e150 = amount_5;
        int _e151 = value;
        value = (_e151 + _e150);
        int _e153 = old_5;
        local_2 = _e153;
    }
    int _e155 = value;
    _group_0_binding_0_cs[uint((base + 7u))] = uint(_e155);
    amount_6 = 0;
    old_6 = 0;
    amount_6 = 2;
    int _e167 = value;
    old_6 = _e167;
    int _e169 = amount_6;
    int _e170 = value;
    value = (_e170 + _e169);
    int _e172 = value;
    _group_0_binding_0_cs[uint((base + 8u))] = uint(_e172);
    int _e178 = value;
    _group_0_binding_0_cs[uint((base + 9u))] = uint((_e178 + 1));
    int _e186 = value;
    _group_0_binding_0_cs[uint((base + 10u))] = uint((_e186 + 2));
    int _e194 = value;
    _group_0_binding_0_cs[uint((base + 11u))] = uint((_e194 + 3));
    int _e202 = skipped_noexcept();
    _group_0_binding_0_cs[uint((base + 12u))] = uint(_e202);
    int _e208 = converted_noexcept();
    _group_0_binding_0_cs[uint((base + 13u))] = uint(_e208);
    int _e214 = false_noexcept();
    _group_0_binding_0_cs[uint((base + 14u))] = uint(_e214);
    int _e220 = reverse_noexcept();
    _group_0_binding_0_cs[uint((base + 15u))] = uint(_e220);
    int _e227 = default_noexcept(3);
    _group_0_binding_0_cs[uint((base + 16u))] = uint(_e227);
    int _e233 = float_bool_noexcept();
    _group_0_binding_0_cs[uint((base + 17u))] = uint(_e233);
}

