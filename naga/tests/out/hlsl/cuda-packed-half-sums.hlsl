RWByteAddressBuffer output : register(u0);
ByteAddressBuffer input : register(t1);

uint ZeroValueuint() {
    return (uint)0;
}

[numthreads(64, 1, 1)]
void packed_half_sums(uint3 threadIdx : SV_GroupThreadID)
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
    uint bias = (uint)0;
    uint scale_1 = (uint)0;
    uint bias_1 = (uint)0;
    uint scale_2 = (uint)0;
    uint bias_2 = (uint)0;
    uint scale_3 = (uint)0;
    uint bias_3 = (uint)0;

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
                uint _e101 = row;
                row = (_e101 + 64u);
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
            uint _e47 = row;
            output.Store(uint((4u + (_e47 * 2u)))*4, asuint((((((_e28 & 65535u) + (_e29 & 65535u)) >> 1u) & 65535u) | ((((((_e28 >> 16u) & 65535u) + ((_e29 >> 16u) & 65535u)) >> 1u) & 65535u) << 16u))));
            uint _e55 = a;
            uint _e56 = b;
            uint _e94 = row;
            output.Store(uint((5u + (_e94 * 2u)))*4, asuint((((((((_e55 & 255u) + (_e56 & 255u)) >> 1u) & 255u) | ((((((_e55 >> 8u) & 255u) + ((_e56 >> 8u) & 255u)) >> 1u) & 255u) << 8u)) | ((((((_e55 >> 16u) & 255u) + ((_e56 >> 16u) & 255u)) >> 1u) & 255u) << 16u)) | ((((((_e55 >> 24u) & 255u) + ((_e56 >> 24u) & 255u)) >> 1u) & 255u) << 24u))));
        }
    }
    uint base = ((4u + (count * 2u)) + (lane * 13u));
    value = 1u;
    scale = ZeroValueuint();
    bias = ZeroValueuint();
    scale = 16909060u;
    bias = 2164195711u;
    uint _e121 = value;
    value = (_e121 + uint(int(1)));
    uint _e125 = scale;
    uint _e127 = bias;
    uint _e128 = ((_e121 * _e125) ^ _e127);
    scale_1 = ZeroValueuint();
    bias_1 = ZeroValueuint();
    scale_1 = 50661129u;
    bias_1 = 4261576960u;
    uint _e137 = value;
    value = (_e137 + uint(int(1)));
    uint _e141 = scale_1;
    uint _e143 = bias_1;
    uint _e144 = ((_e137 * _e141) ^ _e143);
    output.Store(base*4, asuint((((((_e128 & 65535u) + (_e144 & 65535u)) >> 1u) & 65535u) | ((((((_e128 >> 16u) & 65535u) + ((_e144 >> 16u) & 65535u)) >> 1u) & 65535u) << 16u))));
    scale_2 = ZeroValueuint();
    bias_2 = ZeroValueuint();
    scale_2 = 16909060u;
    bias_2 = 2164195711u;
    uint _e172 = value;
    value = (_e172 + uint(int(1)));
    uint _e176 = scale_2;
    uint _e178 = bias_2;
    uint _e179 = ((_e172 * _e176) ^ _e178);
    scale_3 = ZeroValueuint();
    bias_3 = ZeroValueuint();
    scale_3 = 50661129u;
    bias_3 = 4261576960u;
    uint _e188 = value;
    value = (_e188 + uint(int(1)));
    uint _e192 = scale_3;
    uint _e194 = bias_3;
    uint _e195 = ((_e188 * _e192) ^ _e194);
    output.Store(uint((base + 1u))*4, asuint((((((((_e179 & 255u) + (_e195 & 255u)) >> 1u) & 255u) | ((((((_e179 >> 8u) & 255u) + ((_e195 >> 8u) & 255u)) >> 1u) & 255u) << 8u)) | ((((((_e179 >> 16u) & 255u) + ((_e195 >> 16u) & 255u)) >> 1u) & 255u) << 16u)) | ((((((_e179 >> 24u) & 255u) + ((_e195 >> 24u) & 255u)) >> 1u) & 255u) << 24u))));
    uint _e237 = value;
    value = (_e237 + uint(int(1)));
    uint _e258 = (((((_e237 & 65535u) + (1u & 65535u)) >> 1u) & 65535u) | ((((((_e237 >> 16u) & 65535u) + ((1u >> 16u) & 65535u)) >> 1u) & 65535u) << 16u));
    output.Store(uint((base + 2u))*4, asuint((((((_e258 & 65535u) + (1u & 65535u)) >> 1u) & 65535u) | ((((((_e258 >> 16u) & 65535u) + ((1u >> 16u) & 65535u)) >> 1u) & 65535u) << 16u))));
    uint _e281 = value;
    output.Store(uint((base + 3u))*4, asuint(_e281));
    if (((lane & 1u) == 0u)) {
        uint _e290 = value;
        value = (_e290 + uint(int(1)));
        uint _e294 = value;
        value = (_e294 + uint(int(1)));
        local = (((((((_e290 & 255u) + (_e294 & 255u)) >> 1u) & 255u) | ((((((_e290 >> 8u) & 255u) + ((_e294 >> 8u) & 255u)) >> 1u) & 255u) << 8u)) | ((((((_e290 >> 16u) & 255u) + ((_e294 >> 16u) & 255u)) >> 1u) & 255u) << 16u)) | ((((((_e290 >> 24u) & 255u) + ((_e294 >> 24u) & 255u)) >> 1u) & 255u) << 24u));
    } else {
        local = 0u;
    }
    uint _e338 = value;
    output.Store(uint((base + 4u))*4, asuint(_e338));
    local_1 = false;
    if (false) {
        uint _e345 = value;
        value = (_e345 + uint(int(1)));
        uint _e349 = value;
        value = (_e349 + uint(int(1)));
        local_1 = ((((((_e345 & 65535u) + (_e349 & 65535u)) >> 1u) & 65535u) | ((((((_e345 >> 16u) & 65535u) + ((_e349 >> 16u) & 65535u)) >> 1u) & 65535u) << 16u)) != 0u);
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e374 = value;
        value = (_e374 + uint(int(1)));
        uint _e378 = value;
        value = (_e378 + uint(int(1)));
        local_2 = ((((((((_e374 & 255u) + (_e378 & 255u)) >> 1u) & 255u) | ((((((_e374 >> 8u) & 255u) + ((_e378 >> 8u) & 255u)) >> 1u) & 255u) << 8u)) | ((((((_e374 >> 16u) & 255u) + ((_e378 >> 16u) & 255u)) >> 1u) & 255u) << 16u)) | ((((((_e374 >> 24u) & 255u) + ((_e378 >> 24u) & 255u)) >> 1u) & 255u) << 24u)) != 0u);
    }
    uint _e421 = value;
    value = (_e421 + uint(int(1)));
    uint _e425 = value;
    value = (_e425 + uint(int(1)));
    uint _e429 = value;
    output.Store(uint((base + 5u))*4, asuint(_e429));
    index = 1u;
    uint _e436 = index;
    index = (_e436 + uint(int(1)));
    uint _e441 = asuint(input.Load(_e436*4));
    uint _e442 = index;
    index = (_e442 + uint(int(1)));
    uint _e447 = asuint(input.Load(_e442*4));
    output.Store(uint((base + 6u))*4, asuint((((((((_e441 & 255u) + (_e447 & 255u)) >> 1u) & 255u) | ((((((_e441 >> 8u) & 255u) + ((_e447 >> 8u) & 255u)) >> 1u) & 255u) << 8u)) | ((((((_e441 >> 16u) & 255u) + ((_e447 >> 16u) & 255u)) >> 1u) & 255u) << 16u)) | ((((((_e441 >> 24u) & 255u) + ((_e447 >> 24u) & 255u)) >> 1u) & 255u) << 24u))));
    uint _e489 = index;
    output.Store(uint((base + 7u))*4, asuint(_e489));
    output.Store(uint((base + 8u))*4, asuint((((((4294967295u & 65535u) + (4294967295u & 65535u)) >> 1u) & 65535u) | ((((((4294967295u >> 16u) & 65535u) + ((4294967295u >> 16u) & 65535u)) >> 1u) & 65535u) << 16u))));
    output.Store(uint((base + 9u))*4, asuint((((((((4294967295u & 255u) + (0u & 255u)) >> 1u) & 255u) | ((((((4294967295u >> 8u) & 255u) + ((0u >> 8u) & 255u)) >> 1u) & 255u) << 8u)) | ((((((4294967295u >> 16u) & 255u) + ((0u >> 16u) & 255u)) >> 1u) & 255u) << 16u)) | ((((((4294967295u >> 24u) & 255u) + ((0u >> 24u) & 255u)) >> 1u) & 255u) << 24u))));
    output.Store(uint((base + 10u))*4, asuint((((((4294967295u & 65535u) + (0u & 65535u)) >> 1u) & 65535u) | ((((((4294967295u >> 16u) & 65535u) + ((0u >> 16u) & 65535u)) >> 1u) & 65535u) << 16u))));
    output.Store(uint((base + 11u))*4, asuint((((((((0u & 255u) + (16843009u & 255u)) >> 1u) & 255u) | ((((((0u >> 8u) & 255u) + ((16843009u >> 8u) & 255u)) >> 1u) & 255u) << 8u)) | ((((((0u >> 16u) & 255u) + ((16843009u >> 16u) & 255u)) >> 1u) & 255u) << 16u)) | ((((((0u >> 24u) & 255u) + ((16843009u >> 24u) & 255u)) >> 1u) & 255u) << 24u))));
    output.Store(uint((base + 12u))*4, asuint((((((4294901761u & 65535u) + (131071u & 65535u)) >> 1u) & 65535u) | ((((((4294901761u >> 16u) & 65535u) + ((131071u >> 16u) & 65535u)) >> 1u) & 65535u) << 16u))));
}
