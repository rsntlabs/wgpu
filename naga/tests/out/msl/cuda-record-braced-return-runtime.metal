// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

struct ReturnPair_cuda_record_0_ {
    int x;
    int y;
};
struct type_2 {
    uint inner[2];
};
struct dim3_ {
    uint x;
    uint y;
    uint z;
};
struct ReturnBundle_cuda_record_1_ {
    ReturnPair_cuda_record_0_ pair;
    type_2 values;
    dim3_ shape;
};
typedef ReturnPair_cuda_record_0_ type_4[1];
typedef ReturnBundle_cuda_record_1_ type_5[1];
struct type_6 {
    uint value;
    char _pad1[12];
};

ReturnBundle_cuda_record_1_ record_return_empty(
) {
    ReturnBundle_cuda_record_1_ local_72 = {};
    local_72 = ReturnBundle_cuda_record_1_ {ReturnPair_cuda_record_0_ {}, type_2 {}, dim3_ {1u, 1u, 1u}};
    ReturnBundle_cuda_record_1_ _e8 = local_72;
    return _e8;
}

ReturnBundle_cuda_record_1_ record_return_partial(
) {
    ReturnBundle_cuda_record_1_ local_73 = {};
    uint local_74 = {};
    local_73.pair.x = 7;
    local_73.pair.y = 11;
    local_73.values.inner[0] = static_cast<uint>(13);
    local_74 = 1u;
    uint2 loop_bound = uint2(4294967295u);
    bool loop_init = true;
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        if (!loop_init) {
            uint _e17 = local_74;
            local_74 = _e17 + 1u;
        }
        loop_init = false;
        uint _e13 = local_74;
        if (_e13 >= 2u) {
            break;
        }
        local_73.values.inner[_e13] = uint {};
    }
    local_73.shape = dim3_ {1u, 1u, 1u};
    ReturnBundle_cuda_record_1_ _e25 = local_73;
    return _e25;
}

ReturnPair_cuda_record_0_ record_return_choose(
    bool flag,
    ReturnPair_cuda_record_0_ a,
    ReturnPair_cuda_record_0_ b
) {
    ReturnPair_cuda_record_0_ a_1 = {};
    ReturnPair_cuda_record_0_ b_1 = {};
    ReturnPair_cuda_record_0_ local_75 = {};
    ReturnPair_cuda_record_0_ local_76 = {};
    a_1 = a;
    b_1 = b;
    if (flag) {
        ReturnPair_cuda_record_0_ _e5 = a_1;
        local_76 = _e5;
    } else {
        ReturnPair_cuda_record_0_ _e7 = b_1;
        local_76 = _e7;
    }
    ReturnPair_cuda_record_0_ _e10 = local_76;
    local_75 = _e10;
    ReturnPair_cuda_record_0_ _e12 = local_75;
    return _e12;
}

ReturnBundle_cuda_record_1_ record_return_copy_ReturnBundle(
    ReturnBundle_cuda_record_1_ value
) {
    ReturnBundle_cuda_record_1_ value_1 = {};
    ReturnBundle_cuda_record_1_ local_77 = {};
    value_1 = value;
    ReturnBundle_cuda_record_1_ _e3 = value_1;
    local_77 = _e3;
    ReturnBundle_cuda_record_1_ _e4 = local_77;
    return _e4;
}

struct record_braced_returnInput {
};
kernel void record_braced_return(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_4 const& input [[buffer(0)]]
, device type_5& output [[buffer(1)]]
, constant type_6& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    uint local = {};
    uint counter = {};
    uint local_1 = {};
    ReturnBundle_cuda_record_1_ local_2 = {};
    ReturnPair_cuda_record_0_ selected = {};
    ReturnPair_cuda_record_0_ local_3 = {};
    ReturnBundle_cuda_record_1_ original = {};
    uint local_4 = {};
    ReturnBundle_cuda_record_1_ metadata = {};
    uint local_5 = {};
    bool early = {};
    ReturnBundle_cuda_record_1_ local_6 = {};
    uint local_7 = {};
    uint local_8 = {};
    uint local_9 = {};
    uint local_10 = {};
    uint local_11 = {};
    uint local_12 = {};
    ReturnBundle_cuda_record_1_ local_13 = {};
    uint local_14 = {};
    uint local_15 = {};
    uint local_16 = {};
    uint local_17 = {};
    uint local_18 = {};
    uint local_19 = {};
    uint local_20 = {};
    uint local_21 = {};
    uint local_22 = {};
    uint local_23 = {};
    uint local_24 = {};
    uint local_25 = {};
    uint local_26 = {};
    uint local_27 = {};
    uint local_28 = {};
    uint local_29 = {};
    uint local_30 = {};
    uint local_31 = {};
    uint local_32 = {};
    uint local_33 = {};
    uint local_34 = {};
    uint local_35 = {};
    uint local_36 = {};
    uint local_37 = {};
    uint local_38 = {};
    uint local_39 = {};
    uint local_40 = {};
    uint local_41 = {};
    uint local_42 = {};
    uint local_43 = {};
    bool local_44 = {};
    uint local_45 = {};
    uint local_46 = {};
    uint local_47 = {};
    uint local_48 = {};
    uint local_49 = {};
    uint local_50 = {};
    uint local_51 = {};
    uint local_52 = {};
    uint local_53 = {};
    uint local_54 = {};
    uint local_55 = {};
    uint local_56 = {};
    uint local_57 = {};
    uint local_58 = {};
    uint local_59 = {};
    uint local_60 = {};
    uint local_61 = {};
    uint local_62 = {};
    uint local_63 = {};
    uint local_64 = {};
    uint local_65 = {};
    uint local_66 = {};
    uint local_67 = {};
    uint local_68 = {};
    uint local_69 = {};
    ReturnPair_cuda_record_0_ local_70 = {};
    ReturnPair_cuda_record_0_ local_71 = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    uint base = 1u + (lane * 6u);
    ReturnBundle_cuda_record_1_ _e15 = record_return_empty();
    output[base] = _e15;
    ReturnBundle_cuda_record_1_ _e18 = record_return_partial();
    local = static_cast<uint>(base + 1u);
    uint _e23 = local;
    output[_e23] = _e18;
    counter = 0u;
    early = bool {};
    local_6 = ReturnBundle_cuda_record_1_ {};
    local_7 = uint {};
    local_8 = uint {};
    local_9 = uint {};
    local_10 = uint {};
    local_11 = uint {};
    local_12 = uint {};
    local_13 = ReturnBundle_cuda_record_1_ {};
    local_14 = uint {};
    local_15 = uint {};
    local_16 = uint {};
    local_17 = uint {};
    local_18 = uint {};
    local_19 = uint {};
    local_20 = uint {};
    local_21 = uint {};
    local_22 = uint {};
    local_23 = uint {};
    local_24 = uint {};
    local_25 = uint {};
    local_26 = uint {};
    local_27 = uint {};
    local_28 = uint {};
    local_29 = uint {};
    local_30 = uint {};
    local_31 = uint {};
    local_32 = uint {};
    local_33 = uint {};
    local_34 = uint {};
    local_35 = uint {};
    local_36 = uint {};
    local_37 = uint {};
    local_38 = uint {};
    local_39 = uint {};
    local_40 = uint {};
    local_41 = uint {};
    local_42 = uint {};
    local_43 = uint {};
    local_44 = false;
    uint2 loop_bound_1 = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound_1 == uint2(0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        early = (lane & 1u) != 0u;
        bool _e112 = early;
        if (_e112) {
            uint _e115 = counter;
            local_45 = _e115;
            uint _e117 = local_45;
            local_20 = _e117;
            uint _e119 = local_20;
            counter = _e119 + static_cast<uint>(1);
            uint _e123 = counter;
            local_46 = _e123;
            uint _e125 = local_46;
            local_21 = _e125;
            uint _e127 = local_21;
            local_7 = _e127;
            uint _e129 = local_7;
            local_6.pair.x = static_cast<int>(_e129);
            uint _e133 = counter;
            local_47 = _e133;
            uint _e135 = local_47;
            local_22 = _e135;
            uint _e137 = local_22;
            counter = _e137 + static_cast<uint>(1);
            uint _e141 = counter;
            local_48 = _e141;
            uint _e143 = local_48;
            local_23 = _e143;
            uint _e145 = local_23;
            local_8 = _e145;
            uint _e147 = local_8;
            local_6.pair.y = static_cast<int>(_e147);
            uint _e150 = counter;
            local_49 = _e150;
            uint _e152 = local_49;
            local_24 = _e152;
            uint _e154 = local_24;
            counter = _e154 + static_cast<uint>(1);
            uint _e158 = counter;
            local_50 = _e158;
            uint _e160 = local_50;
            local_25 = _e160;
            uint _e162 = local_25;
            local_9 = _e162;
            uint _e164 = local_9;
            local_6.values.inner[0] = _e164;
            uint _e167 = counter;
            local_51 = _e167;
            uint _e169 = local_51;
            local_26 = _e169;
            uint _e171 = local_26;
            counter = _e171 + static_cast<uint>(1);
            uint _e175 = counter;
            local_52 = _e175;
            uint _e177 = local_52;
            local_27 = _e177;
            uint _e179 = local_27;
            local_10 = _e179;
            uint _e181 = local_10;
            local_6.values.inner[1] = _e181;
            uint _e183 = counter;
            local_53 = _e183;
            uint _e185 = local_53;
            local_28 = _e185;
            uint _e187 = local_28;
            counter = _e187 + static_cast<uint>(1);
            uint _e191 = counter;
            local_54 = _e191;
            uint _e193 = local_54;
            local_29 = _e193;
            uint _e195 = local_29;
            local_11 = _e195;
            uint _e197 = local_11;
            uint _e198 = counter;
            local_55 = _e198;
            uint _e200 = local_55;
            local_30 = _e200;
            uint _e202 = local_30;
            counter = _e202 + static_cast<uint>(1);
            uint _e206 = counter;
            local_56 = _e206;
            uint _e208 = local_56;
            local_31 = _e208;
            uint _e210 = local_31;
            local_12 = _e210;
            uint _e212 = local_12;
            local_6.shape = dim3_ {_e197, _e212, 1u};
            ReturnBundle_cuda_record_1_ _e215 = local_6;
            local_2 = _e215;
            local_44 = true;
            break;
        }
        uint _e218 = counter;
        local_57 = _e218;
        uint _e220 = local_57;
        counter = _e220 + 3u;
        uint _e225 = counter;
        local_58 = _e225;
        uint _e227 = local_58;
        local_32 = _e227;
        uint _e229 = local_32;
        counter = _e229 + static_cast<uint>(1);
        uint _e233 = counter;
        local_59 = _e233;
        uint _e235 = local_59;
        local_33 = _e235;
        uint _e237 = local_33;
        local_14 = _e237;
        uint _e239 = local_14;
        local_13.pair.x = static_cast<int>(_e239);
        uint _e243 = counter;
        local_60 = _e243;
        uint _e245 = local_60;
        local_34 = _e245;
        uint _e247 = local_34;
        counter = _e247 + static_cast<uint>(1);
        uint _e251 = counter;
        local_61 = _e251;
        uint _e253 = local_61;
        local_35 = _e253;
        uint _e255 = local_35;
        local_15 = _e255;
        uint _e257 = local_15;
        local_13.pair.y = static_cast<int>(_e257);
        uint _e260 = counter;
        local_62 = _e260;
        uint _e262 = local_62;
        local_36 = _e262;
        uint _e264 = local_36;
        counter = _e264 + static_cast<uint>(1);
        uint _e268 = counter;
        local_63 = _e268;
        uint _e270 = local_63;
        local_37 = _e270;
        uint _e272 = local_37;
        local_16 = _e272;
        uint _e274 = local_16;
        local_13.values.inner[0] = _e274;
        uint _e277 = counter;
        local_64 = _e277;
        uint _e279 = local_64;
        local_38 = _e279;
        uint _e281 = local_38;
        counter = _e281 + static_cast<uint>(1);
        uint _e285 = counter;
        local_65 = _e285;
        uint _e287 = local_65;
        local_39 = _e287;
        uint _e289 = local_39;
        local_17 = _e289;
        uint _e291 = local_17;
        local_13.values.inner[1] = _e291;
        uint _e293 = counter;
        local_66 = _e293;
        uint _e295 = local_66;
        local_40 = _e295;
        uint _e297 = local_40;
        counter = _e297 + static_cast<uint>(1);
        uint _e301 = counter;
        local_67 = _e301;
        uint _e303 = local_67;
        local_41 = _e303;
        uint _e305 = local_41;
        local_18 = _e305;
        uint _e307 = local_18;
        uint _e308 = counter;
        local_68 = _e308;
        uint _e310 = local_68;
        local_42 = _e310;
        uint _e312 = local_42;
        counter = _e312 + static_cast<uint>(1);
        uint _e316 = counter;
        local_69 = _e316;
        uint _e318 = local_69;
        local_43 = _e318;
        uint _e320 = local_43;
        local_19 = _e320;
        uint _e322 = local_19;
        local_13.shape = dim3_ {_e307, _e322, 1u};
        ReturnBundle_cuda_record_1_ _e325 = local_13;
        local_2 = _e325;
        local_44 = true;
        break;
        break;
    }
    ReturnBundle_cuda_record_1_ _e329 = local_2;
    local_1 = static_cast<uint>(base + 2u);
    uint _e334 = local_1;
    output[_e334] = _e329;
    ReturnPair_cuda_record_0_ _e342 = input[lane];
    local_71 = _e342;
    ReturnPair_cuda_record_0_ _e344 = local_71;
    local_70 = _e344;
    ReturnPair_cuda_record_0_ _e346 = local_70;
    local_3.x = 71;
    local_3.y = 73;
    ReturnPair_cuda_record_0_ _e352 = local_3;
    ReturnPair_cuda_record_0_ _e353 = record_return_choose((lane & 1u) != 0u, _e346, _e352);
    selected = _e353;
    ReturnPair_cuda_record_0_ _e355 = selected;
    original.pair = _e355;
    original.values.inner[0] = 17u;
    original.values.inner[1] = 19u;
    original.shape = dim3_ {23u, 29u, 31u};
    ReturnBundle_cuda_record_1_ _e368 = original;
    ReturnBundle_cuda_record_1_ _e369 = record_return_copy_ReturnBundle(_e368);
    local_4 = static_cast<uint>(base + 4u);
    uint _e374 = local_4;
    output[_e374] = _e369;
    uint _e378 = counter;
    metadata.pair.x = static_cast<int>(_e378);
    metadata.pair.y = 41;
    metadata.values.inner[0] = 43u;
    metadata.values.inner[1] = 47u;
    metadata.shape = dim3_ {53u, 59u, 61u};
    ReturnBundle_cuda_record_1_ _e393 = metadata;
    local_5 = static_cast<uint>(base + 5u);
    uint _e398 = local_5;
    output[_e398] = _e393;
}
