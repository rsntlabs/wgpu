#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 1, local_size_y = 1, local_size_z = 1) in;

struct dim3_ {
    uint x;
    uint y;
    uint z;
};
struct Leaf_cuda_record_0_ {
    uint values[2];
    dim3_ shape;
};
struct Record_cuda_record_1_ {
    uint tag;
    Leaf_cuda_record_0_ leaves[2];
    ivec2 pair;
};
struct uint3_ {
    uint x;
    uint y;
    uint z;
};
layout(std430) buffer type_4_block_0Compute { uint _group_0_binding_0_cs[]; };


void main() {
    ivec2 pair_source = ivec2(0);
    ivec2 pair_functional = ivec2(0);
    ivec2 pair_named = ivec2(0);
    ivec2 pair_c_style = ivec2(0);
    ivec2 pair_empty = ivec2(0);
    uint3_ triple_source = uint3_(0u, 0u, 0u);
    uint3_ triple_functional = uint3_(0u, 0u, 0u);
    uint3_ triple_named = uint3_(0u, 0u, 0u);
    uint3_ triple_c_style = uint3_(0u, 0u, 0u);
    uint3_ triple_empty = uint3_(0u, 0u, 0u);
    Record_cuda_record_1_ record_source = Record_cuda_record_1_(0u, Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u))), ivec2(0));
    Record_cuda_record_1_ record_functional = Record_cuda_record_1_(0u, Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u))), ivec2(0));
    Record_cuda_record_1_ record_named = Record_cuda_record_1_(0u, Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u))), ivec2(0));
    Record_cuda_record_1_ record_c_style = Record_cuda_record_1_(0u, Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u))), ivec2(0));
    Record_cuda_record_1_ record_empty = Record_cuda_record_1_(0u, Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u))), ivec2(0));
    Leaf_cuda_record_0_ local[2] = Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)));
    uint local_1 = 0u;
    uint counter = 0u;
    Record_cuda_record_1_ first = Record_cuda_record_1_(0u, Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u))), ivec2(0));
    Record_cuda_record_1_ second = Record_cuda_record_1_(0u, Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u))), ivec2(0));
    Record_cuda_record_1_ third = Record_cuda_record_1_(0u, Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u))), ivec2(0));
    Record_cuda_record_1_ fourth = Record_cuda_record_1_(0u, Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u))), ivec2(0));
    Record_cuda_record_1_ first_snapshot = Record_cuda_record_1_(0u, Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u))), ivec2(0));
    ivec2 effect_pair = ivec2(0);
    Record_cuda_record_1_ local_2 = Record_cuda_record_1_(0u, Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u))), ivec2(0));
    Record_cuda_record_1_ local_3 = Record_cuda_record_1_(0u, Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u))), ivec2(0));
    Record_cuda_record_1_ local_4 = Record_cuda_record_1_(0u, Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u))), ivec2(0));
    ivec2 local_5 = ivec2(0);
    ivec2 local_6 = ivec2(0);
    ivec2 local_7 = ivec2(0);
    uint3_ local_8 = uint3_(0u, 0u, 0u);
    uint3_ local_9 = uint3_(0u, 0u, 0u);
    uint3_ local_10 = uint3_(0u, 0u, 0u);
    Record_cuda_record_1_ value = Record_cuda_record_1_(0u, Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u))), ivec2(0));
    Leaf_cuda_record_0_ local_11[2] = Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)));
    uint local_12 = 0u;
    Record_cuda_record_1_ value_1 = Record_cuda_record_1_(0u, Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u))), ivec2(0));
    Leaf_cuda_record_0_ local_13[2] = Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)));
    uint local_14 = 0u;
    Record_cuda_record_1_ value_2 = Record_cuda_record_1_(0u, Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u))), ivec2(0));
    Leaf_cuda_record_0_ local_15[2] = Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)));
    uint local_16 = 0u;
    Record_cuda_record_1_ value_3 = Record_cuda_record_1_(0u, Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u))), ivec2(0));
    Leaf_cuda_record_0_ local_17[2] = Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)));
    uint local_18 = 0u;
    ivec2 value_4 = ivec2(0);
    uint local_19 = 0u;
    uint local_20 = 0u;
    uint local_21 = 0u;
    uint local_22 = 0u;
    uint local_23 = 0u;
    uint local_24 = 0u;
    uint local_25 = 0u;
    uint local_26 = 0u;
    uint local_27 = 0u;
    uint local_28 = 0u;
    uint local_29 = 0u;
    uint local_30 = 0u;
    pair_source.x = 61;
    pair_source.y = 67;
    ivec2 _e5 = pair_source;
    pair_functional = _e5;
    ivec2 _e7 = pair_source;
    pair_named = _e7;
    ivec2 _e9 = pair_source;
    pair_c_style = _e9;
    pair_empty = ivec2(0);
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
    triple_empty = uint3_(0u, 0u, 0u);
    triple_functional.x = 101u;
    triple_named.y = 103u;
    triple_c_style.z = 107u;
    record_source.tag = 3u;
    record_source.leaves[0].values[0] = 5u;
    record_source.leaves[0].values[1] = 7u;
    record_source.leaves[0].shape = dim3_(11u, 13u, 17u);
    record_source.leaves[1].values[0] = 19u;
    record_source.leaves[1].values[1] = 23u;
    record_source.leaves[1].shape = dim3_(29u, 31u, 37u);
    record_source.pair.x = 41;
    record_source.pair.y = 43;
    Record_cuda_record_1_ _e71 = record_source;
    record_functional = _e71;
    Record_cuda_record_1_ _e73 = record_source;
    record_named = _e73;
    Record_cuda_record_1_ _e75 = record_source;
    record_c_style = _e75;
    local_1 = 0u;
    bool loop_init = true;
    while(true) {
        if (!loop_init) {
            uint _e90 = local_1;
            local_1 = (_e90 + 1u);
        }
        loop_init = false;
        uint _e85 = local_1;
        if ((_e85 >= 2u)) {
            break;
        }
        local[_e85] = Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(1u, 1u, 1u));
    }
    Leaf_cuda_record_0_ _e94[2] = local;
    record_empty = Record_cuda_record_1_(0u, _e94, ivec2(0));
    record_functional.leaves[0].values[0] = 47u;
    record_named.leaves[1].shape.y = 53u;
    record_c_style.leaves[0].shape.x = 59u;
    counter = 0u;
    value = Record_cuda_record_1_(0u, Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u))), ivec2(0));
    local_11 = Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)));
    local_12 = 0u;
    uint _e126 = counter;
    counter = (_e126 + uint(1));
    local_12 = 0u;
    bool loop_init_1 = true;
    while(true) {
        if (!loop_init_1) {
            uint _e143 = local_12;
            local_12 = (_e143 + 1u);
        }
        loop_init_1 = false;
        uint _e138 = local_12;
        if ((_e138 >= 2u)) {
            break;
        }
        local_11[_e138] = Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(1u, 1u, 1u));
    }
    Leaf_cuda_record_0_ _e147[2] = local_11;
    value = Record_cuda_record_1_(0u, _e147, ivec2(0));
    uint _e152 = counter;
    value.tag = _e152;
    uint _e154 = counter;
    value.leaves[0].values[0] = (_e154 + 10u);
    Record_cuda_record_1_ _e163 = value;
    first = _e163;
    uint _e165 = counter;
    counter = (_e165 + uint(1));
    value_1 = Record_cuda_record_1_(0u, Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u))), ivec2(0));
    local_13 = Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)));
    local_14 = 0u;
    uint _e175 = counter;
    counter = (_e175 + uint(1));
    local_14 = 0u;
    bool loop_init_2 = true;
    while(true) {
        if (!loop_init_2) {
            uint _e192 = local_14;
            local_14 = (_e192 + 1u);
        }
        loop_init_2 = false;
        uint _e187 = local_14;
        if ((_e187 >= 2u)) {
            break;
        }
        local_13[_e187] = Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(1u, 1u, 1u));
    }
    Leaf_cuda_record_0_ _e196[2] = local_13;
    value_1 = Record_cuda_record_1_(0u, _e196, ivec2(0));
    uint _e201 = counter;
    value_1.tag = _e201;
    uint _e203 = counter;
    value_1.leaves[0].values[0] = (_e203 + 10u);
    Record_cuda_record_1_ _e212 = value_1;
    second = _e212;
    uint _e214 = counter;
    counter = (_e214 + uint(1));
    value_2 = Record_cuda_record_1_(0u, Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u))), ivec2(0));
    local_15 = Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)));
    local_16 = 0u;
    uint _e224 = counter;
    counter = (_e224 + uint(1));
    local_16 = 0u;
    bool loop_init_3 = true;
    while(true) {
        if (!loop_init_3) {
            uint _e241 = local_16;
            local_16 = (_e241 + 1u);
        }
        loop_init_3 = false;
        uint _e236 = local_16;
        if ((_e236 >= 2u)) {
            break;
        }
        local_15[_e236] = Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(1u, 1u, 1u));
    }
    Leaf_cuda_record_0_ _e245[2] = local_15;
    value_2 = Record_cuda_record_1_(0u, _e245, ivec2(0));
    uint _e250 = counter;
    value_2.tag = _e250;
    uint _e252 = counter;
    value_2.leaves[0].values[0] = (_e252 + 10u);
    Record_cuda_record_1_ _e261 = value_2;
    third = _e261;
    uint _e263 = counter;
    counter = (_e263 + uint(1));
    value_3 = Record_cuda_record_1_(0u, Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u))), ivec2(0));
    local_17 = Leaf_cuda_record_0_[2](Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)), Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(0u, 0u, 0u)));
    local_18 = 0u;
    uint _e273 = counter;
    counter = (_e273 + uint(1));
    local_18 = 0u;
    bool loop_init_4 = true;
    while(true) {
        if (!loop_init_4) {
            uint _e290 = local_18;
            local_18 = (_e290 + 1u);
        }
        loop_init_4 = false;
        uint _e285 = local_18;
        if ((_e285 >= 2u)) {
            break;
        }
        local_17[_e285] = Leaf_cuda_record_0_(uint[2](0u, 0u), dim3_(1u, 1u, 1u));
    }
    Leaf_cuda_record_0_ _e294[2] = local_17;
    value_3 = Record_cuda_record_1_(0u, _e294, ivec2(0));
    uint _e299 = counter;
    value_3.tag = _e299;
    uint _e301 = counter;
    value_3.leaves[0].values[0] = (_e301 + 10u);
    Record_cuda_record_1_ _e310 = value_3;
    fourth = _e310;
    Record_cuda_record_1_ _e312 = first;
    first_snapshot = _e312;
    first.tag = 109u;
    first.leaves[0].values[0] = 113u;
    uint _e323 = counter;
    counter = (_e323 + uint(1));
    value_4 = ivec2(0);
    uint _e329 = counter;
    counter = (_e329 + uint(1));
    uint _e333 = counter;
    value_4.x = int(_e333);
    uint _e337 = counter;
    value_4.y = int((_e337 + 1u));
    ivec2 _e342 = value_4;
    effect_pair = _e342;
    int _e345 = pair_source.x;
    _group_0_binding_0_cs[uint(0)] = uint(_e345);
    int _e352 = pair_functional.x;
    _group_0_binding_0_cs[uint(1)] = uint(_e352);
    int _e358 = pair_named.y;
    _group_0_binding_0_cs[uint(2)] = uint(_e358);
    int _e364 = pair_c_style.x;
    _group_0_binding_0_cs[uint(3)] = uint(_e364);
    int _e370 = pair_functional.y;
    _group_0_binding_0_cs[uint(4)] = uint(_e370);
    int _e377 = pair_empty.x;
    int _e378 = pair_empty.y;
    _group_0_binding_0_cs[uint(5)] = uint((_e377 + _e378));
    uint _e385 = triple_source.y;
    _group_0_binding_0_cs[uint(6)] = _e385;
    uint _e390 = triple_functional.x;
    _group_0_binding_0_cs[uint(7)] = _e390;
    uint _e395 = triple_named.y;
    _group_0_binding_0_cs[uint(8)] = _e395;
    uint _e400 = triple_c_style.z;
    _group_0_binding_0_cs[uint(9)] = _e400;
    uint _e405 = triple_functional.z;
    _group_0_binding_0_cs[uint(10)] = _e405;
    uint _e411 = triple_empty.x;
    uint _e412 = triple_empty.y;
    uint _e415 = triple_empty.z;
    _group_0_binding_0_cs[uint(11)] = ((_e411 + _e412) + _e415);
    uint _e426 = record_source.leaves[0].values[0];
    _group_0_binding_0_cs[uint(12)] = _e426;
    uint _e436 = record_functional.leaves[0].values[0];
    _group_0_binding_0_cs[uint(13)] = _e436;
    uint _e445 = record_named.leaves[1].shape.y;
    _group_0_binding_0_cs[uint(14)] = _e445;
    uint _e454 = record_c_style.leaves[0].shape.x;
    _group_0_binding_0_cs[uint(15)] = _e454;
    uint _e463 = record_source.leaves[1].shape.y;
    _group_0_binding_0_cs[uint(16)] = _e463;
    int _e469 = record_functional.pair.x;
    _group_0_binding_0_cs[uint(17)] = uint(_e469);
    uint _e481 = record_empty.tag;
    uint _e482 = record_empty.leaves[0].values[0];
    uint _e490 = record_empty.leaves[0].values[1];
    uint _e498 = record_empty.leaves[1].values[0];
    uint _e506 = record_empty.leaves[1].values[1];
    int _e510 = record_empty.pair.x;
    int _e515 = record_empty.pair.y;
    _group_0_binding_0_cs[uint(18)] = ((((((_e481 + _e482) + _e490) + _e498) + _e506) + uint(_e510)) + uint(_e515));
    uint _e531 = record_empty.leaves[0].shape.x;
    uint _e532 = record_empty.leaves[0].shape.y;
    uint _e539 = record_empty.leaves[0].shape.z;
    uint _e546 = record_empty.leaves[1].shape.x;
    uint _e553 = record_empty.leaves[1].shape.y;
    uint _e560 = record_empty.leaves[1].shape.z;
    _group_0_binding_0_cs[uint(19)] = (((((_e531 + _e532) + _e539) + _e546) + _e553) + _e560);
    uint _e566 = first_snapshot.tag;
    _group_0_binding_0_cs[uint(20)] = _e566;
    uint _e571 = second.tag;
    _group_0_binding_0_cs[uint(21)] = _e571;
    uint _e576 = third.tag;
    _group_0_binding_0_cs[uint(22)] = _e576;
    uint _e581 = fourth.tag;
    _group_0_binding_0_cs[uint(23)] = _e581;
    uint _e585 = counter;
    _group_0_binding_0_cs[uint(24)] = _e585;
    uint _e595 = first_snapshot.leaves[0].values[0];
    _group_0_binding_0_cs[uint(25)] = _e595;
    uint _e600 = first.tag;
    _group_0_binding_0_cs[uint(26)] = _e600;
    uint _e610 = first.leaves[0].values[0];
    _group_0_binding_0_cs[uint(27)] = _e610;
    int _e615 = effect_pair.x;
    _group_0_binding_0_cs[uint(28)] = uint(_e615);
    int _e621 = effect_pair.y;
    _group_0_binding_0_cs[uint(29)] = uint(_e621);
    Record_cuda_record_1_ _e626 = record_source;
    local_2 = _e626;
    local_19 = 0u;
    local_19 = 13u;
    uint _e632 = local_19;
    Record_cuda_record_1_ _e633 = record_source;
    local_3 = _e633;
    local_20 = 0u;
    local_20 = 13u;
    uint _e639 = local_20;
    Record_cuda_record_1_ _e641 = record_source;
    local_4 = _e641;
    local_21 = 0u;
    local_21 = 13u;
    uint _e647 = local_21;
    _group_0_binding_0_cs[uint(30)] = ((_e632 + _e639) + _e647);
    ivec2 _e652 = pair_source;
    local_5 = _e652;
    local_22 = 0u;
    local_22 = 19u;
    uint _e658 = local_22;
    ivec2 _e659 = pair_source;
    local_6 = _e659;
    local_23 = 0u;
    local_23 = 19u;
    uint _e665 = local_23;
    ivec2 _e667 = pair_source;
    local_7 = _e667;
    local_24 = 0u;
    local_24 = 19u;
    uint _e673 = local_24;
    _group_0_binding_0_cs[uint(31)] = ((_e658 + _e665) + _e673);
    uint3_ _e678 = triple_source;
    local_8 = _e678;
    local_25 = 0u;
    local_25 = 29u;
    uint _e684 = local_25;
    uint3_ _e685 = triple_source;
    local_9 = _e685;
    local_26 = 0u;
    local_26 = 29u;
    uint _e691 = local_26;
    uint3_ _e693 = triple_source;
    local_10 = _e693;
    local_27 = 0u;
    local_27 = 29u;
    uint _e699 = local_27;
    _group_0_binding_0_cs[uint(32)] = ((_e684 + _e691) + _e699);
    local_28 = 0u;
    local_28 = 11u;
    uint _e708 = local_28;
    local_29 = 0u;
    local_29 = 17u;
    uint _e713 = local_29;
    local_30 = 0u;
    local_30 = 23u;
    uint _e719 = local_30;
    _group_0_binding_0_cs[uint(33)] = ((_e708 + _e713) + _e719);
    uint _e729 = record_empty.leaves[0].shape.x;
    _group_0_binding_0_cs[uint(34)] = _e729;
    uint _e738 = record_empty.leaves[1].shape.z;
    _group_0_binding_0_cs[uint(35)] = _e738;
    uint _e743 = record_source.tag;
    _group_0_binding_0_cs[uint(36)] = _e743;
    int _e749 = first_snapshot.pair.x;
    _group_0_binding_0_cs[uint(37)] = uint(_e749);
    uint _e759 = second.leaves[1].shape.z;
    _group_0_binding_0_cs[uint(38)] = _e759;
    uint _e769 = third.leaves[0].values[1];
    _group_0_binding_0_cs[uint(39)] = _e769;
}

