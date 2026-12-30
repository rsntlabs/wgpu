struct type_6 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input_1 : register(t0);
RWByteAddressBuffer output_1 : register(u1);
cbuffer count : register(b2) { type_6 count; }

int naga_neg(int val) {
    return asint(-asuint(val));
}

uint naga_mod(uint lhs, uint rhs) {
    return lhs % (rhs == 0u ? 1u : rhs);
}

typedef uint ret_ZeroValuearray3_uint_[3];
ret_ZeroValuearray3_uint_ ZeroValuearray3_uint_() {
    return (uint[3])0;
}

uint ZeroValueuint() {
    return (uint)0;
}

int ZeroValueint() {
    return (int)0;
}

[numthreads(4, 1, 1)]
void incomplete_array_pointers(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint input[3] = (uint[3])0;
    uint output[3] = (uint[3])0;
    int small[3] = (int[3])0;
    int large[5] = (int[5])0;
    uint view[3] = (uint[3])0;
    uint snapshot[3] = (uint[3])0;
    uint large_view[3] = (uint[3])0;
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint local_2[3] = (uint[3])0;
    uint selected[3] = (uint[3])0;
    uint nullable[3] = (uint[3])0;
    int optional = (int)0;
    uint roundtrip[3] = (uint[3])0;
    int pairs[2][2] = (int[2][2])0;
    uint local_3 = (uint)0;
    uint row[3] = (uint[3])0;
    uint row_view[3] = (uint[3])0;
    uint elements[3] = (uint[3])0;
    uint phase = (uint)0;
    uint local_4 = (uint)0;
    uint local_5 = (uint)0;
    uint local_6[3] = (uint[3])0;
    uint view_1[3] = (uint[3])0;
    uint index = (uint)0;
    uint local_7 = (uint)0;
    int local_8 = (int)0;
    uint view_2[3] = (uint[3])0;
    uint index_1 = (uint)0;
    uint local_9 = (uint)0;
    int local_10 = (int)0;
    uint local_11 = (uint)0;
    uint view_3[3] = (uint[3])0;
    uint index_2 = (uint)0;
    uint local_12 = (uint)0;
    int local_13 = (int)0;
    uint view_4[3] = (uint[3])0;
    uint index_3 = (uint)0;
    uint local_14 = (uint)0;
    int local_15 = (int)0;
    uint view_5[3] = (uint[3])0;
    uint index_4 = (uint)0;
    uint local_16 = (uint)0;
    int local_17 = (int)0;
    uint local_18 = (uint)0;
    uint view_6[3] = (uint[3])0;
    uint index_5 = (uint)0;
    uint local_19 = (uint)0;
    int local_20 = (int)0;
    uint view_7[3] = (uint[3])0;
    uint index_6 = (uint)0;
    uint local_21 = (uint)0;
    int local_22 = (int)0;
    uint view_8[3] = (uint[3])0;
    uint index_7 = (uint)0;
    uint local_23 = (uint)0;
    int local_24 = (int)0;
    uint view_9[3] = (uint[3])0;
    uint index_8 = (uint)0;
    uint local_25 = (uint)0;
    int local_26 = (int)0;
    uint view_10[3] = (uint[3])0;
    uint index_9 = (uint)0;
    uint local_27 = (uint)0;
    int local_28 = (int)0;
    uint local_29[3] = (uint[3])0;
    uint local_30 = (uint)0;
    uint local_31 = (uint)0;
    uint local_32 = (uint)0;
    uint local_33[3] = (uint[3])0;
    uint local_34 = (uint)0;
    uint local_35 = (uint)0;
    int local_36 = (int)0;
    uint local_37[3] = (uint[3])0;
    uint local_38[3] = (uint[3])0;
    uint local_39 = (uint)0;
    uint local_40 = (uint)0;
    int local_41 = (int)0;
    uint local_42 = (uint)0;
    uint local_43[3] = (uint[3])0;
    uint local_44 = (uint)0;
    uint local_45 = (uint)0;
    int local_46 = (int)0;
    uint local_47[3] = (uint[3])0;
    uint local_48[3] = (uint[3])0;
    uint local_49 = (uint)0;
    uint local_50 = (uint)0;
    int local_51 = (int)0;
    uint local_52[3] = (uint[3])0;
    uint local_53 = (uint)0;
    uint local_54 = (uint)0;
    uint local_55[3] = (uint[3])0;
    uint local_56 = (uint)0;
    uint local_57 = (uint)0;
    uint local_58[3] = (uint[3])0;
    uint local_59 = (uint)0;
    uint local_60 = (uint)0;
    uint local_61[3] = (uint[3])0;
    uint local_62 = (uint)0;
    uint local_63 = (uint)0;
    uint local_64[3] = (uint[3])0;
    uint local_65 = (uint)0;
    uint local_66 = (uint)0;
    uint local_67 = (uint)0;
    uint local_68[3] = (uint[3])0;
    uint local_69 = (uint)0;
    uint local_70 = (uint)0;
    uint local_71 = (uint)0;
    uint local_72[3] = (uint[3])0;
    uint local_73 = (uint)0;
    uint local_74 = (uint)0;
    int local_75 = (int)0;
    uint local_76[3] = (uint[3])0;
    uint local_77 = (uint)0;
    uint local_78 = (uint)0;
    uint local_79 = (uint)0;
    uint local_80[3] = (uint[3])0;
    uint local_81 = (uint)0;
    uint local_82 = (uint)0;
    int local_83 = (int)0;
    uint local_84[3] = (uint[3])0;
    uint local_85 = (uint)0;
    uint local_86 = (uint)0;
    uint local_87 = (uint)0;
    uint local_88[3] = (uint[3])0;
    uint local_89 = (uint)0;
    uint local_90 = (uint)0;
    int local_91 = (int)0;
    uint local_92[3] = (uint[3])0;
    uint local_93 = (uint)0;
    uint local_94 = (uint)0;
    uint local_95 = (uint)0;
    uint local_96[3] = (uint[3])0;
    uint local_97 = (uint)0;
    uint local_98 = (uint)0;
    uint local_99 = (uint)0;
    uint local_100[3] = (uint[3])0;
    uint local_101 = (uint)0;
    uint local_102 = (uint)0;
    int local_103 = (int)0;
    uint local_104[3] = (uint[3])0;
    uint local_105 = (uint)0;
    uint local_106 = (uint)0;
    uint local_107 = (uint)0;
    uint local_108[3] = (uint[3])0;
    uint local_109[3] = (uint[3])0;
    uint local_110 = (uint)0;
    uint local_111 = (uint)0;
    uint local_112 = (uint)0;
    uint local_113[3] = (uint[3])0;
    uint local_114 = (uint)0;
    uint local_115 = (uint)0;
    uint local_116 = (uint)0;
    uint local_117[3] = (uint[3])0;
    uint local_118 = (uint)0;
    uint local_119 = (uint)0;
    uint local_120 = (uint)0;
    uint local_121[3] = (uint[3])0;
    uint local_122 = (uint)0;
    uint local_123[3] = (uint[3])0;
    uint local_124 = (uint)0;
    uint local_125 = (uint)0;
    uint local_126 = (uint)0;
    uint local_127[3] = (uint[3])0;
    uint local_128 = (uint)0;
    uint local_129 = (uint)0;
    int local_130 = (int)0;
    uint local_131[3] = (uint[3])0;
    uint local_132 = (uint)0;
    uint local_133 = (uint)0;
    uint local_134 = (uint)0;

    input = ZeroValuearray3_uint_();
    input[0] = 2u;
    input[1] = 0u;
    output = ZeroValuearray3_uint_();
    output[0] = 3u;
    output[1] = 0u;
    uint count_1 = count.value;
    uint index_10 = ((blockIdx.x * 4u) + threadIdx.x);
    if ((index_10 >= count_1)) {
        return;
    }
    uint _e24[3] = input;
    local_29 = _e24;
    uint _e27 = local_29[0];
    local_30 = uint(_e27);
    uint _e31 = local_29[1];
    local_31 = uint(_e31);
    uint _e35 = local_29[2];
    local_32 = uint(_e35);
    int _e40 = asint(input_1.Load(index_10*4));
    int value = (_e40 & int(255));
    small[0] = value;
    small[1] = asint(asuint(value) + asuint(int(1)));
    small[2] = asint(asuint(value) + asuint(int(2)));
    large[0] = asint(asuint(value) + asuint(int(3)));
    large[1] = asint(asuint(value) + asuint(int(4)));
    large[2] = asint(asuint(value) + asuint(int(5)));
    large[3] = asint(asuint(value) + asuint(int(6)));
    large[4] = asint(asuint(value) + asuint(int(7)));
    view = ZeroValuearray3_uint_();
    view[0] = 4u;
    view[1] = 0u;
    uint _e74[3] = view;
    index = ZeroValueuint();
    local_7 = ZeroValueuint();
    local_8 = ZeroValueint();
    view_1 = _e74;
    index = uint(int(1));
    uint _e86[3] = view_1;
    uint _e87 = index;
    local_7 = _e87;
    local_33 = _e86;
    uint _e91 = local_33[0];
    uint _e94 = local_33[1];
    local_34 = uint(_e94);
    uint _e98 = local_33[2];
    local_35 = uint(_e98);
    switch(uint(_e91)) {
        case 4u: {
            uint _e101 = local_7;
            int _e103 = small[min(uint(_e101), 2u)];
            local_36 = _e103;
            break;
        }
        default: {
            uint _e105 = local_7;
            int _e107 = large[min(uint(_e105), 4u)];
            local_36 = _e107;
            break;
        }
    }
    int _e110 = local_36;
    local_8 = _e110;
    int before = local_8;
    uint _e113[3] = view;
    snapshot = _e113;
    local_37 = ZeroValuearray3_uint_();
    local_37[0] = 5u;
    local_37[1] = 0u;
    uint _e121[3] = local_37;
    view = _e121;
    uint _e122[3] = view;
    large_view = _e122;
    uint _e124[3] = view;
    index_1 = ZeroValueuint();
    local_9 = ZeroValueuint();
    local_10 = ZeroValueint();
    view_2 = _e124;
    index_1 = uint(int(3));
    uint _e136[3] = view_2;
    uint _e137 = index_1;
    local_9 = _e137;
    local_38 = _e136;
    uint _e141 = local_38[0];
    uint _e144 = local_38[1];
    local_39 = uint(_e144);
    uint _e148 = local_38[2];
    local_40 = uint(_e148);
    switch(uint(_e141)) {
        case 4u: {
            uint _e151 = local_9;
            int _e153 = small[min(uint(_e151), 2u)];
            local_41 = _e153;
            break;
        }
        default: {
            uint _e155 = local_9;
            int _e157 = large[min(uint(_e155), 4u)];
            local_41 = _e157;
            break;
        }
    }
    int _e160 = local_41;
    local_10 = _e160;
    int after = local_10;
    if (((index_10 & 1u) == 0u)) {
        local_1 = 6u;
        local = 1u;
    } else {
        local_1 = 5u;
        local = 0u;
    }
    uint _e176 = local_1;
    switch(_e176) {
        case 5u: {
            local_11 = 5u;
            break;
        }
        default: {
            local_11 = 11u;
            break;
        }
    }
    uint _e182 = local_11;
    switch(_e182) {
        case 5u: {
            local_42 = 5u;
            break;
        }
        default: {
            local_42 = 13u;
            break;
        }
    }
    uint _e188 = local_42;
    switch(_e188) {
        case 5u: {
            uint _e189[3] = view;
            local_2 = _e189;
            break;
        }
        default: {
            uint _e192[3] = snapshot;
            local_2 = _e192;
            break;
        }
    }
    uint _e195[3] = local_2;
    selected = _e195;
    uint _e198[3] = selected;
    uint _e200 = uint(int(1));
    local_43 = _e198;
    uint _e203 = local_43[0];
    uint _e204 = uint(_e203);
    uint _e206 = local_43[1];
    local_44 = uint(_e206);
    uint _e210 = local_43[2];
    local_45 = uint(_e210);
    switch(_e204) {
        case 4u: {
            int _e214 = small[min(uint(_e200), 2u)];
            local_46 = _e214;
            break;
        }
        default: {
            int _e217 = large[min(uint(_e200), 4u)];
            local_46 = _e217;
            break;
        }
    }
    int _e220 = local_46;
    int _e222 = asint(asuint(_e220) + asuint(int(7)));
    switch(_e204) {
        case 4u: {
            small[min(uint(_e200), 2u)] = _e222;
            break;
        }
        default: {
            large[min(uint(_e200), 4u)] = _e222;
            break;
        }
    }
    nullable = ZeroValuearray3_uint_();
    nullable[0] = 1u;
    if ((naga_mod(index_10, 3u) != 0u)) {
        uint _e233[3] = selected;
        nullable = _e233;
    }
    optional = naga_neg(int(1));
    uint _e239[3] = nullable;
    local_47 = _e239;
    uint _e242 = local_47[0];
    if ((_e242 != 1u)) {
        uint _e245[3] = nullable;
        index_2 = ZeroValueuint();
        local_12 = ZeroValueuint();
        local_13 = ZeroValueint();
        view_3 = _e245;
        index_2 = uint(int(0));
        uint _e257[3] = view_3;
        uint _e258 = index_2;
        local_12 = _e258;
        local_48 = _e257;
        uint _e262 = local_48[0];
        uint _e265 = local_48[1];
        local_49 = uint(_e265);
        uint _e269 = local_48[2];
        local_50 = uint(_e269);
        local_51 = ZeroValueint();
        switch(uint(_e262)) {
            case 4u: {
                uint _e274 = local_12;
                int _e276 = small[min(uint(_e274), 2u)];
                local_51 = _e276;
                break;
            }
            case 5u: {
                uint _e277 = local_12;
                int _e279 = large[min(uint(_e277), 4u)];
                local_51 = _e279;
                break;
            }
            default: {
                break;
            }
        }
        int _e280 = local_51;
        local_13 = _e280;
        int _e282 = local_13;
        optional = _e282;
    }
    uint _e283[3] = selected;
    roundtrip = _e283;
    pairs[0][0] = asint(asuint(value) + asuint(int(8)));
    pairs[0][1] = asint(asuint(value) + asuint(int(9)));
    pairs[1][0] = asint(asuint(value) + asuint(int(10)));
    pairs[1][1] = asint(asuint(value) + asuint(int(11)));
    local_3 = uint(int(1));
    row = ZeroValuearray3_uint_();
    row[0] = 6u;
    row[1] = 0u;
    uint _e309 = local_3;
    uint _e311 = row[1];
    row[1] = (_e311 + _e309);
    uint _e315[3] = row;
    row_view = _e315;
    uint _e318[3] = row_view;
    index_3 = ZeroValueuint();
    local_14 = ZeroValueuint();
    local_15 = ZeroValueint();
    view_4 = _e318;
    index_3 = uint(int(0));
    uint _e330[3] = view_4;
    uint _e331 = index_3;
    local_14 = _e331;
    local_52 = _e330;
    uint _e335 = local_52[0];
    local_53 = uint(_e335);
    uint _e339 = local_52[1];
    uint _e342 = local_52[2];
    local_54 = uint(_e342);
    uint _e346 = local_14;
    int _e348 = pairs[min(uint(uint(_e339)), 1u)][min(uint(_e346), 1u)];
    local_15 = _e348;
    int row_first = local_15;
    uint _e351[3] = row_view;
    index_4 = ZeroValueuint();
    local_16 = ZeroValueuint();
    local_17 = ZeroValueint();
    view_5 = _e351;
    index_4 = uint(int(1));
    uint _e363[3] = view_5;
    uint _e364 = index_4;
    local_16 = _e364;
    local_55 = _e363;
    uint _e368 = local_55[0];
    local_56 = uint(_e368);
    uint _e372 = local_55[1];
    uint _e375 = local_55[2];
    local_57 = uint(_e375);
    uint _e379 = local_16;
    int _e381 = pairs[min(uint(uint(_e372)), 1u)][min(uint(_e379), 1u)];
    local_17 = _e381;
    int row_second = local_17;
    uint _e384[3] = row_view;
    local_58 = _e384;
    uint _e387 = local_58[0];
    local_59 = uint(_e387);
    uint _e391 = local_58[1];
    uint _e394 = local_58[2];
    local_60 = uint(_e394);
    elements = ZeroValuearray3_uint_();
    elements[0] = 7u;
    elements[1] = 0u;
    elements[2] = uint(_e391);
    uint _e406 = elements[1];
    elements[1] = (_e406 + 1u);
    uint _e410[3] = elements;
    local_61 = _e410;
    uint _e413 = local_61[0];
    local_62 = uint(_e413);
    uint _e417 = local_61[1];
    uint _e418 = uint(_e417);
    uint _e420 = local_61[2];
    uint _e421 = uint(_e420);
    int _e424 = pairs[min(uint(_e421), 1u)][min(uint(_e418), 1u)];
    pairs[min(uint(_e421), 1u)][min(uint(_e418), 1u)] = asint(asuint(_e424) + asuint(int(1)));
    {
        phase = uint(int(0));
        uint2 loop_bound = uint2(4294967295u, 4294967295u);
        bool loop_init = true;
        while(true) {
            if (all(loop_bound == uint2(0u, 0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                uint _e470 = phase;
                phase = (_e470 + uint(int(1)));
            }
            loop_init = false;
            uint _e432 = phase;
            if ((_e432 < 3u)) {
            } else {
                break;
            }
            uint _e435 = phase;
            if (((_e435 & 1u) == 0u)) {
                local_5 = 6u;
                local_4 = 1u;
            } else {
                local_5 = 8u;
                local_4 = 0u;
            }
            uint _e449 = local_5;
            bool should_continue = false;
            switch(_e449) {
                case 6u: {
                    local_18 = 11u;
                    break;
                }
                default: {
                    local_18 = 27u;
                    break;
                }
            }
            uint _e455 = local_18;
            bool should_continue_1 = false;
            switch(_e455) {
                case 11u: {
                    local_63 = 13u;
                    break;
                }
                default: {
                    local_63 = 32u;
                    break;
                }
            }
            uint _e461 = local_63;
            bool should_continue_2 = false;
            switch(_e461) {
                case 13u: {
                    uint _e463[3] = snapshot;
                    local_6 = _e463;
                    break;
                }
                default: {
                    uint _e466[3] = large_view;
                    local_6 = _e466;
                    break;
                }
            }
            uint _e469[3] = local_6;
            view = _e469;
        }
    }
    uint base = ((index_10 + 1u) * 12u);
    uint _e479[3] = output;
    local_64 = _e479;
    uint _e482 = local_64[0];
    local_65 = uint(_e482);
    uint _e486 = local_64[1];
    local_66 = uint(_e486);
    uint _e490 = local_64[2];
    local_67 = uint(_e490);
    output_1.Store(base*4, asuint(before));
    uint _e495[3] = output;
    local_68 = _e495;
    uint _e501 = local_68[0];
    local_69 = uint(_e501);
    uint _e505 = local_68[1];
    local_70 = uint(_e505);
    uint _e509 = local_68[2];
    local_71 = uint(_e509);
    output_1.Store(uint((base + 1u))*4, asuint(after));
    uint _e514[3] = snapshot;
    index_5 = ZeroValueuint();
    local_19 = ZeroValueuint();
    local_20 = ZeroValueint();
    view_6 = _e514;
    index_5 = uint(int(1));
    uint _e526[3] = view_6;
    uint _e527 = index_5;
    local_19 = _e527;
    local_72 = _e526;
    uint _e531 = local_72[0];
    uint _e534 = local_72[1];
    local_73 = uint(_e534);
    uint _e538 = local_72[2];
    local_74 = uint(_e538);
    switch(uint(_e531)) {
        case 4u: {
            uint _e541 = local_19;
            int _e543 = small[min(uint(_e541), 2u)];
            local_75 = _e543;
            break;
        }
        default: {
            uint _e545 = local_19;
            int _e547 = large[min(uint(_e545), 4u)];
            local_75 = _e547;
            break;
        }
    }
    int _e550 = local_75;
    local_20 = _e550;
    int _e552 = local_20;
    uint _e553[3] = output;
    local_76 = _e553;
    uint _e559 = local_76[0];
    local_77 = uint(_e559);
    uint _e563 = local_76[1];
    local_78 = uint(_e563);
    uint _e567 = local_76[2];
    local_79 = uint(_e567);
    output_1.Store(uint((base + 2u))*4, asuint(_e552));
    uint _e572[3] = large_view;
    index_6 = ZeroValueuint();
    local_21 = ZeroValueuint();
    local_22 = ZeroValueint();
    view_7 = _e572;
    index_6 = uint(int(1));
    uint _e584[3] = view_7;
    uint _e585 = index_6;
    local_21 = _e585;
    local_80 = _e584;
    uint _e589 = local_80[0];
    uint _e592 = local_80[1];
    local_81 = uint(_e592);
    uint _e596 = local_80[2];
    local_82 = uint(_e596);
    switch(uint(_e589)) {
        case 4u: {
            uint _e599 = local_21;
            int _e601 = small[min(uint(_e599), 2u)];
            local_83 = _e601;
            break;
        }
        default: {
            uint _e603 = local_21;
            int _e605 = large[min(uint(_e603), 4u)];
            local_83 = _e605;
            break;
        }
    }
    int _e608 = local_83;
    local_22 = _e608;
    int _e610 = local_22;
    uint _e611[3] = output;
    local_84 = _e611;
    uint _e617 = local_84[0];
    local_85 = uint(_e617);
    uint _e621 = local_84[1];
    local_86 = uint(_e621);
    uint _e625 = local_84[2];
    local_87 = uint(_e625);
    output_1.Store(uint((base + 3u))*4, asuint(_e610));
    uint _e629[3] = selected;
    index_7 = ZeroValueuint();
    local_23 = ZeroValueuint();
    local_24 = ZeroValueint();
    view_8 = _e629;
    index_7 = uint(int(1));
    uint _e641[3] = view_8;
    uint _e642 = index_7;
    local_23 = _e642;
    local_88 = _e641;
    uint _e646 = local_88[0];
    uint _e649 = local_88[1];
    local_89 = uint(_e649);
    uint _e653 = local_88[2];
    local_90 = uint(_e653);
    switch(uint(_e646)) {
        case 4u: {
            uint _e656 = local_23;
            int _e658 = small[min(uint(_e656), 2u)];
            local_91 = _e658;
            break;
        }
        default: {
            uint _e660 = local_23;
            int _e662 = large[min(uint(_e660), 4u)];
            local_91 = _e662;
            break;
        }
    }
    int _e665 = local_91;
    local_24 = _e665;
    int _e667 = local_24;
    uint _e668[3] = output;
    local_92 = _e668;
    uint _e674 = local_92[0];
    local_93 = uint(_e674);
    uint _e678 = local_92[1];
    local_94 = uint(_e678);
    uint _e682 = local_92[2];
    local_95 = uint(_e682);
    output_1.Store(uint((base + 4u))*4, asuint(_e667));
    int _e686 = optional;
    uint _e687[3] = output;
    local_96 = _e687;
    uint _e693 = local_96[0];
    local_97 = uint(_e693);
    uint _e697 = local_96[1];
    local_98 = uint(_e697);
    uint _e701 = local_96[2];
    local_99 = uint(_e701);
    output_1.Store(uint((base + 5u))*4, asuint(_e686));
    uint _e706[3] = roundtrip;
    index_8 = ZeroValueuint();
    local_25 = ZeroValueuint();
    local_26 = ZeroValueint();
    view_9 = _e706;
    index_8 = uint(int(0));
    uint _e718[3] = view_9;
    uint _e719 = index_8;
    local_25 = _e719;
    local_100 = _e718;
    uint _e723 = local_100[0];
    uint _e726 = local_100[1];
    local_101 = uint(_e726);
    uint _e730 = local_100[2];
    local_102 = uint(_e730);
    switch(uint(_e723)) {
        case 4u: {
            uint _e733 = local_25;
            int _e735 = small[min(uint(_e733), 2u)];
            local_103 = _e735;
            break;
        }
        default: {
            uint _e737 = local_25;
            int _e739 = large[min(uint(_e737), 4u)];
            local_103 = _e739;
            break;
        }
    }
    int _e742 = local_103;
    local_26 = _e742;
    int _e744 = local_26;
    uint _e745[3] = output;
    local_104 = _e745;
    uint _e751 = local_104[0];
    local_105 = uint(_e751);
    uint _e755 = local_104[1];
    local_106 = uint(_e755);
    uint _e759 = local_104[2];
    local_107 = uint(_e759);
    output_1.Store(uint((base + 6u))*4, asuint(_e744));
    uint _e763[3] = nullable;
    local_108 = _e763;
    uint _e766 = local_108[0];
    uint _e769[3] = output;
    local_109 = _e769;
    uint _e776 = local_109[0];
    local_110 = uint(_e776);
    uint _e780 = local_109[1];
    local_111 = uint(_e780);
    uint _e784 = local_109[2];
    local_112 = uint(_e784);
    output_1.Store(uint((base + 7u))*4, asuint(int((_e766 != 1u))));
    uint _e788[3] = output;
    local_113 = _e788;
    uint _e794 = local_113[0];
    local_114 = uint(_e794);
    uint _e798 = local_113[1];
    local_115 = uint(_e798);
    uint _e802 = local_113[2];
    local_116 = uint(_e802);
    output_1.Store(uint((base + 8u))*4, asuint(row_first));
    uint _e806[3] = output;
    local_117 = _e806;
    uint _e812 = local_117[0];
    local_118 = uint(_e812);
    uint _e816 = local_117[1];
    local_119 = uint(_e816);
    uint _e820 = local_117[2];
    local_120 = uint(_e820);
    output_1.Store(uint((base + 9u))*4, asuint(row_second));
    uint _e824[3] = elements;
    local_121 = _e824;
    uint _e827 = local_121[0];
    local_122 = uint(_e827);
    uint _e831 = local_121[1];
    uint _e834 = local_121[2];
    int _e838 = pairs[min(uint(uint(_e834)), 1u)][min(uint(uint(_e831)), 1u)];
    uint _e839[3] = output;
    local_123 = _e839;
    uint _e845 = local_123[0];
    local_124 = uint(_e845);
    uint _e849 = local_123[1];
    local_125 = uint(_e849);
    uint _e853 = local_123[2];
    local_126 = uint(_e853);
    output_1.Store(uint((base + 10u))*4, asuint(_e838));
    uint _e857[3] = view;
    index_9 = ZeroValueuint();
    local_27 = ZeroValueuint();
    local_28 = ZeroValueint();
    view_10 = _e857;
    index_9 = uint(int(1));
    uint _e869[3] = view_10;
    uint _e870 = index_9;
    local_27 = _e870;
    local_127 = _e869;
    uint _e874 = local_127[0];
    uint _e877 = local_127[1];
    local_128 = uint(_e877);
    uint _e881 = local_127[2];
    local_129 = uint(_e881);
    switch(uint(_e874)) {
        case 4u: {
            uint _e884 = local_27;
            int _e886 = small[min(uint(_e884), 2u)];
            local_130 = _e886;
            break;
        }
        default: {
            uint _e888 = local_27;
            int _e890 = large[min(uint(_e888), 4u)];
            local_130 = _e890;
            break;
        }
    }
    int _e893 = local_130;
    local_28 = _e893;
    int _e895 = local_28;
    uint _e896[3] = output;
    local_131 = _e896;
    uint _e902 = local_131[0];
    local_132 = uint(_e902);
    uint _e906 = local_131[1];
    local_133 = uint(_e906);
    uint _e910 = local_131[2];
    local_134 = uint(_e910);
    output_1.Store(uint((base + 11u))*4, asuint(_e895));
}
