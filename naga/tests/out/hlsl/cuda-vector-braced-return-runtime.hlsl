struct type_11 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_11 count; }

int ZeroValueint() {
    return (int)0;
}

int4 vector_return_partial()
{
    int4 local_63 = (int4)0;

    local_63.x = int(7);
    local_63.y = ZeroValueint();
    local_63.z = ZeroValueint();
    local_63.w = ZeroValueint();
    int4 _e9 = local_63;
    return _e9;
}

uint2 ZeroValueuint2() {
    return (uint2)0;
}

uint2 vector_return_empty()
{
    uint2 local_64 = (uint2)0;

    local_64 = ZeroValueuint2();
    uint2 _e2 = local_64;
    return _e2;
}

uint4 vector_return_words()
{
    uint4 local_65 = (uint4)0;

    local_65.x = 11u;
    local_65.y = 13u;
    local_65.z = 17u;
    local_65.w = 19u;
    uint4 _e9 = local_65;
    return _e9;
}

float2 vector_return_reals()
{
    float2 local_66 = (float2)0;

    local_66.x = float(int(1));
    local_66.y = float(int(2));
    float2 _e7 = local_66;
    return _e7;
}

float ZeroValuefloat() {
    return (float)0;
}

float4 vector_return_real_partial()
{
    float4 local_67 = (float4)0;

    local_67.x = 3.0;
    local_67.y = 4.0;
    local_67.z = ZeroValuefloat();
    local_67.w = ZeroValuefloat();
    float4 _e9 = local_67;
    return _e9;
}

int2 vector_return_copy_int2_(int2 value)
{
    int2 value_1 = (int2)0;
    int2 local_68 = (int2)0;

    value_1 = value;
    int2 _e3 = value_1;
    local_68 = _e3;
    int2 _e4 = local_68;
    return _e4;
}

bool ZeroValuebool() {
    return (bool)0;
}

int2 ZeroValueint2() {
    return (int2)0;
}

uint ZeroValueuint() {
    return (uint)0;
}

int4 ZeroValueint4() {
    return (int4)0;
}

uint naga_f2u32(float value) {
    return uint(clamp(value, 0.0, 4294967000.0));
}

[numthreads(4, 1, 1)]
void vector_braced_return(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint counter = (uint)0;
    int2 pair = (int2)0;
    int2 local = (int2)0;
    int4 four = (int4)0;
    int4 local_1 = (int4)0;
    int4 partial = (int4)0;
    uint2 empty = (uint2)0;
    uint4 words = (uint4)0;
    float2 reals = (float2)0;
    float4 real_partial = (float4)0;
    int2 original = (int2)0;
    int2 copied = (int2)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    uint local_5 = (uint)0;
    uint local_6 = (uint)0;
    uint local_7 = (uint)0;
    uint local_8 = (uint)0;
    uint local_9 = (uint)0;
    uint local_10 = (uint)0;
    uint local_11 = (uint)0;
    uint local_12 = (uint)0;
    uint local_13 = (uint)0;
    uint local_14 = (uint)0;
    uint local_15 = (uint)0;
    uint local_16 = (uint)0;
    uint local_17 = (uint)0;
    uint local_18 = (uint)0;
    uint local_19 = (uint)0;
    uint local_20 = (uint)0;
    uint local_21 = (uint)0;
    uint local_22 = (uint)0;
    uint local_23 = (uint)0;
    uint local_24 = (uint)0;
    uint local_25 = (uint)0;
    bool early = (bool)0;
    int2 local_26 = (int2)0;
    int local_27 = (int)0;
    int local_28 = (int)0;
    int2 local_29 = (int2)0;
    int local_30 = (int)0;
    int local_31 = (int)0;
    uint local_32 = (uint)0;
    uint local_33 = (uint)0;
    uint local_34 = (uint)0;
    uint local_35 = (uint)0;
    uint local_36 = (uint)0;
    uint local_37 = (uint)0;
    uint local_38 = (uint)0;
    uint local_39 = (uint)0;
    bool local_40 = (bool)0;
    uint local_41 = (uint)0;
    uint local_42 = (uint)0;
    uint local_43 = (uint)0;
    uint local_44 = (uint)0;
    uint local_45 = (uint)0;
    uint local_46 = (uint)0;
    uint local_47 = (uint)0;
    uint local_48 = (uint)0;
    uint local_49 = (uint)0;
    int4 local_50 = (int4)0;
    int local_51 = (int)0;
    int local_52 = (int)0;
    int local_53 = (int)0;
    int local_54 = (int)0;
    uint local_55 = (uint)0;
    uint local_56 = (uint)0;
    uint local_57 = (uint)0;
    uint local_58 = (uint)0;
    uint local_59 = (uint)0;
    uint local_60 = (uint)0;
    uint local_61 = (uint)0;
    uint local_62 = (uint)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint seed = asuint(input.Load(lane*4));
    counter = 0u;
    early = ZeroValuebool();
    local_26 = ZeroValueint2();
    local_27 = ZeroValueint();
    local_28 = ZeroValueint();
    local_29 = ZeroValueint2();
    local_30 = ZeroValueint();
    local_31 = ZeroValueint();
    local_32 = ZeroValueuint();
    local_33 = ZeroValueuint();
    local_34 = ZeroValueuint();
    local_35 = ZeroValueuint();
    local_36 = ZeroValueuint();
    local_37 = ZeroValueuint();
    local_38 = ZeroValueuint();
    local_39 = ZeroValueuint();
    local_40 = false;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        early = ((seed & 1u) != 0u);
        bool _e53 = early;
        if (_e53) {
            uint _e54 = counter;
            local_41 = _e54;
            uint _e56 = local_41;
            local_32 = _e56;
            uint _e58 = local_32;
            counter = (_e58 + uint(int(1)));
            uint _e62 = counter;
            local_42 = _e62;
            uint _e64 = local_42;
            local_33 = _e64;
            uint _e66 = local_33;
            local_27 = int(_e66);
            int _e69 = local_27;
            local_26.x = _e69;
            uint _e72 = counter;
            local_43 = _e72;
            uint _e74 = local_43;
            local_34 = _e74;
            uint _e76 = local_34;
            counter = (_e76 + uint(int(1)));
            uint _e80 = counter;
            local_44 = _e80;
            uint _e82 = local_44;
            local_35 = _e82;
            uint _e84 = local_35;
            local_28 = int(_e84);
            int _e87 = local_28;
            local_26.y = _e87;
            int2 _e89 = local_26;
            local = _e89;
            local_40 = true;
            break;
        }
        uint _e92 = counter;
        local_45 = _e92;
        uint _e94 = local_45;
        counter = (_e94 + 3u);
        uint _e97 = counter;
        local_46 = _e97;
        uint _e99 = local_46;
        local_36 = _e99;
        uint _e101 = local_36;
        counter = (_e101 + uint(int(1)));
        uint _e105 = counter;
        local_47 = _e105;
        uint _e107 = local_47;
        local_37 = _e107;
        uint _e109 = local_37;
        local_30 = int(_e109);
        int _e112 = local_30;
        local_29.x = _e112;
        uint _e115 = counter;
        local_48 = _e115;
        uint _e117 = local_48;
        local_38 = _e117;
        uint _e119 = local_38;
        counter = (_e119 + uint(int(1)));
        uint _e123 = counter;
        local_49 = _e123;
        uint _e125 = local_49;
        local_39 = _e125;
        uint _e127 = local_39;
        local_31 = int(_e127);
        int _e130 = local_31;
        local_29.y = _e130;
        int2 _e132 = local_29;
        local = _e132;
        local_40 = true;
        break;
        break;
    }
    int2 _e136 = local;
    pair = _e136;
    local_50 = ZeroValueint4();
    local_51 = ZeroValueint();
    local_52 = ZeroValueint();
    local_53 = ZeroValueint();
    local_54 = ZeroValueint();
    local_55 = ZeroValueuint();
    local_56 = ZeroValueuint();
    local_57 = ZeroValueuint();
    local_58 = ZeroValueuint();
    local_59 = ZeroValueuint();
    local_60 = ZeroValueuint();
    local_61 = ZeroValueuint();
    local_62 = ZeroValueuint();
    uint _e164 = counter;
    local_55 = _e164;
    uint _e166 = local_55;
    counter = (_e166 + uint(int(1)));
    uint _e170 = counter;
    local_56 = _e170;
    uint _e172 = local_56;
    local_51 = int(_e172);
    int _e175 = local_51;
    local_50.x = _e175;
    uint _e178 = counter;
    local_57 = _e178;
    uint _e180 = local_57;
    counter = (_e180 + uint(int(1)));
    uint _e184 = counter;
    local_58 = _e184;
    uint _e186 = local_58;
    local_52 = int(_e186);
    int _e189 = local_52;
    local_50.y = _e189;
    uint _e191 = counter;
    local_59 = _e191;
    uint _e193 = local_59;
    counter = (_e193 + uint(int(1)));
    uint _e197 = counter;
    local_60 = _e197;
    uint _e199 = local_60;
    local_53 = int(_e199);
    int _e202 = local_53;
    local_50.z = _e202;
    uint _e204 = counter;
    local_61 = _e204;
    uint _e206 = local_61;
    counter = (_e206 + uint(int(1)));
    uint _e210 = counter;
    local_62 = _e210;
    uint _e212 = local_62;
    local_54 = int(_e212);
    int _e215 = local_54;
    local_50.w = _e215;
    int4 _e217 = local_50;
    local_1 = _e217;
    int4 _e219 = local_1;
    four = _e219;
    const int4 _e221 = vector_return_partial();
    partial = _e221;
    const uint2 _e223 = vector_return_empty();
    empty = _e223;
    const uint4 _e225 = vector_return_words();
    words = _e225;
    const float2 _e227 = vector_return_reals();
    reals = _e227;
    const float4 _e229 = vector_return_real_partial();
    real_partial = _e229;
    original.x = int(seed);
    original.y = int((seed + 1u));
    int2 _e238 = original;
    const int2 _e239 = vector_return_copy_int2_(_e238);
    copied = _e239;
    uint base = (4u + (lane * 28u));
    int _e246 = pair.x;
    output.Store(base*4, asuint(uint(_e246)));
    int _e251 = pair.y;
    local_2 = uint((base + 1u));
    uint _e257 = local_2;
    output.Store(_e257*4, asuint(uint(_e251)));
    int _e260 = four.x;
    local_3 = uint((base + 2u));
    uint _e266 = local_3;
    output.Store(_e266*4, asuint(uint(_e260)));
    int _e269 = four.y;
    local_4 = uint((base + 3u));
    uint _e275 = local_4;
    output.Store(_e275*4, asuint(uint(_e269)));
    int _e278 = four.z;
    local_5 = uint((base + 4u));
    uint _e284 = local_5;
    output.Store(_e284*4, asuint(uint(_e278)));
    int _e287 = four.w;
    local_6 = uint((base + 5u));
    uint _e293 = local_6;
    output.Store(_e293*4, asuint(uint(_e287)));
    uint _e295 = counter;
    local_7 = uint((base + 6u));
    uint _e300 = local_7;
    output.Store(_e300*4, asuint(_e295));
    int _e303 = partial.x;
    local_8 = uint((base + 7u));
    uint _e309 = local_8;
    output.Store(_e309*4, asuint(uint(_e303)));
    int _e312 = partial.y;
    local_9 = uint((base + 8u));
    uint _e318 = local_9;
    output.Store(_e318*4, asuint(uint(_e312)));
    int _e321 = partial.z;
    local_10 = uint((base + 9u));
    uint _e327 = local_10;
    output.Store(_e327*4, asuint(uint(_e321)));
    int _e330 = partial.w;
    local_11 = uint((base + 10u));
    uint _e336 = local_11;
    output.Store(_e336*4, asuint(uint(_e330)));
    uint _e339 = empty.x;
    local_12 = uint((base + 11u));
    uint _e344 = local_12;
    output.Store(_e344*4, asuint(_e339));
    uint _e347 = empty.y;
    local_13 = uint((base + 12u));
    uint _e352 = local_13;
    output.Store(_e352*4, asuint(_e347));
    float _e355 = reals.x;
    local_14 = uint((base + 13u));
    uint _e361 = local_14;
    output.Store(_e361*4, asuint(naga_f2u32(_e355)));
    float _e364 = reals.y;
    local_15 = uint((base + 14u));
    uint _e370 = local_15;
    output.Store(_e370*4, asuint(naga_f2u32(_e364)));
    float _e373 = real_partial.x;
    local_16 = uint((base + 15u));
    uint _e379 = local_16;
    output.Store(_e379*4, asuint(naga_f2u32(_e373)));
    float _e382 = real_partial.y;
    local_17 = uint((base + 16u));
    uint _e388 = local_17;
    output.Store(_e388*4, asuint(naga_f2u32(_e382)));
    float _e391 = real_partial.z;
    local_18 = uint((base + 17u));
    uint _e397 = local_18;
    output.Store(_e397*4, asuint(naga_f2u32(_e391)));
    float _e400 = real_partial.w;
    local_19 = uint((base + 18u));
    uint _e406 = local_19;
    output.Store(_e406*4, asuint(naga_f2u32(_e400)));
    uint _e409 = words.x;
    local_20 = uint((base + 19u));
    uint _e414 = local_20;
    output.Store(_e414*4, asuint(_e409));
    uint _e417 = words.y;
    local_21 = uint((base + 20u));
    uint _e422 = local_21;
    output.Store(_e422*4, asuint(_e417));
    uint _e425 = words.z;
    local_22 = uint((base + 21u));
    uint _e430 = local_22;
    output.Store(_e430*4, asuint(_e425));
    uint _e433 = words.w;
    local_23 = uint((base + 22u));
    uint _e438 = local_23;
    output.Store(_e438*4, asuint(_e433));
    int _e441 = copied.x;
    local_24 = uint((base + 23u));
    uint _e447 = local_24;
    output.Store(_e447*4, asuint(uint(_e441)));
    int _e450 = copied.y;
    local_25 = uint((base + 24u));
    uint _e456 = local_25;
    output.Store(_e456*4, asuint(uint(_e450)));
}
