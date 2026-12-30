@group(0) @binding(0)
var<storage> input: array<i32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;

fn gen__naga_fabsf(input_bits: u32) -> u32 {
    let _e2 = (input_bits & 2147483647u);
    return select(_e2, 2143289344u, (_e2 > 2139095040u));
}

@compute @workgroup_size(4, 1, 1)
fn inferred_conditions(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var cursor: i32;
    var header: i32;
    var state: i32;
    var fixed: i32;
    var pass_: i32;
    var skip: bool;
    var stop: bool;
    var nested: i32;
    var fraction: f32;
    var mutable_copy: i32;

    let lane = (threadIdx.x + (blockIdx.x * 4u));
    if (lane >= 4u) {
        return;
    }
    let base = (4u + (lane * 13u));
    cursor = 0i;
    let _e15 = cursor;
    cursor = (_e15 + 1i);
    let selected = input[u32((lane + u32(_e15)))];
    if (selected != 0i) {
        output[base] = u32((selected + 100i));
    } else {
        output[base] = u32((selected + 200i));
    }
    let _e36 = cursor;
    output[u32((base + 1u))] = u32(_e36);
    header = 50i;
    let header_1 = input[lane];
    if (header_1 != 0i) {
        output[u32((base + 2u))] = u32((header_1 + 300i));
    } else {
        output[u32((base + 2u))] = u32((header_1 + 400i));
    }
    let _e63 = header;
    output[u32((base + 3u))] = u32(_e63);
    let seed = input[u32((lane + 4u))];
    let ready = (seed > 0i);
    if ready {
        output[u32((base + 4u))] = u32((seed + 500i));
    } else {
        output[u32((base + 4u))] = u32((seed + 600i));
    }
    state = 0i;
    let _e92 = cursor;
    cursor = (_e92 + 1i);
    let mode = (lane % 3u);
    switch mode {
        case 0u: {
            let _e97 = state;
            state = (_e97 + 10i);
            break;
        }
        case 1u: {
            let _e100 = state;
            state = (_e100 + 20i);
            let _e103 = state;
            state = (_e103 + 30i);
            break;
        }
        default: {
            let _e106 = state;
            state = (_e106 + 30i);
            break;
        }
    }
    let _e109 = state;
    output[u32((base + 5u))] = u32(_e109);
    fixed = 2i;
    let _e117 = fixed;
    switch _e117 {
        case 2: {
            let _e118 = state;
            state = (_e118 + 7i);
            break;
        }
        default: {
        }
    }
    {
        pass_ = 0i;
        loop {
            let _e123 = pass_;
            if (_e123 < 4i) {
            } else {
                break;
            }
            let _e126 = pass_;
            skip = (_e126 == 1i);
            let _e130 = skip;
            if _e130 {
                continue;
            }
            let _e131 = pass_;
            stop = (_e131 == 3i);
            let _e135 = stop;
            if _e135 {
                break;
            }
            let _e136 = pass_;
            let _e139 = state;
            state = (_e139 + (_e136 + 1i));
            continuing {
                let _e141 = pass_;
                pass_ = (_e141 + 1i);
            }
        }
    }
    let _e144 = state;
    output[u32((base + 6u))] = u32(_e144);
    let nested_1 = input[lane];
    if (nested_1 != 0i) {
        {
            nested = 9i;
            let _e156 = nested;
            let _e157 = state;
            state = (_e157 + _e156);
        }
        output[u32((base + 7u))] = u32((nested_1 + 700i));
    } else {
        output[u32((base + 7u))] = 800u;
    }
    let _e171 = state;
    output[u32((base + 8u))] = u32(_e171);
    fraction = 0.5f;
    let _e179 = fraction;
    let _e181 = gen__naga_fabsf(bitcast<u32>(_e179));
    if (_e181 != 0u) {
        let _e184 = state;
        state = (_e184 + 1i);
    }
    let _e187 = state;
    output[u32((base + 9u))] = u32(_e187);
    let _e194 = input[lane];
    if (_e194 != 0i) {
        let _e197 = state;
        state = (_e197 + 1i);
    }
    let _e200 = state;
    output[u32((base + 10u))] = u32(_e200);
    let _e206 = cursor;
    output[u32((base + 11u))] = u32(_e206);
    let original = input[lane];
    mutable_copy = original;
    let _e215 = mutable_copy;
    if (_e215 != 0i) {
        let _e218 = mutable_copy;
        mutable_copy = (_e218 + 1i);
        let _e221 = mutable_copy;
        output[u32((base + 12u))] = u32((_e221 + 900i));
    } else {
        mutable_copy = 3i;
        let _e230 = mutable_copy;
        output[u32((base + 12u))] = u32((_e230 + 900i));
    }
}
