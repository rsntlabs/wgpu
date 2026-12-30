// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
};

struct type_1 {
    uint inner[2];
};
struct dim3_ {
    uint x;
    uint y;
    uint z;
};
struct Leaf_cuda_record_0_ {
    type_1 values;
    dim3_ shape;
};
struct type_2 {
    Leaf_cuda_record_0_ inner[2];
};
struct Record_cuda_record_1_ {
    uint tag;
    type_2 leaves;
    char _pad2[4];
    metal::int2 pair;
};
struct uint3_ {
    uint x;
    uint y;
    uint z;
};
typedef uint type_4[1];

kernel void class_value_construction(
  device type_4& output [[user(fake0)]]
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    metal::int2 pair_source = {};
    metal::int2 pair_functional = {};
    metal::int2 pair_named = {};
    metal::int2 pair_c_style = {};
    metal::int2 pair_empty = {};
    uint3_ triple_source = {};
    uint3_ triple_functional = {};
    uint3_ triple_named = {};
    uint3_ triple_c_style = {};
    uint3_ triple_empty = {};
    Record_cuda_record_1_ record_source = {};
    Record_cuda_record_1_ record_functional = {};
    Record_cuda_record_1_ record_named = {};
    Record_cuda_record_1_ record_c_style = {};
    Record_cuda_record_1_ record_empty = {};
    type_2 local = {};
    uint local_1 = {};
    uint counter = {};
    Record_cuda_record_1_ first = {};
    Record_cuda_record_1_ second = {};
    Record_cuda_record_1_ third = {};
    Record_cuda_record_1_ fourth = {};
    Record_cuda_record_1_ first_snapshot = {};
    metal::int2 effect_pair = {};
    Record_cuda_record_1_ local_2 = {};
    Record_cuda_record_1_ local_3 = {};
    Record_cuda_record_1_ local_4 = {};
    metal::int2 local_5 = {};
    metal::int2 local_6 = {};
    metal::int2 local_7 = {};
    uint3_ local_8 = {};
    uint3_ local_9 = {};
    uint3_ local_10 = {};
    Record_cuda_record_1_ value = {};
    type_2 local_11 = {};
    uint local_12 = {};
    Record_cuda_record_1_ value_1 = {};
    type_2 local_13 = {};
    uint local_14 = {};
    Record_cuda_record_1_ value_2 = {};
    type_2 local_15 = {};
    uint local_16 = {};
    Record_cuda_record_1_ value_3 = {};
    type_2 local_17 = {};
    uint local_18 = {};
    metal::int2 value_4 = {};
    uint local_19 = {};
    uint local_20 = {};
    uint local_21 = {};
    uint local_22 = {};
    uint local_23 = {};
    uint local_24 = {};
    uint local_25 = {};
    uint local_26 = {};
    uint local_27 = {};
    uint local_28 = {};
    uint local_29 = {};
    uint local_30 = {};
    pair_source.x = 61;
    pair_source.y = 67;
    metal::int2 _e5 = pair_source;
    pair_functional = _e5;
    metal::int2 _e7 = pair_source;
    pair_named = _e7;
    metal::int2 _e9 = pair_source;
    pair_c_style = _e9;
    pair_empty = metal::int2 {};
    pair_functional.x = 71;
    pair_named.y = 73;
    pair_c_style.x = 79;
    triple_source.x = 83u;
    triple_source.y = 89u;
    triple_source.z = 97u;
    uint3_ _e26 = triple_source;
    triple_functional = _e26;
    uint3_ _e28 = triple_source;
    triple_named = _e28;
    uint3_ _e30 = triple_source;
    triple_c_style = _e30;
    triple_empty = uint3_ {};
    triple_functional.x = 101u;
    triple_named.y = 103u;
    triple_c_style.z = 107u;
    record_source.tag = 3u;
    record_source.leaves.inner[0].values.inner[0] = 5u;
    record_source.leaves.inner[0].values.inner[1] = 7u;
    record_source.leaves.inner[0].shape = dim3_ {11u, 13u, 17u};
    record_source.leaves.inner[1].values.inner[0] = 19u;
    record_source.leaves.inner[1].values.inner[1] = 23u;
    record_source.leaves.inner[1].shape = dim3_ {29u, 31u, 37u};
    record_source.pair.x = 41;
    record_source.pair.y = 43;
    Record_cuda_record_1_ _e71 = record_source;
    record_functional = _e71;
    Record_cuda_record_1_ _e73 = record_source;
    record_named = _e73;
    Record_cuda_record_1_ _e75 = record_source;
    record_c_style = _e75;
    local_1 = 0u;
    uint2 loop_bound = uint2(4294967295u);
    bool loop_init = true;
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        if (!loop_init) {
            uint _e90 = local_1;
            local_1 = _e90 + 1u;
        }
        loop_init = false;
        uint _e85 = local_1;
        if (_e85 >= 2u) {
            break;
        }
        local.inner[_e85] = Leaf_cuda_record_0_ {type_1 {}, dim3_ {1u, 1u, 1u}};
    }
    type_2 _e94 = local;
    record_empty = Record_cuda_record_1_ {uint {}, _e94, {}, metal::int2 {}};
    record_functional.leaves.inner[0].values.inner[0] = 47u;
    record_named.leaves.inner[1].shape.y = 53u;
    record_c_style.leaves.inner[0].shape.x = 59u;
    counter = 0u;
    value = Record_cuda_record_1_ {};
    local_11 = type_2 {};
    local_12 = uint {};
    uint _e126 = counter;
    counter = _e126 + static_cast<uint>(1);
    local_12 = 0u;
    uint2 loop_bound_1 = uint2(4294967295u);
    bool loop_init_1 = true;
    while(true) {
        if (metal::all(loop_bound_1 == uint2(0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        if (!loop_init_1) {
            uint _e143 = local_12;
            local_12 = _e143 + 1u;
        }
        loop_init_1 = false;
        uint _e138 = local_12;
        if (_e138 >= 2u) {
            break;
        }
        local_11.inner[_e138] = Leaf_cuda_record_0_ {type_1 {}, dim3_ {1u, 1u, 1u}};
    }
    type_2 _e147 = local_11;
    value = Record_cuda_record_1_ {uint {}, _e147, {}, metal::int2 {}};
    uint _e152 = counter;
    value.tag = _e152;
    uint _e154 = counter;
    value.leaves.inner[0].values.inner[0] = _e154 + 10u;
    Record_cuda_record_1_ _e163 = value;
    first = _e163;
    uint _e165 = counter;
    counter = _e165 + static_cast<uint>(1);
    value_1 = Record_cuda_record_1_ {};
    local_13 = type_2 {};
    local_14 = uint {};
    uint _e175 = counter;
    counter = _e175 + static_cast<uint>(1);
    local_14 = 0u;
    uint2 loop_bound_2 = uint2(4294967295u);
    bool loop_init_2 = true;
    while(true) {
        if (metal::all(loop_bound_2 == uint2(0u))) { break; }
        loop_bound_2 -= uint2(loop_bound_2.y == 0u, 1u);
        if (!loop_init_2) {
            uint _e192 = local_14;
            local_14 = _e192 + 1u;
        }
        loop_init_2 = false;
        uint _e187 = local_14;
        if (_e187 >= 2u) {
            break;
        }
        local_13.inner[_e187] = Leaf_cuda_record_0_ {type_1 {}, dim3_ {1u, 1u, 1u}};
    }
    type_2 _e196 = local_13;
    value_1 = Record_cuda_record_1_ {uint {}, _e196, {}, metal::int2 {}};
    uint _e201 = counter;
    value_1.tag = _e201;
    uint _e203 = counter;
    value_1.leaves.inner[0].values.inner[0] = _e203 + 10u;
    Record_cuda_record_1_ _e212 = value_1;
    second = _e212;
    uint _e214 = counter;
    counter = _e214 + static_cast<uint>(1);
    value_2 = Record_cuda_record_1_ {};
    local_15 = type_2 {};
    local_16 = uint {};
    uint _e224 = counter;
    counter = _e224 + static_cast<uint>(1);
    local_16 = 0u;
    uint2 loop_bound_3 = uint2(4294967295u);
    bool loop_init_3 = true;
    while(true) {
        if (metal::all(loop_bound_3 == uint2(0u))) { break; }
        loop_bound_3 -= uint2(loop_bound_3.y == 0u, 1u);
        if (!loop_init_3) {
            uint _e241 = local_16;
            local_16 = _e241 + 1u;
        }
        loop_init_3 = false;
        uint _e236 = local_16;
        if (_e236 >= 2u) {
            break;
        }
        local_15.inner[_e236] = Leaf_cuda_record_0_ {type_1 {}, dim3_ {1u, 1u, 1u}};
    }
    type_2 _e245 = local_15;
    value_2 = Record_cuda_record_1_ {uint {}, _e245, {}, metal::int2 {}};
    uint _e250 = counter;
    value_2.tag = _e250;
    uint _e252 = counter;
    value_2.leaves.inner[0].values.inner[0] = _e252 + 10u;
    Record_cuda_record_1_ _e261 = value_2;
    third = _e261;
    uint _e263 = counter;
    counter = _e263 + static_cast<uint>(1);
    value_3 = Record_cuda_record_1_ {};
    local_17 = type_2 {};
    local_18 = uint {};
    uint _e273 = counter;
    counter = _e273 + static_cast<uint>(1);
    local_18 = 0u;
    uint2 loop_bound_4 = uint2(4294967295u);
    bool loop_init_4 = true;
    while(true) {
        if (metal::all(loop_bound_4 == uint2(0u))) { break; }
        loop_bound_4 -= uint2(loop_bound_4.y == 0u, 1u);
        if (!loop_init_4) {
            uint _e290 = local_18;
            local_18 = _e290 + 1u;
        }
        loop_init_4 = false;
        uint _e285 = local_18;
        if (_e285 >= 2u) {
            break;
        }
        local_17.inner[_e285] = Leaf_cuda_record_0_ {type_1 {}, dim3_ {1u, 1u, 1u}};
    }
    type_2 _e294 = local_17;
    value_3 = Record_cuda_record_1_ {uint {}, _e294, {}, metal::int2 {}};
    uint _e299 = counter;
    value_3.tag = _e299;
    uint _e301 = counter;
    value_3.leaves.inner[0].values.inner[0] = _e301 + 10u;
    Record_cuda_record_1_ _e310 = value_3;
    fourth = _e310;
    Record_cuda_record_1_ _e312 = first;
    first_snapshot = _e312;
    first.tag = 109u;
    first.leaves.inner[0].values.inner[0] = 113u;
    uint _e323 = counter;
    counter = _e323 + static_cast<uint>(1);
    value_4 = metal::int2 {};
    uint _e329 = counter;
    counter = _e329 + static_cast<uint>(1);
    uint _e333 = counter;
    value_4.x = static_cast<int>(_e333);
    uint _e337 = counter;
    value_4.y = static_cast<int>(_e337 + 1u);
    metal::int2 _e342 = value_4;
    effect_pair = _e342;
    int _e345 = pair_source.x;
    output[static_cast<uint>(0)] = static_cast<uint>(_e345);
    int _e352 = pair_functional.x;
    output[static_cast<uint>(1)] = static_cast<uint>(_e352);
    int _e358 = pair_named.y;
    output[static_cast<uint>(2)] = static_cast<uint>(_e358);
    int _e364 = pair_c_style.x;
    output[static_cast<uint>(3)] = static_cast<uint>(_e364);
    int _e370 = pair_functional.y;
    output[static_cast<uint>(4)] = static_cast<uint>(_e370);
    int _e377 = pair_empty.x;
    int _e378 = pair_empty.y;
    output[static_cast<uint>(5)] = static_cast<uint>(as_type<int>(as_type<uint>(_e377) + as_type<uint>(_e378)));
    uint _e385 = triple_source.y;
    output[static_cast<uint>(6)] = _e385;
    uint _e390 = triple_functional.x;
    output[static_cast<uint>(7)] = _e390;
    uint _e395 = triple_named.y;
    output[static_cast<uint>(8)] = _e395;
    uint _e400 = triple_c_style.z;
    output[static_cast<uint>(9)] = _e400;
    uint _e405 = triple_functional.z;
    output[static_cast<uint>(10)] = _e405;
    uint _e411 = triple_empty.x;
    uint _e412 = triple_empty.y;
    uint _e415 = triple_empty.z;
    output[static_cast<uint>(11)] = (_e411 + _e412) + _e415;
    uint _e426 = record_source.leaves.inner[0].values.inner[0];
    output[static_cast<uint>(12)] = _e426;
    uint _e436 = record_functional.leaves.inner[0].values.inner[0];
    output[static_cast<uint>(13)] = _e436;
    uint _e445 = record_named.leaves.inner[1].shape.y;
    output[static_cast<uint>(14)] = _e445;
    uint _e454 = record_c_style.leaves.inner[0].shape.x;
    output[static_cast<uint>(15)] = _e454;
    uint _e463 = record_source.leaves.inner[1].shape.y;
    output[static_cast<uint>(16)] = _e463;
    int _e469 = record_functional.pair.x;
    output[static_cast<uint>(17)] = static_cast<uint>(_e469);
    uint _e481 = record_empty.tag;
    uint _e482 = record_empty.leaves.inner[0].values.inner[0];
    uint _e490 = record_empty.leaves.inner[0].values.inner[1];
    uint _e498 = record_empty.leaves.inner[1].values.inner[0];
    uint _e506 = record_empty.leaves.inner[1].values.inner[1];
    int _e510 = record_empty.pair.x;
    int _e515 = record_empty.pair.y;
    output[static_cast<uint>(18)] = (((((_e481 + _e482) + _e490) + _e498) + _e506) + static_cast<uint>(_e510)) + static_cast<uint>(_e515);
    uint _e531 = record_empty.leaves.inner[0].shape.x;
    uint _e532 = record_empty.leaves.inner[0].shape.y;
    uint _e539 = record_empty.leaves.inner[0].shape.z;
    uint _e546 = record_empty.leaves.inner[1].shape.x;
    uint _e553 = record_empty.leaves.inner[1].shape.y;
    uint _e560 = record_empty.leaves.inner[1].shape.z;
    output[static_cast<uint>(19)] = ((((_e531 + _e532) + _e539) + _e546) + _e553) + _e560;
    uint _e566 = first_snapshot.tag;
    output[static_cast<uint>(20)] = _e566;
    uint _e571 = second.tag;
    output[static_cast<uint>(21)] = _e571;
    uint _e576 = third.tag;
    output[static_cast<uint>(22)] = _e576;
    uint _e581 = fourth.tag;
    output[static_cast<uint>(23)] = _e581;
    uint _e585 = counter;
    output[static_cast<uint>(24)] = _e585;
    uint _e595 = first_snapshot.leaves.inner[0].values.inner[0];
    output[static_cast<uint>(25)] = _e595;
    uint _e600 = first.tag;
    output[static_cast<uint>(26)] = _e600;
    uint _e610 = first.leaves.inner[0].values.inner[0];
    output[static_cast<uint>(27)] = _e610;
    int _e615 = effect_pair.x;
    output[static_cast<uint>(28)] = static_cast<uint>(_e615);
    int _e621 = effect_pair.y;
    output[static_cast<uint>(29)] = static_cast<uint>(_e621);
    Record_cuda_record_1_ _e626 = record_source;
    local_2 = _e626;
    local_19 = uint {};
    local_19 = 13u;
    uint _e632 = local_19;
    Record_cuda_record_1_ _e633 = record_source;
    local_3 = _e633;
    local_20 = uint {};
    local_20 = 13u;
    uint _e639 = local_20;
    Record_cuda_record_1_ _e641 = record_source;
    local_4 = _e641;
    local_21 = uint {};
    local_21 = 13u;
    uint _e647 = local_21;
    output[static_cast<uint>(30)] = (_e632 + _e639) + _e647;
    metal::int2 _e652 = pair_source;
    local_5 = _e652;
    local_22 = uint {};
    local_22 = 19u;
    uint _e658 = local_22;
    metal::int2 _e659 = pair_source;
    local_6 = _e659;
    local_23 = uint {};
    local_23 = 19u;
    uint _e665 = local_23;
    metal::int2 _e667 = pair_source;
    local_7 = _e667;
    local_24 = uint {};
    local_24 = 19u;
    uint _e673 = local_24;
    output[static_cast<uint>(31)] = (_e658 + _e665) + _e673;
    uint3_ _e678 = triple_source;
    local_8 = _e678;
    local_25 = uint {};
    local_25 = 29u;
    uint _e684 = local_25;
    uint3_ _e685 = triple_source;
    local_9 = _e685;
    local_26 = uint {};
    local_26 = 29u;
    uint _e691 = local_26;
    uint3_ _e693 = triple_source;
    local_10 = _e693;
    local_27 = uint {};
    local_27 = 29u;
    uint _e699 = local_27;
    output[static_cast<uint>(32)] = (_e684 + _e691) + _e699;
    local_28 = uint {};
    local_28 = 11u;
    uint _e708 = local_28;
    local_29 = uint {};
    local_29 = 17u;
    uint _e713 = local_29;
    local_30 = uint {};
    local_30 = 23u;
    uint _e719 = local_30;
    output[static_cast<uint>(33)] = (_e708 + _e713) + _e719;
    uint _e729 = record_empty.leaves.inner[0].shape.x;
    output[static_cast<uint>(34)] = _e729;
    uint _e738 = record_empty.leaves.inner[1].shape.z;
    output[static_cast<uint>(35)] = _e738;
    uint _e743 = record_source.tag;
    output[static_cast<uint>(36)] = _e743;
    int _e749 = first_snapshot.pair.x;
    output[static_cast<uint>(37)] = static_cast<uint>(_e749);
    uint _e759 = second.leaves.inner[1].shape.z;
    output[static_cast<uint>(38)] = _e759;
    uint _e769 = third.leaves.inner[0].values.inner[1];
    output[static_cast<uint>(39)] = _e769;
}
