#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_5 {
    uint value;
};
layout(std430) readonly buffer type_3_block_0Compute { int _group_0_binding_0_cs[][3]; };

layout(std430) buffer type_4_block_1Compute { uint _group_0_binding_1_cs[]; };

layout(std140) uniform type_5_block_2Compute { type_5 _group_0_binding_2_cs; };


void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint input_[2] = uint[2](0u, 0u);
    uint output_[2] = uint[2](0u, 0u);
    int a[3] = int[3](0, 0, 0);
    int b[3] = int[3](0, 0, 0);
    uint p[2] = uint[2](0u, 0u);
    uint q[2] = uint[2](0u, 0u);
    uint saved[2] = uint[2](0u, 0u);
    uint local = 0u;
    uint local_1 = 0u;
    uint order = 0u;
    uint local_2 = 0u;
    uint local_3 = 0u;
    uint local_4 = 0u;
    uint local_5 = 0u;
    uint local_6 = 0u;
    uint local_7 = 0u;
    uint local_8[2] = uint[2](0u, 0u);
    uint chosen[2] = uint[2](0u, 0u);
    uint local_9 = 0u;
    uint local_10 = 0u;
    uint row[2] = uint[2](0u, 0u);
    uint cursor = 0u;
    uint local_11 = 0u;
    uint readonly_[2] = uint[2](0u, 0u);
    uint local_12 = 0u;
    uint local_13 = 0u;
    uint value[2] = uint[2](0u, 0u);
    uint local_14 = 0u;
    int local_15 = 0;
    uint local_16[2] = uint[2](0u, 0u);
    uint local_17 = 0u;
    uint local_18[2] = uint[2](0u, 0u);
    uint local_19[2] = uint[2](0u, 0u);
    uint local_20[2] = uint[2](0u, 0u);
    uint local_21 = 0u;
    uint local_22[2] = uint[2](0u, 0u);
    uint local_23[2] = uint[2](0u, 0u);
    uint local_24[2] = uint[2](0u, 0u);
    uint local_25 = 0u;
    uint local_26[2] = uint[2](0u, 0u);
    uint local_27[2] = uint[2](0u, 0u);
    uint local_28[2] = uint[2](0u, 0u);
    uint local_29 = 0u;
    uint local_30[2] = uint[2](0u, 0u);
    uint local_31[2] = uint[2](0u, 0u);
    uint local_32[2] = uint[2](0u, 0u);
    int local_33 = 0;
    uint local_34[2] = uint[2](0u, 0u);
    uint local_35 = 0u;
    uint local_36[2] = uint[2](0u, 0u);
    int local_37 = 0;
    uint local_38[2] = uint[2](0u, 0u);
    uint local_39 = 0u;
    uint local_40[2] = uint[2](0u, 0u);
    uint local_41[2] = uint[2](0u, 0u);
    uint local_42 = 0u;
    uint local_43[2] = uint[2](0u, 0u);
    int local_44 = 0;
    uint local_45[2] = uint[2](0u, 0u);
    uint local_46 = 0u;
    uint local_47[2] = uint[2](0u, 0u);
    uint local_48 = 0u;
    uint local_49 = 0u;
    uint local_50[2] = uint[2](0u, 0u);
    uint local_51[2] = uint[2](0u, 0u);
    int local_52 = 0;
    uint local_53[2] = uint[2](0u, 0u);
    uint local_54 = 0u;
    uint local_55[2] = uint[2](0u, 0u);
    int local_56 = 0;
    uint local_57[2] = uint[2](0u, 0u);
    uint local_58 = 0u;
    uint local_59[2] = uint[2](0u, 0u);
    uint local_60 = 0u;
    uint local_61[2] = uint[2](0u, 0u);
    uint local_62 = 0u;
    uint local_63[2] = uint[2](0u, 0u);
    uint local_64 = 0u;
    uint local_65[2] = uint[2](0u, 0u);
    uint local_66 = 0u;
    uint local_67[2] = uint[2](0u, 0u);
    uint local_68 = 0u;
    uint local_69[2] = uint[2](0u, 0u);
    uint local_70 = 0u;
    uint local_71[2] = uint[2](0u, 0u);
    uint local_72[2] = uint[2](0u, 0u);
    uint local_73[2] = uint[2](0u, 0u);
    uint local_74 = 0u;
    uint local_75[2] = uint[2](0u, 0u);
    int local_76 = 0;
    uint local_77[2] = uint[2](0u, 0u);
    uint local_78 = 0u;
    uint local_79[2] = uint[2](0u, 0u);
    int local_80 = 0;
    uint local_81[2] = uint[2](0u, 0u);
    uint local_82 = 0u;
    uint local_83[2] = uint[2](0u, 0u);
    uint local_84[2] = uint[2](0u, 0u);
    int local_85 = 0;
    uint local_86[2] = uint[2](0u, 0u);
    uint local_87 = 0u;
    uint local_88[2] = uint[2](0u, 0u);
    uint local_89 = 0u;
    uint local_90[2] = uint[2](0u, 0u);
    int local_91 = 0;
    uint local_92[2] = uint[2](0u, 0u);
    uint local_93 = 0u;
    uint local_94[2] = uint[2](0u, 0u);
    int local_95 = 0;
    uint local_96[2] = uint[2](0u, 0u);
    uint local_97 = 0u;
    uint local_98[2] = uint[2](0u, 0u);
    uint local_99[2] = uint[2](0u, 0u);
    uint local_100[2] = uint[2](0u, 0u);
    uint local_101 = 0u;
    uint local_102[2] = uint[2](0u, 0u);
    uint local_103[2] = uint[2](0u, 0u);
    int local_104 = 0;
    uint local_105[2] = uint[2](0u, 0u);
    uint local_106 = 0u;
    uint local_107[2] = uint[2](0u, 0u);
    int local_108 = 0;
    uint local_109[2] = uint[2](0u, 0u);
    uint local_110 = 0u;
    input_ = uint[2](0u, 0u);
    input_[0] = 2u;
    input_[1] = 0u;
    output_ = uint[2](0u, 0u);
    output_[0] = 3u;
    output_[1] = 0u;
    uint count_1 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint _e24[2] = input_;
    local_16 = _e24;
    uint _e29 = local_16[1];
    local_16[1] = (_e29 + lane);
    uint _e33 = local_16[0];
    local_17 = uint(_e33);
    uint _e37 = local_16[1];
    int _e42 = _group_0_binding_0_cs[uint(_e37)][uint(0)];
    uint seed = uint(_e42);
    uint base = (4u + (lane * 28u));
    a[0] = int(seed);
    a[1] = int((seed + 1u));
    a[2] = int((seed + 2u));
    b[0] = int((seed + 10u));
    b[1] = int((seed + 11u));
    b[2] = int((seed + 12u));
    p = uint[2](0u, 0u);
    p[0] = 4u;
    p[1] = 0u;
    q = uint[2](0u, 0u);
    q[0] = 5u;
    q[1] = 0u;
    local_18 = uint[2](0u, 0u);
    local_18[0] = 1u;
    uint _e88[2] = local_18;
    p = _e88;
    uint _e90[2] = p;
    local_19 = _e90;
    uint _e93 = local_19[0];
    uint _e98[2] = output_;
    local_20 = _e98;
    uint _e101 = local_20[1];
    local_20[1] = (_e101 + base);
    uint _e105 = local_20[0];
    local_21 = uint(_e105);
    uint _e109 = local_20[1];
    _group_0_binding_1_cs[uint(_e109)] = uint((_e93 == 1u));
    local_22 = uint[2](0u, 0u);
    local_22[0] = 1u;
    uint _e117[2] = local_22;
    p = _e117;
    uint _e118[2] = p;
    local_23 = _e118;
    uint _e121 = local_23[0];
    uint _e125[2] = output_;
    local_24 = _e125;
    uint _e131 = local_24[1];
    local_24[1] = (_e131 + uint((base + 1u)));
    uint _e135 = local_24[0];
    local_25 = uint(_e135);
    uint _e139 = local_24[1];
    _group_0_binding_1_cs[uint(_e139)] = uint((_e121 == 1u));
    local_26 = uint[2](0u, 0u);
    local_26[0] = 1u;
    uint _e146[2] = local_26;
    p = _e146;
    uint _e147[2] = p;
    local_27 = _e147;
    uint _e150 = local_27[0];
    uint _e154[2] = output_;
    local_28 = _e154;
    uint _e160 = local_28[1];
    local_28[1] = (_e160 + uint((base + 2u)));
    uint _e164 = local_28[0];
    local_29 = uint(_e164);
    uint _e168 = local_28[1];
    _group_0_binding_1_cs[uint(_e168)] = uint((_e150 == 1u));
    local_30 = uint[2](0u, 0u);
    local_30[0] = 4u;
    local_30[1] = 0u;
    uint _e177[2] = local_30;
    p = _e177;
    saved = uint[2](0u, 0u);
    saved[0] = 1u;
    uint _e182[2] = p;
    saved = _e182;
    local_31 = uint[2](0u, 0u);
    local_31[0] = 5u;
    local_31[1] = 0u;
    uint _e190[2] = local_31;
    p = _e190;
    uint _e191[2] = saved;
    local = uint(1);
    local_32 = _e191;
    uint _e196 = local;
    uint _e198 = local_32[1];
    local_32[1] = (_e198 + _e196);
    uint _e202 = local_32[0];
    uint _e205 = local_32[1];
    uint _e206 = uint(_e205);
    local_33 = 0;
    switch(uint(_e202)) {
        case 5u: {
            int _e210 = b[_e206];
            local_33 = _e210;
            break;
        }
        case 4u: {
            int _e212 = a[_e206];
            local_33 = _e212;
            break;
        }
        default: {
            break;
        }
    }
    int _e213 = local_33;
    uint _e215[2] = output_;
    local_34 = _e215;
    uint _e221 = local_34[1];
    local_34[1] = (_e221 + uint((base + 3u)));
    uint _e225 = local_34[0];
    local_35 = uint(_e225);
    uint _e229 = local_34[1];
    _group_0_binding_1_cs[uint(_e229)] = uint(_e213);
    uint _e232[2] = p;
    local_1 = uint(1);
    local_36 = _e232;
    uint _e237 = local_1;
    uint _e239 = local_36[1];
    local_36[1] = (_e239 + _e237);
    uint _e243 = local_36[0];
    uint _e246 = local_36[1];
    uint _e247 = uint(_e246);
    local_37 = 0;
    switch(uint(_e243)) {
        case 5u: {
            int _e251 = b[_e247];
            local_37 = _e251;
            break;
        }
        case 4u: {
            int _e253 = a[_e247];
            local_37 = _e253;
            break;
        }
        default: {
            break;
        }
    }
    int _e254 = local_37;
    uint _e256[2] = output_;
    local_38 = _e256;
    uint _e262 = local_38[1];
    local_38[1] = (_e262 + uint((base + 4u)));
    uint _e266 = local_38[0];
    local_39 = uint(_e266);
    uint _e270 = local_38[1];
    _group_0_binding_1_cs[uint(_e270)] = uint(_e254);
    order = 0u;
    uint _e275 = order;
    order = ((_e275 * 10u) + 2u);
    local_2 = uint(1);
    uint _e283 = order;
    order = ((_e283 * 10u) + 1u);
    local_40 = uint[2](0u, 0u);
    local_40[0] = 4u;
    local_40[1] = 0u;
    uint _e294 = local_2;
    uint _e296 = local_40[1];
    local_40[1] = (_e296 + _e294);
    uint _e299[2] = local_40;
    p = _e299;
    uint _e300 = order;
    uint _e301[2] = output_;
    local_41 = _e301;
    uint _e307 = local_41[1];
    local_41[1] = (_e307 + uint((base + 5u)));
    uint _e311 = local_41[0];
    local_42 = uint(_e311);
    uint _e315 = local_41[1];
    _group_0_binding_1_cs[uint(_e315)] = _e300;
    uint _e318[2] = p;
    local_43 = _e318;
    uint _e321 = local_43[0];
    uint _e324 = local_43[1];
    uint _e325 = uint(_e324);
    local_44 = 0;
    switch(uint(_e321)) {
        case 5u: {
            int _e329 = b[_e325];
            local_44 = _e329;
            break;
        }
        case 4u: {
            int _e331 = a[_e325];
            local_44 = _e331;
            break;
        }
        default: {
            break;
        }
    }
    int _e332 = local_44;
    uint _e334[2] = output_;
    local_45 = _e334;
    uint _e340 = local_45[1];
    local_45[1] = (_e340 + uint((base + 6u)));
    uint _e344 = local_45[0];
    local_46 = uint(_e344);
    uint _e348 = local_45[1];
    _group_0_binding_1_cs[uint(_e348)] = uint(_e332);
    bool flag = ((lane & 1u) != 0u);
    local_5 = uint(2);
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
    local_47 = uint[2](0u, 0u);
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
            b[_e435] = _e426;
            break;
        }
        case 4u: {
            a[_e435] = _e426;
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
    local_52 = 0;
    switch(uint(_e441)) {
        case 5u: {
            int _e449 = b[_e445];
            local_52 = _e449;
            break;
        }
        case 4u: {
            int _e451 = a[_e445];
            local_52 = _e451;
            break;
        }
        default: {
            break;
        }
    }
    int _e452 = local_52;
    uint _e454[2] = output_;
    local_53 = _e454;
    uint _e460 = local_53[1];
    local_53[1] = (_e460 + uint((base + 7u)));
    uint _e464 = local_53[0];
    local_54 = uint(_e464);
    uint _e468 = local_53[1];
    _group_0_binding_1_cs[uint(_e468)] = uint(_e452);
    uint _e472[2] = q;
    local_55 = _e472;
    uint _e475 = local_55[0];
    uint _e478 = local_55[1];
    uint _e479 = uint(_e478);
    switch(uint(_e475)) {
        case 5u: {
            int _e481 = b[_e479];
            local_56 = _e481;
            break;
        }
        default: {
            int _e484 = a[_e479];
            local_56 = _e484;
            break;
        }
    }
    int _e487 = local_56;
    uint _e489[2] = output_;
    local_57 = _e489;
    uint _e495 = local_57[1];
    local_57[1] = (_e495 + uint((base + 8u)));
    uint _e499 = local_57[0];
    local_58 = uint(_e499);
    uint _e503 = local_57[1];
    _group_0_binding_1_cs[uint(_e503)] = uint(_e487);
    int _e508 = a[0];
    uint _e510[2] = output_;
    local_59 = _e510;
    uint _e516 = local_59[1];
    local_59[1] = (_e516 + uint((base + 9u)));
    uint _e520 = local_59[0];
    local_60 = uint(_e520);
    uint _e524 = local_59[1];
    _group_0_binding_1_cs[uint(_e524)] = uint(_e508);
    int _e529 = a[1];
    uint _e531[2] = output_;
    local_61 = _e531;
    uint _e537 = local_61[1];
    local_61[1] = (_e537 + uint((base + 10u)));
    uint _e541 = local_61[0];
    local_62 = uint(_e541);
    uint _e545 = local_61[1];
    _group_0_binding_1_cs[uint(_e545)] = uint(_e529);
    int _e550 = a[2];
    uint _e552[2] = output_;
    local_63 = _e552;
    uint _e558 = local_63[1];
    local_63[1] = (_e558 + uint((base + 11u)));
    uint _e562 = local_63[0];
    local_64 = uint(_e562);
    uint _e566 = local_63[1];
    _group_0_binding_1_cs[uint(_e566)] = uint(_e550);
    int _e571 = b[0];
    uint _e573[2] = output_;
    local_65 = _e573;
    uint _e579 = local_65[1];
    local_65[1] = (_e579 + uint((base + 12u)));
    uint _e583 = local_65[0];
    local_66 = uint(_e583);
    uint _e587 = local_65[1];
    _group_0_binding_1_cs[uint(_e587)] = uint(_e571);
    int _e592 = b[1];
    uint _e594[2] = output_;
    local_67 = _e594;
    uint _e600 = local_67[1];
    local_67[1] = (_e600 + uint((base + 13u)));
    uint _e604 = local_67[0];
    local_68 = uint(_e604);
    uint _e608 = local_67[1];
    _group_0_binding_1_cs[uint(_e608)] = uint(_e592);
    int _e613 = b[2];
    uint _e615[2] = output_;
    local_69 = _e615;
    uint _e621 = local_69[1];
    local_69[1] = (_e621 + uint((base + 14u)));
    uint _e625 = local_69[0];
    local_70 = uint(_e625);
    uint _e629 = local_69[1];
    _group_0_binding_1_cs[uint(_e629)] = uint(_e613);
    int _e634 = int((90u + lane));
    local_9 = uint(1);
    local_71 = uint[2](0u, 0u);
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
            b[_e657] = _e634;
            break;
        }
        case 4u: {
            a[_e657] = _e634;
            break;
        }
        default: {
            break;
        }
    }
    int _e662 = b[1];
    uint _e664[2] = output_;
    local_73 = _e664;
    uint _e670 = local_73[1];
    local_73[1] = (_e670 + uint((base + 15u)));
    uint _e674 = local_73[0];
    local_74 = uint(_e674);
    uint _e678 = local_73[1];
    _group_0_binding_1_cs[uint(_e678)] = uint(_e662);
    uint _e681[2] = p;
    local_75 = _e681;
    uint _e684 = local_75[0];
    uint _e687 = local_75[1];
    uint _e688 = uint(_e687);
    local_76 = 0;
    switch(uint(_e684)) {
        case 5u: {
            int _e692 = b[_e688];
            local_76 = _e692;
            break;
        }
        case 4u: {
            int _e694 = a[_e688];
            local_76 = _e694;
            break;
        }
        default: {
            break;
        }
    }
    int _e695 = local_76;
    uint _e697[2] = output_;
    local_77 = _e697;
    uint _e703 = local_77[1];
    local_77[1] = (_e703 + uint((base + 16u)));
    uint _e707 = local_77[0];
    local_78 = uint(_e707);
    uint _e711 = local_77[1];
    _group_0_binding_1_cs[uint(_e711)] = uint(_e695);
    uint _e714[2] = saved;
    local_10 = uint(1);
    local_79 = _e714;
    uint _e719 = local_10;
    uint _e721 = local_79[1];
    local_79[1] = (_e721 + _e719);
    uint _e725 = local_79[0];
    uint _e728 = local_79[1];
    uint _e729 = uint(_e728);
    local_80 = 0;
    switch(uint(_e725)) {
        case 5u: {
            int _e733 = b[_e729];
            local_80 = _e733;
            break;
        }
        case 4u: {
            int _e735 = a[_e729];
            local_80 = _e735;
            break;
        }
        default: {
            break;
        }
    }
    int _e736 = local_80;
    uint _e738[2] = output_;
    local_81 = _e738;
    uint _e744 = local_81[1];
    local_81[1] = (_e744 + uint((base + 17u)));
    uint _e748 = local_81[0];
    local_82 = uint(_e748);
    uint _e752 = local_81[1];
    _group_0_binding_1_cs[uint(_e752)] = uint(_e736);
    row = uint[2](0u, 0u);
    row[0] = 1u;
    cursor = lane;
    uint _e760[2] = input_;
    uint _e761 = cursor;
    cursor = (_e761 + uint(1));
    uint _e767 = local_83[1];
    local_83[1] = (_e767 + _e761);
    row = _e760;
    uint _e771[2] = row;
    local_11 = uint(0);
    local_84 = _e771;
    uint _e778 = local_11;
    uint _e780 = local_84[1];
    local_84[1] = (_e780 + _e778);
    uint _e784 = local_84[0];
    uint _e787 = local_84[1];
    local_85 = 0;
    switch(uint(_e784)) {
        case 2u: {
            int _e793 = _group_0_binding_0_cs[uint(_e787)][uint(2)];
            local_85 = _e793;
            break;
        }
        default: {
            break;
        }
    }
    int _e794 = local_85;
    uint _e796[2] = output_;
    local_86 = _e796;
    uint _e802 = local_86[1];
    local_86[1] = (_e802 + uint((base + 18u)));
    uint _e806 = local_86[0];
    local_87 = uint(_e806);
    uint _e810 = local_86[1];
    _group_0_binding_1_cs[uint(_e810)] = uint(_e794);
    uint _e813 = cursor;
    uint _e814[2] = output_;
    local_88 = _e814;
    uint _e820 = local_88[1];
    local_88[1] = (_e820 + uint((base + 19u)));
    uint _e824 = local_88[0];
    local_89 = uint(_e824);
    uint _e828 = local_88[1];
    _group_0_binding_1_cs[uint(_e828)] = _e813;
    readonly_ = uint[2](0u, 0u);
    readonly_[0] = 1u;
    uint _e835[2] = saved;
    readonly_ = _e835;
    uint _e837[2] = readonly_;
    local_90 = _e837;
    uint _e840 = local_90[0];
    uint _e843 = local_90[1];
    uint _e844 = uint(_e843);
    local_91 = 0;
    switch(uint(_e840)) {
        case 5u: {
            int _e848 = b[_e844];
            local_91 = _e848;
            break;
        }
        case 4u: {
            int _e850 = a[_e844];
            local_91 = _e850;
            break;
        }
        default: {
            break;
        }
    }
    int _e851 = local_91;
    uint _e853[2] = output_;
    local_92 = _e853;
    uint _e859 = local_92[1];
    local_92[1] = (_e859 + uint((base + 20u)));
    uint _e863 = local_92[0];
    local_93 = uint(_e863);
    uint _e867 = local_92[1];
    _group_0_binding_1_cs[uint(_e867)] = uint(_e851);
    uint _e870[2] = chosen;
    local_94 = _e870;
    uint _e873 = local_94[0];
    uint _e876 = local_94[1];
    uint _e877 = uint(_e876);
    local_95 = 0;
    switch(uint(_e873)) {
        case 5u: {
            int _e881 = b[_e877];
            local_95 = _e881;
            break;
        }
        case 4u: {
            int _e883 = a[_e877];
            local_95 = _e883;
            break;
        }
        default: {
            break;
        }
    }
    int _e884 = local_95;
    uint _e886[2] = output_;
    local_96 = _e886;
    uint _e892 = local_96[1];
    local_96[1] = (_e892 + uint((base + 21u)));
    uint _e896 = local_96[0];
    local_97 = uint(_e896);
    uint _e900 = local_96[1];
    _group_0_binding_1_cs[uint(_e900)] = uint(_e884);
    local_98 = uint[2](0u, 0u);
    local_98[0] = 1u;
    uint _e907[2] = local_98;
    p = _e907;
    uint _e908[2] = p;
    local_99 = _e908;
    uint _e911 = local_99[0];
    uint _e915[2] = output_;
    local_100 = _e915;
    uint _e921 = local_100[1];
    local_100[1] = (_e921 + uint((base + 22u)));
    uint _e925 = local_100[0];
    local_101 = uint(_e925);
    uint _e929 = local_100[1];
    _group_0_binding_1_cs[uint(_e929)] = uint((_e911 == 1u));
    uint _e932[2] = saved;
    local_14 = 0u;
    local_15 = 0;
    value = _e932;
    uint _e939[2] = value;
    local_14 = uint(1);
    uint _e944 = local_14;
    uint _e946 = local_102[1];
    local_102[1] = (_e946 + _e944);
    value = _e939;
    uint _e949[2] = value;
    local_103 = _e949;
    uint _e952 = local_103[0];
    uint _e955 = local_103[1];
    uint _e956 = uint(_e955);
    local_104 = 0;
    switch(uint(_e952)) {
        case 5u: {
            int _e960 = b[_e956];
            local_104 = _e960;
            break;
        }
        case 4u: {
            int _e962 = a[_e956];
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
    uint _e967[2] = output_;
    local_105 = _e967;
    uint _e973 = local_105[1];
    local_105[1] = (_e973 + uint((base + 23u)));
    uint _e977 = local_105[0];
    local_106 = uint(_e977);
    uint _e981 = local_105[1];
    _group_0_binding_1_cs[uint(_e981)] = uint(_e965);
    uint _e984[2] = saved;
    local_107 = _e984;
    uint _e987 = local_107[0];
    uint _e990 = local_107[1];
    uint _e991 = uint(_e990);
    local_108 = 0;
    switch(uint(_e987)) {
        case 5u: {
            int _e995 = b[_e991];
            local_108 = _e995;
            break;
        }
        case 4u: {
            int _e997 = a[_e991];
            local_108 = _e997;
            break;
        }
        default: {
            break;
        }
    }
    int _e998 = local_108;
    uint _e1000[2] = output_;
    local_109 = _e1000;
    uint _e1006 = local_109[1];
    local_109[1] = (_e1006 + uint((base + 24u)));
    uint _e1010 = local_109[0];
    local_110 = uint(_e1010);
    uint _e1014 = local_109[1];
    _group_0_binding_1_cs[uint(_e1014)] = uint(_e998);
}

