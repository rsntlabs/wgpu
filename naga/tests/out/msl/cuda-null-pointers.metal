// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
    uint size2;
};

typedef uint type_2[1];
struct type_3 {
    uint inner[2];
};

kernel void nullable(
  device type_2& output_1 [[user(fake0)]]
, device type_2 const& first_1 [[user(fake0)]]
, device type_2 const& second_1 [[user(fake0)]]
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    type_3 output = {};
    type_3 first = {};
    type_3 second = {};
    uint local = {};
    type_3 selected = {};
    uint local_1 = {};
    uint local_2 = {};
    type_3 saved = {};
    uint local_3 = {};
    uint local_4 = {};
    uint local_5 = {};
    uint local_6 = {};
    uint local_7 = {};
    uint local_8 = {};
    type_3 local_9 = {};
    uint local_10 = {};
    type_3 values = {};
    uint fallback = {};
    bool local_11 = {};
    uint local_12 = {};
    uint local_13 = {};
    uint local_14 = {};
    type_3 values_1 = {};
    uint fallback_1 = {};
    bool local_15 = {};
    uint local_16 = {};
    uint local_17 = {};
    uint local_18 = {};
    type_3 values_2 = {};
    uint fallback_2 = {};
    bool local_19 = {};
    uint local_20 = {};
    uint local_21 = {};
    uint local_22 = {};
    type_3 local_23 = {};
    uint local_24 = {};
    type_3 local_25 = {};
    type_3 local_26 = {};
    type_3 local_27 = {};
    type_3 local_28 = {};
    type_3 local_29 = {};
    uint local_30 = {};
    type_3 local_31 = {};
    type_3 local_32 = {};
    uint local_33 = {};
    type_3 local_34 = {};
    uint local_35 = {};
    type_3 local_36 = {};
    type_3 local_37 = {};
    uint local_38 = {};
    type_3 local_39 = {};
    type_3 local_40 = {};
    uint local_41 = {};
    type_3 local_42 = {};
    uint local_43 = {};
    type_3 local_44 = {};
    type_3 local_45 = {};
    uint local_46 = {};
    uint local_47 = {};
    uint local_48 = {};
    type_3 local_49 = {};
    uint local_50 = {};
    output = type_3 {};
    output.inner[0] = 2u;
    output.inner[1] = 0u;
    first = type_3 {};
    first.inner[0] = 3u;
    first.inner[1] = 0u;
    second = type_3 {};
    second.inner[0] = 4u;
    second.inner[1] = 0u;
    type_3 _e19 = output;
    local = static_cast<uint>(0);
    local_23 = _e19;
    uint _e24 = local;
    uint _e26 = local_23.inner[1];
    local_23.inner[1] = _e26 + _e24;
    uint _e30 = local_23.inner[0];
    local_24 = static_cast<uint>(_e30);
    uint _e34 = local_23.inner[1];
    uint choice = output_1[static_cast<uint>(_e34)];
    selected = type_3 {};
    selected.inner[0] = 1u;
    if (choice == 1u) {
        type_3 _e46 = first;
        local_1 = static_cast<uint>(1);
        uint _e51 = local_1;
        uint _e53 = local_25.inner[1];
        local_25.inner[1] = _e53 + _e51;
        selected = _e46;
    } else {
        if (choice == 2u) {
            type_3 _e60 = second;
            local_2 = static_cast<uint>(1);
            uint _e65 = local_2;
            uint _e67 = local_26.inner[1];
            local_26.inner[1] = _e67 + _e65;
            selected = _e60;
        }
    }
    type_3 _e72 = selected;
    saved = _e72;
    local_27 = type_3 {};
    local_27.inner[0] = 1u;
    type_3 _e78 = local_27;
    selected = _e78;
    type_3 _e79 = selected;
    local_28 = _e79;
    uint _e82 = local_28.inner[0];
    type_3 _e86 = output;
    local_3 = static_cast<uint>(1);
    local_29 = _e86;
    uint _e91 = local_3;
    uint _e93 = local_29.inner[1];
    local_29.inner[1] = _e93 + _e91;
    uint _e97 = local_29.inner[0];
    local_30 = static_cast<uint>(_e97);
    uint _e101 = local_29.inner[1];
    output_1[static_cast<uint>(_e101)] = static_cast<uint>(_e82 != 1u);
    type_3 _e105 = saved;
    fallback = uint {};
    local_11 = bool {};
    local_12 = uint {};
    local_13 = uint {};
    local_14 = uint {};
    values = _e105;
    fallback = 17u;
    type_3 _e120 = values;
    local_31 = _e120;
    uint _e123 = local_31.inner[0];
    local_11 = _e123 != 1u;
    bool _e127 = local_11;
    if (_e127) {
        type_3 _e128 = values;
        local_12 = static_cast<uint>(0);
        local_32 = _e128;
        uint _e133 = local_12;
        uint _e135 = local_32.inner[1];
        local_32.inner[1] = _e135 + _e133;
        uint _e139 = local_32.inner[0];
        uint _e142 = local_32.inner[1];
        uint _e143 = static_cast<uint>(_e142);
        local_33 = uint {};
        switch(static_cast<uint>(_e139)) {
            case 4u: {
                uint _e148 = second_1[_e143];
                local_33 = _e148;
                break;
            }
            case 3u: {
                uint _e151 = first_1[_e143];
                local_33 = _e151;
                break;
            }
            default: {
                break;
            }
        }
        uint _e152 = local_33;
        local_14 = _e152;
        uint _e154 = local_14;
        local_13 = _e154;
    } else {
        uint _e156 = fallback;
        local_13 = _e156;
    }
    uint _e159 = local_13;
    type_3 _e160 = output;
    local_4 = static_cast<uint>(2);
    local_34 = _e160;
    uint _e165 = local_4;
    uint _e167 = local_34.inner[1];
    local_34.inner[1] = _e167 + _e165;
    uint _e171 = local_34.inner[0];
    local_35 = static_cast<uint>(_e171);
    uint _e175 = local_34.inner[1];
    output_1[static_cast<uint>(_e175)] = _e159;
    type_3 _e178 = saved;
    local_36 = _e178;
    uint _e181 = local_36.inner[0];
    type_3 _e185 = output;
    local_5 = static_cast<uint>(3);
    local_37 = _e185;
    uint _e190 = local_5;
    uint _e192 = local_37.inner[1];
    local_37.inner[1] = _e192 + _e190;
    uint _e196 = local_37.inner[0];
    local_38 = static_cast<uint>(_e196);
    uint _e200 = local_37.inner[1];
    output_1[static_cast<uint>(_e200)] = static_cast<uint>(_e181 == 1u);
    if (choice != 0u) {
        type_3 _e206 = first;
        local_9 = _e206;
        local_8 = 0u;
        local_7 = 1u;
    } else {
        local_8 = 0u;
        local_7 = 0u;
    }
    fallback_1 = uint {};
    local_15 = bool {};
    local_16 = uint {};
    local_17 = uint {};
    local_18 = uint {};
    uint _e227 = local_7;
    if (_e227 != 0u) {
        type_3 _e231 = local_9;
        values_1 = _e231;
    } else {
        values_1 = type_3 {};
        values_1.inner[0] = 1u;
    }
    uint _e238 = local_8;
    uint _e241 = values_1.inner[1];
    values_1.inner[1] = _e241 + _e238;
    fallback_1 = 19u;
    type_3 _e247 = values_1;
    local_39 = _e247;
    uint _e250 = local_39.inner[0];
    local_15 = _e250 != 1u;
    bool _e254 = local_15;
    if (_e254) {
        type_3 _e255 = values_1;
        local_16 = static_cast<uint>(0);
        local_40 = _e255;
        uint _e260 = local_16;
        uint _e262 = local_40.inner[1];
        local_40.inner[1] = _e262 + _e260;
        uint _e266 = local_40.inner[0];
        uint _e269 = local_40.inner[1];
        local_41 = uint {};
        switch(static_cast<uint>(_e266)) {
            case 3u: {
                uint _e275 = first_1[static_cast<uint>(_e269)];
                local_41 = _e275;
                break;
            }
            default: {
                break;
            }
        }
        uint _e276 = local_41;
        local_18 = _e276;
        uint _e278 = local_18;
        local_17 = _e278;
    } else {
        uint _e280 = fallback_1;
        local_17 = _e280;
    }
    uint _e283 = local_17;
    type_3 _e284 = output;
    local_6 = static_cast<uint>(4);
    local_42 = _e284;
    uint _e289 = local_6;
    uint _e291 = local_42.inner[1];
    local_42.inner[1] = _e291 + _e289;
    uint _e295 = local_42.inner[0];
    local_43 = static_cast<uint>(_e295);
    uint _e299 = local_42.inner[1];
    output_1[static_cast<uint>(_e299)] = _e283;
    fallback_2 = uint {};
    local_19 = bool {};
    local_20 = uint {};
    local_21 = uint {};
    local_22 = uint {};
    values_2 = type_3 {};
    values_2.inner[0] = 1u;
    fallback_2 = 23u;
    type_3 _e319 = values_2;
    local_44 = _e319;
    uint _e322 = local_44.inner[0];
    local_19 = _e322 != 1u;
    bool _e326 = local_19;
    if (_e326) {
        type_3 _e327 = values_2;
        local_20 = static_cast<uint>(0);
        local_45 = _e327;
        uint _e332 = local_20;
        uint _e334 = local_45.inner[1];
        local_45.inner[1] = _e334 + _e332;
        uint _e338 = local_45.inner[0];
        local_46 = static_cast<uint>(_e338);
        uint _e342 = local_45.inner[1];
        local_47 = static_cast<uint>(_e342);
        local_48 = uint {};
        uint _e347 = local_48;
        local_22 = _e347;
        uint _e349 = local_22;
        local_21 = _e349;
    } else {
        uint _e351 = fallback_2;
        local_21 = _e351;
    }
    uint _e354 = local_21;
    type_3 _e355 = output;
    local_10 = static_cast<uint>(5);
    local_49 = _e355;
    uint _e360 = local_10;
    uint _e362 = local_49.inner[1];
    local_49.inner[1] = _e362 + _e360;
    uint _e366 = local_49.inner[0];
    local_50 = static_cast<uint>(_e366);
    uint _e370 = local_49.inner[1];
    output_1[static_cast<uint>(_e370)] = _e354;
}
