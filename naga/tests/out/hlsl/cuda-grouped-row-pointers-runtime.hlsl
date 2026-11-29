struct type_5 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input_1 : register(t0);
RWByteAddressBuffer output_1 : register(u1);
cbuffer count : register(b2) { type_5 count; }

typedef uint ret_ZeroValuearray2_uint_[2];
ret_ZeroValuearray2_uint_ ZeroValuearray2_uint_() {
    return (uint[2])0;
}

int ZeroValueint() {
    return (int)0;
}

[numthreads(4, 1, 1)]
void grouped_row_pointers_runtime(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint input[2] = (uint[2])0;
    uint output[2] = (uint[2])0;
    uint local[2] = (uint[2])0;
    uint readonly[2] = (uint[2])0;
    uint local_1[2] = (uint[2])0;
    uint local_2 = (uint)0;
    int a[2][3] = (int[2][3])0;
    int b[2][3] = (int[2][3])0;
    uint row[2] = (uint[2])0;
    uint local_3[2] = (uint[2])0;
    uint saved[2] = (uint[2])0;
    uint local_4[2] = (uint[2])0;
    uint local_5[2] = (uint[2])0;
    uint local_6 = (uint)0;
    uint local_7[2] = (uint[2])0;
    uint local_8 = (uint)0;
    uint local_9[2] = (uint[2])0;
    uint local_10 = (uint)0;
    uint cursor = (uint)0;
    uint local_11[2] = (uint[2])0;
    uint local_12 = (uint)0;
    uint local_13[2] = (uint[2])0;
    uint local_14 = (uint)0;
    uint local_15[2] = (uint[2])0;
    uint local_16 = (uint)0;
    uint local_17[2] = (uint[2])0;
    uint local_18[2] = (uint[2])0;
    uint local_19 = (uint)0;
    uint local_20[2] = (uint[2])0;
    uint local_21 = (uint)0;
    uint local_22 = (uint)0;
    uint chosen[2] = (uint[2])0;
    uint local_23[2] = (uint[2])0;
    uint local_24[2] = (uint[2])0;
    uint local_25 = (uint)0;
    uint local_26[2] = (uint[2])0;
    uint local_27 = (uint)0;
    uint local_28[2] = (uint[2])0;
    uint local_29 = (uint)0;
    uint local_30[2] = (uint[2])0;
    uint local_31 = (uint)0;
    uint local_32[2] = (uint[2])0;
    uint local_33 = (uint)0;
    uint local_34[2] = (uint[2])0;
    bool local_35 = (bool)0;
    uint local_36[2] = (uint[2])0;
    uint local_37 = (uint)0;
    uint local_38[2] = (uint[2])0;
    uint local_39 = (uint)0;
    uint local_40 = (uint)0;
    uint local_41[2] = (uint[2])0;
    uint local_42 = (uint)0;
    uint local_43 = (uint)0;
    uint local_44[2] = (uint[2])0;
    uint local_45[2] = (uint[2])0;
    uint local_46 = (uint)0;
    uint local_47 = (uint)0;
    int local_48 = (int)0;
    uint local_49[2] = (uint[2])0;
    uint local_50 = (uint)0;
    uint local_51 = (uint)0;
    uint local_52[2] = (uint[2])0;
    uint local_53 = (uint)0;
    uint local_54 = (uint)0;
    int local_55 = (int)0;
    uint local_56[2] = (uint[2])0;
    uint local_57 = (uint)0;
    uint local_58 = (uint)0;
    uint local_59[2] = (uint[2])0;
    uint local_60[2] = (uint[2])0;
    uint local_61 = (uint)0;
    uint local_62 = (uint)0;
    int local_63 = (int)0;
    uint local_64[2] = (uint[2])0;
    uint local_65 = (uint)0;
    uint local_66 = (uint)0;
    uint local_67[2] = (uint[2])0;
    uint local_68 = (uint)0;
    uint local_69 = (uint)0;
    uint local_70[2] = (uint[2])0;
    uint local_71 = (uint)0;
    uint local_72 = (uint)0;
    int local_73 = (int)0;
    uint local_74[2] = (uint[2])0;
    uint local_75 = (uint)0;
    uint local_76 = (uint)0;
    uint local_77 = (uint)0;
    uint local_78[2] = (uint[2])0;
    uint local_79 = (uint)0;
    uint local_80 = (uint)0;
    uint local_81[2] = (uint[2])0;
    uint local_82 = (uint)0;
    uint local_83 = (uint)0;
    uint local_84[2] = (uint[2])0;
    uint local_85 = (uint)0;
    uint local_86 = (uint)0;
    uint local_87[2] = (uint[2])0;
    uint local_88 = (uint)0;
    uint local_89 = (uint)0;
    uint local_90[2] = (uint[2])0;
    uint local_91 = (uint)0;
    uint local_92 = (uint)0;
    uint local_93[2] = (uint[2])0;
    uint local_94[2] = (uint[2])0;
    uint local_95[2] = (uint[2])0;
    uint local_96 = (uint)0;
    uint local_97 = (uint)0;
    uint local_98[2] = (uint[2])0;
    uint local_99 = (uint)0;
    uint local_100 = (uint)0;
    int local_101 = (int)0;
    uint local_102[2] = (uint[2])0;
    uint local_103 = (uint)0;
    uint local_104 = (uint)0;

    input = ZeroValuearray2_uint_();
    input[0] = 2u;
    input[1] = 0u;
    output = ZeroValuearray2_uint_();
    output[0] = 3u;
    output[1] = 0u;
    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint _e24[2] = input;
    local = _e24;
    uint _e26[2] = local;
    readonly = _e26;
    uint _e29 = readonly[1];
    readonly[1] = (_e29 + lane);
    uint _e33[2] = readonly;
    local_1 = _e33;
    local_2 = uint(int(0));
    uint _e40[2] = local_1;
    local_41 = _e40;
    uint _e42 = local_2;
    uint _e44 = local_41[1];
    local_41[1] = (_e44 + _e42);
    uint _e48 = local_41[0];
    local_42 = uint(_e48);
    uint _e52 = local_41[1];
    local_43 = uint(_e52);
    uint _e55 = local_43;
    int seed = asint(input_1.Load(uint(int(0))*4+_e55*12));
    a[0][0] = seed;
    a[0][1] = asint(asuint(seed) + asuint(int(1)));
    a[0][2] = asint(asuint(seed) + asuint(int(2)));
    a[1][0] = asint(asuint(seed) + asuint(int(3)));
    a[1][1] = asint(asuint(seed) + asuint(int(4)));
    a[1][2] = asint(asuint(seed) + asuint(int(5)));
    b[0][0] = asint(asuint(seed) + asuint(int(10)));
    b[0][1] = asint(asuint(seed) + asuint(int(11)));
    b[0][2] = asint(asuint(seed) + asuint(int(12)));
    b[1][0] = asint(asuint(seed) + asuint(int(13)));
    b[1][1] = asint(asuint(seed) + asuint(int(14)));
    b[1][2] = asint(asuint(seed) + asuint(int(15)));
    row = ZeroValuearray2_uint_();
    row[0] = 4u;
    row[1] = 0u;
    uint _e107[2] = row;
    local_3 = _e107;
    uint _e109[2] = local_3;
    saved = _e109;
    local_44 = ZeroValuearray2_uint_();
    local_44[0] = 5u;
    local_44[1] = 0u;
    uint _e117[2] = local_44;
    row = _e117;
    uint base = (4u + (lane * 16u));
    uint _e123[2] = saved;
    local_5 = _e123;
    local_6 = uint(int(1));
    uint _e129 = uint(int(2));
    uint _e130[2] = local_5;
    local_45 = _e130;
    uint _e132 = local_6;
    uint _e134 = local_45[1];
    local_45[1] = (_e134 + _e132);
    uint _e138 = local_45[0];
    local_46 = uint(_e138);
    uint _e142 = local_45[1];
    local_47 = uint(_e142);
    local_48 = ZeroValueint();
    uint _e147 = local_46;
    switch(_e147) {
        case 4u: {
            uint _e148 = local_47;
            int _e151 = a[min(uint(_e148), 1u)][min(uint(_e129), 2u)];
            local_48 = _e151;
            break;
        }
        case 5u: {
            uint _e152 = local_47;
            int _e155 = b[min(uint(_e152), 1u)][min(uint(_e129), 2u)];
            local_48 = _e155;
            break;
        }
        default: {
            break;
        }
    }
    int _e156 = local_48;
    uint _e159[2] = output;
    local_4 = _e159;
    uint _e161[2] = local_4;
    local_49 = _e161;
    uint _e164 = local_49[1];
    local_49[1] = (_e164 + base);
    uint _e168 = local_49[0];
    local_50 = uint(_e168);
    uint _e172 = local_49[1];
    local_51 = uint(_e172);
    uint _e175 = local_51;
    output_1.Store(_e175*4, asuint(uint(_e156)));
    uint _e178[2] = row;
    local_9 = _e178;
    local_10 = uint(int(1));
    uint _e184 = uint(int(2));
    uint _e185[2] = local_9;
    local_52 = _e185;
    uint _e187 = local_10;
    uint _e189 = local_52[1];
    local_52[1] = (_e189 + _e187);
    uint _e193 = local_52[0];
    local_53 = uint(_e193);
    uint _e197 = local_52[1];
    local_54 = uint(_e197);
    local_55 = ZeroValueint();
    uint _e202 = local_53;
    switch(_e202) {
        case 4u: {
            uint _e203 = local_54;
            int _e206 = a[min(uint(_e203), 1u)][min(uint(_e184), 2u)];
            local_55 = _e206;
            break;
        }
        case 5u: {
            uint _e207 = local_54;
            int _e210 = b[min(uint(_e207), 1u)][min(uint(_e184), 2u)];
            local_55 = _e210;
            break;
        }
        default: {
            break;
        }
    }
    int _e211 = local_55;
    uint _e213[2] = output;
    local_7 = _e213;
    local_8 = uint((base + 1u));
    uint _e219[2] = local_7;
    local_56 = _e219;
    uint _e221 = local_8;
    uint _e223 = local_56[1];
    local_56[1] = (_e223 + _e221);
    uint _e227 = local_56[0];
    local_57 = uint(_e227);
    uint _e231 = local_56[1];
    local_58 = uint(_e231);
    uint _e234 = local_58;
    output_1.Store(_e234*4, asuint(uint(_e211)));
    cursor = 0u;
    uint _e238 = cursor;
    cursor = (_e238 + uint(int(1)));
    local_59 = ZeroValuearray2_uint_();
    local_59[0] = 4u;
    local_59[1] = 0u;
    uint _e249 = local_59[1];
    local_59[1] = (_e249 + _e238);
    uint _e252[2] = local_59;
    row = _e252;
    uint _e253[2] = row;
    local_13 = _e253;
    local_14 = uint(int(0));
    uint _e259 = uint(int(2));
    uint _e260[2] = local_13;
    local_60 = _e260;
    uint _e262 = local_14;
    uint _e264 = local_60[1];
    local_60[1] = (_e264 + _e262);
    uint _e268 = local_60[0];
    local_61 = uint(_e268);
    uint _e272 = local_60[1];
    local_62 = uint(_e272);
    local_63 = ZeroValueint();
    uint _e277 = local_61;
    switch(_e277) {
        case 4u: {
            uint _e278 = local_62;
            int _e281 = a[min(uint(_e278), 1u)][min(uint(_e259), 2u)];
            local_63 = _e281;
            break;
        }
        case 5u: {
            uint _e282 = local_62;
            int _e285 = b[min(uint(_e282), 1u)][min(uint(_e259), 2u)];
            local_63 = _e285;
            break;
        }
        default: {
            break;
        }
    }
    int _e286 = local_63;
    uint _e288[2] = output;
    local_11 = _e288;
    local_12 = uint((base + 2u));
    uint _e294[2] = local_11;
    local_64 = _e294;
    uint _e296 = local_12;
    uint _e298 = local_64[1];
    local_64[1] = (_e298 + _e296);
    uint _e302 = local_64[0];
    local_65 = uint(_e302);
    uint _e306 = local_64[1];
    local_66 = uint(_e306);
    uint _e309 = local_66;
    output_1.Store(_e309*4, asuint(uint(_e286)));
    uint _e311 = cursor;
    uint _e312[2] = output;
    local_15 = _e312;
    local_16 = uint((base + 3u));
    uint _e318[2] = local_15;
    local_67 = _e318;
    uint _e320 = local_16;
    uint _e322 = local_67[1];
    local_67[1] = (_e322 + _e320);
    uint _e326 = local_67[0];
    local_68 = uint(_e326);
    uint _e330 = local_67[1];
    local_69 = uint(_e330);
    uint _e333 = local_69;
    output_1.Store(_e333*4, asuint(_e311));
    uint _e335[2] = row;
    local_17 = _e335;
    uint _e338 = row[1];
    row[1] = (_e338 + 1u);
    uint _e342[2] = row;
    local_20 = _e342;
    local_21 = uint(int(0));
    uint _e348 = uint(int(0));
    uint _e349[2] = local_20;
    local_70 = _e349;
    uint _e351 = local_21;
    uint _e353 = local_70[1];
    local_70[1] = (_e353 + _e351);
    uint _e357 = local_70[0];
    local_71 = uint(_e357);
    uint _e361 = local_70[1];
    local_72 = uint(_e361);
    local_73 = ZeroValueint();
    uint _e366 = local_71;
    switch(_e366) {
        case 4u: {
            uint _e367 = local_72;
            int _e370 = a[min(uint(_e367), 1u)][min(uint(_e348), 2u)];
            local_73 = _e370;
            break;
        }
        case 5u: {
            uint _e371 = local_72;
            int _e374 = b[min(uint(_e371), 1u)][min(uint(_e348), 2u)];
            local_73 = _e374;
            break;
        }
        default: {
            break;
        }
    }
    int _e375 = local_73;
    uint _e377[2] = output;
    local_18 = _e377;
    local_19 = uint((base + 4u));
    uint _e383[2] = local_18;
    local_74 = _e383;
    uint _e385 = local_19;
    uint _e387 = local_74[1];
    local_74[1] = (_e387 + _e385);
    uint _e391 = local_74[0];
    local_75 = uint(_e391);
    uint _e395 = local_74[1];
    local_76 = uint(_e395);
    uint _e398 = local_76;
    output_1.Store(_e398*4, asuint(uint(_e375)));
    if (((lane & 1u) != 0u)) {
        local_22 = 5u;
    } else {
        local_22 = 8u;
    }
    uint _e409 = local_22;
    switch(_e409) {
        case 5u: {
            local_40 = 5u;
            break;
        }
        default: {
            local_40 = 7u;
            break;
        }
    }
    uint _e415 = local_40;
    switch(_e415) {
        case 5u: {
            local_77 = 5u;
            break;
        }
        default: {
            local_77 = 7u;
            break;
        }
    }
    uint _e421 = local_77;
    switch(_e421) {
        case 5u: {
            chosen = ZeroValuearray2_uint_();
            chosen[0] = 4u;
            chosen[1] = 0u;
            break;
        }
        default: {
            chosen = ZeroValuearray2_uint_();
            chosen[0] = 5u;
            chosen[1] = 0u;
            break;
        }
    }
    int _e436 = int((70u + lane));
    uint _e438[2] = chosen;
    local_23 = _e438;
    uint _e441 = uint(int(1));
    uint _e442[2] = local_23;
    local_78 = _e442;
    uint _e445 = local_78[0];
    local_79 = uint(_e445);
    uint _e449 = local_78[1];
    local_80 = uint(_e449);
    uint _e452 = local_79;
    switch(_e452) {
        case 4u: {
            uint _e453 = local_80;
            a[min(uint(_e453), 1u)][min(uint(_e441), 2u)] = _e436;
            break;
        }
        default: {
            uint _e456 = local_80;
            b[min(uint(_e456), 1u)][min(uint(_e441), 2u)] = _e436;
            break;
        }
    }
    int _e463 = a[int(0)][int(1)];
    uint _e465[2] = output;
    local_24 = _e465;
    local_25 = uint((base + 5u));
    uint _e471[2] = local_24;
    local_81 = _e471;
    uint _e473 = local_25;
    uint _e475 = local_81[1];
    local_81[1] = (_e475 + _e473);
    uint _e479 = local_81[0];
    local_82 = uint(_e479);
    uint _e483 = local_81[1];
    local_83 = uint(_e483);
    uint _e486 = local_83;
    output_1.Store(_e486*4, asuint(uint(_e463)));
    int _e492 = b[int(0)][int(1)];
    uint _e494[2] = output;
    local_26 = _e494;
    local_27 = uint((base + 6u));
    uint _e500[2] = local_26;
    local_84 = _e500;
    uint _e502 = local_27;
    uint _e504 = local_84[1];
    local_84[1] = (_e504 + _e502);
    uint _e508 = local_84[0];
    local_85 = uint(_e508);
    uint _e512 = local_84[1];
    local_86 = uint(_e512);
    uint _e515 = local_86;
    output_1.Store(_e515*4, asuint(uint(_e492)));
    uint _e517[2] = readonly;
    local_30 = _e517;
    local_31 = uint(int(0));
    uint _e524[2] = local_30;
    local_87 = _e524;
    uint _e526 = local_31;
    uint _e528 = local_87[1];
    local_87[1] = (_e528 + _e526);
    uint _e532 = local_87[0];
    local_88 = uint(_e532);
    uint _e536 = local_87[1];
    local_89 = uint(_e536);
    uint _e539 = local_89;
    int _e542 = asint(input_1.Load(uint(int(2))*4+_e539*12));
    uint _e544[2] = output;
    local_28 = _e544;
    local_29 = uint((base + 7u));
    uint _e550[2] = local_28;
    local_90 = _e550;
    uint _e552 = local_29;
    uint _e554 = local_90[1];
    local_90[1] = (_e554 + _e552);
    uint _e558 = local_90[0];
    local_91 = uint(_e558);
    uint _e562 = local_90[1];
    local_92 = uint(_e562);
    uint _e565 = local_92;
    output_1.Store(_e565*4, asuint(uint(_e542)));
    local_93 = ZeroValuearray2_uint_();
    local_93[0] = 1u;
    uint _e571[2] = local_93;
    row = _e571;
    uint _e572[2] = row;
    local_34 = _e572;
    uint _e574[2] = local_34;
    local_94 = _e574;
    uint _e577 = local_94[0];
    local_35 = (_e577 == 1u);
    bool _e581 = local_35;
    uint _e583[2] = output;
    local_32 = _e583;
    local_33 = uint((base + 8u));
    uint _e589[2] = local_32;
    local_95 = _e589;
    uint _e591 = local_33;
    uint _e593 = local_95[1];
    local_95[1] = (_e593 + _e591);
    uint _e597 = local_95[0];
    local_96 = uint(_e597);
    uint _e601 = local_95[1];
    local_97 = uint(_e601);
    uint _e604 = local_97;
    output_1.Store(_e604*4, asuint(uint(_e581)));
    uint _e606[2] = saved;
    local_38 = _e606;
    local_39 = uint(int(0));
    uint _e612 = uint(int(0));
    uint _e613[2] = local_38;
    local_98 = _e613;
    uint _e615 = local_39;
    uint _e617 = local_98[1];
    local_98[1] = (_e617 + _e615);
    uint _e621 = local_98[0];
    local_99 = uint(_e621);
    uint _e625 = local_98[1];
    local_100 = uint(_e625);
    local_101 = ZeroValueint();
    uint _e630 = local_99;
    switch(_e630) {
        case 4u: {
            uint _e631 = local_100;
            int _e634 = a[min(uint(_e631), 1u)][min(uint(_e612), 2u)];
            local_101 = _e634;
            break;
        }
        case 5u: {
            uint _e635 = local_100;
            int _e638 = b[min(uint(_e635), 1u)][min(uint(_e612), 2u)];
            local_101 = _e638;
            break;
        }
        default: {
            break;
        }
    }
    int _e639 = local_101;
    uint _e641[2] = output;
    local_36 = _e641;
    local_37 = uint((base + 9u));
    uint _e647[2] = local_36;
    local_102 = _e647;
    uint _e649 = local_37;
    uint _e651 = local_102[1];
    local_102[1] = (_e651 + _e649);
    uint _e655 = local_102[0];
    local_103 = uint(_e655);
    uint _e659 = local_102[1];
    local_104 = uint(_e659);
    uint _e662 = local_104;
    output_1.Store(_e662*4, asuint(uint(_e639)));
}
