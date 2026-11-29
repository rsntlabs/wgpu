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
    uint local_3 = 0u;
    AssignPair_cuda_record_0_ target = AssignPair_cuda_record_0_(0, 0);
    AssignPair_cuda_record_0_ snapshot = AssignPair_cuda_record_0_(0, 0);
    AssignPair_cuda_record_0_ local_4 = AssignPair_cuda_record_0_(0, 0);
    AssignBundle_cuda_record_1_ local_5 = AssignBundle_cuda_record_1_(AssignPair_cuda_record_0_(0, 0), uint[2](0u, 0u), dim3_(0u, 0u, 0u));
    uint local_6 = 0u;
    AssignPair_cuda_record_0_ pairs[3] = AssignPair_cuda_record_0_[3](AssignPair_cuda_record_0_(0, 0), AssignPair_cuda_record_0_(0, 0), AssignPair_cuda_record_0_(0, 0));
    uint cursor = 0u;
    uint counter = 0u;
    AssignPair_cuda_record_0_ local_7 = AssignPair_cuda_record_0_(0, 0);
    int local_8 = 0;
    int local_9 = 0;
    AssignBundle_cuda_record_1_ local_10 = AssignBundle_cuda_record_1_(AssignPair_cuda_record_0_(0, 0), uint[2](0u, 0u), dim3_(0u, 0u, 0u));
    uint local_11 = 0u;
    AssignPair_cuda_record_0_ a = AssignPair_cuda_record_0_(0, 0);
    AssignPair_cuda_record_0_ b = AssignPair_cuda_record_0_(0, 0);
    AssignPair_cuda_record_0_ local_12 = AssignPair_cuda_record_0_(0, 0);
    AssignPair_cuda_record_0_ local_13 = AssignPair_cuda_record_0_(0, 0);
    AssignBundle_cuda_record_1_ local_14 = AssignBundle_cuda_record_1_(AssignPair_cuda_record_0_(0, 0), uint[2](0u, 0u), dim3_(0u, 0u, 0u));
    uint local_15 = 0u;
    AssignBundle_cuda_record_1_ copied = AssignBundle_cuda_record_1_(AssignPair_cuda_record_0_(0, 0), uint[2](0u, 0u), dim3_(0u, 0u, 0u));
    AssignBundle_cuda_record_1_ local_16 = AssignBundle_cuda_record_1_(AssignPair_cuda_record_0_(0, 0), uint[2](0u, 0u), dim3_(0u, 0u, 0u));
    uint local_17 = 0u;
    AssignPair_cuda_record_0_ local_18 = AssignPair_cuda_record_0_(0, 0);
    AssignPair_cuda_record_0_ local_19 = AssignPair_cuda_record_0_(0, 0);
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
    local_3 = uint((base + 1u));
    uint _e73 = local_3;
    _group_0_binding_1_cs[_e73] = _e68;
    AssignPair_cuda_record_0_ _e77 = _group_0_binding_0_cs[lane];
    local_19 = _e77;
    AssignPair_cuda_record_0_ _e79 = local_19;
    local_18 = _e79;
    AssignPair_cuda_record_0_ _e81 = local_18;
    target = _e81;
    int _e84 = target.y;
    local_4.x = _e84;
    int _e89 = target.x;
    local_4.y = _e89;
    AssignPair_cuda_record_0_ _e90 = local_4;
    target = _e90;
    AssignPair_cuda_record_0_ _e91 = target;
    snapshot = _e91;
    target.x = 99;
    AssignPair_cuda_record_0_ _e95 = snapshot;
    local_5.pair = _e95;
    int _e100 = target.x;
    local_5.values[0] = uint(_e100);
    int _e105 = target.y;
    local_5.values[1] = uint(_e105);
    local_5.shape = dim3_(17u, 19u, 23u);
    AssignBundle_cuda_record_1_ _e112 = local_5;
    value = _e112;
    AssignBundle_cuda_record_1_ _e113 = value;
    local_6 = uint((base + 3u));
    uint _e118 = local_6;
    _group_0_binding_1_cs[_e118] = _e113;
    pairs[0].x = 31;
    pairs[0].y = 37;
    pairs[1].x = 41;
    pairs[1].y = 43;
    pairs[2].x = 47;
    pairs[2].y = 53;
    cursor = 0u;
    counter = 0u;
    cursor = 1u;
    uint _e141 = counter;
    counter = (_e141 + uint(1));
    uint _e145 = counter;
    local_8 = int(_e145);
    int _e148 = local_8;
    local_7.x = _e148;
    uint _e152 = counter;
    counter = (_e152 + uint(1));
    uint _e156 = counter;
    local_9 = int(_e156);
    int _e159 = local_9;
    local_7.y = _e159;
    AssignPair_cuda_record_0_ _e160 = local_7;
    uint _e161 = cursor;
    cursor = (_e161 + uint(1));
    pairs[_e161] = _e160;
    AssignPair_cuda_record_0_ _e168 = pairs[0];
    local_10.pair = _e168;
    int _e175 = pairs[1].x;
    local_10.values[0] = uint(_e175);
    int _e182 = pairs[1].y;
    local_10.values[1] = uint(_e182);
    uint _e185 = cursor;
    uint _e186 = counter;
    int _e190 = pairs[2].x;
    local_10.shape = dim3_(_e185, _e186, uint(_e190));
    AssignBundle_cuda_record_1_ _e193 = local_10;
    value = _e193;
    AssignBundle_cuda_record_1_ _e194 = value;
    local_11 = uint((base + 4u));
    uint _e199 = local_11;
    _group_0_binding_1_cs[_e199] = _e194;
    a.x = 3;
    a.y = 7;
    b.x = 11;
    b.y = 13;
    local_12.x = 17;
    local_12.y = 19;
    AssignPair_cuda_record_0_ _e216 = local_12;
    b = _e216;
    AssignPair_cuda_record_0_ _e217 = b;
    a = _e217;
    a.x = 23;
    local_13.x = 29;
    local_13.y = 31;
    AssignPair_cuda_record_0_ _e225 = local_13;
    if (((lane & 1u) != 0u)) {
        a = _e225;
    } else {
        b = _e225;
    }
    AssignPair_cuda_record_0_ _e230 = a;
    local_14.pair = _e230;
    int _e235 = b.x;
    local_14.values[0] = uint(_e235);
    int _e240 = b.y;
    local_14.values[1] = uint(_e240);
    local_14.shape = dim3_(1u, 1u, 1u);
    AssignBundle_cuda_record_1_ _e247 = local_14;
    value = _e247;
    AssignBundle_cuda_record_1_ _e248 = value;
    local_15 = uint((base + 5u));
    uint _e253 = local_15;
    _group_0_binding_1_cs[_e253] = _e248;
    copied = AssignBundle_cuda_record_1_(AssignPair_cuda_record_0_(0, 0), uint[2](0u, 0u), dim3_(1u, 1u, 1u));
    AssignBundle_cuda_record_1_ _e263 = value;
    local_16 = _e263;
    AssignBundle_cuda_record_1_ _e265 = local_16;
    copied = _e265;
    value.pair.x = 101;
    AssignBundle_cuda_record_1_ _e269 = copied;
    local_17 = uint((base + 6u));
    uint _e274 = local_17;
    _group_0_binding_1_cs[_e274] = _e269;
}

