struct type_5 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<i64>;
@group(0) @binding(1)
var<storage, read_write> output: array<u64>;
@group(0) @binding(2)
var<uniform> count: type_5;

fn scalar64_kind(value: i64) -> u32 {
    return 1u;
}

fn scalar64_kind_1(value_1: u64) -> u32 {
    return 2u;
}

fn scalar64_kind_2(value_2: i64) -> u32 {
    return 3u;
}

fn scalar64_kind_3(value_3: u64) -> u32 {
    return 4u;
}

@compute @workgroup_size(4, 1, 1)
fn scalar64_braced_assignment(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var s: i64;
    var local: u32;
    var local_1: u32;
    var local_2: u32;
    var u: u64;
    var local_3: u32;
    var local_4: u32;
    var ll: i64;
    var local_5: u32;
    var local_6: u32;
    var ull: u64;
    var local_7: u32;
    var local_8: u32;
    var local_9: u32;
    var local_10: u32;
    var local_11: u32;
    var local_12: u32;
    var values: array<i64, 3>;
    var cursor: u32;
    var local_13: u32;
    var local_14: u32;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let base = (4u + (lane * 20u));
    s = 9li;
    let _e19 = input[lane];
    s = _e19;
    let _e20 = s;
    output[base] = u64(_e20);
    s = (-(9223372036854775807li) - 1li);
    let _e28 = s;
    local = u32((base + 1u));
    let _e34 = local;
    output[_e34] = u64(_e28);
    s = 9223372036854775807li;
    let _e37 = s;
    local_1 = u32((base + 2u));
    let _e43 = local_1;
    output[_e43] = u64(_e37);
    s = 0li;
    let _e46 = s;
    local_2 = u32((base + 3u));
    let _e52 = local_2;
    output[_e52] = u64(_e46);
    u = 7lu;
    u = 18446744073709551615lu;
    let _e57 = u;
    local_3 = u32((base + 4u));
    let _e62 = local_3;
    output[_e62] = _e57;
    u = 0lu;
    let _e65 = u;
    local_4 = u32((base + 5u));
    let _e70 = local_4;
    output[_e70] = _e65;
    ll = 9li;
    ll = (-(9223372036854775807li) - 1li);
    let _e78 = ll;
    local_5 = u32((base + 6u));
    let _e84 = local_5;
    output[_e84] = u64(_e78);
    ll = 0li;
    let _e87 = ll;
    local_6 = u32((base + 7u));
    let _e93 = local_6;
    output[_e93] = u64(_e87);
    ull = 7lu;
    ull = 18446744073709551615lu;
    let _e98 = ull;
    local_7 = u32((base + 8u));
    let _e103 = local_7;
    output[_e103] = _e98;
    ull = 0lu;
    let _e106 = ull;
    local_8 = u32((base + 9u));
    let _e111 = local_8;
    output[_e111] = _e106;
    s = 1li;
    let _e114 = s;
    let _e115 = scalar64_kind(_e114);
    local_9 = u32((base + 10u));
    let _e121 = local_9;
    output[_e121] = u64(_e115);
    u = 1lu;
    let _e124 = u;
    let _e125 = scalar64_kind_1(_e124);
    local_10 = u32((base + 11u));
    let _e131 = local_10;
    output[_e131] = u64(_e125);
    ll = 1li;
    let _e134 = ll;
    let _e135 = scalar64_kind_2(_e134);
    local_11 = u32((base + 12u));
    let _e141 = local_11;
    output[_e141] = u64(_e135);
    ull = 1lu;
    let _e144 = ull;
    let _e145 = scalar64_kind_3(_e144);
    local_12 = u32((base + 13u));
    let _e151 = local_12;
    output[_e151] = u64(_e145);
    values[0] = 9li;
    values[1] = 8li;
    values[2] = 7li;
    cursor = 0u;
    let _e162 = cursor;
    cursor = (_e162 + u32(1i));
    let _e166 = cursor;
    let _e168 = cursor;
    cursor = (_e168 + u32(1i));
    values[_e168] = i64(_e166);
    let _e173 = cursor;
    local_13 = u32((base + 14u));
    let _e179 = local_13;
    output[_e179] = u64(_e173);
    let _e183 = values[1i];
    local_14 = u32((base + 15u));
    let _e189 = local_14;
    output[_e189] = u64(_e183);
}
