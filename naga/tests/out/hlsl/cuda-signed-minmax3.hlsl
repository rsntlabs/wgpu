struct type_4 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_4 count; }

int maximum(int a, int b, int c)
{
    return max(max(a, b), c);
}

int minimum(int a_1, int b_1, int c_1)
{
    return min(min(a_1, b_1), c_1);
}

int naga_neg(int val) {
    return asint(-asuint(val));
}

[numthreads(4, 1, 1)]
void select_minmax(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    uint local_5 = (uint)0;
    uint counter = (uint)0;
    uint local_6 = (uint)0;
    int local_7 = (int)0;
    int local_8 = (int)0;
    int local_9 = (int)0;
    uint local_10 = (uint)0;
    uint local_11 = (uint)0;
    int local_12 = (int)0;
    int local_13 = (int)0;
    int local_14 = (int)0;
    uint local_15 = (uint)0;
    uint cursor = (uint)0;
    uint local_16 = (uint)0;
    uint local_17 = (uint)0;
    uint local_18 = (uint)0;
    uint local_19 = (uint)0;
    bool local_20 = (bool)0;

    uint count_1 = count.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 12u));
    local = uint((index * 3u));
    uint _e19 = local;
    int a_2 = asint(input.Load(_e19*4));
    local_1 = uint(((index * 3u) + 1u));
    uint _e29 = local_1;
    int b_2 = asint(input.Load(_e29*4));
    local_2 = uint(((index * 3u) + 2u));
    uint _e38 = local_2;
    int c_2 = asint(input.Load(_e38*4));
    output.Store(base*4, asuint(uint(max(max(a_2, b_2), c_2))));
    local_3 = uint((base + 1u));
    uint _e53 = local_3;
    output.Store(_e53*4, asuint(uint(min(min(a_2, b_2), c_2))));
    const int _e55 = maximum(a_2, b_2, c_2);
    local_4 = uint((base + 2u));
    uint _e61 = local_4;
    output.Store(_e61*4, asuint(uint(_e55)));
    const int _e63 = minimum(a_2, b_2, c_2);
    local_5 = uint((base + 3u));
    uint _e69 = local_5;
    output.Store(_e69*4, asuint(uint(_e63)));
    counter = 0u;
    uint _e73 = counter;
    counter = (_e73 + uint(int(1)));
    local_7 = asint(asuint(asint(asuint(int(_e73)) * asuint(int(3)))) - asuint(int(11)));
    int _e83 = local_7;
    uint _e86 = counter;
    counter = (_e86 + uint(int(1)));
    local_8 = asint(asuint(naga_neg(int(2))) - asuint(asint(asuint(int(_e86)) * asuint(int(2)))));
    int _e95 = local_8;
    uint _e96 = counter;
    counter = (_e96 + uint(int(1)));
    local_9 = asint(asuint(asint(asuint(int(_e96)) * asuint(int(5)))) - asuint(int(12)));
    int _e106 = local_9;
    local_6 = uint((base + 4u));
    uint _e114 = local_6;
    output.Store(_e114*4, asuint(uint(max(max(_e83, _e95), _e106))));
    uint _e116 = counter;
    local_10 = uint((base + 6u));
    uint _e121 = local_10;
    output.Store(_e121*4, asuint(_e116));
    counter = 0u;
    uint _e124 = counter;
    counter = (_e124 + uint(int(1)));
    local_12 = asint(asuint(asint(asuint(int(_e124)) * asuint(int(3)))) - asuint(int(11)));
    int _e134 = local_12;
    uint _e137 = counter;
    counter = (_e137 + uint(int(1)));
    local_13 = asint(asuint(naga_neg(int(2))) - asuint(asint(asuint(int(_e137)) * asuint(int(2)))));
    int _e146 = local_13;
    uint _e147 = counter;
    counter = (_e147 + uint(int(1)));
    local_14 = asint(asuint(asint(asuint(int(_e147)) * asuint(int(5)))) - asuint(int(12)));
    int _e157 = local_14;
    local_11 = uint((base + 5u));
    uint _e165 = local_11;
    output.Store(_e165*4, asuint(uint(min(min(_e134, _e146), _e157))));
    uint _e167 = counter;
    local_15 = uint((base + 7u));
    uint _e172 = local_15;
    output.Store(_e172*4, asuint(_e167));
    cursor = (index * 3u);
    uint _e177 = cursor;
    cursor = (_e177 + uint(int(1)));
    int _e182 = asint(input.Load(_e177*4));
    uint _e183 = cursor;
    cursor = (_e183 + uint(int(1)));
    int _e188 = asint(input.Load(_e183*4));
    uint _e189 = cursor;
    cursor = (_e189 + uint(int(1)));
    int _e194 = asint(input.Load(_e189*4));
    local_16 = uint((base + 8u));
    uint _e202 = local_16;
    output.Store(_e202*4, asuint(uint(max(max(_e182, _e188), _e194))));
    cursor = (index * 3u);
    uint _e206 = cursor;
    cursor = (_e206 + uint(int(1)));
    int _e211 = asint(input.Load(_e206*4));
    uint _e212 = cursor;
    cursor = (_e212 + uint(int(1)));
    int _e217 = asint(input.Load(_e212*4));
    uint _e218 = cursor;
    cursor = (_e218 + uint(int(1)));
    int _e223 = asint(input.Load(_e218*4));
    local_17 = uint((base + 9u));
    uint _e231 = local_17;
    output.Store(_e231*4, asuint(uint(min(min(_e211, _e217), _e223))));
    uint _e233 = cursor;
    local_18 = uint((base + 10u));
    uint _e238 = local_18;
    output.Store(_e238*4, asuint(_e233));
    bool _e248 = (min(min(naga_neg(int(1)), int(3)), int(7)) == naga_neg(int(1)));
    local_20 = _e248;
    if (_e248) {
        local_20 = (max(max(naga_neg(int(1)), int(3)), int(7)) == int(7));
    }
    bool _e258 = local_20;
    local_19 = uint((base + 11u));
    uint _e264 = local_19;
    output.Store(_e264*4, asuint(uint(_e258)));
}
