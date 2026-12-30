const Count_1: i32 = 5i;

@group(0) @binding(0)
var<storage, read_write> output: array<u32>;
@group(0) @binding(1)
var<storage> input: array<i32>;

fn kind(value_6: u32) -> i32 {
    return 2i;
}

fn value_unsigned_5_() -> u32 {
    return u32(5i);
}

fn self_named_unsigned() -> u32 {
    return u32(9i);
}

fn choose_3_(value_7: i32) -> i32 {
    return (3i + value_7);
}

fn choose_5_(value_8: u32) -> i32 {
    return ((20i + 5i) + i32(value_8));
}

fn choose_7_(value_9: i32) -> i32 {
    return (7i + value_9);
}

fn caller_1_() -> u32 {
    let _e0 = value_unsigned_5_();
    return _e0;
}

@compute @workgroup_size(4, 1, 1)
fn template_default_merging(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var Count: i32;
    var state: i32;
    var local: bool;
    var local_1: bool;
    var index: i32;
    var value: i32;
    var old: i32;
    var value_1: u32;
    var old_1: i32;
    var value_2: i32;
    var old_2: i32;
    var value_3: i32;
    var old_3: i32;
    var value_4: i32;
    var old_4: i32;
    var value_5: i32;
    var old_5: i32;

    let lane = threadIdx.x;
    let base = (4u + (lane * 16u));
    Count = 99i;
    let _e8 = value_unsigned_5_();
    output[base] = _e8;
    let _e11 = value_unsigned_5_();
    output[u32((base + 1u))] = _e11;
    let _e16 = value_unsigned_5_();
    output[u32((base + 2u))] = _e16;
    let _e21 = value_unsigned_5_();
    output[u32((base + 3u))] = _e21;
    let _e26 = self_named_unsigned();
    output[u32((base + 4u))] = _e26;
    let _e31 = value_unsigned_5_();
    let _e32 = kind(_e31);
    output[u32((base + 5u))] = u32(_e32);
    let _e39 = choose_3_(1i);
    output[u32((base + 6u))] = u32(_e39);
    let _e46 = choose_5_(1u);
    output[u32((base + 7u))] = u32(_e46);
    let _e53 = choose_7_(1i);
    output[u32((base + 8u))] = u32(_e53);
    let _e59 = caller_1_();
    output[u32((base + 9u))] = _e59;
    state = (i32(lane) + 1i);
    value = i32();
    old = i32();
    value = 1i;
    let _e74 = state;
    old = _e74;
    let _e76 = value;
    let _e79 = state;
    state = (_e79 + (2i + _e76));
    let _e81 = old;
    output[u32((base + 10u))] = u32(_e81);
    value_1 = u32();
    old_1 = i32();
    value_1 = 2u;
    let _e93 = state;
    old_1 = _e93;
    let _e95 = value_1;
    let _e99 = state;
    state = (_e99 + (3i + i32(_e95)));
    let _e101 = old_1;
    output[u32((base + 11u))] = u32(_e101);
    local = false;
    if false {
        value_2 = i32();
        old_2 = i32();
        value_2 = 9i;
        let _e115 = state;
        old_2 = _e115;
        let _e117 = value_2;
        let _e120 = state;
        state = (_e120 + (2i + _e117));
        let _e122 = old_2;
        local = (_e122 != 0i);
    }
    local_1 = true;
    if true {
    } else {
        value_3 = i32();
        old_3 = i32();
        value_3 = 9i;
        let _e133 = state;
        old_3 = _e133;
        let _e135 = value_3;
        let _e138 = state;
        state = (_e138 + (2i + _e135));
        let _e140 = old_3;
        local_1 = (_e140 != 0i);
    }
    value_4 = i32();
    old_4 = i32();
    value_4 = 0i;
    let _e149 = state;
    old_4 = _e149;
    let _e151 = value_4;
    let _e154 = state;
    state = (_e154 + (2i + _e151));
    let _e156 = state;
    output[u32((base + 12u))] = u32(_e156);
    index = 0i;
    let _e164 = index;
    index = (_e164 + 1i);
    let _e170 = input[u32(_e164)];
    value_5 = i32();
    old_5 = i32();
    value_5 = _e170;
    let _e176 = state;
    old_5 = _e176;
    let _e178 = value_5;
    let _e181 = state;
    state = (_e181 + (2i + _e178));
    let _e183 = old_5;
    output[u32((base + 13u))] = u32(_e183);
    let _e189 = state;
    output[u32((base + 14u))] = u32(_e189);
    let _e195 = index;
    output[u32((base + 15u))] = u32(_e195);
}
