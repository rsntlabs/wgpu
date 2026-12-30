struct type_2 {
    value: i32,
}

@group(0) @binding(0)
var<storage, read_write> out: array<i32>;
@group(0) @binding(1)
var<uniform> value_1: type_2;

@compute @workgroup_size(1, 1, 1)
fn updates(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var value: i32;

    let _e3 = value_1.value;
    value = _e3;
    let previous = value;
    value = (previous + 1i);
    let _e9 = u32(threadIdx.x);
    let _e12 = out[_e9];
    out[_e9] = (_e12 + previous);
    let _e15 = value;
    value = (_e15 + 1i);
    let _e18 = value;
    out[u32(threadIdx.x)] = _e18;
}
