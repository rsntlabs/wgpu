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
    uint counter = (uint)0;
    uint cursor = (uint)0;
    bool local = (bool)0;

    uint count_1 = count.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 16u));
    int a_2 = asint(input.Load(uint((index * 3u))*4));
    int b_2 = asint(input.Load(uint(((index * 3u) + 1u))*4));
    int c_2 = asint(input.Load(uint(((index * 3u) + 2u))*4));
    uint _e35 = asuint(a_2);
    uint _e36 = asuint(b_2);
    uint _e40 = ((_e35 & 65535u) + (_e36 & 65535u));
    output.Store(base*4, asuint(uint(max(asint(((((((_e35 >> 16u) + (_e36 >> 16u)) + (_e40 >> 16u)) & 65535u) << 16u) | (_e40 & 65535u))), c_2))));
    uint _e56 = asuint(a_2);
    uint _e57 = asuint(b_2);
    uint _e61 = ((_e56 & 65535u) + (_e57 & 65535u));
    output.Store(uint((base + 1u))*4, asuint(uint(min(asint(((((((_e56 >> 16u) + (_e57 >> 16u)) + (_e61 >> 16u)) & 65535u) << 16u) | (_e61 & 65535u))), c_2))));
    const int _e79 = maximum(a_2, b_2, c_2);
    output.Store(uint((base + 2u))*4, asuint(uint(_e79)));
    const int _e85 = minimum(a_2, b_2, c_2);
    output.Store(uint((base + 3u))*4, asuint(uint(_e85)));
    counter = 0u;
    uint _e93 = counter;
    counter = (_e93 + uint(int(1)));
    uint _e104 = counter;
    counter = (_e104 + uint(int(1)));
    uint _e112 = counter;
    counter = (_e112 + uint(int(1)));
    uint _e121 = asuint(asint(asuint(asint(asuint(int(_e93)) * asuint(int(3)))) - asuint(int(11))));
    uint _e122 = asuint(asint(asuint(naga_neg(int(2))) - asuint(asint(asuint(int(_e104)) * asuint(int(2))))));
    uint _e126 = ((_e121 & 65535u) + (_e122 & 65535u));
    output.Store(uint((base + 4u))*4, asuint(uint(max(asint(((((((_e121 >> 16u) + (_e122 >> 16u)) + (_e126 >> 16u)) & 65535u) << 16u) | (_e126 & 65535u))), asint(asuint(asint(asuint(int(_e112)) * asuint(int(5)))) - asuint(int(12)))))));
    uint _e144 = counter;
    output.Store(uint((base + 6u))*4, asuint(_e144));
    counter = 0u;
    uint _e150 = counter;
    counter = (_e150 + uint(int(1)));
    uint _e161 = counter;
    counter = (_e161 + uint(int(1)));
    uint _e169 = counter;
    counter = (_e169 + uint(int(1)));
    uint _e178 = asuint(asint(asuint(asint(asuint(int(_e150)) * asuint(int(3)))) - asuint(int(11))));
    uint _e179 = asuint(asint(asuint(naga_neg(int(2))) - asuint(asint(asuint(int(_e161)) * asuint(int(2))))));
    uint _e183 = ((_e178 & 65535u) + (_e179 & 65535u));
    output.Store(uint((base + 5u))*4, asuint(uint(min(asint(((((((_e178 >> 16u) + (_e179 >> 16u)) + (_e183 >> 16u)) & 65535u) << 16u) | (_e183 & 65535u))), asint(asuint(asint(asuint(int(_e169)) * asuint(int(5)))) - asuint(int(12)))))));
    uint _e201 = counter;
    output.Store(uint((base + 7u))*4, asuint(_e201));
    cursor = (index * 3u);
    uint _e209 = cursor;
    cursor = (_e209 + uint(int(1)));
    int _e214 = asint(input.Load(_e209*4));
    uint _e215 = cursor;
    cursor = (_e215 + uint(int(1)));
    int _e220 = asint(input.Load(_e215*4));
    uint _e221 = cursor;
    cursor = (_e221 + uint(int(1)));
    int _e226 = asint(input.Load(_e221*4));
    uint _e227 = asuint(_e214);
    uint _e228 = asuint(_e220);
    uint _e232 = ((_e227 & 65535u) + (_e228 & 65535u));
    output.Store(uint((base + 8u))*4, asuint(uint(max(asint(((((((_e227 >> 16u) + (_e228 >> 16u)) + (_e232 >> 16u)) & 65535u) << 16u) | (_e232 & 65535u))), _e226))));
    cursor = (index * 3u);
    uint _e252 = cursor;
    cursor = (_e252 + uint(int(1)));
    int _e257 = asint(input.Load(_e252*4));
    uint _e258 = cursor;
    cursor = (_e258 + uint(int(1)));
    int _e263 = asint(input.Load(_e258*4));
    uint _e264 = cursor;
    cursor = (_e264 + uint(int(1)));
    int _e269 = asint(input.Load(_e264*4));
    uint _e270 = asuint(_e257);
    uint _e271 = asuint(_e263);
    uint _e275 = ((_e270 & 65535u) + (_e271 & 65535u));
    output.Store(uint((base + 9u))*4, asuint(uint(min(asint(((((((_e270 >> 16u) + (_e271 >> 16u)) + (_e275 >> 16u)) & 65535u) << 16u) | (_e275 & 65535u))), _e269))));
    uint _e293 = cursor;
    output.Store(uint((base + 10u))*4, asuint(_e293));
    uint _e299 = asuint(int(2147483647));
    uint _e301 = asuint(int(1));
    uint _e305 = ((_e299 & 65535u) + (_e301 & 65535u));
    output.Store(uint((base + 12u))*4, asuint(uint(max(asint(((((((_e299 >> 16u) + (_e301 >> 16u)) + (_e305 >> 16u)) & 65535u) << 16u) | (_e305 & 65535u))), int(0)))));
    uint _e325 = asuint(int(2147483647));
    uint _e327 = asuint(int(1));
    uint _e331 = ((_e325 & 65535u) + (_e327 & 65535u));
    output.Store(uint((base + 13u))*4, asuint(uint(min(asint(((((((_e325 >> 16u) + (_e327 >> 16u)) + (_e331 >> 16u)) & 65535u) << 16u) | (_e331 & 65535u))), int(0)))));
    uint _e356 = asuint(asint(asuint(naga_neg(int(2147483647))) - asuint(int(1))));
    uint _e357 = asuint(naga_neg(int(1)));
    uint _e361 = ((_e356 & 65535u) + (_e357 & 65535u));
    output.Store(uint((base + 14u))*4, asuint(uint(max(asint(((((((_e356 >> 16u) + (_e357 >> 16u)) + (_e361 >> 16u)) & 65535u) << 16u) | (_e361 & 65535u))), int(0)))));
    uint _e386 = asuint(asint(asuint(naga_neg(int(2147483647))) - asuint(int(1))));
    uint _e387 = asuint(naga_neg(int(1)));
    uint _e391 = ((_e386 & 65535u) + (_e387 & 65535u));
    output.Store(uint((base + 15u))*4, asuint(uint(min(asint(((((((_e386 >> 16u) + (_e387 >> 16u)) + (_e391 >> 16u)) & 65535u) << 16u) | (_e391 & 65535u))), int(0)))));
    uint _e412 = asuint(naga_neg(int(1)));
    uint _e414 = asuint(int(3));
    uint _e418 = ((_e412 & 65535u) + (_e414 & 65535u));
    bool _e433 = (min(asint(((((((_e412 >> 16u) + (_e414 >> 16u)) + (_e418 >> 16u)) & 65535u) << 16u) | (_e418 & 65535u))), int(7)) == int(2));
    local = _e433;
    if (_e433) {
        uint _e437 = asuint(naga_neg(int(1)));
        uint _e439 = asuint(int(3));
        uint _e443 = ((_e437 & 65535u) + (_e439 & 65535u));
        local = (max(asint(((((((_e437 >> 16u) + (_e439 >> 16u)) + (_e443 >> 16u)) & 65535u) << 16u) | (_e443 & 65535u))), int(7)) == int(7));
    }
    bool _e459 = local;
    output.Store(uint((base + 11u))*4, asuint(uint(_e459)));
}
