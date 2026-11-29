struct type_2 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> tiles: type_2;
@group(0) @binding(3)
var<uniform> enabled_1: type_2;
var<workgroup> tile: array<u32, 4>;
var<workgroup> staged: array<u32, 4>;

fn synchronize(enabled: u32) {
    if !((enabled != 0u)) {
        return;
    }
    storageBarrier();
    workgroupBarrier();
    return;
}

@compute @workgroup_size(4, 1, 1)
fn exchange_tiles(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var local: u32;
    var neighbor: u32;
    var local_1: u32;

    let tiles_1 = tiles.value;
    let enabled_2 = enabled_1.value;
    if !((enabled_2 != 0u)) {
        return;
    }
    if (blockIdx.x >= tiles_1) {
        return;
    }
    let lane = threadIdx.x;
    let base = (blockIdx.x * 4u);
    local = u32((base + lane));
    let _e20 = local;
    let _e23 = input[_e20];
    tile[lane] = _e23;
    storageBarrier();
    workgroupBarrier();
    let _e31 = tile[((lane + 1u) % 4u)];
    neighbor = _e31;
    let _e33 = neighbor;
    staged[lane] = _e33;
    let remaining = ((tiles_1 - blockIdx.x) - 1u);
    synchronize(remaining);
    if (remaining != 0u) {
        let _e47 = staged[((lane + 1u) % 4u)];
        neighbor = _e47;
    }
    let _e48 = neighbor;
    local_1 = u32(((4u + base) + lane));
    let _e54 = local_1;
    output[_e54] = _e48;
}
