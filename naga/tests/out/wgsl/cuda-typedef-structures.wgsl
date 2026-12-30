struct Pair_cuda_record_0_ {
    low: u32,
    high: u32,
}

struct PacketTag_cuda_record_1_ {
    pair: Pair_cuda_record_0_,
    samples: array<u32, 2>,
}

struct type_3 {
    value: u32,
}

struct Bias_cuda_record_2_ {
    value: u32,
}

@group(0) @binding(0)
var<storage, read_write> output: array<PacketTag_cuda_record_1_>;
@group(0) @binding(1)
var<storage> input: array<PacketTag_cuda_record_1_>;
@group(0) @binding(2)
var<uniform> count: type_3;
@group(0) @binding(0)
var<storage, read_write> output_1: array<Pair_cuda_record_0_>;
@group(0) @binding(1)
var<storage> input_1: array<Pair_cuda_record_0_>;
@group(0) @binding(2)
var<uniform> count_1: type_3;
@group(0) @binding(0)
var<storage, read_write> output_2: array<PacketTag_cuda_record_1_>;
@group(0) @binding(1)
var<storage> input_2: array<PacketTag_cuda_record_1_>;
@group(0) @binding(2)
var<uniform> count_2: type_3;

fn rotated_pair(value: Pair_cuda_record_0_) -> Pair_cuda_record_0_ {
    var value_1: Pair_cuda_record_0_;
    var local: Pair_cuda_record_0_;

    value_1 = value;
    let _e4 = value_1.high;
    local.low = _e4;
    let _e8 = value_1.low;
    local.high = _e8;
    let _e9 = local;
    return _e9;
}

@compute @workgroup_size(4, 1, 1)
fn copy_records_Pair(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    let count_3 = count_1.value;
    let index = ((blockIdx.x * 4u) + threadIdx.x);
    if (index < count_3) {
        let _e13 = input_1[index];
        output_1[index] = _e13;
    }
}

@compute @workgroup_size(4, 1, 1)
fn copy_records_PacketTag(@builtin(workgroup_id) blockIdx_1: vec3<u32>, @builtin(local_invocation_id) threadIdx_1: vec3<u32>) {
    let count_4 = count_2.value;
    let index_1 = ((blockIdx_1.x * 4u) + threadIdx_1.x);
    if (index_1 < count_4) {
        let _e13 = input_2[index_1];
        output_2[index_1] = _e13;
    }
}

@compute @workgroup_size(4, 1, 1)
fn transform_records(@builtin(workgroup_id) blockIdx_2: vec3<u32>, @builtin(local_invocation_id) threadIdx_2: vec3<u32>) {
    var bias: Bias_cuda_record_2_;
    var packet: PacketTag_cuda_record_1_;

    let count_5 = count.value;
    let index_2 = ((blockIdx_2.x * 4u) + threadIdx_2.x);
    if (index_2 >= count_5) {
        return;
    }
    bias.value = (index_2 + 1u);
    let _e17 = input[index_2];
    packet = _e17;
    let _e20 = packet.pair;
    let _e21 = rotated_pair(_e20);
    packet.pair = _e21;
    let _e24 = bias.value;
    let _e28 = packet.samples[0i];
    packet.samples[0i] = (_e28 + _e24);
    let _e33 = packet.samples[1i];
    packet.samples[1i] = (_e33 ^ 2779077210u);
    let _e36 = packet;
    output[index_2] = _e36;
}
