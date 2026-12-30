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
    var counter: u32;
    var local: i32;
    var local_1: i32;
    var local_2: u32;
    var local_3: u32;
    var take: bool;
    var local_4: i32;
    var local_5: u32;
    var local_6: u32;
    var local_7: bool;
    var local_8: i32;
    var local_9: u32;
    var local_10: u32;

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
    output[u32((base + 1u))] = u32(_e26);
    let _e32 = return_zero_word();
    output[u32((base + 2u))] = _e32;
    let _e37 = return_zero_float();
    output[u32((base + 3u))] = u32(_e37);
    counter = 0u;
    local_1 = i32();
    local_2 = u32();
    local_3 = u32();
    let _e51 = counter;
    local_2 = _e51;
    let _e53 = local_2;
    counter = (_e53 + u32(1i));
    let _e57 = counter;
    local_3 = _e57;
    let _e59 = local_3;
    local_1 = i32(_e59);
    let _e62 = local_1;
    output[u32((base + 4u))] = u32(_e62);
    let _e68 = counter;
    output[u32((base + 5u))] = _e68;
    take = bool();
    local_4 = i32();
    local_5 = u32();
    local_6 = u32();
    local_7 = false;
    loop {
        take = take_1;
        let _e84 = take;
        if _e84 {
            let _e85 = counter;
            local_5 = _e85;
            let _e87 = local_5;
            counter = (_e87 + u32(1i));
            let _e91 = counter;
            local_6 = _e91;
            let _e93 = local_6;
            local_4 = i32(_e93);
            let _e96 = local_4;
            local = _e96;
            local_7 = true;
            break;
        }
        local = 0i;
        local_7 = true;
        break;
        break;
    }
    let _e103 = local;
    output[u32((base + 6u))] = u32(_e103);
    let _e109 = counter;
    output[u32((base + 7u))] = _e109;
    let _e115 = return_copy_int(i32(seed));
    output[u32((base + 8u))] = u32(_e115);
    let _e121 = return_copy_unsigned(seed);
    output[u32((base + 9u))] = _e121;
    let _e127 = return_copy_float(3f);
    output[u32((base + 10u))] = u32(_e127);
    let _e133 = return_copy_bool(take_1);
    output[u32((base + 11u))] = u32(_e133);
    local_8 = i32();
    local_9 = u32();
    local_10 = u32();
    let _e145 = counter;
    local_9 = _e145;
    let _e147 = local_9;
    counter = (_e147 + u32(1i));
    let _e151 = counter;
    local_10 = _e151;
    let _e153 = local_10;
    local_8 = i32(_e153);
    let _e156 = local_8;
    output[u32((base + 12u))] = u32(_e156);
    let _e162 = counter;
    output[u32((base + 13u))] = _e162;
    let _e167 = return_seven();
    output[u32((base + 14u))] = u32(_e167);
    let _e173 = return_true();
    output[u32((base + 15u))] = u32(_e173);
}
