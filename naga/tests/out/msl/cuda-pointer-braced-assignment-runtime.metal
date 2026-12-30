// language: metal1.0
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
typedef type_1 type_3[1];
typedef uint type_4[1];
struct type_5 {
    uint value;
    char _pad1[12];
};
struct type_7 {
    uint inner[2];
};

struct pointer_braced_assignmentInput {
};
kernel void pointer_braced_assignment(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_3 const& input_1 [[buffer(0)]]
, device type_4& output_1 [[buffer(1)]]
, constant type_5& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_7 input = {};
    type_7 output = {};
    type_1 a = {};
    type_1 b = {};
    type_7 p = {};
    type_7 q = {};
    type_7 saved = {};
    uint local = {};
    uint local_1 = {};
    uint order = {};
    uint local_2 = {};
    uint local_3 = {};
    uint local_4 = {};
    uint local_5 = {};
    uint local_6 = {};
    uint local_7 = {};
    type_7 local_8 = {};
    type_7 chosen = {};
    uint local_9 = {};
    uint local_10 = {};
    type_7 row = {};
    uint cursor = {};
    uint local_11 = {};
    type_7 readonly = {};
    uint local_12 = {};
    uint local_13 = {};
    type_7 value = {};
    uint local_14 = {};
    int local_15 = {};
    type_7 local_16 = {};
    uint local_17 = {};
    type_7 local_18 = {};
    type_7 local_19 = {};
    type_7 local_20 = {};
    uint local_21 = {};
    type_7 local_22 = {};
    type_7 local_23 = {};
    type_7 local_24 = {};
    uint local_25 = {};
    type_7 local_26 = {};
    type_7 local_27 = {};
    type_7 local_28 = {};
    uint local_29 = {};
    type_7 local_30 = {};
    type_7 local_31 = {};
    type_7 local_32 = {};
    int local_33 = {};
    type_7 local_34 = {};
    uint local_35 = {};
    type_7 local_36 = {};
    int local_37 = {};
    type_7 local_38 = {};
    uint local_39 = {};
    type_7 local_40 = {};
    type_7 local_41 = {};
    uint local_42 = {};
    type_7 local_43 = {};
    int local_44 = {};
    type_7 local_45 = {};
    uint local_46 = {};
    type_7 local_47 = {};
    uint local_48 = {};
    uint local_49 = {};
    type_7 local_50 = {};
    type_7 local_51 = {};
    int local_52 = {};
    type_7 local_53 = {};
    uint local_54 = {};
    type_7 local_55 = {};
    int local_56 = {};
    type_7 local_57 = {};
    uint local_58 = {};
    type_7 local_59 = {};
    uint local_60 = {};
    type_7 local_61 = {};
    uint local_62 = {};
    type_7 local_63 = {};
    uint local_64 = {};
    type_7 local_65 = {};
    uint local_66 = {};
    type_7 local_67 = {};
    uint local_68 = {};
    type_7 local_69 = {};
    uint local_70 = {};
    type_7 local_71 = {};
    type_7 local_72 = {};
    type_7 local_73 = {};
    uint local_74 = {};
    type_7 local_75 = {};
    int local_76 = {};
    type_7 local_77 = {};
    uint local_78 = {};
    type_7 local_79 = {};
    int local_80 = {};
    type_7 local_81 = {};
    uint local_82 = {};
    type_7 local_83 = {};
    type_7 local_84 = {};
    int local_85 = {};
    type_7 local_86 = {};
    uint local_87 = {};
    type_7 local_88 = {};
    uint local_89 = {};
    type_7 local_90 = {};
    int local_91 = {};
    type_7 local_92 = {};
    uint local_93 = {};
    type_7 local_94 = {};
    int local_95 = {};
    type_7 local_96 = {};
    uint local_97 = {};
    type_7 local_98 = {};
    type_7 local_99 = {};
    type_7 local_100 = {};
    uint local_101 = {};
    type_7 local_102 = {};
    type_7 local_103 = {};
    int local_104 = {};
    type_7 local_105 = {};
    uint local_106 = {};
    type_7 local_107 = {};
    int local_108 = {};
    type_7 local_109 = {};
    uint local_110 = {};
    input = type_7 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    output = type_7 {};
    output.inner[0] = 3u;
    output.inner[1] = 0u;
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    type_7 _e24 = input;
    local_16 = _e24;
    uint _e29 = local_16.inner[1];
    local_16.inner[1] = _e29 + lane;
    uint _e33 = local_16.inner[0];
    local_17 = static_cast<uint>(_e33);
    uint _e37 = local_16.inner[1];
    int _e42 = input_1[static_cast<uint>(_e37)].inner[static_cast<uint>(0)];
    uint seed = static_cast<uint>(_e42);
    uint base = 4u + (lane * 28u);
    a.inner[0] = static_cast<int>(seed);
    a.inner[1] = static_cast<int>(seed + 1u);
    a.inner[2] = static_cast<int>(seed + 2u);
    b.inner[0] = static_cast<int>(seed + 10u);
    b.inner[1] = static_cast<int>(seed + 11u);
    b.inner[2] = static_cast<int>(seed + 12u);
    p = type_7 {};
    p.inner[0] = 4u;
    p.inner[1] = 0u;
    q = type_7 {};
    q.inner[0] = 5u;
    q.inner[1] = 0u;
    local_18 = type_7 {};
    local_18.inner[0] = 1u;
    type_7 _e88 = local_18;
    p = _e88;
    type_7 _e90 = p;
    local_19 = _e90;
    uint _e93 = local_19.inner[0];
    type_7 _e98 = output;
    local_20 = _e98;
    uint _e101 = local_20.inner[1];
    local_20.inner[1] = _e101 + base;
    uint _e105 = local_20.inner[0];
    local_21 = static_cast<uint>(_e105);
    uint _e109 = local_20.inner[1];
    output_1[static_cast<uint>(_e109)] = static_cast<uint>(_e93 == 1u);
    local_22 = type_7 {};
    local_22.inner[0] = 1u;
    type_7 _e117 = local_22;
    p = _e117;
    type_7 _e118 = p;
    local_23 = _e118;
    uint _e121 = local_23.inner[0];
    type_7 _e125 = output;
    local_24 = _e125;
    uint _e131 = local_24.inner[1];
    local_24.inner[1] = _e131 + static_cast<uint>(base + 1u);
    uint _e135 = local_24.inner[0];
    local_25 = static_cast<uint>(_e135);
    uint _e139 = local_24.inner[1];
    output_1[static_cast<uint>(_e139)] = static_cast<uint>(_e121 == 1u);
    local_26 = type_7 {};
    local_26.inner[0] = 1u;
    type_7 _e146 = local_26;
    p = _e146;
    type_7 _e147 = p;
    local_27 = _e147;
    uint _e150 = local_27.inner[0];
    type_7 _e154 = output;
    local_28 = _e154;
    uint _e160 = local_28.inner[1];
    local_28.inner[1] = _e160 + static_cast<uint>(base + 2u);
    uint _e164 = local_28.inner[0];
    local_29 = static_cast<uint>(_e164);
    uint _e168 = local_28.inner[1];
    output_1[static_cast<uint>(_e168)] = static_cast<uint>(_e150 == 1u);
    local_30 = type_7 {};
    local_30.inner[0] = 4u;
    local_30.inner[1] = 0u;
    type_7 _e177 = local_30;
    p = _e177;
    saved = type_7 {};
    saved.inner[0] = 1u;
    type_7 _e182 = p;
    saved = _e182;
    local_31 = type_7 {};
    local_31.inner[0] = 5u;
    local_31.inner[1] = 0u;
    type_7 _e190 = local_31;
    p = _e190;
    type_7 _e191 = saved;
    local = static_cast<uint>(1);
    local_32 = _e191;
    uint _e196 = local;
    uint _e198 = local_32.inner[1];
    local_32.inner[1] = _e198 + _e196;
    uint _e202 = local_32.inner[0];
    uint _e205 = local_32.inner[1];
    uint _e206 = static_cast<uint>(_e205);
    local_33 = int {};
    switch(static_cast<uint>(_e202)) {
        case 5u: {
            int _e210 = b.inner[_e206];
            local_33 = _e210;
            break;
        }
        case 4u: {
            int _e212 = a.inner[_e206];
            local_33 = _e212;
            break;
        }
        default: {
            break;
        }
    }
    int _e213 = local_33;
    type_7 _e215 = output;
    local_34 = _e215;
    uint _e221 = local_34.inner[1];
    local_34.inner[1] = _e221 + static_cast<uint>(base + 3u);
    uint _e225 = local_34.inner[0];
    local_35 = static_cast<uint>(_e225);
    uint _e229 = local_34.inner[1];
    output_1[static_cast<uint>(_e229)] = static_cast<uint>(_e213);
    type_7 _e232 = p;
    local_1 = static_cast<uint>(1);
    local_36 = _e232;
    uint _e237 = local_1;
    uint _e239 = local_36.inner[1];
    local_36.inner[1] = _e239 + _e237;
    uint _e243 = local_36.inner[0];
    uint _e246 = local_36.inner[1];
    uint _e247 = static_cast<uint>(_e246);
    local_37 = int {};
    switch(static_cast<uint>(_e243)) {
        case 5u: {
            int _e251 = b.inner[_e247];
            local_37 = _e251;
            break;
        }
        case 4u: {
            int _e253 = a.inner[_e247];
            local_37 = _e253;
            break;
        }
        default: {
            break;
        }
    }
    int _e254 = local_37;
    type_7 _e256 = output;
    local_38 = _e256;
    uint _e262 = local_38.inner[1];
    local_38.inner[1] = _e262 + static_cast<uint>(base + 4u);
    uint _e266 = local_38.inner[0];
    local_39 = static_cast<uint>(_e266);
    uint _e270 = local_38.inner[1];
    output_1[static_cast<uint>(_e270)] = static_cast<uint>(_e254);
    order = 0u;
    uint _e275 = order;
    order = (_e275 * 10u) + 2u;
    local_2 = static_cast<uint>(1);
    uint _e283 = order;
    order = (_e283 * 10u) + 1u;
    local_40 = type_7 {};
    local_40.inner[0] = 4u;
    local_40.inner[1] = 0u;
    uint _e294 = local_2;
    uint _e296 = local_40.inner[1];
    local_40.inner[1] = _e296 + _e294;
    type_7 _e299 = local_40;
    p = _e299;
    uint _e300 = order;
    type_7 _e301 = output;
    local_41 = _e301;
    uint _e307 = local_41.inner[1];
    local_41.inner[1] = _e307 + static_cast<uint>(base + 5u);
    uint _e311 = local_41.inner[0];
    local_42 = static_cast<uint>(_e311);
    uint _e315 = local_41.inner[1];
    output_1[static_cast<uint>(_e315)] = _e300;
    type_7 _e318 = p;
    local_43 = _e318;
    uint _e321 = local_43.inner[0];
    uint _e324 = local_43.inner[1];
    uint _e325 = static_cast<uint>(_e324);
    local_44 = int {};
    switch(static_cast<uint>(_e321)) {
        case 5u: {
            int _e329 = b.inner[_e325];
            local_44 = _e329;
            break;
        }
        case 4u: {
            int _e331 = a.inner[_e325];
            local_44 = _e331;
            break;
        }
        default: {
            break;
        }
    }
    int _e332 = local_44;
    type_7 _e334 = output;
    local_45 = _e334;
    uint _e340 = local_45.inner[1];
    local_45.inner[1] = _e340 + static_cast<uint>(base + 6u);
    uint _e344 = local_45.inner[0];
    local_46 = static_cast<uint>(_e344);
    uint _e348 = local_45.inner[1];
    output_1[static_cast<uint>(_e348)] = static_cast<uint>(_e332);
    bool flag = (lane & 1u) != 0u;
    local_5 = static_cast<uint>(2);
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
    local_47 = type_7 {};
    local_47.inner[0] = 4u;
    local_47.inner[1] = 0u;
    uint _e378 = local_5;
    uint _e380 = local_47.inner[1];
    local_47.inner[1] = _e380 + _e378;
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
            type_7 _e391 = local_47;
            p = _e391;
            break;
        }
        default: {
            type_7 _e392 = local_47;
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
            type_7 _e416 = p;
            local_8 = _e416;
            break;
        }
        default: {
            type_7 _e419 = q;
            local_8 = _e419;
            break;
        }
    }
    type_7 _e422 = local_8;
    chosen = _e422;
    int _e426 = static_cast<int>(70u + lane);
    type_7 _e428 = chosen;
    local_50 = _e428;
    uint _e431 = local_50.inner[0];
    uint _e434 = local_50.inner[1];
    uint _e435 = static_cast<uint>(_e434);
    switch(static_cast<uint>(_e431)) {
        case 5u: {
            b.inner[_e435] = _e426;
            break;
        }
        case 4u: {
            a.inner[_e435] = _e426;
            break;
        }
        default: {
            break;
        }
    }
    type_7 _e438 = p;
    local_51 = _e438;
    uint _e441 = local_51.inner[0];
    uint _e444 = local_51.inner[1];
    uint _e445 = static_cast<uint>(_e444);
    local_52 = int {};
    switch(static_cast<uint>(_e441)) {
        case 5u: {
            int _e449 = b.inner[_e445];
            local_52 = _e449;
            break;
        }
        case 4u: {
            int _e451 = a.inner[_e445];
            local_52 = _e451;
            break;
        }
        default: {
            break;
        }
    }
    int _e452 = local_52;
    type_7 _e454 = output;
    local_53 = _e454;
    uint _e460 = local_53.inner[1];
    local_53.inner[1] = _e460 + static_cast<uint>(base + 7u);
    uint _e464 = local_53.inner[0];
    local_54 = static_cast<uint>(_e464);
    uint _e468 = local_53.inner[1];
    output_1[static_cast<uint>(_e468)] = static_cast<uint>(_e452);
    type_7 _e472 = q;
    local_55 = _e472;
    uint _e475 = local_55.inner[0];
    uint _e478 = local_55.inner[1];
    uint _e479 = static_cast<uint>(_e478);
    switch(static_cast<uint>(_e475)) {
        case 5u: {
            int _e481 = b.inner[_e479];
            local_56 = _e481;
            break;
        }
        default: {
            int _e484 = a.inner[_e479];
            local_56 = _e484;
            break;
        }
    }
    int _e487 = local_56;
    type_7 _e489 = output;
    local_57 = _e489;
    uint _e495 = local_57.inner[1];
    local_57.inner[1] = _e495 + static_cast<uint>(base + 8u);
    uint _e499 = local_57.inner[0];
    local_58 = static_cast<uint>(_e499);
    uint _e503 = local_57.inner[1];
    output_1[static_cast<uint>(_e503)] = static_cast<uint>(_e487);
    int _e508 = a.inner[0];
    type_7 _e510 = output;
    local_59 = _e510;
    uint _e516 = local_59.inner[1];
    local_59.inner[1] = _e516 + static_cast<uint>(base + 9u);
    uint _e520 = local_59.inner[0];
    local_60 = static_cast<uint>(_e520);
    uint _e524 = local_59.inner[1];
    output_1[static_cast<uint>(_e524)] = static_cast<uint>(_e508);
    int _e529 = a.inner[1];
    type_7 _e531 = output;
    local_61 = _e531;
    uint _e537 = local_61.inner[1];
    local_61.inner[1] = _e537 + static_cast<uint>(base + 10u);
    uint _e541 = local_61.inner[0];
    local_62 = static_cast<uint>(_e541);
    uint _e545 = local_61.inner[1];
    output_1[static_cast<uint>(_e545)] = static_cast<uint>(_e529);
    int _e550 = a.inner[2];
    type_7 _e552 = output;
    local_63 = _e552;
    uint _e558 = local_63.inner[1];
    local_63.inner[1] = _e558 + static_cast<uint>(base + 11u);
    uint _e562 = local_63.inner[0];
    local_64 = static_cast<uint>(_e562);
    uint _e566 = local_63.inner[1];
    output_1[static_cast<uint>(_e566)] = static_cast<uint>(_e550);
    int _e571 = b.inner[0];
    type_7 _e573 = output;
    local_65 = _e573;
    uint _e579 = local_65.inner[1];
    local_65.inner[1] = _e579 + static_cast<uint>(base + 12u);
    uint _e583 = local_65.inner[0];
    local_66 = static_cast<uint>(_e583);
    uint _e587 = local_65.inner[1];
    output_1[static_cast<uint>(_e587)] = static_cast<uint>(_e571);
    int _e592 = b.inner[1];
    type_7 _e594 = output;
    local_67 = _e594;
    uint _e600 = local_67.inner[1];
    local_67.inner[1] = _e600 + static_cast<uint>(base + 13u);
    uint _e604 = local_67.inner[0];
    local_68 = static_cast<uint>(_e604);
    uint _e608 = local_67.inner[1];
    output_1[static_cast<uint>(_e608)] = static_cast<uint>(_e592);
    int _e613 = b.inner[2];
    type_7 _e615 = output;
    local_69 = _e615;
    uint _e621 = local_69.inner[1];
    local_69.inner[1] = _e621 + static_cast<uint>(base + 14u);
    uint _e625 = local_69.inner[0];
    local_70 = static_cast<uint>(_e625);
    uint _e629 = local_69.inner[1];
    output_1[static_cast<uint>(_e629)] = static_cast<uint>(_e613);
    int _e634 = static_cast<int>(90u + lane);
    local_9 = static_cast<uint>(1);
    local_71 = type_7 {};
    local_71.inner[0] = 5u;
    local_71.inner[1] = 0u;
    uint _e644 = local_9;
    uint _e646 = local_71.inner[1];
    local_71.inner[1] = _e646 + _e644;
    type_7 _e649 = local_71;
    p = _e649;
    type_7 _e650 = p;
    local_72 = _e650;
    uint _e653 = local_72.inner[0];
    uint _e656 = local_72.inner[1];
    uint _e657 = static_cast<uint>(_e656);
    switch(static_cast<uint>(_e653)) {
        case 5u: {
            b.inner[_e657] = _e634;
            break;
        }
        case 4u: {
            a.inner[_e657] = _e634;
            break;
        }
        default: {
            break;
        }
    }
    int _e662 = b.inner[1];
    type_7 _e664 = output;
    local_73 = _e664;
    uint _e670 = local_73.inner[1];
    local_73.inner[1] = _e670 + static_cast<uint>(base + 15u);
    uint _e674 = local_73.inner[0];
    local_74 = static_cast<uint>(_e674);
    uint _e678 = local_73.inner[1];
    output_1[static_cast<uint>(_e678)] = static_cast<uint>(_e662);
    type_7 _e681 = p;
    local_75 = _e681;
    uint _e684 = local_75.inner[0];
    uint _e687 = local_75.inner[1];
    uint _e688 = static_cast<uint>(_e687);
    local_76 = int {};
    switch(static_cast<uint>(_e684)) {
        case 5u: {
            int _e692 = b.inner[_e688];
            local_76 = _e692;
            break;
        }
        case 4u: {
            int _e694 = a.inner[_e688];
            local_76 = _e694;
            break;
        }
        default: {
            break;
        }
    }
    int _e695 = local_76;
    type_7 _e697 = output;
    local_77 = _e697;
    uint _e703 = local_77.inner[1];
    local_77.inner[1] = _e703 + static_cast<uint>(base + 16u);
    uint _e707 = local_77.inner[0];
    local_78 = static_cast<uint>(_e707);
    uint _e711 = local_77.inner[1];
    output_1[static_cast<uint>(_e711)] = static_cast<uint>(_e695);
    type_7 _e714 = saved;
    local_10 = static_cast<uint>(1);
    local_79 = _e714;
    uint _e719 = local_10;
    uint _e721 = local_79.inner[1];
    local_79.inner[1] = _e721 + _e719;
    uint _e725 = local_79.inner[0];
    uint _e728 = local_79.inner[1];
    uint _e729 = static_cast<uint>(_e728);
    local_80 = int {};
    switch(static_cast<uint>(_e725)) {
        case 5u: {
            int _e733 = b.inner[_e729];
            local_80 = _e733;
            break;
        }
        case 4u: {
            int _e735 = a.inner[_e729];
            local_80 = _e735;
            break;
        }
        default: {
            break;
        }
    }
    int _e736 = local_80;
    type_7 _e738 = output;
    local_81 = _e738;
    uint _e744 = local_81.inner[1];
    local_81.inner[1] = _e744 + static_cast<uint>(base + 17u);
    uint _e748 = local_81.inner[0];
    local_82 = static_cast<uint>(_e748);
    uint _e752 = local_81.inner[1];
    output_1[static_cast<uint>(_e752)] = static_cast<uint>(_e736);
    row = type_7 {};
    row.inner[0] = 1u;
    cursor = lane;
    type_7 _e760 = input;
    uint _e761 = cursor;
    cursor = _e761 + static_cast<uint>(1);
    uint _e767 = local_83.inner[1];
    local_83.inner[1] = _e767 + _e761;
    row = _e760;
    type_7 _e771 = row;
    local_11 = static_cast<uint>(0);
    local_84 = _e771;
    uint _e778 = local_11;
    uint _e780 = local_84.inner[1];
    local_84.inner[1] = _e780 + _e778;
    uint _e784 = local_84.inner[0];
    uint _e787 = local_84.inner[1];
    local_85 = int {};
    switch(static_cast<uint>(_e784)) {
        case 2u: {
            int _e793 = input_1[static_cast<uint>(_e787)].inner[static_cast<uint>(2)];
            local_85 = _e793;
            break;
        }
        default: {
            break;
        }
    }
    int _e794 = local_85;
    type_7 _e796 = output;
    local_86 = _e796;
    uint _e802 = local_86.inner[1];
    local_86.inner[1] = _e802 + static_cast<uint>(base + 18u);
    uint _e806 = local_86.inner[0];
    local_87 = static_cast<uint>(_e806);
    uint _e810 = local_86.inner[1];
    output_1[static_cast<uint>(_e810)] = static_cast<uint>(_e794);
    uint _e813 = cursor;
    type_7 _e814 = output;
    local_88 = _e814;
    uint _e820 = local_88.inner[1];
    local_88.inner[1] = _e820 + static_cast<uint>(base + 19u);
    uint _e824 = local_88.inner[0];
    local_89 = static_cast<uint>(_e824);
    uint _e828 = local_88.inner[1];
    output_1[static_cast<uint>(_e828)] = _e813;
    readonly = type_7 {};
    readonly.inner[0] = 1u;
    type_7 _e835 = saved;
    readonly = _e835;
    type_7 _e837 = readonly;
    local_90 = _e837;
    uint _e840 = local_90.inner[0];
    uint _e843 = local_90.inner[1];
    uint _e844 = static_cast<uint>(_e843);
    local_91 = int {};
    switch(static_cast<uint>(_e840)) {
        case 5u: {
            int _e848 = b.inner[_e844];
            local_91 = _e848;
            break;
        }
        case 4u: {
            int _e850 = a.inner[_e844];
            local_91 = _e850;
            break;
        }
        default: {
            break;
        }
    }
    int _e851 = local_91;
    type_7 _e853 = output;
    local_92 = _e853;
    uint _e859 = local_92.inner[1];
    local_92.inner[1] = _e859 + static_cast<uint>(base + 20u);
    uint _e863 = local_92.inner[0];
    local_93 = static_cast<uint>(_e863);
    uint _e867 = local_92.inner[1];
    output_1[static_cast<uint>(_e867)] = static_cast<uint>(_e851);
    type_7 _e870 = chosen;
    local_94 = _e870;
    uint _e873 = local_94.inner[0];
    uint _e876 = local_94.inner[1];
    uint _e877 = static_cast<uint>(_e876);
    local_95 = int {};
    switch(static_cast<uint>(_e873)) {
        case 5u: {
            int _e881 = b.inner[_e877];
            local_95 = _e881;
            break;
        }
        case 4u: {
            int _e883 = a.inner[_e877];
            local_95 = _e883;
            break;
        }
        default: {
            break;
        }
    }
    int _e884 = local_95;
    type_7 _e886 = output;
    local_96 = _e886;
    uint _e892 = local_96.inner[1];
    local_96.inner[1] = _e892 + static_cast<uint>(base + 21u);
    uint _e896 = local_96.inner[0];
    local_97 = static_cast<uint>(_e896);
    uint _e900 = local_96.inner[1];
    output_1[static_cast<uint>(_e900)] = static_cast<uint>(_e884);
    local_98 = type_7 {};
    local_98.inner[0] = 1u;
    type_7 _e907 = local_98;
    p = _e907;
    type_7 _e908 = p;
    local_99 = _e908;
    uint _e911 = local_99.inner[0];
    type_7 _e915 = output;
    local_100 = _e915;
    uint _e921 = local_100.inner[1];
    local_100.inner[1] = _e921 + static_cast<uint>(base + 22u);
    uint _e925 = local_100.inner[0];
    local_101 = static_cast<uint>(_e925);
    uint _e929 = local_100.inner[1];
    output_1[static_cast<uint>(_e929)] = static_cast<uint>(_e911 == 1u);
    type_7 _e932 = saved;
    local_14 = uint {};
    local_15 = int {};
    value = _e932;
    type_7 _e939 = value;
    local_14 = static_cast<uint>(1);
    uint _e944 = local_14;
    uint _e946 = local_102.inner[1];
    local_102.inner[1] = _e946 + _e944;
    value = _e939;
    type_7 _e949 = value;
    local_103 = _e949;
    uint _e952 = local_103.inner[0];
    uint _e955 = local_103.inner[1];
    uint _e956 = static_cast<uint>(_e955);
    local_104 = int {};
    switch(static_cast<uint>(_e952)) {
        case 5u: {
            int _e960 = b.inner[_e956];
            local_104 = _e960;
            break;
        }
        case 4u: {
            int _e962 = a.inner[_e956];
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
    type_7 _e967 = output;
    local_105 = _e967;
    uint _e973 = local_105.inner[1];
    local_105.inner[1] = _e973 + static_cast<uint>(base + 23u);
    uint _e977 = local_105.inner[0];
    local_106 = static_cast<uint>(_e977);
    uint _e981 = local_105.inner[1];
    output_1[static_cast<uint>(_e981)] = static_cast<uint>(_e965);
    type_7 _e984 = saved;
    local_107 = _e984;
    uint _e987 = local_107.inner[0];
    uint _e990 = local_107.inner[1];
    uint _e991 = static_cast<uint>(_e990);
    local_108 = int {};
    switch(static_cast<uint>(_e987)) {
        case 5u: {
            int _e995 = b.inner[_e991];
            local_108 = _e995;
            break;
        }
        case 4u: {
            int _e997 = a.inner[_e991];
            local_108 = _e997;
            break;
        }
        default: {
            break;
        }
    }
    int _e998 = local_108;
    type_7 _e1000 = output;
    local_109 = _e1000;
    uint _e1006 = local_109.inner[1];
    local_109.inner[1] = _e1006 + static_cast<uint>(base + 24u);
    uint _e1010 = local_109.inner[0];
    local_110 = static_cast<uint>(_e1010);
    uint _e1014 = local_109.inner[1];
    output_1[static_cast<uint>(_e1014)] = static_cast<uint>(_e998);
}
