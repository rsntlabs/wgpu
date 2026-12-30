struct type_5 {
    value: u32,
}

@group(0) @binding(0)
var<storage, read_write> out: array<i32>;
@group(0) @binding(1)
var<storage> input: array<i32>;
@group(0) @binding(2)
var<uniform> n: type_5;

fn select_value(value_1: i32, choose_first: bool) -> i32 {
    var result: i32;

    if choose_first {
        result = (value_1 + 3i);
    } else {
        result = (value_1 - 2i);
    }
    let _e9 = result;
    return _e9;
}

fn scaled(value_2: f32) -> f32 {
    let result_1 = ((value_2 * 2f) + 4f);
    return result_1;
}

fn accumulate(limit: u32) -> u32 {
    var sum: u32;
    var i: u32;
    var term: u32;

    sum = 0u;
    {
        i = 0u;
        loop {
            let _e5 = i;
            if (_e5 < limit) {
            } else {
                break;
            }
            let _e7 = i;
            if ((_e7 % 2u) == 0u) {
                let _e12 = i;
                term = (_e12 + 1u);
            } else {
                let _e16 = i;
                term = (_e16 * 2u);
            }
            let _e21 = term;
            let _e22 = sum;
            sum = (_e22 + _e21);
            continuing {
                let _e24 = i;
                i = (_e24 + u32(1i));
            }
        }
    }
    let _e28 = sum;
    return _e28;
}

@compute @workgroup_size(64, 1, 1)
fn uninitialized(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var base: u32;
    var value: i32;
    var chosen: i32;
    var weighted: f32;
    var negative: bool;
    var magnitude: u32;
    var total: i32;
    var iteration: i32;
    var copied: i32;
    var descending: i32;
    var iteration_1: i32;
    var staged: i32;
    var remaining: i32;
    var partial: i32;
    var next: i32;
    var shadow: i32;
    var shadow_1: i32;

    let n_1 = n.value;
    let i_1 = ((blockIdx.x * 64u) + threadIdx.x);
    if (i_1 < n_1) {
        base = (i_1 * 12u);
        let _e16 = input[i_1];
        value = _e16;
        if ((i_1 % 2u) == 0u) {
            let _e22 = value;
            chosen = (_e22 + 7i);
        } else {
            let _e26 = value;
            chosen = (_e26 - 4i);
        }
        let _e31 = chosen;
        let _e32 = base;
        out[_e32] = _e31;
        let _e35 = value;
        let _e40 = select_value(_e35, ((i_1 % 3u) == 0u));
        let _e41 = base;
        out[u32((_e41 + 1u))] = _e40;
        let _e46 = value;
        weighted = ((f32(_e46) * 1.5f) + 2f);
        let _e53 = weighted;
        let _e55 = base;
        out[u32((_e55 + 2u))] = i32(_e53);
        let _e60 = value;
        negative = (_e60 < 0i);
        let _e64 = negative;
        let _e65 = base;
        out[u32((_e65 + 3u))] = i32(_e64);
        let _e71 = value;
        magnitude = u32((_e71 + 5i));
        let _e76 = magnitude;
        let _e79 = base;
        out[u32((_e79 + 4u))] = i32((_e76 * 3u));
        let _e87 = accumulate((i_1 % 5u));
        let _e88 = base;
        out[u32((_e88 + 5u))] = i32(_e87);
        total = 0i;
        {
            iteration = 0i;
            loop {
                let _e98 = iteration;
                if (_e98 < 3i) {
                } else {
                    break;
                }
                let _e101 = value;
                let _e102 = iteration;
                copied = (_e101 + _e102);
                let _e105 = copied;
                let _e106 = total;
                total = (_e106 + _e105);
                continuing {
                    let _e108 = iteration;
                    iteration = (_e108 + 1i);
                }
            }
        }
        let _e111 = total;
        let _e112 = base;
        out[u32((_e112 + 6u))] = _e111;
        descending = 0i;
        iteration_1 = 0i;
        {
            loop {
                let _e121 = iteration_1;
                if (_e121 < 3i) {
                } else {
                    break;
                }
                let _e124 = value;
                let _e125 = iteration_1;
                staged = (_e124 - _e125);
                let _e128 = staged;
                let _e129 = descending;
                descending = (_e129 + _e128);
                continuing {
                    let _e131 = iteration_1;
                    iteration_1 = (_e131 + 1i);
                }
            }
        }
        let _e134 = descending;
        let _e135 = base;
        out[u32((_e135 + 7u))] = _e134;
        remaining = 2i;
        let _e142 = value;
        partial = _e142;
        loop {
            let _e144 = remaining;
            if (_e144 > 0i) {
            } else {
                break;
            }
            {
                let _e147 = partial;
                let _e148 = remaining;
                next = (_e147 + _e148);
                let _e151 = next;
                partial = _e151;
                let _e152 = remaining;
                remaining = (_e152 - 1i);
            }
        }
        let _e155 = partial;
        let _e156 = base;
        out[u32((_e156 + 8u))] = _e155;
        let _e161 = value;
        shadow = _e161;
        {
            let _e163 = value;
            shadow_1 = (_e163 + 10i);
            let _e167 = shadow_1;
            let _e168 = base;
            out[u32((_e168 + 9u))] = _e167;
        }
        let _e173 = shadow;
        let _e174 = base;
        out[u32((_e174 + 10u))] = _e173;
        let _e179 = value;
        let _e181 = scaled(f32(_e179));
        let _e182 = base;
        out[u32((_e182 + 11u))] = i32(_e181);
    }
}
