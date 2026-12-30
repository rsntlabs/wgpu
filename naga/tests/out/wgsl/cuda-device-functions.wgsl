struct type_5 {
    value: u32,
}

@group(0) @binding(0)
var<storage, read_write> out: array<i32>;
@group(0) @binding(1)
var<uniform> n: type_5;

fn affine(value_1: f32, scale: f32, offset: i32) -> f32 {
    var value_2: f32;

    value_2 = value_1;
    let _e4 = value_2;
    value_2 = (_e4 * scale);
    let _e6 = value_2;
    return (_e6 + f32(offset));
}

fn nonnegative(value_3: i32) -> bool {
    return (value_3 >= 0i);
}

fn sum_steps(count: u32, include_even: bool) -> u32 {
    var total: u32;
    var i: u32;
    var local: bool;

    total = 0u;
    {
        i = 0u;
        loop {
            let _e6 = i;
            if (_e6 < count) {
            } else {
                break;
            }
            local = include_even;
            if include_even {
            } else {
                let _e9 = i;
                local = ((_e9 % 2u) != 0u);
            }
            let _e14 = local;
            if _e14 {
                let _e15 = i;
                let _e16 = total;
                total = (_e16 + _e15);
            }
            continuing {
                let _e18 = i;
                i = (_e18 + u32(1i));
            }
        }
    }
    let _e22 = total;
    return _e22;
}

fn choose(value_4: i32) -> i32 {
    let _e1 = nonnegative(value_4);
    if _e1 {
        let _e5 = affine(f32(value_4), 2f, 1i);
        return i32(_e5);
    }
    return -(value_4);
}

fn pair(a: i32, b: i32) -> i32 {
    return ((a * 10i) + b);
}

@compute @workgroup_size(64, 1, 1)
fn device_functions(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var base: u32;
    var value: i32;
    var argument: i32;

    let n_1 = n.value;
    let i_1 = ((blockIdx.x * 64u) + threadIdx.x);
    if (i_1 < n_1) {
        base = (i_1 * 10u);
        value = (i32(i_1) - 35i);
        argument = 3i;
        let _e20 = value;
        let _e21 = choose(_e20);
        let _e22 = base;
        out[_e22] = _e21;
        let _e25 = value;
        let _e29 = affine(f32(_e25), 1.5f, 2i);
        let _e30 = base;
        out[u32((_e30 + 1u))] = i32(_e29);
        let _e39 = sum_steps(u32(5i), true);
        let _e40 = base;
        out[u32((_e40 + 2u))] = i32(_e39);
        let _e50 = sum_steps(5u, (0i != 0i));
        let _e51 = base;
        out[u32((_e51 + 3u))] = i32(_e50);
        let _e57 = value;
        let _e63 = affine(f32(_e57), f32(2u), i32(true));
        let _e64 = base;
        out[u32((_e64 + 4u))] = i32(_e63);
        let _e70 = value;
        let _e71 = base;
        out[u32((_e71 + 5u))] = _e70;
        let _e76 = value;
        let _e77 = choose(_e76);
        let _e78 = value;
        let _e81 = choose((_e78 + 1i));
        let _e83 = base;
        out[u32((_e83 + 6u))] = (_e77 + _e81);
        let _e88 = value;
        let _e89 = nonnegative(_e88);
        let _e90 = base;
        out[u32((_e90 + 7u))] = i32(_e89);
        let _e96 = argument;
        let _e97 = argument;
        argument = (_e97 + 1i);
        let _e100 = pair(_e96, _e97);
        let _e101 = base;
        out[u32((_e101 + 8u))] = _e100;
        let _e106 = argument;
        let _e107 = base;
        out[u32((_e107 + 9u))] = _e106;
    }
}
