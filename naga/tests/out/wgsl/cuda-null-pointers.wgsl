@group(0) @binding(0)
var<storage, read_write> output_1: array<u32>;
@group(0) @binding(1)
var<storage> first_1: array<u32>;
@group(0) @binding(2)
var<storage> second_1: array<u32>;

@compute @workgroup_size(1, 1, 1)
fn nullable() {
    var output: array<u32, 2>;
    var first: array<u32, 2>;
    var second: array<u32, 2>;
    var local: u32;
    var selected: array<u32, 2>;
    var local_1: u32;
    var local_2: u32;
    var saved: array<u32, 2>;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;
    var local_6: u32;
    var local_7: u32;
    var local_8: u32;
    var local_9: array<u32, 2>;
    var local_10: u32;
    var values: array<u32, 2>;
    var fallback: u32;
    var local_11: bool;
    var local_12: u32;
    var local_13: u32;
    var local_14: u32;
    var values_1: array<u32, 2>;
    var fallback_1: u32;
    var local_15: bool;
    var local_16: u32;
    var local_17: u32;
    var local_18: u32;
    var values_2: array<u32, 2>;
    var fallback_2: u32;
    var local_19: bool;
    var local_20: u32;
    var local_21: u32;
    var local_22: u32;
    var local_23: array<u32, 2>;
    var local_24: u32;
    var local_25: array<u32, 2>;
    var local_26: array<u32, 2>;
    var local_27: array<u32, 2>;
    var local_28: array<u32, 2>;
    var local_29: array<u32, 2>;
    var local_30: u32;
    var local_31: array<u32, 2>;
    var local_32: array<u32, 2>;
    var local_33: u32;
    var local_34: array<u32, 2>;
    var local_35: u32;
    var local_36: array<u32, 2>;
    var local_37: array<u32, 2>;
    var local_38: u32;
    var local_39: array<u32, 2>;
    var local_40: array<u32, 2>;
    var local_41: u32;
    var local_42: array<u32, 2>;
    var local_43: u32;
    var local_44: array<u32, 2>;
    var local_45: array<u32, 2>;
    var local_46: u32;
    var local_47: u32;
    var local_48: u32;
    var local_49: array<u32, 2>;
    var local_50: u32;

    output = array<u32, 2>();
    output[0] = 2u;
    output[1] = 0u;
    first = array<u32, 2>();
    first[0] = 3u;
    first[1] = 0u;
    second = array<u32, 2>();
    second[0] = 4u;
    second[1] = 0u;
    let _e19 = output;
    local = u32(0i);
    local_23 = _e19;
    let _e24 = local;
    let _e26 = local_23[1];
    local_23[1] = (_e26 + _e24);
    let _e30 = local_23[0];
    local_24 = u32(_e30);
    let _e34 = local_23[1];
    let choice = output_1[u32(_e34)];
    selected = array<u32, 2>();
    selected[0] = 1u;
    if (choice == 1u) {
        let _e46 = first;
        local_1 = u32(1i);
        let _e51 = local_1;
        let _e53 = local_25[1];
        local_25[1] = (_e53 + _e51);
        selected = _e46;
    } else {
        if (choice == 2u) {
            let _e60 = second;
            local_2 = u32(1i);
            let _e65 = local_2;
            let _e67 = local_26[1];
            local_26[1] = (_e67 + _e65);
            selected = _e60;
        }
    }
    let _e72 = selected;
    saved = _e72;
    local_27 = array<u32, 2>();
    local_27[0] = 1u;
    let _e78 = local_27;
    selected = _e78;
    let _e79 = selected;
    local_28 = _e79;
    let _e82 = local_28[0];
    let _e86 = output;
    local_3 = u32(1i);
    local_29 = _e86;
    let _e91 = local_3;
    let _e93 = local_29[1];
    local_29[1] = (_e93 + _e91);
    let _e97 = local_29[0];
    local_30 = u32(_e97);
    let _e101 = local_29[1];
    output_1[u32(_e101)] = u32((_e82 != 1u));
    let _e105 = saved;
    fallback = u32();
    local_11 = bool();
    local_12 = u32();
    local_13 = u32();
    local_14 = u32();
    values = _e105;
    fallback = 17u;
    let _e120 = values;
    local_31 = _e120;
    let _e123 = local_31[0];
    local_11 = (_e123 != 1u);
    let _e127 = local_11;
    if _e127 {
        let _e128 = values;
        local_12 = u32(0i);
        local_32 = _e128;
        let _e133 = local_12;
        let _e135 = local_32[1];
        local_32[1] = (_e135 + _e133);
        let _e139 = local_32[0];
        let _e142 = local_32[1];
        let _e143 = u32(_e142);
        local_33 = u32();
        switch u32(_e139) {
            case 4u: {
                let _e148 = second_1[_e143];
                local_33 = _e148;
            }
            case 3u: {
                let _e151 = first_1[_e143];
                local_33 = _e151;
            }
            default: {
            }
        }
        let _e152 = local_33;
        local_14 = _e152;
        let _e154 = local_14;
        local_13 = _e154;
    } else {
        let _e156 = fallback;
        local_13 = _e156;
    }
    let _e159 = local_13;
    let _e160 = output;
    local_4 = u32(2i);
    local_34 = _e160;
    let _e165 = local_4;
    let _e167 = local_34[1];
    local_34[1] = (_e167 + _e165);
    let _e171 = local_34[0];
    local_35 = u32(_e171);
    let _e175 = local_34[1];
    output_1[u32(_e175)] = _e159;
    let _e178 = saved;
    local_36 = _e178;
    let _e181 = local_36[0];
    let _e185 = output;
    local_5 = u32(3i);
    local_37 = _e185;
    let _e190 = local_5;
    let _e192 = local_37[1];
    local_37[1] = (_e192 + _e190);
    let _e196 = local_37[0];
    local_38 = u32(_e196);
    let _e200 = local_37[1];
    output_1[u32(_e200)] = u32((_e181 == 1u));
    if (choice != 0u) {
        let _e206 = first;
        local_9 = _e206;
        local_8 = 0u;
        local_7 = 1u;
    } else {
        local_8 = 0u;
        local_7 = 0u;
    }
    fallback_1 = u32();
    local_15 = bool();
    local_16 = u32();
    local_17 = u32();
    local_18 = u32();
    let _e227 = local_7;
    if (_e227 != 0u) {
        let _e231 = local_9;
        values_1 = _e231;
    } else {
        values_1 = array<u32, 2>();
        values_1[0] = 1u;
    }
    let _e238 = local_8;
    let _e241 = values_1[1];
    values_1[1] = (_e241 + _e238);
    fallback_1 = 19u;
    let _e247 = values_1;
    local_39 = _e247;
    let _e250 = local_39[0];
    local_15 = (_e250 != 1u);
    let _e254 = local_15;
    if _e254 {
        let _e255 = values_1;
        local_16 = u32(0i);
        local_40 = _e255;
        let _e260 = local_16;
        let _e262 = local_40[1];
        local_40[1] = (_e262 + _e260);
        let _e266 = local_40[0];
        let _e269 = local_40[1];
        local_41 = u32();
        switch u32(_e266) {
            case 3u: {
                let _e275 = first_1[u32(_e269)];
                local_41 = _e275;
            }
            default: {
            }
        }
        let _e276 = local_41;
        local_18 = _e276;
        let _e278 = local_18;
        local_17 = _e278;
    } else {
        let _e280 = fallback_1;
        local_17 = _e280;
    }
    let _e283 = local_17;
    let _e284 = output;
    local_6 = u32(4i);
    local_42 = _e284;
    let _e289 = local_6;
    let _e291 = local_42[1];
    local_42[1] = (_e291 + _e289);
    let _e295 = local_42[0];
    local_43 = u32(_e295);
    let _e299 = local_42[1];
    output_1[u32(_e299)] = _e283;
    fallback_2 = u32();
    local_19 = bool();
    local_20 = u32();
    local_21 = u32();
    local_22 = u32();
    values_2 = array<u32, 2>();
    values_2[0] = 1u;
    fallback_2 = 23u;
    let _e319 = values_2;
    local_44 = _e319;
    let _e322 = local_44[0];
    local_19 = (_e322 != 1u);
    let _e326 = local_19;
    if _e326 {
        let _e327 = values_2;
        local_20 = u32(0i);
        local_45 = _e327;
        let _e332 = local_20;
        let _e334 = local_45[1];
        local_45[1] = (_e334 + _e332);
        let _e338 = local_45[0];
        local_46 = u32(_e338);
        let _e342 = local_45[1];
        local_47 = u32(_e342);
        local_48 = u32();
        let _e347 = local_48;
        local_22 = _e347;
        let _e349 = local_22;
        local_21 = _e349;
    } else {
        let _e351 = fallback_2;
        local_21 = _e351;
    }
    let _e354 = local_21;
    let _e355 = output;
    local_10 = u32(5i);
    local_49 = _e355;
    let _e360 = local_10;
    let _e362 = local_49[1];
    local_49[1] = (_e362 + _e360);
    let _e366 = local_49[0];
    local_50 = u32(_e366);
    let _e370 = local_49[1];
    output_1[u32(_e370)] = _e354;
}
