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
    metal::int4 local_29 = {};
    local_29.x = 7;
    local_29.y = int {};
    local_29.z = int {};
    local_29.w = int {};
    metal::int4 _e9 = local_29;
    return _e9;
}

metal::uint2 vector_return_empty(
) {
    metal::uint2 local_30 = {};
    local_30 = metal::uint2 {};
    metal::uint2 _e2 = local_30;
    return _e2;
}

metal::uint4 vector_return_words(
) {
    metal::uint4 local_31 = {};
    local_31.x = 11u;
    local_31.y = 13u;
    local_31.z = 17u;
    local_31.w = 19u;
    metal::uint4 _e9 = local_31;
    return _e9;
}

metal::float2 vector_return_reals(
) {
    metal::float2 local_32 = {};
    local_32.x = static_cast<float>(1);
    local_32.y = static_cast<float>(2);
    metal::float2 _e7 = local_32;
    return _e7;
}

metal::float4 vector_return_real_partial(
) {
    metal::float4 local_33 = {};
    local_33.x = 3.0;
    local_33.y = 4.0;
    local_33.z = float {};
    local_33.w = float {};
    metal::float4 _e9 = local_33;
    return _e9;
}

metal::int2 vector_return_copy_int2_(
    metal::int2 value
) {
    metal::int2 value_1 = {};
    metal::int2 local_34 = {};
    value_1 = value;
    metal::int2 _e3 = value_1;
    local_34 = _e3;
    metal::int2 _e4 = local_34;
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
    metal::int4 partial = {};
    metal::uint2 empty = {};
    metal::uint4 words = {};
    metal::float2 reals = {};
    metal::float4 real_partial = {};
    metal::int2 original = {};
    metal::int2 copied = {};
    bool early = {};
    metal::int2 local_1 = {};
    int local_2 = {};
    int local_3 = {};
    metal::int2 local_4 = {};
    int local_5 = {};
    int local_6 = {};
    uint local_7 = {};
    uint local_8 = {};
    uint local_9 = {};
    uint local_10 = {};
    uint local_11 = {};
    uint local_12 = {};
    uint local_13 = {};
    uint local_14 = {};
    bool local_15 = {};
    metal::int4 local_16 = {};
    int local_17 = {};
    int local_18 = {};
    int local_19 = {};
    int local_20 = {};
    uint local_21 = {};
    uint local_22 = {};
    uint local_23 = {};
    uint local_24 = {};
    uint local_25 = {};
    uint local_26 = {};
    uint local_27 = {};
    uint local_28 = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    uint seed = input[lane];
    counter = 0u;
    early = bool {};
    local_1 = metal::int2 {};
    local_2 = int {};
    local_3 = int {};
    local_4 = metal::int2 {};
    local_5 = int {};
    local_6 = int {};
    local_7 = uint {};
    local_8 = uint {};
    local_9 = uint {};
    local_10 = uint {};
    local_11 = uint {};
    local_12 = uint {};
    local_13 = uint {};
    local_14 = uint {};
    local_15 = false;
    uint2 loop_bound = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        early = (seed & 1u) != 0u;
        bool _e53 = early;
        if (_e53) {
            uint _e54 = counter;
            local_7 = _e54;
            uint _e56 = local_7;
            counter = _e56 + static_cast<uint>(1);
            uint _e60 = counter;
            local_8 = _e60;
            uint _e62 = local_8;
            local_2 = static_cast<int>(_e62);
            int _e65 = local_2;
            local_1.x = _e65;
            uint _e68 = counter;
            local_9 = _e68;
            uint _e70 = local_9;
            counter = _e70 + static_cast<uint>(1);
            uint _e74 = counter;
            local_10 = _e74;
            uint _e76 = local_10;
            local_3 = static_cast<int>(_e76);
            int _e79 = local_3;
            local_1.y = _e79;
            metal::int2 _e81 = local_1;
            local = _e81;
            local_15 = true;
            break;
        }
        uint _e84 = counter;
        counter = _e84 + 3u;
        uint _e87 = counter;
        local_11 = _e87;
        uint _e89 = local_11;
        counter = _e89 + static_cast<uint>(1);
        uint _e93 = counter;
        local_12 = _e93;
        uint _e95 = local_12;
        local_5 = static_cast<int>(_e95);
        int _e98 = local_5;
        local_4.x = _e98;
        uint _e101 = counter;
        local_13 = _e101;
        uint _e103 = local_13;
        counter = _e103 + static_cast<uint>(1);
        uint _e107 = counter;
        local_14 = _e107;
        uint _e109 = local_14;
        local_6 = static_cast<int>(_e109);
        int _e112 = local_6;
        local_4.y = _e112;
        metal::int2 _e114 = local_4;
        local = _e114;
        local_15 = true;
        break;
        break;
    }
    metal::int2 _e118 = local;
    pair = _e118;
    local_16 = metal::int4 {};
    local_17 = int {};
    local_18 = int {};
    local_19 = int {};
    local_20 = int {};
    local_21 = uint {};
    local_22 = uint {};
    local_23 = uint {};
    local_24 = uint {};
    local_25 = uint {};
    local_26 = uint {};
    local_27 = uint {};
    local_28 = uint {};
    uint _e146 = counter;
    local_21 = _e146;
    uint _e148 = local_21;
    counter = _e148 + static_cast<uint>(1);
    uint _e152 = counter;
    local_22 = _e152;
    uint _e154 = local_22;
    local_17 = static_cast<int>(_e154);
    int _e157 = local_17;
    local_16.x = _e157;
    uint _e160 = counter;
    local_23 = _e160;
    uint _e162 = local_23;
    counter = _e162 + static_cast<uint>(1);
    uint _e166 = counter;
    local_24 = _e166;
    uint _e168 = local_24;
    local_18 = static_cast<int>(_e168);
    int _e171 = local_18;
    local_16.y = _e171;
    uint _e173 = counter;
    local_25 = _e173;
    uint _e175 = local_25;
    counter = _e175 + static_cast<uint>(1);
    uint _e179 = counter;
    local_26 = _e179;
    uint _e181 = local_26;
    local_19 = static_cast<int>(_e181);
    int _e184 = local_19;
    local_16.z = _e184;
    uint _e186 = counter;
    local_27 = _e186;
    uint _e188 = local_27;
    counter = _e188 + static_cast<uint>(1);
    uint _e192 = counter;
    local_28 = _e192;
    uint _e194 = local_28;
    local_20 = static_cast<int>(_e194);
    int _e197 = local_20;
    local_16.w = _e197;
    metal::int4 _e199 = local_16;
    four = _e199;
    metal::int4 _e201 = vector_return_partial();
    partial = _e201;
    metal::uint2 _e203 = vector_return_empty();
    empty = _e203;
    metal::uint4 _e205 = vector_return_words();
    words = _e205;
    metal::float2 _e207 = vector_return_reals();
    reals = _e207;
    metal::float4 _e209 = vector_return_real_partial();
    real_partial = _e209;
    original.x = static_cast<int>(seed);
    original.y = static_cast<int>(seed + 1u);
    metal::int2 _e218 = original;
    metal::int2 _e219 = vector_return_copy_int2_(_e218);
    copied = _e219;
    uint base = 4u + (lane * 28u);
    int _e226 = pair.x;
    output[base] = static_cast<uint>(_e226);
    int _e231 = pair.y;
    output[static_cast<uint>(base + 1u)] = static_cast<uint>(_e231);
    int _e238 = four.x;
    output[static_cast<uint>(base + 2u)] = static_cast<uint>(_e238);
    int _e245 = four.y;
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(_e245);
    int _e252 = four.z;
    output[static_cast<uint>(base + 4u)] = static_cast<uint>(_e252);
    int _e259 = four.w;
    output[static_cast<uint>(base + 5u)] = static_cast<uint>(_e259);
    uint _e265 = counter;
    output[static_cast<uint>(base + 6u)] = _e265;
    int _e271 = partial.x;
    output[static_cast<uint>(base + 7u)] = static_cast<uint>(_e271);
    int _e278 = partial.y;
    output[static_cast<uint>(base + 8u)] = static_cast<uint>(_e278);
    int _e285 = partial.z;
    output[static_cast<uint>(base + 9u)] = static_cast<uint>(_e285);
    int _e292 = partial.w;
    output[static_cast<uint>(base + 10u)] = static_cast<uint>(_e292);
    uint _e299 = empty.x;
    output[static_cast<uint>(base + 11u)] = _e299;
    uint _e305 = empty.y;
    output[static_cast<uint>(base + 12u)] = _e305;
    float _e311 = reals.x;
    output[static_cast<uint>(base + 13u)] = naga_f2u32(_e311);
    float _e318 = reals.y;
    output[static_cast<uint>(base + 14u)] = naga_f2u32(_e318);
    float _e325 = real_partial.x;
    output[static_cast<uint>(base + 15u)] = naga_f2u32(_e325);
    float _e332 = real_partial.y;
    output[static_cast<uint>(base + 16u)] = naga_f2u32(_e332);
    float _e339 = real_partial.z;
    output[static_cast<uint>(base + 17u)] = naga_f2u32(_e339);
    float _e346 = real_partial.w;
    output[static_cast<uint>(base + 18u)] = naga_f2u32(_e346);
    uint _e353 = words.x;
    output[static_cast<uint>(base + 19u)] = _e353;
    uint _e359 = words.y;
    output[static_cast<uint>(base + 20u)] = _e359;
    uint _e365 = words.z;
    output[static_cast<uint>(base + 21u)] = _e365;
    uint _e371 = words.w;
    output[static_cast<uint>(base + 22u)] = _e371;
    int _e377 = copied.x;
    output[static_cast<uint>(base + 23u)] = static_cast<uint>(_e377);
    int _e384 = copied.y;
    output[static_cast<uint>(base + 24u)] = static_cast<uint>(_e384);
}
