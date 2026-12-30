@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;

fn copied(value: f32, sign_: f32) -> f32 {
    return bitcast<f32>(((bitcast<u32>(value) & 2147483647u) | (bitcast<u32>(sign_) & 2147483648u)));
}

fn copysignf(value_1: bool, sign_1: bool) -> i32 {
    var local_5: i32;

    if value_1 {
        local_5 = 7i;
    } else {
        local_5 = 9i;
    }
    let _e6 = local_5;
    return _e6;
}

fn gen__naga_fabsf(input_bits: u32) -> u32 {
    let _e2 = (input_bits & 2147483647u);
    return select(_e2, 2143289344u, (_e2 > 2139095040u));
}

@compute @workgroup_size(32, 1, 1)
fn copy_signs(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var local: u32;
    var local_1: u32;
    var cursor: i32;
    var run: bool;
    var local_2: bool;
    var local_3: bool;
    var local_4: f32;

    let index = (threadIdx.x + (blockIdx.x * 32u));
    if (index >= 912u) {
        return;
    }
    let base = (4u + (index * 14u));
    let _e18 = input[u32((index * 2u))];
    let value_2 = bitcast<f32>(_e18);
    let _e26 = input[u32(((index * 2u) + 1u))];
    let sign_2 = bitcast<f32>(_e26);
    output[base] = bitcast<u32>(bitcast<f32>(((bitcast<u32>(value_2) & 2147483647u) | (bitcast<u32>(sign_2) & 2147483648u))));
    let _e39 = copied(value_2, sign_2);
    output[u32((base + 1u))] = bitcast<u32>(_e39);
    output[u32((base + 2u))] = bitcast<u32>(bitcast<f32>(((bitcast<u32>(0f) & 2147483647u) | (bitcast<u32>(-(0f)) & 2147483648u))));
    output[u32((base + 3u))] = bitcast<u32>(bitcast<f32>(((bitcast<u32>(-(0f)) & 2147483647u) | (bitcast<u32>(0f) & 2147483648u))));
    local = 4286578689u;
    let _e79 = local;
    output[u32((base + 4u))] = bitcast<u32>(bitcast<f32>(((bitcast<u32>(bitcast<f32>(_e79)) & 2147483647u) | (bitcast<u32>(0f) & 2147483648u))));
    local_1 = 2143363909u;
    let _e97 = local_1;
    output[u32((base + 5u))] = bitcast<u32>(bitcast<f32>(((bitcast<u32>(bitcast<f32>(_e97)) & 2147483647u) | (bitcast<u32>(-(0f)) & 2147483648u))));
    let _e119 = copied(f32(-(3i)), f32(0u));
    output[u32((base + 6u))] = bitcast<u32>(_e119);
    let _e130 = copied(f32(5u), f32(-(1i)));
    output[u32((base + 7u))] = bitcast<u32>(_e130);
    let _e138 = copysignf(true, false);
    output[u32((base + 8u))] = u32(_e138);
    cursor = 0i;
    let _e148 = cursor;
    cursor = (_e148 + 1i);
    let _e155 = input[u32(((index * 2u) + u32(_e148)))];
    let _e159 = cursor;
    cursor = (_e159 + 1i);
    let _e166 = input[u32(((index * 2u) + u32(_e159)))];
    let _e168 = copied(bitcast<f32>(_e155), bitcast<f32>(_e166));
    output[u32((base + 9u))] = bitcast<u32>(_e168);
    run = false;
    let _e176 = run;
    local_2 = _e176;
    if _e176 {
        let _e178 = cursor;
        cursor = (_e178 + 1i);
        let _e191 = gen__naga_fabsf(bitcast<u32>(bitcast<f32>(((bitcast<u32>(f32(_e178)) & 2147483647u) | (bitcast<u32>(sign_2) & 2147483648u)))));
        local_2 = (_e191 != 0u);
    }
    run = true;
    let _e195 = run;
    local_3 = _e195;
    if _e195 {
    } else {
        let _e197 = cursor;
        cursor = (_e197 + 1i);
        let _e210 = gen__naga_fabsf(bitcast<u32>(bitcast<f32>(((bitcast<u32>(f32(_e197)) & 2147483647u) | (bitcast<u32>(sign_2) & 2147483648u)))));
        local_3 = (_e210 != 0u);
    }
    let _e213 = cursor;
    output[u32((base + 10u))] = u32(_e213);
    let _e219 = run;
    if _e219 {
        local_4 = bitcast<f32>(((bitcast<u32>(value_2) & 2147483647u) | (bitcast<u32>(sign_2) & 2147483648u)));
    } else {
        let _e229 = cursor;
        cursor = (_e229 + 1i);
        local_4 = bitcast<f32>(((bitcast<u32>(f32(_e229)) & 2147483647u) | (bitcast<u32>(sign_2) & 2147483648u)));
    }
    let _e243 = local_4;
    output[u32((base + 11u))] = bitcast<u32>(_e243);
    let _e253 = copied(f32(true), -(1f));
    output[u32((base + 12u))] = bitcast<u32>(_e253);
    let _e259 = cursor;
    output[u32((base + 13u))] = u32(_e259);
}
