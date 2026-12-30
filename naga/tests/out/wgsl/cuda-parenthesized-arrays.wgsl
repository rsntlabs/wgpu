enable wgpu_int16;

struct Pair_cuda_record_0_ {
    first: i32,
    second: i32,
}

struct type_5 {
    value: u32,
}

struct dim3_ {
    x: u32,
    y: u32,
    z: u32,
}

@group(0) @binding(0)
var<storage> input_1: array<i32>;
@group(0) @binding(1)
var<storage, read_write> observations_1: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_5;

fn sum_values(seed: i32) -> i32 {
    var values_1: array<i32, 3>;
    var local_147: u32;

    values_1[0] = seed;
    values_1[1] = (seed + 1i);
    local_147 = 2u;
    loop {
        let _e8 = local_147;
        if (_e8 >= 3u) {
            break;
        }
        values_1[_e8] = i32();
        continuing {
            let _e13 = local_147;
            local_147 = (_e13 + 1u);
        }
    }
    let _e20 = values_1[0i];
    let _e21 = values_1[1i];
    let _e25 = values_1[2i];
    return ((_e20 + _e21) + _e25);
}

fn first_value_int(seed_1: i32) -> i32 {
    var values_2: array<i32, 2>;
    var local_148: u32;

    values_2[0] = seed_1;
    local_148 = 1u;
    loop {
        let _e5 = local_148;
        if (_e5 >= 2u) {
            break;
        }
        values_2[_e5] = i32();
        continuing {
            let _e10 = local_148;
            local_148 = (_e10 + 1u);
        }
    }
    let _e15 = values_2[0i];
    return _e15;
}

@compute @workgroup_size(4, 1, 1)
fn parenthesized_arrays(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var input: array<u32, 2>;
    var observations: array<u32, 2>;
    var fixed: array<i32, 4>;
    var local: u32;
    var inferred: array<i32, 3>;
    var changed: array<i32, 3>;
    var comma: array<i32, 3>;
    var local_1: u32;
    var counter: i32;
    var ordered: array<i32, 3>;
    var signed_values: array<i16, 3>;
    var local_2: u32;
    var unsigned_values: array<u16, 3>;
    var local_3: u32;
    var samples: array<f32, 3>;
    var local_4: u32;
    var flags: array<bool, 3>;
    var local_5: u32;
    var const_values: array<i32, 3>;
    var local_6: u32;
    var vectors: array<vec2<i32>, 3>;
    var local_7: u32;
    var self_: array<Pair_cuda_record_0_, 2>;
    var first: array<i32, 2>;
    var local_8: u32;
    var next_values: array<i32, 2>;
    var reset_sum: i32;
    var iteration: i32;
    var reset: array<i32, 3>;
    var local_9: u32;
    var shapes: array<dim3_, 3>;
    var local_10: u32;
    var source: Pair_cuda_record_0_;
    var copies: array<Pair_cuda_record_0_, 2>;
    var matrix: array<array<u32, 2>, 2>;
    var local_11: u32;
    var local_12: u32;
    var grouped: array<i32, 2>;
    var values: array<u32, 2>;
    var local_13: u32;
    var local_14: i32;
    var local_15: array<u32, 2>;
    var local_16: u32;
    var local_17: array<u32, 2>;
    var local_18: u32;
    var local_19: array<u32, 2>;
    var local_20: u32;
    var local_21: array<u32, 2>;
    var local_22: u32;
    var local_23: array<u32, 2>;
    var local_24: u32;
    var local_25: array<u32, 2>;
    var local_26: u32;
    var local_27: array<u32, 2>;
    var local_28: u32;
    var local_29: array<u32, 2>;
    var local_30: u32;
    var local_31: array<u32, 2>;
    var local_32: u32;
    var local_33: array<u32, 2>;
    var local_34: u32;
    var local_35: array<u32, 2>;
    var local_36: u32;
    var local_37: array<u32, 2>;
    var local_38: u32;
    var local_39: array<u32, 2>;
    var local_40: u32;
    var local_41: array<u32, 2>;
    var local_42: u32;
    var local_43: array<u32, 2>;
    var local_44: u32;
    var local_45: array<u32, 2>;
    var local_46: u32;
    var local_47: array<u32, 2>;
    var local_48: u32;
    var local_49: array<u32, 2>;
    var local_50: u32;
    var local_51: array<u32, 2>;
    var local_52: u32;
    var local_53: array<u32, 2>;
    var local_54: u32;
    var local_55: array<u32, 2>;
    var local_56: u32;
    var local_57: array<u32, 2>;
    var local_58: u32;
    var local_59: array<u32, 2>;
    var local_60: u32;
    var local_61: array<u32, 2>;
    var local_62: u32;
    var local_63: array<u32, 2>;
    var local_64: u32;
    var local_65: array<u32, 2>;
    var local_66: u32;
    var local_67: array<u32, 2>;
    var local_68: u32;
    var local_69: array<u32, 2>;
    var local_70: u32;
    var local_71: array<u32, 2>;
    var local_72: u32;
    var local_73: array<u32, 2>;
    var local_74: u32;
    var local_75: array<u32, 2>;
    var local_76: u32;
    var local_77: array<u32, 2>;
    var local_78: u32;
    var local_79: array<u32, 2>;
    var local_80: u32;
    var local_81: array<u32, 2>;
    var local_82: u32;
    var local_83: array<u32, 2>;
    var local_84: u32;
    var local_85: array<u32, 2>;
    var local_86: u32;
    var local_87: array<u32, 2>;
    var local_88: u32;
    var local_89: array<u32, 2>;
    var local_90: u32;
    var local_91: array<u32, 2>;
    var local_92: u32;
    var local_93: array<u32, 2>;
    var local_94: u32;
    var local_95: array<u32, 2>;
    var local_96: u32;
    var local_97: array<u32, 2>;
    var local_98: u32;
    var local_99: array<u32, 2>;
    var local_100: u32;
    var local_101: array<u32, 2>;
    var local_102: u32;
    var local_103: array<u32, 2>;
    var local_104: u32;
    var local_105: array<u32, 2>;
    var local_106: u32;
    var local_107: array<u32, 2>;
    var local_108: u32;
    var local_109: array<u32, 2>;
    var local_110: u32;
    var local_111: array<u32, 2>;
    var local_112: u32;
    var local_113: array<u32, 2>;
    var local_114: u32;
    var local_115: array<u32, 2>;
    var local_116: u32;
    var local_117: array<u32, 2>;
    var local_118: u32;
    var local_119: array<u32, 2>;
    var local_120: u32;
    var local_121: array<u32, 2>;
    var local_122: u32;
    var local_123: array<u32, 2>;
    var local_124: u32;
    var local_125: array<u32, 2>;
    var local_126: u32;
    var local_127: array<u32, 2>;
    var local_128: u32;
    var local_129: array<u32, 2>;
    var local_130: u32;
    var local_131: array<u32, 2>;
    var local_132: u32;
    var local_133: array<u32, 2>;
    var local_134: u32;
    var local_135: array<u32, 2>;
    var local_136: u32;
    var local_137: array<u32, 2>;
    var local_138: u32;
    var local_139: array<u32, 2>;
    var local_140: u32;
    var local_141: array<u32, 2>;
    var local_142: u32;
    var local_143: array<u32, 2>;
    var local_144: u32;
    var local_145: array<u32, 2>;
    var local_146: u32;

    input = array<u32, 2>();
    input[0] = 2u;
    input[1] = 0u;
    observations = array<u32, 2>();
    observations[0] = 3u;
    observations[1] = 0u;
    let count_1 = count.value;
    let index = ((blockIdx.x * 4u) + threadIdx.x);
    if (index >= count_1) {
        return;
    }
    let _e24 = input;
    local_15 = _e24;
    let _e27 = local_15[1];
    local_15[1] = (_e27 + index);
    let _e31 = local_15[0];
    local_16 = u32(_e31);
    let _e35 = local_15[1];
    let _e39 = input_1[u32(_e35)];
    let value = (_e39 & 255i);
    fixed[0] = value;
    fixed[1] = (value + 1i);
    local = 2u;
    loop {
        let _e49 = local;
        if (_e49 >= 4u) {
            break;
        }
        fixed[_e49] = i32();
        continuing {
            let _e54 = local;
            local = (_e54 + 1u);
        }
    }
    inferred[0] = value;
    inferred[1] = (value + 2i);
    inferred[2] = (value + 4i);
    changed[0] = value;
    let _e70 = changed[0i];
    changed[0i] = (_e70 + 1i);
    let _e73 = changed[0i];
    changed[1] = _e73;
    let _e77 = changed[0i];
    changed[2] = _e77;
    comma[0] = (value + 1i);
    comma[1] = (value + 3i);
    local_1 = 2u;
    loop {
        let _e87 = local_1;
        if (_e87 >= 3u) {
            break;
        }
        comma[_e87] = i32();
        continuing {
            let _e92 = local_1;
            local_1 = (_e92 + 1u);
        }
    }
    counter = value;
    let _e98 = counter;
    counter = (_e98 + 1i);
    ordered[0] = _e98;
    let _e102 = counter;
    counter = (_e102 + 1i);
    ordered[1] = _e102;
    let _e106 = counter;
    ordered[2] = _e106;
    signed_values[0] = i16((value + 32768i));
    signed_values[1] = i16(-(1i));
    local_2 = 2u;
    loop {
        let _e118 = local_2;
        if (_e118 >= 3u) {
            break;
        }
        signed_values[_e118] = i16();
        continuing {
            let _e123 = local_2;
            local_2 = (_e123 + 1u);
        }
    }
    unsigned_values[0] = u16((value + 65536i));
    unsigned_values[1] = u16(-(1i));
    local_3 = 2u;
    loop {
        let _e137 = local_3;
        if (_e137 >= 3u) {
            break;
        }
        unsigned_values[_e137] = u16();
        continuing {
            let _e142 = local_3;
            local_3 = (_e142 + 1u);
        }
    }
    samples[0] = (f32(value) + 0.5f);
    samples[1] = 3.75f;
    local_4 = 2u;
    loop {
        let _e154 = local_4;
        if (_e154 >= 3u) {
            break;
        }
        samples[_e154] = f32();
        continuing {
            let _e159 = local_4;
            local_4 = (_e159 + 1u);
        }
    }
    flags[0] = (value != 0i);
    flags[1] = false;
    local_5 = 2u;
    loop {
        let _e170 = local_5;
        if (_e170 >= 3u) {
            break;
        }
        flags[_e170] = bool();
        continuing {
            let _e175 = local_5;
            local_5 = (_e175 + 1u);
        }
    }
    const_values[0] = value;
    const_values[1] = (value + 1i);
    local_6 = 2u;
    loop {
        let _e185 = local_6;
        if (_e185 >= 3u) {
            break;
        }
        const_values[_e185] = i32();
        continuing {
            let _e190 = local_6;
            local_6 = (_e190 + 1u);
        }
    }
    vectors[0].x = value;
    vectors[0].y = (value + 1i);
    vectors[1].x = (value + 2i);
    vectors[1].y = i32();
    local_7 = 2u;
    loop {
        let _e207 = local_7;
        if (_e207 >= 3u) {
            break;
        }
        vectors[_e207] = vec2<i32>();
        continuing {
            let _e212 = local_7;
            local_7 = (_e212 + 1u);
        }
    }
    self_[0].first = value;
    let _e222 = self_[0i].first;
    self_[0].second = (_e222 + 1i);
    let _e229 = self_[0i].second;
    self_[1].first = (_e229 + 1i);
    self_[1].second = i32();
    first[0] = value;
    local_8 = 1u;
    loop {
        let _e239 = local_8;
        if (_e239 >= 2u) {
            break;
        }
        first[_e239] = i32();
        continuing {
            let _e244 = local_8;
            local_8 = (_e244 + 1u);
        }
    }
    let _e251 = first[0i];
    next_values[0] = (_e251 + 1i);
    let _e257 = first[1i];
    next_values[1] = (_e257 + 2i);
    let _e264 = next_values[0i];
    let _e265 = next_values[1i];
    let scalar = (_e264 + _e265);
    reset_sum = 0i;
    {
        iteration = 0i;
        loop {
            let _e271 = iteration;
            if (_e271 < 3i) {
            } else {
                break;
            }
            reset[0] = value;
            local_9 = 1u;
            loop {
                let _e278 = local_9;
                if (_e278 >= 3u) {
                    break;
                }
                reset[_e278] = i32();
                continuing {
                    let _e283 = local_9;
                    local_9 = (_e283 + 1u);
                }
            }
            let _e290 = reset[1i];
            let _e291 = reset[2i];
            let _e293 = reset_sum;
            reset_sum = (_e293 + (_e290 + _e291));
            reset[1i] = 9i;
            reset[2i] = 11i;
            continuing {
                let _e301 = iteration;
                iteration = (_e301 + 1i);
            }
        }
    }
    shapes[0] = dim3_(u32(value), 1u, 1u);
    shapes[1] = dim3_(1u, 1u, 1u);
    local_10 = 2u;
    loop {
        let _e317 = local_10;
        if (_e317 >= 3u) {
            break;
        }
        shapes[_e317] = dim3_(1u, 1u, 1u);
        continuing {
            let _e325 = local_10;
            local_10 = (_e325 + 1u);
        }
    }
    source.first = value;
    source.second = (value + 9i);
    let _e335 = source;
    copies[0] = _e335;
    copies[1].first = value;
    copies[1].second = (value + 9i);
    source.first = (value + 100i);
    matrix[0][0] = u32(value);
    matrix[0][1] = u32(-(1i));
    local_11 = 1u;
    loop {
        let _e354 = local_11;
        if (_e354 >= 2u) {
            break;
        }
        local_12 = 0u;
        loop {
            let _e360 = local_12;
            if (_e360 >= 2u) {
                break;
            }
            matrix[_e354][_e360] = u32();
            continuing {
                let _e365 = local_12;
                local_12 = (_e365 + 1u);
            }
        }
        continuing {
            let _e368 = local_11;
            local_11 = (_e368 + 1u);
        }
    }
    grouped[0] = (value + 11i);
    grouped[1] = (value + 12i);
    let base = (index * 64u);
    let _e382 = fixed[0i];
    let _e385 = observations;
    local_17 = _e385;
    let _e388 = local_17[1];
    local_17[1] = (_e388 + base);
    let _e392 = local_17[0];
    local_18 = u32(_e392);
    let _e396 = local_17[1];
    observations_1[u32(_e396)] = u32(_e382);
    let _e402 = fixed[1i];
    let _e404 = observations;
    local_19 = _e404;
    let _e410 = local_19[1];
    local_19[1] = (_e410 + u32((base + 1u)));
    let _e414 = local_19[0];
    local_20 = u32(_e414);
    let _e418 = local_19[1];
    observations_1[u32(_e418)] = u32(_e402);
    let _e423 = fixed[2i];
    let _e425 = observations;
    local_21 = _e425;
    let _e431 = local_21[1];
    local_21[1] = (_e431 + u32((base + 2u)));
    let _e435 = local_21[0];
    local_22 = u32(_e435);
    let _e439 = local_21[1];
    observations_1[u32(_e439)] = u32(_e423);
    let _e444 = fixed[3i];
    let _e446 = observations;
    local_23 = _e446;
    let _e452 = local_23[1];
    local_23[1] = (_e452 + u32((base + 3u)));
    let _e456 = local_23[0];
    local_24 = u32(_e456);
    let _e460 = local_23[1];
    observations_1[u32(_e460)] = u32(_e444);
    let _e465 = inferred[0i];
    let _e467 = observations;
    local_25 = _e467;
    let _e473 = local_25[1];
    local_25[1] = (_e473 + u32((base + 4u)));
    let _e477 = local_25[0];
    local_26 = u32(_e477);
    let _e481 = local_25[1];
    observations_1[u32(_e481)] = u32(_e465);
    let _e486 = inferred[1i];
    let _e488 = observations;
    local_27 = _e488;
    let _e494 = local_27[1];
    local_27[1] = (_e494 + u32((base + 5u)));
    let _e498 = local_27[0];
    local_28 = u32(_e498);
    let _e502 = local_27[1];
    observations_1[u32(_e502)] = u32(_e486);
    let _e507 = inferred[2i];
    let _e509 = observations;
    local_29 = _e509;
    let _e515 = local_29[1];
    local_29[1] = (_e515 + u32((base + 6u)));
    let _e519 = local_29[0];
    local_30 = u32(_e519);
    let _e523 = local_29[1];
    observations_1[u32(_e523)] = u32(_e507);
    let _e528 = changed[0i];
    let _e530 = observations;
    local_31 = _e530;
    let _e536 = local_31[1];
    local_31[1] = (_e536 + u32((base + 7u)));
    let _e540 = local_31[0];
    local_32 = u32(_e540);
    let _e544 = local_31[1];
    observations_1[u32(_e544)] = u32(_e528);
    let _e549 = changed[1i];
    let _e551 = observations;
    local_33 = _e551;
    let _e557 = local_33[1];
    local_33[1] = (_e557 + u32((base + 8u)));
    let _e561 = local_33[0];
    local_34 = u32(_e561);
    let _e565 = local_33[1];
    observations_1[u32(_e565)] = u32(_e549);
    let _e570 = changed[2i];
    let _e572 = observations;
    local_35 = _e572;
    let _e578 = local_35[1];
    local_35[1] = (_e578 + u32((base + 9u)));
    let _e582 = local_35[0];
    local_36 = u32(_e582);
    let _e586 = local_35[1];
    observations_1[u32(_e586)] = u32(_e570);
    let _e591 = comma[0i];
    let _e593 = observations;
    local_37 = _e593;
    let _e599 = local_37[1];
    local_37[1] = (_e599 + u32((base + 10u)));
    let _e603 = local_37[0];
    local_38 = u32(_e603);
    let _e607 = local_37[1];
    observations_1[u32(_e607)] = u32(_e591);
    let _e612 = comma[1i];
    let _e614 = observations;
    local_39 = _e614;
    let _e620 = local_39[1];
    local_39[1] = (_e620 + u32((base + 11u)));
    let _e624 = local_39[0];
    local_40 = u32(_e624);
    let _e628 = local_39[1];
    observations_1[u32(_e628)] = u32(_e612);
    let _e633 = comma[2i];
    let _e635 = observations;
    local_41 = _e635;
    let _e641 = local_41[1];
    local_41[1] = (_e641 + u32((base + 12u)));
    let _e645 = local_41[0];
    local_42 = u32(_e645);
    let _e649 = local_41[1];
    observations_1[u32(_e649)] = u32(_e633);
    let _e654 = ordered[0i];
    let _e656 = observations;
    local_43 = _e656;
    let _e662 = local_43[1];
    local_43[1] = (_e662 + u32((base + 13u)));
    let _e666 = local_43[0];
    local_44 = u32(_e666);
    let _e670 = local_43[1];
    observations_1[u32(_e670)] = u32(_e654);
    let _e675 = ordered[1i];
    let _e677 = observations;
    local_45 = _e677;
    let _e683 = local_45[1];
    local_45[1] = (_e683 + u32((base + 14u)));
    let _e687 = local_45[0];
    local_46 = u32(_e687);
    let _e691 = local_45[1];
    observations_1[u32(_e691)] = u32(_e675);
    let _e696 = ordered[2i];
    let _e698 = observations;
    local_47 = _e698;
    let _e704 = local_47[1];
    local_47[1] = (_e704 + u32((base + 15u)));
    let _e708 = local_47[0];
    local_48 = u32(_e708);
    let _e712 = local_47[1];
    observations_1[u32(_e712)] = u32(_e696);
    let _e715 = counter;
    let _e717 = observations;
    local_49 = _e717;
    let _e723 = local_49[1];
    local_49[1] = (_e723 + u32((base + 16u)));
    let _e727 = local_49[0];
    local_50 = u32(_e727);
    let _e731 = local_49[1];
    observations_1[u32(_e731)] = u32(_e715);
    let _e736 = signed_values[0i];
    let _e738 = observations;
    local_51 = _e738;
    let _e744 = local_51[1];
    local_51[1] = (_e744 + u32((base + 17u)));
    let _e748 = local_51[0];
    local_52 = u32(_e748);
    let _e752 = local_51[1];
    observations_1[u32(_e752)] = u32(_e736);
    let _e757 = signed_values[1i];
    let _e759 = observations;
    local_53 = _e759;
    let _e765 = local_53[1];
    local_53[1] = (_e765 + u32((base + 18u)));
    let _e769 = local_53[0];
    local_54 = u32(_e769);
    let _e773 = local_53[1];
    observations_1[u32(_e773)] = u32(_e757);
    let _e778 = signed_values[2i];
    let _e780 = observations;
    local_55 = _e780;
    let _e786 = local_55[1];
    local_55[1] = (_e786 + u32((base + 19u)));
    let _e790 = local_55[0];
    local_56 = u32(_e790);
    let _e794 = local_55[1];
    observations_1[u32(_e794)] = u32(_e778);
    let _e799 = unsigned_values[0i];
    let _e801 = observations;
    local_57 = _e801;
    let _e807 = local_57[1];
    local_57[1] = (_e807 + u32((base + 20u)));
    let _e811 = local_57[0];
    local_58 = u32(_e811);
    let _e815 = local_57[1];
    observations_1[u32(_e815)] = u32(_e799);
    let _e820 = unsigned_values[1i];
    let _e822 = observations;
    local_59 = _e822;
    let _e828 = local_59[1];
    local_59[1] = (_e828 + u32((base + 21u)));
    let _e832 = local_59[0];
    local_60 = u32(_e832);
    let _e836 = local_59[1];
    observations_1[u32(_e836)] = u32(_e820);
    let _e841 = unsigned_values[2i];
    let _e843 = observations;
    local_61 = _e843;
    let _e849 = local_61[1];
    local_61[1] = (_e849 + u32((base + 22u)));
    let _e853 = local_61[0];
    local_62 = u32(_e853);
    let _e857 = local_61[1];
    observations_1[u32(_e857)] = u32(_e841);
    let _e862 = samples[0i];
    let _e864 = observations;
    local_63 = _e864;
    let _e870 = local_63[1];
    local_63[1] = (_e870 + u32((base + 23u)));
    let _e874 = local_63[0];
    local_64 = u32(_e874);
    let _e878 = local_63[1];
    observations_1[u32(_e878)] = bitcast<u32>(_e862);
    let _e883 = samples[1i];
    let _e885 = observations;
    local_65 = _e885;
    let _e891 = local_65[1];
    local_65[1] = (_e891 + u32((base + 24u)));
    let _e895 = local_65[0];
    local_66 = u32(_e895);
    let _e899 = local_65[1];
    observations_1[u32(_e899)] = bitcast<u32>(_e883);
    let _e904 = samples[2i];
    let _e906 = observations;
    local_67 = _e906;
    let _e912 = local_67[1];
    local_67[1] = (_e912 + u32((base + 25u)));
    let _e916 = local_67[0];
    local_68 = u32(_e916);
    let _e920 = local_67[1];
    observations_1[u32(_e920)] = bitcast<u32>(_e904);
    let _e925 = flags[0i];
    let _e927 = observations;
    local_69 = _e927;
    let _e933 = local_69[1];
    local_69[1] = (_e933 + u32((base + 26u)));
    let _e937 = local_69[0];
    local_70 = u32(_e937);
    let _e941 = local_69[1];
    observations_1[u32(_e941)] = u32(_e925);
    let _e946 = flags[1i];
    let _e948 = observations;
    local_71 = _e948;
    let _e954 = local_71[1];
    local_71[1] = (_e954 + u32((base + 27u)));
    let _e958 = local_71[0];
    local_72 = u32(_e958);
    let _e962 = local_71[1];
    observations_1[u32(_e962)] = u32(_e946);
    let _e967 = flags[2i];
    let _e969 = observations;
    local_73 = _e969;
    let _e975 = local_73[1];
    local_73[1] = (_e975 + u32((base + 28u)));
    let _e979 = local_73[0];
    local_74 = u32(_e979);
    let _e983 = local_73[1];
    observations_1[u32(_e983)] = u32(_e967);
    let _e988 = const_values[0i];
    let _e990 = observations;
    local_75 = _e990;
    let _e996 = local_75[1];
    local_75[1] = (_e996 + u32((base + 29u)));
    let _e1000 = local_75[0];
    local_76 = u32(_e1000);
    let _e1004 = local_75[1];
    observations_1[u32(_e1004)] = u32(_e988);
    let _e1009 = const_values[1i];
    let _e1011 = observations;
    local_77 = _e1011;
    let _e1017 = local_77[1];
    local_77[1] = (_e1017 + u32((base + 30u)));
    let _e1021 = local_77[0];
    local_78 = u32(_e1021);
    let _e1025 = local_77[1];
    observations_1[u32(_e1025)] = u32(_e1009);
    let _e1030 = const_values[2i];
    let _e1032 = observations;
    local_79 = _e1032;
    let _e1038 = local_79[1];
    local_79[1] = (_e1038 + u32((base + 31u)));
    let _e1042 = local_79[0];
    local_80 = u32(_e1042);
    let _e1046 = local_79[1];
    observations_1[u32(_e1046)] = u32(_e1030);
    let _e1052 = vectors[0i].x;
    let _e1054 = observations;
    local_81 = _e1054;
    let _e1060 = local_81[1];
    local_81[1] = (_e1060 + u32((base + 32u)));
    let _e1064 = local_81[0];
    local_82 = u32(_e1064);
    let _e1068 = local_81[1];
    observations_1[u32(_e1068)] = u32(_e1052);
    let _e1074 = vectors[0i].y;
    let _e1076 = observations;
    local_83 = _e1076;
    let _e1082 = local_83[1];
    local_83[1] = (_e1082 + u32((base + 33u)));
    let _e1086 = local_83[0];
    local_84 = u32(_e1086);
    let _e1090 = local_83[1];
    observations_1[u32(_e1090)] = u32(_e1074);
    let _e1096 = vectors[1i].x;
    let _e1098 = observations;
    local_85 = _e1098;
    let _e1104 = local_85[1];
    local_85[1] = (_e1104 + u32((base + 34u)));
    let _e1108 = local_85[0];
    local_86 = u32(_e1108);
    let _e1112 = local_85[1];
    observations_1[u32(_e1112)] = u32(_e1096);
    let _e1118 = vectors[1i].y;
    let _e1120 = observations;
    local_87 = _e1120;
    let _e1126 = local_87[1];
    local_87[1] = (_e1126 + u32((base + 35u)));
    let _e1130 = local_87[0];
    local_88 = u32(_e1130);
    let _e1134 = local_87[1];
    observations_1[u32(_e1134)] = u32(_e1118);
    let _e1140 = vectors[2i].x;
    let _e1142 = observations;
    local_89 = _e1142;
    let _e1148 = local_89[1];
    local_89[1] = (_e1148 + u32((base + 36u)));
    let _e1152 = local_89[0];
    local_90 = u32(_e1152);
    let _e1156 = local_89[1];
    observations_1[u32(_e1156)] = u32(_e1140);
    let _e1162 = vectors[2i].y;
    let _e1164 = observations;
    local_91 = _e1164;
    let _e1170 = local_91[1];
    local_91[1] = (_e1170 + u32((base + 37u)));
    let _e1174 = local_91[0];
    local_92 = u32(_e1174);
    let _e1178 = local_91[1];
    observations_1[u32(_e1178)] = u32(_e1162);
    let _e1184 = self_[0i].first;
    let _e1186 = observations;
    local_93 = _e1186;
    let _e1192 = local_93[1];
    local_93[1] = (_e1192 + u32((base + 38u)));
    let _e1196 = local_93[0];
    local_94 = u32(_e1196);
    let _e1200 = local_93[1];
    observations_1[u32(_e1200)] = u32(_e1184);
    let _e1206 = self_[0i].second;
    let _e1208 = observations;
    local_95 = _e1208;
    let _e1214 = local_95[1];
    local_95[1] = (_e1214 + u32((base + 39u)));
    let _e1218 = local_95[0];
    local_96 = u32(_e1218);
    let _e1222 = local_95[1];
    observations_1[u32(_e1222)] = u32(_e1206);
    let _e1228 = self_[1i].first;
    let _e1230 = observations;
    local_97 = _e1230;
    let _e1236 = local_97[1];
    local_97[1] = (_e1236 + u32((base + 40u)));
    let _e1240 = local_97[0];
    local_98 = u32(_e1240);
    let _e1244 = local_97[1];
    observations_1[u32(_e1244)] = u32(_e1228);
    let _e1250 = self_[1i].second;
    let _e1252 = observations;
    local_99 = _e1252;
    let _e1258 = local_99[1];
    local_99[1] = (_e1258 + u32((base + 41u)));
    let _e1262 = local_99[0];
    local_100 = u32(_e1262);
    let _e1266 = local_99[1];
    observations_1[u32(_e1266)] = u32(_e1250);
    let _e1271 = next_values[0i];
    let _e1273 = observations;
    local_101 = _e1273;
    let _e1279 = local_101[1];
    local_101[1] = (_e1279 + u32((base + 42u)));
    let _e1283 = local_101[0];
    local_102 = u32(_e1283);
    let _e1287 = local_101[1];
    observations_1[u32(_e1287)] = u32(_e1271);
    let _e1292 = next_values[1i];
    let _e1294 = observations;
    local_103 = _e1294;
    let _e1300 = local_103[1];
    local_103[1] = (_e1300 + u32((base + 43u)));
    let _e1304 = local_103[0];
    local_104 = u32(_e1304);
    let _e1308 = local_103[1];
    observations_1[u32(_e1308)] = u32(_e1292);
    let _e1312 = observations;
    local_105 = _e1312;
    let _e1318 = local_105[1];
    local_105[1] = (_e1318 + u32((base + 44u)));
    let _e1322 = local_105[0];
    local_106 = u32(_e1322);
    let _e1326 = local_105[1];
    observations_1[u32(_e1326)] = u32(scalar);
    let _e1329 = reset_sum;
    let _e1331 = observations;
    local_107 = _e1331;
    let _e1337 = local_107[1];
    local_107[1] = (_e1337 + u32((base + 45u)));
    let _e1341 = local_107[0];
    local_108 = u32(_e1341);
    let _e1345 = local_107[1];
    observations_1[u32(_e1345)] = u32(_e1329);
    let _e1351 = shapes[0i].x;
    let _e1352 = observations;
    local_109 = _e1352;
    let _e1358 = local_109[1];
    local_109[1] = (_e1358 + u32((base + 46u)));
    let _e1362 = local_109[0];
    local_110 = u32(_e1362);
    let _e1366 = local_109[1];
    observations_1[u32(_e1366)] = _e1351;
    let _e1372 = shapes[0i].y;
    let _e1373 = observations;
    local_111 = _e1373;
    let _e1379 = local_111[1];
    local_111[1] = (_e1379 + u32((base + 47u)));
    let _e1383 = local_111[0];
    local_112 = u32(_e1383);
    let _e1387 = local_111[1];
    observations_1[u32(_e1387)] = _e1372;
    let _e1393 = shapes[0i].z;
    let _e1394 = observations;
    local_113 = _e1394;
    let _e1400 = local_113[1];
    local_113[1] = (_e1400 + u32((base + 48u)));
    let _e1404 = local_113[0];
    local_114 = u32(_e1404);
    let _e1408 = local_113[1];
    observations_1[u32(_e1408)] = _e1393;
    let _e1414 = shapes[2i].x;
    let _e1415 = observations;
    local_115 = _e1415;
    let _e1421 = local_115[1];
    local_115[1] = (_e1421 + u32((base + 49u)));
    let _e1425 = local_115[0];
    local_116 = u32(_e1425);
    let _e1429 = local_115[1];
    observations_1[u32(_e1429)] = _e1414;
    let _e1435 = shapes[2i].y;
    let _e1436 = observations;
    local_117 = _e1436;
    let _e1442 = local_117[1];
    local_117[1] = (_e1442 + u32((base + 50u)));
    let _e1446 = local_117[0];
    local_118 = u32(_e1446);
    let _e1450 = local_117[1];
    observations_1[u32(_e1450)] = _e1435;
    let _e1456 = shapes[2i].z;
    let _e1457 = observations;
    local_119 = _e1457;
    let _e1463 = local_119[1];
    local_119[1] = (_e1463 + u32((base + 51u)));
    let _e1467 = local_119[0];
    local_120 = u32(_e1467);
    let _e1471 = local_119[1];
    observations_1[u32(_e1471)] = _e1456;
    let _e1474 = sum_values(value);
    let _e1476 = observations;
    local_121 = _e1476;
    let _e1482 = local_121[1];
    local_121[1] = (_e1482 + u32((base + 52u)));
    let _e1486 = local_121[0];
    local_122 = u32(_e1486);
    let _e1490 = local_121[1];
    observations_1[u32(_e1490)] = u32(_e1474);
    let _e1495 = first_value_int((value + 7i));
    let _e1497 = observations;
    local_123 = _e1497;
    let _e1503 = local_123[1];
    local_123[1] = (_e1503 + u32((base + 53u)));
    let _e1507 = local_123[0];
    local_124 = u32(_e1507);
    let _e1511 = local_123[1];
    observations_1[u32(_e1511)] = u32(_e1495);
    let _e1517 = copies[0i].first;
    let _e1519 = observations;
    local_125 = _e1519;
    let _e1525 = local_125[1];
    local_125[1] = (_e1525 + u32((base + 54u)));
    let _e1529 = local_125[0];
    local_126 = u32(_e1529);
    let _e1533 = local_125[1];
    observations_1[u32(_e1533)] = u32(_e1517);
    let _e1539 = copies[1i].second;
    let _e1541 = observations;
    local_127 = _e1541;
    let _e1547 = local_127[1];
    local_127[1] = (_e1547 + u32((base + 55u)));
    let _e1551 = local_127[0];
    local_128 = u32(_e1551);
    let _e1555 = local_127[1];
    observations_1[u32(_e1555)] = u32(_e1539);
    let _e1559 = source.first;
    let _e1561 = observations;
    local_129 = _e1561;
    let _e1567 = local_129[1];
    local_129[1] = (_e1567 + u32((base + 56u)));
    let _e1571 = local_129[0];
    local_130 = u32(_e1571);
    let _e1575 = local_129[1];
    observations_1[u32(_e1575)] = u32(_e1559);
    let _e1582 = matrix[0i][0i];
    let _e1583 = observations;
    local_131 = _e1583;
    let _e1589 = local_131[1];
    local_131[1] = (_e1589 + u32((base + 57u)));
    let _e1593 = local_131[0];
    local_132 = u32(_e1593);
    let _e1597 = local_131[1];
    observations_1[u32(_e1597)] = _e1582;
    let _e1604 = matrix[0i][1i];
    let _e1605 = observations;
    local_133 = _e1605;
    let _e1611 = local_133[1];
    local_133[1] = (_e1611 + u32((base + 58u)));
    let _e1615 = local_133[0];
    local_134 = u32(_e1615);
    let _e1619 = local_133[1];
    observations_1[u32(_e1619)] = _e1604;
    let _e1626 = matrix[1i][0i];
    let _e1627 = observations;
    local_135 = _e1627;
    let _e1633 = local_135[1];
    local_135[1] = (_e1633 + u32((base + 59u)));
    let _e1637 = local_135[0];
    local_136 = u32(_e1637);
    let _e1641 = local_135[1];
    observations_1[u32(_e1641)] = _e1626;
    let _e1648 = matrix[1i][1i];
    let _e1649 = observations;
    local_137 = _e1649;
    let _e1655 = local_137[1];
    local_137[1] = (_e1655 + u32((base + 60u)));
    let _e1659 = local_137[0];
    local_138 = u32(_e1659);
    let _e1663 = local_137[1];
    observations_1[u32(_e1663)] = _e1648;
    let _e1668 = grouped[0i];
    let _e1670 = observations;
    local_139 = _e1670;
    let _e1676 = local_139[1];
    local_139[1] = (_e1676 + u32((base + 61u)));
    let _e1680 = local_139[0];
    local_140 = u32(_e1680);
    let _e1684 = local_139[1];
    observations_1[u32(_e1684)] = u32(_e1668);
    let _e1689 = grouped[1i];
    let _e1691 = observations;
    local_141 = _e1691;
    let _e1697 = local_141[1];
    local_141[1] = (_e1697 + u32((base + 62u)));
    let _e1701 = local_141[0];
    local_142 = u32(_e1701);
    let _e1705 = local_141[1];
    observations_1[u32(_e1705)] = u32(_e1689);
    local_13 = u32();
    local_14 = i32();
    values = array<u32, 2>();
    values[0] = 4u;
    values[1] = 0u;
    let _e1719 = values;
    local_13 = u32(1i);
    local_143 = _e1719;
    let _e1724 = local_13;
    let _e1726 = local_143[1];
    local_143[1] = (_e1726 + _e1724);
    let _e1730 = local_143[0];
    local_144 = u32(_e1730);
    let _e1734 = local_143[1];
    let _e1737 = grouped[u32(_e1734)];
    local_14 = _e1737;
    let _e1739 = local_14;
    let _e1741 = observations;
    local_145 = _e1741;
    let _e1747 = local_145[1];
    local_145[1] = (_e1747 + u32((base + 63u)));
    let _e1751 = local_145[0];
    local_146 = u32(_e1751);
    let _e1755 = local_145[1];
    observations_1[u32(_e1755)] = u32(_e1739);
}
