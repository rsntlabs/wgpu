struct type_5 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_5 count; }

int naga_neg(int val) {
    return asint(-asuint(val));
}

int16_t return16_min()
{
    return int16_t(naga_neg(int(32768)));
}

int16_t return16_max()
{
    return int16_t(int(32767));
}

int16_t return16_zero()
{
    return int16_t(0);
}

uint16_t return16_umax()
{
    return uint16_t(int(65535));
}

uint16_t return16_uzero()
{
    return uint16_t(0);
}

int16_t return16_copy_short(int16_t value)
{
    return value;
}

uint16_t return16_copy_unsigned_u0020_short(uint16_t value_1)
{
    return value_1;
}

bool ZeroValuebool() {
    return (bool)0;
}

int16_t ZeroValueint16_t() {
    return (int16_t)0;
}

uint ZeroValueuint() {
    return (uint)0;
}

[numthreads(4, 1, 1)]
void scalar16_braced_return(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint counter = (uint)0;
    int16_t local = (int16_t)0;
    int16_t local_1 = (int16_t)0;
    bool take = (bool)0;
    int16_t local_2 = (int16_t)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    bool local_5 = (bool)0;
    bool take_1 = (bool)0;
    int16_t local_6 = (int16_t)0;
    uint local_7 = (uint)0;
    uint local_8 = (uint)0;
    bool local_9 = (bool)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint _e13 = asuint(input.Load(lane*4));
    bool take_2 = ((_e13 & 1u) != 0u);
    uint base = (4u + (lane * 12u));
    const int16_t _e22 = return16_min();
    output.Store(base*4, asuint(uint(int(_e22))));
    const int16_t _e27 = return16_max();
    output.Store(uint((base + 1u))*4, asuint(uint(int(_e27))));
    const int16_t _e34 = return16_zero();
    output.Store(uint((base + 2u))*4, asuint(uint(int(_e34))));
    const uint16_t _e41 = return16_umax();
    output.Store(uint((base + 3u))*4, asuint(uint(_e41)));
    const uint16_t _e47 = return16_uzero();
    output.Store(uint((base + 4u))*4, asuint(uint(_e47)));
    counter = 0u;
    take = ZeroValuebool();
    local_2 = ZeroValueint16_t();
    local_3 = ZeroValueuint();
    local_4 = ZeroValueuint();
    local_5 = false;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        take = take_2;
        bool _e66 = take;
        if (_e66) {
            uint _e67 = counter;
            local_3 = _e67;
            uint _e69 = local_3;
            counter = (_e69 + uint(int(1)));
            uint _e73 = counter;
            local_4 = _e73;
            uint _e75 = local_4;
            local_2 = int16_t(_e75);
            int16_t _e78 = local_2;
            local = _e78;
            local_5 = true;
            break;
        }
        local = int16_t(0);
        local_5 = true;
        break;
        break;
    }
    int16_t _e85 = local;
    output.Store(uint((base + 5u))*4, asuint(uint(int(_e85))));
    uint _e92 = counter;
    output.Store(uint((base + 6u))*4, asuint(_e92));
    take_1 = ZeroValuebool();
    local_6 = ZeroValueint16_t();
    local_7 = ZeroValueuint();
    local_8 = ZeroValueuint();
    local_9 = false;
    uint2 loop_bound_1 = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound_1 == uint2(0u, 0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        take_1 = true;
        bool _e109 = take_1;
        if (_e109) {
            uint _e110 = counter;
            local_7 = _e110;
            uint _e112 = local_7;
            counter = (_e112 + uint(int(1)));
            uint _e116 = counter;
            local_8 = _e116;
            uint _e118 = local_8;
            local_6 = int16_t(_e118);
            int16_t _e121 = local_6;
            local_1 = _e121;
            local_9 = true;
            break;
        }
        local_1 = int16_t(0);
        local_9 = true;
        break;
        break;
    }
    int16_t _e128 = local_1;
    output.Store(uint((base + 7u))*4, asuint(uint(int(_e128))));
    uint _e135 = counter;
    output.Store(uint((base + 8u))*4, asuint(_e135));
    const int16_t _e143 = return16_copy_short(int16_t(naga_neg(int(7))));
    output.Store(uint((base + 9u))*4, asuint(uint(int(_e143))));
    const uint16_t _e152 = return16_copy_unsigned_u0020_short(uint16_t(int(65535)));
    output.Store(uint((base + 10u))*4, asuint(uint(_e152)));
}
