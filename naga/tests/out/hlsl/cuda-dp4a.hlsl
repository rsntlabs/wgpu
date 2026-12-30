RWByteAddressBuffer output : register(u0);
ByteAddressBuffer input : register(t1);

int naga_neg(int val) {
    return asint(-asuint(val));
}

uint ZeroValueuint() {
    return (uint)0;
}

[numthreads(4, 1, 1)]
void dp4a(uint3 threadIdx : SV_GroupThreadID)
{
    uint row = (uint)0;
    uint at = (uint)0;
    uint a = (uint)0;
    uint b = (uint)0;
    uint accumulator = (uint)0;
    uint value = (uint)0;
    uint local = (uint)0;
    bool local_1 = (bool)0;
    bool local_2 = (bool)0;
    uint index = (uint)0;
    uint scale = (uint)0;
    uint bias = (uint)0;
    uint scale_1 = (uint)0;
    uint bias_1 = (uint)0;
    uint scale_2 = (uint)0;
    uint bias_2 = (uint)0;
    uint scale_3 = (uint)0;
    uint bias_3 = (uint)0;
    uint scale_4 = (uint)0;
    uint bias_4 = (uint)0;
    uint scale_5 = (uint)0;
    uint bias_5 = (uint)0;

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
                uint _e94 = row;
                row = (_e94 + 4u);
            }
            loop_init = false;
            uint _e8 = row;
            if ((_e8 < count)) {
            } else {
                break;
            }
            uint _e10 = row;
            at = (1u + (_e10 * 3u));
            uint _e16 = at;
            uint _e18 = asuint(input.Load(_e16*4));
            a = _e18;
            uint _e20 = at;
            uint _e25 = asuint(input.Load(uint((_e20 + 1u))*4));
            b = _e25;
            uint _e27 = at;
            uint _e32 = asuint(input.Load(uint((_e27 + 2u))*4));
            accumulator = _e32;
            uint _e34 = a;
            uint _e36 = b;
            uint _e38 = accumulator;
            uint _e40 = asuint(int(_e34));
            uint _e41 = asuint(int(_e36));
            uint _e43 = asuint(dot(int4(_e40, _e40 >> 8, _e40 >> 16, _e40 >> 24) << 24 >> 24, int4(_e41, _e41 >> 8, _e41 >> 16, _e41 >> 24) << 24 >> 24));
            uint _e44 = asuint(int(_e38));
            uint _e48 = ((_e43 & 65535u) + (_e44 & 65535u));
            uint _e61 = row;
            output.Store(uint((4u + (_e61 * 2u)))*4, asuint(uint(asint(((((((_e43 >> 16u) + (_e44 >> 16u)) + (_e48 >> 16u)) & 65535u) << 16u) | (_e48 & 65535u))))));
            uint _e69 = a;
            uint _e70 = b;
            uint _e71 = accumulator;
            uint _e72 = dot(uint4(_e69, _e69 >> 8, _e69 >> 16, _e69 >> 24) << 24 >> 24, uint4(_e70, _e70 >> 8, _e70 >> 16, _e70 >> 24) << 24 >> 24);
            uint _e76 = ((_e72 & 65535u) + (_e71 & 65535u));
            uint _e87 = row;
            output.Store(uint((5u + (_e87 * 2u)))*4, asuint(((((((_e72 >> 16u) + (_e71 >> 16u)) + (_e76 >> 16u)) & 65535u) << 16u) | (_e76 & 65535u))));
        }
    }
    uint base = ((4u + (count * 2u)) + (lane * 10u));
    value = 1u;
    scale = ZeroValueuint();
    bias = ZeroValueuint();
    scale = 16909060u;
    bias = 2164195711u;
    uint _e114 = value;
    value = (_e114 + uint(int(1)));
    uint _e118 = scale;
    uint _e120 = bias;
    uint _e121 = ((_e114 * _e118) ^ _e120);
    scale_1 = ZeroValueuint();
    bias_1 = ZeroValueuint();
    scale_1 = 50661129u;
    bias_1 = 4261576960u;
    uint _e130 = value;
    value = (_e130 + uint(int(1)));
    uint _e134 = scale_1;
    uint _e136 = bias_1;
    uint _e137 = ((_e130 * _e134) ^ _e136);
    scale_2 = ZeroValueuint();
    bias_2 = ZeroValueuint();
    scale_2 = 17u;
    bias_2 = 0u;
    uint _e146 = value;
    value = (_e146 + uint(int(1)));
    uint _e150 = scale_2;
    uint _e152 = bias_2;
    uint _e156 = uint(naga_neg(int(((_e146 * _e150) ^ _e152))));
    uint _e157 = dot(uint4(_e121, _e121 >> 8, _e121 >> 16, _e121 >> 24) << 24 >> 24, uint4(_e137, _e137 >> 8, _e137 >> 16, _e137 >> 24) << 24 >> 24);
    uint _e161 = ((_e157 & 65535u) + (_e156 & 65535u));
    output.Store(base*4, asuint(((((((_e157 >> 16u) + (_e156 >> 16u)) + (_e161 >> 16u)) & 65535u) << 16u) | (_e161 & 65535u))));
    scale_3 = ZeroValueuint();
    bias_3 = ZeroValueuint();
    scale_3 = 16909060u;
    bias_3 = 2164195711u;
    uint _e182 = value;
    value = (_e182 + uint(int(1)));
    uint _e186 = scale_3;
    uint _e188 = bias_3;
    scale_4 = ZeroValueuint();
    bias_4 = ZeroValueuint();
    scale_4 = 50661129u;
    bias_4 = 4261576960u;
    uint _e199 = value;
    value = (_e199 + uint(int(1)));
    uint _e203 = scale_4;
    uint _e205 = bias_4;
    scale_5 = ZeroValueuint();
    bias_5 = ZeroValueuint();
    scale_5 = 17u;
    bias_5 = 0u;
    uint _e216 = value;
    value = (_e216 + uint(int(1)));
    uint _e220 = scale_5;
    uint _e222 = bias_5;
    uint _e226 = asuint(int(((_e182 * _e186) ^ _e188)));
    uint _e227 = asuint(int(((_e199 * _e203) ^ _e205)));
    uint _e229 = asuint(dot(int4(_e226, _e226 >> 8, _e226 >> 16, _e226 >> 24) << 24 >> 24, int4(_e227, _e227 >> 8, _e227 >> 16, _e227 >> 24) << 24 >> 24));
    uint _e230 = asuint(naga_neg(int(((_e216 * _e220) ^ _e222))));
    uint _e234 = ((_e229 & 65535u) + (_e230 & 65535u));
    output.Store(uint((base + 1u))*4, asuint(uint(asint(((((((_e229 >> 16u) + (_e230 >> 16u)) + (_e234 >> 16u)) & 65535u) << 16u) | (_e234 & 65535u))))));
    if (((lane & 1u) == 0u)) {
        uint _e255 = value;
        value = (_e255 + uint(int(1)));
        uint _e259 = value;
        value = (_e259 + uint(int(1)));
        uint _e263 = value;
        value = (_e263 + uint(int(1)));
        uint _e267 = dot(uint4(_e255, _e255 >> 8, _e255 >> 16, _e255 >> 24) << 24 >> 24, uint4(_e259, _e259 >> 8, _e259 >> 16, _e259 >> 24) << 24 >> 24);
        uint _e271 = ((_e267 & 65535u) + (_e263 & 65535u));
        local = ((((((_e267 >> 16u) + (_e263 >> 16u)) + (_e271 >> 16u)) & 65535u) << 16u) | (_e271 & 65535u));
    } else {
        local = 0u;
    }
    uint _e285 = value;
    output.Store(uint((base + 2u))*4, asuint(_e285));
    local_1 = false;
    if (false) {
        uint _e292 = value;
        value = (_e292 + uint(int(1)));
        uint _e296 = value;
        value = (_e296 + uint(int(1)));
        uint _e300 = value;
        value = (_e300 + uint(int(1)));
        uint _e304 = dot(uint4(_e292, _e292 >> 8, _e292 >> 16, _e292 >> 24) << 24 >> 24, uint4(_e296, _e296 >> 8, _e296 >> 16, _e296 >> 24) << 24 >> 24);
        uint _e308 = ((_e304 & 65535u) + (_e300 & 65535u));
        local_1 = (((((((_e304 >> 16u) + (_e300 >> 16u)) + (_e308 >> 16u)) & 65535u) << 16u) | (_e308 & 65535u)) != 0u);
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e323 = value;
        value = (_e323 + uint(int(1)));
        uint _e327 = value;
        value = (_e327 + uint(int(1)));
        uint _e331 = value;
        value = (_e331 + uint(int(1)));
        uint _e335 = dot(uint4(_e323, _e323 >> 8, _e323 >> 16, _e323 >> 24) << 24 >> 24, uint4(_e327, _e327 >> 8, _e327 >> 16, _e327 >> 24) << 24 >> 24);
        uint _e339 = ((_e335 & 65535u) + (_e331 & 65535u));
        local_2 = (((((((_e335 >> 16u) + (_e331 >> 16u)) + (_e339 >> 16u)) & 65535u) << 16u) | (_e339 & 65535u)) != 0u);
    }
    uint _e352 = value;
    value = (_e352 + uint(int(1)));
    uint _e356 = value;
    value = (_e356 + uint(int(1)));
    uint _e360 = value;
    value = (_e360 + uint(int(1)));
    uint _e364 = value;
    output.Store(uint((base + 3u))*4, asuint(_e364));
    index = 1u;
    uint _e371 = index;
    index = (_e371 + uint(int(1)));
    uint _e376 = asuint(input.Load(_e371*4));
    uint _e377 = index;
    index = (_e377 + uint(int(1)));
    uint _e382 = asuint(input.Load(_e377*4));
    uint _e383 = index;
    index = (_e383 + uint(int(1)));
    uint _e388 = asuint(input.Load(_e383*4));
    uint _e389 = dot(uint4(_e376, _e376 >> 8, _e376 >> 16, _e376 >> 24) << 24 >> 24, uint4(_e382, _e382 >> 8, _e382 >> 16, _e382 >> 24) << 24 >> 24);
    uint _e393 = ((_e389 & 65535u) + (_e388 & 65535u));
    output.Store(uint((base + 4u))*4, asuint(((((((_e389 >> 16u) + (_e388 >> 16u)) + (_e393 >> 16u)) & 65535u) << 16u) | (_e393 & 65535u))));
    uint _e408 = index;
    output.Store(uint((base + 5u))*4, asuint(_e408));
    uint _e415 = dot(uint4(4294967295u, 4294967295u >> 8, 4294967295u >> 16, 4294967295u >> 24) << 24 >> 24, uint4(4294967295u, 4294967295u >> 8, 4294967295u >> 16, 4294967295u >> 24) << 24 >> 24);
    uint _e420 = ((_e415 & 65535u) + (4294967295u & 65535u));
    output.Store(uint((base + 6u))*4, asuint(((((((_e415 >> 16u) + (4294967295u >> 16u)) + (_e420 >> 16u)) & 65535u) << 16u) | (_e420 & 65535u))));
    uint _e439 = asuint(int(2155905152u));
    uint _e440 = asuint(int(2155905152u));
    uint _e442 = asuint(dot(int4(_e439, _e439 >> 8, _e439 >> 16, _e439 >> 24) << 24 >> 24, int4(_e440, _e440 >> 8, _e440 >> 16, _e440 >> 24) << 24 >> 24));
    uint _e444 = asuint(int(2147483647));
    uint _e448 = ((_e442 & 65535u) + (_e444 & 65535u));
    output.Store(uint((base + 7u))*4, asuint(uint(asint(((((((_e442 >> 16u) + (_e444 >> 16u)) + (_e448 >> 16u)) & 65535u) << 16u) | (_e448 & 65535u))))));
    uint _e473 = asuint(int(2155905152u));
    uint _e474 = asuint(int(2139062143u));
    uint _e476 = asuint(dot(int4(_e473, _e473 >> 8, _e473 >> 16, _e473 >> 24) << 24 >> 24, int4(_e474, _e474 >> 8, _e474 >> 16, _e474 >> 24) << 24 >> 24));
    uint _e477 = asuint(asint(asuint(naga_neg(int(2147483647))) - asuint(int(1))));
    uint _e481 = ((_e476 & 65535u) + (_e477 & 65535u));
    output.Store(uint((base + 8u))*4, asuint(uint(asint(((((((_e476 >> 16u) + (_e477 >> 16u)) + (_e481 >> 16u)) & 65535u) << 16u) | (_e481 & 65535u))))));
    uint _e500 = dot(uint4(16843009u, 16843009u >> 8, 16843009u >> 16, 16843009u >> 24) << 24 >> 24, uint4(16843009u, 16843009u >> 8, 16843009u >> 16, 16843009u >> 24) << 24 >> 24);
    uint _e505 = ((_e500 & 65535u) + (65535u & 65535u));
    output.Store(uint((base + 9u))*4, asuint(((((((_e500 >> 16u) + (65535u >> 16u)) + (_e505 >> 16u)) & 65535u) << 16u) | (_e505 & 65535u))));
}
