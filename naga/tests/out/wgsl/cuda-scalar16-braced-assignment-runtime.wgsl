enable wgpu_int16;

struct type_4 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<i16>;
@group(0) @binding(1)
var<storage, read_write> output: array<i16>;
@group(0) @binding(2)
var<storage, read_write> observations: array<u32>;
@group(0) @binding(3)
var<uniform> count: type_4;

@compute @workgroup_size(4, 1, 1)
fn scalar16_braced_assignment(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var value: i16;
    var local: u32;
    var local_1: u32;
    var values: array<i16, 3>;
    var cursor: u32;
    var local_2: u32;
    var local_3: u32;
    var word: u16;
    var local_4: u32;
    var local_5: u32;
    var local_6: u32;
    var local_7: u32;
    var local_8: u32;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let base = (2u + (lane * 8u));
    value = i16(9i);
    value = i16(-(32768i));
    let _e21 = value;
    output[base] = _e21;
    value = i16(32767i);
    let _e26 = value;
    local = u32((base + 1u));
    let _e31 = local;
    output[_e31] = _e26;
    value = i16(0);
    let _e34 = value;
    local_1 = u32((base + 2u));
    let _e39 = local_1;
    output[_e39] = _e34;
    values[0] = i16(9i);
    values[1] = i16(8i);
    values[2] = i16(7i);
    cursor = 0u;
    let _e53 = cursor;
    cursor = (_e53 + u32(1i));
    let _e57 = cursor;
    let _e59 = cursor;
    cursor = (_e59 + u32(1i));
    values[_e59] = i16(_e57);
    let _e66 = values[1i];
    local_2 = u32((base + 3u));
    let _e71 = local_2;
    output[_e71] = _e66;
    let _e75 = input[lane];
    value = _e75;
    let _e76 = value;
    local_3 = u32((base + 4u));
    let _e81 = local_3;
    output[_e81] = _e76;
    word = u16(7i);
    word = u16(65535i);
    let offset = (4u + (lane * 8u));
    let _e92 = word;
    observations[offset] = u32(_e92);
    word = u16(32768i);
    let _e98 = word;
    local_4 = u32((offset + 1u));
    let _e104 = local_4;
    observations[_e104] = u32(_e98);
    word = u16(0);
    let _e107 = word;
    local_5 = u32((offset + 2u));
    let _e113 = local_5;
    observations[_e113] = u32(_e107);
    let _e115 = cursor;
    local_6 = u32((offset + 3u));
    let _e120 = local_6;
    observations[_e120] = _e115;
    let _e124 = values[0i];
    local_7 = u32((offset + 4u));
    let _e130 = local_7;
    observations[_e130] = u32(_e124);
    let _e134 = values[2i];
    local_8 = u32((offset + 5u));
    let _e140 = local_8;
    observations[_e140] = u32(_e134);
}
