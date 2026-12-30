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
    uint counter = (uint)0;
    uint cursor = (uint)0;
    bool local = (bool)0;

    uint count_1 = count.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 20u));
    int a_2 = asint(input.Load(uint((index * 3u))*4));
    int b_2 = asint(input.Load(uint(((index * 3u) + 1u))*4));
    int c_2 = asint(input.Load(uint(((index * 3u) + 2u))*4));
    uint _e35 = asuint(a_2);
    uint _e36 = asuint(b_2);
    uint _e40 = ((_e35 & 65535u) + (_e36 & 65535u));
    output.Store(base*4, asuint(uint(max(max(asint(((((((_e35 >> 16u) + (_e36 >> 16u)) + (_e40 >> 16u)) & 65535u) << 16u) | (_e40 & 65535u))), c_2), int(0)))));
    uint _e58 = asuint(a_2);
    uint _e59 = asuint(b_2);
    uint _e63 = ((_e58 & 65535u) + (_e59 & 65535u));
    output.Store(uint((base + 1u))*4, asuint(uint(max(min(asint(((((((_e58 >> 16u) + (_e59 >> 16u)) + (_e63 >> 16u)) & 65535u) << 16u) | (_e63 & 65535u))), c_2), int(0)))));
    const int _e83 = maximum(a_2, b_2, c_2);
    output.Store(uint((base + 2u))*4, asuint(uint(_e83)));
    const int _e89 = minimum(a_2, b_2, c_2);
    output.Store(uint((base + 3u))*4, asuint(uint(_e89)));
    counter = 0u;
    uint _e97 = counter;
    counter = (_e97 + uint(int(1)));
    uint _e106 = counter;
    counter = (_e106 + uint(int(1)));
    uint _e115 = counter;
    counter = (_e115 + uint(int(1)));
    uint _e124 = asuint(asint(asuint(asint(asuint(int(_e97)) * asuint(int(3)))) + asuint(int(1))));
    uint _e125 = asuint(asint(asuint(int(10)) - asuint(asint(asuint(int(_e106)) * asuint(int(2))))));
    uint _e129 = ((_e124 & 65535u) + (_e125 & 65535u));
    output.Store(uint((base + 4u))*4, asuint(uint(max(max(asint(((((((_e124 >> 16u) + (_e125 >> 16u)) + (_e129 >> 16u)) & 65535u) << 16u) | (_e129 & 65535u))), asint(asuint(asint(asuint(int(_e115)) * asuint(int(5)))) + asuint(int(2)))), int(0)))));
    uint _e149 = counter;
    output.Store(uint((base + 6u))*4, asuint(_e149));
    counter = 0u;
    uint _e155 = counter;
    counter = (_e155 + uint(int(1)));
    uint _e164 = counter;
    counter = (_e164 + uint(int(1)));
    uint _e173 = counter;
    counter = (_e173 + uint(int(1)));
    uint _e182 = asuint(asint(asuint(asint(asuint(int(_e155)) * asuint(int(3)))) + asuint(int(1))));
    uint _e183 = asuint(asint(asuint(int(10)) - asuint(asint(asuint(int(_e164)) * asuint(int(2))))));
    uint _e187 = ((_e182 & 65535u) + (_e183 & 65535u));
    output.Store(uint((base + 5u))*4, asuint(uint(max(min(asint(((((((_e182 >> 16u) + (_e183 >> 16u)) + (_e187 >> 16u)) & 65535u) << 16u) | (_e187 & 65535u))), asint(asuint(asint(asuint(int(_e173)) * asuint(int(5)))) + asuint(int(2)))), int(0)))));
    uint _e207 = counter;
    output.Store(uint((base + 7u))*4, asuint(_e207));
    cursor = (index * 3u);
    uint _e215 = cursor;
    cursor = (_e215 + uint(int(1)));
    int _e220 = asint(input.Load(_e215*4));
    uint _e221 = cursor;
    cursor = (_e221 + uint(int(1)));
    int _e226 = asint(input.Load(_e221*4));
    uint _e227 = cursor;
    cursor = (_e227 + uint(int(1)));
    int _e232 = asint(input.Load(_e227*4));
    uint _e233 = asuint(_e220);
    uint _e234 = asuint(_e226);
    uint _e238 = ((_e233 & 65535u) + (_e234 & 65535u));
    output.Store(uint((base + 8u))*4, asuint(uint(max(max(asint(((((((_e233 >> 16u) + (_e234 >> 16u)) + (_e238 >> 16u)) & 65535u) << 16u) | (_e238 & 65535u))), _e232), int(0)))));
    cursor = (index * 3u);
    uint _e260 = cursor;
    cursor = (_e260 + uint(int(1)));
    int _e265 = asint(input.Load(_e260*4));
    uint _e266 = cursor;
    cursor = (_e266 + uint(int(1)));
    int _e271 = asint(input.Load(_e266*4));
    uint _e272 = cursor;
    cursor = (_e272 + uint(int(1)));
    int _e277 = asint(input.Load(_e272*4));
    uint _e278 = asuint(_e265);
    uint _e279 = asuint(_e271);
    uint _e283 = ((_e278 & 65535u) + (_e279 & 65535u));
    output.Store(uint((base + 9u))*4, asuint(uint(max(min(asint(((((((_e278 >> 16u) + (_e279 >> 16u)) + (_e283 >> 16u)) & 65535u) << 16u) | (_e283 & 65535u))), _e277), int(0)))));
    uint _e303 = cursor;
    output.Store(uint((base + 10u))*4, asuint(_e303));
    uint _e309 = asuint(int(2147483647));
    uint _e311 = asuint(int(1));
    uint _e315 = ((_e309 & 65535u) + (_e311 & 65535u));
    output.Store(uint((base + 12u))*4, asuint(uint(max(max(asint(((((((_e309 >> 16u) + (_e311 >> 16u)) + (_e315 >> 16u)) & 65535u) << 16u) | (_e315 & 65535u))), int(0)), int(0)))));
    uint _e337 = asuint(int(2147483647));
    uint _e339 = asuint(int(1));
    uint _e343 = ((_e337 & 65535u) + (_e339 & 65535u));
    output.Store(uint((base + 13u))*4, asuint(uint(max(min(asint(((((((_e337 >> 16u) + (_e339 >> 16u)) + (_e343 >> 16u)) & 65535u) << 16u) | (_e343 & 65535u))), int(0)), int(0)))));
    uint _e370 = asuint(asint(asuint(naga_neg(int(2147483647))) - asuint(int(1))));
    uint _e371 = asuint(naga_neg(int(1)));
    uint _e375 = ((_e370 & 65535u) + (_e371 & 65535u));
    output.Store(uint((base + 14u))*4, asuint(uint(max(max(asint(((((((_e370 >> 16u) + (_e371 >> 16u)) + (_e375 >> 16u)) & 65535u) << 16u) | (_e375 & 65535u))), int(0)), int(0)))));
    uint _e402 = asuint(asint(asuint(naga_neg(int(2147483647))) - asuint(int(1))));
    uint _e403 = asuint(naga_neg(int(1)));
    uint _e407 = ((_e402 & 65535u) + (_e403 & 65535u));
    output.Store(uint((base + 15u))*4, asuint(uint(max(min(asint(((((((_e402 >> 16u) + (_e403 >> 16u)) + (_e407 >> 16u)) & 65535u) << 16u) | (_e407 & 65535u))), int(0)), int(0)))));
    uint _e431 = asuint(int(3));
    uint _e432 = asuint(naga_neg(int(2)));
    uint _e436 = ((_e431 & 65535u) + (_e432 & 65535u));
    output.Store(uint((base + 16u))*4, asuint(uint(max(min(asint(((((((_e431 >> 16u) + (_e432 >> 16u)) + (_e436 >> 16u)) & 65535u) << 16u) | (_e436 & 65535u))), int(9)), int(0)))));
    uint _e461 = asuint(naga_neg(int(3)));
    uint _e463 = asuint(int(2));
    uint _e467 = ((_e461 & 65535u) + (_e463 & 65535u));
    output.Store(uint((base + 17u))*4, asuint(uint(max(max(asint(((((((_e461 >> 16u) + (_e463 >> 16u)) + (_e467 >> 16u)) & 65535u) << 16u) | (_e467 & 65535u))), naga_neg(int(9))), int(0)))));
    uint _e491 = asuint(naga_neg(int(3)));
    uint _e493 = asuint(int(2));
    uint _e497 = ((_e491 & 65535u) + (_e493 & 65535u));
    output.Store(uint((base + 18u))*4, asuint(uint(max(min(asint(((((((_e491 >> 16u) + (_e493 >> 16u)) + (_e497 >> 16u)) & 65535u) << 16u) | (_e497 & 65535u))), naga_neg(int(9))), int(0)))));
    uint _e525 = asuint(asint(asuint(naga_neg(int(2147483647))) - asuint(int(1))));
    uint _e526 = asuint(asint(asuint(naga_neg(int(2147483647))) - asuint(int(1))));
    uint _e530 = ((_e525 & 65535u) + (_e526 & 65535u));
    output.Store(uint((base + 19u))*4, asuint(uint(max(max(asint(((((((_e525 >> 16u) + (_e526 >> 16u)) + (_e530 >> 16u)) & 65535u) << 16u) | (_e530 & 65535u))), int(1)), int(0)))));
    uint _e553 = asuint(naga_neg(int(1)));
    uint _e555 = asuint(int(3));
    uint _e559 = ((_e553 & 65535u) + (_e555 & 65535u));
    bool _e576 = (max(min(asint(((((((_e553 >> 16u) + (_e555 >> 16u)) + (_e559 >> 16u)) & 65535u) << 16u) | (_e559 & 65535u))), int(7)), int(0)) == int(2));
    local = _e576;
    if (_e576) {
        uint _e580 = asuint(naga_neg(int(1)));
        uint _e582 = asuint(int(3));
        uint _e586 = ((_e580 & 65535u) + (_e582 & 65535u));
        local = (max(max(asint(((((((_e580 >> 16u) + (_e582 >> 16u)) + (_e586 >> 16u)) & 65535u) << 16u) | (_e586 & 65535u))), int(7)), int(0)) == int(7));
    }
    bool _e604 = local;
    output.Store(uint((base + 11u))*4, asuint(uint(_e604)));
}
