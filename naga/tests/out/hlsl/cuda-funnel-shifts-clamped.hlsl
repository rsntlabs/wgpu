RWByteAddressBuffer output : register(u0);
ByteAddressBuffer input : register(t1);

[numthreads(4, 1, 1)]
void funnel_shifts_clamped(uint3 threadIdx : SV_GroupThreadID)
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
                uint _e81 = row;
                row = (_e81 + 4u);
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
            uint _e50 = row;
            output.Store(uint((4u + (_e50 * 2u)))*4, asuint(((_e36 >= 32u) ? _e34 : ((_e38 != 0u) ? ((_e35 << _e38) | (_e34 >> ((32u - _e38) & 31u))) : _e35))));
            uint _e58 = lo;
            uint _e59 = hi;
            uint _e60 = shift;
            uint _e62 = (_e60 & 31u);
            uint _e74 = row;
            output.Store(uint((5u + (_e74 * 2u)))*4, asuint(((_e60 >= 32u) ? _e59 : ((_e62 != 0u) ? ((_e58 >> _e62) | (_e59 << ((32u - _e62) & 31u))) : _e58))));
        }
    }
    uint base = ((4u + (count * 2u)) + (lane * 6u));
    value = 1u;
    uint _e93 = value;
    value = (_e93 + uint(int(1)));
    uint _e97 = value;
    value = (_e97 + uint(int(1)));
    uint _e101 = value;
    value = (_e101 + uint(int(1)));
    uint _e106 = (_e101 & 31u);
    output.Store(base*4, asuint(((_e101 >= 32u) ? _e93 : ((_e106 != 0u) ? ((_e97 << _e106) | (_e93 >> ((32u - _e106) & 31u))) : _e97))));
    uint _e120 = value;
    value = (_e120 + uint(int(1)));
    uint _e124 = value;
    value = (_e124 + uint(int(1)));
    uint _e128 = value;
    value = (_e128 + uint(int(1)));
    uint _e133 = (_e128 & 31u);
    output.Store(uint((base + 1u))*4, asuint(((_e128 >= 32u) ? _e124 : ((_e133 != 0u) ? ((_e120 >> _e133) | (_e124 << ((32u - _e133) & 31u))) : _e120))));
    if (((lane & 1u) == 0u)) {
        uint _e153 = value;
        value = (_e153 + uint(int(1)));
        uint _e157 = value;
        value = (_e157 + uint(int(1)));
        uint _e161 = value;
        value = (_e161 + uint(int(1)));
        uint _e166 = (_e161 & 31u);
        local = ((_e161 >= 32u) ? _e153 : ((_e166 != 0u) ? ((_e157 << _e166) | (_e153 >> ((32u - _e166) & 31u))) : _e157));
    } else {
        local = 0u;
    }
    uint _e181 = value;
    output.Store(uint((base + 2u))*4, asuint(_e181));
    local_1 = false;
    if (false) {
        uint _e188 = value;
        value = (_e188 + uint(int(1)));
        uint _e192 = value;
        value = (_e192 + uint(int(1)));
        uint _e196 = value;
        value = (_e196 + uint(int(1)));
        uint _e201 = (_e196 & 31u);
        local_1 = (((_e196 >= 32u) ? _e192 : ((_e201 != 0u) ? ((_e188 >> _e201) | (_e192 << ((32u - _e201) & 31u))) : _e188)) != 0u);
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e217 = value;
        value = (_e217 + uint(int(1)));
        uint _e221 = value;
        value = (_e221 + uint(int(1)));
        uint _e225 = value;
        value = (_e225 + uint(int(1)));
        uint _e230 = (_e225 & 31u);
        local_2 = (((_e225 >= 32u) ? _e217 : ((_e230 != 0u) ? ((_e221 << _e230) | (_e217 >> ((32u - _e230) & 31u))) : _e221)) != 0u);
    }
    uint _e244 = value;
    value = (_e244 + uint(int(1)));
    uint _e248 = value;
    value = (_e248 + uint(int(1)));
    uint _e252 = value;
    value = (_e252 + uint(int(1)));
    uint _e256 = value;
    output.Store(uint((base + 3u))*4, asuint(_e256));
    index = 1u;
    uint _e263 = index;
    index = (_e263 + uint(int(1)));
    uint _e268 = asuint(input.Load(_e263*4));
    uint _e269 = index;
    index = (_e269 + uint(int(1)));
    uint _e274 = asuint(input.Load(_e269*4));
    uint _e275 = index;
    index = (_e275 + uint(int(1)));
    uint _e280 = asuint(input.Load(_e275*4));
    uint _e282 = (_e280 & 31u);
    output.Store(uint((base + 4u))*4, asuint(((_e280 >= 32u) ? _e268 : ((_e282 != 0u) ? ((_e274 << _e282) | (_e268 >> ((32u - _e282) & 31u))) : _e274))));
    uint _e298 = index;
    output.Store(uint((base + 5u))*4, asuint(_e298));
}
