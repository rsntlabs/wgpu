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
    return max(asint(((((((_e3 >> 16u) + (_e4 >> 16u)) + (_e8 >> 16u)) & 65535u) << 16u) | (_e8 & 65535u))), c);
}

int minimum(int a_1, int b_1, int c_1)
{
    uint _e3 = asuint(a_1);
    uint _e4 = asuint(b_1);
    uint _e8 = ((_e3 & 65535u) + (_e4 & 65535u));
    return min(asint(((((((_e3 >> 16u) + (_e4 >> 16u)) + (_e8 >> 16u)) & 65535u) << 16u) | (_e8 & 65535u))), c_1);
}

int naga_neg(int val) {
    return asint(-asuint(val));
}

[numthreads(4, 1, 1)]
void select_add_minmax(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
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
    bool local_24 = (bool)0;

    uint count_1 = count.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 16u));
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
    output.Store(base*4, asuint(uint(max(asint(((((((_e41 >> 16u) + (_e42 >> 16u)) + (_e46 >> 16u)) & 65535u) << 16u) | (_e46 & 65535u))), c_2))));
    uint _e62 = asuint(a_2);
    uint _e63 = asuint(b_2);
    uint _e67 = ((_e62 & 65535u) + (_e63 & 65535u));
    local_3 = uint((base + 1u));
    uint _e85 = local_3;
    output.Store(_e85*4, asuint(uint(min(asint(((((((_e62 >> 16u) + (_e63 >> 16u)) + (_e67 >> 16u)) & 65535u) << 16u) | (_e67 & 65535u))), c_2))));
    const int _e87 = maximum(a_2, b_2, c_2);
    local_4 = uint((base + 2u));
    uint _e93 = local_4;
    output.Store(_e93*4, asuint(uint(_e87)));
    const int _e95 = minimum(a_2, b_2, c_2);
    local_5 = uint((base + 3u));
    uint _e101 = local_5;
    output.Store(_e101*4, asuint(uint(_e95)));
    counter = 0u;
    uint _e105 = counter;
    counter = (_e105 + uint(int(1)));
    local_7 = asint(asuint(asint(asuint(int(_e105)) * asuint(int(3)))) - asuint(int(11)));
    int _e115 = local_7;
    uint _e118 = counter;
    counter = (_e118 + uint(int(1)));
    local_8 = asint(asuint(naga_neg(int(2))) - asuint(asint(asuint(int(_e118)) * asuint(int(2)))));
    int _e127 = local_8;
    uint _e128 = counter;
    counter = (_e128 + uint(int(1)));
    local_9 = asint(asuint(asint(asuint(int(_e128)) * asuint(int(5)))) - asuint(int(12)));
    int _e138 = local_9;
    uint _e139 = asuint(_e115);
    uint _e140 = asuint(_e127);
    uint _e144 = ((_e139 & 65535u) + (_e140 & 65535u));
    local_6 = uint((base + 4u));
    uint _e162 = local_6;
    output.Store(_e162*4, asuint(uint(max(asint(((((((_e139 >> 16u) + (_e140 >> 16u)) + (_e144 >> 16u)) & 65535u) << 16u) | (_e144 & 65535u))), _e138))));
    uint _e164 = counter;
    local_10 = uint((base + 6u));
    uint _e169 = local_10;
    output.Store(_e169*4, asuint(_e164));
    counter = 0u;
    uint _e172 = counter;
    counter = (_e172 + uint(int(1)));
    local_12 = asint(asuint(asint(asuint(int(_e172)) * asuint(int(3)))) - asuint(int(11)));
    int _e182 = local_12;
    uint _e185 = counter;
    counter = (_e185 + uint(int(1)));
    local_13 = asint(asuint(naga_neg(int(2))) - asuint(asint(asuint(int(_e185)) * asuint(int(2)))));
    int _e194 = local_13;
    uint _e195 = counter;
    counter = (_e195 + uint(int(1)));
    local_14 = asint(asuint(asint(asuint(int(_e195)) * asuint(int(5)))) - asuint(int(12)));
    int _e205 = local_14;
    uint _e206 = asuint(_e182);
    uint _e207 = asuint(_e194);
    uint _e211 = ((_e206 & 65535u) + (_e207 & 65535u));
    local_11 = uint((base + 5u));
    uint _e229 = local_11;
    output.Store(_e229*4, asuint(uint(min(asint(((((((_e206 >> 16u) + (_e207 >> 16u)) + (_e211 >> 16u)) & 65535u) << 16u) | (_e211 & 65535u))), _e205))));
    uint _e231 = counter;
    local_15 = uint((base + 7u));
    uint _e236 = local_15;
    output.Store(_e236*4, asuint(_e231));
    cursor = (index * 3u);
    uint _e241 = cursor;
    cursor = (_e241 + uint(int(1)));
    int _e246 = asint(input.Load(_e241*4));
    uint _e247 = cursor;
    cursor = (_e247 + uint(int(1)));
    int _e252 = asint(input.Load(_e247*4));
    uint _e253 = cursor;
    cursor = (_e253 + uint(int(1)));
    int _e258 = asint(input.Load(_e253*4));
    uint _e259 = asuint(_e246);
    uint _e260 = asuint(_e252);
    uint _e264 = ((_e259 & 65535u) + (_e260 & 65535u));
    local_16 = uint((base + 8u));
    uint _e282 = local_16;
    output.Store(_e282*4, asuint(uint(max(asint(((((((_e259 >> 16u) + (_e260 >> 16u)) + (_e264 >> 16u)) & 65535u) << 16u) | (_e264 & 65535u))), _e258))));
    cursor = (index * 3u);
    uint _e286 = cursor;
    cursor = (_e286 + uint(int(1)));
    int _e291 = asint(input.Load(_e286*4));
    uint _e292 = cursor;
    cursor = (_e292 + uint(int(1)));
    int _e297 = asint(input.Load(_e292*4));
    uint _e298 = cursor;
    cursor = (_e298 + uint(int(1)));
    int _e303 = asint(input.Load(_e298*4));
    uint _e304 = asuint(_e291);
    uint _e305 = asuint(_e297);
    uint _e309 = ((_e304 & 65535u) + (_e305 & 65535u));
    local_17 = uint((base + 9u));
    uint _e327 = local_17;
    output.Store(_e327*4, asuint(uint(min(asint(((((((_e304 >> 16u) + (_e305 >> 16u)) + (_e309 >> 16u)) & 65535u) << 16u) | (_e309 & 65535u))), _e303))));
    uint _e329 = cursor;
    local_18 = uint((base + 10u));
    uint _e334 = local_18;
    output.Store(_e334*4, asuint(_e329));
    uint _e337 = asuint(int(2147483647));
    uint _e339 = asuint(int(1));
    uint _e343 = ((_e337 & 65535u) + (_e339 & 65535u));
    local_19 = uint((base + 12u));
    uint _e362 = local_19;
    output.Store(_e362*4, asuint(uint(max(asint(((((((_e337 >> 16u) + (_e339 >> 16u)) + (_e343 >> 16u)) & 65535u) << 16u) | (_e343 & 65535u))), int(0)))));
    uint _e365 = asuint(int(2147483647));
    uint _e367 = asuint(int(1));
    uint _e371 = ((_e365 & 65535u) + (_e367 & 65535u));
    local_20 = uint((base + 13u));
    uint _e390 = local_20;
    output.Store(_e390*4, asuint(uint(min(asint(((((((_e365 >> 16u) + (_e367 >> 16u)) + (_e371 >> 16u)) & 65535u) << 16u) | (_e371 & 65535u))), int(0)))));
    uint _e398 = asuint(asint(asuint(naga_neg(int(2147483647))) - asuint(int(1))));
    uint _e399 = asuint(naga_neg(int(1)));
    uint _e403 = ((_e398 & 65535u) + (_e399 & 65535u));
    local_21 = uint((base + 14u));
    uint _e422 = local_21;
    output.Store(_e422*4, asuint(uint(max(asint(((((((_e398 >> 16u) + (_e399 >> 16u)) + (_e403 >> 16u)) & 65535u) << 16u) | (_e403 & 65535u))), int(0)))));
    uint _e430 = asuint(asint(asuint(naga_neg(int(2147483647))) - asuint(int(1))));
    uint _e431 = asuint(naga_neg(int(1)));
    uint _e435 = ((_e430 & 65535u) + (_e431 & 65535u));
    local_22 = uint((base + 15u));
    uint _e454 = local_22;
    output.Store(_e454*4, asuint(uint(min(asint(((((((_e430 >> 16u) + (_e431 >> 16u)) + (_e435 >> 16u)) & 65535u) << 16u) | (_e435 & 65535u))), int(0)))));
    uint _e458 = asuint(naga_neg(int(1)));
    uint _e460 = asuint(int(3));
    uint _e464 = ((_e458 & 65535u) + (_e460 & 65535u));
    bool _e479 = (min(asint(((((((_e458 >> 16u) + (_e460 >> 16u)) + (_e464 >> 16u)) & 65535u) << 16u) | (_e464 & 65535u))), int(7)) == int(2));
    local_24 = _e479;
    if (_e479) {
        uint _e483 = asuint(naga_neg(int(1)));
        uint _e485 = asuint(int(3));
        uint _e489 = ((_e483 & 65535u) + (_e485 & 65535u));
        local_24 = (max(asint(((((((_e483 >> 16u) + (_e485 >> 16u)) + (_e489 >> 16u)) & 65535u) << 16u) | (_e489 & 65535u))), int(7)) == int(7));
    }
    bool _e505 = local_24;
    local_23 = uint((base + 11u));
    uint _e511 = local_23;
    output.Store(_e511*4, asuint(uint(_e505)));
}
