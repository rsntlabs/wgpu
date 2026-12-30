// language: metal2.4
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef int type_1[1];
struct type_2 {
    int inner[3];
};
struct type_3 {
    int inner[5];
};
struct type_4 {
    int inner[2];
};
struct type_6 {
    uint value;
    char _pad1[12];
};
struct type_8 {
    type_4 inner[2];
};
struct type_9 {
    uint inner[3];
};
uint naga_mod(uint lhs, uint rhs) {
    return lhs % metal::select(rhs, 1u, rhs == 0u);
}

int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}


struct incomplete_array_pointersInput {
};
[[max_total_threads_per_threadgroup(4)]] kernel void incomplete_array_pointers(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1 const& input_1 [[buffer(0)]]
, device type_1& output_1 [[buffer(1)]]
, constant type_6& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_9 input = {};
    type_9 output = {};
    type_2 small = {};
    type_3 large = {};
    type_9 view = {};
    type_9 snapshot = {};
    type_9 large_view = {};
    uint local = {};
    uint local_1 = {};
    type_9 local_2 = {};
    type_9 selected = {};
    type_9 nullable = {};
    int optional = {};
    type_9 roundtrip = {};
    type_8 pairs = {};
    uint local_3 = {};
    type_9 row = {};
    type_9 row_view = {};
    type_9 elements = {};
    uint phase = {};
    uint local_4 = {};
    uint local_5 = {};
    type_9 local_6 = {};
    type_9 view_1 = {};
    uint index = {};
    uint local_7 = {};
    int local_8 = {};
    type_9 view_2 = {};
    uint index_1 = {};
    uint local_9 = {};
    int local_10 = {};
    uint local_11 = {};
    type_9 view_3 = {};
    uint index_2 = {};
    uint local_12 = {};
    int local_13 = {};
    type_9 view_4 = {};
    uint index_3 = {};
    uint local_14 = {};
    int local_15 = {};
    type_9 view_5 = {};
    uint index_4 = {};
    uint local_16 = {};
    int local_17 = {};
    uint local_18 = {};
    type_9 view_6 = {};
    uint index_5 = {};
    uint local_19 = {};
    int local_20 = {};
    type_9 view_7 = {};
    uint index_6 = {};
    uint local_21 = {};
    int local_22 = {};
    type_9 view_8 = {};
    uint index_7 = {};
    uint local_23 = {};
    int local_24 = {};
    type_9 view_9 = {};
    uint index_8 = {};
    uint local_25 = {};
    int local_26 = {};
    type_9 view_10 = {};
    uint index_9 = {};
    uint local_27 = {};
    int local_28 = {};
    type_9 local_29 = {};
    uint local_30 = {};
    uint local_31 = {};
    uint local_32 = {};
    type_9 local_33 = {};
    uint local_34 = {};
    uint local_35 = {};
    int local_36 = {};
    type_9 local_37 = {};
    type_9 local_38 = {};
    uint local_39 = {};
    uint local_40 = {};
    int local_41 = {};
    uint local_42 = {};
    type_9 local_43 = {};
    uint local_44 = {};
    uint local_45 = {};
    int local_46 = {};
    type_9 local_47 = {};
    type_9 local_48 = {};
    uint local_49 = {};
    uint local_50 = {};
    int local_51 = {};
    type_9 local_52 = {};
    uint local_53 = {};
    uint local_54 = {};
    type_9 local_55 = {};
    uint local_56 = {};
    uint local_57 = {};
    type_9 local_58 = {};
    uint local_59 = {};
    uint local_60 = {};
    type_9 local_61 = {};
    uint local_62 = {};
    uint local_63 = {};
    type_9 local_64 = {};
    uint local_65 = {};
    uint local_66 = {};
    uint local_67 = {};
    type_9 local_68 = {};
    uint local_69 = {};
    uint local_70 = {};
    uint local_71 = {};
    type_9 local_72 = {};
    uint local_73 = {};
    uint local_74 = {};
    int local_75 = {};
    type_9 local_76 = {};
    uint local_77 = {};
    uint local_78 = {};
    uint local_79 = {};
    type_9 local_80 = {};
    uint local_81 = {};
    uint local_82 = {};
    int local_83 = {};
    type_9 local_84 = {};
    uint local_85 = {};
    uint local_86 = {};
    uint local_87 = {};
    type_9 local_88 = {};
    uint local_89 = {};
    uint local_90 = {};
    int local_91 = {};
    type_9 local_92 = {};
    uint local_93 = {};
    uint local_94 = {};
    uint local_95 = {};
    type_9 local_96 = {};
    uint local_97 = {};
    uint local_98 = {};
    uint local_99 = {};
    type_9 local_100 = {};
    uint local_101 = {};
    uint local_102 = {};
    int local_103 = {};
    type_9 local_104 = {};
    uint local_105 = {};
    uint local_106 = {};
    uint local_107 = {};
    type_9 local_108 = {};
    type_9 local_109 = {};
    uint local_110 = {};
    uint local_111 = {};
    uint local_112 = {};
    type_9 local_113 = {};
    uint local_114 = {};
    uint local_115 = {};
    uint local_116 = {};
    type_9 local_117 = {};
    uint local_118 = {};
    uint local_119 = {};
    uint local_120 = {};
    type_9 local_121 = {};
    uint local_122 = {};
    type_9 local_123 = {};
    uint local_124 = {};
    uint local_125 = {};
    uint local_126 = {};
    type_9 local_127 = {};
    uint local_128 = {};
    uint local_129 = {};
    int local_130 = {};
    type_9 local_131 = {};
    uint local_132 = {};
    uint local_133 = {};
    uint local_134 = {};
    input = type_9 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    output = type_9 {};
    output.inner[0] = 3u;
    output.inner[1] = 0u;
    uint count_1 = count.value;
    uint index_10 = (blockIdx.x * 4u) + threadIdx.x;
    if (index_10 >= count_1) {
        return;
    }
    type_9 _e24 = input;
    local_29 = _e24;
    uint _e27 = local_29.inner[0];
    local_30 = static_cast<uint>(_e27);
    uint _e31 = local_29.inner[1];
    local_31 = static_cast<uint>(_e31);
    uint _e35 = local_29.inner[2];
    local_32 = static_cast<uint>(_e35);
    int _e40 = input_1[index_10];
    int value = _e40 & 255;
    small.inner[0] = value;
    small.inner[1] = as_type<int>(as_type<uint>(value) + as_type<uint>(1));
    small.inner[2] = as_type<int>(as_type<uint>(value) + as_type<uint>(2));
    large.inner[0] = as_type<int>(as_type<uint>(value) + as_type<uint>(3));
    large.inner[1] = as_type<int>(as_type<uint>(value) + as_type<uint>(4));
    large.inner[2] = as_type<int>(as_type<uint>(value) + as_type<uint>(5));
    large.inner[3] = as_type<int>(as_type<uint>(value) + as_type<uint>(6));
    large.inner[4] = as_type<int>(as_type<uint>(value) + as_type<uint>(7));
    view = type_9 {};
    view.inner[0] = 4u;
    view.inner[1] = 0u;
    type_9 _e74 = view;
    index = uint {};
    local_7 = uint {};
    local_8 = int {};
    view_1 = _e74;
    index = static_cast<uint>(1);
    type_9 _e86 = view_1;
    uint _e87 = index;
    local_7 = _e87;
    local_33 = _e86;
    uint _e91 = local_33.inner[0];
    uint _e94 = local_33.inner[1];
    local_34 = static_cast<uint>(_e94);
    uint _e98 = local_33.inner[2];
    local_35 = static_cast<uint>(_e98);
    switch(static_cast<uint>(_e91)) {
        case 4u: {
            uint _e101 = local_7;
            int _e103 = small.inner[_e101];
            local_36 = _e103;
            break;
        }
        default: {
            uint _e105 = local_7;
            int _e107 = large.inner[_e105];
            local_36 = _e107;
            break;
        }
    }
    int _e110 = local_36;
    local_8 = _e110;
    int before = local_8;
    type_9 _e113 = view;
    snapshot = _e113;
    local_37 = type_9 {};
    local_37.inner[0] = 5u;
    local_37.inner[1] = 0u;
    type_9 _e121 = local_37;
    view = _e121;
    type_9 _e122 = view;
    large_view = _e122;
    type_9 _e124 = view;
    index_1 = uint {};
    local_9 = uint {};
    local_10 = int {};
    view_2 = _e124;
    index_1 = static_cast<uint>(3);
    type_9 _e136 = view_2;
    uint _e137 = index_1;
    local_9 = _e137;
    local_38 = _e136;
    uint _e141 = local_38.inner[0];
    uint _e144 = local_38.inner[1];
    local_39 = static_cast<uint>(_e144);
    uint _e148 = local_38.inner[2];
    local_40 = static_cast<uint>(_e148);
    switch(static_cast<uint>(_e141)) {
        case 4u: {
            uint _e151 = local_9;
            int _e153 = small.inner[_e151];
            local_41 = _e153;
            break;
        }
        default: {
            uint _e155 = local_9;
            int _e157 = large.inner[_e155];
            local_41 = _e157;
            break;
        }
    }
    int _e160 = local_41;
    local_10 = _e160;
    int after = local_10;
    if ((index_10 & 1u) == 0u) {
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
            type_9 _e189 = view;
            local_2 = _e189;
            break;
        }
        default: {
            type_9 _e192 = snapshot;
            local_2 = _e192;
            break;
        }
    }
    type_9 _e195 = local_2;
    selected = _e195;
    type_9 _e198 = selected;
    uint _e200 = static_cast<uint>(1);
    local_43 = _e198;
    uint _e203 = local_43.inner[0];
    uint _e204 = static_cast<uint>(_e203);
    uint _e206 = local_43.inner[1];
    local_44 = static_cast<uint>(_e206);
    uint _e210 = local_43.inner[2];
    local_45 = static_cast<uint>(_e210);
    switch(_e204) {
        case 4u: {
            int _e214 = small.inner[_e200];
            local_46 = _e214;
            break;
        }
        default: {
            int _e217 = large.inner[_e200];
            local_46 = _e217;
            break;
        }
    }
    int _e220 = local_46;
    int _e222 = as_type<int>(as_type<uint>(_e220) + as_type<uint>(7));
    switch(_e204) {
        case 4u: {
            small.inner[_e200] = _e222;
            break;
        }
        default: {
            large.inner[_e200] = _e222;
            break;
        }
    }
    nullable = type_9 {};
    nullable.inner[0] = 1u;
    if (naga_mod(index_10, 3u) != 0u) {
        type_9 _e233 = selected;
        nullable = _e233;
    }
    optional = naga_neg(1);
    type_9 _e239 = nullable;
    local_47 = _e239;
    uint _e242 = local_47.inner[0];
    if (_e242 != 1u) {
        type_9 _e245 = nullable;
        index_2 = uint {};
        local_12 = uint {};
        local_13 = int {};
        view_3 = _e245;
        index_2 = static_cast<uint>(0);
        type_9 _e257 = view_3;
        uint _e258 = index_2;
        local_12 = _e258;
        local_48 = _e257;
        uint _e262 = local_48.inner[0];
        uint _e265 = local_48.inner[1];
        local_49 = static_cast<uint>(_e265);
        uint _e269 = local_48.inner[2];
        local_50 = static_cast<uint>(_e269);
        local_51 = int {};
        switch(static_cast<uint>(_e262)) {
            case 4u: {
                uint _e274 = local_12;
                int _e276 = small.inner[_e274];
                local_51 = _e276;
                break;
            }
            case 5u: {
                uint _e277 = local_12;
                int _e279 = large.inner[_e277];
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
    type_9 _e283 = selected;
    roundtrip = _e283;
    pairs.inner[0].inner[0] = as_type<int>(as_type<uint>(value) + as_type<uint>(8));
    pairs.inner[0].inner[1] = as_type<int>(as_type<uint>(value) + as_type<uint>(9));
    pairs.inner[1].inner[0] = as_type<int>(as_type<uint>(value) + as_type<uint>(10));
    pairs.inner[1].inner[1] = as_type<int>(as_type<uint>(value) + as_type<uint>(11));
    local_3 = static_cast<uint>(1);
    row = type_9 {};
    row.inner[0] = 6u;
    row.inner[1] = 0u;
    uint _e309 = local_3;
    uint _e311 = row.inner[1];
    row.inner[1] = _e311 + _e309;
    type_9 _e315 = row;
    row_view = _e315;
    type_9 _e318 = row_view;
    index_3 = uint {};
    local_14 = uint {};
    local_15 = int {};
    view_4 = _e318;
    index_3 = static_cast<uint>(0);
    type_9 _e330 = view_4;
    uint _e331 = index_3;
    local_14 = _e331;
    local_52 = _e330;
    uint _e335 = local_52.inner[0];
    local_53 = static_cast<uint>(_e335);
    uint _e339 = local_52.inner[1];
    uint _e342 = local_52.inner[2];
    local_54 = static_cast<uint>(_e342);
    uint _e346 = local_14;
    int _e348 = pairs.inner[static_cast<uint>(_e339)].inner[_e346];
    local_15 = _e348;
    int row_first = local_15;
    type_9 _e351 = row_view;
    index_4 = uint {};
    local_16 = uint {};
    local_17 = int {};
    view_5 = _e351;
    index_4 = static_cast<uint>(1);
    type_9 _e363 = view_5;
    uint _e364 = index_4;
    local_16 = _e364;
    local_55 = _e363;
    uint _e368 = local_55.inner[0];
    local_56 = static_cast<uint>(_e368);
    uint _e372 = local_55.inner[1];
    uint _e375 = local_55.inner[2];
    local_57 = static_cast<uint>(_e375);
    uint _e379 = local_16;
    int _e381 = pairs.inner[static_cast<uint>(_e372)].inner[_e379];
    local_17 = _e381;
    int row_second = local_17;
    type_9 _e384 = row_view;
    local_58 = _e384;
    uint _e387 = local_58.inner[0];
    local_59 = static_cast<uint>(_e387);
    uint _e391 = local_58.inner[1];
    uint _e394 = local_58.inner[2];
    local_60 = static_cast<uint>(_e394);
    elements = type_9 {};
    elements.inner[0] = 7u;
    elements.inner[1] = 0u;
    elements.inner[2] = static_cast<uint>(_e391);
    uint _e406 = elements.inner[1];
    elements.inner[1] = _e406 + 1u;
    type_9 _e410 = elements;
    local_61 = _e410;
    uint _e413 = local_61.inner[0];
    local_62 = static_cast<uint>(_e413);
    uint _e417 = local_61.inner[1];
    uint _e418 = static_cast<uint>(_e417);
    uint _e420 = local_61.inner[2];
    uint _e421 = static_cast<uint>(_e420);
    int _e424 = pairs.inner[_e421].inner[_e418];
    pairs.inner[_e421].inner[_e418] = as_type<int>(as_type<uint>(_e424) + as_type<uint>(1));
    {
        phase = static_cast<uint>(0);
        uint2 loop_bound = uint2(4294967295u);
        bool loop_init = true;
        while(true) {
            if (metal::all(loop_bound == uint2(0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                uint _e470 = phase;
                phase = _e470 + static_cast<uint>(1);
            }
            loop_init = false;
            uint _e432 = phase;
            if (_e432 < 3u) {
            } else {
                break;
            }
            uint _e435 = phase;
            if ((_e435 & 1u) == 0u) {
                local_5 = 6u;
                local_4 = 1u;
            } else {
                local_5 = 8u;
                local_4 = 0u;
            }
            uint _e449 = local_5;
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
            switch(_e461) {
                case 13u: {
                    type_9 _e463 = snapshot;
                    local_6 = _e463;
                    break;
                }
                default: {
                    type_9 _e466 = large_view;
                    local_6 = _e466;
                    break;
                }
            }
            type_9 _e469 = local_6;
            view = _e469;
        }
    }
    uint base = (index_10 + 1u) * 12u;
    type_9 _e479 = output;
    local_64 = _e479;
    uint _e482 = local_64.inner[0];
    local_65 = static_cast<uint>(_e482);
    uint _e486 = local_64.inner[1];
    local_66 = static_cast<uint>(_e486);
    uint _e490 = local_64.inner[2];
    local_67 = static_cast<uint>(_e490);
    output_1[base] = before;
    type_9 _e495 = output;
    local_68 = _e495;
    uint _e501 = local_68.inner[0];
    local_69 = static_cast<uint>(_e501);
    uint _e505 = local_68.inner[1];
    local_70 = static_cast<uint>(_e505);
    uint _e509 = local_68.inner[2];
    local_71 = static_cast<uint>(_e509);
    output_1[static_cast<uint>(base + 1u)] = after;
    type_9 _e514 = snapshot;
    index_5 = uint {};
    local_19 = uint {};
    local_20 = int {};
    view_6 = _e514;
    index_5 = static_cast<uint>(1);
    type_9 _e526 = view_6;
    uint _e527 = index_5;
    local_19 = _e527;
    local_72 = _e526;
    uint _e531 = local_72.inner[0];
    uint _e534 = local_72.inner[1];
    local_73 = static_cast<uint>(_e534);
    uint _e538 = local_72.inner[2];
    local_74 = static_cast<uint>(_e538);
    switch(static_cast<uint>(_e531)) {
        case 4u: {
            uint _e541 = local_19;
            int _e543 = small.inner[_e541];
            local_75 = _e543;
            break;
        }
        default: {
            uint _e545 = local_19;
            int _e547 = large.inner[_e545];
            local_75 = _e547;
            break;
        }
    }
    int _e550 = local_75;
    local_20 = _e550;
    int _e552 = local_20;
    type_9 _e553 = output;
    local_76 = _e553;
    uint _e559 = local_76.inner[0];
    local_77 = static_cast<uint>(_e559);
    uint _e563 = local_76.inner[1];
    local_78 = static_cast<uint>(_e563);
    uint _e567 = local_76.inner[2];
    local_79 = static_cast<uint>(_e567);
    output_1[static_cast<uint>(base + 2u)] = _e552;
    type_9 _e572 = large_view;
    index_6 = uint {};
    local_21 = uint {};
    local_22 = int {};
    view_7 = _e572;
    index_6 = static_cast<uint>(1);
    type_9 _e584 = view_7;
    uint _e585 = index_6;
    local_21 = _e585;
    local_80 = _e584;
    uint _e589 = local_80.inner[0];
    uint _e592 = local_80.inner[1];
    local_81 = static_cast<uint>(_e592);
    uint _e596 = local_80.inner[2];
    local_82 = static_cast<uint>(_e596);
    switch(static_cast<uint>(_e589)) {
        case 4u: {
            uint _e599 = local_21;
            int _e601 = small.inner[_e599];
            local_83 = _e601;
            break;
        }
        default: {
            uint _e603 = local_21;
            int _e605 = large.inner[_e603];
            local_83 = _e605;
            break;
        }
    }
    int _e608 = local_83;
    local_22 = _e608;
    int _e610 = local_22;
    type_9 _e611 = output;
    local_84 = _e611;
    uint _e617 = local_84.inner[0];
    local_85 = static_cast<uint>(_e617);
    uint _e621 = local_84.inner[1];
    local_86 = static_cast<uint>(_e621);
    uint _e625 = local_84.inner[2];
    local_87 = static_cast<uint>(_e625);
    output_1[static_cast<uint>(base + 3u)] = _e610;
    type_9 _e629 = selected;
    index_7 = uint {};
    local_23 = uint {};
    local_24 = int {};
    view_8 = _e629;
    index_7 = static_cast<uint>(1);
    type_9 _e641 = view_8;
    uint _e642 = index_7;
    local_23 = _e642;
    local_88 = _e641;
    uint _e646 = local_88.inner[0];
    uint _e649 = local_88.inner[1];
    local_89 = static_cast<uint>(_e649);
    uint _e653 = local_88.inner[2];
    local_90 = static_cast<uint>(_e653);
    switch(static_cast<uint>(_e646)) {
        case 4u: {
            uint _e656 = local_23;
            int _e658 = small.inner[_e656];
            local_91 = _e658;
            break;
        }
        default: {
            uint _e660 = local_23;
            int _e662 = large.inner[_e660];
            local_91 = _e662;
            break;
        }
    }
    int _e665 = local_91;
    local_24 = _e665;
    int _e667 = local_24;
    type_9 _e668 = output;
    local_92 = _e668;
    uint _e674 = local_92.inner[0];
    local_93 = static_cast<uint>(_e674);
    uint _e678 = local_92.inner[1];
    local_94 = static_cast<uint>(_e678);
    uint _e682 = local_92.inner[2];
    local_95 = static_cast<uint>(_e682);
    output_1[static_cast<uint>(base + 4u)] = _e667;
    int _e686 = optional;
    type_9 _e687 = output;
    local_96 = _e687;
    uint _e693 = local_96.inner[0];
    local_97 = static_cast<uint>(_e693);
    uint _e697 = local_96.inner[1];
    local_98 = static_cast<uint>(_e697);
    uint _e701 = local_96.inner[2];
    local_99 = static_cast<uint>(_e701);
    output_1[static_cast<uint>(base + 5u)] = _e686;
    type_9 _e706 = roundtrip;
    index_8 = uint {};
    local_25 = uint {};
    local_26 = int {};
    view_9 = _e706;
    index_8 = static_cast<uint>(0);
    type_9 _e718 = view_9;
    uint _e719 = index_8;
    local_25 = _e719;
    local_100 = _e718;
    uint _e723 = local_100.inner[0];
    uint _e726 = local_100.inner[1];
    local_101 = static_cast<uint>(_e726);
    uint _e730 = local_100.inner[2];
    local_102 = static_cast<uint>(_e730);
    switch(static_cast<uint>(_e723)) {
        case 4u: {
            uint _e733 = local_25;
            int _e735 = small.inner[_e733];
            local_103 = _e735;
            break;
        }
        default: {
            uint _e737 = local_25;
            int _e739 = large.inner[_e737];
            local_103 = _e739;
            break;
        }
    }
    int _e742 = local_103;
    local_26 = _e742;
    int _e744 = local_26;
    type_9 _e745 = output;
    local_104 = _e745;
    uint _e751 = local_104.inner[0];
    local_105 = static_cast<uint>(_e751);
    uint _e755 = local_104.inner[1];
    local_106 = static_cast<uint>(_e755);
    uint _e759 = local_104.inner[2];
    local_107 = static_cast<uint>(_e759);
    output_1[static_cast<uint>(base + 6u)] = _e744;
    type_9 _e763 = nullable;
    local_108 = _e763;
    uint _e766 = local_108.inner[0];
    type_9 _e769 = output;
    local_109 = _e769;
    uint _e776 = local_109.inner[0];
    local_110 = static_cast<uint>(_e776);
    uint _e780 = local_109.inner[1];
    local_111 = static_cast<uint>(_e780);
    uint _e784 = local_109.inner[2];
    local_112 = static_cast<uint>(_e784);
    output_1[static_cast<uint>(base + 7u)] = static_cast<int>(_e766 != 1u);
    type_9 _e788 = output;
    local_113 = _e788;
    uint _e794 = local_113.inner[0];
    local_114 = static_cast<uint>(_e794);
    uint _e798 = local_113.inner[1];
    local_115 = static_cast<uint>(_e798);
    uint _e802 = local_113.inner[2];
    local_116 = static_cast<uint>(_e802);
    output_1[static_cast<uint>(base + 8u)] = row_first;
    type_9 _e806 = output;
    local_117 = _e806;
    uint _e812 = local_117.inner[0];
    local_118 = static_cast<uint>(_e812);
    uint _e816 = local_117.inner[1];
    local_119 = static_cast<uint>(_e816);
    uint _e820 = local_117.inner[2];
    local_120 = static_cast<uint>(_e820);
    output_1[static_cast<uint>(base + 9u)] = row_second;
    type_9 _e824 = elements;
    local_121 = _e824;
    uint _e827 = local_121.inner[0];
    local_122 = static_cast<uint>(_e827);
    uint _e831 = local_121.inner[1];
    uint _e834 = local_121.inner[2];
    int _e838 = pairs.inner[static_cast<uint>(_e834)].inner[static_cast<uint>(_e831)];
    type_9 _e839 = output;
    local_123 = _e839;
    uint _e845 = local_123.inner[0];
    local_124 = static_cast<uint>(_e845);
    uint _e849 = local_123.inner[1];
    local_125 = static_cast<uint>(_e849);
    uint _e853 = local_123.inner[2];
    local_126 = static_cast<uint>(_e853);
    output_1[static_cast<uint>(base + 10u)] = _e838;
    type_9 _e857 = view;
    index_9 = uint {};
    local_27 = uint {};
    local_28 = int {};
    view_10 = _e857;
    index_9 = static_cast<uint>(1);
    type_9 _e869 = view_10;
    uint _e870 = index_9;
    local_27 = _e870;
    local_127 = _e869;
    uint _e874 = local_127.inner[0];
    uint _e877 = local_127.inner[1];
    local_128 = static_cast<uint>(_e877);
    uint _e881 = local_127.inner[2];
    local_129 = static_cast<uint>(_e881);
    switch(static_cast<uint>(_e874)) {
        case 4u: {
            uint _e884 = local_27;
            int _e886 = small.inner[_e884];
            local_130 = _e886;
            break;
        }
        default: {
            uint _e888 = local_27;
            int _e890 = large.inner[_e888];
            local_130 = _e890;
            break;
        }
    }
    int _e893 = local_130;
    local_28 = _e893;
    int _e895 = local_28;
    type_9 _e896 = output;
    local_131 = _e896;
    uint _e902 = local_131.inner[0];
    local_132 = static_cast<uint>(_e902);
    uint _e906 = local_131.inner[1];
    local_133 = static_cast<uint>(_e906);
    uint _e910 = local_131.inner[2];
    local_134 = static_cast<uint>(_e910);
    output_1[static_cast<uint>(base + 11u)] = _e895;
}
