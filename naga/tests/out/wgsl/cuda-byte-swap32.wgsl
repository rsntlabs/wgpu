@group(0) @binding(0)
var<storage, read_write> output: array<u32>;
@group(0) @binding(1)
var<storage> input: array<u32>;

fn swap_result(value_2: u32) -> i32 {
    return 1i;
}

@compute @workgroup_size(4, 1, 1)
fn byte_swap32_(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var row: u32;
    var value: u32;
    var value_1: u32;
    var local: u32;
    var local_1: bool;
    var local_2: bool;
    var index: u32;

    let lane = threadIdx.x;
    let count = input[u32(0i)];
    {
        row = lane;
        loop {
            let _e8 = row;
            if (_e8 < count) {
            } else {
                break;
            }
            let _e10 = row;
            let _e15 = input[u32((1u + _e10))];
            value = _e15;
            let _e17 = value;
            let _e32 = row;
            output[u32((4u + (_e32 * 2u)))] = ((((_e17 & 255u) << 24u) | ((_e17 & 65280u) << 8u)) | (((_e17 >> 8u) & 65280u) | (_e17 >> 24u)));
            let _e40 = value;
            let _e54 = ((((_e40 & 255u) << 24u) | ((_e40 & 65280u) << 8u)) | (((_e40 >> 8u) & 65280u) | (_e40 >> 24u)));
            let _e69 = row;
            output[u32((5u + (_e69 * 2u)))] = ((((_e54 & 255u) << 24u) | ((_e54 & 65280u) << 8u)) | (((_e54 >> 8u) & 65280u) | (_e54 >> 24u)));
            continuing {
                let _e76 = row;
                row = (_e76 + 4u);
            }
        }
    }
    let base = ((4u + (count * 2u)) + (lane * 10u));
    value_1 = (16909060u + lane);
    let _e89 = value_1;
    value_1 = (_e89 + u32(1i));
    output[base] = ((((_e89 & 255u) << 24u) | ((_e89 & 65280u) << 8u)) | (((_e89 >> 8u) & 65280u) | (_e89 >> 24u)));
    let _e109 = value_1;
    value_1 = (_e109 + u32(1i));
    output[u32((base + 1u))] = ((((_e109 & 255u) << 24u) | ((_e109 & 65280u) << 8u)) | (((_e109 >> 8u) & 65280u) | (_e109 >> 24u)));
    let _e131 = value_1;
    output[u32((base + 2u))] = _e131;
    if ((lane & 1u) == 0u) {
        let _e140 = value_1;
        value_1 = (_e140 + u32(1i));
        local = ((((_e140 & 255u) << 24u) | ((_e140 & 65280u) << 8u)) | (((_e140 >> 8u) & 65280u) | (_e140 >> 24u)));
    } else {
        local = 0u;
    }
    let _e161 = value_1;
    output[u32((base + 3u))] = _e161;
    local_1 = false;
    if false {
        let _e168 = value_1;
        value_1 = (_e168 + u32(1i));
        local_1 = (((((_e168 & 255u) << 24u) | ((_e168 & 65280u) << 8u)) | (((_e168 >> 8u) & 65280u) | (_e168 >> 24u))) != 0u);
    }
    local_2 = true;
    if true {
    } else {
        let _e190 = value_1;
        value_1 = (_e190 + u32(1i));
        local_2 = (((((_e190 & 255u) << 24u) | ((_e190 & 65280u) << 8u)) | (((_e190 >> 8u) & 65280u) | (_e190 >> 24u))) != 0u);
    }
    let _e210 = value_1;
    value_1 = (_e210 + u32(1i));
    let _e214 = value_1;
    output[u32((base + 4u))] = _e214;
    index = 1u;
    let _e221 = index;
    index = (_e221 + u32(1i));
    let _e226 = input[_e221];
    output[u32((base + 5u))] = ((((_e226 & 255u) << 24u) | ((_e226 & 65280u) << 8u)) | (((_e226 >> 8u) & 65280u) | (_e226 >> 24u)));
    let _e245 = index;
    output[u32((base + 6u))] = _e245;
    let _e250 = value_1;
    let _e265 = swap_result(((((_e250 & 255u) << 24u) | ((_e250 & 65280u) << 8u)) | (((_e250 >> 8u) & 65280u) | (_e250 >> 24u))));
    output[u32((base + 7u))] = u32(_e265);
    output[u32((base + 8u))] = ((((4294967295u & 255u) << 24u) | ((4294967295u & 65280u) << 8u)) | (((4294967295u >> 8u) & 65280u) | (4294967295u >> 24u)));
    let _e290 = value_1;
    let _e304 = ((((_e290 & 255u) << 24u) | ((_e290 & 65280u) << 8u)) | (((_e290 >> 8u) & 65280u) | (_e290 >> 24u)));
    output[u32((base + 9u))] = ((((_e304 & 255u) << 24u) | ((_e304 & 65280u) << 8u)) | (((_e304 >> 8u) & 65280u) | (_e304 >> 24u)));
}
