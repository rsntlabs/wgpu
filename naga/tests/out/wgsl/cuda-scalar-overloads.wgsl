struct type_5 {
    value: u32,
}

@group(0) @binding(0)
var<storage, read_write> out: array<i32>;
@group(0) @binding(1)
var<storage> input: array<i32>;
@group(0) @binding(2)
var<uniform> n: type_5;

fn classify(value_1: bool) -> bool {
    return !(value_1);
}

fn classify_1(value_2: i32) -> i32 {
    return (value_2 + 10i);
}

fn classify_2(value_3: u32) -> u32 {
    return (value_3 + 20u);
}

fn classify_3(value_4: f32) -> f32 {
    return ((value_4 * 1.5f) + 0.5f);
}

fn rank(left: i32, right: f32) -> i32 {
    return ((left * 10i) + i32(right));
}

fn rank_1(left_1: f32, right_1: i32) -> i32 {
    return ((100i + (i32(left_1) * 10i)) + right_1);
}

fn pair(left_2: f32, right_2: i32) -> i32 {
    return ((i32(left_2) * 10i) + right_2);
}

fn promote(left_3: u32, right_3: f32) -> i32 {
    return ((200i + i32(left_3)) + i32(right_3));
}

fn touch(stop: bool, value_5: i32) {
    var value_6: i32;

    value_6 = value_5;
    if stop {
        return;
    }
    let _e3 = value_6;
    let _e4 = classify_1(_e3);
    value_6 = _e4;
    return;
}

fn touch_1(value_7: i32) -> i32 {
    let _e1 = classify_1(value_7);
    return (_e1 + 3i);
}

fn stage(value_8: i32) -> i32 {
    return (value_8 + 2i);
}

fn frozen(value_9: f32) -> i32 {
    let _e2 = stage(i32(value_9));
    return _e2;
}

fn stage_1(value_10: f32) -> i32 {
    return (i32(value_10) + 100i);
}

@compute @workgroup_size(64, 1, 1)
fn scalar_overloads(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var base: u32;
    var value: i32;
    var choose: bool;
    var effect: i32;
    var nested: i32;
    var argument: i32;
    var captured: i32;

    let n_1 = n.value;
    let i = ((blockIdx.x * 64u) + threadIdx.x);
    if (i < n_1) {
        base = (i * 13u);
        let _e16 = input[i];
        value = _e16;
        choose = ((i % 2u) == 0u);
        let _e23 = choose;
        let _e24 = classify(_e23);
        let _e25 = base;
        out[_e25] = i32(_e24);
        let _e29 = value;
        let _e30 = classify_1(_e29);
        let _e31 = base;
        out[u32((_e31 + 1u))] = _e30;
        let _e36 = value;
        let _e40 = classify_2(u32((_e36 + 16i)));
        let _e41 = base;
        out[u32((_e41 + 2u))] = i32(_e40);
        let _e47 = value;
        let _e49 = classify_3(f32(_e47));
        let _e50 = base;
        out[u32((_e50 + 3u))] = i32(_e49);
        let _e56 = choose;
        let _e57 = value;
        let _e62 = rank(i32(_e56), (f32(_e57) + 0.5f));
        let _e63 = base;
        out[u32((_e63 + 4u))] = _e62;
        let _e68 = value;
        let _e72 = choose;
        let _e74 = rank_1((f32(_e68) + 0.5f), i32(_e72));
        let _e75 = base;
        out[u32((_e75 + 5u))] = _e74;
        let _e80 = value;
        let _e84 = value;
        let _e86 = promote(u32((_e80 + 16i)), f32(_e84));
        let _e87 = base;
        out[u32((_e87 + 6u))] = _e86;
        let _e92 = value;
        effect = _e92;
        let _e94 = choose;
        let _e95 = effect;
        effect = (_e95 + 1i);
        touch(_e94, _e95);
        let _e98 = effect;
        let _e99 = base;
        out[u32((_e99 + 7u))] = _e98;
        let _e104 = effect;
        let _e105 = touch_1(_e104);
        let _e106 = base;
        out[u32((_e106 + 8u))] = _e105;
        let _e111 = value;
        let _e115 = frozen((f32(_e111) + 0.75f));
        let _e116 = base;
        out[u32((_e116 + 9u))] = _e115;
        let _e121 = value;
        let _e125 = stage_1((f32(_e121) + 0.75f));
        let _e126 = base;
        out[u32((_e126 + 10u))] = _e125;
        let _e131 = effect;
        effect = (_e131 + 1i);
        let _e134 = classify_1(_e131);
        let _e135 = touch_1(_e134);
        nested = _e135;
        let _e137 = nested;
        let _e140 = effect;
        let _e142 = base;
        out[u32((_e142 + 11u))] = ((_e137 * 10i) + _e140);
        let _e147 = value;
        argument = (_e147 + 8i);
        let _e151 = argument;
        let _e152 = argument;
        argument = (_e152 + 1i);
        let _e156 = pair(f32(_e151), _e152);
        captured = _e156;
        let _e158 = captured;
        let _e161 = argument;
        let _e163 = base;
        out[u32((_e163 + 12u))] = ((_e158 * 100i) + _e161);
    }
}
