RWByteAddressBuffer output : register(u0);
ByteAddressBuffer input : register(t1);
groupshared uint shared_values[4];

uint _naga_fns(uint mask, uint base, int offset)
{
    int position = (int)0;
    int remaining = (int)0;

    if ((base > 31u)) {
        return 4294967295u;
    }
    uint _e8 = (base & 31u);
    if ((offset == int(0))) {
        return ((((mask >> _e8) & 1u) != 0u) ? base : 4294967295u);
    }
    int _e18 = ((offset > int(0)) ? int(1) : int(-1));
    position = int(_e8);
    remaining = offset;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        int _e23 = position;
        if (((_e23 < int(0)) || (_e23 > int(31)))) {
            break;
        }
        uint _e27 = uint(_e23);
        if ((((mask >> (_e27 & 31u)) & 1u) != 0u)) {
            int _e32 = remaining;
            if ((_e32 == _e18)) {
                return _e27;
            }
            remaining = asint(asuint(_e32) - asuint(_e18));
        }
        position = asint(asuint(_e23) + asuint(_e18));
    }
    return 4294967295u;
}

int naga_neg(int val) {
    return asint(-asuint(val));
}

[numthreads(4, 1, 1)]
void fns(uint3 threadIdx : SV_GroupThreadID, uint local_invocation_index : SV_GroupIndex)
{
    [loop]
    for (uint zero_flat_index = local_invocation_index; zero_flat_index < 4u; zero_flat_index += 4u) {
        uint zero_index = zero_flat_index;
        shared_values[zero_index] = (uint)0;
    }
    GroupMemoryBarrierWithGroupSync();
    uint row = (uint)0;
    uint at = (uint)0;
    uint value = (uint)0;
    uint local = (uint)0;
    bool local_1 = (bool)0;
    bool local_2 = (bool)0;
    uint index = (uint)0;

    uint lane = threadIdx.x;
    uint count = asuint(input.Load(uint(int(0))*4));
    shared_values[min(uint(lane), 3u)] = (lane + 1u);
    const uint _e14 = _naga_fns(1u, 0u, int(1));
    if ((_e14 == 0u)) {
        DeviceMemoryBarrierWithGroupSync();
        GroupMemoryBarrierWithGroupSync();
    }
    {
        row = lane;
        uint2 loop_bound_1 = uint2(4294967295u, 4294967295u);
        bool loop_init = true;
        while(true) {
            if (all(loop_bound_1 == uint2(0u, 0u))) { break; }
            loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
            if (!loop_init) {
                uint _e49 = row;
                row = (_e49 + 4u);
            }
            loop_init = false;
            uint _e18 = row;
            if ((_e18 < count)) {
            } else {
                break;
            }
            uint _e20 = row;
            at = (1u + (_e20 * 3u));
            uint _e26 = at;
            uint _e28 = asuint(input.Load(_e26*4));
            uint _e29 = at;
            uint _e34 = asuint(input.Load(uint((_e29 + 1u))*4));
            uint _e35 = at;
            uint _e40 = asuint(input.Load(uint((_e35 + 2u))*4));
            const uint _e42 = _naga_fns(_e28, _e34, int(_e40));
            uint _e43 = row;
            output.Store(uint((4u + _e43))*4, asuint(_e42));
        }
    }
    uint base_1 = ((4u + count) + (lane * 11u));
    value = 1u;
    uint _e59 = value;
    value = (_e59 + uint(int(1)));
    uint _e67 = value;
    value = (_e67 + uint(int(1)));
    uint _e75 = value;
    value = (_e75 + uint(int(1)));
    const uint _e82 = _naga_fns(((_e59 * 16909060u) ^ 2164195711u), ((_e67 * 5u) & 31u), asint(asuint(int(2)) - asuint(int(_e75))));
    output.Store(base_1*4, asuint(_e82));
    uint _e85 = value;
    output.Store(uint((base_1 + 1u))*4, asuint(_e85));
    if (((lane & 1u) == 0u)) {
        uint _e94 = value;
        value = (_e94 + uint(int(1)));
        const uint _e100 = _naga_fns(_e94, 0u, int(1));
        local = _e100;
    } else {
        local = 0u;
    }
    uint _e104 = value;
    output.Store(uint((base_1 + 2u))*4, asuint(_e104));
    local_1 = false;
    if (false) {
        uint _e111 = value;
        value = (_e111 + uint(int(1)));
        const uint _e117 = _naga_fns(_e111, 0u, int(1));
        local_1 = (_e117 != 0u);
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e122 = value;
        value = (_e122 + uint(int(1)));
        const uint _e128 = _naga_fns(_e122, 0u, int(1));
        local_2 = (_e128 != 0u);
    }
    uint _e131 = value;
    value = (_e131 + uint(int(1)));
    const uint _e137 = _naga_fns(_e131, 0u, int(1));
    uint _e138 = value;
    output.Store(uint((base_1 + 3u))*4, asuint(_e138));
    index = 1u;
    uint _e145 = index;
    index = (_e145 + uint(int(1)));
    uint _e150 = asuint(input.Load(_e145*4));
    uint _e151 = index;
    index = (_e151 + uint(int(1)));
    uint _e156 = asuint(input.Load(_e151*4));
    uint _e157 = index;
    index = (_e157 + uint(int(1)));
    uint _e162 = asuint(input.Load(_e157*4));
    const uint _e164 = _naga_fns(_e150, _e156, int(_e162));
    output.Store(uint((base_1 + 4u))*4, asuint(_e164));
    uint _e169 = index;
    output.Store(uint((base_1 + 5u))*4, asuint(_e169));
    const uint _e177 = _naga_fns(2863311530u, 2u, int(0));
    output.Store(uint((base_1 + 6u))*4, asuint(_e177));
    const uint _e185 = _naga_fns(2863311530u, 2u, int(1));
    output.Store(uint((base_1 + 7u))*4, asuint(_e185));
    const uint _e194 = _naga_fns(2863311530u, 2u, naga_neg(int(1)));
    output.Store(uint((base_1 + 8u))*4, asuint(_e194));
    const uint _e205 = _naga_fns(4294967295u, 31u, asint(asuint(naga_neg(int(2147483647))) - asuint(int(1))));
    output.Store(uint((base_1 + 9u))*4, asuint(_e205));
    uint _e215 = shared_values[min(uint(((lane + 1u) & 3u)), 3u)];
    output.Store(uint((base_1 + 10u))*4, asuint(_e215));
}
