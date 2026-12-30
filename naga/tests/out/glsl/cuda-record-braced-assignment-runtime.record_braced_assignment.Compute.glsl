#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct AssignPair_cuda_record_0_ {
    int x;
    int y;
};
struct dim3_ {
    uint x;
    uint y;
    uint z;
};
struct AssignBundle_cuda_record_1_ {
    AssignPair_cuda_record_0_ pair;
    uint values[2];
    dim3_ shape;
};
struct type_5 {
    uint value;
};
layout(std430) readonly buffer type_3_block_0Compute { AssignPair_cuda_record_0_ _group_0_binding_0_cs[]; };

layout(std430) buffer type_4_block_1Compute { AssignBundle_cuda_record_1_ _group_0_binding_1_cs[]; };

layout(std140) uniform type_5_block_2Compute { type_5 _group_0_binding_2_cs; };


void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    AssignBundle_cuda_record_1_ value = AssignBundle_cuda_record_1_(AssignPair_cuda_record_0_(0, 0), uint[2](0u, 0u), dim3_(0u, 0u, 0u));
    AssignBundle_cuda_record_1_ local = AssignBundle_cuda_record_1_(AssignPair_cuda_record_0_(0, 0), uint[2](0u, 0u), dim3_(0u, 0u, 0u));
    AssignBundle_cuda_record_1_ local_1 = AssignBundle_cuda_record_1_(AssignPair_cuda_record_0_(0, 0), uint[2](0u, 0u), dim3_(0u, 0u, 0u));
    uint local_2 = 0u;
    AssignPair_cuda_record_0_ target = AssignPair_cuda_record_0_(0, 0);
    AssignPair_cuda_record_0_ snapshot = AssignPair_cuda_record_0_(0, 0);
    AssignPair_cuda_record_0_ local_3 = AssignPair_cuda_record_0_(0, 0);
    AssignBundle_cuda_record_1_ local_4 = AssignBundle_cuda_record_1_(AssignPair_cuda_record_0_(0, 0), uint[2](0u, 0u), dim3_(0u, 0u, 0u));
    AssignPair_cuda_record_0_ pairs[3] = AssignPair_cuda_record_0_[3](AssignPair_cuda_record_0_(0, 0), AssignPair_cuda_record_0_(0, 0), AssignPair_cuda_record_0_(0, 0));
    uint cursor = 0u;
    uint counter = 0u;
    AssignPair_cuda_record_0_ local_5 = AssignPair_cuda_record_0_(0, 0);
    AssignBundle_cuda_record_1_ local_6 = AssignBundle_cuda_record_1_(AssignPair_cuda_record_0_(0, 0), uint[2](0u, 0u), dim3_(0u, 0u, 0u));
    AssignPair_cuda_record_0_ a = AssignPair_cuda_record_0_(0, 0);
    AssignPair_cuda_record_0_ b = AssignPair_cuda_record_0_(0, 0);
    AssignPair_cuda_record_0_ local_7 = AssignPair_cuda_record_0_(0, 0);
    AssignPair_cuda_record_0_ local_8 = AssignPair_cuda_record_0_(0, 0);
    AssignBundle_cuda_record_1_ local_9 = AssignBundle_cuda_record_1_(AssignPair_cuda_record_0_(0, 0), uint[2](0u, 0u), dim3_(0u, 0u, 0u));
    AssignBundle_cuda_record_1_ copied = AssignBundle_cuda_record_1_(AssignPair_cuda_record_0_(0, 0), uint[2](0u, 0u), dim3_(0u, 0u, 0u));
    uint count_1 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (1u + (lane * 8u));
    value.pair.x = 9;
    value.pair.y = 8;
    value.values[0] = 7u;
    value.values[1] = 6u;
    value.shape = dim3_(5u, 4u, 3u);
    local = AssignBundle_cuda_record_1_(AssignPair_cuda_record_0_(0, 0), uint[2](0u, 0u), dim3_(1u, 1u, 1u));
    AssignBundle_cuda_record_1_ _e39 = local;
    value = _e39;
    AssignBundle_cuda_record_1_ _e40 = value;
    _group_0_binding_1_cs[base] = _e40;
    local_1.pair.x = 7;
    local_1.pair.y = 11;
    local_1.values[0] = 13u;
    local_2 = 1u;
    bool loop_init = true;
    while(true) {
        if (!loop_init) {
            uint _e59 = local_2;
            local_2 = (_e59 + 1u);
        }
        loop_init = false;
        uint _e54 = local_2;
        if ((_e54 >= 2u)) {
            break;
        }
        local_1.values[_e54] = 0u;
    }
    local_1.shape = dim3_(1u, 1u, 1u);
    AssignBundle_cuda_record_1_ _e67 = local_1;
    value = _e67;
    AssignBundle_cuda_record_1_ _e68 = value;
    _group_0_binding_1_cs[uint((base + 1u))] = _e68;
    AssignPair_cuda_record_0_ _e75 = _group_0_binding_0_cs[lane];
    target = _e75;
    int _e78 = target.y;
    local_3.x = _e78;
    int _e83 = target.x;
    local_3.y = _e83;
    AssignPair_cuda_record_0_ _e84 = local_3;
    target = _e84;
    AssignPair_cuda_record_0_ _e85 = target;
    snapshot = _e85;
    target.x = 99;
    AssignPair_cuda_record_0_ _e89 = snapshot;
    local_4.pair = _e89;
    int _e94 = target.x;
    local_4.values[0] = uint(_e94);
    int _e99 = target.y;
    local_4.values[1] = uint(_e99);
    local_4.shape = dim3_(17u, 19u, 23u);
    AssignBundle_cuda_record_1_ _e106 = local_4;
    value = _e106;
    AssignBundle_cuda_record_1_ _e107 = value;
    _group_0_binding_1_cs[uint((base + 3u))] = _e107;
    pairs[0].x = 31;
    pairs[0].y = 37;
    pairs[1].x = 41;
    pairs[1].y = 43;
    pairs[2].x = 47;
    pairs[2].y = 53;
    cursor = 0u;
    counter = 0u;
    cursor = 1u;
    uint _e133 = counter;
    counter = (_e133 + uint(1));
    uint _e137 = counter;
    local_5.x = int(_e137);
    uint _e142 = counter;
    counter = (_e142 + uint(1));
    uint _e146 = counter;
    local_5.y = int(_e146);
    AssignPair_cuda_record_0_ _e148 = local_5;
    uint _e149 = cursor;
    cursor = (_e149 + uint(1));
    pairs[_e149] = _e148;
    AssignPair_cuda_record_0_ _e156 = pairs[0];
    local_6.pair = _e156;
    int _e163 = pairs[1].x;
    local_6.values[0] = uint(_e163);
    int _e170 = pairs[1].y;
    local_6.values[1] = uint(_e170);
    uint _e173 = cursor;
    uint _e174 = counter;
    int _e178 = pairs[2].x;
    local_6.shape = dim3_(_e173, _e174, uint(_e178));
    AssignBundle_cuda_record_1_ _e181 = local_6;
    value = _e181;
    AssignBundle_cuda_record_1_ _e182 = value;
    _group_0_binding_1_cs[uint((base + 4u))] = _e182;
    a.x = 3;
    a.y = 7;
    b.x = 11;
    b.y = 13;
    local_7.x = 17;
    local_7.y = 19;
    AssignPair_cuda_record_0_ _e202 = local_7;
    b = _e202;
    AssignPair_cuda_record_0_ _e203 = b;
    a = _e203;
    a.x = 23;
    local_8.x = 29;
    local_8.y = 31;
    AssignPair_cuda_record_0_ _e211 = local_8;
    if (((lane & 1u) != 0u)) {
        a = _e211;
    } else {
        b = _e211;
    }
    AssignPair_cuda_record_0_ _e216 = a;
    local_9.pair = _e216;
    int _e221 = b.x;
    local_9.values[0] = uint(_e221);
    int _e226 = b.y;
    local_9.values[1] = uint(_e226);
    local_9.shape = dim3_(1u, 1u, 1u);
    AssignBundle_cuda_record_1_ _e233 = local_9;
    value = _e233;
    AssignBundle_cuda_record_1_ _e234 = value;
    _group_0_binding_1_cs[uint((base + 5u))] = _e234;
    copied = AssignBundle_cuda_record_1_(AssignPair_cuda_record_0_(0, 0), uint[2](0u, 0u), dim3_(1u, 1u, 1u));
    AssignBundle_cuda_record_1_ _e247 = value;
    copied = _e247;
    value.pair.x = 101;
    AssignBundle_cuda_record_1_ _e251 = copied;
    _group_0_binding_1_cs[uint((base + 6u))] = _e251;
}

