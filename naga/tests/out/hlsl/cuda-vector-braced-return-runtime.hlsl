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
    int4 local_29 = (int4)0;

    local_29.x = int(7);
    local_29.y = ZeroValueint();
    local_29.z = ZeroValueint();
    local_29.w = ZeroValueint();
    int4 _e9 = local_29;
    return _e9;
}

uint2 ZeroValueuint2() {
    return (uint2)0;
}

uint2 vector_return_empty()
{
    uint2 local_30 = (uint2)0;

    local_30 = ZeroValueuint2();
    uint2 _e2 = local_30;
    return _e2;
}

uint4 vector_return_words()
{
    uint4 local_31 = (uint4)0;

    local_31.x = 11u;
    local_31.y = 13u;
    local_31.z = 17u;
    local_31.w = 19u;
    uint4 _e9 = local_31;
    return _e9;
}

float2 vector_return_reals()
{
    float2 local_32 = (float2)0;

    local_32.x = float(int(1));
    local_32.y = float(int(2));
    float2 _e7 = local_32;
    return _e7;
}

float ZeroValuefloat() {
    return (float)0;
}

float4 vector_return_real_partial()
{
    float4 local_33 = (float4)0;

    local_33.x = 3.0;
    local_33.y = 4.0;
    local_33.z = ZeroValuefloat();
    local_33.w = ZeroValuefloat();
    float4 _e9 = local_33;
    return _e9;
}

int2 vector_return_copy_int2_(int2 value)
{
    int2 value_1 = (int2)0;
    int2 local_34 = (int2)0;

    value_1 = value;
    int2 _e3 = value_1;
    local_34 = _e3;
    int2 _e4 = local_34;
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
    int4 partial = (int4)0;
    uint2 empty = (uint2)0;
    uint4 words = (uint4)0;
    float2 reals = (float2)0;
    float4 real_partial = (float4)0;
    int2 original = (int2)0;
    int2 copied = (int2)0;
    bool early = (bool)0;
    int2 local_1 = (int2)0;
    int local_2 = (int)0;
    int local_3 = (int)0;
    int2 local_4 = (int2)0;
    int local_5 = (int)0;
    int local_6 = (int)0;
    uint local_7 = (uint)0;
    uint local_8 = (uint)0;
    uint local_9 = (uint)0;
    uint local_10 = (uint)0;
    uint local_11 = (uint)0;
    uint local_12 = (uint)0;
    uint local_13 = (uint)0;
    uint local_14 = (uint)0;
    bool local_15 = (bool)0;
    int4 local_16 = (int4)0;
    int local_17 = (int)0;
    int local_18 = (int)0;
    int local_19 = (int)0;
    int local_20 = (int)0;
    uint local_21 = (uint)0;
    uint local_22 = (uint)0;
    uint local_23 = (uint)0;
    uint local_24 = (uint)0;
    uint local_25 = (uint)0;
    uint local_26 = (uint)0;
    uint local_27 = (uint)0;
    uint local_28 = (uint)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint seed = asuint(input.Load(lane*4));
    counter = 0u;
    early = ZeroValuebool();
    local_1 = ZeroValueint2();
    local_2 = ZeroValueint();
    local_3 = ZeroValueint();
    local_4 = ZeroValueint2();
    local_5 = ZeroValueint();
    local_6 = ZeroValueint();
    local_7 = ZeroValueuint();
    local_8 = ZeroValueuint();
    local_9 = ZeroValueuint();
    local_10 = ZeroValueuint();
    local_11 = ZeroValueuint();
    local_12 = ZeroValueuint();
    local_13 = ZeroValueuint();
    local_14 = ZeroValueuint();
    local_15 = false;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        early = ((seed & 1u) != 0u);
        bool _e53 = early;
        if (_e53) {
            uint _e54 = counter;
            local_7 = _e54;
            uint _e56 = local_7;
            counter = (_e56 + uint(int(1)));
            uint _e60 = counter;
            local_8 = _e60;
            uint _e62 = local_8;
            local_2 = int(_e62);
            int _e65 = local_2;
            local_1.x = _e65;
            uint _e68 = counter;
            local_9 = _e68;
            uint _e70 = local_9;
            counter = (_e70 + uint(int(1)));
            uint _e74 = counter;
            local_10 = _e74;
            uint _e76 = local_10;
            local_3 = int(_e76);
            int _e79 = local_3;
            local_1.y = _e79;
            int2 _e81 = local_1;
            local = _e81;
            local_15 = true;
            break;
        }
        uint _e84 = counter;
        counter = (_e84 + 3u);
        uint _e87 = counter;
        local_11 = _e87;
        uint _e89 = local_11;
        counter = (_e89 + uint(int(1)));
        uint _e93 = counter;
        local_12 = _e93;
        uint _e95 = local_12;
        local_5 = int(_e95);
        int _e98 = local_5;
        local_4.x = _e98;
        uint _e101 = counter;
        local_13 = _e101;
        uint _e103 = local_13;
        counter = (_e103 + uint(int(1)));
        uint _e107 = counter;
        local_14 = _e107;
        uint _e109 = local_14;
        local_6 = int(_e109);
        int _e112 = local_6;
        local_4.y = _e112;
        int2 _e114 = local_4;
        local = _e114;
        local_15 = true;
        break;
        break;
    }
    int2 _e118 = local;
    pair = _e118;
    local_16 = ZeroValueint4();
    local_17 = ZeroValueint();
    local_18 = ZeroValueint();
    local_19 = ZeroValueint();
    local_20 = ZeroValueint();
    local_21 = ZeroValueuint();
    local_22 = ZeroValueuint();
    local_23 = ZeroValueuint();
    local_24 = ZeroValueuint();
    local_25 = ZeroValueuint();
    local_26 = ZeroValueuint();
    local_27 = ZeroValueuint();
    local_28 = ZeroValueuint();
    uint _e146 = counter;
    local_21 = _e146;
    uint _e148 = local_21;
    counter = (_e148 + uint(int(1)));
    uint _e152 = counter;
    local_22 = _e152;
    uint _e154 = local_22;
    local_17 = int(_e154);
    int _e157 = local_17;
    local_16.x = _e157;
    uint _e160 = counter;
    local_23 = _e160;
    uint _e162 = local_23;
    counter = (_e162 + uint(int(1)));
    uint _e166 = counter;
    local_24 = _e166;
    uint _e168 = local_24;
    local_18 = int(_e168);
    int _e171 = local_18;
    local_16.y = _e171;
    uint _e173 = counter;
    local_25 = _e173;
    uint _e175 = local_25;
    counter = (_e175 + uint(int(1)));
    uint _e179 = counter;
    local_26 = _e179;
    uint _e181 = local_26;
    local_19 = int(_e181);
    int _e184 = local_19;
    local_16.z = _e184;
    uint _e186 = counter;
    local_27 = _e186;
    uint _e188 = local_27;
    counter = (_e188 + uint(int(1)));
    uint _e192 = counter;
    local_28 = _e192;
    uint _e194 = local_28;
    local_20 = int(_e194);
    int _e197 = local_20;
    local_16.w = _e197;
    int4 _e199 = local_16;
    four = _e199;
    const int4 _e201 = vector_return_partial();
    partial = _e201;
    const uint2 _e203 = vector_return_empty();
    empty = _e203;
    const uint4 _e205 = vector_return_words();
    words = _e205;
    const float2 _e207 = vector_return_reals();
    reals = _e207;
    const float4 _e209 = vector_return_real_partial();
    real_partial = _e209;
    original.x = int(seed);
    original.y = int((seed + 1u));
    int2 _e218 = original;
    const int2 _e219 = vector_return_copy_int2_(_e218);
    copied = _e219;
    uint base = (4u + (lane * 28u));
    int _e226 = pair.x;
    output.Store(base*4, asuint(uint(_e226)));
    int _e231 = pair.y;
    output.Store(uint((base + 1u))*4, asuint(uint(_e231)));
    int _e238 = four.x;
    output.Store(uint((base + 2u))*4, asuint(uint(_e238)));
    int _e245 = four.y;
    output.Store(uint((base + 3u))*4, asuint(uint(_e245)));
    int _e252 = four.z;
    output.Store(uint((base + 4u))*4, asuint(uint(_e252)));
    int _e259 = four.w;
    output.Store(uint((base + 5u))*4, asuint(uint(_e259)));
    uint _e265 = counter;
    output.Store(uint((base + 6u))*4, asuint(_e265));
    int _e271 = partial.x;
    output.Store(uint((base + 7u))*4, asuint(uint(_e271)));
    int _e278 = partial.y;
    output.Store(uint((base + 8u))*4, asuint(uint(_e278)));
    int _e285 = partial.z;
    output.Store(uint((base + 9u))*4, asuint(uint(_e285)));
    int _e292 = partial.w;
    output.Store(uint((base + 10u))*4, asuint(uint(_e292)));
    uint _e299 = empty.x;
    output.Store(uint((base + 11u))*4, asuint(_e299));
    uint _e305 = empty.y;
    output.Store(uint((base + 12u))*4, asuint(_e305));
    float _e311 = reals.x;
    output.Store(uint((base + 13u))*4, asuint(naga_f2u32(_e311)));
    float _e318 = reals.y;
    output.Store(uint((base + 14u))*4, asuint(naga_f2u32(_e318)));
    float _e325 = real_partial.x;
    output.Store(uint((base + 15u))*4, asuint(naga_f2u32(_e325)));
    float _e332 = real_partial.y;
    output.Store(uint((base + 16u))*4, asuint(naga_f2u32(_e332)));
    float _e339 = real_partial.z;
    output.Store(uint((base + 17u))*4, asuint(naga_f2u32(_e339)));
    float _e346 = real_partial.w;
    output.Store(uint((base + 18u))*4, asuint(naga_f2u32(_e346)));
    uint _e353 = words.x;
    output.Store(uint((base + 19u))*4, asuint(_e353));
    uint _e359 = words.y;
    output.Store(uint((base + 20u))*4, asuint(_e359));
    uint _e365 = words.z;
    output.Store(uint((base + 21u))*4, asuint(_e365));
    uint _e371 = words.w;
    output.Store(uint((base + 22u))*4, asuint(_e371));
    int _e377 = copied.x;
    output.Store(uint((base + 23u))*4, asuint(uint(_e377)));
    int _e384 = copied.y;
    output.Store(uint((base + 24u))*4, asuint(uint(_e384)));
}
