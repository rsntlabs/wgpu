RWByteAddressBuffer output : register(u0);
ByteAddressBuffer input : register(t1);

int naga_neg(int val) {
    return asint(-asuint(val));
}

uint ZeroValueuint() {
    return (uint)0;
}

[numthreads(4, 1, 1)]
void multiply_high(uint3 threadIdx : SV_GroupThreadID)
{
    uint row = (uint)0;
    uint a = (uint)0;
    uint b = (uint)0;
    uint value = (uint)0;
    uint local = (uint)0;
    bool local_1 = (bool)0;
    bool local_2 = (bool)0;
    uint index = (uint)0;
    uint scale = (uint)0;
    uint scale_1 = (uint)0;
    uint scale_2 = (uint)0;
    uint scale_3 = (uint)0;

    uint lane = threadIdx.x;
    uint count = asuint(input.Load(uint(int(0))*4));
    {
        row = lane;
        uint2 loop_bound = uint2(4294967295u, 4294967295u);
        bool loop_init = true;
        while(true) {
            if (all(loop_bound == uint2(0u, 0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                uint _e89 = row;
                row = (_e89 + 4u);
            }
            loop_init = false;
            uint _e8 = row;
            if ((_e8 < count)) {
            } else {
                break;
            }
            uint _e10 = row;
            uint _e17 = asuint(input.Load(uint((1u + (_e10 * 2u)))*4));
            a = _e17;
            uint _e19 = row;
            uint _e26 = asuint(input.Load(uint((2u + (_e19 * 2u)))*4));
            b = _e26;
            uint _e28 = a;
            uint _e29 = b;
            uint _e31 = (_e28 & 65535u);
            uint _e32 = (_e29 & 65535u);
            uint _e34 = (_e28 >> 16u);
            uint _e35 = (_e29 >> 16u);
            uint _e39 = ((_e34 * _e32) + ((_e31 * _e32) >> 16u));
            uint _e48 = row;
            output.Store(uint((4u + (_e48 * 2u)))*4, asuint((((_e34 * _e35) + (_e39 >> 16u)) + (((_e31 * _e35) + (_e39 & 65535u)) >> 16u))));
            uint _e56 = a;
            int _e57 = int(_e56);
            uint _e58 = b;
            int _e59 = int(_e58);
            int _e61 = (_e57 & int(65535));
            int _e62 = (_e59 & int(65535));
            int _e64 = (_e57 >> 16u);
            int _e65 = (_e59 >> 16u);
            int _e72 = asint(asuint(asint(asuint(_e64) * asuint(_e62))) + asuint(int(((uint(_e61) * uint(_e62)) >> 16u))));
            uint _e82 = row;
            output.Store(uint((5u + (_e82 * 2u)))*4, asuint(uint(asint(asuint(asint(asuint(asint(asuint(_e64) * asuint(_e65))) + asuint((_e72 >> 16u)))) + asuint((asint(asuint(asint(asuint(_e61) * asuint(_e65))) + asuint((_e72 & int(65535)))) >> 16u))))));
        }
    }
    uint base = ((4u + (count * 2u)) + (lane * 10u));
    value = 1u;
    scale = ZeroValueuint();
    scale = 1073741825u;
    uint _e105 = value;
    value = (_e105 + uint(int(1)));
    uint _e109 = scale;
    uint _e110 = (_e105 * _e109);
    scale_1 = ZeroValueuint();
    scale_1 = 536870915u;
    uint _e115 = value;
    value = (_e115 + uint(int(1)));
    uint _e119 = scale_1;
    uint _e120 = (_e115 * _e119);
    uint _e122 = (_e110 & 65535u);
    uint _e123 = (_e120 & 65535u);
    uint _e125 = (_e110 >> 16u);
    uint _e126 = (_e120 >> 16u);
    uint _e130 = ((_e125 * _e123) + ((_e122 * _e123) >> 16u));
    output.Store(base*4, asuint((((_e125 * _e126) + (_e130 >> 16u)) + (((_e122 * _e126) + (_e130 & 65535u)) >> 16u))));
    scale_2 = ZeroValueuint();
    scale_2 = 1073741825u;
    uint _e145 = value;
    value = (_e145 + uint(int(1)));
    uint _e149 = scale_2;
    int _e151 = int((_e145 * _e149));
    scale_3 = ZeroValueuint();
    scale_3 = 536870915u;
    uint _e156 = value;
    value = (_e156 + uint(int(1)));
    uint _e160 = scale_3;
    int _e162 = int((_e156 * _e160));
    int _e164 = (_e151 & int(65535));
    int _e165 = (_e162 & int(65535));
    int _e167 = (_e151 >> 16u);
    int _e168 = (_e162 >> 16u);
    int _e175 = asint(asuint(asint(asuint(_e167) * asuint(_e165))) + asuint(int(((uint(_e164) * uint(_e165)) >> 16u))));
    output.Store(uint((base + 1u))*4, asuint(uint(asint(asuint(asint(asuint(asint(asuint(_e167) * asuint(_e168))) + asuint((_e175 >> 16u)))) + asuint((asint(asuint(asint(asuint(_e164) * asuint(_e168))) + asuint((_e175 & int(65535)))) >> 16u))))));
    if (((lane & 1u) == 0u)) {
        uint _e193 = value;
        value = (_e193 + uint(int(1)));
        uint _e197 = value;
        value = (_e197 + uint(int(1)));
        uint _e202 = (_e193 & 65535u);
        uint _e203 = (_e197 & 65535u);
        uint _e205 = (_e193 >> 16u);
        uint _e206 = (_e197 >> 16u);
        uint _e210 = ((_e205 * _e203) + ((_e202 * _e203) >> 16u));
        local = (((_e205 * _e206) + (_e210 >> 16u)) + (((_e202 * _e206) + (_e210 & 65535u)) >> 16u));
    } else {
        local = 0u;
    }
    uint _e222 = value;
    output.Store(uint((base + 2u))*4, asuint(_e222));
    local_1 = false;
    if (false) {
        uint _e229 = value;
        value = (_e229 + uint(int(1)));
        int _e233 = int(_e229);
        uint _e234 = value;
        value = (_e234 + uint(int(1)));
        int _e238 = int(_e234);
        int _e240 = (_e233 & int(65535));
        int _e241 = (_e238 & int(65535));
        int _e243 = (_e233 >> 16u);
        int _e244 = (_e238 >> 16u);
        int _e251 = asint(asuint(asint(asuint(_e243) * asuint(_e241))) + asuint(int(((uint(_e240) * uint(_e241)) >> 16u))));
        local_1 = (asint(asuint(asint(asuint(asint(asuint(_e243) * asuint(_e244))) + asuint((_e251 >> 16u)))) + asuint((asint(asuint(asint(asuint(_e240) * asuint(_e244))) + asuint((_e251 & int(65535)))) >> 16u))) != int(0));
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e264 = value;
        value = (_e264 + uint(int(1)));
        uint _e268 = value;
        value = (_e268 + uint(int(1)));
        uint _e273 = (_e264 & 65535u);
        uint _e274 = (_e268 & 65535u);
        uint _e276 = (_e264 >> 16u);
        uint _e277 = (_e268 >> 16u);
        uint _e281 = ((_e276 * _e274) + ((_e273 * _e274) >> 16u));
        local_2 = ((((_e276 * _e277) + (_e281 >> 16u)) + (((_e273 * _e277) + (_e281 & 65535u)) >> 16u)) != 0u);
    }
    uint _e292 = value;
    value = (_e292 + uint(int(1)));
    uint _e296 = value;
    value = (_e296 + uint(int(1)));
    uint _e300 = value;
    output.Store(uint((base + 3u))*4, asuint(_e300));
    index = 1u;
    uint _e307 = index;
    index = (_e307 + uint(int(1)));
    uint _e312 = asuint(input.Load(_e307*4));
    uint _e313 = index;
    index = (_e313 + uint(int(1)));
    uint _e318 = asuint(input.Load(_e313*4));
    uint _e320 = (_e312 & 65535u);
    uint _e321 = (_e318 & 65535u);
    uint _e323 = (_e312 >> 16u);
    uint _e324 = (_e318 >> 16u);
    uint _e328 = ((_e323 * _e321) + ((_e320 * _e321) >> 16u));
    output.Store(uint((base + 4u))*4, asuint((((_e323 * _e324) + (_e328 >> 16u)) + (((_e320 * _e324) + (_e328 & 65535u)) >> 16u))));
    uint _e341 = index;
    output.Store(uint((base + 5u))*4, asuint(_e341));
    int _e347 = naga_neg(int(1));
    int _e349 = (_e347 & int(65535));
    int _e351 = (int(1) & int(65535));
    int _e353 = (_e347 >> 16u);
    int _e354 = (int(1) >> 16u);
    int _e361 = asint(asuint(asint(asuint(_e353) * asuint(_e351))) + asuint(int(((uint(_e349) * uint(_e351)) >> 16u))));
    output.Store(uint((base + 6u))*4, asuint(uint(asint(asuint(asint(asuint(asint(asuint(_e353) * asuint(_e354))) + asuint((_e361 >> 16u)))) + asuint((asint(asuint(asint(asuint(_e349) * asuint(_e354))) + asuint((_e361 & int(65535)))) >> 16u))))));
    int _e378 = asint(asuint(naga_neg(int(2147483647))) - asuint(int(1)));
    int _e382 = asint(asuint(naga_neg(int(2147483647))) - asuint(int(1)));
    int _e384 = (_e378 & int(65535));
    int _e385 = (_e382 & int(65535));
    int _e387 = (_e378 >> 16u);
    int _e388 = (_e382 >> 16u);
    int _e395 = asint(asuint(asint(asuint(_e387) * asuint(_e385))) + asuint(int(((uint(_e384) * uint(_e385)) >> 16u))));
    output.Store(uint((base + 7u))*4, asuint(uint(asint(asuint(asint(asuint(asint(asuint(_e387) * asuint(_e388))) + asuint((_e395 >> 16u)))) + asuint((asint(asuint(asint(asuint(_e384) * asuint(_e388))) + asuint((_e395 & int(65535)))) >> 16u))))));
    uint _e411 = (4294967295u & 65535u);
    uint _e413 = (4294967295u & 65535u);
    uint _e415 = (4294967295u >> 16u);
    uint _e416 = (4294967295u >> 16u);
    uint _e420 = ((_e415 * _e413) + ((_e411 * _e413) >> 16u));
    output.Store(uint((base + 8u))*4, asuint((((_e415 * _e416) + (_e420 >> 16u)) + (((_e411 * _e416) + (_e420 & 65535u)) >> 16u))));
    uint _e435 = uint(naga_neg(int(1)));
    uint _e437 = (_e435 & 65535u);
    uint _e439 = (2u & 65535u);
    uint _e441 = (_e435 >> 16u);
    uint _e442 = (2u >> 16u);
    uint _e446 = ((_e441 * _e439) + ((_e437 * _e439) >> 16u));
    output.Store(uint((base + 9u))*4, asuint((((_e441 * _e442) + (_e446 >> 16u)) + (((_e437 * _e442) + (_e446 & 65535u)) >> 16u))));
}
