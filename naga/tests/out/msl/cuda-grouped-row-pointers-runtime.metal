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
typedef type_1 type_2[1];
typedef uint type_4[1];
struct type_5 {
    uint value;
    char _pad1[12];
};
struct type_7 {
    type_1 inner[2];
};
struct type_9 {
    uint inner[2];
};

struct grouped_row_pointers_runtimeInput {
};
kernel void grouped_row_pointers_runtime(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_2 const& input_1 [[buffer(0)]]
, device type_4& output_1 [[buffer(1)]]
, constant type_5& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_9 input = {};
    type_9 output = {};
    type_9 local = {};
    type_9 readonly = {};
    type_9 local_1 = {};
    uint local_2 = {};
    type_7 a = {};
    type_7 b = {};
    type_9 row = {};
    type_9 local_3 = {};
    type_9 saved = {};
    type_9 local_4 = {};
    type_9 local_5 = {};
    uint local_6 = {};
    type_9 local_7 = {};
    uint local_8 = {};
    type_9 local_9 = {};
    uint local_10 = {};
    uint cursor = {};
    type_9 local_11 = {};
    uint local_12 = {};
    type_9 local_13 = {};
    uint local_14 = {};
    type_9 local_15 = {};
    uint local_16 = {};
    type_9 local_17 = {};
    type_9 local_18 = {};
    uint local_19 = {};
    type_9 local_20 = {};
    uint local_21 = {};
    uint local_22 = {};
    type_9 chosen = {};
    type_9 local_23 = {};
    type_9 local_24 = {};
    uint local_25 = {};
    type_9 local_26 = {};
    uint local_27 = {};
    type_9 local_28 = {};
    uint local_29 = {};
    type_9 local_30 = {};
    uint local_31 = {};
    type_9 local_32 = {};
    uint local_33 = {};
    type_9 local_34 = {};
    bool local_35 = {};
    type_9 local_36 = {};
    uint local_37 = {};
    type_9 local_38 = {};
    uint local_39 = {};
    uint local_40 = {};
    type_9 local_41 = {};
    uint local_42 = {};
    uint local_43 = {};
    type_9 local_44 = {};
    type_9 local_45 = {};
    uint local_46 = {};
    uint local_47 = {};
    int local_48 = {};
    type_9 local_49 = {};
    uint local_50 = {};
    uint local_51 = {};
    type_9 local_52 = {};
    uint local_53 = {};
    uint local_54 = {};
    int local_55 = {};
    type_9 local_56 = {};
    uint local_57 = {};
    uint local_58 = {};
    type_9 local_59 = {};
    type_9 local_60 = {};
    uint local_61 = {};
    uint local_62 = {};
    int local_63 = {};
    type_9 local_64 = {};
    uint local_65 = {};
    uint local_66 = {};
    type_9 local_67 = {};
    uint local_68 = {};
    uint local_69 = {};
    type_9 local_70 = {};
    uint local_71 = {};
    uint local_72 = {};
    int local_73 = {};
    type_9 local_74 = {};
    uint local_75 = {};
    uint local_76 = {};
    uint local_77 = {};
    type_9 local_78 = {};
    uint local_79 = {};
    uint local_80 = {};
    type_9 local_81 = {};
    uint local_82 = {};
    uint local_83 = {};
    type_9 local_84 = {};
    uint local_85 = {};
    uint local_86 = {};
    type_9 local_87 = {};
    uint local_88 = {};
    uint local_89 = {};
    type_9 local_90 = {};
    uint local_91 = {};
    uint local_92 = {};
    type_9 local_93 = {};
    type_9 local_94 = {};
    type_9 local_95 = {};
    uint local_96 = {};
    uint local_97 = {};
    type_9 local_98 = {};
    uint local_99 = {};
    uint local_100 = {};
    int local_101 = {};
    type_9 local_102 = {};
    uint local_103 = {};
    uint local_104 = {};
    input = type_9 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    output = type_9 {};
    output.inner[0] = 3u;
    output.inner[1] = 0u;
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    type_9 _e24 = input;
    local = _e24;
    type_9 _e26 = local;
    readonly = _e26;
    uint _e29 = readonly.inner[1];
    readonly.inner[1] = _e29 + lane;
    type_9 _e33 = readonly;
    local_1 = _e33;
    local_2 = static_cast<uint>(0);
    type_9 _e40 = local_1;
    local_41 = _e40;
    uint _e42 = local_2;
    uint _e44 = local_41.inner[1];
    local_41.inner[1] = _e44 + _e42;
    uint _e48 = local_41.inner[0];
    local_42 = static_cast<uint>(_e48);
    uint _e52 = local_41.inner[1];
    local_43 = static_cast<uint>(_e52);
    uint _e55 = local_43;
    int seed = input_1[_e55].inner[static_cast<uint>(0)];
    a.inner[0].inner[0] = seed;
    a.inner[0].inner[1] = as_type<int>(as_type<uint>(seed) + as_type<uint>(1));
    a.inner[0].inner[2] = as_type<int>(as_type<uint>(seed) + as_type<uint>(2));
    a.inner[1].inner[0] = as_type<int>(as_type<uint>(seed) + as_type<uint>(3));
    a.inner[1].inner[1] = as_type<int>(as_type<uint>(seed) + as_type<uint>(4));
    a.inner[1].inner[2] = as_type<int>(as_type<uint>(seed) + as_type<uint>(5));
    b.inner[0].inner[0] = as_type<int>(as_type<uint>(seed) + as_type<uint>(10));
    b.inner[0].inner[1] = as_type<int>(as_type<uint>(seed) + as_type<uint>(11));
    b.inner[0].inner[2] = as_type<int>(as_type<uint>(seed) + as_type<uint>(12));
    b.inner[1].inner[0] = as_type<int>(as_type<uint>(seed) + as_type<uint>(13));
    b.inner[1].inner[1] = as_type<int>(as_type<uint>(seed) + as_type<uint>(14));
    b.inner[1].inner[2] = as_type<int>(as_type<uint>(seed) + as_type<uint>(15));
    row = type_9 {};
    row.inner[0] = 4u;
    row.inner[1] = 0u;
    type_9 _e107 = row;
    local_3 = _e107;
    type_9 _e109 = local_3;
    saved = _e109;
    local_44 = type_9 {};
    local_44.inner[0] = 5u;
    local_44.inner[1] = 0u;
    type_9 _e117 = local_44;
    row = _e117;
    uint base = 4u + (lane * 16u);
    type_9 _e123 = saved;
    local_5 = _e123;
    local_6 = static_cast<uint>(1);
    uint _e129 = static_cast<uint>(2);
    type_9 _e130 = local_5;
    local_45 = _e130;
    uint _e132 = local_6;
    uint _e134 = local_45.inner[1];
    local_45.inner[1] = _e134 + _e132;
    uint _e138 = local_45.inner[0];
    local_46 = static_cast<uint>(_e138);
    uint _e142 = local_45.inner[1];
    local_47 = static_cast<uint>(_e142);
    local_48 = int {};
    uint _e147 = local_46;
    switch(_e147) {
        case 4u: {
            uint _e148 = local_47;
            int _e151 = a.inner[_e148].inner[_e129];
            local_48 = _e151;
            break;
        }
        case 5u: {
            uint _e152 = local_47;
            int _e155 = b.inner[_e152].inner[_e129];
            local_48 = _e155;
            break;
        }
        default: {
            break;
        }
    }
    int _e156 = local_48;
    type_9 _e159 = output;
    local_4 = _e159;
    type_9 _e161 = local_4;
    local_49 = _e161;
    uint _e164 = local_49.inner[1];
    local_49.inner[1] = _e164 + base;
    uint _e168 = local_49.inner[0];
    local_50 = static_cast<uint>(_e168);
    uint _e172 = local_49.inner[1];
    local_51 = static_cast<uint>(_e172);
    uint _e175 = local_51;
    output_1[_e175] = static_cast<uint>(_e156);
    type_9 _e178 = row;
    local_9 = _e178;
    local_10 = static_cast<uint>(1);
    uint _e184 = static_cast<uint>(2);
    type_9 _e185 = local_9;
    local_52 = _e185;
    uint _e187 = local_10;
    uint _e189 = local_52.inner[1];
    local_52.inner[1] = _e189 + _e187;
    uint _e193 = local_52.inner[0];
    local_53 = static_cast<uint>(_e193);
    uint _e197 = local_52.inner[1];
    local_54 = static_cast<uint>(_e197);
    local_55 = int {};
    uint _e202 = local_53;
    switch(_e202) {
        case 4u: {
            uint _e203 = local_54;
            int _e206 = a.inner[_e203].inner[_e184];
            local_55 = _e206;
            break;
        }
        case 5u: {
            uint _e207 = local_54;
            int _e210 = b.inner[_e207].inner[_e184];
            local_55 = _e210;
            break;
        }
        default: {
            break;
        }
    }
    int _e211 = local_55;
    type_9 _e213 = output;
    local_7 = _e213;
    local_8 = static_cast<uint>(base + 1u);
    type_9 _e219 = local_7;
    local_56 = _e219;
    uint _e221 = local_8;
    uint _e223 = local_56.inner[1];
    local_56.inner[1] = _e223 + _e221;
    uint _e227 = local_56.inner[0];
    local_57 = static_cast<uint>(_e227);
    uint _e231 = local_56.inner[1];
    local_58 = static_cast<uint>(_e231);
    uint _e234 = local_58;
    output_1[_e234] = static_cast<uint>(_e211);
    cursor = 0u;
    uint _e238 = cursor;
    cursor = _e238 + static_cast<uint>(1);
    local_59 = type_9 {};
    local_59.inner[0] = 4u;
    local_59.inner[1] = 0u;
    uint _e249 = local_59.inner[1];
    local_59.inner[1] = _e249 + _e238;
    type_9 _e252 = local_59;
    row = _e252;
    type_9 _e253 = row;
    local_13 = _e253;
    local_14 = static_cast<uint>(0);
    uint _e259 = static_cast<uint>(2);
    type_9 _e260 = local_13;
    local_60 = _e260;
    uint _e262 = local_14;
    uint _e264 = local_60.inner[1];
    local_60.inner[1] = _e264 + _e262;
    uint _e268 = local_60.inner[0];
    local_61 = static_cast<uint>(_e268);
    uint _e272 = local_60.inner[1];
    local_62 = static_cast<uint>(_e272);
    local_63 = int {};
    uint _e277 = local_61;
    switch(_e277) {
        case 4u: {
            uint _e278 = local_62;
            int _e281 = a.inner[_e278].inner[_e259];
            local_63 = _e281;
            break;
        }
        case 5u: {
            uint _e282 = local_62;
            int _e285 = b.inner[_e282].inner[_e259];
            local_63 = _e285;
            break;
        }
        default: {
            break;
        }
    }
    int _e286 = local_63;
    type_9 _e288 = output;
    local_11 = _e288;
    local_12 = static_cast<uint>(base + 2u);
    type_9 _e294 = local_11;
    local_64 = _e294;
    uint _e296 = local_12;
    uint _e298 = local_64.inner[1];
    local_64.inner[1] = _e298 + _e296;
    uint _e302 = local_64.inner[0];
    local_65 = static_cast<uint>(_e302);
    uint _e306 = local_64.inner[1];
    local_66 = static_cast<uint>(_e306);
    uint _e309 = local_66;
    output_1[_e309] = static_cast<uint>(_e286);
    uint _e311 = cursor;
    type_9 _e312 = output;
    local_15 = _e312;
    local_16 = static_cast<uint>(base + 3u);
    type_9 _e318 = local_15;
    local_67 = _e318;
    uint _e320 = local_16;
    uint _e322 = local_67.inner[1];
    local_67.inner[1] = _e322 + _e320;
    uint _e326 = local_67.inner[0];
    local_68 = static_cast<uint>(_e326);
    uint _e330 = local_67.inner[1];
    local_69 = static_cast<uint>(_e330);
    uint _e333 = local_69;
    output_1[_e333] = _e311;
    type_9 _e335 = row;
    local_17 = _e335;
    uint _e338 = row.inner[1];
    row.inner[1] = _e338 + 1u;
    type_9 _e342 = row;
    local_20 = _e342;
    local_21 = static_cast<uint>(0);
    uint _e348 = static_cast<uint>(0);
    type_9 _e349 = local_20;
    local_70 = _e349;
    uint _e351 = local_21;
    uint _e353 = local_70.inner[1];
    local_70.inner[1] = _e353 + _e351;
    uint _e357 = local_70.inner[0];
    local_71 = static_cast<uint>(_e357);
    uint _e361 = local_70.inner[1];
    local_72 = static_cast<uint>(_e361);
    local_73 = int {};
    uint _e366 = local_71;
    switch(_e366) {
        case 4u: {
            uint _e367 = local_72;
            int _e370 = a.inner[_e367].inner[_e348];
            local_73 = _e370;
            break;
        }
        case 5u: {
            uint _e371 = local_72;
            int _e374 = b.inner[_e371].inner[_e348];
            local_73 = _e374;
            break;
        }
        default: {
            break;
        }
    }
    int _e375 = local_73;
    type_9 _e377 = output;
    local_18 = _e377;
    local_19 = static_cast<uint>(base + 4u);
    type_9 _e383 = local_18;
    local_74 = _e383;
    uint _e385 = local_19;
    uint _e387 = local_74.inner[1];
    local_74.inner[1] = _e387 + _e385;
    uint _e391 = local_74.inner[0];
    local_75 = static_cast<uint>(_e391);
    uint _e395 = local_74.inner[1];
    local_76 = static_cast<uint>(_e395);
    uint _e398 = local_76;
    output_1[_e398] = static_cast<uint>(_e375);
    if ((lane & 1u) != 0u) {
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
            chosen = type_9 {};
            chosen.inner[0] = 4u;
            chosen.inner[1] = 0u;
            break;
        }
        default: {
            chosen = type_9 {};
            chosen.inner[0] = 5u;
            chosen.inner[1] = 0u;
            break;
        }
    }
    int _e436 = static_cast<int>(70u + lane);
    type_9 _e438 = chosen;
    local_23 = _e438;
    uint _e441 = static_cast<uint>(1);
    type_9 _e442 = local_23;
    local_78 = _e442;
    uint _e445 = local_78.inner[0];
    local_79 = static_cast<uint>(_e445);
    uint _e449 = local_78.inner[1];
    local_80 = static_cast<uint>(_e449);
    uint _e452 = local_79;
    switch(_e452) {
        case 4u: {
            uint _e453 = local_80;
            a.inner[_e453].inner[_e441] = _e436;
            break;
        }
        default: {
            uint _e456 = local_80;
            b.inner[_e456].inner[_e441] = _e436;
            break;
        }
    }
    int _e463 = a.inner[0].inner[1];
    type_9 _e465 = output;
    local_24 = _e465;
    local_25 = static_cast<uint>(base + 5u);
    type_9 _e471 = local_24;
    local_81 = _e471;
    uint _e473 = local_25;
    uint _e475 = local_81.inner[1];
    local_81.inner[1] = _e475 + _e473;
    uint _e479 = local_81.inner[0];
    local_82 = static_cast<uint>(_e479);
    uint _e483 = local_81.inner[1];
    local_83 = static_cast<uint>(_e483);
    uint _e486 = local_83;
    output_1[_e486] = static_cast<uint>(_e463);
    int _e492 = b.inner[0].inner[1];
    type_9 _e494 = output;
    local_26 = _e494;
    local_27 = static_cast<uint>(base + 6u);
    type_9 _e500 = local_26;
    local_84 = _e500;
    uint _e502 = local_27;
    uint _e504 = local_84.inner[1];
    local_84.inner[1] = _e504 + _e502;
    uint _e508 = local_84.inner[0];
    local_85 = static_cast<uint>(_e508);
    uint _e512 = local_84.inner[1];
    local_86 = static_cast<uint>(_e512);
    uint _e515 = local_86;
    output_1[_e515] = static_cast<uint>(_e492);
    type_9 _e517 = readonly;
    local_30 = _e517;
    local_31 = static_cast<uint>(0);
    type_9 _e524 = local_30;
    local_87 = _e524;
    uint _e526 = local_31;
    uint _e528 = local_87.inner[1];
    local_87.inner[1] = _e528 + _e526;
    uint _e532 = local_87.inner[0];
    local_88 = static_cast<uint>(_e532);
    uint _e536 = local_87.inner[1];
    local_89 = static_cast<uint>(_e536);
    uint _e539 = local_89;
    int _e542 = input_1[_e539].inner[static_cast<uint>(2)];
    type_9 _e544 = output;
    local_28 = _e544;
    local_29 = static_cast<uint>(base + 7u);
    type_9 _e550 = local_28;
    local_90 = _e550;
    uint _e552 = local_29;
    uint _e554 = local_90.inner[1];
    local_90.inner[1] = _e554 + _e552;
    uint _e558 = local_90.inner[0];
    local_91 = static_cast<uint>(_e558);
    uint _e562 = local_90.inner[1];
    local_92 = static_cast<uint>(_e562);
    uint _e565 = local_92;
    output_1[_e565] = static_cast<uint>(_e542);
    local_93 = type_9 {};
    local_93.inner[0] = 1u;
    type_9 _e571 = local_93;
    row = _e571;
    type_9 _e572 = row;
    local_34 = _e572;
    type_9 _e574 = local_34;
    local_94 = _e574;
    uint _e577 = local_94.inner[0];
    local_35 = _e577 == 1u;
    bool _e581 = local_35;
    type_9 _e583 = output;
    local_32 = _e583;
    local_33 = static_cast<uint>(base + 8u);
    type_9 _e589 = local_32;
    local_95 = _e589;
    uint _e591 = local_33;
    uint _e593 = local_95.inner[1];
    local_95.inner[1] = _e593 + _e591;
    uint _e597 = local_95.inner[0];
    local_96 = static_cast<uint>(_e597);
    uint _e601 = local_95.inner[1];
    local_97 = static_cast<uint>(_e601);
    uint _e604 = local_97;
    output_1[_e604] = static_cast<uint>(_e581);
    type_9 _e606 = saved;
    local_38 = _e606;
    local_39 = static_cast<uint>(0);
    uint _e612 = static_cast<uint>(0);
    type_9 _e613 = local_38;
    local_98 = _e613;
    uint _e615 = local_39;
    uint _e617 = local_98.inner[1];
    local_98.inner[1] = _e617 + _e615;
    uint _e621 = local_98.inner[0];
    local_99 = static_cast<uint>(_e621);
    uint _e625 = local_98.inner[1];
    local_100 = static_cast<uint>(_e625);
    local_101 = int {};
    uint _e630 = local_99;
    switch(_e630) {
        case 4u: {
            uint _e631 = local_100;
            int _e634 = a.inner[_e631].inner[_e612];
            local_101 = _e634;
            break;
        }
        case 5u: {
            uint _e635 = local_100;
            int _e638 = b.inner[_e635].inner[_e612];
            local_101 = _e638;
            break;
        }
        default: {
            break;
        }
    }
    int _e639 = local_101;
    type_9 _e641 = output;
    local_36 = _e641;
    local_37 = static_cast<uint>(base + 9u);
    type_9 _e647 = local_36;
    local_102 = _e647;
    uint _e649 = local_37;
    uint _e651 = local_102.inner[1];
    local_102.inner[1] = _e651 + _e649;
    uint _e655 = local_102.inner[0];
    local_103 = static_cast<uint>(_e655);
    uint _e659 = local_102.inner[1];
    local_104 = static_cast<uint>(_e659);
    uint _e662 = local_104;
    output_1[_e662] = static_cast<uint>(_e639);
}
