struct type_3 {
    value: u32,
}

@group(0) @binding(0)
var<storage, read_write> out: array<f32>;
@group(0) @binding(1)
var<storage> input: array<f32>;
@group(0) @binding(2)
var<uniform> n: type_3;

@compute @workgroup_size(64, 1, 1)
fn float_separators(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var base: u32;

    let n_1 = n.value;
    let i = ((blockIdx.x * 64u) + threadIdx.x);
    if (i < n_1) {
        base = (i * 12u);
        let _e14 = base;
        out[_e14] = 1024.5f;
        let _e18 = base;
        out[u32((_e18 + 1u))] = 0.125f;
        let _e24 = base;
        out[u32((_e24 + 2u))] = 12f;
        let _e30 = base;
        out[u32((_e30 + 3u))] = 25f;
        let _e36 = base;
        out[u32((_e36 + 4u))] = 0.5f;
        let _e42 = base;
        out[u32((_e42 + 5u))] = 6.25f;
        let _e50 = base;
        out[u32((_e50 + 6u))] = -(1024.5f);
        let _e55 = base;
        out[u32((_e55 + 7u))] = 0.125f;
        let _e61 = base;
        out[u32((_e61 + 8u))] = 3.1415927f;
        let _e67 = base;
        out[u32((_e67 + 9u))] = 1f;
        let _e73 = base;
        out[u32((_e73 + 10u))] = 1.0000002f;
        let _e81 = input[i];
        let _e86 = base;
        out[u32((_e86 + 11u))] = ((_e81 * 0.25f) + 10f);
    }
}
