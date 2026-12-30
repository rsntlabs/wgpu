#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 64, local_size_y = 1, local_size_z = 1) in;

struct type_5 {
    uint value;
};
layout(std430) buffer type_3_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) readonly buffer type_4_block_1Compute { int _group_0_binding_1_cs[]; };

layout(std140) uniform type_5_block_2Compute { type_5 _group_0_binding_2_cs; };

shared uint shared_values[64];


int transform(float value, float multiplier, int offset) {
    return int(((value * multiplier) + float(offset)));
}

void main() {
    if (gl_LocalInvocationID == uvec3(0u)) {
        shared_values = uint[64](0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u);
    }
    memoryBarrierShared();
    barrier();
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint base = 0u;
    uint lane = 0u;
    int signed_count = 0;
    float fraction = 0.0;
    int after_block = 0;
    float coefficient = 0.0;
    bool selected = false;
    int total = 0;
    int current = 0;
    float after_loop = 0.0;
    uint n_1 = _group_0_binding_2_cs.value;
    uint i = ((blockIdx.x * 64u) + threadIdx.x);
    if ((i < n_1)) {
        base = (i * 10u);
        lane = threadIdx.x;
        uint _e18 = lane;
        shared_values[_e18] = (i + 10u);
        uint _e21 = lane;
        uint _e23 = shared_values[_e21];
        uint _e24 = base;
        _group_0_binding_0_cs[_e24] = _e23;
        int _e29 = _group_0_binding_1_cs[i];
        int _e33 = transform(float(_e29), 2.0, 1);
        uint _e35 = base;
        _group_0_binding_0_cs[uint((_e35 + 1u))] = uint(_e33);
        signed_count = -(3);
        int _e43 = signed_count;
        uint _e45 = base;
        _group_0_binding_0_cs[uint((_e45 + 2u))] = uint(_e43);
        {
            fraction = 3.75;
            float _e52 = fraction;
            uint _e54 = base;
            _group_0_binding_0_cs[uint((_e54 + 3u))] = uint(_e52);
        }
        after_block = -(5);
        int _e62 = after_block;
        uint _e64 = base;
        _group_0_binding_0_cs[uint((_e64 + 4u))] = uint(_e62);
        coefficient = 1.25;
        float _e71 = coefficient;
        uint _e75 = base;
        _group_0_binding_0_cs[uint((_e75 + 5u))] = uint((_e71 * 4.0));
        selected = ((i - 2u * (i / 2u)) == 0u);
        bool _e85 = selected;
        uint _e87 = base;
        _group_0_binding_0_cs[uint((_e87 + 6u))] = uint(_e85);
        total = 0;
        {
            while(true) {
                int _e94 = total;
                if ((_e94 < 3)) {
                } else {
                    break;
                }
                int _e97 = total;
                current = _e97;
                int _e99 = current;
                total = (_e99 + 1);
            }
        }
        int _e102 = total;
        uint _e104 = base;
        _group_0_binding_0_cs[uint((_e104 + 7u))] = uint(_e102);
        after_loop = 1.5;
        float _e111 = after_loop;
        uint _e115 = base;
        _group_0_binding_0_cs[uint((_e115 + 8u))] = uint((_e111 * 2.0));
        uint _e122 = base;
        _group_0_binding_0_cs[uint((_e122 + 9u))] = uint(float(n_1));
    }
}

