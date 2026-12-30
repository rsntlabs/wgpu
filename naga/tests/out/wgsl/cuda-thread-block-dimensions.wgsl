struct dim3_ {
    x: u32,
    y: u32,
    z: u32,
}

struct uint3_ {
    x: u32,
    y: u32,
    z: u32,
}

@group(0) @binding(0)
var<storage, read_write> output: array<u32>;

fn kind(value: dim3_) -> u32 {
    var value_1: dim3_;

    value_1 = value;
    return 11u;
}

fn kind_1(value_2: uint3_) -> u32 {
    var value_3: uint3_;

    value_3 = value_2;
    return 22u;
}

@compute @workgroup_size(4, 3, 2)
fn dimensions(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var local: dim3_;
    var block: dim3_;
    var extent: dim3_;
    var legacy: dim3_;
    var copied: dim3_;
    var packed: uint3_;

    local = dim3_(threadIdx.x, threadIdx.y, threadIdx.z);
    block = dim3_(blockIdx.x, blockIdx.y, blockIdx.z);
    extent = dim3_(4u, 3u, 2u);
    legacy = dim3_(4u, 3u, 2u);
    let _e22 = local;
    copied = _e22;
    let _e25 = copied.x;
    copied.x = (_e25 + u32(1i));
    let _e29 = extent;
    packed = uint3_(_e29.x, _e29.y, _e29.z);
    let local_index = (threadIdx.x + (4u * (threadIdx.y + (3u * threadIdx.z))));
    let block_index = (blockIdx.x + (2u * (blockIdx.y + (2u * blockIdx.z))));
    let offset = (((block_index * 24u) + local_index) * 16u);
    let _e59 = local.x;
    output[offset] = _e59;
    let _e63 = local.y;
    output[u32((offset + 1u))] = _e63;
    let _e69 = local.z;
    output[u32((offset + 2u))] = _e69;
    let _e75 = block.x;
    output[u32((offset + 3u))] = _e75;
    let _e81 = block.y;
    output[u32((offset + 4u))] = _e81;
    let _e87 = block.z;
    output[u32((offset + 5u))] = _e87;
    let _e93 = extent.x;
    output[u32((offset + 6u))] = _e93;
    let _e99 = extent.y;
    output[u32((offset + 7u))] = _e99;
    let _e105 = extent.z;
    output[u32((offset + 8u))] = _e105;
    let _e111 = legacy.x;
    output[u32((offset + 9u))] = _e111;
    let _e117 = legacy.y;
    output[u32((offset + 10u))] = _e117;
    let _e123 = legacy.z;
    output[u32((offset + 11u))] = _e123;
    let _e128 = local;
    let _e129 = kind(_e128);
    let _e130 = packed;
    let _e131 = kind_1(_e130);
    output[u32((offset + 12u))] = (_e129 + _e131);
    let _e138 = copied.x;
    output[u32((offset + 13u))] = _e138;
    output[u32((offset + 14u))] = dim3_(threadIdx.x, threadIdx.y, threadIdx.z).x;
    let _e153 = packed.z;
    output[u32((offset + 15u))] = _e153;
}
