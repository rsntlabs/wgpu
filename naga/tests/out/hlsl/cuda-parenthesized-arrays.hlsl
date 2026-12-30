struct Pair_cuda_record_0_ {
    int first;
    int second;
};

struct type_5 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

struct dim3_ {
    uint x;
    uint y;
    uint z;
};

ByteAddressBuffer input_1 : register(t0);
RWByteAddressBuffer observations_1 : register(u1);
cbuffer count : register(b2) { type_5 count; }

int ZeroValueint() {
    return (int)0;
}

int sum_values(int seed)
{
    int values_1[3] = (int[3])0;
    uint local_147 = (uint)0;

    values_1[0] = seed;
    values_1[1] = asint(asuint(seed) + asuint(int(1)));
    local_147 = 2u;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    bool loop_init = true;
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        if (!loop_init) {
            uint _e13 = local_147;
            local_147 = (_e13 + 1u);
        }
        loop_init = false;
        uint _e8 = local_147;
        if ((_e8 >= 3u)) {
            break;
        }
        values_1[min(uint(_e8), 2u)] = ZeroValueint();
    }
    int _e20 = values_1[int(0)];
    int _e21 = values_1[int(1)];
    int _e25 = values_1[int(2)];
    return asint(asuint(asint(asuint(_e20) + asuint(_e21))) + asuint(_e25));
}

int first_value_int(int seed_1)
{
    int values_2[2] = (int[2])0;
    uint local_148 = (uint)0;

    values_2[0] = seed_1;
    local_148 = 1u;
    uint2 loop_bound_1 = uint2(4294967295u, 4294967295u);
    bool loop_init_1 = true;
    while(true) {
        if (all(loop_bound_1 == uint2(0u, 0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        if (!loop_init_1) {
            uint _e10 = local_148;
            local_148 = (_e10 + 1u);
        }
        loop_init_1 = false;
        uint _e5 = local_148;
        if ((_e5 >= 2u)) {
            break;
        }
        values_2[min(uint(_e5), 1u)] = ZeroValueint();
    }
    int _e15 = values_2[int(0)];
    return _e15;
}

int naga_neg(int val) {
    return asint(-asuint(val));
}

dim3_ Constructdim3_(uint arg0, uint arg1, uint arg2) {
    dim3_ ret = (dim3_)0;
    ret.x = arg0;
    ret.y = arg1;
    ret.z = arg2;
    return ret;
}

typedef uint ret_ZeroValuearray2_uint_[2];
ret_ZeroValuearray2_uint_ ZeroValuearray2_uint_() {
    return (uint[2])0;
}

int16_t ZeroValueint16_t() {
    return (int16_t)0;
}

uint16_t ZeroValueuint16_t() {
    return (uint16_t)0;
}

float ZeroValuefloat() {
    return (float)0;
}

bool ZeroValuebool() {
    return (bool)0;
}

int2 ZeroValueint2() {
    return (int2)0;
}

uint ZeroValueuint() {
    return (uint)0;
}

[numthreads(4, 1, 1)]
void parenthesized_arrays(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint input[2] = (uint[2])0;
    uint observations[2] = (uint[2])0;
    int fixed[4] = (int[4])0;
    uint local = (uint)0;
    int inferred[3] = (int[3])0;
    int changed[3] = (int[3])0;
    int comma[3] = (int[3])0;
    uint local_1 = (uint)0;
    int counter = (int)0;
    int ordered[3] = (int[3])0;
    int16_t signed_values[3] = (int16_t[3])0;
    uint local_2 = (uint)0;
    uint16_t unsigned_values[3] = (uint16_t[3])0;
    uint local_3 = (uint)0;
    float samples[3] = (float[3])0;
    uint local_4 = (uint)0;
    bool flags[3] = (bool[3])0;
    uint local_5 = (uint)0;
    int const_values[3] = (int[3])0;
    uint local_6 = (uint)0;
    int2 vectors[3] = (int2[3])0;
    uint local_7 = (uint)0;
    Pair_cuda_record_0_ self[2] = (Pair_cuda_record_0_[2])0;
    int first[2] = (int[2])0;
    uint local_8 = (uint)0;
    int next_values[2] = (int[2])0;
    int reset_sum = (int)0;
    int iteration = (int)0;
    int reset[3] = (int[3])0;
    uint local_9 = (uint)0;
    dim3_ shapes[3] = (dim3_[3])0;
    uint local_10 = (uint)0;
    Pair_cuda_record_0_ source = (Pair_cuda_record_0_)0;
    Pair_cuda_record_0_ copies[2] = (Pair_cuda_record_0_[2])0;
    uint matrix_[2][2] = (uint[2][2])0;
    uint local_11 = (uint)0;
    uint local_12 = (uint)0;
    int grouped[2] = (int[2])0;
    uint values[2] = (uint[2])0;
    uint local_13 = (uint)0;
    int local_14 = (int)0;
    uint local_15[2] = (uint[2])0;
    uint local_16 = (uint)0;
    uint local_17[2] = (uint[2])0;
    uint local_18 = (uint)0;
    uint local_19[2] = (uint[2])0;
    uint local_20 = (uint)0;
    uint local_21[2] = (uint[2])0;
    uint local_22 = (uint)0;
    uint local_23[2] = (uint[2])0;
    uint local_24 = (uint)0;
    uint local_25[2] = (uint[2])0;
    uint local_26 = (uint)0;
    uint local_27[2] = (uint[2])0;
    uint local_28 = (uint)0;
    uint local_29[2] = (uint[2])0;
    uint local_30 = (uint)0;
    uint local_31[2] = (uint[2])0;
    uint local_32 = (uint)0;
    uint local_33[2] = (uint[2])0;
    uint local_34 = (uint)0;
    uint local_35[2] = (uint[2])0;
    uint local_36 = (uint)0;
    uint local_37[2] = (uint[2])0;
    uint local_38 = (uint)0;
    uint local_39[2] = (uint[2])0;
    uint local_40 = (uint)0;
    uint local_41[2] = (uint[2])0;
    uint local_42 = (uint)0;
    uint local_43[2] = (uint[2])0;
    uint local_44 = (uint)0;
    uint local_45[2] = (uint[2])0;
    uint local_46 = (uint)0;
    uint local_47[2] = (uint[2])0;
    uint local_48 = (uint)0;
    uint local_49[2] = (uint[2])0;
    uint local_50 = (uint)0;
    uint local_51[2] = (uint[2])0;
    uint local_52 = (uint)0;
    uint local_53[2] = (uint[2])0;
    uint local_54 = (uint)0;
    uint local_55[2] = (uint[2])0;
    uint local_56 = (uint)0;
    uint local_57[2] = (uint[2])0;
    uint local_58 = (uint)0;
    uint local_59[2] = (uint[2])0;
    uint local_60 = (uint)0;
    uint local_61[2] = (uint[2])0;
    uint local_62 = (uint)0;
    uint local_63[2] = (uint[2])0;
    uint local_64 = (uint)0;
    uint local_65[2] = (uint[2])0;
    uint local_66 = (uint)0;
    uint local_67[2] = (uint[2])0;
    uint local_68 = (uint)0;
    uint local_69[2] = (uint[2])0;
    uint local_70 = (uint)0;
    uint local_71[2] = (uint[2])0;
    uint local_72 = (uint)0;
    uint local_73[2] = (uint[2])0;
    uint local_74 = (uint)0;
    uint local_75[2] = (uint[2])0;
    uint local_76 = (uint)0;
    uint local_77[2] = (uint[2])0;
    uint local_78 = (uint)0;
    uint local_79[2] = (uint[2])0;
    uint local_80 = (uint)0;
    uint local_81[2] = (uint[2])0;
    uint local_82 = (uint)0;
    uint local_83[2] = (uint[2])0;
    uint local_84 = (uint)0;
    uint local_85[2] = (uint[2])0;
    uint local_86 = (uint)0;
    uint local_87[2] = (uint[2])0;
    uint local_88 = (uint)0;
    uint local_89[2] = (uint[2])0;
    uint local_90 = (uint)0;
    uint local_91[2] = (uint[2])0;
    uint local_92 = (uint)0;
    uint local_93[2] = (uint[2])0;
    uint local_94 = (uint)0;
    uint local_95[2] = (uint[2])0;
    uint local_96 = (uint)0;
    uint local_97[2] = (uint[2])0;
    uint local_98 = (uint)0;
    uint local_99[2] = (uint[2])0;
    uint local_100 = (uint)0;
    uint local_101[2] = (uint[2])0;
    uint local_102 = (uint)0;
    uint local_103[2] = (uint[2])0;
    uint local_104 = (uint)0;
    uint local_105[2] = (uint[2])0;
    uint local_106 = (uint)0;
    uint local_107[2] = (uint[2])0;
    uint local_108 = (uint)0;
    uint local_109[2] = (uint[2])0;
    uint local_110 = (uint)0;
    uint local_111[2] = (uint[2])0;
    uint local_112 = (uint)0;
    uint local_113[2] = (uint[2])0;
    uint local_114 = (uint)0;
    uint local_115[2] = (uint[2])0;
    uint local_116 = (uint)0;
    uint local_117[2] = (uint[2])0;
    uint local_118 = (uint)0;
    uint local_119[2] = (uint[2])0;
    uint local_120 = (uint)0;
    uint local_121[2] = (uint[2])0;
    uint local_122 = (uint)0;
    uint local_123[2] = (uint[2])0;
    uint local_124 = (uint)0;
    uint local_125[2] = (uint[2])0;
    uint local_126 = (uint)0;
    uint local_127[2] = (uint[2])0;
    uint local_128 = (uint)0;
    uint local_129[2] = (uint[2])0;
    uint local_130 = (uint)0;
    uint local_131[2] = (uint[2])0;
    uint local_132 = (uint)0;
    uint local_133[2] = (uint[2])0;
    uint local_134 = (uint)0;
    uint local_135[2] = (uint[2])0;
    uint local_136 = (uint)0;
    uint local_137[2] = (uint[2])0;
    uint local_138 = (uint)0;
    uint local_139[2] = (uint[2])0;
    uint local_140 = (uint)0;
    uint local_141[2] = (uint[2])0;
    uint local_142 = (uint)0;
    uint local_143[2] = (uint[2])0;
    uint local_144 = (uint)0;
    uint local_145[2] = (uint[2])0;
    uint local_146 = (uint)0;

    input = ZeroValuearray2_uint_();
    input[0] = 2u;
    input[1] = 0u;
    observations = ZeroValuearray2_uint_();
    observations[0] = 3u;
    observations[1] = 0u;
    uint count_1 = count.value;
    uint index = ((blockIdx.x * 4u) + threadIdx.x);
    if ((index >= count_1)) {
        return;
    }
    uint _e24[2] = input;
    local_15 = _e24;
    uint _e27 = local_15[1];
    local_15[1] = (_e27 + index);
    uint _e31 = local_15[0];
    local_16 = uint(_e31);
    uint _e35 = local_15[1];
    int _e39 = asint(input_1.Load(uint(_e35)*4));
    int value = (_e39 & int(255));
    fixed[0] = value;
    fixed[1] = asint(asuint(value) + asuint(int(1)));
    local = 2u;
    uint2 loop_bound_2 = uint2(4294967295u, 4294967295u);
    bool loop_init_2 = true;
    while(true) {
        if (all(loop_bound_2 == uint2(0u, 0u))) { break; }
        loop_bound_2 -= uint2(loop_bound_2.y == 0u, 1u);
        if (!loop_init_2) {
            uint _e54 = local;
            local = (_e54 + 1u);
        }
        loop_init_2 = false;
        uint _e49 = local;
        if ((_e49 >= 4u)) {
            break;
        }
        fixed[min(uint(_e49), 3u)] = ZeroValueint();
    }
    inferred[0] = value;
    inferred[1] = asint(asuint(value) + asuint(int(2)));
    inferred[2] = asint(asuint(value) + asuint(int(4)));
    changed[0] = value;
    int _e70 = changed[int(0)];
    changed[int(0)] = asint(asuint(_e70) + asuint(int(1)));
    int _e73 = changed[int(0)];
    changed[1] = _e73;
    int _e77 = changed[int(0)];
    changed[2] = _e77;
    comma[0] = asint(asuint(value) + asuint(int(1)));
    comma[1] = asint(asuint(value) + asuint(int(3)));
    local_1 = 2u;
    uint2 loop_bound_3 = uint2(4294967295u, 4294967295u);
    bool loop_init_3 = true;
    while(true) {
        if (all(loop_bound_3 == uint2(0u, 0u))) { break; }
        loop_bound_3 -= uint2(loop_bound_3.y == 0u, 1u);
        if (!loop_init_3) {
            uint _e92 = local_1;
            local_1 = (_e92 + 1u);
        }
        loop_init_3 = false;
        uint _e87 = local_1;
        if ((_e87 >= 3u)) {
            break;
        }
        comma[min(uint(_e87), 2u)] = ZeroValueint();
    }
    counter = value;
    int _e98 = counter;
    counter = asint(asuint(_e98) + asuint(int(1)));
    ordered[0] = _e98;
    int _e102 = counter;
    counter = asint(asuint(_e102) + asuint(int(1)));
    ordered[1] = _e102;
    int _e106 = counter;
    ordered[2] = _e106;
    signed_values[0] = int16_t(asint(asuint(value) + asuint(int(32768))));
    signed_values[1] = int16_t(naga_neg(int(1)));
    local_2 = 2u;
    uint2 loop_bound_4 = uint2(4294967295u, 4294967295u);
    bool loop_init_4 = true;
    while(true) {
        if (all(loop_bound_4 == uint2(0u, 0u))) { break; }
        loop_bound_4 -= uint2(loop_bound_4.y == 0u, 1u);
        if (!loop_init_4) {
            uint _e123 = local_2;
            local_2 = (_e123 + 1u);
        }
        loop_init_4 = false;
        uint _e118 = local_2;
        if ((_e118 >= 3u)) {
            break;
        }
        signed_values[min(uint(_e118), 2u)] = ZeroValueint16_t();
    }
    unsigned_values[0] = uint16_t(asint(asuint(value) + asuint(int(65536))));
    unsigned_values[1] = uint16_t(naga_neg(int(1)));
    local_3 = 2u;
    uint2 loop_bound_5 = uint2(4294967295u, 4294967295u);
    bool loop_init_5 = true;
    while(true) {
        if (all(loop_bound_5 == uint2(0u, 0u))) { break; }
        loop_bound_5 -= uint2(loop_bound_5.y == 0u, 1u);
        if (!loop_init_5) {
            uint _e142 = local_3;
            local_3 = (_e142 + 1u);
        }
        loop_init_5 = false;
        uint _e137 = local_3;
        if ((_e137 >= 3u)) {
            break;
        }
        unsigned_values[min(uint(_e137), 2u)] = ZeroValueuint16_t();
    }
    samples[0] = (float(value) + 0.5);
    samples[1] = 3.75;
    local_4 = 2u;
    uint2 loop_bound_6 = uint2(4294967295u, 4294967295u);
    bool loop_init_6 = true;
    while(true) {
        if (all(loop_bound_6 == uint2(0u, 0u))) { break; }
        loop_bound_6 -= uint2(loop_bound_6.y == 0u, 1u);
        if (!loop_init_6) {
            uint _e159 = local_4;
            local_4 = (_e159 + 1u);
        }
        loop_init_6 = false;
        uint _e154 = local_4;
        if ((_e154 >= 3u)) {
            break;
        }
        samples[min(uint(_e154), 2u)] = ZeroValuefloat();
    }
    flags[0] = (value != int(0));
    flags[1] = false;
    local_5 = 2u;
    uint2 loop_bound_7 = uint2(4294967295u, 4294967295u);
    bool loop_init_7 = true;
    while(true) {
        if (all(loop_bound_7 == uint2(0u, 0u))) { break; }
        loop_bound_7 -= uint2(loop_bound_7.y == 0u, 1u);
        if (!loop_init_7) {
            uint _e175 = local_5;
            local_5 = (_e175 + 1u);
        }
        loop_init_7 = false;
        uint _e170 = local_5;
        if ((_e170 >= 3u)) {
            break;
        }
        flags[min(uint(_e170), 2u)] = ZeroValuebool();
    }
    const_values[0] = value;
    const_values[1] = asint(asuint(value) + asuint(int(1)));
    local_6 = 2u;
    uint2 loop_bound_8 = uint2(4294967295u, 4294967295u);
    bool loop_init_8 = true;
    while(true) {
        if (all(loop_bound_8 == uint2(0u, 0u))) { break; }
        loop_bound_8 -= uint2(loop_bound_8.y == 0u, 1u);
        if (!loop_init_8) {
            uint _e190 = local_6;
            local_6 = (_e190 + 1u);
        }
        loop_init_8 = false;
        uint _e185 = local_6;
        if ((_e185 >= 3u)) {
            break;
        }
        const_values[min(uint(_e185), 2u)] = ZeroValueint();
    }
    vectors[0].x = value;
    vectors[0].y = asint(asuint(value) + asuint(int(1)));
    vectors[1].x = asint(asuint(value) + asuint(int(2)));
    vectors[1].y = ZeroValueint();
    local_7 = 2u;
    uint2 loop_bound_9 = uint2(4294967295u, 4294967295u);
    bool loop_init_9 = true;
    while(true) {
        if (all(loop_bound_9 == uint2(0u, 0u))) { break; }
        loop_bound_9 -= uint2(loop_bound_9.y == 0u, 1u);
        if (!loop_init_9) {
            uint _e212 = local_7;
            local_7 = (_e212 + 1u);
        }
        loop_init_9 = false;
        uint _e207 = local_7;
        if ((_e207 >= 3u)) {
            break;
        }
        vectors[min(uint(_e207), 2u)] = ZeroValueint2();
    }
    self[0].first = value;
    int _e222 = self[int(0)].first;
    self[0].second = asint(asuint(_e222) + asuint(int(1)));
    int _e229 = self[int(0)].second;
    self[1].first = asint(asuint(_e229) + asuint(int(1)));
    self[1].second = ZeroValueint();
    first[0] = value;
    local_8 = 1u;
    uint2 loop_bound_10 = uint2(4294967295u, 4294967295u);
    bool loop_init_10 = true;
    while(true) {
        if (all(loop_bound_10 == uint2(0u, 0u))) { break; }
        loop_bound_10 -= uint2(loop_bound_10.y == 0u, 1u);
        if (!loop_init_10) {
            uint _e244 = local_8;
            local_8 = (_e244 + 1u);
        }
        loop_init_10 = false;
        uint _e239 = local_8;
        if ((_e239 >= 2u)) {
            break;
        }
        first[min(uint(_e239), 1u)] = ZeroValueint();
    }
    int _e251 = first[int(0)];
    next_values[0] = asint(asuint(_e251) + asuint(int(1)));
    int _e257 = first[int(1)];
    next_values[1] = asint(asuint(_e257) + asuint(int(2)));
    int _e264 = next_values[int(0)];
    int _e265 = next_values[int(1)];
    int scalar = asint(asuint(_e264) + asuint(_e265));
    reset_sum = int(0);
    {
        iteration = int(0);
        uint2 loop_bound_11 = uint2(4294967295u, 4294967295u);
        bool loop_init_11 = true;
        while(true) {
            if (all(loop_bound_11 == uint2(0u, 0u))) { break; }
            loop_bound_11 -= uint2(loop_bound_11.y == 0u, 1u);
            if (!loop_init_11) {
                int _e301 = iteration;
                iteration = asint(asuint(_e301) + asuint(int(1)));
            }
            loop_init_11 = false;
            int _e271 = iteration;
            if ((_e271 < int(3))) {
            } else {
                break;
            }
            reset[0] = value;
            local_9 = 1u;
            uint2 loop_bound_12 = uint2(4294967295u, 4294967295u);
            bool loop_init_12 = true;
            while(true) {
                if (all(loop_bound_12 == uint2(0u, 0u))) { break; }
                loop_bound_12 -= uint2(loop_bound_12.y == 0u, 1u);
                if (!loop_init_12) {
                    uint _e283 = local_9;
                    local_9 = (_e283 + 1u);
                }
                loop_init_12 = false;
                uint _e278 = local_9;
                if ((_e278 >= 3u)) {
                    break;
                }
                reset[min(uint(_e278), 2u)] = ZeroValueint();
            }
            int _e290 = reset[int(1)];
            int _e291 = reset[int(2)];
            int _e293 = reset_sum;
            reset_sum = asint(asuint(_e293) + asuint(asint(asuint(_e290) + asuint(_e291))));
            reset[int(1)] = int(9);
            reset[int(2)] = int(11);
        }
    }
    shapes[0] = Constructdim3_(uint(value), 1u, 1u);
    shapes[1] = Constructdim3_(1u, 1u, 1u);
    local_10 = 2u;
    uint2 loop_bound_13 = uint2(4294967295u, 4294967295u);
    bool loop_init_13 = true;
    while(true) {
        if (all(loop_bound_13 == uint2(0u, 0u))) { break; }
        loop_bound_13 -= uint2(loop_bound_13.y == 0u, 1u);
        if (!loop_init_13) {
            uint _e325 = local_10;
            local_10 = (_e325 + 1u);
        }
        loop_init_13 = false;
        uint _e317 = local_10;
        if ((_e317 >= 3u)) {
            break;
        }
        shapes[min(uint(_e317), 2u)] = Constructdim3_(1u, 1u, 1u);
    }
    source.first = value;
    source.second = asint(asuint(value) + asuint(int(9)));
    Pair_cuda_record_0_ _e335 = source;
    copies[0] = _e335;
    copies[1].first = value;
    copies[1].second = asint(asuint(value) + asuint(int(9)));
    source.first = asint(asuint(value) + asuint(int(100)));
    matrix_[0][0] = uint(value);
    matrix_[0][1] = uint(naga_neg(int(1)));
    local_11 = 1u;
    uint2 loop_bound_14 = uint2(4294967295u, 4294967295u);
    bool loop_init_14 = true;
    while(true) {
        if (all(loop_bound_14 == uint2(0u, 0u))) { break; }
        loop_bound_14 -= uint2(loop_bound_14.y == 0u, 1u);
        if (!loop_init_14) {
            uint _e368 = local_11;
            local_11 = (_e368 + 1u);
        }
        loop_init_14 = false;
        uint _e354 = local_11;
        if ((_e354 >= 2u)) {
            break;
        }
        local_12 = 0u;
        uint2 loop_bound_15 = uint2(4294967295u, 4294967295u);
        bool loop_init_15 = true;
        while(true) {
            if (all(loop_bound_15 == uint2(0u, 0u))) { break; }
            loop_bound_15 -= uint2(loop_bound_15.y == 0u, 1u);
            if (!loop_init_15) {
                uint _e365 = local_12;
                local_12 = (_e365 + 1u);
            }
            loop_init_15 = false;
            uint _e360 = local_12;
            if ((_e360 >= 2u)) {
                break;
            }
            matrix_[min(uint(_e354), 1u)][min(uint(_e360), 1u)] = ZeroValueuint();
        }
    }
    grouped[0] = asint(asuint(value) + asuint(int(11)));
    grouped[1] = asint(asuint(value) + asuint(int(12)));
    uint base = (index * 64u);
    int _e382 = fixed[int(0)];
    uint _e385[2] = observations;
    local_17 = _e385;
    uint _e388 = local_17[1];
    local_17[1] = (_e388 + base);
    uint _e392 = local_17[0];
    local_18 = uint(_e392);
    uint _e396 = local_17[1];
    observations_1.Store(uint(_e396)*4, asuint(uint(_e382)));
    int _e402 = fixed[int(1)];
    uint _e404[2] = observations;
    local_19 = _e404;
    uint _e410 = local_19[1];
    local_19[1] = (_e410 + uint((base + 1u)));
    uint _e414 = local_19[0];
    local_20 = uint(_e414);
    uint _e418 = local_19[1];
    observations_1.Store(uint(_e418)*4, asuint(uint(_e402)));
    int _e423 = fixed[int(2)];
    uint _e425[2] = observations;
    local_21 = _e425;
    uint _e431 = local_21[1];
    local_21[1] = (_e431 + uint((base + 2u)));
    uint _e435 = local_21[0];
    local_22 = uint(_e435);
    uint _e439 = local_21[1];
    observations_1.Store(uint(_e439)*4, asuint(uint(_e423)));
    int _e444 = fixed[int(3)];
    uint _e446[2] = observations;
    local_23 = _e446;
    uint _e452 = local_23[1];
    local_23[1] = (_e452 + uint((base + 3u)));
    uint _e456 = local_23[0];
    local_24 = uint(_e456);
    uint _e460 = local_23[1];
    observations_1.Store(uint(_e460)*4, asuint(uint(_e444)));
    int _e465 = inferred[int(0)];
    uint _e467[2] = observations;
    local_25 = _e467;
    uint _e473 = local_25[1];
    local_25[1] = (_e473 + uint((base + 4u)));
    uint _e477 = local_25[0];
    local_26 = uint(_e477);
    uint _e481 = local_25[1];
    observations_1.Store(uint(_e481)*4, asuint(uint(_e465)));
    int _e486 = inferred[int(1)];
    uint _e488[2] = observations;
    local_27 = _e488;
    uint _e494 = local_27[1];
    local_27[1] = (_e494 + uint((base + 5u)));
    uint _e498 = local_27[0];
    local_28 = uint(_e498);
    uint _e502 = local_27[1];
    observations_1.Store(uint(_e502)*4, asuint(uint(_e486)));
    int _e507 = inferred[int(2)];
    uint _e509[2] = observations;
    local_29 = _e509;
    uint _e515 = local_29[1];
    local_29[1] = (_e515 + uint((base + 6u)));
    uint _e519 = local_29[0];
    local_30 = uint(_e519);
    uint _e523 = local_29[1];
    observations_1.Store(uint(_e523)*4, asuint(uint(_e507)));
    int _e528 = changed[int(0)];
    uint _e530[2] = observations;
    local_31 = _e530;
    uint _e536 = local_31[1];
    local_31[1] = (_e536 + uint((base + 7u)));
    uint _e540 = local_31[0];
    local_32 = uint(_e540);
    uint _e544 = local_31[1];
    observations_1.Store(uint(_e544)*4, asuint(uint(_e528)));
    int _e549 = changed[int(1)];
    uint _e551[2] = observations;
    local_33 = _e551;
    uint _e557 = local_33[1];
    local_33[1] = (_e557 + uint((base + 8u)));
    uint _e561 = local_33[0];
    local_34 = uint(_e561);
    uint _e565 = local_33[1];
    observations_1.Store(uint(_e565)*4, asuint(uint(_e549)));
    int _e570 = changed[int(2)];
    uint _e572[2] = observations;
    local_35 = _e572;
    uint _e578 = local_35[1];
    local_35[1] = (_e578 + uint((base + 9u)));
    uint _e582 = local_35[0];
    local_36 = uint(_e582);
    uint _e586 = local_35[1];
    observations_1.Store(uint(_e586)*4, asuint(uint(_e570)));
    int _e591 = comma[int(0)];
    uint _e593[2] = observations;
    local_37 = _e593;
    uint _e599 = local_37[1];
    local_37[1] = (_e599 + uint((base + 10u)));
    uint _e603 = local_37[0];
    local_38 = uint(_e603);
    uint _e607 = local_37[1];
    observations_1.Store(uint(_e607)*4, asuint(uint(_e591)));
    int _e612 = comma[int(1)];
    uint _e614[2] = observations;
    local_39 = _e614;
    uint _e620 = local_39[1];
    local_39[1] = (_e620 + uint((base + 11u)));
    uint _e624 = local_39[0];
    local_40 = uint(_e624);
    uint _e628 = local_39[1];
    observations_1.Store(uint(_e628)*4, asuint(uint(_e612)));
    int _e633 = comma[int(2)];
    uint _e635[2] = observations;
    local_41 = _e635;
    uint _e641 = local_41[1];
    local_41[1] = (_e641 + uint((base + 12u)));
    uint _e645 = local_41[0];
    local_42 = uint(_e645);
    uint _e649 = local_41[1];
    observations_1.Store(uint(_e649)*4, asuint(uint(_e633)));
    int _e654 = ordered[int(0)];
    uint _e656[2] = observations;
    local_43 = _e656;
    uint _e662 = local_43[1];
    local_43[1] = (_e662 + uint((base + 13u)));
    uint _e666 = local_43[0];
    local_44 = uint(_e666);
    uint _e670 = local_43[1];
    observations_1.Store(uint(_e670)*4, asuint(uint(_e654)));
    int _e675 = ordered[int(1)];
    uint _e677[2] = observations;
    local_45 = _e677;
    uint _e683 = local_45[1];
    local_45[1] = (_e683 + uint((base + 14u)));
    uint _e687 = local_45[0];
    local_46 = uint(_e687);
    uint _e691 = local_45[1];
    observations_1.Store(uint(_e691)*4, asuint(uint(_e675)));
    int _e696 = ordered[int(2)];
    uint _e698[2] = observations;
    local_47 = _e698;
    uint _e704 = local_47[1];
    local_47[1] = (_e704 + uint((base + 15u)));
    uint _e708 = local_47[0];
    local_48 = uint(_e708);
    uint _e712 = local_47[1];
    observations_1.Store(uint(_e712)*4, asuint(uint(_e696)));
    int _e715 = counter;
    uint _e717[2] = observations;
    local_49 = _e717;
    uint _e723 = local_49[1];
    local_49[1] = (_e723 + uint((base + 16u)));
    uint _e727 = local_49[0];
    local_50 = uint(_e727);
    uint _e731 = local_49[1];
    observations_1.Store(uint(_e731)*4, asuint(uint(_e715)));
    int16_t _e736 = signed_values[int(0)];
    uint _e738[2] = observations;
    local_51 = _e738;
    uint _e744 = local_51[1];
    local_51[1] = (_e744 + uint((base + 17u)));
    uint _e748 = local_51[0];
    local_52 = uint(_e748);
    uint _e752 = local_51[1];
    observations_1.Store(uint(_e752)*4, asuint(uint(_e736)));
    int16_t _e757 = signed_values[int(1)];
    uint _e759[2] = observations;
    local_53 = _e759;
    uint _e765 = local_53[1];
    local_53[1] = (_e765 + uint((base + 18u)));
    uint _e769 = local_53[0];
    local_54 = uint(_e769);
    uint _e773 = local_53[1];
    observations_1.Store(uint(_e773)*4, asuint(uint(_e757)));
    int16_t _e778 = signed_values[int(2)];
    uint _e780[2] = observations;
    local_55 = _e780;
    uint _e786 = local_55[1];
    local_55[1] = (_e786 + uint((base + 19u)));
    uint _e790 = local_55[0];
    local_56 = uint(_e790);
    uint _e794 = local_55[1];
    observations_1.Store(uint(_e794)*4, asuint(uint(_e778)));
    uint16_t _e799 = unsigned_values[int(0)];
    uint _e801[2] = observations;
    local_57 = _e801;
    uint _e807 = local_57[1];
    local_57[1] = (_e807 + uint((base + 20u)));
    uint _e811 = local_57[0];
    local_58 = uint(_e811);
    uint _e815 = local_57[1];
    observations_1.Store(uint(_e815)*4, asuint(uint(_e799)));
    uint16_t _e820 = unsigned_values[int(1)];
    uint _e822[2] = observations;
    local_59 = _e822;
    uint _e828 = local_59[1];
    local_59[1] = (_e828 + uint((base + 21u)));
    uint _e832 = local_59[0];
    local_60 = uint(_e832);
    uint _e836 = local_59[1];
    observations_1.Store(uint(_e836)*4, asuint(uint(_e820)));
    uint16_t _e841 = unsigned_values[int(2)];
    uint _e843[2] = observations;
    local_61 = _e843;
    uint _e849 = local_61[1];
    local_61[1] = (_e849 + uint((base + 22u)));
    uint _e853 = local_61[0];
    local_62 = uint(_e853);
    uint _e857 = local_61[1];
    observations_1.Store(uint(_e857)*4, asuint(uint(_e841)));
    float _e862 = samples[int(0)];
    uint _e864[2] = observations;
    local_63 = _e864;
    uint _e870 = local_63[1];
    local_63[1] = (_e870 + uint((base + 23u)));
    uint _e874 = local_63[0];
    local_64 = uint(_e874);
    uint _e878 = local_63[1];
    observations_1.Store(uint(_e878)*4, asuint(asuint(_e862)));
    float _e883 = samples[int(1)];
    uint _e885[2] = observations;
    local_65 = _e885;
    uint _e891 = local_65[1];
    local_65[1] = (_e891 + uint((base + 24u)));
    uint _e895 = local_65[0];
    local_66 = uint(_e895);
    uint _e899 = local_65[1];
    observations_1.Store(uint(_e899)*4, asuint(asuint(_e883)));
    float _e904 = samples[int(2)];
    uint _e906[2] = observations;
    local_67 = _e906;
    uint _e912 = local_67[1];
    local_67[1] = (_e912 + uint((base + 25u)));
    uint _e916 = local_67[0];
    local_68 = uint(_e916);
    uint _e920 = local_67[1];
    observations_1.Store(uint(_e920)*4, asuint(asuint(_e904)));
    bool _e925 = flags[int(0)];
    uint _e927[2] = observations;
    local_69 = _e927;
    uint _e933 = local_69[1];
    local_69[1] = (_e933 + uint((base + 26u)));
    uint _e937 = local_69[0];
    local_70 = uint(_e937);
    uint _e941 = local_69[1];
    observations_1.Store(uint(_e941)*4, asuint(uint(_e925)));
    bool _e946 = flags[int(1)];
    uint _e948[2] = observations;
    local_71 = _e948;
    uint _e954 = local_71[1];
    local_71[1] = (_e954 + uint((base + 27u)));
    uint _e958 = local_71[0];
    local_72 = uint(_e958);
    uint _e962 = local_71[1];
    observations_1.Store(uint(_e962)*4, asuint(uint(_e946)));
    bool _e967 = flags[int(2)];
    uint _e969[2] = observations;
    local_73 = _e969;
    uint _e975 = local_73[1];
    local_73[1] = (_e975 + uint((base + 28u)));
    uint _e979 = local_73[0];
    local_74 = uint(_e979);
    uint _e983 = local_73[1];
    observations_1.Store(uint(_e983)*4, asuint(uint(_e967)));
    int _e988 = const_values[int(0)];
    uint _e990[2] = observations;
    local_75 = _e990;
    uint _e996 = local_75[1];
    local_75[1] = (_e996 + uint((base + 29u)));
    uint _e1000 = local_75[0];
    local_76 = uint(_e1000);
    uint _e1004 = local_75[1];
    observations_1.Store(uint(_e1004)*4, asuint(uint(_e988)));
    int _e1009 = const_values[int(1)];
    uint _e1011[2] = observations;
    local_77 = _e1011;
    uint _e1017 = local_77[1];
    local_77[1] = (_e1017 + uint((base + 30u)));
    uint _e1021 = local_77[0];
    local_78 = uint(_e1021);
    uint _e1025 = local_77[1];
    observations_1.Store(uint(_e1025)*4, asuint(uint(_e1009)));
    int _e1030 = const_values[int(2)];
    uint _e1032[2] = observations;
    local_79 = _e1032;
    uint _e1038 = local_79[1];
    local_79[1] = (_e1038 + uint((base + 31u)));
    uint _e1042 = local_79[0];
    local_80 = uint(_e1042);
    uint _e1046 = local_79[1];
    observations_1.Store(uint(_e1046)*4, asuint(uint(_e1030)));
    int _e1052 = vectors[int(0)].x;
    uint _e1054[2] = observations;
    local_81 = _e1054;
    uint _e1060 = local_81[1];
    local_81[1] = (_e1060 + uint((base + 32u)));
    uint _e1064 = local_81[0];
    local_82 = uint(_e1064);
    uint _e1068 = local_81[1];
    observations_1.Store(uint(_e1068)*4, asuint(uint(_e1052)));
    int _e1074 = vectors[int(0)].y;
    uint _e1076[2] = observations;
    local_83 = _e1076;
    uint _e1082 = local_83[1];
    local_83[1] = (_e1082 + uint((base + 33u)));
    uint _e1086 = local_83[0];
    local_84 = uint(_e1086);
    uint _e1090 = local_83[1];
    observations_1.Store(uint(_e1090)*4, asuint(uint(_e1074)));
    int _e1096 = vectors[int(1)].x;
    uint _e1098[2] = observations;
    local_85 = _e1098;
    uint _e1104 = local_85[1];
    local_85[1] = (_e1104 + uint((base + 34u)));
    uint _e1108 = local_85[0];
    local_86 = uint(_e1108);
    uint _e1112 = local_85[1];
    observations_1.Store(uint(_e1112)*4, asuint(uint(_e1096)));
    int _e1118 = vectors[int(1)].y;
    uint _e1120[2] = observations;
    local_87 = _e1120;
    uint _e1126 = local_87[1];
    local_87[1] = (_e1126 + uint((base + 35u)));
    uint _e1130 = local_87[0];
    local_88 = uint(_e1130);
    uint _e1134 = local_87[1];
    observations_1.Store(uint(_e1134)*4, asuint(uint(_e1118)));
    int _e1140 = vectors[int(2)].x;
    uint _e1142[2] = observations;
    local_89 = _e1142;
    uint _e1148 = local_89[1];
    local_89[1] = (_e1148 + uint((base + 36u)));
    uint _e1152 = local_89[0];
    local_90 = uint(_e1152);
    uint _e1156 = local_89[1];
    observations_1.Store(uint(_e1156)*4, asuint(uint(_e1140)));
    int _e1162 = vectors[int(2)].y;
    uint _e1164[2] = observations;
    local_91 = _e1164;
    uint _e1170 = local_91[1];
    local_91[1] = (_e1170 + uint((base + 37u)));
    uint _e1174 = local_91[0];
    local_92 = uint(_e1174);
    uint _e1178 = local_91[1];
    observations_1.Store(uint(_e1178)*4, asuint(uint(_e1162)));
    int _e1184 = self[int(0)].first;
    uint _e1186[2] = observations;
    local_93 = _e1186;
    uint _e1192 = local_93[1];
    local_93[1] = (_e1192 + uint((base + 38u)));
    uint _e1196 = local_93[0];
    local_94 = uint(_e1196);
    uint _e1200 = local_93[1];
    observations_1.Store(uint(_e1200)*4, asuint(uint(_e1184)));
    int _e1206 = self[int(0)].second;
    uint _e1208[2] = observations;
    local_95 = _e1208;
    uint _e1214 = local_95[1];
    local_95[1] = (_e1214 + uint((base + 39u)));
    uint _e1218 = local_95[0];
    local_96 = uint(_e1218);
    uint _e1222 = local_95[1];
    observations_1.Store(uint(_e1222)*4, asuint(uint(_e1206)));
    int _e1228 = self[int(1)].first;
    uint _e1230[2] = observations;
    local_97 = _e1230;
    uint _e1236 = local_97[1];
    local_97[1] = (_e1236 + uint((base + 40u)));
    uint _e1240 = local_97[0];
    local_98 = uint(_e1240);
    uint _e1244 = local_97[1];
    observations_1.Store(uint(_e1244)*4, asuint(uint(_e1228)));
    int _e1250 = self[int(1)].second;
    uint _e1252[2] = observations;
    local_99 = _e1252;
    uint _e1258 = local_99[1];
    local_99[1] = (_e1258 + uint((base + 41u)));
    uint _e1262 = local_99[0];
    local_100 = uint(_e1262);
    uint _e1266 = local_99[1];
    observations_1.Store(uint(_e1266)*4, asuint(uint(_e1250)));
    int _e1271 = next_values[int(0)];
    uint _e1273[2] = observations;
    local_101 = _e1273;
    uint _e1279 = local_101[1];
    local_101[1] = (_e1279 + uint((base + 42u)));
    uint _e1283 = local_101[0];
    local_102 = uint(_e1283);
    uint _e1287 = local_101[1];
    observations_1.Store(uint(_e1287)*4, asuint(uint(_e1271)));
    int _e1292 = next_values[int(1)];
    uint _e1294[2] = observations;
    local_103 = _e1294;
    uint _e1300 = local_103[1];
    local_103[1] = (_e1300 + uint((base + 43u)));
    uint _e1304 = local_103[0];
    local_104 = uint(_e1304);
    uint _e1308 = local_103[1];
    observations_1.Store(uint(_e1308)*4, asuint(uint(_e1292)));
    uint _e1312[2] = observations;
    local_105 = _e1312;
    uint _e1318 = local_105[1];
    local_105[1] = (_e1318 + uint((base + 44u)));
    uint _e1322 = local_105[0];
    local_106 = uint(_e1322);
    uint _e1326 = local_105[1];
    observations_1.Store(uint(_e1326)*4, asuint(uint(scalar)));
    int _e1329 = reset_sum;
    uint _e1331[2] = observations;
    local_107 = _e1331;
    uint _e1337 = local_107[1];
    local_107[1] = (_e1337 + uint((base + 45u)));
    uint _e1341 = local_107[0];
    local_108 = uint(_e1341);
    uint _e1345 = local_107[1];
    observations_1.Store(uint(_e1345)*4, asuint(uint(_e1329)));
    uint _e1351 = shapes[int(0)].x;
    uint _e1352[2] = observations;
    local_109 = _e1352;
    uint _e1358 = local_109[1];
    local_109[1] = (_e1358 + uint((base + 46u)));
    uint _e1362 = local_109[0];
    local_110 = uint(_e1362);
    uint _e1366 = local_109[1];
    observations_1.Store(uint(_e1366)*4, asuint(_e1351));
    uint _e1372 = shapes[int(0)].y;
    uint _e1373[2] = observations;
    local_111 = _e1373;
    uint _e1379 = local_111[1];
    local_111[1] = (_e1379 + uint((base + 47u)));
    uint _e1383 = local_111[0];
    local_112 = uint(_e1383);
    uint _e1387 = local_111[1];
    observations_1.Store(uint(_e1387)*4, asuint(_e1372));
    uint _e1393 = shapes[int(0)].z;
    uint _e1394[2] = observations;
    local_113 = _e1394;
    uint _e1400 = local_113[1];
    local_113[1] = (_e1400 + uint((base + 48u)));
    uint _e1404 = local_113[0];
    local_114 = uint(_e1404);
    uint _e1408 = local_113[1];
    observations_1.Store(uint(_e1408)*4, asuint(_e1393));
    uint _e1414 = shapes[int(2)].x;
    uint _e1415[2] = observations;
    local_115 = _e1415;
    uint _e1421 = local_115[1];
    local_115[1] = (_e1421 + uint((base + 49u)));
    uint _e1425 = local_115[0];
    local_116 = uint(_e1425);
    uint _e1429 = local_115[1];
    observations_1.Store(uint(_e1429)*4, asuint(_e1414));
    uint _e1435 = shapes[int(2)].y;
    uint _e1436[2] = observations;
    local_117 = _e1436;
    uint _e1442 = local_117[1];
    local_117[1] = (_e1442 + uint((base + 50u)));
    uint _e1446 = local_117[0];
    local_118 = uint(_e1446);
    uint _e1450 = local_117[1];
    observations_1.Store(uint(_e1450)*4, asuint(_e1435));
    uint _e1456 = shapes[int(2)].z;
    uint _e1457[2] = observations;
    local_119 = _e1457;
    uint _e1463 = local_119[1];
    local_119[1] = (_e1463 + uint((base + 51u)));
    uint _e1467 = local_119[0];
    local_120 = uint(_e1467);
    uint _e1471 = local_119[1];
    observations_1.Store(uint(_e1471)*4, asuint(_e1456));
    const int _e1474 = sum_values(value);
    uint _e1476[2] = observations;
    local_121 = _e1476;
    uint _e1482 = local_121[1];
    local_121[1] = (_e1482 + uint((base + 52u)));
    uint _e1486 = local_121[0];
    local_122 = uint(_e1486);
    uint _e1490 = local_121[1];
    observations_1.Store(uint(_e1490)*4, asuint(uint(_e1474)));
    const int _e1495 = first_value_int(asint(asuint(value) + asuint(int(7))));
    uint _e1497[2] = observations;
    local_123 = _e1497;
    uint _e1503 = local_123[1];
    local_123[1] = (_e1503 + uint((base + 53u)));
    uint _e1507 = local_123[0];
    local_124 = uint(_e1507);
    uint _e1511 = local_123[1];
    observations_1.Store(uint(_e1511)*4, asuint(uint(_e1495)));
    int _e1517 = copies[int(0)].first;
    uint _e1519[2] = observations;
    local_125 = _e1519;
    uint _e1525 = local_125[1];
    local_125[1] = (_e1525 + uint((base + 54u)));
    uint _e1529 = local_125[0];
    local_126 = uint(_e1529);
    uint _e1533 = local_125[1];
    observations_1.Store(uint(_e1533)*4, asuint(uint(_e1517)));
    int _e1539 = copies[int(1)].second;
    uint _e1541[2] = observations;
    local_127 = _e1541;
    uint _e1547 = local_127[1];
    local_127[1] = (_e1547 + uint((base + 55u)));
    uint _e1551 = local_127[0];
    local_128 = uint(_e1551);
    uint _e1555 = local_127[1];
    observations_1.Store(uint(_e1555)*4, asuint(uint(_e1539)));
    int _e1559 = source.first;
    uint _e1561[2] = observations;
    local_129 = _e1561;
    uint _e1567 = local_129[1];
    local_129[1] = (_e1567 + uint((base + 56u)));
    uint _e1571 = local_129[0];
    local_130 = uint(_e1571);
    uint _e1575 = local_129[1];
    observations_1.Store(uint(_e1575)*4, asuint(uint(_e1559)));
    uint _e1582 = matrix_[int(0)][int(0)];
    uint _e1583[2] = observations;
    local_131 = _e1583;
    uint _e1589 = local_131[1];
    local_131[1] = (_e1589 + uint((base + 57u)));
    uint _e1593 = local_131[0];
    local_132 = uint(_e1593);
    uint _e1597 = local_131[1];
    observations_1.Store(uint(_e1597)*4, asuint(_e1582));
    uint _e1604 = matrix_[int(0)][int(1)];
    uint _e1605[2] = observations;
    local_133 = _e1605;
    uint _e1611 = local_133[1];
    local_133[1] = (_e1611 + uint((base + 58u)));
    uint _e1615 = local_133[0];
    local_134 = uint(_e1615);
    uint _e1619 = local_133[1];
    observations_1.Store(uint(_e1619)*4, asuint(_e1604));
    uint _e1626 = matrix_[int(1)][int(0)];
    uint _e1627[2] = observations;
    local_135 = _e1627;
    uint _e1633 = local_135[1];
    local_135[1] = (_e1633 + uint((base + 59u)));
    uint _e1637 = local_135[0];
    local_136 = uint(_e1637);
    uint _e1641 = local_135[1];
    observations_1.Store(uint(_e1641)*4, asuint(_e1626));
    uint _e1648 = matrix_[int(1)][int(1)];
    uint _e1649[2] = observations;
    local_137 = _e1649;
    uint _e1655 = local_137[1];
    local_137[1] = (_e1655 + uint((base + 60u)));
    uint _e1659 = local_137[0];
    local_138 = uint(_e1659);
    uint _e1663 = local_137[1];
    observations_1.Store(uint(_e1663)*4, asuint(_e1648));
    int _e1668 = grouped[int(0)];
    uint _e1670[2] = observations;
    local_139 = _e1670;
    uint _e1676 = local_139[1];
    local_139[1] = (_e1676 + uint((base + 61u)));
    uint _e1680 = local_139[0];
    local_140 = uint(_e1680);
    uint _e1684 = local_139[1];
    observations_1.Store(uint(_e1684)*4, asuint(uint(_e1668)));
    int _e1689 = grouped[int(1)];
    uint _e1691[2] = observations;
    local_141 = _e1691;
    uint _e1697 = local_141[1];
    local_141[1] = (_e1697 + uint((base + 62u)));
    uint _e1701 = local_141[0];
    local_142 = uint(_e1701);
    uint _e1705 = local_141[1];
    observations_1.Store(uint(_e1705)*4, asuint(uint(_e1689)));
    local_13 = ZeroValueuint();
    local_14 = ZeroValueint();
    values = ZeroValuearray2_uint_();
    values[0] = 4u;
    values[1] = 0u;
    uint _e1719[2] = values;
    local_13 = uint(int(1));
    local_143 = _e1719;
    uint _e1724 = local_13;
    uint _e1726 = local_143[1];
    local_143[1] = (_e1726 + _e1724);
    uint _e1730 = local_143[0];
    local_144 = uint(_e1730);
    uint _e1734 = local_143[1];
    int _e1737 = grouped[min(uint(uint(_e1734)), 1u)];
    local_14 = _e1737;
    int _e1739 = local_14;
    uint _e1741[2] = observations;
    local_145 = _e1741;
    uint _e1747 = local_145[1];
    local_145[1] = (_e1747 + uint((base + 63u)));
    uint _e1751 = local_145[0];
    local_146 = uint(_e1751);
    uint _e1755 = local_145[1];
    observations_1.Store(uint(_e1755)*4, asuint(uint(_e1739)));
}
