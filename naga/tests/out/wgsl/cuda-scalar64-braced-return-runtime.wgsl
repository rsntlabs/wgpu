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
    var counter: u32;
    var local: i64;
    var local_1: i64;
    var take: bool;
    var local_2: i64;
    var local_3: u32;
    var local_4: u32;
    var local_5: bool;
    var take_1: bool;
    var local_6: i64;
    var local_7: u32;
    var local_8: u32;
    var local_9: bool;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let base = (4u + (lane * 24u));
    let _e15 = return64_min();
    output[base] = u64(_e15);
    let _e19 = return64_max();
    output[u32((base + 1u))] = u64(_e19);
    let _e25 = return64_umax();
    output[u32((base + 2u))] = _e25;
    let _e30 = return64_llmin();
    output[u32((base + 3u))] = u64(_e30);
    let _e36 = return64_ullmax();
    output[u32((base + 4u))] = _e36;
    let _e41 = return64_zero();
    output[u32((base + 5u))] = u64(_e41);
    let _e47 = return64_uzero();
    output[u32((base + 6u))] = _e47;
    let _e52 = return64_llzero();
    output[u32((base + 7u))] = u64(_e52);
    let _e58 = return64_ullzero();
    output[u32((base + 8u))] = _e58;
    let _e63 = return64_min();
    let _e64 = return64_kind(_e63);
    output[u32((base + 9u))] = u64(_e64);
    let _e70 = return64_umax();
    let _e71 = return64_kind_1(_e70);
    output[u32((base + 10u))] = u64(_e71);
    let _e77 = return64_llmin();
    let _e78 = return64_kind_2(_e77);
    output[u32((base + 11u))] = u64(_e78);
    let _e84 = return64_ullmax();
    let _e85 = return64_kind_3(_e84);
    output[u32((base + 12u))] = u64(_e85);
    counter = 0u;
    let _e95 = input[lane];
    let take_2 = ((_e95 & 1u) != 0u);
    take = bool();
    local_2 = i64();
    local_3 = u32();
    local_4 = u32();
    local_5 = false;
    loop {
        take = take_2;
        let _e111 = take;
        if _e111 {
            let _e112 = counter;
            local_3 = _e112;
            let _e114 = local_3;
            counter = (_e114 + u32(1i));
            let _e118 = counter;
            local_4 = _e118;
            let _e120 = local_4;
            local_2 = i64(_e120);
            let _e123 = local_2;
            local = _e123;
            local_5 = true;
            break;
        }
        local = 0li;
        local_5 = true;
        break;
        break;
    }
    let _e130 = local;
    output[u32((base + 13u))] = u64(_e130);
    let _e136 = counter;
    output[u32((base + 14u))] = u64(_e136);
    take_1 = bool();
    local_6 = i64();
    local_7 = u32();
    local_8 = u32();
    local_9 = false;
    loop {
        take_1 = true;
        let _e154 = take_1;
        if _e154 {
            let _e155 = counter;
            local_7 = _e155;
            let _e157 = local_7;
            counter = (_e157 + u32(1i));
            let _e161 = counter;
            local_8 = _e161;
            let _e163 = local_8;
            local_6 = i64(_e163);
            let _e166 = local_6;
            local_1 = _e166;
            local_9 = true;
            break;
        }
        local_1 = 0li;
        local_9 = true;
        break;
        break;
    }
    let _e173 = local_1;
    output[u32((base + 15u))] = u64(_e173);
    let _e179 = counter;
    output[u32((base + 16u))] = u64(_e179);
    let _e186 = return64_copy_long(1li);
    let _e187 = return64_kind(_e186);
    output[u32((base + 17u))] = u64(_e187);
    let _e194 = return64_copy_long_u0020_long(1li);
    let _e195 = return64_kind_2(_e194);
    output[u32((base + 18u))] = u64(_e195);
}
