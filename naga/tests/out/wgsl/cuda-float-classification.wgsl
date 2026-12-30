@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;

fn finite_value(value: f32) -> i32 {
    return i32(((bitcast<u32>(value) & 2147483647u) < 2139095040u));
}

fn infinite_value(value_1: f32) -> i32 {
    return i32(((bitcast<u32>(value_1) & 2147483647u) == 2139095040u));
}

fn nan_value(value_2: f32) -> i32 {
    return i32(((bitcast<u32>(value_2) & 2147483647u) > 2139095040u));
}

fn sign_value(value_3: f32) -> i32 {
    return i32(((bitcast<u32>(value_3) & 2147483648u) != 0u));
}

fn result_kind(value_4: i32) -> u32 {
    return (10u + u32(value_4));
}

fn signbit(value_5: bool) -> i32 {
    var local_5: i32;

    if value_5 {
        local_5 = 7i;
    } else {
        local_5 = 9i;
    }
    let _e6 = local_5;
    return _e6;
}

@compute @workgroup_size(32, 1, 1)
fn float_classification(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var cursor: i32;
    var local: bool;
    var local_1: u32;
    var local_2: u32;
    var local_3: u32;
    var local_4: u32;
    var alias_cursor: i32;

    let index = (threadIdx.x + (blockIdx.x * 32u));
    if (index >= 544u) {
        return;
    }
    let bits = input[index];
    let base = (4u + (index * 33u));
    let value_6 = bitcast<f32>(bits);
    output[base] = u32(i32(((bitcast<u32>(value_6) & 2147483647u) < 2139095040u)));
    output[u32((base + 1u))] = u32(i32(((bitcast<u32>(value_6) & 2147483647u) == 2139095040u)));
    output[u32((base + 2u))] = u32(i32(((bitcast<u32>(value_6) & 2147483647u) > 2139095040u)));
    output[u32((base + 3u))] = u32(i32(((bitcast<u32>(value_6) & 2147483648u) != 0u)));
    let _e59 = finite_value(value_6);
    output[u32((base + 4u))] = u32(_e59);
    let _e65 = infinite_value(value_6);
    output[u32((base + 5u))] = u32(_e65);
    let _e71 = nan_value(value_6);
    output[u32((base + 6u))] = u32(_e71);
    let _e77 = sign_value(value_6);
    output[u32((base + 7u))] = u32(_e77);
    let _e89 = result_kind(i32(((bitcast<u32>(value_6) & 2147483647u) > 2139095040u)));
    output[u32((base + 8u))] = _e89;
    cursor = 0i;
    let _e96 = cursor;
    cursor = (_e96 + 1i);
    let _e103 = input[u32((index + u32(_e96)))];
    output[u32((base + 9u))] = u32(i32(((bitcast<u32>(bitcast<f32>(_e103)) & 2147483648u) != 0u)));
    let _e116 = cursor;
    output[u32((base + 10u))] = u32(_e116);
    let _e123 = signbit(true);
    output[u32((base + 11u))] = u32(_e123);
    if (i32(((bitcast<u32>(value_6) & 2147483647u) < 2139095040u)) != 0i) {
        output[u32((base + 12u))] = 2u;
    } else {
        if (i32(((bitcast<u32>(value_6) & 2147483647u) == 2139095040u)) != 0i) {
            output[u32((base + 12u))] = 3u;
        } else {
            output[u32((base + 12u))] = 4u;
        }
    }
    local = false;
    if false {
        let _e162 = cursor;
        cursor = (_e162 + 1i);
        local = (i32(((bitcast<u32>((value_6 + f32(_e162))) & 2147483647u) > 2139095040u)) != 0i);
    }
    let _e175 = local;
    output[u32((base + 13u))] = u32(_e175);
    let _e181 = cursor;
    output[u32((base + 14u))] = u32(_e181);
    output[u32((base + 15u))] = u32(i32(((bitcast<u32>(f32(3i)) & 2147483647u) < 2139095040u)));
    output[u32((base + 16u))] = u32(i32(((bitcast<u32>(0f) & 2147483648u) != 0u)));
    output[u32((base + 17u))] = u32(i32(((bitcast<u32>(-(0f)) & 2147483648u) != 0u)));
    let _e227 = sign_value(-(0f));
    output[u32((base + 18u))] = u32(_e227);
    local_1 = 2139095040u;
    let _e235 = local_1;
    output[u32((base + 19u))] = u32(i32(((bitcast<u32>(bitcast<f32>(_e235)) & 2147483647u) < 2139095040u)));
    local_2 = 2139095040u;
    let _e250 = local_2;
    output[u32((base + 20u))] = u32(i32(((bitcast<u32>(bitcast<f32>(_e250)) & 2147483647u) == 2139095040u)));
    local_3 = 4286578689u;
    let _e265 = local_3;
    output[u32((base + 21u))] = u32(i32(((bitcast<u32>(bitcast<f32>(_e265)) & 2147483647u) > 2139095040u)));
    local_4 = 4286578689u;
    let _e280 = local_4;
    output[u32((base + 22u))] = u32(i32(((bitcast<u32>(bitcast<f32>(_e280)) & 2147483648u) != 0u)));
    output[u32((base + 23u))] = u32(i32(((bitcast<u32>(value_6) & 2147483647u) < 2139095040u)));
    output[u32((base + 24u))] = u32(i32(((bitcast<u32>(value_6) & 2147483647u) == 2139095040u)));
    output[u32((base + 25u))] = u32(i32(((bitcast<u32>(value_6) & 2147483647u) > 2139095040u)));
    output[u32((base + 26u))] = u32(i32(((bitcast<u32>(value_6) & 2147483648u) != 0u)));
    output[u32((base + 27u))] = u32(i32(((bitcast<u32>(f32(3i)) & 2147483647u) < 2139095040u)));
    output[u32((base + 28u))] = u32(i32(((bitcast<u32>(f32(0u)) & 2147483647u) == 2139095040u)));
    output[u32((base + 29u))] = u32(i32(((bitcast<u32>(f32(true)) & 2147483647u) > 2139095040u)));
    output[u32((base + 30u))] = u32(i32(((bitcast<u32>(f32(-(3i))) & 2147483648u) != 0u)));
    alias_cursor = 0i;
    let _e392 = alias_cursor;
    alias_cursor = (_e392 + 1i);
    let _e399 = input[u32((index + u32(_e392)))];
    output[u32((base + 31u))] = u32(i32(((bitcast<u32>(bitcast<f32>(_e399)) & 2147483648u) != 0u)));
    let _e412 = alias_cursor;
    output[u32((base + 32u))] = u32(_e412);
}
