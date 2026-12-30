@group(0) @binding(0)
var<storage, read_write> output: array<i32>;

@compute @workgroup_size(4, 1, 1)
fn void_forms(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var value: i32;
    var index: i32;
    var local: u32;
    var local_1: u32;
    var Count: i32;
    var array_: array<i32, 3>;

    let lane = threadIdx.x;
    let base = (4u + (lane * 6u));
    value = i32(lane);
    let _e8 = value;
    value = (_e8 + 1i);
    let _e11 = value;
    value = (_e11 + 1i);
    let _e14 = value;
    output[base] = _e14;
    let _e17 = value;
    value = (_e17 + 1i);
    let _e20 = value;
    value = (_e20 + 1i);
    let _e23 = value;
    output[u32((base + 1u))] = _e23;
    if ((lane & 1u) == 0u) {
        let _e32 = value;
        value = (_e32 + 3i);
    } else {
        let _e35 = value;
        value = (_e35 + 7i);
    }
    let _e38 = value;
    output[u32((base + 2u))] = _e38;
    let _e43 = value;
    value = (_e43 + 1i);
    let _e46 = value;
    value = (_e46 + 1i);
    let _e49 = value;
    output[u32((base + 3u))] = _e49;
    index = 0i;
    let _e56 = index;
    index = (_e56 + 1i);
    local = u32(_e56);
    let _e61 = index;
    index = (_e61 + 1i);
    local_1 = u32(_e61);
    let _e66 = index;
    output[u32((base + 4u))] = _e66;
    Count = 3i;
    array_ = array<i32, 3>();
    let _e77 = array_[2i];
    output[u32((base + 5u))] = _e77;
}
