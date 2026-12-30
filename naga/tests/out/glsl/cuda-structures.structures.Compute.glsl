#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 2, local_size_y = 1, local_size_z = 1) in;

struct float3_ {
    float x;
    float y;
    float z;
};
struct Sample_cuda_record_0_ {
    float3_ position;
    uint tag;
};
struct Packet_cuda_record_1_ {
    uint serial;
    vec2 uv;
    Sample_cuda_record_0_ samples[2];
    float weights[2][2];
    vec4 colour;
};
struct Packet_cuda_record_2_ {
    int w;
    int x;
};
layout(std430) readonly buffer type_8_block_0Compute { Packet_cuda_record_1_ _group_0_binding_0_cs[]; };

layout(std430) buffer type_8_block_1Compute { Packet_cuda_record_1_ _group_0_binding_1_cs[]; };


Packet_cuda_record_1_ adjust(Packet_cuda_record_1_ value, int bias) {
    Packet_cuda_record_1_ value_1 = Packet_cuda_record_1_(0u, vec2(0.0), Sample_cuda_record_0_[2](Sample_cuda_record_0_(float3_(0.0, 0.0, 0.0), 0u), Sample_cuda_record_0_(float3_(0.0, 0.0, 0.0), 0u)), float[2][2](float[2](0.0, 0.0), float[2](0.0, 0.0)), vec4(0.0));
    value_1 = value;
    uint _e5 = value_1.serial;
    value_1.serial = (_e5 + uint(bias));
    float _e12 = value_1.weights[0][1];
    float _e18 = value_1.samples[1].position.x;
    value_1.samples[1].position.x = (_e18 + _e12);
    uint _e24 = value_1.samples[0].tag;
    value_1.weights[1][0] = float(_e24);
    Packet_cuda_record_1_ _e31 = value_1;
    return _e31;
}

Packet_cuda_record_1_ operator_u002b(Packet_cuda_record_1_ left, Packet_cuda_record_1_ right) {
    Packet_cuda_record_1_ left_1 = Packet_cuda_record_1_(0u, vec2(0.0), Sample_cuda_record_0_[2](Sample_cuda_record_0_(float3_(0.0, 0.0, 0.0), 0u), Sample_cuda_record_0_(float3_(0.0, 0.0, 0.0), 0u)), float[2][2](float[2](0.0, 0.0), float[2](0.0, 0.0)), vec4(0.0));
    Packet_cuda_record_1_ right_1 = Packet_cuda_record_1_(0u, vec2(0.0), Sample_cuda_record_0_[2](Sample_cuda_record_0_(float3_(0.0, 0.0, 0.0), 0u), Sample_cuda_record_0_(float3_(0.0, 0.0, 0.0), 0u)), float[2][2](float[2](0.0, 0.0), float[2](0.0, 0.0)), vec4(0.0));
    left_1 = left;
    right_1 = right;
    uint _e6 = right_1.serial;
    uint _e7 = left_1.serial;
    left_1.serial = (_e7 + _e6);
    float _e13 = right_1.uv.y;
    float _e14 = left_1.uv.x;
    left_1.uv.x = (_e14 + _e13);
    Packet_cuda_record_1_ _e16 = left_1;
    return _e16;
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    Packet_cuda_record_1_ original = Packet_cuda_record_1_(0u, vec2(0.0), Sample_cuda_record_0_[2](Sample_cuda_record_0_(float3_(0.0, 0.0, 0.0), 0u), Sample_cuda_record_0_(float3_(0.0, 0.0, 0.0), 0u)), float[2][2](float[2](0.0, 0.0), float[2](0.0, 0.0)), vec4(0.0));
    Packet_cuda_record_1_ changed = Packet_cuda_record_1_(0u, vec2(0.0), Sample_cuda_record_0_[2](Sample_cuda_record_0_(float3_(0.0, 0.0, 0.0), 0u), Sample_cuda_record_0_(float3_(0.0, 0.0, 0.0), 0u)), float[2][2](float[2](0.0, 0.0), float[2](0.0, 0.0)), vec4(0.0));
    Packet_cuda_record_2_ local = Packet_cuda_record_2_(0, 0);
    Packet_cuda_record_1_ combined = Packet_cuda_record_1_(0u, vec2(0.0), Sample_cuda_record_0_[2](Sample_cuda_record_0_(float3_(0.0, 0.0, 0.0), 0u), Sample_cuda_record_0_(float3_(0.0, 0.0, 0.0), 0u)), float[2][2](float[2](0.0, 0.0), float[2](0.0, 0.0)), vec4(0.0));
    int sample_ = 0;
    int row = 0;
    int column = 0;
    uint lane = threadIdx.x;
    if ((lane >= 2u)) {
        return;
    }
    Packet_cuda_record_1_ _e6 = _group_0_binding_0_cs[lane];
    original = _e6;
    Packet_cuda_record_1_ _e8 = original;
    Packet_cuda_record_1_ _e12 = adjust(_e8, (3 + int(lane)));
    changed = _e12;
    {
        local.w = 7;
        local.x = 11;
        int _e21 = local.w;
        int _e22 = local.x;
        uint _e29 = changed.samples[0].tag;
        changed.samples[0].tag = (_e29 + uint((_e21 + _e22)));
    }
    Packet_cuda_record_1_ _e31 = changed;
    Packet_cuda_record_1_ _e32 = original;
    Packet_cuda_record_1_ _e33 = operator_u002b(_e31, _e32);
    combined = _e33;
    uint _e36 = original.serial;
    float _e43 = combined.weights[0][0];
    combined.weights[0][0] = (_e43 + float(_e36));
    uint _e46 = combined.serial;
    combined.colour.w = float(_e46);
    uint slot = (lane + 1u);
    uint _e53 = combined.serial;
    _group_0_binding_1_cs[slot].serial = _e53;
    vec2 _e58 = combined.uv;
    _group_0_binding_1_cs[slot].uv = _e58;
    {
        sample_ = 0;
        bool loop_init = true;
        while(true) {
            if (!loop_init) {
                int _e75 = sample_;
                sample_ = (_e75 + 1);
            }
            loop_init = false;
            int _e63 = sample_;
            if ((_e63 < 2)) {
            } else {
                break;
            }
            int _e67 = sample_;
            Sample_cuda_record_0_ _e69 = combined.samples[_e67];
            int _e70 = sample_;
            _group_0_binding_1_cs[slot].samples[uint(_e70)] = _e69;
        }
    }
    {
        row = 0;
        bool loop_init_1 = true;
        while(true) {
            if (!loop_init_1) {
                int _e105 = row;
                row = (_e105 + 1);
            }
            loop_init_1 = false;
            int _e80 = row;
            if ((_e80 < 2)) {
            } else {
                break;
            }
            {
                column = 0;
                bool loop_init_2 = true;
                while(true) {
                    if (!loop_init_2) {
                        int _e102 = column;
                        column = (_e102 + 1);
                    }
                    loop_init_2 = false;
                    int _e85 = column;
                    if ((_e85 < 2)) {
                    } else {
                        break;
                    }
                    int _e89 = row;
                    int _e91 = column;
                    float _e93 = combined.weights[_e89][_e91];
                    int _e94 = row;
                    int _e96 = column;
                    _group_0_binding_1_cs[slot].weights[uint(_e94)][uint(_e96)] = _e93;
                }
            }
        }
    }
    vec4 _e109 = combined.colour;
    _group_0_binding_1_cs[slot].colour = _e109;
}

