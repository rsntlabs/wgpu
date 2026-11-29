struct type_4 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_4 count; }

int maximum(int a, int b)
{
    return max(max(a, b), int(0));
}

int minimum(int a_1, int b_1)
{
    return max(min(a_1, b_1), int(0));
}

int naga_neg(int val) {
    return asint(-asuint(val));
}

[numthreads(4, 1, 1)]
void select_relu(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    uint counter = (uint)0;
    uint local_5 = (uint)0;
    int local_6 = (int)0;
    int local_7 = (int)0;
    uint local_8 = (uint)0;
    uint local_9 = (uint)0;
    int local_10 = (int)0;
    int local_11 = (int)0;
    uint local_12 = (uint)0;
    uint cursor = (uint)0;
    uint local_13 = (uint)0;
    uint local_14 = (uint)0;
    uint local_15 = (uint)0;
    uint local_16 = (uint)0;
    bool local_17 = (bool)0;

    uint count_1 = count.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 12u));
    local = uint((index * 2u));
    uint _e19 = local;
    int a_2 = asint(input.Load(_e19*4));
    local_1 = uint(((index * 2u) + 1u));
    uint _e29 = local_1;
    int b_2 = asint(input.Load(_e29*4));
    output.Store(base*4, asuint(uint(max(max(a_2, b_2), int(0)))));
    local_2 = uint((base + 1u));
    uint _e46 = local_2;
    output.Store(_e46*4, asuint(uint(max(min(a_2, b_2), int(0)))));
    const int _e48 = maximum(a_2, b_2);
    local_3 = uint((base + 2u));
    uint _e54 = local_3;
    output.Store(_e54*4, asuint(uint(_e48)));
    const int _e56 = minimum(a_2, b_2);
    local_4 = uint((base + 3u));
    uint _e62 = local_4;
    output.Store(_e62*4, asuint(uint(_e56)));
    counter = 0u;
    uint _e66 = counter;
    counter = (_e66 + uint(int(1)));
    local_6 = asint(asuint(asint(asuint(int(_e66)) * asuint(int(3)))) + asuint(int(1)));
    int _e76 = local_6;
    uint _e77 = counter;
    counter = (_e77 + uint(int(1)));
    local_7 = asint(asuint(int(10)) - asuint(asint(asuint(int(_e77)) * asuint(int(2)))));
    int _e87 = local_7;
    local_5 = uint((base + 4u));
    uint _e96 = local_5;
    output.Store(_e96*4, asuint(uint(max(max(_e76, _e87), int(0)))));
    uint _e98 = counter;
    local_8 = uint((base + 6u));
    uint _e103 = local_8;
    output.Store(_e103*4, asuint(_e98));
    counter = 0u;
    uint _e106 = counter;
    counter = (_e106 + uint(int(1)));
    local_10 = asint(asuint(asint(asuint(int(_e106)) * asuint(int(3)))) + asuint(int(1)));
    int _e116 = local_10;
    uint _e117 = counter;
    counter = (_e117 + uint(int(1)));
    local_11 = asint(asuint(int(10)) - asuint(asint(asuint(int(_e117)) * asuint(int(2)))));
    int _e127 = local_11;
    local_9 = uint((base + 5u));
    uint _e136 = local_9;
    output.Store(_e136*4, asuint(uint(max(min(_e116, _e127), int(0)))));
    uint _e138 = counter;
    local_12 = uint((base + 7u));
    uint _e143 = local_12;
    output.Store(_e143*4, asuint(_e138));
    cursor = (index * 2u);
    uint _e148 = cursor;
    cursor = (_e148 + uint(int(1)));
    int _e153 = asint(input.Load(_e148*4));
    uint _e154 = cursor;
    cursor = (_e154 + uint(int(1)));
    int _e159 = asint(input.Load(_e154*4));
    local_13 = uint((base + 8u));
    uint _e168 = local_13;
    output.Store(_e168*4, asuint(uint(max(max(_e153, _e159), int(0)))));
    cursor = (index * 2u);
    uint _e172 = cursor;
    cursor = (_e172 + uint(int(1)));
    int _e177 = asint(input.Load(_e172*4));
    uint _e178 = cursor;
    cursor = (_e178 + uint(int(1)));
    int _e183 = asint(input.Load(_e178*4));
    local_14 = uint((base + 9u));
    uint _e192 = local_14;
    output.Store(_e192*4, asuint(uint(max(min(_e177, _e183), int(0)))));
    uint _e194 = cursor;
    local_15 = uint((base + 10u));
    uint _e199 = local_15;
    output.Store(_e199*4, asuint(_e194));
    bool _e208 = (max(min(naga_neg(int(1)), int(7)), int(0)) == int(0));
    local_17 = _e208;
    if (_e208) {
        local_17 = (max(max(naga_neg(int(1)), int(7)), int(0)) == int(7));
    }
    bool _e218 = local_17;
    local_16 = uint((base + 11u));
    uint _e224 = local_16;
    output.Store(_e224*4, asuint(uint(_e218)));
}
