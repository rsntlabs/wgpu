struct type_5 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_5;

fn return_zero_int() -> i32 {
    return 0i;
}

fn return_zero_bool() -> bool {
    return false;
}

fn return_zero_word() -> u32 {
    return 0u;
}

fn return_zero_float() -> f32 {
    return 0f;
}

fn return_seven() -> i32 {
    return 7i;
}

fn return_true() -> bool {
    return (1i != 0i);
}

fn return_copy_int(value: i32) -> i32 {
    return value;
}

fn return_copy_unsigned(value_1: u32) -> u32 {
    return value_1;
}

fn return_copy_float(value_2: f32) -> f32 {
    return value_2;
}

fn return_copy_bool(value_3: bool) -> bool {
    return value_3;
}

@compute @workgroup_size(4, 1, 1)
fn scalar_braced_return(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var local: u32;
    var local_1: u32;
    var local_2: u32;
    var counter: u32;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;
    var local_6: i32;
    var local_7: u32;
    var local_8: u32;
    var local_9: u32;
    var local_10: u32;
    var local_11: u32;
    var local_12: u32;
    var local_13: u32;
    var local_14: u32;
    var local_15: u32;
    var local_16: i32;
    var local_17: u32;
    var local_18: u32;
    var take: bool;
    var local_19: i32;
    var local_20: u32;
    var local_21: u32;
    var local_22: bool;
    var local_23: u32;
    var local_24: u32;
    var local_25: i32;
    var local_26: u32;
    var local_27: u32;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let seed = input[lane];
    let take_1 = ((seed & 1u) != 0u);
    let base = (4u + (lane * 20u));
    let _e22 = return_zero_int();
    output[base] = u32(_e22);
    let _e26 = return_zero_bool();
    local = u32((base + 1u));
    let _e32 = local;
    output[_e32] = u32(_e26);
    let _e34 = return_zero_word();
    local_1 = u32((base + 2u));
    let _e39 = local_1;
    output[_e39] = _e34;
    let _e41 = return_zero_float();
    local_2 = u32((base + 3u));
    let _e47 = local_2;
    output[_e47] = u32(_e41);
    counter = 0u;
    local_16 = i32();
    local_17 = u32();
    local_18 = u32();
    let _e57 = counter;
    local_17 = _e57;
    let _e59 = local_17;
    counter = (_e59 + u32(1i));
    let _e63 = counter;
    local_18 = _e63;
    let _e65 = local_18;
    local_16 = i32(_e65);
    let _e68 = local_16;
    local_3 = u32((base + 4u));
    let _e74 = local_3;
    output[_e74] = u32(_e68);
    let _e76 = counter;
    local_4 = u32((base + 5u));
    let _e81 = local_4;
    output[_e81] = _e76;
    take = bool();
    local_19 = i32();
    local_20 = u32();
    local_21 = u32();
    local_22 = false;
    loop {
        take = take_1;
        let _e94 = take;
        if _e94 {
            let _e95 = counter;
            local_23 = _e95;
            let _e97 = local_23;
            local_20 = _e97;
            let _e99 = local_20;
            counter = (_e99 + u32(1i));
            let _e103 = counter;
            local_24 = _e103;
            let _e105 = local_24;
            local_21 = _e105;
            let _e107 = local_21;
            local_19 = i32(_e107);
            let _e110 = local_19;
            local_6 = _e110;
            local_22 = true;
            break;
        }
        local_6 = 0i;
        local_22 = true;
        break;
        break;
    }
    let _e117 = local_6;
    local_5 = u32((base + 6u));
    let _e123 = local_5;
    output[_e123] = u32(_e117);
    let _e125 = counter;
    local_7 = u32((base + 7u));
    let _e130 = local_7;
    output[_e130] = _e125;
    let _e133 = return_copy_int(i32(seed));
    local_8 = u32((base + 8u));
    let _e139 = local_8;
    output[_e139] = u32(_e133);
    let _e141 = return_copy_unsigned(seed);
    local_9 = u32((base + 9u));
    let _e146 = local_9;
    output[_e146] = _e141;
    let _e149 = return_copy_float(3f);
    local_10 = u32((base + 10u));
    let _e155 = local_10;
    output[_e155] = u32(_e149);
    let _e157 = return_copy_bool(take_1);
    local_11 = u32((base + 11u));
    let _e163 = local_11;
    output[_e163] = u32(_e157);
    local_25 = i32();
    local_26 = u32();
    local_27 = u32();
    let _e171 = counter;
    local_26 = _e171;
    let _e173 = local_26;
    counter = (_e173 + u32(1i));
    let _e177 = counter;
    local_27 = _e177;
    let _e179 = local_27;
    local_25 = i32(_e179);
    let _e182 = local_25;
    local_12 = u32((base + 12u));
    let _e188 = local_12;
    output[_e188] = u32(_e182);
    let _e190 = counter;
    local_13 = u32((base + 13u));
    let _e195 = local_13;
    output[_e195] = _e190;
    let _e197 = return_seven();
    local_14 = u32((base + 14u));
    let _e203 = local_14;
    output[_e203] = u32(_e197);
    let _e205 = return_true();
    local_15 = u32((base + 15u));
    let _e211 = local_15;
    output[_e211] = u32(_e205);
}
