struct float3_ {
    x: f32,
    y: f32,
    z: f32,
}

struct Sample_cuda_record_0_ {
    position: float3_,
    tag: u32,
}

struct Packet_cuda_record_1_ {
    serial: u32,
    uv: vec2<f32>,
    samples: array<Sample_cuda_record_0_, 2>,
    weights: array<array<f32, 2>, 2>,
    colour: vec4<f32>,
}

struct Packet_cuda_record_2_ {
    w: i32,
    x: i32,
}

@group(0) @binding(0)
var<storage> input: array<Packet_cuda_record_1_>;
@group(0) @binding(1)
var<storage, read_write> output: array<Packet_cuda_record_1_>;

fn adjust(value: Packet_cuda_record_1_, bias: i32) -> Packet_cuda_record_1_ {
    var value_1: Packet_cuda_record_1_;

    value_1 = value;
    let _e5 = value_1.serial;
    value_1.serial = (_e5 + u32(bias));
    let _e12 = value_1.weights[0i][1i];
    let _e18 = value_1.samples[1i].position.x;
    value_1.samples[1i].position.x = (_e18 + _e12);
    let _e24 = value_1.samples[0i].tag;
    value_1.weights[1i][0i] = f32(_e24);
    let _e31 = value_1;
    return _e31;
}

fn operator_u002b(left: Packet_cuda_record_1_, right: Packet_cuda_record_1_) -> Packet_cuda_record_1_ {
    var left_1: Packet_cuda_record_1_;
    var right_1: Packet_cuda_record_1_;

    left_1 = left;
    right_1 = right;
    let _e6 = right_1.serial;
    let _e7 = left_1.serial;
    left_1.serial = (_e7 + _e6);
    let _e13 = right_1.uv.y;
    let _e14 = left_1.uv.x;
    left_1.uv.x = (_e14 + _e13);
    let _e16 = left_1;
    return _e16;
}

@compute @workgroup_size(2, 1, 1)
fn structures(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var original: Packet_cuda_record_1_;
    var changed: Packet_cuda_record_1_;
    var local: Packet_cuda_record_2_;
    var combined: Packet_cuda_record_1_;
    var sample: i32;
    var row: i32;
    var column: i32;

    let lane = threadIdx.x;
    if (lane >= 2u) {
        return;
    }
    let _e6 = input[lane];
    original = _e6;
    let _e8 = original;
    let _e12 = adjust(_e8, (3i + i32(lane)));
    changed = _e12;
    {
        local.w = 7i;
        local.x = 11i;
        let _e21 = local.w;
        let _e22 = local.x;
        let _e29 = changed.samples[0i].tag;
        changed.samples[0i].tag = (_e29 + u32((_e21 + _e22)));
    }
    let _e31 = changed;
    let _e32 = original;
    let _e33 = operator_u002b(_e31, _e32);
    combined = _e33;
    let _e36 = original.serial;
    let _e43 = combined.weights[0i][0i];
    combined.weights[0i][0i] = (_e43 + f32(_e36));
    let _e46 = combined.serial;
    combined.colour.w = f32(_e46);
    let slot = (lane + 1u);
    let _e53 = combined.serial;
    output[slot].serial = _e53;
    let _e58 = combined.uv;
    output[slot].uv = _e58;
    {
        sample = 0i;
        loop {
            let _e63 = sample;
            if (_e63 < 2i) {
            } else {
                break;
            }
            let _e67 = sample;
            let _e69 = combined.samples[_e67];
            let _e70 = sample;
            output[slot].samples[u32(_e70)] = _e69;
            continuing {
                let _e75 = sample;
                sample = (_e75 + 1i);
            }
        }
    }
    {
        row = 0i;
        loop {
            let _e80 = row;
            if (_e80 < 2i) {
            } else {
                break;
            }
            {
                column = 0i;
                loop {
                    let _e85 = column;
                    if (_e85 < 2i) {
                    } else {
                        break;
                    }
                    let _e89 = row;
                    let _e91 = column;
                    let _e93 = combined.weights[_e89][_e91];
                    let _e94 = row;
                    let _e96 = column;
                    output[slot].weights[u32(_e94)][u32(_e96)] = _e93;
                    continuing {
                        let _e102 = column;
                        column = (_e102 + 1i);
                    }
                }
            }
            continuing {
                let _e105 = row;
                row = (_e105 + 1i);
            }
        }
    }
    let _e109 = combined.colour;
    output[slot].colour = _e109;
}
