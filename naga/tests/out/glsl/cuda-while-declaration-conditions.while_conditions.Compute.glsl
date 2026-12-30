#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

layout(std430) readonly buffer type_2_block_0Compute { int _group_0_binding_0_cs[]; };

layout(std430) buffer type_3_block_1Compute { uint _group_0_binding_1_cs[]; };


uint _naga_fabsf(uint input_bits) {
    uint _e2 = (input_bits & 2147483647u);
    return ((_e2 > 2139095040u) ? 2143289344u : _e2);
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    uint input_[2] = uint[2](0u, 0u);
    uint output_[2] = uint[2](0u, 0u);
    int cursor = 0;
    int total = 0;
    int entry = 0;
    int inferred_cursor = 0;
    int inferred_total = 0;
    int entry_1 = 0;
    int early_cursor = 0;
    int first = 0;
    int entry_2 = 0;
    int repeat = 0;
    int fixed_ = 0;
    int entry_3 = 0;
    int nested = 0;
    int entry_4 = 0;
    int entry_5 = 0;
    int false_count = 0;
    int stopped = 0;
    float fraction = 0.0;
    uint input_1[2] = uint[2](0u, 0u);
    uint offset = 0u;
    uint local = 0u;
    int local_1 = 0;
    uint input_2[2] = uint[2](0u, 0u);
    uint offset_1 = 0u;
    uint local_2 = 0u;
    int local_3 = 0;
    uint input_3[2] = uint[2](0u, 0u);
    uint offset_2 = 0u;
    uint local_4 = 0u;
    int local_5 = 0;
    uint local_6[2] = uint[2](0u, 0u);
    uint local_7 = 0u;
    uint local_8[2] = uint[2](0u, 0u);
    uint local_9 = 0u;
    uint local_10[2] = uint[2](0u, 0u);
    uint local_11 = 0u;
    uint local_12[2] = uint[2](0u, 0u);
    uint local_13 = 0u;
    uint local_14[2] = uint[2](0u, 0u);
    uint local_15 = 0u;
    uint local_16[2] = uint[2](0u, 0u);
    uint local_17 = 0u;
    uint local_18[2] = uint[2](0u, 0u);
    uint local_19 = 0u;
    uint local_20[2] = uint[2](0u, 0u);
    uint local_21 = 0u;
    uint local_22[2] = uint[2](0u, 0u);
    uint local_23 = 0u;
    uint local_24[2] = uint[2](0u, 0u);
    uint local_25 = 0u;
    uint local_26[2] = uint[2](0u, 0u);
    uint local_27 = 0u;
    uint local_28[2] = uint[2](0u, 0u);
    uint local_29 = 0u;
    uint local_30[2] = uint[2](0u, 0u);
    uint local_31 = 0u;
    uint local_32[2] = uint[2](0u, 0u);
    uint local_33 = 0u;
    uint local_34[2] = uint[2](0u, 0u);
    uint local_35 = 0u;
    uint local_36[2] = uint[2](0u, 0u);
    uint local_37 = 0u;
    input_ = uint[2](0u, 0u);
    input_[0] = 2u;
    input_[1] = 0u;
    output_ = uint[2](0u, 0u);
    output_[0] = 3u;
    output_[1] = 0u;
    uint lane = (threadIdx.x + (blockIdx.x * 4u));
    if ((lane >= 4u)) {
        return;
    }
    uint offset_3 = (lane * 4u);
    uint base = (4u + (lane * 12u));
    cursor = 0;
    total = 0;
    while(true) {
        uint _e32[2] = input_;
        offset = 0u;
        local = 0u;
        local_1 = 0;
        input_1 = _e32;
        offset = offset_3;
        uint _e42[2] = input_1;
        int _e43 = cursor;
        cursor = (_e43 + 1);
        uint _e47 = offset;
        local = uint((_e47 + uint(_e43)));
        local_6 = _e42;
        uint _e52 = local;
        uint _e54 = local_6[1];
        local_6[1] = (_e54 + _e52);
        uint _e58 = local_6[0];
        local_7 = uint(_e58);
        uint _e62 = local_6[1];
        int _e66 = _group_0_binding_0_cs[uint(_e62)];
        local_1 = _e66;
        int _e68 = local_1;
        entry = _e68;
        int _e70 = entry;
        if ((_e70 != 0)) {
        } else {
            break;
        }
        {
            int _e73 = entry;
            if ((_e73 == 1)) {
                entry = 99;
                continue;
            }
            int _e77 = entry;
            int _e78 = total;
            total = (_e78 + _e77);
        }
    }
    int _e80 = total;
    uint _e83[2] = output_;
    local_8 = _e83;
    uint _e86 = local_8[1];
    local_8[1] = (_e86 + base);
    uint _e90 = local_8[0];
    local_9 = uint(_e90);
    uint _e94 = local_8[1];
    _group_0_binding_1_cs[uint(_e94)] = uint(_e80);
    int _e98 = cursor;
    uint _e100[2] = output_;
    local_10 = _e100;
    uint _e106 = local_10[1];
    local_10[1] = (_e106 + uint((base + 1u)));
    uint _e110 = local_10[0];
    local_11 = uint(_e110);
    uint _e114 = local_10[1];
    _group_0_binding_1_cs[uint(_e114)] = uint(_e98);
    inferred_cursor = 0;
    inferred_total = 0;
    while(true) {
        uint _e122[2] = input_;
        offset_1 = 0u;
        local_2 = 0u;
        local_3 = 0;
        input_2 = _e122;
        offset_1 = offset_3;
        uint _e132[2] = input_2;
        int _e133 = inferred_cursor;
        inferred_cursor = (_e133 + 1);
        uint _e137 = offset_1;
        local_2 = uint((_e137 + uint(_e133)));
        local_12 = _e132;
        uint _e142 = local_2;
        uint _e144 = local_12[1];
        local_12[1] = (_e144 + _e142);
        uint _e148 = local_12[0];
        local_13 = uint(_e148);
        uint _e152 = local_12[1];
        int _e156 = _group_0_binding_0_cs[uint(_e152)];
        local_3 = _e156;
        int _e158 = local_3;
        entry_1 = _e158;
        int _e160 = entry_1;
        if ((_e160 != 0)) {
        } else {
            break;
        }
        {
            int _e163 = entry_1;
            switch(_e163) {
                case 1: {
                    entry_1 = 77;
                    continue;
                }
                default: {
                    int _e165 = entry_1;
                    int _e166 = inferred_total;
                    inferred_total = (_e166 + _e165);
                    break;
                }
            }
        }
    }
    int _e168 = inferred_total;
    uint _e170[2] = output_;
    local_14 = _e170;
    uint _e176 = local_14[1];
    local_14[1] = (_e176 + uint((base + 2u)));
    uint _e180 = local_14[0];
    local_15 = uint(_e180);
    uint _e184 = local_14[1];
    _group_0_binding_1_cs[uint(_e184)] = uint(_e168);
    int _e187 = inferred_cursor;
    uint _e189[2] = output_;
    local_16 = _e189;
    uint _e195 = local_16[1];
    local_16[1] = (_e195 + uint((base + 3u)));
    uint _e199 = local_16[0];
    local_17 = uint(_e199);
    uint _e203 = local_16[1];
    _group_0_binding_1_cs[uint(_e203)] = uint(_e187);
    early_cursor = 0;
    first = 0;
    while(true) {
        uint _e211[2] = input_;
        offset_2 = 0u;
        local_4 = 0u;
        local_5 = 0;
        input_3 = _e211;
        offset_2 = offset_3;
        uint _e221[2] = input_3;
        int _e222 = early_cursor;
        early_cursor = (_e222 + 1);
        uint _e226 = offset_2;
        local_4 = uint((_e226 + uint(_e222)));
        local_18 = _e221;
        uint _e231 = local_4;
        uint _e233 = local_18[1];
        local_18[1] = (_e233 + _e231);
        uint _e237 = local_18[0];
        local_19 = uint(_e237);
        uint _e241 = local_18[1];
        int _e245 = _group_0_binding_0_cs[uint(_e241)];
        local_5 = _e245;
        int _e247 = local_5;
        entry_2 = _e247;
        int _e249 = entry_2;
        if ((_e249 != 0)) {
        } else {
            break;
        }
        {
            int _e252 = entry_2;
            first = _e252;
            break;
        }
    }
    int _e253 = first;
    uint _e255[2] = output_;
    local_20 = _e255;
    uint _e261 = local_20[1];
    local_20[1] = (_e261 + uint((base + 4u)));
    uint _e265 = local_20[0];
    local_21 = uint(_e265);
    uint _e269 = local_20[1];
    _group_0_binding_1_cs[uint(_e269)] = uint(_e253);
    int _e272 = early_cursor;
    uint _e274[2] = output_;
    local_22 = _e274;
    uint _e280 = local_22[1];
    local_22[1] = (_e280 + uint((base + 5u)));
    uint _e284 = local_22[0];
    local_23 = uint(_e284);
    uint _e288 = local_22[1];
    _group_0_binding_1_cs[uint(_e288)] = uint(_e272);
    repeat = 0;
    while(true) {
        fixed_ = 1;
        int _e295 = fixed_;
        if ((_e295 != 0)) {
        } else {
            break;
        }
        {
            int _e298 = fixed_;
            int _e299 = repeat;
            repeat = (_e299 + _e298);
            int _e301 = repeat;
            if ((_e301 == 2)) {
                break;
            }
        }
    }
    int _e304 = repeat;
    uint _e306[2] = output_;
    local_24 = _e306;
    uint _e312 = local_24[1];
    local_24[1] = (_e312 + uint((base + 6u)));
    uint _e316 = local_24[0];
    local_25 = uint(_e316);
    uint _e320 = local_24[1];
    _group_0_binding_1_cs[uint(_e320)] = uint(_e304);
    entry_3 = 50;
    nested = 0;
    while(true) {
        uint _e328[2] = input_;
        local_26 = _e328;
        uint _e331 = local_26[1];
        local_26[1] = (_e331 + offset_3);
        uint _e335 = local_26[0];
        local_27 = uint(_e335);
        uint _e339 = local_26[1];
        int _e343 = _group_0_binding_0_cs[uint(_e339)];
        entry_4 = _e343;
        int _e345 = entry_4;
        if ((_e345 != 0)) {
        } else {
            break;
        }
        {
            {
                entry_5 = 9;
                int _e350 = entry_5;
                int _e351 = nested;
                nested = (_e351 + _e350);
            }
            int _e353 = entry_4;
            int _e354 = nested;
            nested = (_e354 + _e353);
            break;
        }
    }
    int _e356 = nested;
    uint _e358[2] = output_;
    local_28 = _e358;
    uint _e364 = local_28[1];
    local_28[1] = (_e364 + uint((base + 7u)));
    uint _e368 = local_28[0];
    local_29 = uint(_e368);
    uint _e372 = local_28[1];
    _group_0_binding_1_cs[uint(_e372)] = uint(_e356);
    int _e375 = entry_3;
    uint _e377[2] = output_;
    local_30 = _e377;
    uint _e383 = local_30[1];
    local_30[1] = (_e383 + uint((base + 8u)));
    uint _e387 = local_30[0];
    local_31 = uint(_e387);
    uint _e391 = local_30[1];
    _group_0_binding_1_cs[uint(_e391)] = uint(_e375);
    false_count = 0;
    while(true) {
        int _e396 = false_count;
        false_count = (_e396 + 1);
        stopped = 0;
        int _e401 = stopped;
        if ((_e401 != 0)) {
        } else {
            break;
        }
        {
            int _e404 = total;
            total = (_e404 + 1);
        }
    }
    int _e407 = false_count;
    uint _e409[2] = output_;
    local_32 = _e409;
    uint _e415 = local_32[1];
    local_32[1] = (_e415 + uint((base + 9u)));
    uint _e419 = local_32[0];
    local_33 = uint(_e419);
    uint _e423 = local_32[1];
    _group_0_binding_1_cs[uint(_e423)] = uint(_e407);
    while(true) {
        fraction = 0.5;
        float _e428 = fraction;
        uint _e430 = _naga_fabsf(floatBitsToUint(_e428));
        if ((_e430 != 0u)) {
        } else {
            break;
        }
        {
            int _e433 = total;
            total = (_e433 + 1);
            break;
        }
    }
    int _e436 = total;
    uint _e438[2] = output_;
    local_34 = _e438;
    uint _e444 = local_34[1];
    local_34[1] = (_e444 + uint((base + 10u)));
    uint _e448 = local_34[0];
    local_35 = uint(_e448);
    uint _e452 = local_34[1];
    _group_0_binding_1_cs[uint(_e452)] = uint(_e436);
    int _e455 = cursor;
    int _e456 = inferred_cursor;
    int _e458 = early_cursor;
    int _e460 = false_count;
    uint _e463[2] = output_;
    local_36 = _e463;
    uint _e469 = local_36[1];
    local_36[1] = (_e469 + uint((base + 11u)));
    uint _e473 = local_36[0];
    local_37 = uint(_e473);
    uint _e477 = local_36[1];
    _group_0_binding_1_cs[uint(_e477)] = uint((((_e455 + _e456) + _e458) + _e460));
}

