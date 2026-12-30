struct dim3_ {
    x: u32,
    y: u32,
    z: u32,
}

struct Leaf_cuda_record_0_ {
    values: array<u32, 2>,
    shape: dim3_,
}

struct Record_cuda_record_1_ {
    tag: u32,
    leaves: array<Leaf_cuda_record_0_, 2>,
    pair: vec2<i32>,
}

struct uint3_ {
    x: u32,
    y: u32,
    z: u32,
}

@group(0) @binding(0)
var<storage, read_write> output: array<u32>;

@compute @workgroup_size(1, 1, 1)
fn class_value_construction() {
    var pair_source: vec2<i32>;
    var pair_functional: vec2<i32>;
    var pair_named: vec2<i32>;
    var pair_c_style: vec2<i32>;
    var pair_empty: vec2<i32>;
    var triple_source: uint3_;
    var triple_functional: uint3_;
    var triple_named: uint3_;
    var triple_c_style: uint3_;
    var triple_empty: uint3_;
    var record_source: Record_cuda_record_1_;
    var record_functional: Record_cuda_record_1_;
    var record_named: Record_cuda_record_1_;
    var record_c_style: Record_cuda_record_1_;
    var record_empty: Record_cuda_record_1_;
    var local: array<Leaf_cuda_record_0_, 2>;
    var local_1: u32;
    var counter: u32;
    var first: Record_cuda_record_1_;
    var second: Record_cuda_record_1_;
    var third: Record_cuda_record_1_;
    var fourth: Record_cuda_record_1_;
    var first_snapshot: Record_cuda_record_1_;
    var effect_pair: vec2<i32>;
    var local_2: Record_cuda_record_1_;
    var local_3: Record_cuda_record_1_;
    var local_4: Record_cuda_record_1_;
    var local_5: vec2<i32>;
    var local_6: vec2<i32>;
    var local_7: vec2<i32>;
    var local_8: uint3_;
    var local_9: uint3_;
    var local_10: uint3_;
    var value: Record_cuda_record_1_;
    var local_11: array<Leaf_cuda_record_0_, 2>;
    var local_12: u32;
    var value_1: Record_cuda_record_1_;
    var local_13: array<Leaf_cuda_record_0_, 2>;
    var local_14: u32;
    var value_2: Record_cuda_record_1_;
    var local_15: array<Leaf_cuda_record_0_, 2>;
    var local_16: u32;
    var value_3: Record_cuda_record_1_;
    var local_17: array<Leaf_cuda_record_0_, 2>;
    var local_18: u32;
    var value_4: vec2<i32>;
    var local_19: u32;
    var local_20: u32;
    var local_21: u32;
    var local_22: u32;
    var local_23: u32;
    var local_24: u32;
    var local_25: u32;
    var local_26: u32;
    var local_27: u32;
    var local_28: u32;
    var local_29: u32;
    var local_30: u32;

    pair_source.x = 61i;
    pair_source.y = 67i;
    let _e5 = pair_source;
    pair_functional = _e5;
    let _e7 = pair_source;
    pair_named = _e7;
    let _e9 = pair_source;
    pair_c_style = _e9;
    pair_empty = vec2<i32>();
    pair_functional.x = 71i;
    pair_named.y = 73i;
    pair_c_style.x = 79i;
    triple_source.x = 83u;
    triple_source.y = 89u;
    triple_source.z = 97u;
    let _e26 = triple_source;
    triple_functional = _e26;
    let _e28 = triple_source;
    triple_named = _e28;
    let _e30 = triple_source;
    triple_c_style = _e30;
    triple_empty = uint3_();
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
    record_source.pair.x = 41i;
    record_source.pair.y = 43i;
    let _e71 = record_source;
    record_functional = _e71;
    let _e73 = record_source;
    record_named = _e73;
    let _e75 = record_source;
    record_c_style = _e75;
    local_1 = 0u;
    loop {
        let _e85 = local_1;
        if (_e85 >= 2u) {
            break;
        }
        local[_e85] = Leaf_cuda_record_0_(array<u32, 2>(), dim3_(1u, 1u, 1u));
        continuing {
            let _e90 = local_1;
            local_1 = (_e90 + 1u);
        }
    }
    let _e94 = local;
    record_empty = Record_cuda_record_1_(u32(), _e94, vec2<i32>());
    record_functional.leaves[0i].values[0i] = 47u;
    record_named.leaves[1i].shape.y = 53u;
    record_c_style.leaves[0i].shape.x = 59u;
    counter = 0u;
    value = Record_cuda_record_1_();
    local_11 = array<Leaf_cuda_record_0_, 2>();
    local_12 = u32();
    let _e126 = counter;
    counter = (_e126 + u32(1i));
    local_12 = 0u;
    loop {
        let _e138 = local_12;
        if (_e138 >= 2u) {
            break;
        }
        local_11[_e138] = Leaf_cuda_record_0_(array<u32, 2>(), dim3_(1u, 1u, 1u));
        continuing {
            let _e143 = local_12;
            local_12 = (_e143 + 1u);
        }
    }
    let _e147 = local_11;
    value = Record_cuda_record_1_(u32(), _e147, vec2<i32>());
    let _e152 = counter;
    value.tag = _e152;
    let _e154 = counter;
    value.leaves[0i].values[0i] = (_e154 + 10u);
    let _e163 = value;
    first = _e163;
    let _e165 = counter;
    counter = (_e165 + u32(1i));
    value_1 = Record_cuda_record_1_();
    local_13 = array<Leaf_cuda_record_0_, 2>();
    local_14 = u32();
    let _e175 = counter;
    counter = (_e175 + u32(1i));
    local_14 = 0u;
    loop {
        let _e187 = local_14;
        if (_e187 >= 2u) {
            break;
        }
        local_13[_e187] = Leaf_cuda_record_0_(array<u32, 2>(), dim3_(1u, 1u, 1u));
        continuing {
            let _e192 = local_14;
            local_14 = (_e192 + 1u);
        }
    }
    let _e196 = local_13;
    value_1 = Record_cuda_record_1_(u32(), _e196, vec2<i32>());
    let _e201 = counter;
    value_1.tag = _e201;
    let _e203 = counter;
    value_1.leaves[0i].values[0i] = (_e203 + 10u);
    let _e212 = value_1;
    second = _e212;
    let _e214 = counter;
    counter = (_e214 + u32(1i));
    value_2 = Record_cuda_record_1_();
    local_15 = array<Leaf_cuda_record_0_, 2>();
    local_16 = u32();
    let _e224 = counter;
    counter = (_e224 + u32(1i));
    local_16 = 0u;
    loop {
        let _e236 = local_16;
        if (_e236 >= 2u) {
            break;
        }
        local_15[_e236] = Leaf_cuda_record_0_(array<u32, 2>(), dim3_(1u, 1u, 1u));
        continuing {
            let _e241 = local_16;
            local_16 = (_e241 + 1u);
        }
    }
    let _e245 = local_15;
    value_2 = Record_cuda_record_1_(u32(), _e245, vec2<i32>());
    let _e250 = counter;
    value_2.tag = _e250;
    let _e252 = counter;
    value_2.leaves[0i].values[0i] = (_e252 + 10u);
    let _e261 = value_2;
    third = _e261;
    let _e263 = counter;
    counter = (_e263 + u32(1i));
    value_3 = Record_cuda_record_1_();
    local_17 = array<Leaf_cuda_record_0_, 2>();
    local_18 = u32();
    let _e273 = counter;
    counter = (_e273 + u32(1i));
    local_18 = 0u;
    loop {
        let _e285 = local_18;
        if (_e285 >= 2u) {
            break;
        }
        local_17[_e285] = Leaf_cuda_record_0_(array<u32, 2>(), dim3_(1u, 1u, 1u));
        continuing {
            let _e290 = local_18;
            local_18 = (_e290 + 1u);
        }
    }
    let _e294 = local_17;
    value_3 = Record_cuda_record_1_(u32(), _e294, vec2<i32>());
    let _e299 = counter;
    value_3.tag = _e299;
    let _e301 = counter;
    value_3.leaves[0i].values[0i] = (_e301 + 10u);
    let _e310 = value_3;
    fourth = _e310;
    let _e312 = first;
    first_snapshot = _e312;
    first.tag = 109u;
    first.leaves[0i].values[0i] = 113u;
    let _e323 = counter;
    counter = (_e323 + u32(1i));
    value_4 = vec2<i32>();
    let _e329 = counter;
    counter = (_e329 + u32(1i));
    let _e333 = counter;
    value_4.x = i32(_e333);
    let _e337 = counter;
    value_4.y = i32((_e337 + 1u));
    let _e342 = value_4;
    effect_pair = _e342;
    let _e345 = pair_source.x;
    output[u32(0i)] = u32(_e345);
    let _e352 = pair_functional.x;
    output[u32(1i)] = u32(_e352);
    let _e358 = pair_named.y;
    output[u32(2i)] = u32(_e358);
    let _e364 = pair_c_style.x;
    output[u32(3i)] = u32(_e364);
    let _e370 = pair_functional.y;
    output[u32(4i)] = u32(_e370);
    let _e377 = pair_empty.x;
    let _e378 = pair_empty.y;
    output[u32(5i)] = u32((_e377 + _e378));
    let _e385 = triple_source.y;
    output[u32(6i)] = _e385;
    let _e390 = triple_functional.x;
    output[u32(7i)] = _e390;
    let _e395 = triple_named.y;
    output[u32(8i)] = _e395;
    let _e400 = triple_c_style.z;
    output[u32(9i)] = _e400;
    let _e405 = triple_functional.z;
    output[u32(10i)] = _e405;
    let _e411 = triple_empty.x;
    let _e412 = triple_empty.y;
    let _e415 = triple_empty.z;
    output[u32(11i)] = ((_e411 + _e412) + _e415);
    let _e426 = record_source.leaves[0i].values[0i];
    output[u32(12i)] = _e426;
    let _e436 = record_functional.leaves[0i].values[0i];
    output[u32(13i)] = _e436;
    let _e445 = record_named.leaves[1i].shape.y;
    output[u32(14i)] = _e445;
    let _e454 = record_c_style.leaves[0i].shape.x;
    output[u32(15i)] = _e454;
    let _e463 = record_source.leaves[1i].shape.y;
    output[u32(16i)] = _e463;
    let _e469 = record_functional.pair.x;
    output[u32(17i)] = u32(_e469);
    let _e481 = record_empty.tag;
    let _e482 = record_empty.leaves[0i].values[0i];
    let _e490 = record_empty.leaves[0i].values[1i];
    let _e498 = record_empty.leaves[1i].values[0i];
    let _e506 = record_empty.leaves[1i].values[1i];
    let _e510 = record_empty.pair.x;
    let _e515 = record_empty.pair.y;
    output[u32(18i)] = ((((((_e481 + _e482) + _e490) + _e498) + _e506) + u32(_e510)) + u32(_e515));
    let _e531 = record_empty.leaves[0i].shape.x;
    let _e532 = record_empty.leaves[0i].shape.y;
    let _e539 = record_empty.leaves[0i].shape.z;
    let _e546 = record_empty.leaves[1i].shape.x;
    let _e553 = record_empty.leaves[1i].shape.y;
    let _e560 = record_empty.leaves[1i].shape.z;
    output[u32(19i)] = (((((_e531 + _e532) + _e539) + _e546) + _e553) + _e560);
    let _e566 = first_snapshot.tag;
    output[u32(20i)] = _e566;
    let _e571 = second.tag;
    output[u32(21i)] = _e571;
    let _e576 = third.tag;
    output[u32(22i)] = _e576;
    let _e581 = fourth.tag;
    output[u32(23i)] = _e581;
    let _e585 = counter;
    output[u32(24i)] = _e585;
    let _e595 = first_snapshot.leaves[0i].values[0i];
    output[u32(25i)] = _e595;
    let _e600 = first.tag;
    output[u32(26i)] = _e600;
    let _e610 = first.leaves[0i].values[0i];
    output[u32(27i)] = _e610;
    let _e615 = effect_pair.x;
    output[u32(28i)] = u32(_e615);
    let _e621 = effect_pair.y;
    output[u32(29i)] = u32(_e621);
    let _e626 = record_source;
    local_2 = _e626;
    local_19 = u32();
    local_19 = 13u;
    let _e632 = local_19;
    let _e633 = record_source;
    local_3 = _e633;
    local_20 = u32();
    local_20 = 13u;
    let _e639 = local_20;
    let _e641 = record_source;
    local_4 = _e641;
    local_21 = u32();
    local_21 = 13u;
    let _e647 = local_21;
    output[u32(30i)] = ((_e632 + _e639) + _e647);
    let _e652 = pair_source;
    local_5 = _e652;
    local_22 = u32();
    local_22 = 19u;
    let _e658 = local_22;
    let _e659 = pair_source;
    local_6 = _e659;
    local_23 = u32();
    local_23 = 19u;
    let _e665 = local_23;
    let _e667 = pair_source;
    local_7 = _e667;
    local_24 = u32();
    local_24 = 19u;
    let _e673 = local_24;
    output[u32(31i)] = ((_e658 + _e665) + _e673);
    let _e678 = triple_source;
    local_8 = _e678;
    local_25 = u32();
    local_25 = 29u;
    let _e684 = local_25;
    let _e685 = triple_source;
    local_9 = _e685;
    local_26 = u32();
    local_26 = 29u;
    let _e691 = local_26;
    let _e693 = triple_source;
    local_10 = _e693;
    local_27 = u32();
    local_27 = 29u;
    let _e699 = local_27;
    output[u32(32i)] = ((_e684 + _e691) + _e699);
    local_28 = u32();
    local_28 = 11u;
    let _e708 = local_28;
    local_29 = u32();
    local_29 = 17u;
    let _e713 = local_29;
    local_30 = u32();
    local_30 = 23u;
    let _e719 = local_30;
    output[u32(33i)] = ((_e708 + _e713) + _e719);
    let _e729 = record_empty.leaves[0i].shape.x;
    output[u32(34i)] = _e729;
    let _e738 = record_empty.leaves[1i].shape.z;
    output[u32(35i)] = _e738;
    let _e743 = record_source.tag;
    output[u32(36i)] = _e743;
    let _e749 = first_snapshot.pair.x;
    output[u32(37i)] = u32(_e749);
    let _e759 = second.leaves[1i].shape.z;
    output[u32(38i)] = _e759;
    let _e769 = third.leaves[0i].values[1i];
    output[u32(39i)] = _e769;
}
