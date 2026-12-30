const N_1: i32 = 4i;

var<private> threadIdx_1: vec3<u32>;
@group(0) @binding(0)
var<storage, read_write> output: array<u32>;
@group(0) @binding(1)
var<storage> input: array<i32>;

fn choose(value: i32) -> i32 {
    return (value + 10i);
}

fn self_named_4_() -> i32 {
    return 4i;
}

fn inherited_5_() -> i32 {
    return 5i;
}

fn value_7_() -> i32 {
    return 7i;
}

fn add_3_int(value_1: i32) -> i32 {
    return (value_1 + 3i);
}

fn add_7_unsigned(value_2: u32) -> u32 {
    return (value_2 + u32(7i));
}

fn mixed_unsigned_5_() -> u32 {
    return u32(5i);
}

fn mixed_int_8_() -> i32 {
    return 8i;
}

fn flags_true_4u() -> u32 {
    return (u32(true) + 4u);
}

fn cast_value_3_() -> i32 {
    return 3i;
}

fn comma_value_2_() -> i32 {
    return 2i;
}

fn shifted_4_() -> i32 {
    return 4i;
}

fn choose_20_unsigned(value_3: u32) -> i32 {
    return (i32(value_3) + 20i);
}

fn choose_20_int(value_4: i32) -> i32 {
    return (value_4 + 20i);
}

fn skipped_thread_true() -> i32 {
    return i32(true);
}

fn skipped_grid_false() -> i32 {
    return i32(false);
}

fn skipped_call_true() -> i32 {
    return i32(true);
}

@compute @workgroup_size(4, 1, 1)
fn integral_template_defaults(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var N: i32;
    var state: i32;
    var local: bool;
    var local_1: bool;
    var index: i32;
    var old: i32;
    var old_1: i32;
    var old_2: i32;
    var old_3: i32;
    var old_4: i32;

    threadIdx_1 = threadIdx;
    let lane = threadIdx.x;
    let base = (4u + (lane * 24u));
    N = 99i;
    let _e9 = self_named_4_();
    output[base] = u32(_e9);
    let _e13 = inherited_5_();
    output[u32((base + 1u))] = u32(_e13);
    let _e19 = value_7_();
    output[u32((base + 2u))] = u32(_e19);
    let _e25 = value_7_();
    output[u32((base + 3u))] = u32(_e25);
    let _e31 = value_7_();
    output[u32((base + 4u))] = u32(_e31);
    let _e38 = add_3_int(2i);
    output[u32((base + 5u))] = u32(_e38);
    let _e45 = add_7_unsigned(3u);
    output[u32((base + 6u))] = _e45;
    let _e50 = mixed_unsigned_5_();
    output[u32((base + 7u))] = _e50;
    let _e55 = mixed_int_8_();
    output[u32((base + 8u))] = u32(_e55);
    let _e61 = flags_true_4u();
    output[u32((base + 9u))] = _e61;
    let _e66 = cast_value_3_();
    output[u32((base + 10u))] = u32(_e66);
    let _e72 = comma_value_2_();
    output[u32((base + 11u))] = u32(_e72);
    let _e78 = shifted_4_();
    output[u32((base + 12u))] = u32(_e78);
    let _e85 = choose(1i);
    output[u32((base + 13u))] = u32(_e85);
    let _e92 = choose_20_unsigned(1u);
    output[u32((base + 14u))] = u32(_e92);
    let _e99 = choose_20_int(1i);
    output[u32((base + 15u))] = u32(_e99);
    state = (i32(lane) + 1i);
    old = i32();
    let _e111 = state;
    old = _e111;
    let _e113 = state;
    state = (_e113 + 2i);
    let _e116 = old;
    output[u32((base + 16u))] = u32(_e116);
    old_1 = i32();
    let _e124 = state;
    old_1 = _e124;
    let _e126 = state;
    state = (_e126 + 3i);
    let _e129 = old_1;
    output[u32((base + 17u))] = u32(_e129);
    local = false;
    if false {
        old_2 = i32();
        let _e139 = state;
        old_2 = _e139;
        let _e141 = state;
        state = (_e141 + 2i);
        let _e144 = old_2;
        local = (_e144 != 0i);
    }
    local_1 = true;
    if true {
    } else {
        old_3 = i32();
        let _e151 = state;
        old_3 = _e151;
        let _e153 = state;
        state = (_e153 + 2i);
        let _e156 = old_3;
        local_1 = (_e156 != 0i);
    }
    old_4 = i32();
    let _e161 = state;
    old_4 = _e161;
    let _e163 = state;
    state = (_e163 + 2i);
    let _e166 = state;
    output[u32((base + 18u))] = u32(_e166);
    let _e172 = skipped_thread_true();
    output[u32((base + 19u))] = u32(_e172);
    let _e178 = skipped_grid_false();
    output[u32((base + 20u))] = u32(_e178);
    let _e184 = skipped_call_true();
    output[u32((base + 21u))] = u32(_e184);
    index = 0i;
    let _e192 = index;
    index = (_e192 + 1i);
    let _e198 = input[u32(_e192)];
    let _e199 = add_3_int(_e198);
    output[u32((base + 22u))] = u32(_e199);
    let _e205 = index;
    output[u32((base + 23u))] = u32(_e205);
}
