#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

layout(std430) buffer type_2_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) readonly buffer type_2_block_1Compute { uint _group_0_binding_1_cs[]; };


int swap_result(uint value_2) {
    return 1;
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uint row = 0u;
    uint value = 0u;
    uint value_1 = 0u;
    uint local = 0u;
    bool local_1 = false;
    bool local_2 = false;
    uint index = 0u;
    uint lane = threadIdx.x;
    uint count = _group_0_binding_1_cs[uint(0)];
    {
        row = lane;
        bool loop_init = true;
        while(true) {
            if (!loop_init) {
                uint _e76 = row;
                row = (_e76 + 4u);
            }
            loop_init = false;
            uint _e8 = row;
            if ((_e8 < count)) {
            } else {
                break;
            }
            uint _e10 = row;
            uint _e15 = _group_0_binding_1_cs[uint((1u + _e10))];
            value = _e15;
            uint _e17 = value;
            uint _e32 = row;
            _group_0_binding_0_cs[uint((4u + (_e32 * 2u)))] = ((((_e17 & 255u) << 24u) | ((_e17 & 65280u) << 8u)) | (((_e17 >> 8u) & 65280u) | (_e17 >> 24u)));
            uint _e40 = value;
            uint _e54 = ((((_e40 & 255u) << 24u) | ((_e40 & 65280u) << 8u)) | (((_e40 >> 8u) & 65280u) | (_e40 >> 24u)));
            uint _e69 = row;
            _group_0_binding_0_cs[uint((5u + (_e69 * 2u)))] = ((((_e54 & 255u) << 24u) | ((_e54 & 65280u) << 8u)) | (((_e54 >> 8u) & 65280u) | (_e54 >> 24u)));
        }
    }
    uint base = ((4u + (count * 2u)) + (lane * 10u));
    value_1 = (16909060u + lane);
    uint _e89 = value_1;
    value_1 = (_e89 + uint(1));
    _group_0_binding_0_cs[base] = ((((_e89 & 255u) << 24u) | ((_e89 & 65280u) << 8u)) | (((_e89 >> 8u) & 65280u) | (_e89 >> 24u)));
    uint _e109 = value_1;
    value_1 = (_e109 + uint(1));
    _group_0_binding_0_cs[uint((base + 1u))] = ((((_e109 & 255u) << 24u) | ((_e109 & 65280u) << 8u)) | (((_e109 >> 8u) & 65280u) | (_e109 >> 24u)));
    uint _e131 = value_1;
    _group_0_binding_0_cs[uint((base + 2u))] = _e131;
    if (((lane & 1u) == 0u)) {
        uint _e140 = value_1;
        value_1 = (_e140 + uint(1));
        local = ((((_e140 & 255u) << 24u) | ((_e140 & 65280u) << 8u)) | (((_e140 >> 8u) & 65280u) | (_e140 >> 24u)));
    } else {
        local = 0u;
    }
    uint _e161 = value_1;
    _group_0_binding_0_cs[uint((base + 3u))] = _e161;
    local_1 = false;
    if (false) {
        uint _e168 = value_1;
        value_1 = (_e168 + uint(1));
        local_1 = (((((_e168 & 255u) << 24u) | ((_e168 & 65280u) << 8u)) | (((_e168 >> 8u) & 65280u) | (_e168 >> 24u))) != 0u);
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e190 = value_1;
        value_1 = (_e190 + uint(1));
        local_2 = (((((_e190 & 255u) << 24u) | ((_e190 & 65280u) << 8u)) | (((_e190 >> 8u) & 65280u) | (_e190 >> 24u))) != 0u);
    }
    uint _e210 = value_1;
    value_1 = (_e210 + uint(1));
    uint _e214 = value_1;
    _group_0_binding_0_cs[uint((base + 4u))] = _e214;
    index = 1u;
    uint _e221 = index;
    index = (_e221 + uint(1));
    uint _e226 = _group_0_binding_1_cs[_e221];
    _group_0_binding_0_cs[uint((base + 5u))] = ((((_e226 & 255u) << 24u) | ((_e226 & 65280u) << 8u)) | (((_e226 >> 8u) & 65280u) | (_e226 >> 24u)));
    uint _e245 = index;
    _group_0_binding_0_cs[uint((base + 6u))] = _e245;
    uint _e250 = value_1;
    int _e265 = swap_result(((((_e250 & 255u) << 24u) | ((_e250 & 65280u) << 8u)) | (((_e250 >> 8u) & 65280u) | (_e250 >> 24u))));
    _group_0_binding_0_cs[uint((base + 7u))] = uint(_e265);
    _group_0_binding_0_cs[uint((base + 8u))] = ((((4294967295u & 255u) << 24u) | ((4294967295u & 65280u) << 8u)) | (((4294967295u >> 8u) & 65280u) | (4294967295u >> 24u)));
    uint _e290 = value_1;
    uint _e304 = ((((_e290 & 255u) << 24u) | ((_e290 & 65280u) << 8u)) | (((_e290 >> 8u) & 65280u) | (_e290 >> 24u)));
    _group_0_binding_0_cs[uint((base + 9u))] = ((((_e304 & 255u) << 24u) | ((_e304 & 65280u) << 8u)) | (((_e304 >> 8u) & 65280u) | (_e304 >> 24u)));
}

