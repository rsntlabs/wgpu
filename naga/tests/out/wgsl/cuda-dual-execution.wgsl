struct type_5 {
    value: u32,
}

@group(0) @binding(0)
var<storage, read_write> out: array<i32>;
@group(0) @binding(1)
var<storage> input: array<i32>;
@group(0) @binding(2)
var<uniform> n: type_5;

fn step_(value_1: i32) -> i32 {
    var value_2: i32;

    value_2 = value_1;
    let _e3 = value_2;
    value_2 = (_e3 + 3i);
    let _e5 = value_2;
    return _e5;
}

fn doubled(value_3: i32) -> i32 {
    let _e1 = step_(value_3);
    return (_e1 * 2i);
}

fn advance(value_4: u32) -> u32 {
    return (value_4 + 5u);
}

fn retreat(value_5: u32) -> u32 {
    return (value_5 - 2u);
}

fn scale(value_6: f32, bias: i32) -> f32 {
    return ((value_6 * 2f) + f32(bias));
}

fn same(left: i32, right: i32) -> bool {
    return (left == right);
}

fn consume(stop: bool, value_7: i32) {
    var value_8: i32;

    value_8 = value_7;
    if stop {
        return;
    }
    let _e3 = value_8;
    let _e4 = doubled(_e3);
    value_8 = _e4;
    return;
}

fn forward(stop_1: bool, value_9: i32) {
    let _e2 = step_(value_9);
    consume(stop_1, _e2);
    return;
}

fn device_only(value_10: i32) -> i32 {
    let _e1 = step_(value_10);
    return (_e1 + 1i);
}

@compute @workgroup_size(64, 1, 1)
fn dual_execution(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var base: u32;
    var value: i32;

    let n_1 = n.value;
    let i = ((blockIdx.x * 64u) + threadIdx.x);
    if (i < n_1) {
        base = (i * 12u);
        let _e16 = input[i];
        value = _e16;
        let _e18 = value;
        let _e19 = step_(_e18);
        let _e20 = base;
        out[_e20] = _e19;
        let _e23 = value;
        let _e24 = base;
        out[u32((_e24 + 1u))] = _e23;
        let _e29 = value;
        let _e30 = doubled(_e29);
        let _e31 = base;
        out[u32((_e31 + 2u))] = _e30;
        let _e36 = value;
        let _e38 = advance(u32(_e36));
        let _e39 = base;
        out[u32((_e39 + 3u))] = i32(_e38);
        let _e45 = value;
        let _e47 = retreat(u32(_e45));
        let _e48 = base;
        out[u32((_e48 + 4u))] = i32(_e47);
        let _e54 = value;
        let _e57 = scale(f32(_e54), 4i);
        let _e58 = base;
        out[u32((_e58 + 5u))] = i32(_e57);
        let _e64 = value;
        let _e66 = input[i];
        let _e67 = same(_e64, _e66);
        let _e68 = base;
        out[u32((_e68 + 6u))] = i32(_e67);
        let _e78 = value;
        value = (_e78 + 1i);
        consume(((i % 2u) == 0u), _e78);
        let _e81 = value;
        let _e82 = base;
        out[u32((_e82 + 7u))] = _e81;
        let _e91 = value;
        value = (_e91 + 1i);
        forward(((i % 2u) != 0u), _e91);
        let _e94 = value;
        let _e95 = base;
        out[u32((_e95 + 8u))] = _e94;
        let _e100 = value;
        let _e102 = input[i];
        let _e103 = same(_e100, _e102);
        let _e104 = base;
        out[u32((_e104 + 9u))] = i32(_e103);
        let _e110 = value;
        let _e111 = step_(_e110);
        let _e112 = device_only(_e111);
        let _e113 = base;
        out[u32((_e113 + 10u))] = _e112;
        let _e118 = value;
        let _e119 = base;
        out[u32((_e119 + 11u))] = _e118;
    }
}
