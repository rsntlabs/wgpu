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
    return max(max(max(a, b), c), int(0));
}

int minimum(int a_1, int b_1, int c_1)
{
    return max(min(min(a_1, b_1), c_1), int(0));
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
    output.Store(base*4, asuint(uint(max(max(max(a_2, b_2), c_2), int(0)))));
    local_3 = uint((base + 1u));
    uint _e57 = local_3;
    output.Store(_e57*4, asuint(uint(max(min(min(a_2, b_2), c_2), int(0)))));
    const int _e59 = maximum(a_2, b_2, c_2);
    local_4 = uint((base + 2u));
    uint _e65 = local_4;
    output.Store(_e65*4, asuint(uint(_e59)));
    const int _e67 = minimum(a_2, b_2, c_2);
    local_5 = uint((base + 3u));
    uint _e73 = local_5;
    output.Store(_e73*4, asuint(uint(_e67)));
    counter = 0u;
    uint _e77 = counter;
    counter = (_e77 + uint(int(1)));
    local_7 = asint(asuint(asint(asuint(int(_e77)) * asuint(int(3)))) + asuint(int(1)));
    int _e87 = local_7;
    uint _e88 = counter;
    counter = (_e88 + uint(int(1)));
    local_8 = asint(asuint(int(10)) - asuint(asint(asuint(int(_e88)) * asuint(int(2)))));
    int _e98 = local_8;
    uint _e99 = counter;
    counter = (_e99 + uint(int(1)));
    local_9 = asint(asuint(asint(asuint(int(_e99)) * asuint(int(5)))) + asuint(int(2)));
    int _e109 = local_9;
    local_6 = uint((base + 4u));
    uint _e119 = local_6;
    output.Store(_e119*4, asuint(uint(max(max(max(_e87, _e98), _e109), int(0)))));
    uint _e121 = counter;
    local_10 = uint((base + 6u));
    uint _e126 = local_10;
    output.Store(_e126*4, asuint(_e121));
    counter = 0u;
    uint _e129 = counter;
    counter = (_e129 + uint(int(1)));
    local_12 = asint(asuint(asint(asuint(int(_e129)) * asuint(int(3)))) + asuint(int(1)));
    int _e139 = local_12;
    uint _e140 = counter;
    counter = (_e140 + uint(int(1)));
    local_13 = asint(asuint(int(10)) - asuint(asint(asuint(int(_e140)) * asuint(int(2)))));
    int _e150 = local_13;
    uint _e151 = counter;
    counter = (_e151 + uint(int(1)));
    local_14 = asint(asuint(asint(asuint(int(_e151)) * asuint(int(5)))) + asuint(int(2)));
    int _e161 = local_14;
    local_11 = uint((base + 5u));
    uint _e171 = local_11;
    output.Store(_e171*4, asuint(uint(max(min(min(_e139, _e150), _e161), int(0)))));
    uint _e173 = counter;
    local_15 = uint((base + 7u));
    uint _e178 = local_15;
    output.Store(_e178*4, asuint(_e173));
    cursor = (index * 3u);
    uint _e183 = cursor;
    cursor = (_e183 + uint(int(1)));
    int _e188 = asint(input.Load(_e183*4));
    uint _e189 = cursor;
    cursor = (_e189 + uint(int(1)));
    int _e194 = asint(input.Load(_e189*4));
    uint _e195 = cursor;
    cursor = (_e195 + uint(int(1)));
    int _e200 = asint(input.Load(_e195*4));
    local_16 = uint((base + 8u));
    uint _e210 = local_16;
    output.Store(_e210*4, asuint(uint(max(max(max(_e188, _e194), _e200), int(0)))));
    cursor = (index * 3u);
    uint _e214 = cursor;
    cursor = (_e214 + uint(int(1)));
    int _e219 = asint(input.Load(_e214*4));
    uint _e220 = cursor;
    cursor = (_e220 + uint(int(1)));
    int _e225 = asint(input.Load(_e220*4));
    uint _e226 = cursor;
    cursor = (_e226 + uint(int(1)));
    int _e231 = asint(input.Load(_e226*4));
    local_17 = uint((base + 9u));
    uint _e241 = local_17;
    output.Store(_e241*4, asuint(uint(max(min(min(_e219, _e225), _e231), int(0)))));
    uint _e243 = cursor;
    local_18 = uint((base + 10u));
    uint _e248 = local_18;
    output.Store(_e248*4, asuint(_e243));
    bool _e259 = (max(min(min(naga_neg(int(1)), int(3)), int(7)), int(0)) == int(0));
    local_20 = _e259;
    if (_e259) {
        local_20 = (max(max(max(naga_neg(int(1)), int(3)), int(7)), int(0)) == int(7));
    }
    bool _e271 = local_20;
    local_19 = uint((base + 11u));
    uint _e277 = local_19;
    output.Store(_e277*4, asuint(uint(_e271)));
}
