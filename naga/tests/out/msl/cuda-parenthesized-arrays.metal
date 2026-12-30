// language: metal2.4
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

struct Pair_cuda_record_0_ {
    int first;
    int second;
};
struct type_1 {
    int inner[3];
};
typedef int type_3[1];
typedef uint type_4[1];
struct type_5 {
    uint value;
    char _pad1[12];
};
struct type_7 {
    int inner[4];
};
struct type_9 {
    short inner[3];
};
struct type_11 {
    ushort inner[3];
};
struct type_13 {
    float inner[3];
};
struct type_15 {
    bool inner[3];
};
struct type_17 {
    metal::int2 inner[3];
};
struct type_18 {
    Pair_cuda_record_0_ inner[2];
};
struct type_19 {
    int inner[2];
};
struct dim3_ {
    uint x;
    uint y;
    uint z;
};
struct type_20 {
    dim3_ inner[3];
};
struct type_21 {
    uint inner[2];
};
struct type_22 {
    type_21 inner[2];
};

int sum_values(
    int seed
) {
    type_1 values_1 = {};
    uint local_147 = {};
    values_1.inner[0] = seed;
    values_1.inner[1] = as_type<int>(as_type<uint>(seed) + as_type<uint>(1));
    local_147 = 2u;
    uint2 loop_bound = uint2(4294967295u);
    bool loop_init = true;
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        if (!loop_init) {
            uint _e13 = local_147;
            local_147 = _e13 + 1u;
        }
        loop_init = false;
        uint _e8 = local_147;
        if (_e8 >= 3u) {
            break;
        }
        values_1.inner[_e8] = int {};
    }
    int _e20 = values_1.inner[0];
    int _e21 = values_1.inner[1];
    int _e25 = values_1.inner[2];
    return as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e20) + as_type<uint>(_e21))) + as_type<uint>(_e25));
}

int first_value_int(
    int seed_1
) {
    type_19 values_2 = {};
    uint local_148 = {};
    values_2.inner[0] = seed_1;
    local_148 = 1u;
    uint2 loop_bound_1 = uint2(4294967295u);
    bool loop_init_1 = true;
    while(true) {
        if (metal::all(loop_bound_1 == uint2(0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        if (!loop_init_1) {
            uint _e10 = local_148;
            local_148 = _e10 + 1u;
        }
        loop_init_1 = false;
        uint _e5 = local_148;
        if (_e5 >= 2u) {
            break;
        }
        values_2.inner[_e5] = int {};
    }
    int _e15 = values_2.inner[0];
    return _e15;
}
int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}


struct parenthesized_arraysInput {
};
[[max_total_threads_per_threadgroup(4)]] kernel void parenthesized_arrays(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_3 const& input_1 [[buffer(0)]]
, device type_4& observations_1 [[buffer(1)]]
, constant type_5& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_21 input = {};
    type_21 observations = {};
    type_7 fixed = {};
    uint local = {};
    type_1 inferred = {};
    type_1 changed = {};
    type_1 comma = {};
    uint local_1 = {};
    int counter = {};
    type_1 ordered = {};
    type_9 signed_values = {};
    uint local_2 = {};
    type_11 unsigned_values = {};
    uint local_3 = {};
    type_13 samples = {};
    uint local_4 = {};
    type_15 flags = {};
    uint local_5 = {};
    type_1 const_values = {};
    uint local_6 = {};
    type_17 vectors = {};
    uint local_7 = {};
    type_18 self = {};
    type_19 first = {};
    uint local_8 = {};
    type_19 next_values = {};
    int reset_sum = {};
    int iteration = {};
    type_1 reset = {};
    uint local_9 = {};
    type_20 shapes = {};
    uint local_10 = {};
    Pair_cuda_record_0_ source = {};
    type_18 copies = {};
    type_22 matrix_ = {};
    uint local_11 = {};
    uint local_12 = {};
    type_19 grouped = {};
    type_21 values = {};
    uint local_13 = {};
    int local_14 = {};
    type_21 local_15 = {};
    uint local_16 = {};
    type_21 local_17 = {};
    uint local_18 = {};
    type_21 local_19 = {};
    uint local_20 = {};
    type_21 local_21 = {};
    uint local_22 = {};
    type_21 local_23 = {};
    uint local_24 = {};
    type_21 local_25 = {};
    uint local_26 = {};
    type_21 local_27 = {};
    uint local_28 = {};
    type_21 local_29 = {};
    uint local_30 = {};
    type_21 local_31 = {};
    uint local_32 = {};
    type_21 local_33 = {};
    uint local_34 = {};
    type_21 local_35 = {};
    uint local_36 = {};
    type_21 local_37 = {};
    uint local_38 = {};
    type_21 local_39 = {};
    uint local_40 = {};
    type_21 local_41 = {};
    uint local_42 = {};
    type_21 local_43 = {};
    uint local_44 = {};
    type_21 local_45 = {};
    uint local_46 = {};
    type_21 local_47 = {};
    uint local_48 = {};
    type_21 local_49 = {};
    uint local_50 = {};
    type_21 local_51 = {};
    uint local_52 = {};
    type_21 local_53 = {};
    uint local_54 = {};
    type_21 local_55 = {};
    uint local_56 = {};
    type_21 local_57 = {};
    uint local_58 = {};
    type_21 local_59 = {};
    uint local_60 = {};
    type_21 local_61 = {};
    uint local_62 = {};
    type_21 local_63 = {};
    uint local_64 = {};
    type_21 local_65 = {};
    uint local_66 = {};
    type_21 local_67 = {};
    uint local_68 = {};
    type_21 local_69 = {};
    uint local_70 = {};
    type_21 local_71 = {};
    uint local_72 = {};
    type_21 local_73 = {};
    uint local_74 = {};
    type_21 local_75 = {};
    uint local_76 = {};
    type_21 local_77 = {};
    uint local_78 = {};
    type_21 local_79 = {};
    uint local_80 = {};
    type_21 local_81 = {};
    uint local_82 = {};
    type_21 local_83 = {};
    uint local_84 = {};
    type_21 local_85 = {};
    uint local_86 = {};
    type_21 local_87 = {};
    uint local_88 = {};
    type_21 local_89 = {};
    uint local_90 = {};
    type_21 local_91 = {};
    uint local_92 = {};
    type_21 local_93 = {};
    uint local_94 = {};
    type_21 local_95 = {};
    uint local_96 = {};
    type_21 local_97 = {};
    uint local_98 = {};
    type_21 local_99 = {};
    uint local_100 = {};
    type_21 local_101 = {};
    uint local_102 = {};
    type_21 local_103 = {};
    uint local_104 = {};
    type_21 local_105 = {};
    uint local_106 = {};
    type_21 local_107 = {};
    uint local_108 = {};
    type_21 local_109 = {};
    uint local_110 = {};
    type_21 local_111 = {};
    uint local_112 = {};
    type_21 local_113 = {};
    uint local_114 = {};
    type_21 local_115 = {};
    uint local_116 = {};
    type_21 local_117 = {};
    uint local_118 = {};
    type_21 local_119 = {};
    uint local_120 = {};
    type_21 local_121 = {};
    uint local_122 = {};
    type_21 local_123 = {};
    uint local_124 = {};
    type_21 local_125 = {};
    uint local_126 = {};
    type_21 local_127 = {};
    uint local_128 = {};
    type_21 local_129 = {};
    uint local_130 = {};
    type_21 local_131 = {};
    uint local_132 = {};
    type_21 local_133 = {};
    uint local_134 = {};
    type_21 local_135 = {};
    uint local_136 = {};
    type_21 local_137 = {};
    uint local_138 = {};
    type_21 local_139 = {};
    uint local_140 = {};
    type_21 local_141 = {};
    uint local_142 = {};
    type_21 local_143 = {};
    uint local_144 = {};
    type_21 local_145 = {};
    uint local_146 = {};
    input = type_21 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    observations = type_21 {};
    observations.inner[0] = 3u;
    observations.inner[1] = 0u;
    uint count_1 = count.value;
    uint index = (blockIdx.x * 4u) + threadIdx.x;
    if (index >= count_1) {
        return;
    }
    type_21 _e24 = input;
    local_15 = _e24;
    uint _e27 = local_15.inner[1];
    local_15.inner[1] = _e27 + index;
    uint _e31 = local_15.inner[0];
    local_16 = static_cast<uint>(_e31);
    uint _e35 = local_15.inner[1];
    int _e39 = input_1[static_cast<uint>(_e35)];
    int value = _e39 & 255;
    fixed.inner[0] = value;
    fixed.inner[1] = as_type<int>(as_type<uint>(value) + as_type<uint>(1));
    local = 2u;
    uint2 loop_bound_2 = uint2(4294967295u);
    bool loop_init_2 = true;
    while(true) {
        if (metal::all(loop_bound_2 == uint2(0u))) { break; }
        loop_bound_2 -= uint2(loop_bound_2.y == 0u, 1u);
        if (!loop_init_2) {
            uint _e54 = local;
            local = _e54 + 1u;
        }
        loop_init_2 = false;
        uint _e49 = local;
        if (_e49 >= 4u) {
            break;
        }
        fixed.inner[_e49] = int {};
    }
    inferred.inner[0] = value;
    inferred.inner[1] = as_type<int>(as_type<uint>(value) + as_type<uint>(2));
    inferred.inner[2] = as_type<int>(as_type<uint>(value) + as_type<uint>(4));
    changed.inner[0] = value;
    int _e70 = changed.inner[0];
    changed.inner[0] = as_type<int>(as_type<uint>(_e70) + as_type<uint>(1));
    int _e73 = changed.inner[0];
    changed.inner[1] = _e73;
    int _e77 = changed.inner[0];
    changed.inner[2] = _e77;
    comma.inner[0] = as_type<int>(as_type<uint>(value) + as_type<uint>(1));
    comma.inner[1] = as_type<int>(as_type<uint>(value) + as_type<uint>(3));
    local_1 = 2u;
    uint2 loop_bound_3 = uint2(4294967295u);
    bool loop_init_3 = true;
    while(true) {
        if (metal::all(loop_bound_3 == uint2(0u))) { break; }
        loop_bound_3 -= uint2(loop_bound_3.y == 0u, 1u);
        if (!loop_init_3) {
            uint _e92 = local_1;
            local_1 = _e92 + 1u;
        }
        loop_init_3 = false;
        uint _e87 = local_1;
        if (_e87 >= 3u) {
            break;
        }
        comma.inner[_e87] = int {};
    }
    counter = value;
    int _e98 = counter;
    counter = as_type<int>(as_type<uint>(_e98) + as_type<uint>(1));
    ordered.inner[0] = _e98;
    int _e102 = counter;
    counter = as_type<int>(as_type<uint>(_e102) + as_type<uint>(1));
    ordered.inner[1] = _e102;
    int _e106 = counter;
    ordered.inner[2] = _e106;
    signed_values.inner[0] = static_cast<short>(as_type<int>(as_type<uint>(value) + as_type<uint>(32768)));
    signed_values.inner[1] = static_cast<short>(naga_neg(1));
    local_2 = 2u;
    uint2 loop_bound_4 = uint2(4294967295u);
    bool loop_init_4 = true;
    while(true) {
        if (metal::all(loop_bound_4 == uint2(0u))) { break; }
        loop_bound_4 -= uint2(loop_bound_4.y == 0u, 1u);
        if (!loop_init_4) {
            uint _e123 = local_2;
            local_2 = _e123 + 1u;
        }
        loop_init_4 = false;
        uint _e118 = local_2;
        if (_e118 >= 3u) {
            break;
        }
        signed_values.inner[_e118] = short {};
    }
    unsigned_values.inner[0] = static_cast<ushort>(as_type<int>(as_type<uint>(value) + as_type<uint>(65536)));
    unsigned_values.inner[1] = static_cast<ushort>(naga_neg(1));
    local_3 = 2u;
    uint2 loop_bound_5 = uint2(4294967295u);
    bool loop_init_5 = true;
    while(true) {
        if (metal::all(loop_bound_5 == uint2(0u))) { break; }
        loop_bound_5 -= uint2(loop_bound_5.y == 0u, 1u);
        if (!loop_init_5) {
            uint _e142 = local_3;
            local_3 = _e142 + 1u;
        }
        loop_init_5 = false;
        uint _e137 = local_3;
        if (_e137 >= 3u) {
            break;
        }
        unsigned_values.inner[_e137] = ushort {};
    }
    samples.inner[0] = static_cast<float>(value) + 0.5;
    samples.inner[1] = 3.75;
    local_4 = 2u;
    uint2 loop_bound_6 = uint2(4294967295u);
    bool loop_init_6 = true;
    while(true) {
        if (metal::all(loop_bound_6 == uint2(0u))) { break; }
        loop_bound_6 -= uint2(loop_bound_6.y == 0u, 1u);
        if (!loop_init_6) {
            uint _e159 = local_4;
            local_4 = _e159 + 1u;
        }
        loop_init_6 = false;
        uint _e154 = local_4;
        if (_e154 >= 3u) {
            break;
        }
        samples.inner[_e154] = float {};
    }
    flags.inner[0] = value != 0;
    flags.inner[1] = false;
    local_5 = 2u;
    uint2 loop_bound_7 = uint2(4294967295u);
    bool loop_init_7 = true;
    while(true) {
        if (metal::all(loop_bound_7 == uint2(0u))) { break; }
        loop_bound_7 -= uint2(loop_bound_7.y == 0u, 1u);
        if (!loop_init_7) {
            uint _e175 = local_5;
            local_5 = _e175 + 1u;
        }
        loop_init_7 = false;
        uint _e170 = local_5;
        if (_e170 >= 3u) {
            break;
        }
        flags.inner[_e170] = bool {};
    }
    const_values.inner[0] = value;
    const_values.inner[1] = as_type<int>(as_type<uint>(value) + as_type<uint>(1));
    local_6 = 2u;
    uint2 loop_bound_8 = uint2(4294967295u);
    bool loop_init_8 = true;
    while(true) {
        if (metal::all(loop_bound_8 == uint2(0u))) { break; }
        loop_bound_8 -= uint2(loop_bound_8.y == 0u, 1u);
        if (!loop_init_8) {
            uint _e190 = local_6;
            local_6 = _e190 + 1u;
        }
        loop_init_8 = false;
        uint _e185 = local_6;
        if (_e185 >= 3u) {
            break;
        }
        const_values.inner[_e185] = int {};
    }
    vectors.inner[0].x = value;
    vectors.inner[0].y = as_type<int>(as_type<uint>(value) + as_type<uint>(1));
    vectors.inner[1].x = as_type<int>(as_type<uint>(value) + as_type<uint>(2));
    vectors.inner[1].y = int {};
    local_7 = 2u;
    uint2 loop_bound_9 = uint2(4294967295u);
    bool loop_init_9 = true;
    while(true) {
        if (metal::all(loop_bound_9 == uint2(0u))) { break; }
        loop_bound_9 -= uint2(loop_bound_9.y == 0u, 1u);
        if (!loop_init_9) {
            uint _e212 = local_7;
            local_7 = _e212 + 1u;
        }
        loop_init_9 = false;
        uint _e207 = local_7;
        if (_e207 >= 3u) {
            break;
        }
        vectors.inner[_e207] = metal::int2 {};
    }
    self.inner[0].first = value;
    int _e222 = self.inner[0].first;
    self.inner[0].second = as_type<int>(as_type<uint>(_e222) + as_type<uint>(1));
    int _e229 = self.inner[0].second;
    self.inner[1].first = as_type<int>(as_type<uint>(_e229) + as_type<uint>(1));
    self.inner[1].second = int {};
    first.inner[0] = value;
    local_8 = 1u;
    uint2 loop_bound_10 = uint2(4294967295u);
    bool loop_init_10 = true;
    while(true) {
        if (metal::all(loop_bound_10 == uint2(0u))) { break; }
        loop_bound_10 -= uint2(loop_bound_10.y == 0u, 1u);
        if (!loop_init_10) {
            uint _e244 = local_8;
            local_8 = _e244 + 1u;
        }
        loop_init_10 = false;
        uint _e239 = local_8;
        if (_e239 >= 2u) {
            break;
        }
        first.inner[_e239] = int {};
    }
    int _e251 = first.inner[0];
    next_values.inner[0] = as_type<int>(as_type<uint>(_e251) + as_type<uint>(1));
    int _e257 = first.inner[1];
    next_values.inner[1] = as_type<int>(as_type<uint>(_e257) + as_type<uint>(2));
    int _e264 = next_values.inner[0];
    int _e265 = next_values.inner[1];
    int scalar = as_type<int>(as_type<uint>(_e264) + as_type<uint>(_e265));
    reset_sum = 0;
    {
        iteration = 0;
        uint2 loop_bound_11 = uint2(4294967295u);
        bool loop_init_11 = true;
        while(true) {
            if (metal::all(loop_bound_11 == uint2(0u))) { break; }
            loop_bound_11 -= uint2(loop_bound_11.y == 0u, 1u);
            if (!loop_init_11) {
                int _e301 = iteration;
                iteration = as_type<int>(as_type<uint>(_e301) + as_type<uint>(1));
            }
            loop_init_11 = false;
            int _e271 = iteration;
            if (_e271 < 3) {
            } else {
                break;
            }
            reset.inner[0] = value;
            local_9 = 1u;
            uint2 loop_bound_12 = uint2(4294967295u);
            bool loop_init_12 = true;
            while(true) {
                if (metal::all(loop_bound_12 == uint2(0u))) { break; }
                loop_bound_12 -= uint2(loop_bound_12.y == 0u, 1u);
                if (!loop_init_12) {
                    uint _e283 = local_9;
                    local_9 = _e283 + 1u;
                }
                loop_init_12 = false;
                uint _e278 = local_9;
                if (_e278 >= 3u) {
                    break;
                }
                reset.inner[_e278] = int {};
            }
            int _e290 = reset.inner[1];
            int _e291 = reset.inner[2];
            int _e293 = reset_sum;
            reset_sum = as_type<int>(as_type<uint>(_e293) + as_type<uint>(as_type<int>(as_type<uint>(_e290) + as_type<uint>(_e291))));
            reset.inner[1] = 9;
            reset.inner[2] = 11;
        }
    }
    shapes.inner[0] = dim3_ {static_cast<uint>(value), 1u, 1u};
    shapes.inner[1] = dim3_ {1u, 1u, 1u};
    local_10 = 2u;
    uint2 loop_bound_13 = uint2(4294967295u);
    bool loop_init_13 = true;
    while(true) {
        if (metal::all(loop_bound_13 == uint2(0u))) { break; }
        loop_bound_13 -= uint2(loop_bound_13.y == 0u, 1u);
        if (!loop_init_13) {
            uint _e325 = local_10;
            local_10 = _e325 + 1u;
        }
        loop_init_13 = false;
        uint _e317 = local_10;
        if (_e317 >= 3u) {
            break;
        }
        shapes.inner[_e317] = dim3_ {1u, 1u, 1u};
    }
    source.first = value;
    source.second = as_type<int>(as_type<uint>(value) + as_type<uint>(9));
    Pair_cuda_record_0_ _e335 = source;
    copies.inner[0] = _e335;
    copies.inner[1].first = value;
    copies.inner[1].second = as_type<int>(as_type<uint>(value) + as_type<uint>(9));
    source.first = as_type<int>(as_type<uint>(value) + as_type<uint>(100));
    matrix_.inner[0].inner[0] = static_cast<uint>(value);
    matrix_.inner[0].inner[1] = static_cast<uint>(naga_neg(1));
    local_11 = 1u;
    uint2 loop_bound_14 = uint2(4294967295u);
    bool loop_init_14 = true;
    while(true) {
        if (metal::all(loop_bound_14 == uint2(0u))) { break; }
        loop_bound_14 -= uint2(loop_bound_14.y == 0u, 1u);
        if (!loop_init_14) {
            uint _e368 = local_11;
            local_11 = _e368 + 1u;
        }
        loop_init_14 = false;
        uint _e354 = local_11;
        if (_e354 >= 2u) {
            break;
        }
        local_12 = 0u;
        uint2 loop_bound_15 = uint2(4294967295u);
        bool loop_init_15 = true;
        while(true) {
            if (metal::all(loop_bound_15 == uint2(0u))) { break; }
            loop_bound_15 -= uint2(loop_bound_15.y == 0u, 1u);
            if (!loop_init_15) {
                uint _e365 = local_12;
                local_12 = _e365 + 1u;
            }
            loop_init_15 = false;
            uint _e360 = local_12;
            if (_e360 >= 2u) {
                break;
            }
            matrix_.inner[_e354].inner[_e360] = uint {};
        }
    }
    grouped.inner[0] = as_type<int>(as_type<uint>(value) + as_type<uint>(11));
    grouped.inner[1] = as_type<int>(as_type<uint>(value) + as_type<uint>(12));
    uint base = index * 64u;
    int _e382 = fixed.inner[0];
    type_21 _e385 = observations;
    local_17 = _e385;
    uint _e388 = local_17.inner[1];
    local_17.inner[1] = _e388 + base;
    uint _e392 = local_17.inner[0];
    local_18 = static_cast<uint>(_e392);
    uint _e396 = local_17.inner[1];
    observations_1[static_cast<uint>(_e396)] = static_cast<uint>(_e382);
    int _e402 = fixed.inner[1];
    type_21 _e404 = observations;
    local_19 = _e404;
    uint _e410 = local_19.inner[1];
    local_19.inner[1] = _e410 + static_cast<uint>(base + 1u);
    uint _e414 = local_19.inner[0];
    local_20 = static_cast<uint>(_e414);
    uint _e418 = local_19.inner[1];
    observations_1[static_cast<uint>(_e418)] = static_cast<uint>(_e402);
    int _e423 = fixed.inner[2];
    type_21 _e425 = observations;
    local_21 = _e425;
    uint _e431 = local_21.inner[1];
    local_21.inner[1] = _e431 + static_cast<uint>(base + 2u);
    uint _e435 = local_21.inner[0];
    local_22 = static_cast<uint>(_e435);
    uint _e439 = local_21.inner[1];
    observations_1[static_cast<uint>(_e439)] = static_cast<uint>(_e423);
    int _e444 = fixed.inner[3];
    type_21 _e446 = observations;
    local_23 = _e446;
    uint _e452 = local_23.inner[1];
    local_23.inner[1] = _e452 + static_cast<uint>(base + 3u);
    uint _e456 = local_23.inner[0];
    local_24 = static_cast<uint>(_e456);
    uint _e460 = local_23.inner[1];
    observations_1[static_cast<uint>(_e460)] = static_cast<uint>(_e444);
    int _e465 = inferred.inner[0];
    type_21 _e467 = observations;
    local_25 = _e467;
    uint _e473 = local_25.inner[1];
    local_25.inner[1] = _e473 + static_cast<uint>(base + 4u);
    uint _e477 = local_25.inner[0];
    local_26 = static_cast<uint>(_e477);
    uint _e481 = local_25.inner[1];
    observations_1[static_cast<uint>(_e481)] = static_cast<uint>(_e465);
    int _e486 = inferred.inner[1];
    type_21 _e488 = observations;
    local_27 = _e488;
    uint _e494 = local_27.inner[1];
    local_27.inner[1] = _e494 + static_cast<uint>(base + 5u);
    uint _e498 = local_27.inner[0];
    local_28 = static_cast<uint>(_e498);
    uint _e502 = local_27.inner[1];
    observations_1[static_cast<uint>(_e502)] = static_cast<uint>(_e486);
    int _e507 = inferred.inner[2];
    type_21 _e509 = observations;
    local_29 = _e509;
    uint _e515 = local_29.inner[1];
    local_29.inner[1] = _e515 + static_cast<uint>(base + 6u);
    uint _e519 = local_29.inner[0];
    local_30 = static_cast<uint>(_e519);
    uint _e523 = local_29.inner[1];
    observations_1[static_cast<uint>(_e523)] = static_cast<uint>(_e507);
    int _e528 = changed.inner[0];
    type_21 _e530 = observations;
    local_31 = _e530;
    uint _e536 = local_31.inner[1];
    local_31.inner[1] = _e536 + static_cast<uint>(base + 7u);
    uint _e540 = local_31.inner[0];
    local_32 = static_cast<uint>(_e540);
    uint _e544 = local_31.inner[1];
    observations_1[static_cast<uint>(_e544)] = static_cast<uint>(_e528);
    int _e549 = changed.inner[1];
    type_21 _e551 = observations;
    local_33 = _e551;
    uint _e557 = local_33.inner[1];
    local_33.inner[1] = _e557 + static_cast<uint>(base + 8u);
    uint _e561 = local_33.inner[0];
    local_34 = static_cast<uint>(_e561);
    uint _e565 = local_33.inner[1];
    observations_1[static_cast<uint>(_e565)] = static_cast<uint>(_e549);
    int _e570 = changed.inner[2];
    type_21 _e572 = observations;
    local_35 = _e572;
    uint _e578 = local_35.inner[1];
    local_35.inner[1] = _e578 + static_cast<uint>(base + 9u);
    uint _e582 = local_35.inner[0];
    local_36 = static_cast<uint>(_e582);
    uint _e586 = local_35.inner[1];
    observations_1[static_cast<uint>(_e586)] = static_cast<uint>(_e570);
    int _e591 = comma.inner[0];
    type_21 _e593 = observations;
    local_37 = _e593;
    uint _e599 = local_37.inner[1];
    local_37.inner[1] = _e599 + static_cast<uint>(base + 10u);
    uint _e603 = local_37.inner[0];
    local_38 = static_cast<uint>(_e603);
    uint _e607 = local_37.inner[1];
    observations_1[static_cast<uint>(_e607)] = static_cast<uint>(_e591);
    int _e612 = comma.inner[1];
    type_21 _e614 = observations;
    local_39 = _e614;
    uint _e620 = local_39.inner[1];
    local_39.inner[1] = _e620 + static_cast<uint>(base + 11u);
    uint _e624 = local_39.inner[0];
    local_40 = static_cast<uint>(_e624);
    uint _e628 = local_39.inner[1];
    observations_1[static_cast<uint>(_e628)] = static_cast<uint>(_e612);
    int _e633 = comma.inner[2];
    type_21 _e635 = observations;
    local_41 = _e635;
    uint _e641 = local_41.inner[1];
    local_41.inner[1] = _e641 + static_cast<uint>(base + 12u);
    uint _e645 = local_41.inner[0];
    local_42 = static_cast<uint>(_e645);
    uint _e649 = local_41.inner[1];
    observations_1[static_cast<uint>(_e649)] = static_cast<uint>(_e633);
    int _e654 = ordered.inner[0];
    type_21 _e656 = observations;
    local_43 = _e656;
    uint _e662 = local_43.inner[1];
    local_43.inner[1] = _e662 + static_cast<uint>(base + 13u);
    uint _e666 = local_43.inner[0];
    local_44 = static_cast<uint>(_e666);
    uint _e670 = local_43.inner[1];
    observations_1[static_cast<uint>(_e670)] = static_cast<uint>(_e654);
    int _e675 = ordered.inner[1];
    type_21 _e677 = observations;
    local_45 = _e677;
    uint _e683 = local_45.inner[1];
    local_45.inner[1] = _e683 + static_cast<uint>(base + 14u);
    uint _e687 = local_45.inner[0];
    local_46 = static_cast<uint>(_e687);
    uint _e691 = local_45.inner[1];
    observations_1[static_cast<uint>(_e691)] = static_cast<uint>(_e675);
    int _e696 = ordered.inner[2];
    type_21 _e698 = observations;
    local_47 = _e698;
    uint _e704 = local_47.inner[1];
    local_47.inner[1] = _e704 + static_cast<uint>(base + 15u);
    uint _e708 = local_47.inner[0];
    local_48 = static_cast<uint>(_e708);
    uint _e712 = local_47.inner[1];
    observations_1[static_cast<uint>(_e712)] = static_cast<uint>(_e696);
    int _e715 = counter;
    type_21 _e717 = observations;
    local_49 = _e717;
    uint _e723 = local_49.inner[1];
    local_49.inner[1] = _e723 + static_cast<uint>(base + 16u);
    uint _e727 = local_49.inner[0];
    local_50 = static_cast<uint>(_e727);
    uint _e731 = local_49.inner[1];
    observations_1[static_cast<uint>(_e731)] = static_cast<uint>(_e715);
    short _e736 = signed_values.inner[0];
    type_21 _e738 = observations;
    local_51 = _e738;
    uint _e744 = local_51.inner[1];
    local_51.inner[1] = _e744 + static_cast<uint>(base + 17u);
    uint _e748 = local_51.inner[0];
    local_52 = static_cast<uint>(_e748);
    uint _e752 = local_51.inner[1];
    observations_1[static_cast<uint>(_e752)] = static_cast<uint>(_e736);
    short _e757 = signed_values.inner[1];
    type_21 _e759 = observations;
    local_53 = _e759;
    uint _e765 = local_53.inner[1];
    local_53.inner[1] = _e765 + static_cast<uint>(base + 18u);
    uint _e769 = local_53.inner[0];
    local_54 = static_cast<uint>(_e769);
    uint _e773 = local_53.inner[1];
    observations_1[static_cast<uint>(_e773)] = static_cast<uint>(_e757);
    short _e778 = signed_values.inner[2];
    type_21 _e780 = observations;
    local_55 = _e780;
    uint _e786 = local_55.inner[1];
    local_55.inner[1] = _e786 + static_cast<uint>(base + 19u);
    uint _e790 = local_55.inner[0];
    local_56 = static_cast<uint>(_e790);
    uint _e794 = local_55.inner[1];
    observations_1[static_cast<uint>(_e794)] = static_cast<uint>(_e778);
    ushort _e799 = unsigned_values.inner[0];
    type_21 _e801 = observations;
    local_57 = _e801;
    uint _e807 = local_57.inner[1];
    local_57.inner[1] = _e807 + static_cast<uint>(base + 20u);
    uint _e811 = local_57.inner[0];
    local_58 = static_cast<uint>(_e811);
    uint _e815 = local_57.inner[1];
    observations_1[static_cast<uint>(_e815)] = static_cast<uint>(_e799);
    ushort _e820 = unsigned_values.inner[1];
    type_21 _e822 = observations;
    local_59 = _e822;
    uint _e828 = local_59.inner[1];
    local_59.inner[1] = _e828 + static_cast<uint>(base + 21u);
    uint _e832 = local_59.inner[0];
    local_60 = static_cast<uint>(_e832);
    uint _e836 = local_59.inner[1];
    observations_1[static_cast<uint>(_e836)] = static_cast<uint>(_e820);
    ushort _e841 = unsigned_values.inner[2];
    type_21 _e843 = observations;
    local_61 = _e843;
    uint _e849 = local_61.inner[1];
    local_61.inner[1] = _e849 + static_cast<uint>(base + 22u);
    uint _e853 = local_61.inner[0];
    local_62 = static_cast<uint>(_e853);
    uint _e857 = local_61.inner[1];
    observations_1[static_cast<uint>(_e857)] = static_cast<uint>(_e841);
    float _e862 = samples.inner[0];
    type_21 _e864 = observations;
    local_63 = _e864;
    uint _e870 = local_63.inner[1];
    local_63.inner[1] = _e870 + static_cast<uint>(base + 23u);
    uint _e874 = local_63.inner[0];
    local_64 = static_cast<uint>(_e874);
    uint _e878 = local_63.inner[1];
    observations_1[static_cast<uint>(_e878)] = as_type<uint>(_e862);
    float _e883 = samples.inner[1];
    type_21 _e885 = observations;
    local_65 = _e885;
    uint _e891 = local_65.inner[1];
    local_65.inner[1] = _e891 + static_cast<uint>(base + 24u);
    uint _e895 = local_65.inner[0];
    local_66 = static_cast<uint>(_e895);
    uint _e899 = local_65.inner[1];
    observations_1[static_cast<uint>(_e899)] = as_type<uint>(_e883);
    float _e904 = samples.inner[2];
    type_21 _e906 = observations;
    local_67 = _e906;
    uint _e912 = local_67.inner[1];
    local_67.inner[1] = _e912 + static_cast<uint>(base + 25u);
    uint _e916 = local_67.inner[0];
    local_68 = static_cast<uint>(_e916);
    uint _e920 = local_67.inner[1];
    observations_1[static_cast<uint>(_e920)] = as_type<uint>(_e904);
    bool _e925 = flags.inner[0];
    type_21 _e927 = observations;
    local_69 = _e927;
    uint _e933 = local_69.inner[1];
    local_69.inner[1] = _e933 + static_cast<uint>(base + 26u);
    uint _e937 = local_69.inner[0];
    local_70 = static_cast<uint>(_e937);
    uint _e941 = local_69.inner[1];
    observations_1[static_cast<uint>(_e941)] = static_cast<uint>(_e925);
    bool _e946 = flags.inner[1];
    type_21 _e948 = observations;
    local_71 = _e948;
    uint _e954 = local_71.inner[1];
    local_71.inner[1] = _e954 + static_cast<uint>(base + 27u);
    uint _e958 = local_71.inner[0];
    local_72 = static_cast<uint>(_e958);
    uint _e962 = local_71.inner[1];
    observations_1[static_cast<uint>(_e962)] = static_cast<uint>(_e946);
    bool _e967 = flags.inner[2];
    type_21 _e969 = observations;
    local_73 = _e969;
    uint _e975 = local_73.inner[1];
    local_73.inner[1] = _e975 + static_cast<uint>(base + 28u);
    uint _e979 = local_73.inner[0];
    local_74 = static_cast<uint>(_e979);
    uint _e983 = local_73.inner[1];
    observations_1[static_cast<uint>(_e983)] = static_cast<uint>(_e967);
    int _e988 = const_values.inner[0];
    type_21 _e990 = observations;
    local_75 = _e990;
    uint _e996 = local_75.inner[1];
    local_75.inner[1] = _e996 + static_cast<uint>(base + 29u);
    uint _e1000 = local_75.inner[0];
    local_76 = static_cast<uint>(_e1000);
    uint _e1004 = local_75.inner[1];
    observations_1[static_cast<uint>(_e1004)] = static_cast<uint>(_e988);
    int _e1009 = const_values.inner[1];
    type_21 _e1011 = observations;
    local_77 = _e1011;
    uint _e1017 = local_77.inner[1];
    local_77.inner[1] = _e1017 + static_cast<uint>(base + 30u);
    uint _e1021 = local_77.inner[0];
    local_78 = static_cast<uint>(_e1021);
    uint _e1025 = local_77.inner[1];
    observations_1[static_cast<uint>(_e1025)] = static_cast<uint>(_e1009);
    int _e1030 = const_values.inner[2];
    type_21 _e1032 = observations;
    local_79 = _e1032;
    uint _e1038 = local_79.inner[1];
    local_79.inner[1] = _e1038 + static_cast<uint>(base + 31u);
    uint _e1042 = local_79.inner[0];
    local_80 = static_cast<uint>(_e1042);
    uint _e1046 = local_79.inner[1];
    observations_1[static_cast<uint>(_e1046)] = static_cast<uint>(_e1030);
    int _e1052 = vectors.inner[0].x;
    type_21 _e1054 = observations;
    local_81 = _e1054;
    uint _e1060 = local_81.inner[1];
    local_81.inner[1] = _e1060 + static_cast<uint>(base + 32u);
    uint _e1064 = local_81.inner[0];
    local_82 = static_cast<uint>(_e1064);
    uint _e1068 = local_81.inner[1];
    observations_1[static_cast<uint>(_e1068)] = static_cast<uint>(_e1052);
    int _e1074 = vectors.inner[0].y;
    type_21 _e1076 = observations;
    local_83 = _e1076;
    uint _e1082 = local_83.inner[1];
    local_83.inner[1] = _e1082 + static_cast<uint>(base + 33u);
    uint _e1086 = local_83.inner[0];
    local_84 = static_cast<uint>(_e1086);
    uint _e1090 = local_83.inner[1];
    observations_1[static_cast<uint>(_e1090)] = static_cast<uint>(_e1074);
    int _e1096 = vectors.inner[1].x;
    type_21 _e1098 = observations;
    local_85 = _e1098;
    uint _e1104 = local_85.inner[1];
    local_85.inner[1] = _e1104 + static_cast<uint>(base + 34u);
    uint _e1108 = local_85.inner[0];
    local_86 = static_cast<uint>(_e1108);
    uint _e1112 = local_85.inner[1];
    observations_1[static_cast<uint>(_e1112)] = static_cast<uint>(_e1096);
    int _e1118 = vectors.inner[1].y;
    type_21 _e1120 = observations;
    local_87 = _e1120;
    uint _e1126 = local_87.inner[1];
    local_87.inner[1] = _e1126 + static_cast<uint>(base + 35u);
    uint _e1130 = local_87.inner[0];
    local_88 = static_cast<uint>(_e1130);
    uint _e1134 = local_87.inner[1];
    observations_1[static_cast<uint>(_e1134)] = static_cast<uint>(_e1118);
    int _e1140 = vectors.inner[2].x;
    type_21 _e1142 = observations;
    local_89 = _e1142;
    uint _e1148 = local_89.inner[1];
    local_89.inner[1] = _e1148 + static_cast<uint>(base + 36u);
    uint _e1152 = local_89.inner[0];
    local_90 = static_cast<uint>(_e1152);
    uint _e1156 = local_89.inner[1];
    observations_1[static_cast<uint>(_e1156)] = static_cast<uint>(_e1140);
    int _e1162 = vectors.inner[2].y;
    type_21 _e1164 = observations;
    local_91 = _e1164;
    uint _e1170 = local_91.inner[1];
    local_91.inner[1] = _e1170 + static_cast<uint>(base + 37u);
    uint _e1174 = local_91.inner[0];
    local_92 = static_cast<uint>(_e1174);
    uint _e1178 = local_91.inner[1];
    observations_1[static_cast<uint>(_e1178)] = static_cast<uint>(_e1162);
    int _e1184 = self.inner[0].first;
    type_21 _e1186 = observations;
    local_93 = _e1186;
    uint _e1192 = local_93.inner[1];
    local_93.inner[1] = _e1192 + static_cast<uint>(base + 38u);
    uint _e1196 = local_93.inner[0];
    local_94 = static_cast<uint>(_e1196);
    uint _e1200 = local_93.inner[1];
    observations_1[static_cast<uint>(_e1200)] = static_cast<uint>(_e1184);
    int _e1206 = self.inner[0].second;
    type_21 _e1208 = observations;
    local_95 = _e1208;
    uint _e1214 = local_95.inner[1];
    local_95.inner[1] = _e1214 + static_cast<uint>(base + 39u);
    uint _e1218 = local_95.inner[0];
    local_96 = static_cast<uint>(_e1218);
    uint _e1222 = local_95.inner[1];
    observations_1[static_cast<uint>(_e1222)] = static_cast<uint>(_e1206);
    int _e1228 = self.inner[1].first;
    type_21 _e1230 = observations;
    local_97 = _e1230;
    uint _e1236 = local_97.inner[1];
    local_97.inner[1] = _e1236 + static_cast<uint>(base + 40u);
    uint _e1240 = local_97.inner[0];
    local_98 = static_cast<uint>(_e1240);
    uint _e1244 = local_97.inner[1];
    observations_1[static_cast<uint>(_e1244)] = static_cast<uint>(_e1228);
    int _e1250 = self.inner[1].second;
    type_21 _e1252 = observations;
    local_99 = _e1252;
    uint _e1258 = local_99.inner[1];
    local_99.inner[1] = _e1258 + static_cast<uint>(base + 41u);
    uint _e1262 = local_99.inner[0];
    local_100 = static_cast<uint>(_e1262);
    uint _e1266 = local_99.inner[1];
    observations_1[static_cast<uint>(_e1266)] = static_cast<uint>(_e1250);
    int _e1271 = next_values.inner[0];
    type_21 _e1273 = observations;
    local_101 = _e1273;
    uint _e1279 = local_101.inner[1];
    local_101.inner[1] = _e1279 + static_cast<uint>(base + 42u);
    uint _e1283 = local_101.inner[0];
    local_102 = static_cast<uint>(_e1283);
    uint _e1287 = local_101.inner[1];
    observations_1[static_cast<uint>(_e1287)] = static_cast<uint>(_e1271);
    int _e1292 = next_values.inner[1];
    type_21 _e1294 = observations;
    local_103 = _e1294;
    uint _e1300 = local_103.inner[1];
    local_103.inner[1] = _e1300 + static_cast<uint>(base + 43u);
    uint _e1304 = local_103.inner[0];
    local_104 = static_cast<uint>(_e1304);
    uint _e1308 = local_103.inner[1];
    observations_1[static_cast<uint>(_e1308)] = static_cast<uint>(_e1292);
    type_21 _e1312 = observations;
    local_105 = _e1312;
    uint _e1318 = local_105.inner[1];
    local_105.inner[1] = _e1318 + static_cast<uint>(base + 44u);
    uint _e1322 = local_105.inner[0];
    local_106 = static_cast<uint>(_e1322);
    uint _e1326 = local_105.inner[1];
    observations_1[static_cast<uint>(_e1326)] = static_cast<uint>(scalar);
    int _e1329 = reset_sum;
    type_21 _e1331 = observations;
    local_107 = _e1331;
    uint _e1337 = local_107.inner[1];
    local_107.inner[1] = _e1337 + static_cast<uint>(base + 45u);
    uint _e1341 = local_107.inner[0];
    local_108 = static_cast<uint>(_e1341);
    uint _e1345 = local_107.inner[1];
    observations_1[static_cast<uint>(_e1345)] = static_cast<uint>(_e1329);
    uint _e1351 = shapes.inner[0].x;
    type_21 _e1352 = observations;
    local_109 = _e1352;
    uint _e1358 = local_109.inner[1];
    local_109.inner[1] = _e1358 + static_cast<uint>(base + 46u);
    uint _e1362 = local_109.inner[0];
    local_110 = static_cast<uint>(_e1362);
    uint _e1366 = local_109.inner[1];
    observations_1[static_cast<uint>(_e1366)] = _e1351;
    uint _e1372 = shapes.inner[0].y;
    type_21 _e1373 = observations;
    local_111 = _e1373;
    uint _e1379 = local_111.inner[1];
    local_111.inner[1] = _e1379 + static_cast<uint>(base + 47u);
    uint _e1383 = local_111.inner[0];
    local_112 = static_cast<uint>(_e1383);
    uint _e1387 = local_111.inner[1];
    observations_1[static_cast<uint>(_e1387)] = _e1372;
    uint _e1393 = shapes.inner[0].z;
    type_21 _e1394 = observations;
    local_113 = _e1394;
    uint _e1400 = local_113.inner[1];
    local_113.inner[1] = _e1400 + static_cast<uint>(base + 48u);
    uint _e1404 = local_113.inner[0];
    local_114 = static_cast<uint>(_e1404);
    uint _e1408 = local_113.inner[1];
    observations_1[static_cast<uint>(_e1408)] = _e1393;
    uint _e1414 = shapes.inner[2].x;
    type_21 _e1415 = observations;
    local_115 = _e1415;
    uint _e1421 = local_115.inner[1];
    local_115.inner[1] = _e1421 + static_cast<uint>(base + 49u);
    uint _e1425 = local_115.inner[0];
    local_116 = static_cast<uint>(_e1425);
    uint _e1429 = local_115.inner[1];
    observations_1[static_cast<uint>(_e1429)] = _e1414;
    uint _e1435 = shapes.inner[2].y;
    type_21 _e1436 = observations;
    local_117 = _e1436;
    uint _e1442 = local_117.inner[1];
    local_117.inner[1] = _e1442 + static_cast<uint>(base + 50u);
    uint _e1446 = local_117.inner[0];
    local_118 = static_cast<uint>(_e1446);
    uint _e1450 = local_117.inner[1];
    observations_1[static_cast<uint>(_e1450)] = _e1435;
    uint _e1456 = shapes.inner[2].z;
    type_21 _e1457 = observations;
    local_119 = _e1457;
    uint _e1463 = local_119.inner[1];
    local_119.inner[1] = _e1463 + static_cast<uint>(base + 51u);
    uint _e1467 = local_119.inner[0];
    local_120 = static_cast<uint>(_e1467);
    uint _e1471 = local_119.inner[1];
    observations_1[static_cast<uint>(_e1471)] = _e1456;
    int _e1474 = sum_values(value);
    type_21 _e1476 = observations;
    local_121 = _e1476;
    uint _e1482 = local_121.inner[1];
    local_121.inner[1] = _e1482 + static_cast<uint>(base + 52u);
    uint _e1486 = local_121.inner[0];
    local_122 = static_cast<uint>(_e1486);
    uint _e1490 = local_121.inner[1];
    observations_1[static_cast<uint>(_e1490)] = static_cast<uint>(_e1474);
    int _e1495 = first_value_int(as_type<int>(as_type<uint>(value) + as_type<uint>(7)));
    type_21 _e1497 = observations;
    local_123 = _e1497;
    uint _e1503 = local_123.inner[1];
    local_123.inner[1] = _e1503 + static_cast<uint>(base + 53u);
    uint _e1507 = local_123.inner[0];
    local_124 = static_cast<uint>(_e1507);
    uint _e1511 = local_123.inner[1];
    observations_1[static_cast<uint>(_e1511)] = static_cast<uint>(_e1495);
    int _e1517 = copies.inner[0].first;
    type_21 _e1519 = observations;
    local_125 = _e1519;
    uint _e1525 = local_125.inner[1];
    local_125.inner[1] = _e1525 + static_cast<uint>(base + 54u);
    uint _e1529 = local_125.inner[0];
    local_126 = static_cast<uint>(_e1529);
    uint _e1533 = local_125.inner[1];
    observations_1[static_cast<uint>(_e1533)] = static_cast<uint>(_e1517);
    int _e1539 = copies.inner[1].second;
    type_21 _e1541 = observations;
    local_127 = _e1541;
    uint _e1547 = local_127.inner[1];
    local_127.inner[1] = _e1547 + static_cast<uint>(base + 55u);
    uint _e1551 = local_127.inner[0];
    local_128 = static_cast<uint>(_e1551);
    uint _e1555 = local_127.inner[1];
    observations_1[static_cast<uint>(_e1555)] = static_cast<uint>(_e1539);
    int _e1559 = source.first;
    type_21 _e1561 = observations;
    local_129 = _e1561;
    uint _e1567 = local_129.inner[1];
    local_129.inner[1] = _e1567 + static_cast<uint>(base + 56u);
    uint _e1571 = local_129.inner[0];
    local_130 = static_cast<uint>(_e1571);
    uint _e1575 = local_129.inner[1];
    observations_1[static_cast<uint>(_e1575)] = static_cast<uint>(_e1559);
    uint _e1582 = matrix_.inner[0].inner[0];
    type_21 _e1583 = observations;
    local_131 = _e1583;
    uint _e1589 = local_131.inner[1];
    local_131.inner[1] = _e1589 + static_cast<uint>(base + 57u);
    uint _e1593 = local_131.inner[0];
    local_132 = static_cast<uint>(_e1593);
    uint _e1597 = local_131.inner[1];
    observations_1[static_cast<uint>(_e1597)] = _e1582;
    uint _e1604 = matrix_.inner[0].inner[1];
    type_21 _e1605 = observations;
    local_133 = _e1605;
    uint _e1611 = local_133.inner[1];
    local_133.inner[1] = _e1611 + static_cast<uint>(base + 58u);
    uint _e1615 = local_133.inner[0];
    local_134 = static_cast<uint>(_e1615);
    uint _e1619 = local_133.inner[1];
    observations_1[static_cast<uint>(_e1619)] = _e1604;
    uint _e1626 = matrix_.inner[1].inner[0];
    type_21 _e1627 = observations;
    local_135 = _e1627;
    uint _e1633 = local_135.inner[1];
    local_135.inner[1] = _e1633 + static_cast<uint>(base + 59u);
    uint _e1637 = local_135.inner[0];
    local_136 = static_cast<uint>(_e1637);
    uint _e1641 = local_135.inner[1];
    observations_1[static_cast<uint>(_e1641)] = _e1626;
    uint _e1648 = matrix_.inner[1].inner[1];
    type_21 _e1649 = observations;
    local_137 = _e1649;
    uint _e1655 = local_137.inner[1];
    local_137.inner[1] = _e1655 + static_cast<uint>(base + 60u);
    uint _e1659 = local_137.inner[0];
    local_138 = static_cast<uint>(_e1659);
    uint _e1663 = local_137.inner[1];
    observations_1[static_cast<uint>(_e1663)] = _e1648;
    int _e1668 = grouped.inner[0];
    type_21 _e1670 = observations;
    local_139 = _e1670;
    uint _e1676 = local_139.inner[1];
    local_139.inner[1] = _e1676 + static_cast<uint>(base + 61u);
    uint _e1680 = local_139.inner[0];
    local_140 = static_cast<uint>(_e1680);
    uint _e1684 = local_139.inner[1];
    observations_1[static_cast<uint>(_e1684)] = static_cast<uint>(_e1668);
    int _e1689 = grouped.inner[1];
    type_21 _e1691 = observations;
    local_141 = _e1691;
    uint _e1697 = local_141.inner[1];
    local_141.inner[1] = _e1697 + static_cast<uint>(base + 62u);
    uint _e1701 = local_141.inner[0];
    local_142 = static_cast<uint>(_e1701);
    uint _e1705 = local_141.inner[1];
    observations_1[static_cast<uint>(_e1705)] = static_cast<uint>(_e1689);
    local_13 = uint {};
    local_14 = int {};
    values = type_21 {};
    values.inner[0] = 4u;
    values.inner[1] = 0u;
    type_21 _e1719 = values;
    local_13 = static_cast<uint>(1);
    local_143 = _e1719;
    uint _e1724 = local_13;
    uint _e1726 = local_143.inner[1];
    local_143.inner[1] = _e1726 + _e1724;
    uint _e1730 = local_143.inner[0];
    local_144 = static_cast<uint>(_e1730);
    uint _e1734 = local_143.inner[1];
    int _e1737 = grouped.inner[static_cast<uint>(_e1734)];
    local_14 = _e1737;
    int _e1739 = local_14;
    type_21 _e1741 = observations;
    local_145 = _e1741;
    uint _e1747 = local_145.inner[1];
    local_145.inner[1] = _e1747 + static_cast<uint>(base + 63u);
    uint _e1751 = local_145.inner[0];
    local_146 = static_cast<uint>(_e1751);
    uint _e1755 = local_145.inner[1];
    observations_1[static_cast<uint>(_e1755)] = static_cast<uint>(_e1739);
}
