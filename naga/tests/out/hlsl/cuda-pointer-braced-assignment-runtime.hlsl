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

uint ZeroValueuint() {
    return (uint)0;
}

[numthreads(4, 1, 1)]
void pointer_braced_assignment(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint input[2] = (uint[2])0;
    uint output[2] = (uint[2])0;
    int a[3] = (int[3])0;
    int b[3] = (int[3])0;
    uint p[2] = (uint[2])0;
    uint q[2] = (uint[2])0;
    uint saved[2] = (uint[2])0;
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint order = (uint)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    uint local_5 = (uint)0;
    uint local_6 = (uint)0;
    uint local_7 = (uint)0;
    uint local_8[2] = (uint[2])0;
    uint chosen[2] = (uint[2])0;
    uint local_9 = (uint)0;
    uint local_10 = (uint)0;
    uint row[2] = (uint[2])0;
    uint cursor = (uint)0;
    uint local_11 = (uint)0;
    uint readonly[2] = (uint[2])0;
    uint local_12 = (uint)0;
    uint local_13 = (uint)0;
    uint value[2] = (uint[2])0;
    uint local_14 = (uint)0;
    int local_15 = (int)0;
    uint local_16[2] = (uint[2])0;
    uint local_17 = (uint)0;
    uint local_18[2] = (uint[2])0;
    uint local_19[2] = (uint[2])0;
    uint local_20[2] = (uint[2])0;
    uint local_21 = (uint)0;
    uint local_22[2] = (uint[2])0;
    uint local_23[2] = (uint[2])0;
    uint local_24[2] = (uint[2])0;
    uint local_25 = (uint)0;
    uint local_26[2] = (uint[2])0;
    uint local_27[2] = (uint[2])0;
    uint local_28[2] = (uint[2])0;
    uint local_29 = (uint)0;
    uint local_30[2] = (uint[2])0;
    uint local_31[2] = (uint[2])0;
    uint local_32[2] = (uint[2])0;
    int local_33 = (int)0;
    uint local_34[2] = (uint[2])0;
    uint local_35 = (uint)0;
    uint local_36[2] = (uint[2])0;
    int local_37 = (int)0;
    uint local_38[2] = (uint[2])0;
    uint local_39 = (uint)0;
    uint local_40[2] = (uint[2])0;
    uint local_41[2] = (uint[2])0;
    uint local_42 = (uint)0;
    uint local_43[2] = (uint[2])0;
    int local_44 = (int)0;
    uint local_45[2] = (uint[2])0;
    uint local_46 = (uint)0;
    uint local_47[2] = (uint[2])0;
    uint local_48 = (uint)0;
    uint local_49 = (uint)0;
    uint local_50[2] = (uint[2])0;
    uint local_51[2] = (uint[2])0;
    int local_52 = (int)0;
    uint local_53[2] = (uint[2])0;
    uint local_54 = (uint)0;
    uint local_55[2] = (uint[2])0;
    int local_56 = (int)0;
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
    uint local_72[2] = (uint[2])0;
    uint local_73[2] = (uint[2])0;
    uint local_74 = (uint)0;
    uint local_75[2] = (uint[2])0;
    int local_76 = (int)0;
    uint local_77[2] = (uint[2])0;
    uint local_78 = (uint)0;
    uint local_79[2] = (uint[2])0;
    int local_80 = (int)0;
    uint local_81[2] = (uint[2])0;
    uint local_82 = (uint)0;
    uint local_83[2] = (uint[2])0;
    uint local_84[2] = (uint[2])0;
    int local_85 = (int)0;
    uint local_86[2] = (uint[2])0;
    uint local_87 = (uint)0;
    uint local_88[2] = (uint[2])0;
    uint local_89 = (uint)0;
    uint local_90[2] = (uint[2])0;
    int local_91 = (int)0;
    uint local_92[2] = (uint[2])0;
    uint local_93 = (uint)0;
    uint local_94[2] = (uint[2])0;
    int local_95 = (int)0;
    uint local_96[2] = (uint[2])0;
    uint local_97 = (uint)0;
    uint local_98[2] = (uint[2])0;
    uint local_99[2] = (uint[2])0;
    uint local_100[2] = (uint[2])0;
    uint local_101 = (uint)0;
    uint local_102[2] = (uint[2])0;
    uint local_103[2] = (uint[2])0;
    int local_104 = (int)0;
    uint local_105[2] = (uint[2])0;
    uint local_106 = (uint)0;
    uint local_107[2] = (uint[2])0;
    int local_108 = (int)0;
    uint local_109[2] = (uint[2])0;
    uint local_110 = (uint)0;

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
    local_16 = _e24;
    uint _e29 = local_16[1];
    local_16[1] = (_e29 + lane);
    uint _e33 = local_16[0];
    local_17 = uint(_e33);
    uint _e37 = local_16[1];
    int _e42 = asint(input_1.Load(uint(int(0))*4+uint(_e37)*12));
    uint seed = uint(_e42);
    uint base = (4u + (lane * 28u));
    a[0] = int(seed);
    a[1] = int((seed + 1u));
    a[2] = int((seed + 2u));
    b[0] = int((seed + 10u));
    b[1] = int((seed + 11u));
    b[2] = int((seed + 12u));
    p = ZeroValuearray2_uint_();
    p[0] = 4u;
    p[1] = 0u;
    q = ZeroValuearray2_uint_();
    q[0] = 5u;
    q[1] = 0u;
    local_18 = ZeroValuearray2_uint_();
    local_18[0] = 1u;
    uint _e88[2] = local_18;
    p = _e88;
    uint _e90[2] = p;
    local_19 = _e90;
    uint _e93 = local_19[0];
    uint _e98[2] = output;
    local_20 = _e98;
    uint _e101 = local_20[1];
    local_20[1] = (_e101 + base);
    uint _e105 = local_20[0];
    local_21 = uint(_e105);
    uint _e109 = local_20[1];
    output_1.Store(uint(_e109)*4, asuint(uint((_e93 == 1u))));
    local_22 = ZeroValuearray2_uint_();
    local_22[0] = 1u;
    uint _e117[2] = local_22;
    p = _e117;
    uint _e118[2] = p;
    local_23 = _e118;
    uint _e121 = local_23[0];
    uint _e125[2] = output;
    local_24 = _e125;
    uint _e131 = local_24[1];
    local_24[1] = (_e131 + uint((base + 1u)));
    uint _e135 = local_24[0];
    local_25 = uint(_e135);
    uint _e139 = local_24[1];
    output_1.Store(uint(_e139)*4, asuint(uint((_e121 == 1u))));
    local_26 = ZeroValuearray2_uint_();
    local_26[0] = 1u;
    uint _e146[2] = local_26;
    p = _e146;
    uint _e147[2] = p;
    local_27 = _e147;
    uint _e150 = local_27[0];
    uint _e154[2] = output;
    local_28 = _e154;
    uint _e160 = local_28[1];
    local_28[1] = (_e160 + uint((base + 2u)));
    uint _e164 = local_28[0];
    local_29 = uint(_e164);
    uint _e168 = local_28[1];
    output_1.Store(uint(_e168)*4, asuint(uint((_e150 == 1u))));
    local_30 = ZeroValuearray2_uint_();
    local_30[0] = 4u;
    local_30[1] = 0u;
    uint _e177[2] = local_30;
    p = _e177;
    saved = ZeroValuearray2_uint_();
    saved[0] = 1u;
    uint _e182[2] = p;
    saved = _e182;
    local_31 = ZeroValuearray2_uint_();
    local_31[0] = 5u;
    local_31[1] = 0u;
    uint _e190[2] = local_31;
    p = _e190;
    uint _e191[2] = saved;
    local = uint(int(1));
    local_32 = _e191;
    uint _e196 = local;
    uint _e198 = local_32[1];
    local_32[1] = (_e198 + _e196);
    uint _e202 = local_32[0];
    uint _e205 = local_32[1];
    uint _e206 = uint(_e205);
    local_33 = ZeroValueint();
    switch(uint(_e202)) {
        case 5u: {
            int _e210 = b[min(uint(_e206), 2u)];
            local_33 = _e210;
            break;
        }
        case 4u: {
            int _e212 = a[min(uint(_e206), 2u)];
            local_33 = _e212;
            break;
        }
        default: {
            break;
        }
    }
    int _e213 = local_33;
    uint _e215[2] = output;
    local_34 = _e215;
    uint _e221 = local_34[1];
    local_34[1] = (_e221 + uint((base + 3u)));
    uint _e225 = local_34[0];
    local_35 = uint(_e225);
    uint _e229 = local_34[1];
    output_1.Store(uint(_e229)*4, asuint(uint(_e213)));
    uint _e232[2] = p;
    local_1 = uint(int(1));
    local_36 = _e232;
    uint _e237 = local_1;
    uint _e239 = local_36[1];
    local_36[1] = (_e239 + _e237);
    uint _e243 = local_36[0];
    uint _e246 = local_36[1];
    uint _e247 = uint(_e246);
    local_37 = ZeroValueint();
    switch(uint(_e243)) {
        case 5u: {
            int _e251 = b[min(uint(_e247), 2u)];
            local_37 = _e251;
            break;
        }
        case 4u: {
            int _e253 = a[min(uint(_e247), 2u)];
            local_37 = _e253;
            break;
        }
        default: {
            break;
        }
    }
    int _e254 = local_37;
    uint _e256[2] = output;
    local_38 = _e256;
    uint _e262 = local_38[1];
    local_38[1] = (_e262 + uint((base + 4u)));
    uint _e266 = local_38[0];
    local_39 = uint(_e266);
    uint _e270 = local_38[1];
    output_1.Store(uint(_e270)*4, asuint(uint(_e254)));
    order = 0u;
    uint _e275 = order;
    order = ((_e275 * 10u) + 2u);
    local_2 = uint(int(1));
    uint _e283 = order;
    order = ((_e283 * 10u) + 1u);
    local_40 = ZeroValuearray2_uint_();
    local_40[0] = 4u;
    local_40[1] = 0u;
    uint _e294 = local_2;
    uint _e296 = local_40[1];
    local_40[1] = (_e296 + _e294);
    uint _e299[2] = local_40;
    p = _e299;
    uint _e300 = order;
    uint _e301[2] = output;
    local_41 = _e301;
    uint _e307 = local_41[1];
    local_41[1] = (_e307 + uint((base + 5u)));
    uint _e311 = local_41[0];
    local_42 = uint(_e311);
    uint _e315 = local_41[1];
    output_1.Store(uint(_e315)*4, asuint(_e300));
    uint _e318[2] = p;
    local_43 = _e318;
    uint _e321 = local_43[0];
    uint _e324 = local_43[1];
    uint _e325 = uint(_e324);
    local_44 = ZeroValueint();
    switch(uint(_e321)) {
        case 5u: {
            int _e329 = b[min(uint(_e325), 2u)];
            local_44 = _e329;
            break;
        }
        case 4u: {
            int _e331 = a[min(uint(_e325), 2u)];
            local_44 = _e331;
            break;
        }
        default: {
            break;
        }
    }
    int _e332 = local_44;
    uint _e334[2] = output;
    local_45 = _e334;
    uint _e340 = local_45[1];
    local_45[1] = (_e340 + uint((base + 6u)));
    uint _e344 = local_45[0];
    local_46 = uint(_e344);
    uint _e348 = local_45[1];
    output_1.Store(uint(_e348)*4, asuint(uint(_e332)));
    bool flag = ((lane & 1u) != 0u);
    local_5 = uint(int(2));
    if (flag) {
        local_4 = 5u;
        local_3 = 1u;
    } else {
        local_4 = 7u;
        local_3 = 0u;
    }
    uint _e367 = local_4;
    switch(_e367) {
        case 5u: {
            local_12 = 6u;
            break;
        }
        default: {
            local_12 = 19u;
            break;
        }
    }
    local_47 = ZeroValuearray2_uint_();
    local_47[0] = 4u;
    local_47[1] = 0u;
    uint _e378 = local_5;
    uint _e380 = local_47[1];
    local_47[1] = (_e380 + _e378);
    uint _e384 = local_12;
    switch(_e384) {
        case 6u: {
            local_48 = 6u;
            break;
        }
        default: {
            local_48 = 22u;
            break;
        }
    }
    uint _e390 = local_48;
    switch(_e390) {
        case 6u: {
            uint _e391[2] = local_47;
            p = _e391;
            break;
        }
        default: {
            uint _e392[2] = local_47;
            q = _e392;
            break;
        }
    }
    if (flag) {
        local_7 = 5u;
        local_6 = 1u;
    } else {
        local_7 = 7u;
        local_6 = 0u;
    }
    uint _e403 = local_7;
    switch(_e403) {
        case 5u: {
            local_13 = 6u;
            break;
        }
        default: {
            local_13 = 19u;
            break;
        }
    }
    uint _e409 = local_13;
    switch(_e409) {
        case 6u: {
            local_49 = 6u;
            break;
        }
        default: {
            local_49 = 22u;
            break;
        }
    }
    uint _e415 = local_49;
    switch(_e415) {
        case 6u: {
            uint _e416[2] = p;
            local_8 = _e416;
            break;
        }
        default: {
            uint _e419[2] = q;
            local_8 = _e419;
            break;
        }
    }
    uint _e422[2] = local_8;
    chosen = _e422;
    int _e426 = int((70u + lane));
    uint _e428[2] = chosen;
    local_50 = _e428;
    uint _e431 = local_50[0];
    uint _e434 = local_50[1];
    uint _e435 = uint(_e434);
    switch(uint(_e431)) {
        case 5u: {
            b[min(uint(_e435), 2u)] = _e426;
            break;
        }
        case 4u: {
            a[min(uint(_e435), 2u)] = _e426;
            break;
        }
        default: {
            break;
        }
    }
    uint _e438[2] = p;
    local_51 = _e438;
    uint _e441 = local_51[0];
    uint _e444 = local_51[1];
    uint _e445 = uint(_e444);
    local_52 = ZeroValueint();
    switch(uint(_e441)) {
        case 5u: {
            int _e449 = b[min(uint(_e445), 2u)];
            local_52 = _e449;
            break;
        }
        case 4u: {
            int _e451 = a[min(uint(_e445), 2u)];
            local_52 = _e451;
            break;
        }
        default: {
            break;
        }
    }
    int _e452 = local_52;
    uint _e454[2] = output;
    local_53 = _e454;
    uint _e460 = local_53[1];
    local_53[1] = (_e460 + uint((base + 7u)));
    uint _e464 = local_53[0];
    local_54 = uint(_e464);
    uint _e468 = local_53[1];
    output_1.Store(uint(_e468)*4, asuint(uint(_e452)));
    uint _e472[2] = q;
    local_55 = _e472;
    uint _e475 = local_55[0];
    uint _e478 = local_55[1];
    uint _e479 = uint(_e478);
    switch(uint(_e475)) {
        case 5u: {
            int _e481 = b[min(uint(_e479), 2u)];
            local_56 = _e481;
            break;
        }
        default: {
            int _e484 = a[min(uint(_e479), 2u)];
            local_56 = _e484;
            break;
        }
    }
    int _e487 = local_56;
    uint _e489[2] = output;
    local_57 = _e489;
    uint _e495 = local_57[1];
    local_57[1] = (_e495 + uint((base + 8u)));
    uint _e499 = local_57[0];
    local_58 = uint(_e499);
    uint _e503 = local_57[1];
    output_1.Store(uint(_e503)*4, asuint(uint(_e487)));
    int _e508 = a[int(0)];
    uint _e510[2] = output;
    local_59 = _e510;
    uint _e516 = local_59[1];
    local_59[1] = (_e516 + uint((base + 9u)));
    uint _e520 = local_59[0];
    local_60 = uint(_e520);
    uint _e524 = local_59[1];
    output_1.Store(uint(_e524)*4, asuint(uint(_e508)));
    int _e529 = a[int(1)];
    uint _e531[2] = output;
    local_61 = _e531;
    uint _e537 = local_61[1];
    local_61[1] = (_e537 + uint((base + 10u)));
    uint _e541 = local_61[0];
    local_62 = uint(_e541);
    uint _e545 = local_61[1];
    output_1.Store(uint(_e545)*4, asuint(uint(_e529)));
    int _e550 = a[int(2)];
    uint _e552[2] = output;
    local_63 = _e552;
    uint _e558 = local_63[1];
    local_63[1] = (_e558 + uint((base + 11u)));
    uint _e562 = local_63[0];
    local_64 = uint(_e562);
    uint _e566 = local_63[1];
    output_1.Store(uint(_e566)*4, asuint(uint(_e550)));
    int _e571 = b[int(0)];
    uint _e573[2] = output;
    local_65 = _e573;
    uint _e579 = local_65[1];
    local_65[1] = (_e579 + uint((base + 12u)));
    uint _e583 = local_65[0];
    local_66 = uint(_e583);
    uint _e587 = local_65[1];
    output_1.Store(uint(_e587)*4, asuint(uint(_e571)));
    int _e592 = b[int(1)];
    uint _e594[2] = output;
    local_67 = _e594;
    uint _e600 = local_67[1];
    local_67[1] = (_e600 + uint((base + 13u)));
    uint _e604 = local_67[0];
    local_68 = uint(_e604);
    uint _e608 = local_67[1];
    output_1.Store(uint(_e608)*4, asuint(uint(_e592)));
    int _e613 = b[int(2)];
    uint _e615[2] = output;
    local_69 = _e615;
    uint _e621 = local_69[1];
    local_69[1] = (_e621 + uint((base + 14u)));
    uint _e625 = local_69[0];
    local_70 = uint(_e625);
    uint _e629 = local_69[1];
    output_1.Store(uint(_e629)*4, asuint(uint(_e613)));
    int _e634 = int((90u + lane));
    local_9 = uint(int(1));
    local_71 = ZeroValuearray2_uint_();
    local_71[0] = 5u;
    local_71[1] = 0u;
    uint _e644 = local_9;
    uint _e646 = local_71[1];
    local_71[1] = (_e646 + _e644);
    uint _e649[2] = local_71;
    p = _e649;
    uint _e650[2] = p;
    local_72 = _e650;
    uint _e653 = local_72[0];
    uint _e656 = local_72[1];
    uint _e657 = uint(_e656);
    switch(uint(_e653)) {
        case 5u: {
            b[min(uint(_e657), 2u)] = _e634;
            break;
        }
        case 4u: {
            a[min(uint(_e657), 2u)] = _e634;
            break;
        }
        default: {
            break;
        }
    }
    int _e662 = b[int(1)];
    uint _e664[2] = output;
    local_73 = _e664;
    uint _e670 = local_73[1];
    local_73[1] = (_e670 + uint((base + 15u)));
    uint _e674 = local_73[0];
    local_74 = uint(_e674);
    uint _e678 = local_73[1];
    output_1.Store(uint(_e678)*4, asuint(uint(_e662)));
    uint _e681[2] = p;
    local_75 = _e681;
    uint _e684 = local_75[0];
    uint _e687 = local_75[1];
    uint _e688 = uint(_e687);
    local_76 = ZeroValueint();
    switch(uint(_e684)) {
        case 5u: {
            int _e692 = b[min(uint(_e688), 2u)];
            local_76 = _e692;
            break;
        }
        case 4u: {
            int _e694 = a[min(uint(_e688), 2u)];
            local_76 = _e694;
            break;
        }
        default: {
            break;
        }
    }
    int _e695 = local_76;
    uint _e697[2] = output;
    local_77 = _e697;
    uint _e703 = local_77[1];
    local_77[1] = (_e703 + uint((base + 16u)));
    uint _e707 = local_77[0];
    local_78 = uint(_e707);
    uint _e711 = local_77[1];
    output_1.Store(uint(_e711)*4, asuint(uint(_e695)));
    uint _e714[2] = saved;
    local_10 = uint(int(1));
    local_79 = _e714;
    uint _e719 = local_10;
    uint _e721 = local_79[1];
    local_79[1] = (_e721 + _e719);
    uint _e725 = local_79[0];
    uint _e728 = local_79[1];
    uint _e729 = uint(_e728);
    local_80 = ZeroValueint();
    switch(uint(_e725)) {
        case 5u: {
            int _e733 = b[min(uint(_e729), 2u)];
            local_80 = _e733;
            break;
        }
        case 4u: {
            int _e735 = a[min(uint(_e729), 2u)];
            local_80 = _e735;
            break;
        }
        default: {
            break;
        }
    }
    int _e736 = local_80;
    uint _e738[2] = output;
    local_81 = _e738;
    uint _e744 = local_81[1];
    local_81[1] = (_e744 + uint((base + 17u)));
    uint _e748 = local_81[0];
    local_82 = uint(_e748);
    uint _e752 = local_81[1];
    output_1.Store(uint(_e752)*4, asuint(uint(_e736)));
    row = ZeroValuearray2_uint_();
    row[0] = 1u;
    cursor = lane;
    uint _e760[2] = input;
    uint _e761 = cursor;
    cursor = (_e761 + uint(int(1)));
    uint _e767 = local_83[1];
    local_83[1] = (_e767 + _e761);
    row = _e760;
    uint _e771[2] = row;
    local_11 = uint(int(0));
    local_84 = _e771;
    uint _e778 = local_11;
    uint _e780 = local_84[1];
    local_84[1] = (_e780 + _e778);
    uint _e784 = local_84[0];
    uint _e787 = local_84[1];
    local_85 = ZeroValueint();
    switch(uint(_e784)) {
        case 2u: {
            int _e793 = asint(input_1.Load(uint(int(2))*4+uint(_e787)*12));
            local_85 = _e793;
            break;
        }
        default: {
            break;
        }
    }
    int _e794 = local_85;
    uint _e796[2] = output;
    local_86 = _e796;
    uint _e802 = local_86[1];
    local_86[1] = (_e802 + uint((base + 18u)));
    uint _e806 = local_86[0];
    local_87 = uint(_e806);
    uint _e810 = local_86[1];
    output_1.Store(uint(_e810)*4, asuint(uint(_e794)));
    uint _e813 = cursor;
    uint _e814[2] = output;
    local_88 = _e814;
    uint _e820 = local_88[1];
    local_88[1] = (_e820 + uint((base + 19u)));
    uint _e824 = local_88[0];
    local_89 = uint(_e824);
    uint _e828 = local_88[1];
    output_1.Store(uint(_e828)*4, asuint(_e813));
    readonly = ZeroValuearray2_uint_();
    readonly[0] = 1u;
    uint _e835[2] = saved;
    readonly = _e835;
    uint _e837[2] = readonly;
    local_90 = _e837;
    uint _e840 = local_90[0];
    uint _e843 = local_90[1];
    uint _e844 = uint(_e843);
    local_91 = ZeroValueint();
    switch(uint(_e840)) {
        case 5u: {
            int _e848 = b[min(uint(_e844), 2u)];
            local_91 = _e848;
            break;
        }
        case 4u: {
            int _e850 = a[min(uint(_e844), 2u)];
            local_91 = _e850;
            break;
        }
        default: {
            break;
        }
    }
    int _e851 = local_91;
    uint _e853[2] = output;
    local_92 = _e853;
    uint _e859 = local_92[1];
    local_92[1] = (_e859 + uint((base + 20u)));
    uint _e863 = local_92[0];
    local_93 = uint(_e863);
    uint _e867 = local_92[1];
    output_1.Store(uint(_e867)*4, asuint(uint(_e851)));
    uint _e870[2] = chosen;
    local_94 = _e870;
    uint _e873 = local_94[0];
    uint _e876 = local_94[1];
    uint _e877 = uint(_e876);
    local_95 = ZeroValueint();
    switch(uint(_e873)) {
        case 5u: {
            int _e881 = b[min(uint(_e877), 2u)];
            local_95 = _e881;
            break;
        }
        case 4u: {
            int _e883 = a[min(uint(_e877), 2u)];
            local_95 = _e883;
            break;
        }
        default: {
            break;
        }
    }
    int _e884 = local_95;
    uint _e886[2] = output;
    local_96 = _e886;
    uint _e892 = local_96[1];
    local_96[1] = (_e892 + uint((base + 21u)));
    uint _e896 = local_96[0];
    local_97 = uint(_e896);
    uint _e900 = local_96[1];
    output_1.Store(uint(_e900)*4, asuint(uint(_e884)));
    local_98 = ZeroValuearray2_uint_();
    local_98[0] = 1u;
    uint _e907[2] = local_98;
    p = _e907;
    uint _e908[2] = p;
    local_99 = _e908;
    uint _e911 = local_99[0];
    uint _e915[2] = output;
    local_100 = _e915;
    uint _e921 = local_100[1];
    local_100[1] = (_e921 + uint((base + 22u)));
    uint _e925 = local_100[0];
    local_101 = uint(_e925);
    uint _e929 = local_100[1];
    output_1.Store(uint(_e929)*4, asuint(uint((_e911 == 1u))));
    uint _e932[2] = saved;
    local_14 = ZeroValueuint();
    local_15 = ZeroValueint();
    value = _e932;
    uint _e939[2] = value;
    local_14 = uint(int(1));
    uint _e944 = local_14;
    uint _e946 = local_102[1];
    local_102[1] = (_e946 + _e944);
    value = _e939;
    uint _e949[2] = value;
    local_103 = _e949;
    uint _e952 = local_103[0];
    uint _e955 = local_103[1];
    uint _e956 = uint(_e955);
    local_104 = ZeroValueint();
    switch(uint(_e952)) {
        case 5u: {
            int _e960 = b[min(uint(_e956), 2u)];
            local_104 = _e960;
            break;
        }
        case 4u: {
            int _e962 = a[min(uint(_e956), 2u)];
            local_104 = _e962;
            break;
        }
        default: {
            break;
        }
    }
    int _e963 = local_104;
    local_15 = _e963;
    int _e965 = local_15;
    uint _e967[2] = output;
    local_105 = _e967;
    uint _e973 = local_105[1];
    local_105[1] = (_e973 + uint((base + 23u)));
    uint _e977 = local_105[0];
    local_106 = uint(_e977);
    uint _e981 = local_105[1];
    output_1.Store(uint(_e981)*4, asuint(uint(_e965)));
    uint _e984[2] = saved;
    local_107 = _e984;
    uint _e987 = local_107[0];
    uint _e990 = local_107[1];
    uint _e991 = uint(_e990);
    local_108 = ZeroValueint();
    switch(uint(_e987)) {
        case 5u: {
            int _e995 = b[min(uint(_e991), 2u)];
            local_108 = _e995;
            break;
        }
        case 4u: {
            int _e997 = a[min(uint(_e991), 2u)];
            local_108 = _e997;
            break;
        }
        default: {
            break;
        }
    }
    int _e998 = local_108;
    uint _e1000[2] = output;
    local_109 = _e1000;
    uint _e1006 = local_109[1];
    local_109[1] = (_e1006 + uint((base + 24u)));
    uint _e1010 = local_109[0];
    local_110 = uint(_e1010);
    uint _e1014 = local_109[1];
    output_1.Store(uint(_e1014)*4, asuint(uint(_e998)));
}
