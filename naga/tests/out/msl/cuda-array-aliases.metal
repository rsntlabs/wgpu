// language: metal2.4
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

struct type_1 {
    int inner[3];
};
struct type_2 {
    type_1 inner[2];
};
struct dim3_ {
    uint x;
    uint y;
    uint z;
};
struct type_4 {
    dim3_ inner[2];
};
struct Packet_cuda_record_0_ {
    type_1 values;
    int marker;
};
typedef type_1 type_5[1];
typedef uint type_6[1];
struct type_7 {
    uint value;
    char _pad1[12];
};
struct type_9 {
    uint inner[2];
};

struct array_aliasesInput {
};
[[max_total_threads_per_threadgroup(4)]] kernel void array_aliases(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_5 const& input_1 [[buffer(0)]]
, device type_6& output_1 [[buffer(1)]]
, constant type_7& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_9 input = {};
    type_9 output = {};
    type_1 row = {};
    uint local = {};
    type_1 frozen = {};
    uint local_1 = {};
    type_2 matrix_ = {};
    uint local_2 = {};
    uint local_3 = {};
    Packet_cuda_record_0_ packet = {};
    uint local_4 = {};
    type_4 shapes = {};
    type_4 local_5 = {};
    uint local_6 = {};
    type_2 inferred = {};
    uint local_7 = {};
    uint local_8 = {};
    uint local_9 = {};
    type_9 selected = {};
    uint local_10 = {};
    type_9 values = {};
    uint local_11 = {};
    uint local_12 = {};
    int local_13 = {};
    int local_14 = {};
    type_9 rows = {};
    uint local_15 = {};
    uint local_16 = {};
    uint local_17 = {};
    uint local_18 = {};
    int local_19 = {};
    int local_20 = {};
    type_9 rows_1 = {};
    uint local_21 = {};
    uint local_22 = {};
    uint local_23 = {};
    uint local_24 = {};
    int local_25 = {};
    int local_26 = {};
    type_9 local_27 = {};
    uint local_28 = {};
    type_9 local_29 = {};
    uint local_30 = {};
    type_9 local_31 = {};
    uint local_32 = {};
    type_9 local_33 = {};
    uint local_34 = {};
    type_9 local_35 = {};
    uint local_36 = {};
    type_9 local_37 = {};
    uint local_38 = {};
    type_9 local_39 = {};
    uint local_40 = {};
    type_9 local_41 = {};
    uint local_42 = {};
    type_9 local_43 = {};
    uint local_44 = {};
    type_9 local_45 = {};
    uint local_46 = {};
    type_9 local_47 = {};
    uint local_48 = {};
    type_9 local_49 = {};
    uint local_50 = {};
    type_9 local_51 = {};
    uint local_52 = {};
    type_9 local_53 = {};
    uint local_54 = {};
    type_9 local_55 = {};
    uint local_56 = {};
    type_9 local_57 = {};
    uint local_58 = {};
    type_9 local_59 = {};
    uint local_60 = {};
    type_9 local_61 = {};
    uint local_62 = {};
    type_9 local_63 = {};
    uint local_64 = {};
    type_9 local_65 = {};
    uint local_66 = {};
    type_9 local_67 = {};
    uint local_68 = {};
    type_9 local_69 = {};
    uint local_70 = {};
    type_9 local_71 = {};
    uint local_72 = {};
    type_9 local_73 = {};
    uint local_74 = {};
    type_9 local_75 = {};
    uint local_76 = {};
    type_9 local_77 = {};
    uint local_78 = {};
    type_9 local_79 = {};
    uint local_80 = {};
    type_9 local_81 = {};
    uint local_82 = {};
    type_9 local_83 = {};
    uint local_84 = {};
    type_9 local_85 = {};
    uint local_86 = {};
    type_9 local_87 = {};
    uint local_88 = {};
    type_9 local_89 = {};
    uint local_90 = {};
    type_9 local_91 = {};
    uint local_92 = {};
    type_9 local_93 = {};
    uint local_94 = {};
    type_9 local_95 = {};
    uint local_96 = {};
    type_9 local_97 = {};
    uint local_98 = {};
    type_9 local_99 = {};
    uint local_100 = {};
    type_9 local_101 = {};
    uint local_102 = {};
    type_9 local_103 = {};
    uint local_104 = {};
    type_9 local_105 = {};
    uint local_106 = {};
    type_9 local_107 = {};
    uint local_108 = {};
    type_9 local_109 = {};
    uint local_110 = {};
    input = type_9 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    output = type_9 {};
    output.inner[0] = 3u;
    output.inner[1] = 0u;
    uint count_1 = count.value;
    uint index = (blockIdx.x * 4u) + threadIdx.x;
    if (index >= count_1) {
        return;
    }
    type_9 _e24 = input;
    type_9 _e27 = input;
    local_27 = _e24;
    uint _e32 = local_27.inner[1];
    local_27.inner[1] = _e32 + index;
    uint _e36 = local_27.inner[0];
    local_28 = static_cast<uint>(_e36);
    uint _e40 = local_27.inner[1];
    int _e45 = input_1[static_cast<uint>(_e40)].inner[static_cast<uint>(0)];
    local_29 = _e27;
    uint _e48 = local_29.inner[1];
    local_29.inner[1] = _e48 + index;
    uint _e52 = local_29.inner[0];
    local_30 = static_cast<uint>(_e52);
    uint _e56 = local_29.inner[1];
    int _e60 = input_1[static_cast<uint>(_e56)].inner[static_cast<uint>(1)];
    type_9 _e62 = input;
    local_31 = _e62;
    uint _e67 = local_31.inner[1];
    local_31.inner[1] = _e67 + index;
    uint _e71 = local_31.inner[0];
    local_32 = static_cast<uint>(_e71);
    uint _e75 = local_31.inner[1];
    int _e79 = input_1[static_cast<uint>(_e75)].inner[static_cast<uint>(2)];
    int value = ((_e45 ^ _e60) ^ _e79) & 255;
    row.inner[0] = value;
    row.inner[1] = as_type<int>(as_type<uint>(value) + as_type<uint>(1));
    local = 2u;
    uint2 loop_bound = uint2(4294967295u);
    bool loop_init = true;
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        if (!loop_init) {
            uint _e95 = local;
            local = _e95 + 1u;
        }
        loop_init = false;
        uint _e90 = local;
        if (_e90 >= 3u) {
            break;
        }
        row.inner[_e90] = int {};
    }
    frozen.inner[0] = as_type<int>(as_type<uint>(value) + as_type<uint>(7));
    frozen.inner[1] = as_type<int>(as_type<uint>(value) + as_type<uint>(8));
    local_1 = 2u;
    uint2 loop_bound_1 = uint2(4294967295u);
    bool loop_init_1 = true;
    while(true) {
        if (metal::all(loop_bound_1 == uint2(0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        if (!loop_init_1) {
            uint _e112 = local_1;
            local_1 = _e112 + 1u;
        }
        loop_init_1 = false;
        uint _e107 = local_1;
        if (_e107 >= 3u) {
            break;
        }
        frozen.inner[_e107] = int {};
    }
    matrix_.inner[0].inner[0] = as_type<int>(as_type<uint>(value) + as_type<uint>(2));
    local_2 = 1u;
    uint2 loop_bound_2 = uint2(4294967295u);
    bool loop_init_2 = true;
    while(true) {
        if (metal::all(loop_bound_2 == uint2(0u))) { break; }
        loop_bound_2 -= uint2(loop_bound_2.y == 0u, 1u);
        if (!loop_init_2) {
            uint _e127 = local_2;
            local_2 = _e127 + 1u;
        }
        loop_init_2 = false;
        uint _e122 = local_2;
        if (_e122 >= 3u) {
            break;
        }
        matrix_.inner[0].inner[_e122] = int {};
    }
    matrix_.inner[1].inner[0] = as_type<int>(as_type<uint>(value) + as_type<uint>(3));
    matrix_.inner[1].inner[1] = as_type<int>(as_type<uint>(value) + as_type<uint>(4));
    local_3 = 2u;
    uint2 loop_bound_3 = uint2(4294967295u);
    bool loop_init_3 = true;
    while(true) {
        if (metal::all(loop_bound_3 == uint2(0u))) { break; }
        loop_bound_3 -= uint2(loop_bound_3.y == 0u, 1u);
        if (!loop_init_3) {
            uint _e144 = local_3;
            local_3 = _e144 + 1u;
        }
        loop_init_3 = false;
        uint _e139 = local_3;
        if (_e139 >= 3u) {
            break;
        }
        matrix_.inner[1].inner[_e139] = int {};
    }
    packet.values.inner[0] = as_type<int>(as_type<uint>(value) + as_type<uint>(5));
    packet.values.inner[1] = as_type<int>(as_type<uint>(value) + as_type<uint>(6));
    local_4 = 2u;
    uint2 loop_bound_4 = uint2(4294967295u);
    bool loop_init_4 = true;
    while(true) {
        if (metal::all(loop_bound_4 == uint2(0u))) { break; }
        loop_bound_4 -= uint2(loop_bound_4.y == 0u, 1u);
        if (!loop_init_4) {
            uint _e162 = local_4;
            local_4 = _e162 + 1u;
        }
        loop_init_4 = false;
        uint _e157 = local_4;
        if (_e157 >= 3u) {
            break;
        }
        packet.values.inner[_e157] = int {};
    }
    packet.marker = as_type<int>(as_type<uint>(value) + as_type<uint>(7));
    local_6 = 0u;
    uint2 loop_bound_5 = uint2(4294967295u);
    bool loop_init_5 = true;
    while(true) {
        if (metal::all(loop_bound_5 == uint2(0u))) { break; }
        loop_bound_5 -= uint2(loop_bound_5.y == 0u, 1u);
        if (!loop_init_5) {
            uint _e179 = local_6;
            local_6 = _e179 + 1u;
        }
        loop_init_5 = false;
        uint _e174 = local_6;
        if (_e174 >= 2u) {
            break;
        }
        local_5.inner[_e174] = dim3_ {1u, 1u, 1u};
    }
    type_4 _e183 = local_5;
    shapes = _e183;
    inferred.inner[0].inner[0] = as_type<int>(as_type<uint>(value) + as_type<uint>(10));
    local_7 = 1u;
    uint2 loop_bound_6 = uint2(4294967295u);
    bool loop_init_6 = true;
    while(true) {
        if (metal::all(loop_bound_6 == uint2(0u))) { break; }
        loop_bound_6 -= uint2(loop_bound_6.y == 0u, 1u);
        if (!loop_init_6) {
            uint _e197 = local_7;
            local_7 = _e197 + 1u;
        }
        loop_init_6 = false;
        uint _e192 = local_7;
        if (_e192 >= 3u) {
            break;
        }
        inferred.inner[0].inner[_e192] = int {};
    }
    inferred.inner[1].inner[0] = as_type<int>(as_type<uint>(value) + as_type<uint>(11));
    inferred.inner[1].inner[1] = as_type<int>(as_type<uint>(value) + as_type<uint>(12));
    local_8 = 2u;
    uint2 loop_bound_7 = uint2(4294967295u);
    bool loop_init_7 = true;
    while(true) {
        if (metal::all(loop_bound_7 == uint2(0u))) { break; }
        loop_bound_7 -= uint2(loop_bound_7.y == 0u, 1u);
        if (!loop_init_7) {
            uint _e214 = local_8;
            local_8 = _e214 + 1u;
        }
        loop_init_7 = false;
        uint _e209 = local_8;
        if (_e209 >= 3u) {
            break;
        }
        inferred.inner[1].inner[_e209] = int {};
    }
    local_11 = uint {};
    local_12 = uint {};
    local_13 = int {};
    local_14 = int {};
    values = type_9 {};
    values.inner[0] = 4u;
    values.inner[1] = 0u;
    type_9 _e232 = values;
    local_11 = static_cast<uint>(1);
    local_33 = _e232;
    uint _e237 = local_11;
    uint _e239 = local_33.inner[1];
    local_33.inner[1] = _e239 + _e237;
    uint _e243 = local_33.inner[0];
    local_34 = static_cast<uint>(_e243);
    uint _e247 = local_33.inner[1];
    uint _e248 = static_cast<uint>(_e247);
    int _e250 = row.inner[_e248];
    local_13 = _e250;
    int _e252 = local_13;
    row.inner[_e248] = as_type<int>(as_type<uint>(_e252) + as_type<uint>(4));
    type_9 _e256 = values;
    local_12 = static_cast<uint>(1);
    local_35 = _e256;
    uint _e261 = local_12;
    uint _e263 = local_35.inner[1];
    local_35.inner[1] = _e263 + _e261;
    uint _e267 = local_35.inner[0];
    local_36 = static_cast<uint>(_e267);
    uint _e271 = local_35.inner[1];
    int _e274 = row.inner[static_cast<uint>(_e271)];
    local_14 = _e274;
    int changed = local_14;
    local_9 = static_cast<uint>(0);
    selected = type_9 {};
    selected.inner[0] = 5u;
    selected.inner[1] = 0u;
    uint _e286 = local_9;
    uint _e288 = selected.inner[1];
    selected.inner[1] = _e288 + _e286;
    uint _e293 = selected.inner[1];
    selected.inner[1] = _e293 + 1u;
    type_9 _e299 = selected;
    local_10 = static_cast<uint>(0);
    local_37 = _e299;
    uint _e306 = local_10;
    uint _e308 = local_37.inner[1];
    local_37.inner[1] = _e308 + _e306;
    uint _e312 = local_37.inner[0];
    local_38 = static_cast<uint>(_e312);
    uint _e316 = local_37.inner[1];
    matrix_.inner[static_cast<uint>(_e316)].inner[static_cast<uint>(2)] = as_type<int>(as_type<uint>(value) + as_type<uint>(13));
    local_15 = uint {};
    local_16 = uint {};
    local_17 = uint {};
    local_18 = uint {};
    local_19 = int {};
    local_20 = int {};
    rows = type_9 {};
    rows.inner[0] = 5u;
    rows.inner[1] = 0u;
    type_9 _e339 = rows;
    local_15 = static_cast<uint>(0);
    local_16 = static_cast<uint>(0);
    type_9 _e346 = rows;
    local_17 = static_cast<uint>(1);
    local_18 = static_cast<uint>(2);
    local_39 = _e339;
    uint _e354 = local_15;
    uint _e356 = local_39.inner[1];
    local_39.inner[1] = _e356 + _e354;
    uint _e360 = local_39.inner[0];
    local_40 = static_cast<uint>(_e360);
    uint _e364 = local_39.inner[1];
    uint _e367 = local_16;
    int _e369 = matrix_.inner[static_cast<uint>(_e364)].inner[_e367];
    local_19 = _e369;
    int _e371 = local_19;
    local_41 = _e346;
    uint _e373 = local_17;
    uint _e375 = local_41.inner[1];
    local_41.inner[1] = _e375 + _e373;
    uint _e379 = local_41.inner[0];
    local_42 = static_cast<uint>(_e379);
    uint _e383 = local_41.inner[1];
    uint _e386 = local_18;
    int _e388 = matrix_.inner[static_cast<uint>(_e383)].inner[_e386];
    local_20 = _e388;
    int _e390 = local_20;
    int total = as_type<int>(as_type<uint>(_e371) + as_type<uint>(_e390));
    local_21 = uint {};
    local_22 = uint {};
    local_23 = uint {};
    local_24 = uint {};
    local_25 = int {};
    local_26 = int {};
    rows_1 = type_9 {};
    rows_1.inner[0] = 5u;
    rows_1.inner[1] = 0u;
    type_9 _e411 = rows_1;
    local_21 = static_cast<uint>(1);
    local_22 = static_cast<uint>(0);
    type_9 _e418 = rows_1;
    local_23 = static_cast<uint>(1);
    local_24 = static_cast<uint>(1);
    local_43 = _e411;
    uint _e426 = local_21;
    uint _e428 = local_43.inner[1];
    local_43.inner[1] = _e428 + _e426;
    uint _e432 = local_43.inner[0];
    local_44 = static_cast<uint>(_e432);
    uint _e436 = local_43.inner[1];
    uint _e439 = local_22;
    int _e441 = matrix_.inner[static_cast<uint>(_e436)].inner[_e439];
    local_25 = _e441;
    int _e443 = local_25;
    local_45 = _e418;
    uint _e445 = local_23;
    uint _e447 = local_45.inner[1];
    local_45.inner[1] = _e447 + _e445;
    uint _e451 = local_45.inner[0];
    local_46 = static_cast<uint>(_e451);
    uint _e455 = local_45.inner[1];
    uint _e458 = local_24;
    int _e460 = matrix_.inner[static_cast<uint>(_e455)].inner[_e458];
    local_26 = _e460;
    int _e462 = local_26;
    int outer = as_type<int>(as_type<uint>(_e443) + as_type<uint>(_e462));
    int marker = as_type<int>(as_type<uint>(value) + as_type<uint>(9));
    uint base = (index + 1u) * 32u;
    int _e472 = row.inner[0];
    type_9 _e475 = output;
    local_47 = _e475;
    uint _e478 = local_47.inner[1];
    local_47.inner[1] = _e478 + base;
    uint _e482 = local_47.inner[0];
    local_48 = static_cast<uint>(_e482);
    uint _e486 = local_47.inner[1];
    output_1[static_cast<uint>(_e486)] = static_cast<uint>(_e472);
    int _e492 = row.inner[1];
    type_9 _e494 = output;
    local_49 = _e494;
    uint _e500 = local_49.inner[1];
    local_49.inner[1] = _e500 + static_cast<uint>(base + 1u);
    uint _e504 = local_49.inner[0];
    local_50 = static_cast<uint>(_e504);
    uint _e508 = local_49.inner[1];
    output_1[static_cast<uint>(_e508)] = static_cast<uint>(_e492);
    int _e513 = row.inner[2];
    type_9 _e515 = output;
    local_51 = _e515;
    uint _e521 = local_51.inner[1];
    local_51.inner[1] = _e521 + static_cast<uint>(base + 2u);
    uint _e525 = local_51.inner[0];
    local_52 = static_cast<uint>(_e525);
    uint _e529 = local_51.inner[1];
    output_1[static_cast<uint>(_e529)] = static_cast<uint>(_e513);
    type_9 _e533 = output;
    local_53 = _e533;
    uint _e539 = local_53.inner[1];
    local_53.inner[1] = _e539 + static_cast<uint>(base + 3u);
    uint _e543 = local_53.inner[0];
    local_54 = static_cast<uint>(_e543);
    uint _e547 = local_53.inner[1];
    output_1[static_cast<uint>(_e547)] = static_cast<uint>(changed);
    int _e552 = frozen.inner[0];
    type_9 _e554 = output;
    local_55 = _e554;
    uint _e560 = local_55.inner[1];
    local_55.inner[1] = _e560 + static_cast<uint>(base + 4u);
    uint _e564 = local_55.inner[0];
    local_56 = static_cast<uint>(_e564);
    uint _e568 = local_55.inner[1];
    output_1[static_cast<uint>(_e568)] = static_cast<uint>(_e552);
    int _e573 = frozen.inner[1];
    type_9 _e575 = output;
    local_57 = _e575;
    uint _e581 = local_57.inner[1];
    local_57.inner[1] = _e581 + static_cast<uint>(base + 5u);
    uint _e585 = local_57.inner[0];
    local_58 = static_cast<uint>(_e585);
    uint _e589 = local_57.inner[1];
    output_1[static_cast<uint>(_e589)] = static_cast<uint>(_e573);
    int _e594 = frozen.inner[2];
    type_9 _e596 = output;
    local_59 = _e596;
    uint _e602 = local_59.inner[1];
    local_59.inner[1] = _e602 + static_cast<uint>(base + 6u);
    uint _e606 = local_59.inner[0];
    local_60 = static_cast<uint>(_e606);
    uint _e610 = local_59.inner[1];
    output_1[static_cast<uint>(_e610)] = static_cast<uint>(_e594);
    int _e617 = matrix_.inner[0].inner[0];
    type_9 _e619 = output;
    local_61 = _e619;
    uint _e625 = local_61.inner[1];
    local_61.inner[1] = _e625 + static_cast<uint>(base + 7u);
    uint _e629 = local_61.inner[0];
    local_62 = static_cast<uint>(_e629);
    uint _e633 = local_61.inner[1];
    output_1[static_cast<uint>(_e633)] = static_cast<uint>(_e617);
    int _e640 = matrix_.inner[0].inner[1];
    type_9 _e642 = output;
    local_63 = _e642;
    uint _e648 = local_63.inner[1];
    local_63.inner[1] = _e648 + static_cast<uint>(base + 8u);
    uint _e652 = local_63.inner[0];
    local_64 = static_cast<uint>(_e652);
    uint _e656 = local_63.inner[1];
    output_1[static_cast<uint>(_e656)] = static_cast<uint>(_e640);
    int _e663 = matrix_.inner[0].inner[2];
    type_9 _e665 = output;
    local_65 = _e665;
    uint _e671 = local_65.inner[1];
    local_65.inner[1] = _e671 + static_cast<uint>(base + 9u);
    uint _e675 = local_65.inner[0];
    local_66 = static_cast<uint>(_e675);
    uint _e679 = local_65.inner[1];
    output_1[static_cast<uint>(_e679)] = static_cast<uint>(_e663);
    int _e686 = matrix_.inner[1].inner[0];
    type_9 _e688 = output;
    local_67 = _e688;
    uint _e694 = local_67.inner[1];
    local_67.inner[1] = _e694 + static_cast<uint>(base + 10u);
    uint _e698 = local_67.inner[0];
    local_68 = static_cast<uint>(_e698);
    uint _e702 = local_67.inner[1];
    output_1[static_cast<uint>(_e702)] = static_cast<uint>(_e686);
    int _e709 = matrix_.inner[1].inner[1];
    type_9 _e711 = output;
    local_69 = _e711;
    uint _e717 = local_69.inner[1];
    local_69.inner[1] = _e717 + static_cast<uint>(base + 11u);
    uint _e721 = local_69.inner[0];
    local_70 = static_cast<uint>(_e721);
    uint _e725 = local_69.inner[1];
    output_1[static_cast<uint>(_e725)] = static_cast<uint>(_e709);
    int _e732 = matrix_.inner[1].inner[2];
    type_9 _e734 = output;
    local_71 = _e734;
    uint _e740 = local_71.inner[1];
    local_71.inner[1] = _e740 + static_cast<uint>(base + 12u);
    uint _e744 = local_71.inner[0];
    local_72 = static_cast<uint>(_e744);
    uint _e748 = local_71.inner[1];
    output_1[static_cast<uint>(_e748)] = static_cast<uint>(_e732);
    type_9 _e752 = output;
    local_73 = _e752;
    uint _e758 = local_73.inner[1];
    local_73.inner[1] = _e758 + static_cast<uint>(base + 13u);
    uint _e762 = local_73.inner[0];
    local_74 = static_cast<uint>(_e762);
    uint _e766 = local_73.inner[1];
    output_1[static_cast<uint>(_e766)] = static_cast<uint>(total);
    type_9 _e770 = output;
    local_75 = _e770;
    uint _e776 = local_75.inner[1];
    local_75.inner[1] = _e776 + static_cast<uint>(base + 14u);
    uint _e780 = local_75.inner[0];
    local_76 = static_cast<uint>(_e780);
    uint _e784 = local_75.inner[1];
    output_1[static_cast<uint>(_e784)] = static_cast<uint>(outer);
    int _e790 = packet.values.inner[0];
    type_9 _e792 = output;
    local_77 = _e792;
    uint _e798 = local_77.inner[1];
    local_77.inner[1] = _e798 + static_cast<uint>(base + 15u);
    uint _e802 = local_77.inner[0];
    local_78 = static_cast<uint>(_e802);
    uint _e806 = local_77.inner[1];
    output_1[static_cast<uint>(_e806)] = static_cast<uint>(_e790);
    int _e812 = packet.values.inner[1];
    type_9 _e814 = output;
    local_79 = _e814;
    uint _e820 = local_79.inner[1];
    local_79.inner[1] = _e820 + static_cast<uint>(base + 16u);
    uint _e824 = local_79.inner[0];
    local_80 = static_cast<uint>(_e824);
    uint _e828 = local_79.inner[1];
    output_1[static_cast<uint>(_e828)] = static_cast<uint>(_e812);
    int _e834 = packet.values.inner[2];
    type_9 _e836 = output;
    local_81 = _e836;
    uint _e842 = local_81.inner[1];
    local_81.inner[1] = _e842 + static_cast<uint>(base + 17u);
    uint _e846 = local_81.inner[0];
    local_82 = static_cast<uint>(_e846);
    uint _e850 = local_81.inner[1];
    output_1[static_cast<uint>(_e850)] = static_cast<uint>(_e834);
    int _e854 = packet.marker;
    type_9 _e856 = output;
    local_83 = _e856;
    uint _e862 = local_83.inner[1];
    local_83.inner[1] = _e862 + static_cast<uint>(base + 18u);
    uint _e866 = local_83.inner[0];
    local_84 = static_cast<uint>(_e866);
    uint _e870 = local_83.inner[1];
    output_1[static_cast<uint>(_e870)] = static_cast<uint>(_e854);
    uint _e876 = shapes.inner[0].x;
    type_9 _e877 = output;
    local_85 = _e877;
    uint _e883 = local_85.inner[1];
    local_85.inner[1] = _e883 + static_cast<uint>(base + 19u);
    uint _e887 = local_85.inner[0];
    local_86 = static_cast<uint>(_e887);
    uint _e891 = local_85.inner[1];
    output_1[static_cast<uint>(_e891)] = _e876;
    uint _e897 = shapes.inner[0].y;
    type_9 _e898 = output;
    local_87 = _e898;
    uint _e904 = local_87.inner[1];
    local_87.inner[1] = _e904 + static_cast<uint>(base + 20u);
    uint _e908 = local_87.inner[0];
    local_88 = static_cast<uint>(_e908);
    uint _e912 = local_87.inner[1];
    output_1[static_cast<uint>(_e912)] = _e897;
    uint _e918 = shapes.inner[0].z;
    type_9 _e919 = output;
    local_89 = _e919;
    uint _e925 = local_89.inner[1];
    local_89.inner[1] = _e925 + static_cast<uint>(base + 21u);
    uint _e929 = local_89.inner[0];
    local_90 = static_cast<uint>(_e929);
    uint _e933 = local_89.inner[1];
    output_1[static_cast<uint>(_e933)] = _e918;
    uint _e939 = shapes.inner[1].x;
    type_9 _e940 = output;
    local_91 = _e940;
    uint _e946 = local_91.inner[1];
    local_91.inner[1] = _e946 + static_cast<uint>(base + 22u);
    uint _e950 = local_91.inner[0];
    local_92 = static_cast<uint>(_e950);
    uint _e954 = local_91.inner[1];
    output_1[static_cast<uint>(_e954)] = _e939;
    uint _e960 = shapes.inner[1].y;
    type_9 _e961 = output;
    local_93 = _e961;
    uint _e967 = local_93.inner[1];
    local_93.inner[1] = _e967 + static_cast<uint>(base + 23u);
    uint _e971 = local_93.inner[0];
    local_94 = static_cast<uint>(_e971);
    uint _e975 = local_93.inner[1];
    output_1[static_cast<uint>(_e975)] = _e960;
    uint _e981 = shapes.inner[1].z;
    type_9 _e982 = output;
    local_95 = _e982;
    uint _e988 = local_95.inner[1];
    local_95.inner[1] = _e988 + static_cast<uint>(base + 24u);
    uint _e992 = local_95.inner[0];
    local_96 = static_cast<uint>(_e992);
    uint _e996 = local_95.inner[1];
    output_1[static_cast<uint>(_e996)] = _e981;
    int _e1003 = inferred.inner[0].inner[0];
    type_9 _e1005 = output;
    local_97 = _e1005;
    uint _e1011 = local_97.inner[1];
    local_97.inner[1] = _e1011 + static_cast<uint>(base + 25u);
    uint _e1015 = local_97.inner[0];
    local_98 = static_cast<uint>(_e1015);
    uint _e1019 = local_97.inner[1];
    output_1[static_cast<uint>(_e1019)] = static_cast<uint>(_e1003);
    int _e1026 = inferred.inner[0].inner[1];
    type_9 _e1028 = output;
    local_99 = _e1028;
    uint _e1034 = local_99.inner[1];
    local_99.inner[1] = _e1034 + static_cast<uint>(base + 26u);
    uint _e1038 = local_99.inner[0];
    local_100 = static_cast<uint>(_e1038);
    uint _e1042 = local_99.inner[1];
    output_1[static_cast<uint>(_e1042)] = static_cast<uint>(_e1026);
    int _e1049 = inferred.inner[0].inner[2];
    type_9 _e1051 = output;
    local_101 = _e1051;
    uint _e1057 = local_101.inner[1];
    local_101.inner[1] = _e1057 + static_cast<uint>(base + 27u);
    uint _e1061 = local_101.inner[0];
    local_102 = static_cast<uint>(_e1061);
    uint _e1065 = local_101.inner[1];
    output_1[static_cast<uint>(_e1065)] = static_cast<uint>(_e1049);
    int _e1072 = inferred.inner[1].inner[0];
    type_9 _e1074 = output;
    local_103 = _e1074;
    uint _e1080 = local_103.inner[1];
    local_103.inner[1] = _e1080 + static_cast<uint>(base + 28u);
    uint _e1084 = local_103.inner[0];
    local_104 = static_cast<uint>(_e1084);
    uint _e1088 = local_103.inner[1];
    output_1[static_cast<uint>(_e1088)] = static_cast<uint>(_e1072);
    int _e1095 = inferred.inner[1].inner[1];
    type_9 _e1097 = output;
    local_105 = _e1097;
    uint _e1103 = local_105.inner[1];
    local_105.inner[1] = _e1103 + static_cast<uint>(base + 29u);
    uint _e1107 = local_105.inner[0];
    local_106 = static_cast<uint>(_e1107);
    uint _e1111 = local_105.inner[1];
    output_1[static_cast<uint>(_e1111)] = static_cast<uint>(_e1095);
    int _e1118 = inferred.inner[1].inner[2];
    type_9 _e1120 = output;
    local_107 = _e1120;
    uint _e1126 = local_107.inner[1];
    local_107.inner[1] = _e1126 + static_cast<uint>(base + 30u);
    uint _e1130 = local_107.inner[0];
    local_108 = static_cast<uint>(_e1130);
    uint _e1134 = local_107.inner[1];
    output_1[static_cast<uint>(_e1134)] = static_cast<uint>(_e1118);
    type_9 _e1138 = output;
    local_109 = _e1138;
    uint _e1144 = local_109.inner[1];
    local_109.inner[1] = _e1144 + static_cast<uint>(base + 31u);
    uint _e1148 = local_109.inner[0];
    local_110 = static_cast<uint>(_e1148);
    uint _e1152 = local_109.inner[1];
    output_1[static_cast<uint>(_e1152)] = static_cast<uint>(marker);
}
