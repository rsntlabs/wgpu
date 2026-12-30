struct type_3 {
    value: u32,
}

@group(0) @binding(0)
var<uniform> enabled_1: type_3;
@group(0) @binding(1)
var<uniform> frozen: type_3;
@group(0) @binding(2)
var<storage, read_write> output: array<u32>;

fn flag_overload(value: bool) -> i32 {
    var local_1: i32;

    if value {
        local_1 = 31i;
    } else {
        local_1 = 17i;
    }
    let _e6 = local_1;
    return _e6;
}

@compute @workgroup_size(4, 1, 1)
fn boolean_parameters(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var enabled: bool;
    var local: i32;

    let _e3 = enabled_1.value;
    enabled = ((_e3 & 255u) != 0u);
    let _e11 = frozen.value;
    let frozen_1 = ((_e11 & 255u) != 0u);
    let index = (4u + (threadIdx.x * 8u));
    let original = enabled;
    let _e22 = enabled;
    output[index] = u32(_e22);
    let _e26 = enabled;
    let _e27 = flag_overload(_e26);
    output[u32((index + 1u))] = u32(_e27);
    let _e33 = enabled;
    enabled = !(_e33);
    let _e35 = enabled;
    output[u32((index + 2u))] = u32(_e35);
    let _e41 = enabled;
    let _e42 = flag_overload(_e41);
    output[u32((index + 3u))] = u32(_e42);
    output[u32((index + 4u))] = u32(frozen_1);
    local = i32();
    if frozen_1 {
        local = 7i;
    } else {
        local = 9i;
    }
    let _e60 = local;
    output[u32((index + 5u))] = u32(_e60);
    let _e66 = flag_overload(original);
    output[u32((index + 6u))] = u32(_e66);
    let _e72 = enabled;
    output[u32((index + 7u))] = u32((i32(_e72) != i32(frozen_1)));
}
