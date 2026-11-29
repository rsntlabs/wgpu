struct int3_ {
    x: i32,
    y: i32,
    z: i32,
}

struct type_3 {
    value: u32,
}

struct uint3_ {
    x: u32,
    y: u32,
    z: u32,
}

struct float3_ {
    x: f32,
    y: f32,
    z: f32,
}

@group(0) @binding(0)
var<storage> input: array<int3_>;
@group(0) @binding(1)
var<storage, read_write> output: array<int3_>;
@group(0) @binding(2)
var<uniform> count: type_3;

@compute @workgroup_size(4, 1, 1)
fn braced_vector3_assignment(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var value: int3_;
    var local: int3_;
    var local_1: int3_;
    var local_2: u32;
    var cursor: u32;
    var local_3: u32;
    var local_4: int3_;
    var words: uint3_;
    var local_5: uint3_;
    var floats: float3_;
    var local_6: float3_;
    var empty: float3_;
    var local_7: float3_;
    var local_8: u32;
    var local_9: int3_;
    var local_10: int3_;
    var local_11: int3_;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let _e13 = input[lane];
    local_11 = _e13;
    let _e15 = local_11;
    local_10 = _e15;
    let _e17 = local_10;
    value = _e17;
    let _e20 = value.z;
    local.x = _e20;
    let _e24 = value.x;
    local.y = _e24;
    let _e27 = value.y;
    local.z = _e27;
    let _e29 = local;
    value = _e29;
    let base = (1u + (lane * 6u));
    let _e34 = value;
    output[base] = _e34;
    let seed = input[lane].x;
    local_1.x = (seed + 30i);
    local_1.y = i32();
    local_1.z = i32();
    let _e48 = local_1;
    value = _e48;
    let _e49 = value;
    local_2 = u32((base + 1u));
    let _e54 = local_2;
    output[_e54] = _e49;
    cursor = 0u;
    let _e58 = cursor;
    cursor = (_e58 + u32(1i));
    let _e62 = cursor;
    local_4.x = i32(_e62);
    let _e66 = cursor;
    cursor = (_e66 + u32(1i));
    let _e70 = cursor;
    local_4.y = i32(_e70);
    let _e73 = cursor;
    cursor = (_e73 + u32(1i));
    let _e77 = cursor;
    local_4.z = i32(_e77);
    let _e80 = local_4;
    let _e81 = cursor;
    cursor = (_e81 + u32(1i));
    local_3 = u32((base + _e81));
    let _e88 = local_3;
    output[_e88] = _e80;
    words.x = 9u;
    words.y = 8u;
    words.z = 7u;
    local_5.x = u32(seed);
    local_5.y = (u32(seed) + 1u);
    local_5.z = (u32(seed) + 2u);
    let _e108 = local_5;
    words = _e108;
    floats.x = 9f;
    floats.y = 8f;
    floats.z = 7f;
    local_6 = float3_();
    let _e118 = local_6;
    floats = _e118;
    let _e119 = floats;
    empty = _e119;
    local_7.x = 1f;
    local_7.y = 2f;
    local_7.z = f32();
    let _e128 = local_7;
    floats = _e128;
    let _e129 = cursor;
    local_9.x = i32(_e129);
    let _e134 = words.z;
    local_9.y = i32(_e134);
    let _e139 = floats.z;
    let _e140 = empty.x;
    let _e143 = empty.y;
    let _e146 = empty.z;
    local_9.z = i32((((_e139 + _e140) + _e143) + _e146));
    let _e150 = local_9;
    local_8 = u32((base + 4u));
    let _e155 = local_8;
    output[_e155] = _e150;
}
