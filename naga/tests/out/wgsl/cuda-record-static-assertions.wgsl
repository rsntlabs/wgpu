struct float3_ {
    x: f32,
    y: f32,
    z: f32,
}

struct Inner_cuda_record_0_ {
    vector: float3_,
    row: array<i32, 3>,
}

struct Record_cuda_record_1_ {
    scalar: i32,
    vector: float3_,
    matrix: array<array<i32, 3>, 2>,
    nested: Inner_cuda_record_0_,
}

struct Local_cuda_record_2_ {
    token: u32,
}

@group(0) @binding(0)
var<storage, read_write> output: array<u32>;

@compute @workgroup_size(4, 1, 1)
fn record_assertions(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var value: Record_cuda_record_1_;
    var local: Local_cuda_record_2_;

    let lane = threadIdx.x;
    value.scalar = i32((lane + 3u));
    value.vector = float3_(1f, 2f, f32((lane + 5u)));
    value.matrix[1i][2i] = i32((lane + 9u));
    value.nested.row[2i] = i32((lane + 15u));
    local.token = (lane + 21u);
    let index = (4u + (lane * 8u));
    let _e38 = value.scalar;
    output[index] = u32(_e38);
    let _e44 = value.vector.z;
    output[u32((index + 1u))] = u32(_e44);
    let _e55 = value.matrix[1i][2i];
    output[u32((index + 2u))] = u32(_e55);
    let _e65 = value.nested.row[2i];
    output[u32((index + 3u))] = u32(_e65);
    output[u32((index + 4u))] = u32(64lu);
    output[u32((index + 5u))] = u32(24lu);
    output[u32((index + 6u))] = u32(12lu);
    let _e90 = local.token;
    output[u32((index + 7u))] = _e90;
}
