@group(0) @binding(0)
var<storage, read_write> out_1: array<i32>;

@compute @workgroup_size(1, 1, 1)
fn kernel() {
    var out: array<u32, 2>;
    var first: array<i32, 3>;
    var second: array<i32, 3>;
    var selected: array<u32, 2>;
    var local: u32;
    var saved: array<u32, 2>;
    var local_1: u32;
    var view: array<u32, 2>;
    var local_2: u32;
    var local_3: u32;
    var local_4: u32;
    var local_5: array<u32, 2>;
    var local_6: array<u32, 2>;
    var local_7: array<u32, 2>;
    var local_8: i32;
    var local_9: array<u32, 2>;
    var local_10: u32;
    var local_11: array<u32, 2>;
    var local_12: i32;
    var local_13: array<u32, 2>;
    var local_14: u32;
    var local_15: array<u32, 2>;
    var local_16: i32;
    var local_17: array<u32, 2>;
    var local_18: u32;

    out = array<u32, 2>();
    out[0] = 2u;
    out[1] = 0u;
    first[0] = 2i;
    first[1] = 3i;
    first[2] = 5i;
    second[0] = 7i;
    second[1] = 11i;
    second[2] = 13i;
    local = u32(1i);
    local_5 = array<u32, 2>();
    local_5[0] = 3u;
    local_5[1] = 0u;
    let _e29 = local;
    let _e31 = local_5[1];
    local_5[1] = (_e31 + _e29);
    let _e34 = local_5;
    selected = _e34;
    let _e36 = selected;
    saved = _e36;
    local_1 = u32(2i);
    local_6 = array<u32, 2>();
    local_6[0] = 4u;
    local_6[1] = 0u;
    let _e47 = local_1;
    let _e49 = local_6[1];
    local_6[1] = (_e49 + _e47);
    let _e52 = local_6;
    selected = _e52;
    let _e53 = selected;
    view = _e53;
    let _e55 = saved;
    local_7 = _e55;
    let _e58 = local_7[0];
    let _e61 = local_7[1];
    let _e62 = u32(_e61);
    switch u32(_e58) {
        case 3u: {
            let _e64 = first[_e62];
            local_8 = _e64;
        }
        default: {
            let _e67 = second[_e62];
            local_8 = _e67;
        }
    }
    let _e70 = local_8;
    let _e72 = out;
    local_2 = u32(0i);
    local_9 = _e72;
    let _e77 = local_2;
    let _e79 = local_9[1];
    local_9[1] = (_e79 + _e77);
    let _e83 = local_9[0];
    local_10 = u32(_e83);
    let _e87 = local_9[1];
    out_1[u32(_e87)] = _e70;
    let _e91 = selected;
    local_11 = _e91;
    let _e94 = local_11[0];
    let _e97 = local_11[1];
    let _e98 = u32(_e97);
    switch u32(_e94) {
        case 3u: {
            let _e100 = first[_e98];
            local_12 = _e100;
        }
        default: {
            let _e103 = second[_e98];
            local_12 = _e103;
        }
    }
    let _e106 = local_12;
    let _e107 = out;
    local_3 = u32(1i);
    local_13 = _e107;
    let _e112 = local_3;
    let _e114 = local_13[1];
    local_13[1] = (_e114 + _e112);
    let _e118 = local_13[0];
    local_14 = u32(_e118);
    let _e122 = local_13[1];
    out_1[u32(_e122)] = _e106;
    let _e125 = view;
    local_15 = _e125;
    let _e128 = local_15[0];
    let _e131 = local_15[1];
    let _e132 = u32(_e131);
    switch u32(_e128) {
        case 3u: {
            let _e134 = first[_e132];
            local_16 = _e134;
        }
        default: {
            let _e137 = second[_e132];
            local_16 = _e137;
        }
    }
    let _e140 = local_16;
    let _e141 = out;
    local_4 = u32(2i);
    local_17 = _e141;
    let _e146 = local_4;
    let _e148 = local_17[1];
    local_17[1] = (_e148 + _e146);
    let _e152 = local_17[0];
    local_18 = u32(_e152);
    let _e156 = local_17[1];
    out_1[u32(_e156)] = _e140;
}
