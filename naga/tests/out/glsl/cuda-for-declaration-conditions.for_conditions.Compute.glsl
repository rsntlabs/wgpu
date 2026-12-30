#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

layout(std430) readonly buffer type_2_block_0Compute { int _group_0_binding_0_cs[]; };

layout(std430) buffer type_3_block_1Compute { uint _group_0_binding_1_cs[]; };


void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    uint input_[2] = uint[2](0u, 0u);
    uint output_[2] = uint[2](0u, 0u);
    int cursor = 0;
    int total = 0;
    uint iterations = 0u;
    uint observed = 0u;
    int value = 0;
    int inferred_cursor = 0;
    int inferred_total = 0;
    int value_1 = 0;
    int break_cursor = 0;
    int first = 0;
    uint continued = 0u;
    int value_2 = 0;
    uint input_1[2] = uint[2](0u, 0u);
    uint offset = 0u;
    uint local = 0u;
    int local_1 = 0;
    uint input_2[2] = uint[2](0u, 0u);
    uint offset_1 = 0u;
    uint local_2 = 0u;
    int local_3 = 0;
    uint input_3[2] = uint[2](0u, 0u);
    uint offset_2 = 0u;
    uint local_4 = 0u;
    int local_5 = 0;
    uint local_6[2] = uint[2](0u, 0u);
    uint local_7 = 0u;
    uint local_8[2] = uint[2](0u, 0u);
    uint local_9 = 0u;
    uint local_10[2] = uint[2](0u, 0u);
    uint local_11 = 0u;
    uint local_12[2] = uint[2](0u, 0u);
    uint local_13 = 0u;
    uint local_14[2] = uint[2](0u, 0u);
    uint local_15 = 0u;
    uint local_16[2] = uint[2](0u, 0u);
    uint local_17 = 0u;
    uint local_18[2] = uint[2](0u, 0u);
    uint local_19 = 0u;
    uint local_20[2] = uint[2](0u, 0u);
    uint local_21 = 0u;
    uint local_22[2] = uint[2](0u, 0u);
    uint local_23 = 0u;
    uint local_24[2] = uint[2](0u, 0u);
    uint local_25 = 0u;
    uint local_26[2] = uint[2](0u, 0u);
    uint local_27 = 0u;
    input_ = uint[2](0u, 0u);
    input_[0] = 2u;
    input_[1] = 0u;
    output_ = uint[2](0u, 0u);
    output_[0] = 3u;
    output_[1] = 0u;
    uint lane = (threadIdx.x + (blockIdx.x * 4u));
    if ((lane >= 4u)) {
        return;
    }
    uint offset_3 = (lane * 4u);
    uint base = (4u + (lane * 8u));
    cursor = 0;
    total = 0;
    iterations = 0u;
    observed = 0u;
    {
        bool loop_init = true;
        while(true) {
            if (!loop_init) {
                int _e88 = value;
                uint _e90 = observed;
                observed = (_e90 + uint(_e88));
                uint _e92 = iterations;
                iterations = (_e92 + uint(1));
            }
            loop_init = false;
            uint _e36[2] = input_;
            offset = 0u;
            local = 0u;
            local_1 = 0;
            input_1 = _e36;
            offset = offset_3;
            uint _e46[2] = input_1;
            int _e47 = cursor;
            cursor = (_e47 + 1);
            uint _e51 = offset;
            local = uint((_e51 + uint(_e47)));
            local_6 = _e46;
            uint _e56 = local;
            uint _e58 = local_6[1];
            local_6[1] = (_e58 + _e56);
            uint _e62 = local_6[0];
            local_7 = uint(_e62);
            uint _e66 = local_6[1];
            int _e70 = _group_0_binding_0_cs[uint(_e66)];
            local_1 = _e70;
            int _e72 = local_1;
            value = _e72;
            int _e74 = value;
            if ((_e74 != 0)) {
            } else {
                break;
            }
            int _e77 = value;
            int _e78 = total;
            total = (_e78 + _e77);
            uint _e80 = iterations;
            value = (10 + int(_e80));
            uint _e84 = iterations;
            if ((_e84 == 0u)) {
                continue;
            }
        }
    }
    int _e96 = total;
    uint _e99[2] = output_;
    local_8 = _e99;
    uint _e102 = local_8[1];
    local_8[1] = (_e102 + base);
    uint _e106 = local_8[0];
    local_9 = uint(_e106);
    uint _e110 = local_8[1];
    _group_0_binding_1_cs[uint(_e110)] = uint(_e96);
    int _e114 = cursor;
    uint _e116[2] = output_;
    local_10 = _e116;
    uint _e122 = local_10[1];
    local_10[1] = (_e122 + uint((base + 1u)));
    uint _e126 = local_10[0];
    local_11 = uint(_e126);
    uint _e130 = local_10[1];
    _group_0_binding_1_cs[uint(_e130)] = uint(_e114);
    uint _e133 = iterations;
    uint _e134[2] = output_;
    local_12 = _e134;
    uint _e140 = local_12[1];
    local_12[1] = (_e140 + uint((base + 2u)));
    uint _e144 = local_12[0];
    local_13 = uint(_e144);
    uint _e148 = local_12[1];
    _group_0_binding_1_cs[uint(_e148)] = _e133;
    uint _e151 = observed;
    uint _e152[2] = output_;
    local_14 = _e152;
    uint _e158 = local_14[1];
    local_14[1] = (_e158 + uint((base + 3u)));
    uint _e162 = local_14[0];
    local_15 = uint(_e162);
    uint _e166 = local_14[1];
    _group_0_binding_1_cs[uint(_e166)] = _e151;
    inferred_cursor = 0;
    inferred_total = 0;
    {
        bool loop_init_1 = true;
        while(true) {
            if (!loop_init_1) {
                value_1 = 0;
            }
            loop_init_1 = false;
            uint _e174[2] = input_;
            offset_1 = 0u;
            local_2 = 0u;
            local_3 = 0;
            input_2 = _e174;
            offset_1 = offset_3;
            uint _e184[2] = input_2;
            int _e185 = inferred_cursor;
            inferred_cursor = (_e185 + 1);
            uint _e189 = offset_1;
            local_2 = uint((_e189 + uint(_e185)));
            local_16 = _e184;
            uint _e194 = local_2;
            uint _e196 = local_16[1];
            local_16[1] = (_e196 + _e194);
            uint _e200 = local_16[0];
            local_17 = uint(_e200);
            uint _e204 = local_16[1];
            int _e208 = _group_0_binding_0_cs[uint(_e204)];
            local_3 = _e208;
            int _e210 = local_3;
            value_1 = _e210;
            int _e212 = value_1;
            if ((_e212 != 0)) {
            } else {
                break;
            }
            int _e215 = value_1;
            int _e216 = inferred_total;
            inferred_total = (_e216 + _e215);
            value_1 = 99;
        }
    }
    int _e221 = inferred_total;
    uint _e223[2] = output_;
    local_18 = _e223;
    uint _e229 = local_18[1];
    local_18[1] = (_e229 + uint((base + 4u)));
    uint _e233 = local_18[0];
    local_19 = uint(_e233);
    uint _e237 = local_18[1];
    _group_0_binding_1_cs[uint(_e237)] = uint(_e221);
    int _e240 = inferred_cursor;
    uint _e242[2] = output_;
    local_20 = _e242;
    uint _e248 = local_20[1];
    local_20[1] = (_e248 + uint((base + 5u)));
    uint _e252 = local_20[0];
    local_21 = uint(_e252);
    uint _e256 = local_20[1];
    _group_0_binding_1_cs[uint(_e256)] = uint(_e240);
    break_cursor = 0;
    first = 0;
    continued = 0u;
    {
        bool loop_init_2 = true;
        while(true) {
            if (!loop_init_2) {
                uint _e308 = continued;
                continued = (_e308 + uint(1));
            }
            loop_init_2 = false;
            uint _e266[2] = input_;
            offset_2 = 0u;
            local_4 = 0u;
            local_5 = 0;
            input_3 = _e266;
            offset_2 = offset_3;
            uint _e276[2] = input_3;
            int _e277 = break_cursor;
            break_cursor = (_e277 + 1);
            uint _e281 = offset_2;
            local_4 = uint((_e281 + uint(_e277)));
            local_22 = _e276;
            uint _e286 = local_4;
            uint _e288 = local_22[1];
            local_22[1] = (_e288 + _e286);
            uint _e292 = local_22[0];
            local_23 = uint(_e292);
            uint _e296 = local_22[1];
            int _e300 = _group_0_binding_0_cs[uint(_e296)];
            local_5 = _e300;
            int _e302 = local_5;
            value_2 = _e302;
            int _e304 = value_2;
            if ((_e304 != 0)) {
            } else {
                break;
            }
            int _e307 = value_2;
            first = _e307;
            break;
        }
    }
    int _e312 = break_cursor;
    uint _e314[2] = output_;
    local_24 = _e314;
    uint _e320 = local_24[1];
    local_24[1] = (_e320 + uint((base + 6u)));
    uint _e324 = local_24[0];
    local_25 = uint(_e324);
    uint _e328 = local_24[1];
    _group_0_binding_1_cs[uint(_e328)] = uint(_e312);
    int _e331 = first;
    uint _e333 = continued;
    uint _e337[2] = output_;
    local_26 = _e337;
    uint _e343 = local_26[1];
    local_26[1] = (_e343 + uint((base + 7u)));
    uint _e347 = local_26[0];
    local_27 = uint(_e347);
    uint _e351 = local_26[1];
    _group_0_binding_1_cs[uint(_e351)] = (uint(_e331) + (100u * _e333));
}

