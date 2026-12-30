struct type_5 {
    value: u32,
}

@group(0) @binding(0)
var<storage, read_write> out: array<i32>;
@group(0) @binding(1)
var<storage> input: array<i32>;
@group(0) @binding(2)
var<uniform> n: type_5;

fn increment(value_1: i32) -> i32 {
    var value_2: i32;

    value_2 = value_1;
    let _e3 = value_2;
    value_2 = (_e3 + 2i);
    let _e5 = value_2;
    return _e5;
}

fn twice(value_3: i32) -> i32 {
    let _e1 = increment(value_3);
    return (_e1 * 2i);
}

fn advance(value_4: i32) -> i32 {
    let _e1 = twice(value_4);
    return (_e1 + 1i);
}

fn retreat(value_5: i32) -> i32 {
    return (value_5 - 3i);
}

fn scaled(value_6: f32) -> f32 {
    return ((value_6 * 1.5f) + 0.5f);
}

fn differs(value_7: i32, other: i32) -> bool {
    return (value_7 != other);
}

fn consume(stop: bool, value_8: i32) {
    var value_9: i32;

    value_9 = value_8;
    if stop {
        return;
    }
    let _e3 = value_9;
    let _e4 = advance(_e3);
    value_9 = _e4;
    return;
}

fn forward(stop_1: bool, value_10: i32) {
    let _e2 = retreat(value_10);
    consume(stop_1, _e2);
    return;
}

fn plus_one(value_11: u32) -> u32 {
    return (value_11 + 1u);
}

@compute @workgroup_size(64, 1, 1)
fn function_specifiers(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var base: u32;
    var value: i32;
    var choose: bool;
    var effect: i32;

    let n_1 = n.value;
    let i = ((blockIdx.x * 64u) + threadIdx.x);
    if (i < n_1) {
        base = (i * 12u);
        let _e16 = input[i];
        value = _e16;
        choose = ((i % 2u) == 0u);
        let _e23 = value;
        let _e24 = increment(_e23);
        let _e25 = base;
        out[_e25] = _e24;
        let _e28 = value;
        let _e29 = twice(_e28);
        let _e30 = base;
        out[u32((_e30 + 1u))] = _e29;
        let _e35 = value;
        let _e36 = advance(_e35);
        let _e37 = base;
        out[u32((_e37 + 2u))] = _e36;
        let _e42 = value;
        let _e43 = retreat(_e42);
        let _e44 = base;
        out[u32((_e44 + 3u))] = _e43;
        let _e49 = value;
        let _e51 = scaled(f32(_e49));
        let _e52 = base;
        out[u32((_e52 + 4u))] = i32(_e51);
        let _e58 = value;
        let _e60 = input[i];
        let _e61 = differs(_e58, _e60);
        let _e62 = base;
        out[u32((_e62 + 5u))] = i32(_e61);
        let _e68 = value;
        effect = _e68;
        let _e70 = choose;
        let _e71 = effect;
        effect = (_e71 + 1i);
        consume(_e70, _e71);
        let _e74 = effect;
        let _e75 = base;
        out[u32((_e75 + 6u))] = _e74;
        let _e80 = choose;
        let _e82 = effect;
        effect = (_e82 + 1i);
        forward(!(_e80), _e82);
        let _e85 = effect;
        let _e86 = base;
        out[u32((_e86 + 7u))] = _e85;
        let _e91 = effect;
        let _e92 = advance(_e91);
        let _e93 = base;
        out[u32((_e93 + 8u))] = _e92;
        let _e98 = effect;
        let _e102 = plus_one(u32((_e98 + 16i)));
        let _e103 = base;
        out[u32((_e103 + 9u))] = i32(_e102);
        let _e109 = effect;
        let _e111 = input[i];
        let _e112 = differs(_e109, _e111);
        let _e113 = base;
        out[u32((_e113 + 10u))] = i32(_e112);
        let _e119 = effect;
        let _e120 = base;
        out[u32((_e120 + 11u))] = _e119;
    }
}
