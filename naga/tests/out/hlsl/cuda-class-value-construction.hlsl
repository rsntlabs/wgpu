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
    int _pad2_0;
    int2 pair;
};

struct uint3_ {
    uint x;
    uint y;
    uint z;
};

RWByteAddressBuffer output : register(u0);

dim3_ Constructdim3_(uint arg0, uint arg1, uint arg2) {
    dim3_ ret = (dim3_)0;
    ret.x = arg0;
    ret.y = arg1;
    ret.z = arg2;
    return ret;
}

Leaf_cuda_record_0_ ConstructLeaf_cuda_record_0_(uint arg0[2], dim3_ arg1) {
    Leaf_cuda_record_0_ ret = (Leaf_cuda_record_0_)0;
    ret.values = arg0;
    ret.shape = arg1;
    return ret;
}

Record_cuda_record_1_ ConstructRecord_cuda_record_1_(uint arg0, Leaf_cuda_record_0_ arg1[2], int2 arg2) {
    Record_cuda_record_1_ ret = (Record_cuda_record_1_)0;
    ret.tag = arg0;
    ret.leaves = arg1;
    ret.pair = arg2;
    return ret;
}

int2 ZeroValueint2() {
    return (int2)0;
}

uint3_ ZeroValueuint3_() {
    return (uint3_)0;
}

typedef uint ret_ZeroValuearray2_uint_[2];
ret_ZeroValuearray2_uint_ ZeroValuearray2_uint_() {
    return (uint[2])0;
}

uint ZeroValueuint() {
    return (uint)0;
}

Record_cuda_record_1_ ZeroValueRecord_cuda_record_1_() {
    return (Record_cuda_record_1_)0;
}

typedef Leaf_cuda_record_0_ ret_ZeroValuearray2_Leaf_cuda_record_0__[2];
ret_ZeroValuearray2_Leaf_cuda_record_0__ ZeroValuearray2_Leaf_cuda_record_0__() {
    return (Leaf_cuda_record_0_[2])0;
}

[numthreads(1, 1, 1)]
void class_value_construction()
{
    int2 pair_source = (int2)0;
    int2 pair_functional = (int2)0;
    int2 pair_named = (int2)0;
    int2 pair_c_style = (int2)0;
    int2 pair_empty = (int2)0;
    uint3_ triple_source = (uint3_)0;
    uint3_ triple_functional = (uint3_)0;
    uint3_ triple_named = (uint3_)0;
    uint3_ triple_c_style = (uint3_)0;
    uint3_ triple_empty = (uint3_)0;
    Record_cuda_record_1_ record_source = (Record_cuda_record_1_)0;
    Record_cuda_record_1_ record_functional = (Record_cuda_record_1_)0;
    Record_cuda_record_1_ record_named = (Record_cuda_record_1_)0;
    Record_cuda_record_1_ record_c_style = (Record_cuda_record_1_)0;
    Record_cuda_record_1_ record_empty = (Record_cuda_record_1_)0;
    Leaf_cuda_record_0_ local[2] = (Leaf_cuda_record_0_[2])0;
    uint local_1 = (uint)0;
    uint counter = (uint)0;
    Record_cuda_record_1_ first = (Record_cuda_record_1_)0;
    Record_cuda_record_1_ second = (Record_cuda_record_1_)0;
    Record_cuda_record_1_ third = (Record_cuda_record_1_)0;
    Record_cuda_record_1_ fourth = (Record_cuda_record_1_)0;
    Record_cuda_record_1_ first_snapshot = (Record_cuda_record_1_)0;
    int2 effect_pair = (int2)0;
    Record_cuda_record_1_ local_2 = (Record_cuda_record_1_)0;
    Record_cuda_record_1_ local_3 = (Record_cuda_record_1_)0;
    Record_cuda_record_1_ local_4 = (Record_cuda_record_1_)0;
    int2 local_5 = (int2)0;
    int2 local_6 = (int2)0;
    int2 local_7 = (int2)0;
    uint3_ local_8 = (uint3_)0;
    uint3_ local_9 = (uint3_)0;
    uint3_ local_10 = (uint3_)0;
    Record_cuda_record_1_ value = (Record_cuda_record_1_)0;
    Leaf_cuda_record_0_ local_11[2] = (Leaf_cuda_record_0_[2])0;
    uint local_12 = (uint)0;
    Record_cuda_record_1_ value_1 = (Record_cuda_record_1_)0;
    Leaf_cuda_record_0_ local_13[2] = (Leaf_cuda_record_0_[2])0;
    uint local_14 = (uint)0;
    Record_cuda_record_1_ value_2 = (Record_cuda_record_1_)0;
    Leaf_cuda_record_0_ local_15[2] = (Leaf_cuda_record_0_[2])0;
    uint local_16 = (uint)0;
    Record_cuda_record_1_ value_3 = (Record_cuda_record_1_)0;
    Leaf_cuda_record_0_ local_17[2] = (Leaf_cuda_record_0_[2])0;
    uint local_18 = (uint)0;
    int2 value_4 = (int2)0;
    uint local_19 = (uint)0;
    uint local_20 = (uint)0;
    uint local_21 = (uint)0;
    uint local_22 = (uint)0;
    uint local_23 = (uint)0;
    uint local_24 = (uint)0;
    uint local_25 = (uint)0;
    uint local_26 = (uint)0;
    uint local_27 = (uint)0;
    uint local_28 = (uint)0;
    uint local_29 = (uint)0;
    uint local_30 = (uint)0;

    pair_source.x = int(61);
    pair_source.y = int(67);
    int2 _e5 = pair_source;
    pair_functional = _e5;
    int2 _e7 = pair_source;
    pair_named = _e7;
    int2 _e9 = pair_source;
    pair_c_style = _e9;
    pair_empty = ZeroValueint2();
    pair_functional.x = int(71);
    pair_named.y = int(73);
    pair_c_style.x = int(79);
    triple_source.x = 83u;
    triple_source.y = 89u;
    triple_source.z = 97u;
    uint3_ _e26 = triple_source;
    triple_functional = _e26;
    uint3_ _e28 = triple_source;
    triple_named = _e28;
    uint3_ _e30 = triple_source;
    triple_c_style = _e30;
    triple_empty = ZeroValueuint3_();
    triple_functional.x = 101u;
    triple_named.y = 103u;
    triple_c_style.z = 107u;
    record_source.tag = 3u;
    record_source.leaves[0].values[0] = 5u;
    record_source.leaves[0].values[1] = 7u;
    record_source.leaves[0].shape = Constructdim3_(11u, 13u, 17u);
    record_source.leaves[1].values[0] = 19u;
    record_source.leaves[1].values[1] = 23u;
    record_source.leaves[1].shape = Constructdim3_(29u, 31u, 37u);
    record_source.pair.x = int(41);
    record_source.pair.y = int(43);
    Record_cuda_record_1_ _e71 = record_source;
    record_functional = _e71;
    Record_cuda_record_1_ _e73 = record_source;
    record_named = _e73;
    Record_cuda_record_1_ _e75 = record_source;
    record_c_style = _e75;
    local_1 = 0u;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    bool loop_init = true;
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        if (!loop_init) {
            uint _e90 = local_1;
            local_1 = (_e90 + 1u);
        }
        loop_init = false;
        uint _e85 = local_1;
        if ((_e85 >= 2u)) {
            break;
        }
        local[min(uint(_e85), 1u)] = ConstructLeaf_cuda_record_0_(ZeroValuearray2_uint_(), Constructdim3_(1u, 1u, 1u));
    }
    Leaf_cuda_record_0_ _e94[2] = local;
    record_empty = ConstructRecord_cuda_record_1_(ZeroValueuint(), _e94, ZeroValueint2());
    record_functional.leaves[int(0)].values[int(0)] = 47u;
    record_named.leaves[int(1)].shape.y = 53u;
    record_c_style.leaves[int(0)].shape.x = 59u;
    counter = 0u;
    value = ZeroValueRecord_cuda_record_1_();
    local_11 = ZeroValuearray2_Leaf_cuda_record_0__();
    local_12 = ZeroValueuint();
    uint _e126 = counter;
    counter = (_e126 + uint(int(1)));
    local_12 = 0u;
    uint2 loop_bound_1 = uint2(4294967295u, 4294967295u);
    bool loop_init_1 = true;
    while(true) {
        if (all(loop_bound_1 == uint2(0u, 0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        if (!loop_init_1) {
            uint _e143 = local_12;
            local_12 = (_e143 + 1u);
        }
        loop_init_1 = false;
        uint _e138 = local_12;
        if ((_e138 >= 2u)) {
            break;
        }
        local_11[min(uint(_e138), 1u)] = ConstructLeaf_cuda_record_0_(ZeroValuearray2_uint_(), Constructdim3_(1u, 1u, 1u));
    }
    Leaf_cuda_record_0_ _e147[2] = local_11;
    value = ConstructRecord_cuda_record_1_(ZeroValueuint(), _e147, ZeroValueint2());
    uint _e152 = counter;
    value.tag = _e152;
    uint _e154 = counter;
    value.leaves[int(0)].values[int(0)] = (_e154 + 10u);
    Record_cuda_record_1_ _e163 = value;
    first = _e163;
    uint _e165 = counter;
    counter = (_e165 + uint(int(1)));
    value_1 = ZeroValueRecord_cuda_record_1_();
    local_13 = ZeroValuearray2_Leaf_cuda_record_0__();
    local_14 = ZeroValueuint();
    uint _e175 = counter;
    counter = (_e175 + uint(int(1)));
    local_14 = 0u;
    uint2 loop_bound_2 = uint2(4294967295u, 4294967295u);
    bool loop_init_2 = true;
    while(true) {
        if (all(loop_bound_2 == uint2(0u, 0u))) { break; }
        loop_bound_2 -= uint2(loop_bound_2.y == 0u, 1u);
        if (!loop_init_2) {
            uint _e192 = local_14;
            local_14 = (_e192 + 1u);
        }
        loop_init_2 = false;
        uint _e187 = local_14;
        if ((_e187 >= 2u)) {
            break;
        }
        local_13[min(uint(_e187), 1u)] = ConstructLeaf_cuda_record_0_(ZeroValuearray2_uint_(), Constructdim3_(1u, 1u, 1u));
    }
    Leaf_cuda_record_0_ _e196[2] = local_13;
    value_1 = ConstructRecord_cuda_record_1_(ZeroValueuint(), _e196, ZeroValueint2());
    uint _e201 = counter;
    value_1.tag = _e201;
    uint _e203 = counter;
    value_1.leaves[int(0)].values[int(0)] = (_e203 + 10u);
    Record_cuda_record_1_ _e212 = value_1;
    second = _e212;
    uint _e214 = counter;
    counter = (_e214 + uint(int(1)));
    value_2 = ZeroValueRecord_cuda_record_1_();
    local_15 = ZeroValuearray2_Leaf_cuda_record_0__();
    local_16 = ZeroValueuint();
    uint _e224 = counter;
    counter = (_e224 + uint(int(1)));
    local_16 = 0u;
    uint2 loop_bound_3 = uint2(4294967295u, 4294967295u);
    bool loop_init_3 = true;
    while(true) {
        if (all(loop_bound_3 == uint2(0u, 0u))) { break; }
        loop_bound_3 -= uint2(loop_bound_3.y == 0u, 1u);
        if (!loop_init_3) {
            uint _e241 = local_16;
            local_16 = (_e241 + 1u);
        }
        loop_init_3 = false;
        uint _e236 = local_16;
        if ((_e236 >= 2u)) {
            break;
        }
        local_15[min(uint(_e236), 1u)] = ConstructLeaf_cuda_record_0_(ZeroValuearray2_uint_(), Constructdim3_(1u, 1u, 1u));
    }
    Leaf_cuda_record_0_ _e245[2] = local_15;
    value_2 = ConstructRecord_cuda_record_1_(ZeroValueuint(), _e245, ZeroValueint2());
    uint _e250 = counter;
    value_2.tag = _e250;
    uint _e252 = counter;
    value_2.leaves[int(0)].values[int(0)] = (_e252 + 10u);
    Record_cuda_record_1_ _e261 = value_2;
    third = _e261;
    uint _e263 = counter;
    counter = (_e263 + uint(int(1)));
    value_3 = ZeroValueRecord_cuda_record_1_();
    local_17 = ZeroValuearray2_Leaf_cuda_record_0__();
    local_18 = ZeroValueuint();
    uint _e273 = counter;
    counter = (_e273 + uint(int(1)));
    local_18 = 0u;
    uint2 loop_bound_4 = uint2(4294967295u, 4294967295u);
    bool loop_init_4 = true;
    while(true) {
        if (all(loop_bound_4 == uint2(0u, 0u))) { break; }
        loop_bound_4 -= uint2(loop_bound_4.y == 0u, 1u);
        if (!loop_init_4) {
            uint _e290 = local_18;
            local_18 = (_e290 + 1u);
        }
        loop_init_4 = false;
        uint _e285 = local_18;
        if ((_e285 >= 2u)) {
            break;
        }
        local_17[min(uint(_e285), 1u)] = ConstructLeaf_cuda_record_0_(ZeroValuearray2_uint_(), Constructdim3_(1u, 1u, 1u));
    }
    Leaf_cuda_record_0_ _e294[2] = local_17;
    value_3 = ConstructRecord_cuda_record_1_(ZeroValueuint(), _e294, ZeroValueint2());
    uint _e299 = counter;
    value_3.tag = _e299;
    uint _e301 = counter;
    value_3.leaves[int(0)].values[int(0)] = (_e301 + 10u);
    Record_cuda_record_1_ _e310 = value_3;
    fourth = _e310;
    Record_cuda_record_1_ _e312 = first;
    first_snapshot = _e312;
    first.tag = 109u;
    first.leaves[int(0)].values[int(0)] = 113u;
    uint _e323 = counter;
    counter = (_e323 + uint(int(1)));
    value_4 = ZeroValueint2();
    uint _e329 = counter;
    counter = (_e329 + uint(int(1)));
    uint _e333 = counter;
    value_4.x = int(_e333);
    uint _e337 = counter;
    value_4.y = int((_e337 + 1u));
    int2 _e342 = value_4;
    effect_pair = _e342;
    int _e345 = pair_source.x;
    output.Store(uint(int(0))*4, asuint(uint(_e345)));
    int _e352 = pair_functional.x;
    output.Store(uint(int(1))*4, asuint(uint(_e352)));
    int _e358 = pair_named.y;
    output.Store(uint(int(2))*4, asuint(uint(_e358)));
    int _e364 = pair_c_style.x;
    output.Store(uint(int(3))*4, asuint(uint(_e364)));
    int _e370 = pair_functional.y;
    output.Store(uint(int(4))*4, asuint(uint(_e370)));
    int _e377 = pair_empty.x;
    int _e378 = pair_empty.y;
    output.Store(uint(int(5))*4, asuint(uint(asint(asuint(_e377) + asuint(_e378)))));
    uint _e385 = triple_source.y;
    output.Store(uint(int(6))*4, asuint(_e385));
    uint _e390 = triple_functional.x;
    output.Store(uint(int(7))*4, asuint(_e390));
    uint _e395 = triple_named.y;
    output.Store(uint(int(8))*4, asuint(_e395));
    uint _e400 = triple_c_style.z;
    output.Store(uint(int(9))*4, asuint(_e400));
    uint _e405 = triple_functional.z;
    output.Store(uint(int(10))*4, asuint(_e405));
    uint _e411 = triple_empty.x;
    uint _e412 = triple_empty.y;
    uint _e415 = triple_empty.z;
    output.Store(uint(int(11))*4, asuint(((_e411 + _e412) + _e415)));
    uint _e426 = record_source.leaves[int(0)].values[int(0)];
    output.Store(uint(int(12))*4, asuint(_e426));
    uint _e436 = record_functional.leaves[int(0)].values[int(0)];
    output.Store(uint(int(13))*4, asuint(_e436));
    uint _e445 = record_named.leaves[int(1)].shape.y;
    output.Store(uint(int(14))*4, asuint(_e445));
    uint _e454 = record_c_style.leaves[int(0)].shape.x;
    output.Store(uint(int(15))*4, asuint(_e454));
    uint _e463 = record_source.leaves[int(1)].shape.y;
    output.Store(uint(int(16))*4, asuint(_e463));
    int _e469 = record_functional.pair.x;
    output.Store(uint(int(17))*4, asuint(uint(_e469)));
    uint _e481 = record_empty.tag;
    uint _e482 = record_empty.leaves[int(0)].values[int(0)];
    uint _e490 = record_empty.leaves[int(0)].values[int(1)];
    uint _e498 = record_empty.leaves[int(1)].values[int(0)];
    uint _e506 = record_empty.leaves[int(1)].values[int(1)];
    int _e510 = record_empty.pair.x;
    int _e515 = record_empty.pair.y;
    output.Store(uint(int(18))*4, asuint(((((((_e481 + _e482) + _e490) + _e498) + _e506) + uint(_e510)) + uint(_e515))));
    uint _e531 = record_empty.leaves[int(0)].shape.x;
    uint _e532 = record_empty.leaves[int(0)].shape.y;
    uint _e539 = record_empty.leaves[int(0)].shape.z;
    uint _e546 = record_empty.leaves[int(1)].shape.x;
    uint _e553 = record_empty.leaves[int(1)].shape.y;
    uint _e560 = record_empty.leaves[int(1)].shape.z;
    output.Store(uint(int(19))*4, asuint((((((_e531 + _e532) + _e539) + _e546) + _e553) + _e560)));
    uint _e566 = first_snapshot.tag;
    output.Store(uint(int(20))*4, asuint(_e566));
    uint _e571 = second.tag;
    output.Store(uint(int(21))*4, asuint(_e571));
    uint _e576 = third.tag;
    output.Store(uint(int(22))*4, asuint(_e576));
    uint _e581 = fourth.tag;
    output.Store(uint(int(23))*4, asuint(_e581));
    uint _e585 = counter;
    output.Store(uint(int(24))*4, asuint(_e585));
    uint _e595 = first_snapshot.leaves[int(0)].values[int(0)];
    output.Store(uint(int(25))*4, asuint(_e595));
    uint _e600 = first.tag;
    output.Store(uint(int(26))*4, asuint(_e600));
    uint _e610 = first.leaves[int(0)].values[int(0)];
    output.Store(uint(int(27))*4, asuint(_e610));
    int _e615 = effect_pair.x;
    output.Store(uint(int(28))*4, asuint(uint(_e615)));
    int _e621 = effect_pair.y;
    output.Store(uint(int(29))*4, asuint(uint(_e621)));
    Record_cuda_record_1_ _e626 = record_source;
    local_2 = _e626;
    local_19 = ZeroValueuint();
    local_19 = 13u;
    uint _e632 = local_19;
    Record_cuda_record_1_ _e633 = record_source;
    local_3 = _e633;
    local_20 = ZeroValueuint();
    local_20 = 13u;
    uint _e639 = local_20;
    Record_cuda_record_1_ _e641 = record_source;
    local_4 = _e641;
    local_21 = ZeroValueuint();
    local_21 = 13u;
    uint _e647 = local_21;
    output.Store(uint(int(30))*4, asuint(((_e632 + _e639) + _e647)));
    int2 _e652 = pair_source;
    local_5 = _e652;
    local_22 = ZeroValueuint();
    local_22 = 19u;
    uint _e658 = local_22;
    int2 _e659 = pair_source;
    local_6 = _e659;
    local_23 = ZeroValueuint();
    local_23 = 19u;
    uint _e665 = local_23;
    int2 _e667 = pair_source;
    local_7 = _e667;
    local_24 = ZeroValueuint();
    local_24 = 19u;
    uint _e673 = local_24;
    output.Store(uint(int(31))*4, asuint(((_e658 + _e665) + _e673)));
    uint3_ _e678 = triple_source;
    local_8 = _e678;
    local_25 = ZeroValueuint();
    local_25 = 29u;
    uint _e684 = local_25;
    uint3_ _e685 = triple_source;
    local_9 = _e685;
    local_26 = ZeroValueuint();
    local_26 = 29u;
    uint _e691 = local_26;
    uint3_ _e693 = triple_source;
    local_10 = _e693;
    local_27 = ZeroValueuint();
    local_27 = 29u;
    uint _e699 = local_27;
    output.Store(uint(int(32))*4, asuint(((_e684 + _e691) + _e699)));
    local_28 = ZeroValueuint();
    local_28 = 11u;
    uint _e708 = local_28;
    local_29 = ZeroValueuint();
    local_29 = 17u;
    uint _e713 = local_29;
    local_30 = ZeroValueuint();
    local_30 = 23u;
    uint _e719 = local_30;
    output.Store(uint(int(33))*4, asuint(((_e708 + _e713) + _e719)));
    uint _e729 = record_empty.leaves[int(0)].shape.x;
    output.Store(uint(int(34))*4, asuint(_e729));
    uint _e738 = record_empty.leaves[int(1)].shape.z;
    output.Store(uint(int(35))*4, asuint(_e738));
    uint _e743 = record_source.tag;
    output.Store(uint(int(36))*4, asuint(_e743));
    int _e749 = first_snapshot.pair.x;
    output.Store(uint(int(37))*4, asuint(uint(_e749)));
    uint _e759 = second.leaves[int(1)].shape.z;
    output.Store(uint(int(38))*4, asuint(_e759));
    uint _e769 = third.leaves[int(0)].values[int(1)];
    output.Store(uint(int(39))*4, asuint(_e769));
}
