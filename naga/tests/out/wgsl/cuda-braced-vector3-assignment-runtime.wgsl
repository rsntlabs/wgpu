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
    var cursor: u32;
    var local_2: int3_;
    var words: uint3_;
    var local_3: uint3_;
    var floats: float3_;
    var local_4: float3_;
    var empty: float3_;
    var local_5: float3_;
    var local_6: int3_;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let _e13 = input[lane];
    value = _e13;
    let _e16 = value.z;
    local.x = _e16;
    let _e20 = value.x;
    local.y = _e20;
    let _e23 = value.y;
    local.z = _e23;
    let _e25 = local;
    value = _e25;
    let base = (1u + (lane * 6u));
    let _e30 = value;
    output[base] = _e30;
    let seed = input[lane].x;
    local_1.x = (seed + 30i);
    local_1.y = i32();
    local_1.z = i32();
    let _e44 = local_1;
    value = _e44;
    let _e45 = value;
    output[u32((base + 1u))] = _e45;
    cursor = 0u;
    let _e52 = cursor;
    cursor = (_e52 + u32(1i));
    let _e56 = cursor;
    local_2.x = i32(_e56);
    let _e60 = cursor;
    cursor = (_e60 + u32(1i));
    let _e64 = cursor;
    local_2.y = i32(_e64);
    let _e67 = cursor;
    cursor = (_e67 + u32(1i));
    let _e71 = cursor;
    local_2.z = i32(_e71);
    let _e74 = local_2;
    let _e75 = cursor;
    cursor = (_e75 + u32(1i));
    output[u32((base + _e75))] = _e74;
    words.x = 9u;
    words.y = 8u;
    words.z = 7u;
    local_3.x = u32(seed);
    local_3.y = (u32(seed) + 1u);
    local_3.z = (u32(seed) + 2u);
    let _e100 = local_3;
    words = _e100;
    floats.x = 9f;
    floats.y = 8f;
    floats.z = 7f;
    local_4 = float3_();
    let _e110 = local_4;
    floats = _e110;
    let _e111 = floats;
    empty = _e111;
    local_5.x = 1f;
    local_5.y = 2f;
    local_5.z = f32();
    let _e120 = local_5;
    floats = _e120;
    let _e121 = cursor;
    local_6.x = i32(_e121);
    let _e126 = words.z;
    local_6.y = i32(_e126);
    let _e131 = floats.z;
    let _e132 = empty.x;
    let _e135 = empty.y;
    let _e138 = empty.z;
    local_6.z = i32((((_e131 + _e132) + _e135) + _e138));
    let _e142 = local_6;
    output[u32((base + 4u))] = _e142;
}
