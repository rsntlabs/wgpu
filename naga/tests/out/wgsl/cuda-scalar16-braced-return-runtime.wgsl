enable wgpu_int16;

struct type_5 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_5;

fn return16_min() -> i16 {
    return i16(-(32768i));
}

fn return16_max() -> i16 {
    return i16(32767i);
}

fn return16_zero() -> i16 {
    return i16(0);
}

fn return16_umax() -> u16 {
    return u16(65535i);
}

fn return16_uzero() -> u16 {
    return u16(0);
}

fn return16_copy_short(value: i16) -> i16 {
    return value;
}

fn return16_copy_unsigned_u0020_short(value_1: u16) -> u16 {
    return value_1;
}

@compute @workgroup_size(4, 1, 1)
fn scalar16_braced_return(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var counter: u32;
    var local: i16;
    var local_1: i16;
    var take: bool;
    var local_2: i16;
    var local_3: u32;
    var local_4: u32;
    var local_5: bool;
    var take_1: bool;
    var local_6: i16;
    var local_7: u32;
    var local_8: u32;
    var local_9: bool;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let _e13 = input[lane];
    let take_2 = ((_e13 & 1u) != 0u);
    let base = (4u + (lane * 12u));
    let _e22 = return16_min();
    output[base] = u32(i32(_e22));
    let _e27 = return16_max();
    output[u32((base + 1u))] = u32(i32(_e27));
    let _e34 = return16_zero();
    output[u32((base + 2u))] = u32(i32(_e34));
    let _e41 = return16_umax();
    output[u32((base + 3u))] = u32(_e41);
    let _e47 = return16_uzero();
    output[u32((base + 4u))] = u32(_e47);
    counter = 0u;
    take = bool();
    local_2 = i16();
    local_3 = u32();
    local_4 = u32();
    local_5 = false;
    loop {
        take = take_2;
        let _e66 = take;
        if _e66 {
            let _e67 = counter;
            local_3 = _e67;
            let _e69 = local_3;
            counter = (_e69 + u32(1i));
            let _e73 = counter;
            local_4 = _e73;
            let _e75 = local_4;
            local_2 = i16(_e75);
            let _e78 = local_2;
            local = _e78;
            local_5 = true;
            break;
        }
        local = i16(0);
        local_5 = true;
        break;
        break;
    }
    let _e85 = local;
    output[u32((base + 5u))] = u32(i32(_e85));
    let _e92 = counter;
    output[u32((base + 6u))] = _e92;
    take_1 = bool();
    local_6 = i16();
    local_7 = u32();
    local_8 = u32();
    local_9 = false;
    loop {
        take_1 = true;
        let _e109 = take_1;
        if _e109 {
            let _e110 = counter;
            local_7 = _e110;
            let _e112 = local_7;
            counter = (_e112 + u32(1i));
            let _e116 = counter;
            local_8 = _e116;
            let _e118 = local_8;
            local_6 = i16(_e118);
            let _e121 = local_6;
            local_1 = _e121;
            local_9 = true;
            break;
        }
        local_1 = i16(0);
        local_9 = true;
        break;
        break;
    }
    let _e128 = local_1;
    output[u32((base + 7u))] = u32(i32(_e128));
    let _e135 = counter;
    output[u32((base + 8u))] = _e135;
    let _e143 = return16_copy_short(i16(-(7i)));
    output[u32((base + 9u))] = u32(i32(_e143));
    let _e152 = return16_copy_unsigned_u0020_short(u16(65535i));
    output[u32((base + 10u))] = u32(_e152);
}
