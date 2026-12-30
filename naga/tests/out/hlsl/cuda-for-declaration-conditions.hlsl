ByteAddressBuffer input_4 : register(t0);
RWByteAddressBuffer output_1 : register(u1);

typedef uint ret_ZeroValuearray2_uint_[2];
ret_ZeroValuearray2_uint_ ZeroValuearray2_uint_() {
    return (uint[2])0;
}

uint ZeroValueuint() {
    return (uint)0;
}

int ZeroValueint() {
    return (int)0;
}

[numthreads(4, 1, 1)]
void for_conditions(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    uint input[2] = (uint[2])0;
    uint output[2] = (uint[2])0;
    int cursor = (int)0;
    int total = (int)0;
    uint iterations = (uint)0;
    uint observed = (uint)0;
    int value = (int)0;
    int inferred_cursor = (int)0;
    int inferred_total = (int)0;
    int value_1 = (int)0;
    int break_cursor = (int)0;
    int first = (int)0;
    uint continued = (uint)0;
    int value_2 = (int)0;
    uint input_1[2] = (uint[2])0;
    uint offset = (uint)0;
    uint local = (uint)0;
    int local_1 = (int)0;
    uint input_2[2] = (uint[2])0;
    uint offset_1 = (uint)0;
    uint local_2 = (uint)0;
    int local_3 = (int)0;
    uint input_3[2] = (uint[2])0;
    uint offset_2 = (uint)0;
    uint local_4 = (uint)0;
    int local_5 = (int)0;
    uint local_6[2] = (uint[2])0;
    uint local_7 = (uint)0;
    uint local_8[2] = (uint[2])0;
    uint local_9 = (uint)0;
    uint local_10[2] = (uint[2])0;
    uint local_11 = (uint)0;
    uint local_12[2] = (uint[2])0;
    uint local_13 = (uint)0;
    uint local_14[2] = (uint[2])0;
    uint local_15 = (uint)0;
    uint local_16[2] = (uint[2])0;
    uint local_17 = (uint)0;
    uint local_18[2] = (uint[2])0;
    uint local_19 = (uint)0;
    uint local_20[2] = (uint[2])0;
    uint local_21 = (uint)0;
    uint local_22[2] = (uint[2])0;
    uint local_23 = (uint)0;
    uint local_24[2] = (uint[2])0;
    uint local_25 = (uint)0;
    uint local_26[2] = (uint[2])0;
    uint local_27 = (uint)0;

    input = ZeroValuearray2_uint_();
    input[0] = 2u;
    input[1] = 0u;
    output = ZeroValuearray2_uint_();
    output[0] = 3u;
    output[1] = 0u;
    uint lane = (threadIdx.x + (blockIdx.x * 4u));
    if ((lane >= 4u)) {
        return;
    }
    uint offset_3 = (lane * 4u);
    uint base = (4u + (lane * 8u));
    cursor = int(0);
    total = int(0);
    iterations = 0u;
    observed = 0u;
    {
        uint2 loop_bound = uint2(4294967295u, 4294967295u);
        bool loop_init = true;
        while(true) {
            if (all(loop_bound == uint2(0u, 0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                int _e88 = value;
                uint _e90 = observed;
                observed = (_e90 + uint(_e88));
                uint _e92 = iterations;
                iterations = (_e92 + uint(int(1)));
            }
            loop_init = false;
            uint _e36[2] = input;
            offset = ZeroValueuint();
            local = ZeroValueuint();
            local_1 = ZeroValueint();
            input_1 = _e36;
            offset = offset_3;
            uint _e46[2] = input_1;
            int _e47 = cursor;
            cursor = asint(asuint(_e47) + asuint(int(1)));
            uint _e51 = offset;
            local = uint((_e51 + uint(_e47)));
            local_6 = _e46;
            uint _e56 = local;
            uint _e58 = local_6[1];
            local_6[1] = (_e58 + _e56);
            uint _e62 = local_6[0];
            local_7 = uint(_e62);
            uint _e66 = local_6[1];
            int _e70 = asint(input_4.Load(uint(_e66)*4));
            local_1 = _e70;
            int _e72 = local_1;
            value = _e72;
            int _e74 = value;
            if ((_e74 != int(0))) {
            } else {
                break;
            }
            int _e77 = value;
            int _e78 = total;
            total = asint(asuint(_e78) + asuint(_e77));
            uint _e80 = iterations;
            value = asint(asuint(int(10)) + asuint(int(_e80)));
            uint _e84 = iterations;
            if ((_e84 == 0u)) {
                continue;
            }
        }
    }
    int _e96 = total;
    uint _e99[2] = output;
    local_8 = _e99;
    uint _e102 = local_8[1];
    local_8[1] = (_e102 + base);
    uint _e106 = local_8[0];
    local_9 = uint(_e106);
    uint _e110 = local_8[1];
    output_1.Store(uint(_e110)*4, asuint(uint(_e96)));
    int _e114 = cursor;
    uint _e116[2] = output;
    local_10 = _e116;
    uint _e122 = local_10[1];
    local_10[1] = (_e122 + uint((base + 1u)));
    uint _e126 = local_10[0];
    local_11 = uint(_e126);
    uint _e130 = local_10[1];
    output_1.Store(uint(_e130)*4, asuint(uint(_e114)));
    uint _e133 = iterations;
    uint _e134[2] = output;
    local_12 = _e134;
    uint _e140 = local_12[1];
    local_12[1] = (_e140 + uint((base + 2u)));
    uint _e144 = local_12[0];
    local_13 = uint(_e144);
    uint _e148 = local_12[1];
    output_1.Store(uint(_e148)*4, asuint(_e133));
    uint _e151 = observed;
    uint _e152[2] = output;
    local_14 = _e152;
    uint _e158 = local_14[1];
    local_14[1] = (_e158 + uint((base + 3u)));
    uint _e162 = local_14[0];
    local_15 = uint(_e162);
    uint _e166 = local_14[1];
    output_1.Store(uint(_e166)*4, asuint(_e151));
    inferred_cursor = int(0);
    inferred_total = int(0);
    {
        uint2 loop_bound_1 = uint2(4294967295u, 4294967295u);
        bool loop_init_1 = true;
        while(true) {
            if (all(loop_bound_1 == uint2(0u, 0u))) { break; }
            loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
            if (!loop_init_1) {
                value_1 = int(0);
            }
            loop_init_1 = false;
            uint _e174[2] = input;
            offset_1 = ZeroValueuint();
            local_2 = ZeroValueuint();
            local_3 = ZeroValueint();
            input_2 = _e174;
            offset_1 = offset_3;
            uint _e184[2] = input_2;
            int _e185 = inferred_cursor;
            inferred_cursor = asint(asuint(_e185) + asuint(int(1)));
            uint _e189 = offset_1;
            local_2 = uint((_e189 + uint(_e185)));
            local_16 = _e184;
            uint _e194 = local_2;
            uint _e196 = local_16[1];
            local_16[1] = (_e196 + _e194);
            uint _e200 = local_16[0];
            local_17 = uint(_e200);
            uint _e204 = local_16[1];
            int _e208 = asint(input_4.Load(uint(_e204)*4));
            local_3 = _e208;
            int _e210 = local_3;
            value_1 = _e210;
            int _e212 = value_1;
            if ((_e212 != int(0))) {
            } else {
                break;
            }
            int _e215 = value_1;
            int _e216 = inferred_total;
            inferred_total = asint(asuint(_e216) + asuint(_e215));
            value_1 = int(99);
        }
    }
    int _e221 = inferred_total;
    uint _e223[2] = output;
    local_18 = _e223;
    uint _e229 = local_18[1];
    local_18[1] = (_e229 + uint((base + 4u)));
    uint _e233 = local_18[0];
    local_19 = uint(_e233);
    uint _e237 = local_18[1];
    output_1.Store(uint(_e237)*4, asuint(uint(_e221)));
    int _e240 = inferred_cursor;
    uint _e242[2] = output;
    local_20 = _e242;
    uint _e248 = local_20[1];
    local_20[1] = (_e248 + uint((base + 5u)));
    uint _e252 = local_20[0];
    local_21 = uint(_e252);
    uint _e256 = local_20[1];
    output_1.Store(uint(_e256)*4, asuint(uint(_e240)));
    break_cursor = int(0);
    first = int(0);
    continued = 0u;
    {
        uint2 loop_bound_2 = uint2(4294967295u, 4294967295u);
        bool loop_init_2 = true;
        while(true) {
            if (all(loop_bound_2 == uint2(0u, 0u))) { break; }
            loop_bound_2 -= uint2(loop_bound_2.y == 0u, 1u);
            if (!loop_init_2) {
                uint _e308 = continued;
                continued = (_e308 + uint(int(1)));
            }
            loop_init_2 = false;
            uint _e266[2] = input;
            offset_2 = ZeroValueuint();
            local_4 = ZeroValueuint();
            local_5 = ZeroValueint();
            input_3 = _e266;
            offset_2 = offset_3;
            uint _e276[2] = input_3;
            int _e277 = break_cursor;
            break_cursor = asint(asuint(_e277) + asuint(int(1)));
            uint _e281 = offset_2;
            local_4 = uint((_e281 + uint(_e277)));
            local_22 = _e276;
            uint _e286 = local_4;
            uint _e288 = local_22[1];
            local_22[1] = (_e288 + _e286);
            uint _e292 = local_22[0];
            local_23 = uint(_e292);
            uint _e296 = local_22[1];
            int _e300 = asint(input_4.Load(uint(_e296)*4));
            local_5 = _e300;
            int _e302 = local_5;
            value_2 = _e302;
            int _e304 = value_2;
            if ((_e304 != int(0))) {
            } else {
                break;
            }
            int _e307 = value_2;
            first = _e307;
            break;
        }
    }
    int _e312 = break_cursor;
    uint _e314[2] = output;
    local_24 = _e314;
    uint _e320 = local_24[1];
    local_24[1] = (_e320 + uint((base + 6u)));
    uint _e324 = local_24[0];
    local_25 = uint(_e324);
    uint _e328 = local_24[1];
    output_1.Store(uint(_e328)*4, asuint(uint(_e312)));
    int _e331 = first;
    uint _e333 = continued;
    uint _e337[2] = output;
    local_26 = _e337;
    uint _e343 = local_26[1];
    local_26[1] = (_e343 + uint((base + 7u)));
    uint _e347 = local_26[0];
    local_27 = uint(_e347);
    uint _e351 = local_26[1];
    output_1.Store(uint(_e351)*4, asuint((uint(_e331) + (100u * _e333))));
}
