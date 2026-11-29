struct type_4 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_4;

fn float_limit_kind(value: i32) -> u32 {
    return 1u;
}

fn float_limit_kind_1(value_1: f32) -> u32 {
    return 2u;
}

@compute @workgroup_size(4, 1, 1)
fn float_header_runtime(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var local: u32;
    var local_1: u32;
    var local_2: u32;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;
    var local_6: u32;
    var local_7: u32;
    var local_8: u32;
    var local_9: u32;
    var local_10: u32;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let base = (4u + (lane * 16u));
    output[base] = bitcast<u32>(340282350000000000000000000000000000000f);
    local = u32((base + 1u));
    let _e25 = local;
    output[_e25] = bitcast<u32>(0.000000000000000000000000000000000000011754944f);
    local_1 = u32((base + 2u));
    let _e33 = local_1;
    output[_e33] = bitcast<u32>(0.00000011920929f);
    local_2 = u32((base + 3u));
    let _e41 = local_2;
    output[_e41] = u32(2i);
    local_3 = u32((base + 4u));
    let _e49 = local_3;
    output[_e49] = u32(24i);
    local_4 = u32((base + 5u));
    let _e57 = local_4;
    output[_e57] = u32(6i);
    local_5 = u32((base + 6u));
    let _e65 = local_5;
    output[_e65] = u32(9i);
    local_6 = u32((base + 7u));
    let _e74 = local_6;
    output[_e74] = u32(-(125i));
    local_7 = u32((base + 8u));
    let _e82 = local_7;
    output[_e82] = u32(128i);
    let _e86 = float_limit_kind(-(125i));
    local_8 = u32((base + 9u));
    let _e91 = local_8;
    output[_e91] = _e86;
    let _e94 = float_limit_kind_1(0.000000000000000000000000000000000000000000001f);
    local_9 = u32((base + 10u));
    let _e99 = local_9;
    output[_e99] = _e94;
    let _e103 = input[lane];
    local_10 = u32((base + 11u));
    let _e112 = local_10;
    output[_e112] = u32((bitcast<f32>(_e103) >= 0.000000000000000000000000000000000000011754944f));
}
