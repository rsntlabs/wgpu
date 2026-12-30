struct float3_ {
    x: f32,
    y: f32,
    z: f32,
}

@group(0) @binding(0)
var<storage, read_write> output: array<f32>;
var<workgroup> values: array<float3_, 8>;
var<workgroup> broadcast: float3_;

fn shift(value: float3_) -> float3_ {
    var value_1: float3_;

    value_1 = value;
    let _e4 = value_1.x;
    value_1.x = (_e4 + 1f);
    let _e9 = value_1.z;
    let _e10 = value_1.y;
    value_1.y = (_e9 - _e10);
    let _e12 = value_1;
    return _e12;
}

@compute @workgroup_size(8, 1, 1)
fn shared_vectors(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var copied: float3_;
    var offset: i32;

    let lane = threadIdx.x;
    let group = blockIdx.x;
    let base = f32(((group * 16u) + lane));
    values[lane] = float3_((base + 0.5f), (-(base) - 1.25f), (base + 2.5f));
    if (lane == 0u) {
        broadcast = float3_((f32(group) + 0.25f), (f32(group) + 0.5f), (f32(group) + 0.75f));
    }
    storageBarrier();
    workgroupBarrier();
    let next = ((lane + 1u) % 8u);
    let _e36 = values[next];
    let _e37 = shift(_e36);
    copied = _e37;
    {
        offset = 1i;
        let _e41 = offset;
        let _e43 = copied.x;
        copied.x = (_e43 + f32(_e41));
    }
    storageBarrier();
    workgroupBarrier();
    let choose_shared = ((lane & 1u) != 0u);
    let _e52 = broadcast.x;
    if choose_shared {
        let _e55 = values[lane].y;
        values[lane].y = (_e55 + _e52);
    } else {
        let _e58 = copied.y;
        copied.y = (_e58 + _e52);
    }
    let _e61 = copied.x;
    values[lane].z = _e61;
    let row = (((group * 8u) + lane) * 9u);
    let _e70 = copied.x;
    output[row] = _e70;
    let _e74 = copied.y;
    output[u32((row + 1u))] = _e74;
    let _e80 = copied.z;
    output[u32((row + 2u))] = _e80;
    storageBarrier();
    workgroupBarrier();
    let _e87 = values[next].x;
    output[u32((row + 3u))] = _e87;
    let _e94 = values[next].y;
    output[u32((row + 4u))] = _e94;
    let _e101 = values[next].z;
    output[u32((row + 5u))] = _e101;
    let _e107 = broadcast.x;
    output[u32((row + 6u))] = _e107;
    let _e113 = broadcast.y;
    output[u32((row + 7u))] = _e113;
    let _e119 = broadcast.z;
    output[u32((row + 8u))] = _e119;
}
