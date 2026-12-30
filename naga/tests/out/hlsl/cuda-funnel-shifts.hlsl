RWByteAddressBuffer output : register(u0);
ByteAddressBuffer input : register(t1);

[numthreads(4, 1, 1)]
void funnel_shifts(uint3 threadIdx : SV_GroupThreadID)
{
    uint row = (uint)0;
    uint at = (uint)0;
    uint lo = (uint)0;
    uint hi = (uint)0;
    uint shift = (uint)0;
    uint value = (uint)0;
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
                uint _e77 = row;
                row = (_e77 + 4u);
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
            lo = _e18;
            uint _e20 = at;
            uint _e25 = asuint(input.Load(uint((_e20 + 1u))*4));
            hi = _e25;
            uint _e27 = at;
            uint _e32 = asuint(input.Load(uint((_e27 + 2u))*4));
            shift = _e32;
            uint _e34 = lo;
            uint _e35 = hi;
            uint _e36 = shift;
            uint _e38 = (_e36 & 31u);
            uint _e48 = row;
            output.Store(uint((4u + (_e48 * 2u)))*4, asuint(((_e38 != 0u) ? ((_e35 << _e38) | (_e34 >> ((32u - _e38) & 31u))) : _e35)));
            uint _e56 = lo;
            uint _e57 = hi;
            uint _e58 = shift;
            uint _e60 = (_e58 & 31u);
            uint _e70 = row;
            output.Store(uint((5u + (_e70 * 2u)))*4, asuint(((_e60 != 0u) ? ((_e56 >> _e60) | (_e57 << ((32u - _e60) & 31u))) : _e56)));
        }
    }
    uint base = ((4u + (count * 2u)) + (lane * 6u));
    value = 1u;
    uint _e89 = value;
    value = (_e89 + uint(int(1)));
    uint _e93 = value;
    value = (_e93 + uint(int(1)));
    uint _e97 = value;
    value = (_e97 + uint(int(1)));
    uint _e102 = (_e97 & 31u);
    output.Store(base*4, asuint(((_e102 != 0u) ? ((_e93 << _e102) | (_e89 >> ((32u - _e102) & 31u))) : _e93)));
    uint _e114 = value;
    value = (_e114 + uint(int(1)));
    uint _e118 = value;
    value = (_e118 + uint(int(1)));
    uint _e122 = value;
    value = (_e122 + uint(int(1)));
    uint _e127 = (_e122 & 31u);
    output.Store(uint((base + 1u))*4, asuint(((_e127 != 0u) ? ((_e114 >> _e127) | (_e118 << ((32u - _e127) & 31u))) : _e114)));
    if (((lane & 1u) == 0u)) {
        uint _e145 = value;
        value = (_e145 + uint(int(1)));
        uint _e149 = value;
        value = (_e149 + uint(int(1)));
        uint _e153 = value;
        value = (_e153 + uint(int(1)));
        uint _e158 = (_e153 & 31u);
        local = ((_e158 != 0u) ? ((_e149 << _e158) | (_e145 >> ((32u - _e158) & 31u))) : _e149);
    } else {
        local = 0u;
    }
    uint _e171 = value;
    output.Store(uint((base + 2u))*4, asuint(_e171));
    local_1 = false;
    if (false) {
        uint _e178 = value;
        value = (_e178 + uint(int(1)));
        uint _e182 = value;
        value = (_e182 + uint(int(1)));
        uint _e186 = value;
        value = (_e186 + uint(int(1)));
        uint _e191 = (_e186 & 31u);
        local_1 = (((_e191 != 0u) ? ((_e178 >> _e191) | (_e182 << ((32u - _e191) & 31u))) : _e178) != 0u);
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e205 = value;
        value = (_e205 + uint(int(1)));
        uint _e209 = value;
        value = (_e209 + uint(int(1)));
        uint _e213 = value;
        value = (_e213 + uint(int(1)));
        uint _e218 = (_e213 & 31u);
        local_2 = (((_e218 != 0u) ? ((_e209 << _e218) | (_e205 >> ((32u - _e218) & 31u))) : _e209) != 0u);
    }
    uint _e230 = value;
    value = (_e230 + uint(int(1)));
    uint _e234 = value;
    value = (_e234 + uint(int(1)));
    uint _e238 = value;
    value = (_e238 + uint(int(1)));
    uint _e242 = value;
    output.Store(uint((base + 3u))*4, asuint(_e242));
    index = 1u;
    uint _e249 = index;
    index = (_e249 + uint(int(1)));
    uint _e254 = asuint(input.Load(_e249*4));
    uint _e255 = index;
    index = (_e255 + uint(int(1)));
    uint _e260 = asuint(input.Load(_e255*4));
    uint _e261 = index;
    index = (_e261 + uint(int(1)));
    uint _e266 = asuint(input.Load(_e261*4));
    uint _e268 = (_e266 & 31u);
    output.Store(uint((base + 4u))*4, asuint(((_e268 != 0u) ? ((_e260 << _e268) | (_e254 >> ((32u - _e268) & 31u))) : _e260)));
    uint _e282 = index;
    output.Store(uint((base + 5u))*4, asuint(_e282));
}
