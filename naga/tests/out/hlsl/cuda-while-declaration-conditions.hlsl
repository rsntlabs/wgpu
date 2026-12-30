ByteAddressBuffer input_4 : register(t0);
RWByteAddressBuffer output_1 : register(u1);

uint _naga_fabsf(uint input_bits)
{
    uint _e2 = (input_bits & 2147483647u);
    return ((_e2 > 2139095040u) ? 2143289344u : _e2);
}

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
void while_conditions(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    uint input[2] = (uint[2])0;
    uint output[2] = (uint[2])0;
    int cursor = (int)0;
    int total = (int)0;
    int entry = (int)0;
    int inferred_cursor = (int)0;
    int inferred_total = (int)0;
    int entry_1 = (int)0;
    int early_cursor = (int)0;
    int first = (int)0;
    int entry_2 = (int)0;
    int repeat = (int)0;
    int fixed = (int)0;
    int entry_3 = (int)0;
    int nested = (int)0;
    int entry_4 = (int)0;
    int entry_5 = (int)0;
    int false_count = (int)0;
    int stopped = (int)0;
    float fraction = (float)0;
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
    uint local_28[2] = (uint[2])0;
    uint local_29 = (uint)0;
    uint local_30[2] = (uint[2])0;
    uint local_31 = (uint)0;
    uint local_32[2] = (uint[2])0;
    uint local_33 = (uint)0;
    uint local_34[2] = (uint[2])0;
    uint local_35 = (uint)0;
    uint local_36[2] = (uint[2])0;
    uint local_37 = (uint)0;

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
    uint base = (4u + (lane * 12u));
    cursor = int(0);
    total = int(0);
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        uint _e32[2] = input;
        offset = ZeroValueuint();
        local = ZeroValueuint();
        local_1 = ZeroValueint();
        input_1 = _e32;
        offset = offset_3;
        uint _e42[2] = input_1;
        int _e43 = cursor;
        cursor = asint(asuint(_e43) + asuint(int(1)));
        uint _e47 = offset;
        local = uint((_e47 + uint(_e43)));
        local_6 = _e42;
        uint _e52 = local;
        uint _e54 = local_6[1];
        local_6[1] = (_e54 + _e52);
        uint _e58 = local_6[0];
        local_7 = uint(_e58);
        uint _e62 = local_6[1];
        int _e66 = asint(input_4.Load(uint(_e62)*4));
        local_1 = _e66;
        int _e68 = local_1;
        entry = _e68;
        int _e70 = entry;
        if ((_e70 != int(0))) {
        } else {
            break;
        }
        {
            int _e73 = entry;
            if ((_e73 == int(1))) {
                entry = int(99);
                continue;
            }
            int _e77 = entry;
            int _e78 = total;
            total = asint(asuint(_e78) + asuint(_e77));
        }
    }
    int _e80 = total;
    uint _e83[2] = output;
    local_8 = _e83;
    uint _e86 = local_8[1];
    local_8[1] = (_e86 + base);
    uint _e90 = local_8[0];
    local_9 = uint(_e90);
    uint _e94 = local_8[1];
    output_1.Store(uint(_e94)*4, asuint(uint(_e80)));
    int _e98 = cursor;
    uint _e100[2] = output;
    local_10 = _e100;
    uint _e106 = local_10[1];
    local_10[1] = (_e106 + uint((base + 1u)));
    uint _e110 = local_10[0];
    local_11 = uint(_e110);
    uint _e114 = local_10[1];
    output_1.Store(uint(_e114)*4, asuint(uint(_e98)));
    inferred_cursor = int(0);
    inferred_total = int(0);
    uint2 loop_bound_1 = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound_1 == uint2(0u, 0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        uint _e122[2] = input;
        offset_1 = ZeroValueuint();
        local_2 = ZeroValueuint();
        local_3 = ZeroValueint();
        input_2 = _e122;
        offset_1 = offset_3;
        uint _e132[2] = input_2;
        int _e133 = inferred_cursor;
        inferred_cursor = asint(asuint(_e133) + asuint(int(1)));
        uint _e137 = offset_1;
        local_2 = uint((_e137 + uint(_e133)));
        local_12 = _e132;
        uint _e142 = local_2;
        uint _e144 = local_12[1];
        local_12[1] = (_e144 + _e142);
        uint _e148 = local_12[0];
        local_13 = uint(_e148);
        uint _e152 = local_12[1];
        int _e156 = asint(input_4.Load(uint(_e152)*4));
        local_3 = _e156;
        int _e158 = local_3;
        entry_1 = _e158;
        int _e160 = entry_1;
        if ((_e160 != int(0))) {
        } else {
            break;
        }
        {
            int _e163 = entry_1;
            bool should_continue = false;
            switch(_e163) {
                case 1: {
                    entry_1 = int(77);
                    should_continue = true;
                    break;
                }
                default: {
                    int _e165 = entry_1;
                    int _e166 = inferred_total;
                    inferred_total = asint(asuint(_e166) + asuint(_e165));
                    break;
                }
            }
            if (should_continue) {
                continue;
            }
        }
    }
    int _e168 = inferred_total;
    uint _e170[2] = output;
    local_14 = _e170;
    uint _e176 = local_14[1];
    local_14[1] = (_e176 + uint((base + 2u)));
    uint _e180 = local_14[0];
    local_15 = uint(_e180);
    uint _e184 = local_14[1];
    output_1.Store(uint(_e184)*4, asuint(uint(_e168)));
    int _e187 = inferred_cursor;
    uint _e189[2] = output;
    local_16 = _e189;
    uint _e195 = local_16[1];
    local_16[1] = (_e195 + uint((base + 3u)));
    uint _e199 = local_16[0];
    local_17 = uint(_e199);
    uint _e203 = local_16[1];
    output_1.Store(uint(_e203)*4, asuint(uint(_e187)));
    early_cursor = int(0);
    first = int(0);
    uint2 loop_bound_2 = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound_2 == uint2(0u, 0u))) { break; }
        loop_bound_2 -= uint2(loop_bound_2.y == 0u, 1u);
        uint _e211[2] = input;
        offset_2 = ZeroValueuint();
        local_4 = ZeroValueuint();
        local_5 = ZeroValueint();
        input_3 = _e211;
        offset_2 = offset_3;
        uint _e221[2] = input_3;
        int _e222 = early_cursor;
        early_cursor = asint(asuint(_e222) + asuint(int(1)));
        uint _e226 = offset_2;
        local_4 = uint((_e226 + uint(_e222)));
        local_18 = _e221;
        uint _e231 = local_4;
        uint _e233 = local_18[1];
        local_18[1] = (_e233 + _e231);
        uint _e237 = local_18[0];
        local_19 = uint(_e237);
        uint _e241 = local_18[1];
        int _e245 = asint(input_4.Load(uint(_e241)*4));
        local_5 = _e245;
        int _e247 = local_5;
        entry_2 = _e247;
        int _e249 = entry_2;
        if ((_e249 != int(0))) {
        } else {
            break;
        }
        {
            int _e252 = entry_2;
            first = _e252;
            break;
        }
    }
    int _e253 = first;
    uint _e255[2] = output;
    local_20 = _e255;
    uint _e261 = local_20[1];
    local_20[1] = (_e261 + uint((base + 4u)));
    uint _e265 = local_20[0];
    local_21 = uint(_e265);
    uint _e269 = local_20[1];
    output_1.Store(uint(_e269)*4, asuint(uint(_e253)));
    int _e272 = early_cursor;
    uint _e274[2] = output;
    local_22 = _e274;
    uint _e280 = local_22[1];
    local_22[1] = (_e280 + uint((base + 5u)));
    uint _e284 = local_22[0];
    local_23 = uint(_e284);
    uint _e288 = local_22[1];
    output_1.Store(uint(_e288)*4, asuint(uint(_e272)));
    repeat = int(0);
    uint2 loop_bound_3 = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound_3 == uint2(0u, 0u))) { break; }
        loop_bound_3 -= uint2(loop_bound_3.y == 0u, 1u);
        fixed = int(1);
        int _e295 = fixed;
        if ((_e295 != int(0))) {
        } else {
            break;
        }
        {
            int _e298 = fixed;
            int _e299 = repeat;
            repeat = asint(asuint(_e299) + asuint(_e298));
            int _e301 = repeat;
            if ((_e301 == int(2))) {
                break;
            }
        }
    }
    int _e304 = repeat;
    uint _e306[2] = output;
    local_24 = _e306;
    uint _e312 = local_24[1];
    local_24[1] = (_e312 + uint((base + 6u)));
    uint _e316 = local_24[0];
    local_25 = uint(_e316);
    uint _e320 = local_24[1];
    output_1.Store(uint(_e320)*4, asuint(uint(_e304)));
    entry_3 = int(50);
    nested = int(0);
    uint2 loop_bound_4 = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound_4 == uint2(0u, 0u))) { break; }
        loop_bound_4 -= uint2(loop_bound_4.y == 0u, 1u);
        uint _e328[2] = input;
        local_26 = _e328;
        uint _e331 = local_26[1];
        local_26[1] = (_e331 + offset_3);
        uint _e335 = local_26[0];
        local_27 = uint(_e335);
        uint _e339 = local_26[1];
        int _e343 = asint(input_4.Load(uint(_e339)*4));
        entry_4 = _e343;
        int _e345 = entry_4;
        if ((_e345 != int(0))) {
        } else {
            break;
        }
        {
            {
                entry_5 = int(9);
                int _e350 = entry_5;
                int _e351 = nested;
                nested = asint(asuint(_e351) + asuint(_e350));
            }
            int _e353 = entry_4;
            int _e354 = nested;
            nested = asint(asuint(_e354) + asuint(_e353));
            break;
        }
    }
    int _e356 = nested;
    uint _e358[2] = output;
    local_28 = _e358;
    uint _e364 = local_28[1];
    local_28[1] = (_e364 + uint((base + 7u)));
    uint _e368 = local_28[0];
    local_29 = uint(_e368);
    uint _e372 = local_28[1];
    output_1.Store(uint(_e372)*4, asuint(uint(_e356)));
    int _e375 = entry_3;
    uint _e377[2] = output;
    local_30 = _e377;
    uint _e383 = local_30[1];
    local_30[1] = (_e383 + uint((base + 8u)));
    uint _e387 = local_30[0];
    local_31 = uint(_e387);
    uint _e391 = local_30[1];
    output_1.Store(uint(_e391)*4, asuint(uint(_e375)));
    false_count = int(0);
    uint2 loop_bound_5 = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound_5 == uint2(0u, 0u))) { break; }
        loop_bound_5 -= uint2(loop_bound_5.y == 0u, 1u);
        int _e396 = false_count;
        false_count = asint(asuint(_e396) + asuint(int(1)));
        stopped = int(0);
        int _e401 = stopped;
        if ((_e401 != int(0))) {
        } else {
            break;
        }
        {
            int _e404 = total;
            total = asint(asuint(_e404) + asuint(int(1)));
        }
    }
    int _e407 = false_count;
    uint _e409[2] = output;
    local_32 = _e409;
    uint _e415 = local_32[1];
    local_32[1] = (_e415 + uint((base + 9u)));
    uint _e419 = local_32[0];
    local_33 = uint(_e419);
    uint _e423 = local_32[1];
    output_1.Store(uint(_e423)*4, asuint(uint(_e407)));
    uint2 loop_bound_6 = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound_6 == uint2(0u, 0u))) { break; }
        loop_bound_6 -= uint2(loop_bound_6.y == 0u, 1u);
        fraction = 0.5;
        float _e428 = fraction;
        const uint _e430 = _naga_fabsf(asuint(_e428));
        if ((_e430 != 0u)) {
        } else {
            break;
        }
        {
            int _e433 = total;
            total = asint(asuint(_e433) + asuint(int(1)));
            break;
        }
    }
    int _e436 = total;
    uint _e438[2] = output;
    local_34 = _e438;
    uint _e444 = local_34[1];
    local_34[1] = (_e444 + uint((base + 10u)));
    uint _e448 = local_34[0];
    local_35 = uint(_e448);
    uint _e452 = local_34[1];
    output_1.Store(uint(_e452)*4, asuint(uint(_e436)));
    int _e455 = cursor;
    int _e456 = inferred_cursor;
    int _e458 = early_cursor;
    int _e460 = false_count;
    uint _e463[2] = output;
    local_36 = _e463;
    uint _e469 = local_36[1];
    local_36[1] = (_e469 + uint((base + 11u)));
    uint _e473 = local_36[0];
    local_37 = uint(_e473);
    uint _e477 = local_36[1];
    output_1.Store(uint(_e477)*4, asuint(uint(asint(asuint(asint(asuint(asint(asuint(_e455) + asuint(_e456))) + asuint(_e458))) + asuint(_e460)))));
}
