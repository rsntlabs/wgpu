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
    var u: u64;
    var ll: i64;
    var ull: u64;
    var values: array<i64, 3>;
    var cursor: u32;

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
    output[u32((base + 1u))] = u64(_e28);
    s = 9223372036854775807li;
    let _e35 = s;
    output[u32((base + 2u))] = u64(_e35);
    s = 0li;
    let _e42 = s;
    output[u32((base + 3u))] = u64(_e42);
    u = 7lu;
    u = 18446744073709551615lu;
    let _e51 = u;
    output[u32((base + 4u))] = _e51;
    u = 0lu;
    let _e57 = u;
    output[u32((base + 5u))] = _e57;
    ll = 9li;
    ll = (-(9223372036854775807li) - 1li);
    let _e68 = ll;
    output[u32((base + 6u))] = u64(_e68);
    ll = 0li;
    let _e75 = ll;
    output[u32((base + 7u))] = u64(_e75);
    ull = 7lu;
    ull = 18446744073709551615lu;
    let _e84 = ull;
    output[u32((base + 8u))] = _e84;
    ull = 0lu;
    let _e90 = ull;
    output[u32((base + 9u))] = _e90;
    s = 1li;
    let _e96 = s;
    let _e97 = scalar64_kind(_e96);
    output[u32((base + 10u))] = u64(_e97);
    u = 1lu;
    let _e104 = u;
    let _e105 = scalar64_kind_1(_e104);
    output[u32((base + 11u))] = u64(_e105);
    ll = 1li;
    let _e112 = ll;
    let _e113 = scalar64_kind_2(_e112);
    output[u32((base + 12u))] = u64(_e113);
    ull = 1lu;
    let _e120 = ull;
    let _e121 = scalar64_kind_3(_e120);
    output[u32((base + 13u))] = u64(_e121);
    values[0] = 9li;
    values[1] = 8li;
    values[2] = 7li;
    cursor = 0u;
    let _e136 = cursor;
    cursor = (_e136 + u32(1i));
    let _e140 = cursor;
    let _e142 = cursor;
    cursor = (_e142 + u32(1i));
    values[_e142] = i64(_e140);
    let _e147 = cursor;
    output[u32((base + 14u))] = u64(_e147);
    let _e155 = values[1i];
    output[u32((base + 15u))] = u64(_e155);
}
