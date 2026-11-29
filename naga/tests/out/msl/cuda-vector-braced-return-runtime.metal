// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_10[1];
struct type_11 {
    uint value;
    char _pad1[12];
};

metal::int4 vector_return_partial(
) {
    metal::int4 local_63 = {};
    local_63.x = 7;
    local_63.y = int {};
    local_63.z = int {};
    local_63.w = int {};
    metal::int4 _e9 = local_63;
    return _e9;
}

metal::uint2 vector_return_empty(
) {
    metal::uint2 local_64 = {};
    local_64 = metal::uint2 {};
    metal::uint2 _e2 = local_64;
    return _e2;
}

metal::uint4 vector_return_words(
) {
    metal::uint4 local_65 = {};
    local_65.x = 11u;
    local_65.y = 13u;
    local_65.z = 17u;
    local_65.w = 19u;
    metal::uint4 _e9 = local_65;
    return _e9;
}

metal::float2 vector_return_reals(
) {
    metal::float2 local_66 = {};
    local_66.x = static_cast<float>(1);
    local_66.y = static_cast<float>(2);
    metal::float2 _e7 = local_66;
    return _e7;
}

metal::float4 vector_return_real_partial(
) {
    metal::float4 local_67 = {};
    local_67.x = 3.0;
    local_67.y = 4.0;
    local_67.z = float {};
    local_67.w = float {};
    metal::float4 _e9 = local_67;
    return _e9;
}

metal::int2 vector_return_copy_int2_(
    metal::int2 value
) {
    metal::int2 value_1 = {};
    metal::int2 local_68 = {};
    value_1 = value;
    metal::int2 _e3 = value_1;
    local_68 = _e3;
    metal::int2 _e4 = local_68;
    return _e4;
}
uint naga_f2u32(float value) {
    return static_cast<uint>(metal::clamp(value, 0.0, 4294967000.0));
}


struct vector_braced_returnInput {
};
kernel void vector_braced_return(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_10 const& input [[buffer(0)]]
, device type_10& output [[buffer(1)]]
, constant type_11& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    uint counter = {};
    metal::int2 pair = {};
    metal::int2 local = {};
    metal::int4 four = {};
    metal::int4 local_1 = {};
    metal::int4 partial = {};
    metal::uint2 empty = {};
    metal::uint4 words = {};
    metal::float2 reals = {};
    metal::float4 real_partial = {};
    metal::int2 original = {};
    metal::int2 copied = {};
    uint local_2 = {};
    uint local_3 = {};
    uint local_4 = {};
    uint local_5 = {};
    uint local_6 = {};
    uint local_7 = {};
    uint local_8 = {};
    uint local_9 = {};
    uint local_10 = {};
    uint local_11 = {};
    uint local_12 = {};
    uint local_13 = {};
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
    bool early = {};
    metal::int2 local_26 = {};
    int local_27 = {};
    int local_28 = {};
    metal::int2 local_29 = {};
    int local_30 = {};
    int local_31 = {};
    uint local_32 = {};
    uint local_33 = {};
    uint local_34 = {};
    uint local_35 = {};
    uint local_36 = {};
    uint local_37 = {};
    uint local_38 = {};
    uint local_39 = {};
    bool local_40 = {};
    uint local_41 = {};
    uint local_42 = {};
    uint local_43 = {};
    uint local_44 = {};
    uint local_45 = {};
    uint local_46 = {};
    uint local_47 = {};
    uint local_48 = {};
    uint local_49 = {};
    metal::int4 local_50 = {};
    int local_51 = {};
    int local_52 = {};
    int local_53 = {};
    int local_54 = {};
    uint local_55 = {};
    uint local_56 = {};
    uint local_57 = {};
    uint local_58 = {};
    uint local_59 = {};
    uint local_60 = {};
    uint local_61 = {};
    uint local_62 = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    uint seed = input[lane];
    counter = 0u;
    early = bool {};
    local_26 = metal::int2 {};
    local_27 = int {};
    local_28 = int {};
    local_29 = metal::int2 {};
    local_30 = int {};
    local_31 = int {};
    local_32 = uint {};
    local_33 = uint {};
    local_34 = uint {};
    local_35 = uint {};
    local_36 = uint {};
    local_37 = uint {};
    local_38 = uint {};
    local_39 = uint {};
    local_40 = false;
    uint2 loop_bound = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        early = (seed & 1u) != 0u;
        bool _e53 = early;
        if (_e53) {
            uint _e54 = counter;
            local_41 = _e54;
            uint _e56 = local_41;
            local_32 = _e56;
            uint _e58 = local_32;
            counter = _e58 + static_cast<uint>(1);
            uint _e62 = counter;
            local_42 = _e62;
            uint _e64 = local_42;
            local_33 = _e64;
            uint _e66 = local_33;
            local_27 = static_cast<int>(_e66);
            int _e69 = local_27;
            local_26.x = _e69;
            uint _e72 = counter;
            local_43 = _e72;
            uint _e74 = local_43;
            local_34 = _e74;
            uint _e76 = local_34;
            counter = _e76 + static_cast<uint>(1);
            uint _e80 = counter;
            local_44 = _e80;
            uint _e82 = local_44;
            local_35 = _e82;
            uint _e84 = local_35;
            local_28 = static_cast<int>(_e84);
            int _e87 = local_28;
            local_26.y = _e87;
            metal::int2 _e89 = local_26;
            local = _e89;
            local_40 = true;
            break;
        }
        uint _e92 = counter;
        local_45 = _e92;
        uint _e94 = local_45;
        counter = _e94 + 3u;
        uint _e97 = counter;
        local_46 = _e97;
        uint _e99 = local_46;
        local_36 = _e99;
        uint _e101 = local_36;
        counter = _e101 + static_cast<uint>(1);
        uint _e105 = counter;
        local_47 = _e105;
        uint _e107 = local_47;
        local_37 = _e107;
        uint _e109 = local_37;
        local_30 = static_cast<int>(_e109);
        int _e112 = local_30;
        local_29.x = _e112;
        uint _e115 = counter;
        local_48 = _e115;
        uint _e117 = local_48;
        local_38 = _e117;
        uint _e119 = local_38;
        counter = _e119 + static_cast<uint>(1);
        uint _e123 = counter;
        local_49 = _e123;
        uint _e125 = local_49;
        local_39 = _e125;
        uint _e127 = local_39;
        local_31 = static_cast<int>(_e127);
        int _e130 = local_31;
        local_29.y = _e130;
        metal::int2 _e132 = local_29;
        local = _e132;
        local_40 = true;
        break;
        break;
    }
    metal::int2 _e136 = local;
    pair = _e136;
    local_50 = metal::int4 {};
    local_51 = int {};
    local_52 = int {};
    local_53 = int {};
    local_54 = int {};
    local_55 = uint {};
    local_56 = uint {};
    local_57 = uint {};
    local_58 = uint {};
    local_59 = uint {};
    local_60 = uint {};
    local_61 = uint {};
    local_62 = uint {};
    uint _e164 = counter;
    local_55 = _e164;
    uint _e166 = local_55;
    counter = _e166 + static_cast<uint>(1);
    uint _e170 = counter;
    local_56 = _e170;
    uint _e172 = local_56;
    local_51 = static_cast<int>(_e172);
    int _e175 = local_51;
    local_50.x = _e175;
    uint _e178 = counter;
    local_57 = _e178;
    uint _e180 = local_57;
    counter = _e180 + static_cast<uint>(1);
    uint _e184 = counter;
    local_58 = _e184;
    uint _e186 = local_58;
    local_52 = static_cast<int>(_e186);
    int _e189 = local_52;
    local_50.y = _e189;
    uint _e191 = counter;
    local_59 = _e191;
    uint _e193 = local_59;
    counter = _e193 + static_cast<uint>(1);
    uint _e197 = counter;
    local_60 = _e197;
    uint _e199 = local_60;
    local_53 = static_cast<int>(_e199);
    int _e202 = local_53;
    local_50.z = _e202;
    uint _e204 = counter;
    local_61 = _e204;
    uint _e206 = local_61;
    counter = _e206 + static_cast<uint>(1);
    uint _e210 = counter;
    local_62 = _e210;
    uint _e212 = local_62;
    local_54 = static_cast<int>(_e212);
    int _e215 = local_54;
    local_50.w = _e215;
    metal::int4 _e217 = local_50;
    local_1 = _e217;
    metal::int4 _e219 = local_1;
    four = _e219;
    metal::int4 _e221 = vector_return_partial();
    partial = _e221;
    metal::uint2 _e223 = vector_return_empty();
    empty = _e223;
    metal::uint4 _e225 = vector_return_words();
    words = _e225;
    metal::float2 _e227 = vector_return_reals();
    reals = _e227;
    metal::float4 _e229 = vector_return_real_partial();
    real_partial = _e229;
    original.x = static_cast<int>(seed);
    original.y = static_cast<int>(seed + 1u);
    metal::int2 _e238 = original;
    metal::int2 _e239 = vector_return_copy_int2_(_e238);
    copied = _e239;
    uint base = 4u + (lane * 28u);
    int _e246 = pair.x;
    output[base] = static_cast<uint>(_e246);
    int _e251 = pair.y;
    local_2 = static_cast<uint>(base + 1u);
    uint _e257 = local_2;
    output[_e257] = static_cast<uint>(_e251);
    int _e260 = four.x;
    local_3 = static_cast<uint>(base + 2u);
    uint _e266 = local_3;
    output[_e266] = static_cast<uint>(_e260);
    int _e269 = four.y;
    local_4 = static_cast<uint>(base + 3u);
    uint _e275 = local_4;
    output[_e275] = static_cast<uint>(_e269);
    int _e278 = four.z;
    local_5 = static_cast<uint>(base + 4u);
    uint _e284 = local_5;
    output[_e284] = static_cast<uint>(_e278);
    int _e287 = four.w;
    local_6 = static_cast<uint>(base + 5u);
    uint _e293 = local_6;
    output[_e293] = static_cast<uint>(_e287);
    uint _e295 = counter;
    local_7 = static_cast<uint>(base + 6u);
    uint _e300 = local_7;
    output[_e300] = _e295;
    int _e303 = partial.x;
    local_8 = static_cast<uint>(base + 7u);
    uint _e309 = local_8;
    output[_e309] = static_cast<uint>(_e303);
    int _e312 = partial.y;
    local_9 = static_cast<uint>(base + 8u);
    uint _e318 = local_9;
    output[_e318] = static_cast<uint>(_e312);
    int _e321 = partial.z;
    local_10 = static_cast<uint>(base + 9u);
    uint _e327 = local_10;
    output[_e327] = static_cast<uint>(_e321);
    int _e330 = partial.w;
    local_11 = static_cast<uint>(base + 10u);
    uint _e336 = local_11;
    output[_e336] = static_cast<uint>(_e330);
    uint _e339 = empty.x;
    local_12 = static_cast<uint>(base + 11u);
    uint _e344 = local_12;
    output[_e344] = _e339;
    uint _e347 = empty.y;
    local_13 = static_cast<uint>(base + 12u);
    uint _e352 = local_13;
    output[_e352] = _e347;
    float _e355 = reals.x;
    local_14 = static_cast<uint>(base + 13u);
    uint _e361 = local_14;
    output[_e361] = naga_f2u32(_e355);
    float _e364 = reals.y;
    local_15 = static_cast<uint>(base + 14u);
    uint _e370 = local_15;
    output[_e370] = naga_f2u32(_e364);
    float _e373 = real_partial.x;
    local_16 = static_cast<uint>(base + 15u);
    uint _e379 = local_16;
    output[_e379] = naga_f2u32(_e373);
    float _e382 = real_partial.y;
    local_17 = static_cast<uint>(base + 16u);
    uint _e388 = local_17;
    output[_e388] = naga_f2u32(_e382);
    float _e391 = real_partial.z;
    local_18 = static_cast<uint>(base + 17u);
    uint _e397 = local_18;
    output[_e397] = naga_f2u32(_e391);
    float _e400 = real_partial.w;
    local_19 = static_cast<uint>(base + 18u);
    uint _e406 = local_19;
    output[_e406] = naga_f2u32(_e400);
    uint _e409 = words.x;
    local_20 = static_cast<uint>(base + 19u);
    uint _e414 = local_20;
    output[_e414] = _e409;
    uint _e417 = words.y;
    local_21 = static_cast<uint>(base + 20u);
    uint _e422 = local_21;
    output[_e422] = _e417;
    uint _e425 = words.z;
    local_22 = static_cast<uint>(base + 21u);
    uint _e430 = local_22;
    output[_e430] = _e425;
    uint _e433 = words.w;
    local_23 = static_cast<uint>(base + 22u);
    uint _e438 = local_23;
    output[_e438] = _e433;
    int _e441 = copied.x;
    local_24 = static_cast<uint>(base + 23u);
    uint _e447 = local_24;
    output[_e447] = static_cast<uint>(_e441);
    int _e450 = copied.y;
    local_25 = static_cast<uint>(base + 24u);
    uint _e456 = local_25;
    output[_e456] = static_cast<uint>(_e450);
}
