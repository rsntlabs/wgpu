ByteAddressBuffer input_1 : register(t0);
RWByteAddressBuffer output_1 : register(u1);

uint kind(float2 value)
{
    float2 value_1 = (float2)0;

    value_1 = value;
    return 2u;
}

typedef uint ret_ZeroValuearray2_uint_[2];
ret_ZeroValuearray2_uint_ ZeroValuearray2_uint_() {
    return (uint[2])0;
}

float2 ZeroValuefloat2() {
    return (float2)0;
}

[numthreads(4, 1, 1)]
void load_pairs(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    uint input[2] = (uint[2])0;
    uint output[2] = (uint[2])0;
    uint alias[2] = (uint[2])0;
    uint cursor = (uint)0;
    float2 direct = (float2)0;
    float2 wrapped = (float2)0;
    float2 reversed = (float2)0;
    uint pointer[2] = (uint[2])0;
    float2 local = (float2)0;
    uint pointer_1[2] = (uint[2])0;
    float2 local_1 = (float2)0;
    uint local_2[2] = (uint[2])0;
    uint local_3 = (uint)0;
    uint local_4[2] = (uint[2])0;
    uint local_5 = (uint)0;
    uint local_6[2] = (uint[2])0;
    uint local_7[2] = (uint[2])0;
    uint local_8 = (uint)0;
    uint local_9[2] = (uint[2])0;
    uint local_10 = (uint)0;
    uint local_11[2] = (uint[2])0;
    uint local_12 = (uint)0;
    uint local_13[2] = (uint[2])0;
    uint local_14 = (uint)0;
    uint local_15[2] = (uint[2])0;
    uint local_16 = (uint)0;
    uint local_17[2] = (uint[2])0;
    uint local_18 = (uint)0;
    uint local_19[2] = (uint[2])0;
    uint local_20 = (uint)0;
    uint local_21[2] = (uint[2])0;
    uint local_22 = (uint)0;
    uint local_23[2] = (uint[2])0;
    uint local_24 = (uint)0;

    input = ZeroValuearray2_uint_();
    input[0] = 2u;
    input[1] = 0u;
    output = ZeroValuearray2_uint_();
    output[0] = 3u;
    output[1] = 0u;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= 32u)) {
        return;
    }
    uint base = (4u + (index * 8u));
    uint _e26[2] = input;
    alias = _e26;
    cursor = index;
    uint _e29[2] = input;
    uint _e30 = cursor;
    cursor = (_e30 + uint(int(1)));
    local_2 = _e29;
    uint _e36 = local_2[1];
    local_2[1] = (_e36 + _e30);
    uint _e40 = local_2[0];
    local_3 = uint(_e40);
    uint _e44 = local_2[1];
    float2 _e48 = asfloat(input_1.Load2(uint(_e44)*8));
    direct = _e48;
    uint _e51[2] = alias;
    local = ZeroValuefloat2();
    pointer = _e51;
    uint _e56 = pointer[1];
    pointer[1] = (_e56 + index);
    uint _e60[2] = pointer;
    local_4 = _e60;
    uint _e63 = local_4[0];
    local_5 = uint(_e63);
    uint _e67 = local_4[1];
    float2 _e70 = asfloat(input_1.Load2(uint(_e67)*8));
    local = _e70;
    float2 _e72 = local;
    wrapped = _e72;
    uint _e74[2] = input;
    uint _e80 = local_6[1];
    local_6[1] = (_e80 + uint((31u - index)));
    alias = _e74;
    uint _e83[2] = alias;
    local_1 = ZeroValuefloat2();
    pointer_1 = _e83;
    uint _e88[2] = pointer_1;
    local_7 = _e88;
    uint _e91 = local_7[0];
    local_8 = uint(_e91);
    uint _e95 = local_7[1];
    float2 _e98 = asfloat(input_1.Load2(uint(_e95)*8));
    local_1 = _e98;
    float2 _e100 = local_1;
    reversed = _e100;
    float _e103 = direct.x;
    uint _e106[2] = output;
    local_9 = _e106;
    uint _e109 = local_9[1];
    local_9[1] = (_e109 + base);
    uint _e113 = local_9[0];
    local_10 = uint(_e113);
    uint _e117 = local_9[1];
    output_1.Store(uint(_e117)*4, asuint(asuint(_e103)));
    float _e122 = direct.y;
    uint _e124[2] = output;
    local_11 = _e124;
    uint _e130 = local_11[1];
    local_11[1] = (_e130 + uint((base + 1u)));
    uint _e134 = local_11[0];
    local_12 = uint(_e134);
    uint _e138 = local_11[1];
    output_1.Store(uint(_e138)*4, asuint(asuint(_e122)));
    float _e142 = wrapped.x;
    uint _e144[2] = output;
    local_13 = _e144;
    uint _e150 = local_13[1];
    local_13[1] = (_e150 + uint((base + 2u)));
    uint _e154 = local_13[0];
    local_14 = uint(_e154);
    uint _e158 = local_13[1];
    output_1.Store(uint(_e158)*4, asuint(asuint(_e142)));
    float _e162 = wrapped.y;
    uint _e164[2] = output;
    local_15 = _e164;
    uint _e170 = local_15[1];
    local_15[1] = (_e170 + uint((base + 3u)));
    uint _e174 = local_15[0];
    local_16 = uint(_e174);
    uint _e178 = local_15[1];
    output_1.Store(uint(_e178)*4, asuint(asuint(_e162)));
    float _e182 = reversed.x;
    uint _e184[2] = output;
    local_17 = _e184;
    uint _e190 = local_17[1];
    local_17[1] = (_e190 + uint((base + 4u)));
    uint _e194 = local_17[0];
    local_18 = uint(_e194);
    uint _e198 = local_17[1];
    output_1.Store(uint(_e198)*4, asuint(asuint(_e182)));
    float _e202 = reversed.y;
    uint _e204[2] = output;
    local_19 = _e204;
    uint _e210 = local_19[1];
    local_19[1] = (_e210 + uint((base + 5u)));
    uint _e214 = local_19[0];
    local_20 = uint(_e214);
    uint _e218 = local_19[1];
    output_1.Store(uint(_e218)*4, asuint(asuint(_e202)));
    uint _e221 = cursor;
    uint _e222[2] = output;
    local_21 = _e222;
    uint _e228 = local_21[1];
    local_21[1] = (_e228 + uint((base + 6u)));
    uint _e232 = local_21[0];
    local_22 = uint(_e232);
    uint _e236 = local_21[1];
    output_1.Store(uint(_e236)*4, asuint(_e221));
    float2 _e239 = direct;
    const uint _e240 = kind(_e239);
    uint _e241[2] = output;
    local_23 = _e241;
    uint _e247 = local_23[1];
    local_23[1] = (_e247 + uint((base + 7u)));
    uint _e251 = local_23[0];
    local_24 = uint(_e251);
    uint _e255 = local_23[1];
    output_1.Store(uint(_e255)*4, asuint(_e240));
}
