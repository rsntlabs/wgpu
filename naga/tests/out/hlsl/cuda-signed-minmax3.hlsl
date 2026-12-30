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
    uint counter = (uint)0;
    uint cursor = (uint)0;
    bool local = (bool)0;

    uint count_1 = count.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 12u));
    int a_2 = asint(input.Load(uint((index * 3u))*4));
    int b_2 = asint(input.Load(uint(((index * 3u) + 1u))*4));
    int c_2 = asint(input.Load(uint(((index * 3u) + 2u))*4));
    output.Store(base*4, asuint(uint(max(max(a_2, b_2), c_2))));
    output.Store(uint((base + 1u))*4, asuint(uint(min(min(a_2, b_2), c_2))));
    const int _e47 = maximum(a_2, b_2, c_2);
    output.Store(uint((base + 2u))*4, asuint(uint(_e47)));
    const int _e53 = minimum(a_2, b_2, c_2);
    output.Store(uint((base + 3u))*4, asuint(uint(_e53)));
    counter = 0u;
    uint _e61 = counter;
    counter = (_e61 + uint(int(1)));
    uint _e72 = counter;
    counter = (_e72 + uint(int(1)));
    uint _e80 = counter;
    counter = (_e80 + uint(int(1)));
    output.Store(uint((base + 4u))*4, asuint(uint(max(max(asint(asuint(asint(asuint(int(_e61)) * asuint(int(3)))) - asuint(int(11))), asint(asuint(naga_neg(int(2))) - asuint(asint(asuint(int(_e72)) * asuint(int(2)))))), asint(asuint(asint(asuint(int(_e80)) * asuint(int(5)))) - asuint(int(12)))))));
    uint _e96 = counter;
    output.Store(uint((base + 6u))*4, asuint(_e96));
    counter = 0u;
    uint _e102 = counter;
    counter = (_e102 + uint(int(1)));
    uint _e113 = counter;
    counter = (_e113 + uint(int(1)));
    uint _e121 = counter;
    counter = (_e121 + uint(int(1)));
    output.Store(uint((base + 5u))*4, asuint(uint(min(min(asint(asuint(asint(asuint(int(_e102)) * asuint(int(3)))) - asuint(int(11))), asint(asuint(naga_neg(int(2))) - asuint(asint(asuint(int(_e113)) * asuint(int(2)))))), asint(asuint(asint(asuint(int(_e121)) * asuint(int(5)))) - asuint(int(12)))))));
    uint _e137 = counter;
    output.Store(uint((base + 7u))*4, asuint(_e137));
    cursor = (index * 3u);
    uint _e145 = cursor;
    cursor = (_e145 + uint(int(1)));
    int _e150 = asint(input.Load(_e145*4));
    uint _e151 = cursor;
    cursor = (_e151 + uint(int(1)));
    int _e156 = asint(input.Load(_e151*4));
    uint _e157 = cursor;
    cursor = (_e157 + uint(int(1)));
    int _e162 = asint(input.Load(_e157*4));
    output.Store(uint((base + 8u))*4, asuint(uint(max(max(_e150, _e156), _e162))));
    cursor = (index * 3u);
    uint _e172 = cursor;
    cursor = (_e172 + uint(int(1)));
    int _e177 = asint(input.Load(_e172*4));
    uint _e178 = cursor;
    cursor = (_e178 + uint(int(1)));
    int _e183 = asint(input.Load(_e178*4));
    uint _e184 = cursor;
    cursor = (_e184 + uint(int(1)));
    int _e189 = asint(input.Load(_e184*4));
    output.Store(uint((base + 9u))*4, asuint(uint(min(min(_e177, _e183), _e189))));
    uint _e197 = cursor;
    output.Store(uint((base + 10u))*4, asuint(_e197));
    bool _e210 = (min(min(naga_neg(int(1)), int(3)), int(7)) == naga_neg(int(1)));
    local = _e210;
    if (_e210) {
        local = (max(max(naga_neg(int(1)), int(3)), int(7)) == int(7));
    }
    bool _e220 = local;
    output.Store(uint((base + 11u))*4, asuint(uint(_e220)));
}
