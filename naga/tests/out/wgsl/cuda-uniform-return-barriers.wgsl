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
    switch enabled {
        case 0u: {
            return;
        }
        default: {
            break;
        }
    }
    storageBarrier();
    workgroupBarrier();
    return;
}

@compute @workgroup_size(4, 1, 1)
fn exchange_tiles(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var neighbor: u32;

    let tiles_1 = tiles.value;
    let enabled_2 = enabled_1.value;
    switch enabled_2 {
        case 0u: {
            return;
        }
        default: {
            break;
        }
    }
    if (blockIdx.x >= tiles_1) {
        return;
    }
    let lane = threadIdx.x;
    let base = (blockIdx.x * 4u);
    let _e18 = input[u32((base + lane))];
    tile[lane] = _e18;
    storageBarrier();
    workgroupBarrier();
    let _e26 = tile[((lane + 1u) % 4u)];
    neighbor = _e26;
    let _e28 = neighbor;
    staged[lane] = _e28;
    let remaining = ((tiles_1 - blockIdx.x) - 1u);
    synchronize(remaining);
    if (remaining != 0u) {
        let _e42 = staged[((lane + 1u) % 4u)];
        neighbor = _e42;
    }
    let _e43 = neighbor;
    output[u32(((4u + base) + lane))] = _e43;
}
