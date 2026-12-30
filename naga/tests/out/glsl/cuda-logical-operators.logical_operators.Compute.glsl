#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 2, local_size_y = 1, local_size_z = 1) in;

struct Sample_cuda_record_0_ {
    int value;
    int payload[2];
};
layout(std430) buffer type_4_block_0Compute { uint _group_0_binding_0_cs[]; };


Sample_cuda_record_0_ operator_u0026_u0026_(Sample_cuda_record_0_ left_1, Sample_cuda_record_0_ right_1) {
    Sample_cuda_record_0_ left_2 = Sample_cuda_record_0_(0, int[2](0, 0));
    Sample_cuda_record_0_ right_2 = Sample_cuda_record_0_(0, int[2](0, 0));
    left_2 = left_1;
    right_2 = right_1;
    int _e7 = left_2.value;
    int _e10 = right_2.value;
    left_2.value = ((_e7 * 10) + _e10);
    int _e18 = right_2.payload[0];
    int _e19 = left_2.payload[1];
    left_2.payload[1] = (_e19 + _e18);
    Sample_cuda_record_0_ _e21 = left_2;
    return _e21;
}

Sample_cuda_record_0_ operator_u007c_u007c(Sample_cuda_record_0_ left_3, Sample_cuda_record_0_ right_3) {
    Sample_cuda_record_0_ left_4 = Sample_cuda_record_0_(0, int[2](0, 0));
    Sample_cuda_record_0_ right_4 = Sample_cuda_record_0_(0, int[2](0, 0));
    left_4 = left_3;
    right_4 = right_3;
    int _e7 = left_4.value;
    int _e10 = right_4.value;
    left_4.value = ((_e7 * 100) + _e10);
    int _e18 = right_4.payload[1];
    int _e19 = left_4.payload[0];
    left_4.payload[0] = (_e19 + _e18);
    Sample_cuda_record_0_ _e21 = left_4;
    return _e21;
}

int operator_u0026_u0026_1(Sample_cuda_record_0_ left_5, int right_5) {
    Sample_cuda_record_0_ left_6 = Sample_cuda_record_0_(0, int[2](0, 0));
    left_6 = left_5;
    int _e4 = left_6.value;
    return ((_e4 * 10) + right_5);
}

int operator_u007c_u007c_1(int left_7, Sample_cuda_record_0_ right_6) {
    Sample_cuda_record_0_ right_7 = Sample_cuda_record_0_(0, int[2](0, 0));
    right_7 = right_6;
    int _e6 = right_7.value;
    return ((left_7 * 100) + _e6);
}

ivec2 operator_u0026_u0026_2(ivec2 left_8, ivec2 right_8) {
    ivec2 left_9 = ivec2(0);
    ivec2 right_9 = ivec2(0);
    left_9 = left_8;
    right_9 = right_8;
    int _e6 = left_9.x;
    int _e9 = right_9.x;
    int _e13 = left_9.y;
    int _e16 = right_9.y;
    return ivec2(((_e6 * 10) + _e9), ((_e13 * 10) + _e16));
}

ivec2 operator_u007c_u007c_2(ivec2 left_10, ivec2 right_10) {
    ivec2 left_11 = ivec2(0);
    ivec2 right_11 = ivec2(0);
    left_11 = left_10;
    right_11 = right_10;
    int _e6 = left_11.x;
    int _e9 = right_11.x;
    int _e13 = left_11.y;
    int _e16 = right_11.y;
    return ivec2(((_e6 * 100) + _e9), ((_e13 * 100) + _e16));
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    Sample_cuda_record_0_ left = Sample_cuda_record_0_(0, int[2](0, 0));
    Sample_cuda_record_0_ right = Sample_cuda_record_0_(0, int[2](0, 0));
    Sample_cuda_record_0_ both = Sample_cuda_record_0_(0, int[2](0, 0));
    Sample_cuda_record_0_ either = Sample_cuda_record_0_(0, int[2](0, 0));
    ivec2 first = ivec2(0);
    ivec2 second = ivec2(0);
    Sample_cuda_record_0_ local = Sample_cuda_record_0_(0, int[2](0, 0));
    Sample_cuda_record_0_ local_1 = Sample_cuda_record_0_(0, int[2](0, 0));
    int counter = 0;
    Sample_cuda_record_0_ evaluated = Sample_cuda_record_0_(0, int[2](0, 0));
    Sample_cuda_record_0_ local_2 = Sample_cuda_record_0_(0, int[2](0, 0));
    Sample_cuda_record_0_ local_3 = Sample_cuda_record_0_(0, int[2](0, 0));
    bool local_4 = false;
    bool local_5 = false;
    bool local_6 = false;
    bool local_7 = false;
    uint base = (threadIdx.x * 24u);
    left.value = 2;
    left.payload[0] = 3;
    left.payload[1] = 4;
    right.value = 5;
    right.payload[0] = 6;
    right.payload[1] = 7;
    Sample_cuda_record_0_ _e20 = left;
    Sample_cuda_record_0_ _e21 = right;
    Sample_cuda_record_0_ _e22 = operator_u0026_u0026_(_e20, _e21);
    both = _e22;
    Sample_cuda_record_0_ _e24 = left;
    Sample_cuda_record_0_ _e25 = right;
    Sample_cuda_record_0_ _e26 = operator_u007c_u007c(_e24, _e25);
    either = _e26;
    int _e29 = both.value;
    _group_0_binding_0_cs[uint((base + 0u))] = uint(_e29);
    int _e39 = both.payload[1];
    _group_0_binding_0_cs[uint((base + 1u))] = uint(_e39);
    int _e46 = either.value;
    _group_0_binding_0_cs[uint((base + 2u))] = uint(_e46);
    int _e55 = either.payload[0];
    _group_0_binding_0_cs[uint((base + 3u))] = uint(_e55);
    int _e62 = left.value;
    _group_0_binding_0_cs[uint((base + 4u))] = uint(_e62);
    int _e71 = left.payload[1];
    _group_0_binding_0_cs[uint((base + 5u))] = uint(_e71);
    Sample_cuda_record_0_ _e77 = left;
    int _e79 = operator_u0026_u0026_1(_e77, 9);
    _group_0_binding_0_cs[uint((base + 6u))] = uint(_e79);
    Sample_cuda_record_0_ _e85 = right;
    int _e87 = operator_u007c_u007c_1(0, _e85);
    _group_0_binding_0_cs[uint((base + 7u))] = uint(_e87);
    Sample_cuda_record_0_ _e93 = left;
    Sample_cuda_record_0_ _e94 = right;
    Sample_cuda_record_0_ _e95 = operator_u0026_u0026_(_e93, _e94);
    _group_0_binding_0_cs[uint((base + 8u))] = uint(_e95.value);
    Sample_cuda_record_0_ _e102 = left;
    Sample_cuda_record_0_ _e103 = right;
    Sample_cuda_record_0_ _e104 = operator_u007c_u007c(_e102, _e103);
    _group_0_binding_0_cs[uint((base + 9u))] = uint(_e104.payload[0]);
    first = ivec2(2, 3);
    second = ivec2(4, 5);
    ivec2 _e121 = first;
    ivec2 _e122 = second;
    ivec2 _e123 = operator_u0026_u0026_2(_e121, _e122);
    _group_0_binding_0_cs[uint((base + 10u))] = uint(_e123.x);
    ivec2 _e130 = first;
    ivec2 _e131 = second;
    ivec2 _e132 = operator_u007c_u007c_2(_e130, _e131);
    _group_0_binding_0_cs[uint((base + 11u))] = uint(_e132.y);
    ivec2 _e139 = first;
    ivec2 _e140 = second;
    ivec2 _e141 = operator_u0026_u0026_2(_e139, _e140);
    ivec2 _e142 = first;
    ivec2 _e143 = operator_u0026_u0026_2(_e141, _e142);
    _group_0_binding_0_cs[uint((base + 12u))] = uint(_e143.x);
    ivec2 _e150 = first;
    ivec2 _e151 = second;
    ivec2 _e152 = first;
    ivec2 _e153 = operator_u0026_u0026_2(_e151, _e152);
    ivec2 _e154 = operator_u007c_u007c_2(_e150, _e153);
    _group_0_binding_0_cs[uint((base + 13u))] = uint(_e154.y);
    ivec2 _e161 = first;
    ivec2 _e162 = second;
    ivec2 _e163 = operator_u007c_u007c_2(_e161, _e162);
    ivec2 _e164 = first;
    ivec2 _e165 = operator_u0026_u0026_2(_e163, _e164);
    _group_0_binding_0_cs[uint((base + 14u))] = uint(_e165.x);
    if (true) {
        Sample_cuda_record_0_ _e173 = left;
        local = _e173;
    } else {
        Sample_cuda_record_0_ _e175 = right;
        local = _e175;
    }
    Sample_cuda_record_0_ _e178 = local;
    int _e180 = operator_u0026_u0026_1(_e178, 1);
    _group_0_binding_0_cs[uint((base + 15u))] = uint(_e180);
    if (true) {
        Sample_cuda_record_0_ _e187 = left;
        Sample_cuda_record_0_ _e188 = right;
        Sample_cuda_record_0_ _e189 = operator_u0026_u0026_(_e187, _e188);
        local_1 = _e189;
    } else {
        Sample_cuda_record_0_ _e191 = right;
        Sample_cuda_record_0_ _e192 = left;
        Sample_cuda_record_0_ _e193 = operator_u007c_u007c(_e191, _e192);
        local_1 = _e193;
    }
    Sample_cuda_record_0_ _e196 = local_1;
    _group_0_binding_0_cs[uint((base + 16u))] = uint(_e196.value);
    counter = 0;
    if (false) {
        int _e206 = counter;
        counter = (_e206 + 1);
        local_2.value = _e206;
        local_2.payload[0] = 1;
        local_2.payload[1] = 2;
        Sample_cuda_record_0_ _e216 = local_2;
        Sample_cuda_record_0_ _e217 = right;
        Sample_cuda_record_0_ _e218 = operator_u0026_u0026_(_e216, _e217);
        evaluated = _e218;
    } else {
        Sample_cuda_record_0_ _e220 = left;
        int _e221 = counter;
        counter = (_e221 + 1);
        local_3.value = _e221;
        local_3.payload[0] = 1;
        local_3.payload[1] = 2;
        Sample_cuda_record_0_ _e231 = local_3;
        Sample_cuda_record_0_ _e232 = operator_u007c_u007c(_e220, _e231);
        evaluated = _e232;
    }
    int _e236 = evaluated.value;
    _group_0_binding_0_cs[uint((base + 17u))] = uint(_e236);
    int _e242 = counter;
    _group_0_binding_0_cs[uint((base + 18u))] = uint(_e242);
    local_4 = false;
    if (false) {
        Sample_cuda_record_0_ _e250 = left;
        Sample_cuda_record_0_ _e251 = right;
        Sample_cuda_record_0_ _e252 = operator_u0026_u0026_(_e250, _e251);
        local_4 = (_e252.value != 0);
    }
    bool _e256 = local_4;
    _group_0_binding_0_cs[uint((base + 19u))] = uint(_e256);
    local_5 = true;
    if (true) {
    } else {
        Sample_cuda_record_0_ _e264 = left;
        Sample_cuda_record_0_ _e265 = right;
        Sample_cuda_record_0_ _e266 = operator_u007c_u007c(_e264, _e265);
        local_5 = (_e266.value != 0);
    }
    bool _e270 = local_5;
    _group_0_binding_0_cs[uint((base + 20u))] = uint(_e270);
    bool _e278 = (2 != 0);
    local_6 = _e278;
    if (_e278) {
        local_6 = (3 != 0);
    }
    bool _e283 = local_6;
    _group_0_binding_0_cs[uint((base + 21u))] = uint(_e283);
    bool _e291 = (0 != 0);
    local_7 = _e291;
    if (_e291) {
    } else {
        local_7 = (4 != 0);
    }
    bool _e296 = local_7;
    _group_0_binding_0_cs[uint((base + 22u))] = uint(_e296);
    _group_0_binding_0_cs[uint((base + 23u))] = threadIdx.x;
}

