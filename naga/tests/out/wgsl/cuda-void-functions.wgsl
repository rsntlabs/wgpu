struct type_5 {
    value: u32,
}

@group(0) @binding(0)
var<storage, read_write> out: array<i32>;
@group(0) @binding(1)
var<uniform> n: type_5;

fn next_value(value_1: i32) -> i32 {
    return (value_1 + 1i);
}

fn consume(stop: bool, value_2: i32, count: u32, scale: f32) {
    var value_3: i32;

    value_3 = value_2;
    let _e5 = value_3;
    value_3 = i32((u32(_e5) + count));
    if stop {
        return;
    }
    let _e9 = value_3;
    value_3 = i32((f32(_e9) * scale));
    return;
}

fn forward(stop_1: bool, value_4: i32) {
    let _e2 = next_value(value_4);
    consume(stop_1, _e2, 2u, 0.5f);
    return;
}

@compute @workgroup_size(64, 1, 1)
fn void_functions(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var base: u32;
    var value: i32;
    var iterations: i32;

    let n_1 = n.value;
    let i = ((blockIdx.x * 64u) + threadIdx.x);
    if (i < n_1) {
        base = (i * 6u);
        value = 2i;
        let _e16 = value;
        value = (_e16 + 1i);
        consume(false, _e16, 1u, 1.5f);
        let _e22 = value;
        let _e23 = base;
        out[_e23] = _e22;
        let _e26 = value;
        value = (_e26 + 1i);
        let _e29 = next_value(_e26);
        consume(true, _e29, 2u, 0.5f);
        let _e33 = value;
        let _e34 = base;
        out[u32((_e34 + 1u))] = _e33;
        let _e43 = value;
        value = (_e43 + 1i);
        forward(((i % 2u) == 0u), _e43);
        let _e46 = value;
        let _e47 = base;
        out[u32((_e47 + 2u))] = _e46;
        iterations = 0i;
        {
            let _e57 = value;
            value = (_e57 + 1i);
            consume((0i != 0i), _e57, u32(0i), f32(1u));
            loop {
                let _e64 = iterations;
                if (_e64 < 3i) {
                } else {
                    break;
                }
                let _e67 = iterations;
                iterations = (_e67 + 1i);
                let _e70 = iterations;
                if (_e70 == 1i) {
                    continue;
                }
                continuing {
                    let _e73 = value;
                    value = (_e73 + 1i);
                    let _e76 = value;
                    consume(false, _e76, 0u, 1f);
                }
            }
        }
        let _e80 = value;
        let _e81 = base;
        out[u32((_e81 + 3u))] = _e80;
        let _e86 = iterations;
        let _e87 = base;
        out[u32((_e87 + 4u))] = _e86;
        let _e92 = value;
        let _e93 = next_value(_e92);
        let _e94 = base;
        out[u32((_e94 + 5u))] = _e93;
    }
}
