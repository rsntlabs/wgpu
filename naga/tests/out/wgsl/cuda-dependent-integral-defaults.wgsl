const Initial_1: i32 = 6i;

@group(0) @binding(0)
var<storage, read_write> output: array<u32>;
@group(0) @binding(1)
var<storage> input: array<i32>;

fn chain_6_6u_6_() -> u32 {
    return u32(6i);
}

fn chain_7_7u_7_() -> u32 {
    return u32(7i);
}

fn merged_8_8_() -> i32 {
    return 8i;
}

fn flag_0_false() -> u32 {
    return u32(false);
}

fn flag_1_true() -> u32 {
    return u32(true);
}

fn cross_u002d_1_7u() -> u32 {
    return 7u;
}

fn wide_65535ULL_65535u() -> u32 {
    return 65535u;
}

fn mixed_unsigned_4_4_() -> u32 {
    return u32(4i);
}

fn mixed_int_9_9_() -> i32 {
    return 9i;
}

fn choose_3_3_unsigned(value: u32) -> u32 {
    return (value + u32(3i));
}

@compute @workgroup_size(4, 1, 1)
fn dependent_integral_defaults(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var Initial: i32;
    var state: i32;
    var local: bool;
    var local_1: bool;
    var index: i32;
    var old: i32;
    var old_1: i32;
    var old_2: i32;
    var old_3: i32;

    let lane = threadIdx.x;
    let base = (4u + (lane * 16u));
    Initial = 99i;
    let _e8 = chain_6_6u_6_();
    output[base] = _e8;
    let _e11 = chain_6_6u_6_();
    output[u32((base + 1u))] = _e11;
    let _e16 = chain_6_6u_6_();
    output[u32((base + 2u))] = _e16;
    let _e21 = chain_7_7u_7_();
    output[u32((base + 3u))] = _e21;
    let _e26 = merged_8_8_();
    output[u32((base + 4u))] = u32(_e26);
    let _e32 = flag_0_false();
    output[u32((base + 5u))] = _e32;
    let _e37 = flag_1_true();
    output[u32((base + 6u))] = _e37;
    let _e42 = cross_u002d_1_7u();
    output[u32((base + 7u))] = _e42;
    let _e47 = wide_65535ULL_65535u();
    output[u32((base + 8u))] = _e47;
    let _e52 = mixed_unsigned_4_4_();
    output[u32((base + 9u))] = _e52;
    let _e57 = mixed_int_9_9_();
    output[u32((base + 10u))] = u32(_e57);
    let _e64 = choose_3_3_unsigned(2u);
    output[u32((base + 11u))] = _e64;
    state = (i32(lane) + 1i);
    old = i32();
    let _e75 = state;
    old = _e75;
    let _e77 = state;
    state = (_e77 + 2i);
    let _e80 = old;
    output[u32((base + 12u))] = u32(_e80);
    local = false;
    if false {
        old_1 = i32();
        let _e90 = state;
        old_1 = _e90;
        let _e92 = state;
        state = (_e92 + 99i);
        let _e95 = old_1;
        local = (_e95 != 0i);
    }
    local_1 = true;
    if true {
    } else {
        old_2 = i32();
        let _e102 = state;
        old_2 = _e102;
        let _e104 = state;
        state = (_e104 + 99i);
        let _e107 = old_2;
        local_1 = (_e107 != 0i);
    }
    old_3 = i32();
    let _e112 = state;
    old_3 = _e112;
    let _e114 = state;
    state = (_e114 + 3i);
    let _e117 = state;
    output[u32((base + 13u))] = u32(_e117);
    index = 0i;
    let _e125 = index;
    index = (_e125 + 1i);
    let _e131 = input[u32(_e125)];
    let _e133 = choose_3_3_unsigned(u32(_e131));
    output[u32((base + 14u))] = _e133;
    let _e138 = index;
    output[u32((base + 15u))] = u32(_e138);
}
