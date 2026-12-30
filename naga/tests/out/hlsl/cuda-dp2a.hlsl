RWByteAddressBuffer output : register(u0);
ByteAddressBuffer input : register(t1);

int naga_extractBits(
    int e,
    uint offset,
    uint count
) {
    uint w = 32;
    uint o = min(offset, w);
    uint c = min(count, w - o);
    return (c == 0 ? 0 : (e << (w - c - o)) >> (w - c));
}
uint naga_extractBits(
    uint e,
    uint offset,
    uint count
) {
    uint w = 32;
    uint o = min(offset, w);
    uint c = min(count, w - o);
    return (c == 0 ? 0 : (e << (w - c - o)) >> (w - c));
}
int naga_neg(int val) {
    return asint(-asuint(val));
}

uint ZeroValueuint() {
    return (uint)0;
}

[numthreads(4, 1, 1)]
void dp2a(uint3 threadIdx : SV_GroupThreadID)
{
    uint row = (uint)0;
    uint at = (uint)0;
    uint a = (uint)0;
    uint b = (uint)0;
    uint accumulator = (uint)0;
    uint base = (uint)0;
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
    uint scale_6 = (uint)0;
    uint bias_6 = (uint)0;
    uint scale_7 = (uint)0;
    uint bias_7 = (uint)0;
    uint scale_8 = (uint)0;
    uint bias_8 = (uint)0;
    uint scale_9 = (uint)0;
    uint bias_9 = (uint)0;
    uint scale_10 = (uint)0;
    uint bias_10 = (uint)0;
    uint scale_11 = (uint)0;
    uint bias_11 = (uint)0;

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
                uint _e200 = row;
                row = (_e200 + 4u);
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
            uint _e34 = row;
            base = (4u + (_e34 * 4u));
            uint _e40 = a;
            int _e41 = int(_e40);
            uint _e42 = b;
            int _e43 = int(_e42);
            uint _e44 = accumulator;
            uint _e61 = asuint(asint(asuint(asint(asuint(int(0)) + asuint(asint(asuint(naga_extractBits(_e41, 0u, 16u)) * asuint(naga_extractBits(_e43, 0u, 8u)))))) + asuint(asint(asuint(naga_extractBits(_e41, 16u, 16u)) * asuint(naga_extractBits(_e43, 8u, 8u))))));
            uint _e62 = asuint(int(_e44));
            uint _e66 = ((_e61 & 65535u) + (_e62 & 65535u));
            uint _e79 = base;
            output.Store(_e79*4, asuint(uint(asint(((((((_e61 >> 16u) + (_e62 >> 16u)) + (_e66 >> 16u)) & 65535u) << 16u) | (_e66 & 65535u))))));
            uint _e82 = a;
            int _e83 = int(_e82);
            uint _e84 = b;
            int _e85 = int(_e84);
            uint _e86 = accumulator;
            uint _e103 = asuint(asint(asuint(asint(asuint(int(0)) + asuint(asint(asuint(naga_extractBits(_e83, 0u, 16u)) * asuint(naga_extractBits(_e85, 16u, 8u)))))) + asuint(asint(asuint(naga_extractBits(_e83, 16u, 16u)) * asuint(naga_extractBits(_e85, 24u, 8u))))));
            uint _e104 = asuint(int(_e86));
            uint _e108 = ((_e103 & 65535u) + (_e104 & 65535u));
            uint _e121 = base;
            output.Store(uint((_e121 + 1u))*4, asuint(uint(asint(((((((_e103 >> 16u) + (_e104 >> 16u)) + (_e108 >> 16u)) & 65535u) << 16u) | (_e108 & 65535u))))));
            uint _e126 = a;
            uint _e127 = b;
            uint _e128 = accumulator;
            uint _e143 = ((0u + (naga_extractBits(_e126, 0u, 16u) * naga_extractBits(_e127, 0u, 8u))) + (naga_extractBits(_e126, 16u, 16u) * naga_extractBits(_e127, 8u, 8u)));
            uint _e147 = ((_e143 & 65535u) + (_e128 & 65535u));
            uint _e158 = base;
            output.Store(uint((_e158 + 2u))*4, asuint(((((((_e143 >> 16u) + (_e128 >> 16u)) + (_e147 >> 16u)) & 65535u) << 16u) | (_e147 & 65535u))));
            uint _e163 = a;
            uint _e164 = b;
            uint _e165 = accumulator;
            uint _e180 = ((0u + (naga_extractBits(_e163, 0u, 16u) * naga_extractBits(_e164, 16u, 8u))) + (naga_extractBits(_e163, 16u, 16u) * naga_extractBits(_e164, 24u, 8u)));
            uint _e184 = ((_e180 & 65535u) + (_e165 & 65535u));
            uint _e195 = base;
            output.Store(uint((_e195 + 3u))*4, asuint(((((((_e180 >> 16u) + (_e165 >> 16u)) + (_e184 >> 16u)) & 65535u) << 16u) | (_e184 & 65535u))));
        }
    }
    uint base_1 = ((4u + (count * 4u)) + (lane * 12u));
    value = 1u;
    scale = ZeroValueuint();
    bias = ZeroValueuint();
    scale = 16909060u;
    bias = 2164195711u;
    uint _e220 = value;
    value = (_e220 + uint(int(1)));
    uint _e224 = scale;
    uint _e226 = bias;
    uint _e227 = ((_e220 * _e224) ^ _e226);
    scale_1 = ZeroValueuint();
    bias_1 = ZeroValueuint();
    scale_1 = 50661129u;
    bias_1 = 4261576960u;
    uint _e236 = value;
    value = (_e236 + uint(int(1)));
    uint _e240 = scale_1;
    uint _e242 = bias_1;
    uint _e243 = ((_e236 * _e240) ^ _e242);
    scale_2 = ZeroValueuint();
    bias_2 = ZeroValueuint();
    scale_2 = 17u;
    bias_2 = 0u;
    uint _e252 = value;
    value = (_e252 + uint(int(1)));
    uint _e256 = scale_2;
    uint _e258 = bias_2;
    uint _e262 = uint(naga_neg(int(((_e252 * _e256) ^ _e258))));
    uint _e277 = ((0u + (naga_extractBits(_e227, 0u, 16u) * naga_extractBits(_e243, 0u, 8u))) + (naga_extractBits(_e227, 16u, 16u) * naga_extractBits(_e243, 8u, 8u)));
    uint _e281 = ((_e277 & 65535u) + (_e262 & 65535u));
    output.Store(base_1*4, asuint(((((((_e277 >> 16u) + (_e262 >> 16u)) + (_e281 >> 16u)) & 65535u) << 16u) | (_e281 & 65535u))));
    scale_3 = ZeroValueuint();
    bias_3 = ZeroValueuint();
    scale_3 = 16909060u;
    bias_3 = 2164195711u;
    uint _e302 = value;
    value = (_e302 + uint(int(1)));
    uint _e306 = scale_3;
    uint _e308 = bias_3;
    uint _e309 = ((_e302 * _e306) ^ _e308);
    scale_4 = ZeroValueuint();
    bias_4 = ZeroValueuint();
    scale_4 = 50661129u;
    bias_4 = 4261576960u;
    uint _e318 = value;
    value = (_e318 + uint(int(1)));
    uint _e322 = scale_4;
    uint _e324 = bias_4;
    uint _e325 = ((_e318 * _e322) ^ _e324);
    scale_5 = ZeroValueuint();
    bias_5 = ZeroValueuint();
    scale_5 = 17u;
    bias_5 = 0u;
    uint _e334 = value;
    value = (_e334 + uint(int(1)));
    uint _e338 = scale_5;
    uint _e340 = bias_5;
    uint _e344 = uint(naga_neg(int(((_e334 * _e338) ^ _e340))));
    uint _e359 = ((0u + (naga_extractBits(_e309, 0u, 16u) * naga_extractBits(_e325, 16u, 8u))) + (naga_extractBits(_e309, 16u, 16u) * naga_extractBits(_e325, 24u, 8u)));
    uint _e363 = ((_e359 & 65535u) + (_e344 & 65535u));
    output.Store(uint((base_1 + 1u))*4, asuint(((((((_e359 >> 16u) + (_e344 >> 16u)) + (_e363 >> 16u)) & 65535u) << 16u) | (_e363 & 65535u))));
    scale_6 = ZeroValueuint();
    bias_6 = ZeroValueuint();
    scale_6 = 16909060u;
    bias_6 = 2164195711u;
    uint _e386 = value;
    value = (_e386 + uint(int(1)));
    uint _e390 = scale_6;
    uint _e392 = bias_6;
    int _e394 = int(((_e386 * _e390) ^ _e392));
    scale_7 = ZeroValueuint();
    bias_7 = ZeroValueuint();
    scale_7 = 50661129u;
    bias_7 = 4261576960u;
    uint _e403 = value;
    value = (_e403 + uint(int(1)));
    uint _e407 = scale_7;
    uint _e409 = bias_7;
    int _e411 = int(((_e403 * _e407) ^ _e409));
    scale_8 = ZeroValueuint();
    bias_8 = ZeroValueuint();
    scale_8 = 17u;
    bias_8 = 0u;
    uint _e420 = value;
    value = (_e420 + uint(int(1)));
    uint _e424 = scale_8;
    uint _e426 = bias_8;
    uint _e445 = asuint(asint(asuint(asint(asuint(int(0)) + asuint(asint(asuint(naga_extractBits(_e394, 0u, 16u)) * asuint(naga_extractBits(_e411, 0u, 8u)))))) + asuint(asint(asuint(naga_extractBits(_e394, 16u, 16u)) * asuint(naga_extractBits(_e411, 8u, 8u))))));
    uint _e446 = asuint(naga_neg(int(((_e420 * _e424) ^ _e426))));
    uint _e450 = ((_e445 & 65535u) + (_e446 & 65535u));
    output.Store(uint((base_1 + 2u))*4, asuint(uint(asint(((((((_e445 >> 16u) + (_e446 >> 16u)) + (_e450 >> 16u)) & 65535u) << 16u) | (_e450 & 65535u))))));
    scale_9 = ZeroValueuint();
    bias_9 = ZeroValueuint();
    scale_9 = 16909060u;
    bias_9 = 2164195711u;
    uint _e475 = value;
    value = (_e475 + uint(int(1)));
    uint _e479 = scale_9;
    uint _e481 = bias_9;
    int _e483 = int(((_e475 * _e479) ^ _e481));
    scale_10 = ZeroValueuint();
    bias_10 = ZeroValueuint();
    scale_10 = 50661129u;
    bias_10 = 4261576960u;
    uint _e492 = value;
    value = (_e492 + uint(int(1)));
    uint _e496 = scale_10;
    uint _e498 = bias_10;
    int _e500 = int(((_e492 * _e496) ^ _e498));
    scale_11 = ZeroValueuint();
    bias_11 = ZeroValueuint();
    scale_11 = 17u;
    bias_11 = 0u;
    uint _e509 = value;
    value = (_e509 + uint(int(1)));
    uint _e513 = scale_11;
    uint _e515 = bias_11;
    uint _e534 = asuint(asint(asuint(asint(asuint(int(0)) + asuint(asint(asuint(naga_extractBits(_e483, 0u, 16u)) * asuint(naga_extractBits(_e500, 16u, 8u)))))) + asuint(asint(asuint(naga_extractBits(_e483, 16u, 16u)) * asuint(naga_extractBits(_e500, 24u, 8u))))));
    uint _e535 = asuint(naga_neg(int(((_e509 * _e513) ^ _e515))));
    uint _e539 = ((_e534 & 65535u) + (_e535 & 65535u));
    output.Store(uint((base_1 + 3u))*4, asuint(uint(asint(((((((_e534 >> 16u) + (_e535 >> 16u)) + (_e539 >> 16u)) & 65535u) << 16u) | (_e539 & 65535u))))));
    if (((lane & 1u) == 0u)) {
        uint _e560 = value;
        value = (_e560 + uint(int(1)));
        uint _e564 = value;
        value = (_e564 + uint(int(1)));
        uint _e568 = value;
        value = (_e568 + uint(int(1)));
        uint _e586 = ((0u + (naga_extractBits(_e560, 0u, 16u) * naga_extractBits(_e564, 0u, 8u))) + (naga_extractBits(_e560, 16u, 16u) * naga_extractBits(_e564, 8u, 8u)));
        uint _e590 = ((_e586 & 65535u) + (_e568 & 65535u));
        local = ((((((_e586 >> 16u) + (_e568 >> 16u)) + (_e590 >> 16u)) & 65535u) << 16u) | (_e590 & 65535u));
    } else {
        local = 0u;
    }
    uint _e604 = value;
    output.Store(uint((base_1 + 4u))*4, asuint(_e604));
    local_1 = false;
    if (false) {
        uint _e611 = value;
        value = (_e611 + uint(int(1)));
        uint _e615 = value;
        value = (_e615 + uint(int(1)));
        uint _e619 = value;
        value = (_e619 + uint(int(1)));
        uint _e637 = ((0u + (naga_extractBits(_e611, 0u, 16u) * naga_extractBits(_e615, 16u, 8u))) + (naga_extractBits(_e611, 16u, 16u) * naga_extractBits(_e615, 24u, 8u)));
        uint _e641 = ((_e637 & 65535u) + (_e619 & 65535u));
        local_1 = (((((((_e637 >> 16u) + (_e619 >> 16u)) + (_e641 >> 16u)) & 65535u) << 16u) | (_e641 & 65535u)) != 0u);
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e656 = value;
        value = (_e656 + uint(int(1)));
        uint _e660 = value;
        value = (_e660 + uint(int(1)));
        uint _e664 = value;
        value = (_e664 + uint(int(1)));
        uint _e682 = ((0u + (naga_extractBits(_e656, 0u, 16u) * naga_extractBits(_e660, 0u, 8u))) + (naga_extractBits(_e656, 16u, 16u) * naga_extractBits(_e660, 8u, 8u)));
        uint _e686 = ((_e682 & 65535u) + (_e664 & 65535u));
        local_2 = (((((((_e682 >> 16u) + (_e664 >> 16u)) + (_e686 >> 16u)) & 65535u) << 16u) | (_e686 & 65535u)) != 0u);
    }
    uint _e699 = value;
    value = (_e699 + uint(int(1)));
    uint _e703 = value;
    value = (_e703 + uint(int(1)));
    uint _e707 = value;
    value = (_e707 + uint(int(1)));
    uint _e711 = value;
    output.Store(uint((base_1 + 5u))*4, asuint(_e711));
    index = 1u;
    uint _e718 = index;
    index = (_e718 + uint(int(1)));
    uint _e723 = asuint(input.Load(_e718*4));
    uint _e724 = index;
    index = (_e724 + uint(int(1)));
    uint _e729 = asuint(input.Load(_e724*4));
    uint _e730 = index;
    index = (_e730 + uint(int(1)));
    uint _e735 = asuint(input.Load(_e730*4));
    uint _e750 = ((0u + (naga_extractBits(_e723, 0u, 16u) * naga_extractBits(_e729, 0u, 8u))) + (naga_extractBits(_e723, 16u, 16u) * naga_extractBits(_e729, 8u, 8u)));
    uint _e754 = ((_e750 & 65535u) + (_e735 & 65535u));
    output.Store(uint((base_1 + 6u))*4, asuint(((((((_e750 >> 16u) + (_e735 >> 16u)) + (_e754 >> 16u)) & 65535u) << 16u) | (_e754 & 65535u))));
    uint _e769 = index;
    output.Store(uint((base_1 + 7u))*4, asuint(_e769));
    uint _e790 = ((0u + (naga_extractBits(4294967295u, 0u, 16u) * naga_extractBits(4294967295u, 0u, 8u))) + (naga_extractBits(4294967295u, 16u, 16u) * naga_extractBits(4294967295u, 8u, 8u)));
    uint _e795 = ((_e790 & 65535u) + (4294967295u & 65535u));
    output.Store(uint((base_1 + 8u))*4, asuint(((((((_e790 >> 16u) + (4294967295u >> 16u)) + (_e795 >> 16u)) & 65535u) << 16u) | (_e795 & 65535u))));
    uint _e826 = ((0u + (naga_extractBits(4294967295u, 0u, 16u) * naga_extractBits(4294967295u, 16u, 8u))) + (naga_extractBits(4294967295u, 16u, 16u) * naga_extractBits(4294967295u, 24u, 8u)));
    uint _e831 = ((_e826 & 65535u) + (4294967295u & 65535u));
    output.Store(uint((base_1 + 9u))*4, asuint(((((((_e826 >> 16u) + (4294967295u >> 16u)) + (_e831 >> 16u)) & 65535u) << 16u) | (_e831 & 65535u))));
    int _e847 = int(2147516416u);
    int _e849 = int(2155905152u);
    uint _e865 = asuint(asint(asuint(asint(asuint(int(0)) + asuint(asint(asuint(naga_extractBits(_e847, 0u, 16u)) * asuint(naga_extractBits(_e849, 0u, 8u)))))) + asuint(asint(asuint(naga_extractBits(_e847, 16u, 16u)) * asuint(naga_extractBits(_e849, 8u, 8u))))));
    uint _e867 = asuint(int(2147483647));
    uint _e871 = ((_e865 & 65535u) + (_e867 & 65535u));
    output.Store(uint((base_1 + 10u))*4, asuint(uint(asint(((((((_e865 >> 16u) + (_e867 >> 16u)) + (_e871 >> 16u)) & 65535u) << 16u) | (_e871 & 65535u))))));
    int _e889 = int(2147516416u);
    int _e891 = int(2139062143u);
    uint _e911 = asuint(asint(asuint(asint(asuint(int(0)) + asuint(asint(asuint(naga_extractBits(_e889, 0u, 16u)) * asuint(naga_extractBits(_e891, 16u, 8u)))))) + asuint(asint(asuint(naga_extractBits(_e889, 16u, 16u)) * asuint(naga_extractBits(_e891, 24u, 8u))))));
    uint _e912 = asuint(asint(asuint(naga_neg(int(2147483647))) - asuint(int(1))));
    uint _e916 = ((_e911 & 65535u) + (_e912 & 65535u));
    output.Store(uint((base_1 + 11u))*4, asuint(uint(asint(((((((_e911 >> 16u) + (_e912 >> 16u)) + (_e916 >> 16u)) & 65535u) << 16u) | (_e916 & 65535u))))));
}
