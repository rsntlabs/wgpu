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
    uint _e3 = asuint(a);
    uint _e4 = asuint(b);
    uint _e8 = ((_e3 & 65535u) + (_e4 & 65535u));
    return max(max(asint(((((((_e3 >> 16u) + (_e4 >> 16u)) + (_e8 >> 16u)) & 65535u) << 16u) | (_e8 & 65535u))), c), int(0));
}

int minimum(int a_1, int b_1, int c_1)
{
    uint _e3 = asuint(a_1);
    uint _e4 = asuint(b_1);
    uint _e8 = ((_e3 & 65535u) + (_e4 & 65535u));
    return max(min(asint(((((((_e3 >> 16u) + (_e4 >> 16u)) + (_e8 >> 16u)) & 65535u) << 16u) | (_e8 & 65535u))), c_1), int(0));
}

int naga_neg(int val) {
    return asint(-asuint(val));
}

[numthreads(4, 1, 1)]
void select_add_minmax_relu(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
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
    uint local_20 = (uint)0;
    uint local_21 = (uint)0;
    uint local_22 = (uint)0;
    uint local_23 = (uint)0;
    uint local_24 = (uint)0;
    uint local_25 = (uint)0;
    uint local_26 = (uint)0;
    uint local_27 = (uint)0;
    bool local_28 = (bool)0;

    uint count_1 = count.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 20u));
    local = uint((index * 3u));
    uint _e19 = local;
    int a_2 = asint(input.Load(_e19*4));
    local_1 = uint(((index * 3u) + 1u));
    uint _e29 = local_1;
    int b_2 = asint(input.Load(_e29*4));
    local_2 = uint(((index * 3u) + 2u));
    uint _e38 = local_2;
    int c_2 = asint(input.Load(_e38*4));
    uint _e41 = asuint(a_2);
    uint _e42 = asuint(b_2);
    uint _e46 = ((_e41 & 65535u) + (_e42 & 65535u));
    output.Store(base*4, asuint(uint(max(max(asint(((((((_e41 >> 16u) + (_e42 >> 16u)) + (_e46 >> 16u)) & 65535u) << 16u) | (_e46 & 65535u))), c_2), int(0)))));
    uint _e64 = asuint(a_2);
    uint _e65 = asuint(b_2);
    uint _e69 = ((_e64 & 65535u) + (_e65 & 65535u));
    local_3 = uint((base + 1u));
    uint _e89 = local_3;
    output.Store(_e89*4, asuint(uint(max(min(asint(((((((_e64 >> 16u) + (_e65 >> 16u)) + (_e69 >> 16u)) & 65535u) << 16u) | (_e69 & 65535u))), c_2), int(0)))));
    const int _e91 = maximum(a_2, b_2, c_2);
    local_4 = uint((base + 2u));
    uint _e97 = local_4;
    output.Store(_e97*4, asuint(uint(_e91)));
    const int _e99 = minimum(a_2, b_2, c_2);
    local_5 = uint((base + 3u));
    uint _e105 = local_5;
    output.Store(_e105*4, asuint(uint(_e99)));
    counter = 0u;
    uint _e109 = counter;
    counter = (_e109 + uint(int(1)));
    local_7 = asint(asuint(asint(asuint(int(_e109)) * asuint(int(3)))) + asuint(int(1)));
    int _e119 = local_7;
    uint _e120 = counter;
    counter = (_e120 + uint(int(1)));
    local_8 = asint(asuint(int(10)) - asuint(asint(asuint(int(_e120)) * asuint(int(2)))));
    int _e130 = local_8;
    uint _e131 = counter;
    counter = (_e131 + uint(int(1)));
    local_9 = asint(asuint(asint(asuint(int(_e131)) * asuint(int(5)))) + asuint(int(2)));
    int _e141 = local_9;
    uint _e142 = asuint(_e119);
    uint _e143 = asuint(_e130);
    uint _e147 = ((_e142 & 65535u) + (_e143 & 65535u));
    local_6 = uint((base + 4u));
    uint _e167 = local_6;
    output.Store(_e167*4, asuint(uint(max(max(asint(((((((_e142 >> 16u) + (_e143 >> 16u)) + (_e147 >> 16u)) & 65535u) << 16u) | (_e147 & 65535u))), _e141), int(0)))));
    uint _e169 = counter;
    local_10 = uint((base + 6u));
    uint _e174 = local_10;
    output.Store(_e174*4, asuint(_e169));
    counter = 0u;
    uint _e177 = counter;
    counter = (_e177 + uint(int(1)));
    local_12 = asint(asuint(asint(asuint(int(_e177)) * asuint(int(3)))) + asuint(int(1)));
    int _e187 = local_12;
    uint _e188 = counter;
    counter = (_e188 + uint(int(1)));
    local_13 = asint(asuint(int(10)) - asuint(asint(asuint(int(_e188)) * asuint(int(2)))));
    int _e198 = local_13;
    uint _e199 = counter;
    counter = (_e199 + uint(int(1)));
    local_14 = asint(asuint(asint(asuint(int(_e199)) * asuint(int(5)))) + asuint(int(2)));
    int _e209 = local_14;
    uint _e210 = asuint(_e187);
    uint _e211 = asuint(_e198);
    uint _e215 = ((_e210 & 65535u) + (_e211 & 65535u));
    local_11 = uint((base + 5u));
    uint _e235 = local_11;
    output.Store(_e235*4, asuint(uint(max(min(asint(((((((_e210 >> 16u) + (_e211 >> 16u)) + (_e215 >> 16u)) & 65535u) << 16u) | (_e215 & 65535u))), _e209), int(0)))));
    uint _e237 = counter;
    local_15 = uint((base + 7u));
    uint _e242 = local_15;
    output.Store(_e242*4, asuint(_e237));
    cursor = (index * 3u);
    uint _e247 = cursor;
    cursor = (_e247 + uint(int(1)));
    int _e252 = asint(input.Load(_e247*4));
    uint _e253 = cursor;
    cursor = (_e253 + uint(int(1)));
    int _e258 = asint(input.Load(_e253*4));
    uint _e259 = cursor;
    cursor = (_e259 + uint(int(1)));
    int _e264 = asint(input.Load(_e259*4));
    uint _e265 = asuint(_e252);
    uint _e266 = asuint(_e258);
    uint _e270 = ((_e265 & 65535u) + (_e266 & 65535u));
    local_16 = uint((base + 8u));
    uint _e290 = local_16;
    output.Store(_e290*4, asuint(uint(max(max(asint(((((((_e265 >> 16u) + (_e266 >> 16u)) + (_e270 >> 16u)) & 65535u) << 16u) | (_e270 & 65535u))), _e264), int(0)))));
    cursor = (index * 3u);
    uint _e294 = cursor;
    cursor = (_e294 + uint(int(1)));
    int _e299 = asint(input.Load(_e294*4));
    uint _e300 = cursor;
    cursor = (_e300 + uint(int(1)));
    int _e305 = asint(input.Load(_e300*4));
    uint _e306 = cursor;
    cursor = (_e306 + uint(int(1)));
    int _e311 = asint(input.Load(_e306*4));
    uint _e312 = asuint(_e299);
    uint _e313 = asuint(_e305);
    uint _e317 = ((_e312 & 65535u) + (_e313 & 65535u));
    local_17 = uint((base + 9u));
    uint _e337 = local_17;
    output.Store(_e337*4, asuint(uint(max(min(asint(((((((_e312 >> 16u) + (_e313 >> 16u)) + (_e317 >> 16u)) & 65535u) << 16u) | (_e317 & 65535u))), _e311), int(0)))));
    uint _e339 = cursor;
    local_18 = uint((base + 10u));
    uint _e344 = local_18;
    output.Store(_e344*4, asuint(_e339));
    uint _e347 = asuint(int(2147483647));
    uint _e349 = asuint(int(1));
    uint _e353 = ((_e347 & 65535u) + (_e349 & 65535u));
    local_19 = uint((base + 12u));
    uint _e374 = local_19;
    output.Store(_e374*4, asuint(uint(max(max(asint(((((((_e347 >> 16u) + (_e349 >> 16u)) + (_e353 >> 16u)) & 65535u) << 16u) | (_e353 & 65535u))), int(0)), int(0)))));
    uint _e377 = asuint(int(2147483647));
    uint _e379 = asuint(int(1));
    uint _e383 = ((_e377 & 65535u) + (_e379 & 65535u));
    local_20 = uint((base + 13u));
    uint _e404 = local_20;
    output.Store(_e404*4, asuint(uint(max(min(asint(((((((_e377 >> 16u) + (_e379 >> 16u)) + (_e383 >> 16u)) & 65535u) << 16u) | (_e383 & 65535u))), int(0)), int(0)))));
    uint _e412 = asuint(asint(asuint(naga_neg(int(2147483647))) - asuint(int(1))));
    uint _e413 = asuint(naga_neg(int(1)));
    uint _e417 = ((_e412 & 65535u) + (_e413 & 65535u));
    local_21 = uint((base + 14u));
    uint _e438 = local_21;
    output.Store(_e438*4, asuint(uint(max(max(asint(((((((_e412 >> 16u) + (_e413 >> 16u)) + (_e417 >> 16u)) & 65535u) << 16u) | (_e417 & 65535u))), int(0)), int(0)))));
    uint _e446 = asuint(asint(asuint(naga_neg(int(2147483647))) - asuint(int(1))));
    uint _e447 = asuint(naga_neg(int(1)));
    uint _e451 = ((_e446 & 65535u) + (_e447 & 65535u));
    local_22 = uint((base + 15u));
    uint _e472 = local_22;
    output.Store(_e472*4, asuint(uint(max(min(asint(((((((_e446 >> 16u) + (_e447 >> 16u)) + (_e451 >> 16u)) & 65535u) << 16u) | (_e451 & 65535u))), int(0)), int(0)))));
    uint _e477 = asuint(int(3));
    uint _e478 = asuint(naga_neg(int(2)));
    uint _e482 = ((_e477 & 65535u) + (_e478 & 65535u));
    local_23 = uint((base + 16u));
    uint _e503 = local_23;
    output.Store(_e503*4, asuint(uint(max(min(asint(((((((_e477 >> 16u) + (_e478 >> 16u)) + (_e482 >> 16u)) & 65535u) << 16u) | (_e482 & 65535u))), int(9)), int(0)))));
    uint _e509 = asuint(naga_neg(int(3)));
    uint _e511 = asuint(int(2));
    uint _e515 = ((_e509 & 65535u) + (_e511 & 65535u));
    local_24 = uint((base + 17u));
    uint _e535 = local_24;
    output.Store(_e535*4, asuint(uint(max(max(asint(((((((_e509 >> 16u) + (_e511 >> 16u)) + (_e515 >> 16u)) & 65535u) << 16u) | (_e515 & 65535u))), naga_neg(int(9))), int(0)))));
    uint _e541 = asuint(naga_neg(int(3)));
    uint _e543 = asuint(int(2));
    uint _e547 = ((_e541 & 65535u) + (_e543 & 65535u));
    local_25 = uint((base + 18u));
    uint _e567 = local_25;
    output.Store(_e567*4, asuint(uint(max(min(asint(((((((_e541 >> 16u) + (_e543 >> 16u)) + (_e547 >> 16u)) & 65535u) << 16u) | (_e547 & 65535u))), naga_neg(int(9))), int(0)))));
    uint _e577 = asuint(asint(asuint(naga_neg(int(2147483647))) - asuint(int(1))));
    uint _e578 = asuint(asint(asuint(naga_neg(int(2147483647))) - asuint(int(1))));
    uint _e582 = ((_e577 & 65535u) + (_e578 & 65535u));
    local_26 = uint((base + 19u));
    uint _e603 = local_26;
    output.Store(_e603*4, asuint(uint(max(max(asint(((((((_e577 >> 16u) + (_e578 >> 16u)) + (_e582 >> 16u)) & 65535u) << 16u) | (_e582 & 65535u))), int(1)), int(0)))));
    uint _e607 = asuint(naga_neg(int(1)));
    uint _e609 = asuint(int(3));
    uint _e613 = ((_e607 & 65535u) + (_e609 & 65535u));
    bool _e630 = (max(min(asint(((((((_e607 >> 16u) + (_e609 >> 16u)) + (_e613 >> 16u)) & 65535u) << 16u) | (_e613 & 65535u))), int(7)), int(0)) == int(2));
    local_28 = _e630;
    if (_e630) {
        uint _e634 = asuint(naga_neg(int(1)));
        uint _e636 = asuint(int(3));
        uint _e640 = ((_e634 & 65535u) + (_e636 & 65535u));
        local_28 = (max(max(asint(((((((_e634 >> 16u) + (_e636 >> 16u)) + (_e640 >> 16u)) & 65535u) << 16u) | (_e640 & 65535u))), int(7)), int(0)) == int(7));
    }
    bool _e658 = local_28;
    local_27 = uint((base + 11u));
    uint _e664 = local_27;
    output.Store(_e664*4, asuint(uint(_e658)));
}
