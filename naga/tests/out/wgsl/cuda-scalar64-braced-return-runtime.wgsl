struct type_6 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u64>;
@group(0) @binding(2)
var<uniform> count: type_6;

fn return64_min() -> i64 {
    return (-(9223372036854775807li) - 1li);
}

fn return64_max() -> i64 {
    return 9223372036854775807li;
}

fn return64_umax() -> u64 {
    return 18446744073709551615lu;
}

fn return64_llmin() -> i64 {
    return (-(9223372036854775807li) - 1li);
}

fn return64_ullmax() -> u64 {
    return 18446744073709551615lu;
}

fn return64_zero() -> i64 {
    return 0li;
}

fn return64_uzero() -> u64 {
    return 0lu;
}

fn return64_llzero() -> i64 {
    return 0li;
}

fn return64_ullzero() -> u64 {
    return 0lu;
}

fn return64_kind(value: i64) -> u32 {
    return 1u;
}

fn return64_kind_1(value_1: u64) -> u32 {
    return 2u;
}

fn return64_kind_2(value_2: i64) -> u32 {
    return 3u;
}

fn return64_kind_3(value_3: u64) -> u32 {
    return 4u;
}

fn return64_copy_long(value_4: i64) -> i64 {
    return value_4;
}

fn return64_copy_long_u0020_long(value_5: i64) -> i64 {
    return value_5;
}

@compute @workgroup_size(4, 1, 1)
fn scalar64_braced_return(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var local: u32;
    var local_1: u32;
    var local_2: u32;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;
    var local_6: u32;
    var local_7: u32;
    var local_8: u32;
    var local_9: u32;
    var local_10: u32;
    var local_11: u32;
    var counter: u32;
    var local_12: u32;
    var local_13: i64;
    var local_14: u32;
    var local_15: u32;
    var local_16: i64;
    var local_17: u32;
    var local_18: u32;
    var local_19: u32;
    var take: bool;
    var local_20: i64;
    var local_21: u32;
    var local_22: u32;
    var local_23: bool;
    var local_24: u32;
    var local_25: u32;
    var take_1: bool;
    var local_26: i64;
    var local_27: u32;
    var local_28: u32;
    var local_29: bool;
    var local_30: u32;
    var local_31: u32;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let base = (4u + (lane * 24u));
    let _e15 = return64_min();
    output[base] = u64(_e15);
    let _e19 = return64_max();
    local = u32((base + 1u));
    let _e25 = local;
    output[_e25] = u64(_e19);
    let _e27 = return64_umax();
    local_1 = u32((base + 2u));
    let _e32 = local_1;
    output[_e32] = _e27;
    let _e34 = return64_llmin();
    local_2 = u32((base + 3u));
    let _e40 = local_2;
    output[_e40] = u64(_e34);
    let _e42 = return64_ullmax();
    local_3 = u32((base + 4u));
    let _e47 = local_3;
    output[_e47] = _e42;
    let _e49 = return64_zero();
    local_4 = u32((base + 5u));
    let _e55 = local_4;
    output[_e55] = u64(_e49);
    let _e57 = return64_uzero();
    local_5 = u32((base + 6u));
    let _e62 = local_5;
    output[_e62] = _e57;
    let _e64 = return64_llzero();
    local_6 = u32((base + 7u));
    let _e70 = local_6;
    output[_e70] = u64(_e64);
    let _e72 = return64_ullzero();
    local_7 = u32((base + 8u));
    let _e77 = local_7;
    output[_e77] = _e72;
    let _e79 = return64_min();
    let _e80 = return64_kind(_e79);
    local_8 = u32((base + 9u));
    let _e86 = local_8;
    output[_e86] = u64(_e80);
    let _e88 = return64_umax();
    let _e89 = return64_kind_1(_e88);
    local_9 = u32((base + 10u));
    let _e95 = local_9;
    output[_e95] = u64(_e89);
    let _e97 = return64_llmin();
    let _e98 = return64_kind_2(_e97);
    local_10 = u32((base + 11u));
    let _e104 = local_10;
    output[_e104] = u64(_e98);
    let _e106 = return64_ullmax();
    let _e107 = return64_kind_3(_e106);
    local_11 = u32((base + 12u));
    let _e113 = local_11;
    output[_e113] = u64(_e107);
    counter = 0u;
    let _e119 = input[lane];
    let take_2 = ((_e119 & 1u) != 0u);
    take = bool();
    local_20 = i64();
    local_21 = u32();
    local_22 = u32();
    local_23 = false;
    loop {
        take = take_2;
        let _e135 = take;
        if _e135 {
            let _e136 = counter;
            local_24 = _e136;
            let _e138 = local_24;
            local_21 = _e138;
            let _e140 = local_21;
            counter = (_e140 + u32(1i));
            let _e144 = counter;
            local_25 = _e144;
            let _e146 = local_25;
            local_22 = _e146;
            let _e148 = local_22;
            local_20 = i64(_e148);
            let _e151 = local_20;
            local_13 = _e151;
            local_23 = true;
            break;
        }
        local_13 = 0li;
        local_23 = true;
        break;
        break;
    }
    let _e158 = local_13;
    local_12 = u32((base + 13u));
    let _e164 = local_12;
    output[_e164] = u64(_e158);
    let _e166 = counter;
    local_14 = u32((base + 14u));
    let _e172 = local_14;
    output[_e172] = u64(_e166);
    take_1 = bool();
    local_26 = i64();
    local_27 = u32();
    local_28 = u32();
    local_29 = false;
    loop {
        take_1 = true;
        let _e186 = take_1;
        if _e186 {
            let _e187 = counter;
            local_30 = _e187;
            let _e189 = local_30;
            local_27 = _e189;
            let _e191 = local_27;
            counter = (_e191 + u32(1i));
            let _e195 = counter;
            local_31 = _e195;
            let _e197 = local_31;
            local_28 = _e197;
            let _e199 = local_28;
            local_26 = i64(_e199);
            let _e202 = local_26;
            local_16 = _e202;
            local_29 = true;
            break;
        }
        local_16 = 0li;
        local_29 = true;
        break;
        break;
    }
    let _e209 = local_16;
    local_15 = u32((base + 15u));
    let _e215 = local_15;
    output[_e215] = u64(_e209);
    let _e217 = counter;
    local_17 = u32((base + 16u));
    let _e223 = local_17;
    output[_e223] = u64(_e217);
    let _e226 = return64_copy_long(1li);
    let _e227 = return64_kind(_e226);
    local_18 = u32((base + 17u));
    let _e233 = local_18;
    output[_e233] = u64(_e227);
    let _e236 = return64_copy_long_u0020_long(1li);
    let _e237 = return64_kind_2(_e236);
    local_19 = u32((base + 18u));
    let _e243 = local_19;
    output[_e243] = u64(_e237);
}
