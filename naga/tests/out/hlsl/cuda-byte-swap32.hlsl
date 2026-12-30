RWByteAddressBuffer output : register(u0);
ByteAddressBuffer input : register(t1);

int swap_result(uint value_2)
{
    return int(1);
}

[numthreads(4, 1, 1)]
void byte_swap32_(uint3 threadIdx : SV_GroupThreadID)
{
    uint row = (uint)0;
    uint value = (uint)0;
    uint value_1 = (uint)0;
    uint local = (uint)0;
    bool local_1 = (bool)0;
    bool local_2 = (bool)0;
    uint index = (uint)0;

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
                uint _e76 = row;
                row = (_e76 + 4u);
            }
            loop_init = false;
            uint _e8 = row;
            if ((_e8 < count)) {
            } else {
                break;
            }
            uint _e10 = row;
            uint _e15 = asuint(input.Load(uint((1u + _e10))*4));
            value = _e15;
            uint _e17 = value;
            uint _e32 = row;
            output.Store(uint((4u + (_e32 * 2u)))*4, asuint(((((_e17 & 255u) << 24u) | ((_e17 & 65280u) << 8u)) | (((_e17 >> 8u) & 65280u) | (_e17 >> 24u)))));
            uint _e40 = value;
            uint _e54 = ((((_e40 & 255u) << 24u) | ((_e40 & 65280u) << 8u)) | (((_e40 >> 8u) & 65280u) | (_e40 >> 24u)));
            uint _e69 = row;
            output.Store(uint((5u + (_e69 * 2u)))*4, asuint(((((_e54 & 255u) << 24u) | ((_e54 & 65280u) << 8u)) | (((_e54 >> 8u) & 65280u) | (_e54 >> 24u)))));
        }
    }
    uint base = ((4u + (count * 2u)) + (lane * 10u));
    value_1 = (16909060u + lane);
    uint _e89 = value_1;
    value_1 = (_e89 + uint(int(1)));
    output.Store(base*4, asuint(((((_e89 & 255u) << 24u) | ((_e89 & 65280u) << 8u)) | (((_e89 >> 8u) & 65280u) | (_e89 >> 24u)))));
    uint _e109 = value_1;
    value_1 = (_e109 + uint(int(1)));
    output.Store(uint((base + 1u))*4, asuint(((((_e109 & 255u) << 24u) | ((_e109 & 65280u) << 8u)) | (((_e109 >> 8u) & 65280u) | (_e109 >> 24u)))));
    uint _e131 = value_1;
    output.Store(uint((base + 2u))*4, asuint(_e131));
    if (((lane & 1u) == 0u)) {
        uint _e140 = value_1;
        value_1 = (_e140 + uint(int(1)));
        local = ((((_e140 & 255u) << 24u) | ((_e140 & 65280u) << 8u)) | (((_e140 >> 8u) & 65280u) | (_e140 >> 24u)));
    } else {
        local = 0u;
    }
    uint _e161 = value_1;
    output.Store(uint((base + 3u))*4, asuint(_e161));
    local_1 = false;
    if (false) {
        uint _e168 = value_1;
        value_1 = (_e168 + uint(int(1)));
        local_1 = (((((_e168 & 255u) << 24u) | ((_e168 & 65280u) << 8u)) | (((_e168 >> 8u) & 65280u) | (_e168 >> 24u))) != 0u);
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e190 = value_1;
        value_1 = (_e190 + uint(int(1)));
        local_2 = (((((_e190 & 255u) << 24u) | ((_e190 & 65280u) << 8u)) | (((_e190 >> 8u) & 65280u) | (_e190 >> 24u))) != 0u);
    }
    uint _e210 = value_1;
    value_1 = (_e210 + uint(int(1)));
    uint _e214 = value_1;
    output.Store(uint((base + 4u))*4, asuint(_e214));
    index = 1u;
    uint _e221 = index;
    index = (_e221 + uint(int(1)));
    uint _e226 = asuint(input.Load(_e221*4));
    output.Store(uint((base + 5u))*4, asuint(((((_e226 & 255u) << 24u) | ((_e226 & 65280u) << 8u)) | (((_e226 >> 8u) & 65280u) | (_e226 >> 24u)))));
    uint _e245 = index;
    output.Store(uint((base + 6u))*4, asuint(_e245));
    uint _e250 = value_1;
    const int _e265 = swap_result(((((_e250 & 255u) << 24u) | ((_e250 & 65280u) << 8u)) | (((_e250 >> 8u) & 65280u) | (_e250 >> 24u))));
    output.Store(uint((base + 7u))*4, asuint(uint(_e265)));
    output.Store(uint((base + 8u))*4, asuint(((((4294967295u & 255u) << 24u) | ((4294967295u & 65280u) << 8u)) | (((4294967295u >> 8u) & 65280u) | (4294967295u >> 24u)))));
    uint _e290 = value_1;
    uint _e304 = ((((_e290 & 255u) << 24u) | ((_e290 & 65280u) << 8u)) | (((_e290 >> 8u) & 65280u) | (_e290 >> 24u)));
    output.Store(uint((base + 9u))*4, asuint(((((_e304 & 255u) << 24u) | ((_e304 & 65280u) << 8u)) | (((_e304 >> 8u) & 65280u) | (_e304 >> 24u)))));
}
