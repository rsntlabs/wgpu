#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 1, local_size_y = 1, local_size_z = 1) in;

layout(std430) buffer type_2_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) readonly buffer type_2_block_1Compute { uint _group_0_binding_1_cs[]; };

layout(std430) readonly buffer type_2_block_2Compute { uint _group_0_binding_2_cs[]; };


void main() {
    uint output_[2] = uint[2](0u, 0u);
    uint first[2] = uint[2](0u, 0u);
    uint second[2] = uint[2](0u, 0u);
    uint local = 0u;
    uint selected[2] = uint[2](0u, 0u);
    uint local_1 = 0u;
    uint local_2 = 0u;
    uint saved[2] = uint[2](0u, 0u);
    uint local_3 = 0u;
    uint local_4 = 0u;
    uint local_5 = 0u;
    uint local_6 = 0u;
    uint local_7 = 0u;
    uint local_8 = 0u;
    uint local_9[2] = uint[2](0u, 0u);
    uint local_10 = 0u;
    uint values[2] = uint[2](0u, 0u);
    uint fallback = 0u;
    bool local_11 = false;
    uint local_12 = 0u;
    uint local_13 = 0u;
    uint local_14 = 0u;
    uint values_1[2] = uint[2](0u, 0u);
    uint fallback_1 = 0u;
    bool local_15 = false;
    uint local_16 = 0u;
    uint local_17 = 0u;
    uint local_18 = 0u;
    uint values_2[2] = uint[2](0u, 0u);
    uint fallback_2 = 0u;
    bool local_19 = false;
    uint local_20 = 0u;
    uint local_21 = 0u;
    uint local_22 = 0u;
    uint local_23[2] = uint[2](0u, 0u);
    uint local_24 = 0u;
    uint local_25[2] = uint[2](0u, 0u);
    uint local_26[2] = uint[2](0u, 0u);
    uint local_27[2] = uint[2](0u, 0u);
    uint local_28[2] = uint[2](0u, 0u);
    uint local_29[2] = uint[2](0u, 0u);
    uint local_30 = 0u;
    uint local_31[2] = uint[2](0u, 0u);
    uint local_32[2] = uint[2](0u, 0u);
    uint local_33 = 0u;
    uint local_34[2] = uint[2](0u, 0u);
    uint local_35 = 0u;
    uint local_36[2] = uint[2](0u, 0u);
    uint local_37[2] = uint[2](0u, 0u);
    uint local_38 = 0u;
    uint local_39[2] = uint[2](0u, 0u);
    uint local_40[2] = uint[2](0u, 0u);
    uint local_41 = 0u;
    uint local_42[2] = uint[2](0u, 0u);
    uint local_43 = 0u;
    uint local_44[2] = uint[2](0u, 0u);
    uint local_45[2] = uint[2](0u, 0u);
    uint local_46 = 0u;
    uint local_47 = 0u;
    uint local_48 = 0u;
    uint local_49[2] = uint[2](0u, 0u);
    uint local_50 = 0u;
    output_ = uint[2](0u, 0u);
    output_[0] = 2u;
    output_[1] = 0u;
    first = uint[2](0u, 0u);
    first[0] = 3u;
    first[1] = 0u;
    second = uint[2](0u, 0u);
    second[0] = 4u;
    second[1] = 0u;
    uint _e19[2] = output_;
    local = uint(0);
    local_23 = _e19;
    uint _e24 = local;
    uint _e26 = local_23[1];
    local_23[1] = (_e26 + _e24);
    uint _e30 = local_23[0];
    local_24 = uint(_e30);
    uint _e34 = local_23[1];
    uint choice = _group_0_binding_0_cs[uint(_e34)];
    selected = uint[2](0u, 0u);
    selected[0] = 1u;
    if ((choice == 1u)) {
        uint _e46[2] = first;
        local_1 = uint(1);
        uint _e51 = local_1;
        uint _e53 = local_25[1];
        local_25[1] = (_e53 + _e51);
        selected = _e46;
    } else {
        if ((choice == 2u)) {
            uint _e60[2] = second;
            local_2 = uint(1);
            uint _e65 = local_2;
            uint _e67 = local_26[1];
            local_26[1] = (_e67 + _e65);
            selected = _e60;
        }
    }
    uint _e72[2] = selected;
    saved = _e72;
    local_27 = uint[2](0u, 0u);
    local_27[0] = 1u;
    uint _e78[2] = local_27;
    selected = _e78;
    uint _e79[2] = selected;
    local_28 = _e79;
    uint _e82 = local_28[0];
    uint _e86[2] = output_;
    local_3 = uint(1);
    local_29 = _e86;
    uint _e91 = local_3;
    uint _e93 = local_29[1];
    local_29[1] = (_e93 + _e91);
    uint _e97 = local_29[0];
    local_30 = uint(_e97);
    uint _e101 = local_29[1];
    _group_0_binding_0_cs[uint(_e101)] = uint((_e82 != 1u));
    uint _e105[2] = saved;
    fallback = 0u;
    local_11 = false;
    local_12 = 0u;
    local_13 = 0u;
    local_14 = 0u;
    values = _e105;
    fallback = 17u;
    uint _e120[2] = values;
    local_31 = _e120;
    uint _e123 = local_31[0];
    local_11 = (_e123 != 1u);
    bool _e127 = local_11;
    if (_e127) {
        uint _e128[2] = values;
        local_12 = uint(0);
        local_32 = _e128;
        uint _e133 = local_12;
        uint _e135 = local_32[1];
        local_32[1] = (_e135 + _e133);
        uint _e139 = local_32[0];
        uint _e142 = local_32[1];
        uint _e143 = uint(_e142);
        local_33 = 0u;
        switch(uint(_e139)) {
            case 4u: {
                uint _e148 = _group_0_binding_2_cs[_e143];
                local_33 = _e148;
                break;
            }
            case 3u: {
                uint _e151 = _group_0_binding_1_cs[_e143];
                local_33 = _e151;
                break;
            }
            default: {
                break;
            }
        }
        uint _e152 = local_33;
        local_14 = _e152;
        uint _e154 = local_14;
        local_13 = _e154;
    } else {
        uint _e156 = fallback;
        local_13 = _e156;
    }
    uint _e159 = local_13;
    uint _e160[2] = output_;
    local_4 = uint(2);
    local_34 = _e160;
    uint _e165 = local_4;
    uint _e167 = local_34[1];
    local_34[1] = (_e167 + _e165);
    uint _e171 = local_34[0];
    local_35 = uint(_e171);
    uint _e175 = local_34[1];
    _group_0_binding_0_cs[uint(_e175)] = _e159;
    uint _e178[2] = saved;
    local_36 = _e178;
    uint _e181 = local_36[0];
    uint _e185[2] = output_;
    local_5 = uint(3);
    local_37 = _e185;
    uint _e190 = local_5;
    uint _e192 = local_37[1];
    local_37[1] = (_e192 + _e190);
    uint _e196 = local_37[0];
    local_38 = uint(_e196);
    uint _e200 = local_37[1];
    _group_0_binding_0_cs[uint(_e200)] = uint((_e181 == 1u));
    if ((choice != 0u)) {
        uint _e206[2] = first;
        local_9 = _e206;
        local_8 = 0u;
        local_7 = 1u;
    } else {
        local_8 = 0u;
        local_7 = 0u;
    }
    fallback_1 = 0u;
    local_15 = false;
    local_16 = 0u;
    local_17 = 0u;
    local_18 = 0u;
    uint _e227 = local_7;
    if ((_e227 != 0u)) {
        uint _e231[2] = local_9;
        values_1 = _e231;
    } else {
        values_1 = uint[2](0u, 0u);
        values_1[0] = 1u;
    }
    uint _e238 = local_8;
    uint _e241 = values_1[1];
    values_1[1] = (_e241 + _e238);
    fallback_1 = 19u;
    uint _e247[2] = values_1;
    local_39 = _e247;
    uint _e250 = local_39[0];
    local_15 = (_e250 != 1u);
    bool _e254 = local_15;
    if (_e254) {
        uint _e255[2] = values_1;
        local_16 = uint(0);
        local_40 = _e255;
        uint _e260 = local_16;
        uint _e262 = local_40[1];
        local_40[1] = (_e262 + _e260);
        uint _e266 = local_40[0];
        uint _e269 = local_40[1];
        local_41 = 0u;
        switch(uint(_e266)) {
            case 3u: {
                uint _e275 = _group_0_binding_1_cs[uint(_e269)];
                local_41 = _e275;
                break;
            }
            default: {
                break;
            }
        }
        uint _e276 = local_41;
        local_18 = _e276;
        uint _e278 = local_18;
        local_17 = _e278;
    } else {
        uint _e280 = fallback_1;
        local_17 = _e280;
    }
    uint _e283 = local_17;
    uint _e284[2] = output_;
    local_6 = uint(4);
    local_42 = _e284;
    uint _e289 = local_6;
    uint _e291 = local_42[1];
    local_42[1] = (_e291 + _e289);
    uint _e295 = local_42[0];
    local_43 = uint(_e295);
    uint _e299 = local_42[1];
    _group_0_binding_0_cs[uint(_e299)] = _e283;
    fallback_2 = 0u;
    local_19 = false;
    local_20 = 0u;
    local_21 = 0u;
    local_22 = 0u;
    values_2 = uint[2](0u, 0u);
    values_2[0] = 1u;
    fallback_2 = 23u;
    uint _e319[2] = values_2;
    local_44 = _e319;
    uint _e322 = local_44[0];
    local_19 = (_e322 != 1u);
    bool _e326 = local_19;
    if (_e326) {
        uint _e327[2] = values_2;
        local_20 = uint(0);
        local_45 = _e327;
        uint _e332 = local_20;
        uint _e334 = local_45[1];
        local_45[1] = (_e334 + _e332);
        uint _e338 = local_45[0];
        local_46 = uint(_e338);
        uint _e342 = local_45[1];
        local_47 = uint(_e342);
        local_48 = 0u;
        uint _e347 = local_48;
        local_22 = _e347;
        uint _e349 = local_22;
        local_21 = _e349;
    } else {
        uint _e351 = fallback_2;
        local_21 = _e351;
    }
    uint _e354 = local_21;
    uint _e355[2] = output_;
    local_10 = uint(5);
    local_49 = _e355;
    uint _e360 = local_10;
    uint _e362 = local_49[1];
    local_49[1] = (_e362 + _e360);
    uint _e366 = local_49[0];
    local_50 = uint(_e366);
    uint _e370 = local_49[1];
    _group_0_binding_0_cs[uint(_e370)] = _e354;
}

