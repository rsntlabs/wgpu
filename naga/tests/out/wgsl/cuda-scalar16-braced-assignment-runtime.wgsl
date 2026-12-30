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
    var values: array<i16, 3>;
    var cursor: u32;
    var word: u16;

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
    output[u32((base + 1u))] = _e26;
    value = i16(0);
    let _e32 = value;
    output[u32((base + 2u))] = _e32;
    values[0] = i16(9i);
    values[1] = i16(8i);
    values[2] = i16(7i);
    cursor = 0u;
    let _e49 = cursor;
    cursor = (_e49 + u32(1i));
    let _e53 = cursor;
    let _e55 = cursor;
    cursor = (_e55 + u32(1i));
    values[_e55] = i16(_e53);
    let _e62 = values[1i];
    output[u32((base + 3u))] = _e62;
    let _e69 = input[lane];
    value = _e69;
    let _e70 = value;
    output[u32((base + 4u))] = _e70;
    word = u16(7i);
    word = u16(65535i);
    let offset = (4u + (lane * 8u));
    let _e84 = word;
    observations[offset] = u32(_e84);
    word = u16(32768i);
    let _e90 = word;
    observations[u32((offset + 1u))] = u32(_e90);
    word = u16(0);
    let _e97 = word;
    observations[u32((offset + 2u))] = u32(_e97);
    let _e103 = cursor;
    observations[u32((offset + 3u))] = _e103;
    let _e110 = values[0i];
    observations[u32((offset + 4u))] = u32(_e110);
    let _e118 = values[2i];
    observations[u32((offset + 5u))] = u32(_e118);
}
