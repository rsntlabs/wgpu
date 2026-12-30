RWByteAddressBuffer output : register(u0);
ByteAddressBuffer input : register(t1);

uint ZeroValueuint() {
    return (uint)0;
}

[numthreads(64, 1, 1)]
void packed_unsigned_saturating(uint3 threadIdx : SV_GroupThreadID)
{
    uint row = (uint)0;
    uint a = (uint)0;
    uint b = (uint)0;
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
                uint _e164 = row;
                row = (_e164 + 64u);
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
            uint _e28 = row;
            base = (4u + (_e28 * 4u));
            uint _e34 = a;
            uint _e35 = b;
            uint _e52 = base;
            output.Store(_e52*4, asuint(((min(((_e34 & 65535u) + (_e35 & 65535u)), 65535u) & 65535u) | ((min((((_e34 >> 16u) & 65535u) + ((_e35 >> 16u) & 65535u)), 65535u) & 65535u) << 16u))));
            uint _e55 = a;
            uint _e56 = b;
            uint _e93 = base;
            output.Store(uint((_e93 + 1u))*4, asuint(((((min(((_e55 & 255u) + (_e56 & 255u)), 255u) & 255u) | ((min((((_e55 >> 8u) & 255u) + ((_e56 >> 8u) & 255u)), 255u) & 255u) << 8u)) | ((min((((_e55 >> 16u) & 255u) + ((_e56 >> 16u) & 255u)), 255u) & 255u) << 16u)) | ((min((((_e55 >> 24u) & 255u) + ((_e56 >> 24u) & 255u)), 255u) & 255u) << 24u))));
            uint _e98 = a;
            uint _e99 = b;
            uint _e102 = (_e99 & 65535u);
            uint _e110 = ((_e99 >> 16u) & 65535u);
            uint _e116 = base;
            output.Store(uint((_e116 + 2u))*4, asuint((((max((_e98 & 65535u), _e102) - _e102) & 65535u) | (((max(((_e98 >> 16u) & 65535u), _e110) - _e110) & 65535u) << 16u))));
            uint _e121 = a;
            uint _e122 = b;
            uint _e125 = (_e122 & 255u);
            uint _e133 = ((_e122 >> 8u) & 255u);
            uint _e143 = ((_e122 >> 16u) & 255u);
            uint _e153 = ((_e122 >> 24u) & 255u);
            uint _e159 = base;
            output.Store(uint((_e159 + 3u))*4, asuint((((((max((_e121 & 255u), _e125) - _e125) & 255u) | (((max(((_e121 >> 8u) & 255u), _e133) - _e133) & 255u) << 8u)) | (((max(((_e121 >> 16u) & 255u), _e143) - _e143) & 255u) << 16u)) | (((max(((_e121 >> 24u) & 255u), _e153) - _e153) & 255u) << 24u))));
        }
    }
    uint base_1 = ((4u + (count * 4u)) + (lane * 12u));
    value = 1u;
    scale = ZeroValueuint();
    bias = ZeroValueuint();
    scale = 16909060u;
    bias = 2164195711u;
    uint _e184 = value;
    value = (_e184 + uint(int(1)));
    uint _e188 = scale;
    uint _e190 = bias;
    uint _e191 = ((_e184 * _e188) ^ _e190);
    scale_1 = ZeroValueuint();
    bias_1 = ZeroValueuint();
    scale_1 = 50661129u;
    bias_1 = 4261576960u;
    uint _e200 = value;
    value = (_e200 + uint(int(1)));
    uint _e204 = scale_1;
    uint _e206 = bias_1;
    uint _e207 = ((_e200 * _e204) ^ _e206);
    output.Store(base_1*4, asuint(((min(((_e191 & 65535u) + (_e207 & 65535u)), 65535u) & 65535u) | ((min((((_e191 >> 16u) & 65535u) + ((_e207 >> 16u) & 65535u)), 65535u) & 65535u) << 16u))));
    scale_2 = ZeroValueuint();
    bias_2 = ZeroValueuint();
    scale_2 = 16909060u;
    bias_2 = 2164195711u;
    uint _e234 = value;
    value = (_e234 + uint(int(1)));
    uint _e238 = scale_2;
    uint _e240 = bias_2;
    uint _e241 = ((_e234 * _e238) ^ _e240);
    scale_3 = ZeroValueuint();
    bias_3 = ZeroValueuint();
    scale_3 = 50661129u;
    bias_3 = 4261576960u;
    uint _e250 = value;
    value = (_e250 + uint(int(1)));
    uint _e254 = scale_3;
    uint _e256 = bias_3;
    uint _e257 = ((_e250 * _e254) ^ _e256);
    output.Store(uint((base_1 + 1u))*4, asuint(((((min(((_e241 & 255u) + (_e257 & 255u)), 255u) & 255u) | ((min((((_e241 >> 8u) & 255u) + ((_e257 >> 8u) & 255u)), 255u) & 255u) << 8u)) | ((min((((_e241 >> 16u) & 255u) + ((_e257 >> 16u) & 255u)), 255u) & 255u) << 16u)) | ((min((((_e241 >> 24u) & 255u) + ((_e257 >> 24u) & 255u)), 255u) & 255u) << 24u))));
    scale_4 = ZeroValueuint();
    bias_4 = ZeroValueuint();
    scale_4 = 16909060u;
    bias_4 = 2164195711u;
    uint _e306 = value;
    value = (_e306 + uint(int(1)));
    uint _e310 = scale_4;
    uint _e312 = bias_4;
    uint _e313 = ((_e306 * _e310) ^ _e312);
    scale_5 = ZeroValueuint();
    bias_5 = ZeroValueuint();
    scale_5 = 50661129u;
    bias_5 = 4261576960u;
    uint _e322 = value;
    value = (_e322 + uint(int(1)));
    uint _e326 = scale_5;
    uint _e328 = bias_5;
    uint _e329 = ((_e322 * _e326) ^ _e328);
    uint _e332 = (_e329 & 65535u);
    uint _e340 = ((_e329 >> 16u) & 65535u);
    output.Store(uint((base_1 + 2u))*4, asuint((((max((_e313 & 65535u), _e332) - _e332) & 65535u) | (((max(((_e313 >> 16u) & 65535u), _e340) - _e340) & 65535u) << 16u))));
    scale_6 = ZeroValueuint();
    bias_6 = ZeroValueuint();
    scale_6 = 16909060u;
    bias_6 = 2164195711u;
    uint _e358 = value;
    value = (_e358 + uint(int(1)));
    uint _e362 = scale_6;
    uint _e364 = bias_6;
    uint _e365 = ((_e358 * _e362) ^ _e364);
    scale_7 = ZeroValueuint();
    bias_7 = ZeroValueuint();
    scale_7 = 50661129u;
    bias_7 = 4261576960u;
    uint _e374 = value;
    value = (_e374 + uint(int(1)));
    uint _e378 = scale_7;
    uint _e380 = bias_7;
    uint _e381 = ((_e374 * _e378) ^ _e380);
    uint _e384 = (_e381 & 255u);
    uint _e392 = ((_e381 >> 8u) & 255u);
    uint _e402 = ((_e381 >> 16u) & 255u);
    uint _e412 = ((_e381 >> 24u) & 255u);
    output.Store(uint((base_1 + 3u))*4, asuint((((((max((_e365 & 255u), _e384) - _e384) & 255u) | (((max(((_e365 >> 8u) & 255u), _e392) - _e392) & 255u) << 8u)) | (((max(((_e365 >> 16u) & 255u), _e402) - _e402) & 255u) << 16u)) | (((max(((_e365 >> 24u) & 255u), _e412) - _e412) & 255u) << 24u))));
    if (((lane & 1u) == 0u)) {
        uint _e426 = value;
        value = (_e426 + uint(int(1)));
        uint _e430 = value;
        value = (_e430 + uint(int(1)));
        local = ((min(((_e426 & 65535u) + (_e430 & 65535u)), 65535u) & 65535u) | ((min((((_e426 >> 16u) & 65535u) + ((_e430 >> 16u) & 65535u)), 65535u) & 65535u) << 16u));
    } else {
        local = 0u;
    }
    uint _e453 = value;
    output.Store(uint((base_1 + 4u))*4, asuint(_e453));
    local_1 = false;
    if (false) {
        uint _e460 = value;
        value = (_e460 + uint(int(1)));
        uint _e464 = value;
        value = (_e464 + uint(int(1)));
        uint _e470 = (_e464 & 65535u);
        uint _e478 = ((_e464 >> 16u) & 65535u);
        local_1 = ((((max((_e460 & 65535u), _e470) - _e470) & 65535u) | (((max(((_e460 >> 16u) & 65535u), _e478) - _e478) & 65535u) << 16u)) != 0u);
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e488 = value;
        value = (_e488 + uint(int(1)));
        uint _e492 = value;
        value = (_e492 + uint(int(1)));
        local_2 = (((((min(((_e488 & 255u) + (_e492 & 255u)), 255u) & 255u) | ((min((((_e488 >> 8u) & 255u) + ((_e492 >> 8u) & 255u)), 255u) & 255u) << 8u)) | ((min((((_e488 >> 16u) & 255u) + ((_e492 >> 16u) & 255u)), 255u) & 255u) << 16u)) | ((min((((_e488 >> 24u) & 255u) + ((_e492 >> 24u) & 255u)), 255u) & 255u) << 24u)) != 0u);
    }
    uint _e534 = value;
    value = (_e534 + uint(int(1)));
    uint _e538 = value;
    value = (_e538 + uint(int(1)));
    uint _e542 = value;
    output.Store(uint((base_1 + 5u))*4, asuint(_e542));
    index = 1u;
    uint _e549 = index;
    index = (_e549 + uint(int(1)));
    uint _e554 = asuint(input.Load(_e549*4));
    uint _e555 = index;
    index = (_e555 + uint(int(1)));
    uint _e560 = asuint(input.Load(_e555*4));
    uint _e563 = (_e560 & 255u);
    uint _e571 = ((_e560 >> 8u) & 255u);
    uint _e581 = ((_e560 >> 16u) & 255u);
    uint _e591 = ((_e560 >> 24u) & 255u);
    output.Store(uint((base_1 + 6u))*4, asuint((((((max((_e554 & 255u), _e563) - _e563) & 255u) | (((max(((_e554 >> 8u) & 255u), _e571) - _e571) & 255u) << 8u)) | (((max(((_e554 >> 16u) & 255u), _e581) - _e581) & 255u) << 16u)) | (((max(((_e554 >> 24u) & 255u), _e591) - _e591) & 255u) << 24u))));
    uint _e601 = index;
    output.Store(uint((base_1 + 7u))*4, asuint(_e601));
    output.Store(uint((base_1 + 8u))*4, asuint(((min(((4294967295u & 65535u) + (65537u & 65535u)), 65535u) & 65535u) | ((min((((4294967295u >> 16u) & 65535u) + ((65537u >> 16u) & 65535u)), 65535u) & 65535u) << 16u))));
    output.Store(uint((base_1 + 9u))*4, asuint(((((min(((4294967295u & 255u) + (16843009u & 255u)), 255u) & 255u) | ((min((((4294967295u >> 8u) & 255u) + ((16843009u >> 8u) & 255u)), 255u) & 255u) << 8u)) | ((min((((4294967295u >> 16u) & 255u) + ((16843009u >> 16u) & 255u)), 255u) & 255u) << 16u)) | ((min((((4294967295u >> 24u) & 255u) + ((16843009u >> 24u) & 255u)), 255u) & 255u) << 24u))));
    uint _e674 = (65537u & 65535u);
    uint _e682 = ((65537u >> 16u) & 65535u);
    output.Store(uint((base_1 + 10u))*4, asuint((((max((0u & 65535u), _e674) - _e674) & 65535u) | (((max(((0u >> 16u) & 65535u), _e682) - _e682) & 65535u) << 16u))));
    uint _e696 = (16843009u & 255u);
    uint _e704 = ((16843009u >> 8u) & 255u);
    uint _e714 = ((16843009u >> 16u) & 255u);
    uint _e724 = ((16843009u >> 24u) & 255u);
    output.Store(uint((base_1 + 11u))*4, asuint((((((max((0u & 255u), _e696) - _e696) & 255u) | (((max(((0u >> 8u) & 255u), _e704) - _e704) & 255u) << 8u)) | (((max(((0u >> 16u) & 255u), _e714) - _e714) & 255u) << 16u)) | (((max(((0u >> 24u) & 255u), _e724) - _e724) & 255u) << 24u))));
}
