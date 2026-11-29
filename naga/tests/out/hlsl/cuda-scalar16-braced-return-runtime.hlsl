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
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    uint counter = (uint)0;
    uint local_4 = (uint)0;
    int16_t local_5 = (int16_t)0;
    uint local_6 = (uint)0;
    uint local_7 = (uint)0;
    int16_t local_8 = (int16_t)0;
    uint local_9 = (uint)0;
    uint local_10 = (uint)0;
    uint local_11 = (uint)0;
    bool take = (bool)0;
    int16_t local_12 = (int16_t)0;
    uint local_13 = (uint)0;
    uint local_14 = (uint)0;
    bool local_15 = (bool)0;
    uint local_16 = (uint)0;
    uint local_17 = (uint)0;
    bool take_1 = (bool)0;
    int16_t local_18 = (int16_t)0;
    uint local_19 = (uint)0;
    uint local_20 = (uint)0;
    bool local_21 = (bool)0;
    uint local_22 = (uint)0;
    uint local_23 = (uint)0;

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
    local = uint((base + 1u));
    uint _e34 = local;
    output.Store(_e34*4, asuint(uint(int(_e27))));
    const int16_t _e36 = return16_zero();
    local_1 = uint((base + 2u));
    uint _e43 = local_1;
    output.Store(_e43*4, asuint(uint(int(_e36))));
    const uint16_t _e45 = return16_umax();
    local_2 = uint((base + 3u));
    uint _e51 = local_2;
    output.Store(_e51*4, asuint(uint(_e45)));
    const uint16_t _e53 = return16_uzero();
    local_3 = uint((base + 4u));
    uint _e59 = local_3;
    output.Store(_e59*4, asuint(uint(_e53)));
    counter = 0u;
    take = ZeroValuebool();
    local_12 = ZeroValueint16_t();
    local_13 = ZeroValueuint();
    local_14 = ZeroValueuint();
    local_15 = false;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        take = take_2;
        bool _e74 = take;
        if (_e74) {
            uint _e75 = counter;
            local_16 = _e75;
            uint _e77 = local_16;
            local_13 = _e77;
            uint _e79 = local_13;
            counter = (_e79 + uint(int(1)));
            uint _e83 = counter;
            local_17 = _e83;
            uint _e85 = local_17;
            local_14 = _e85;
            uint _e87 = local_14;
            local_12 = int16_t(_e87);
            int16_t _e90 = local_12;
            local_5 = _e90;
            local_15 = true;
            break;
        }
        local_5 = int16_t(0);
        local_15 = true;
        break;
        break;
    }
    int16_t _e97 = local_5;
    local_4 = uint((base + 5u));
    uint _e104 = local_4;
    output.Store(_e104*4, asuint(uint(int(_e97))));
    uint _e106 = counter;
    local_6 = uint((base + 6u));
    uint _e111 = local_6;
    output.Store(_e111*4, asuint(_e106));
    take_1 = ZeroValuebool();
    local_18 = ZeroValueint16_t();
    local_19 = ZeroValueuint();
    local_20 = ZeroValueuint();
    local_21 = false;
    uint2 loop_bound_1 = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound_1 == uint2(0u, 0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        take_1 = true;
        bool _e125 = take_1;
        if (_e125) {
            uint _e126 = counter;
            local_22 = _e126;
            uint _e128 = local_22;
            local_19 = _e128;
            uint _e130 = local_19;
            counter = (_e130 + uint(int(1)));
            uint _e134 = counter;
            local_23 = _e134;
            uint _e136 = local_23;
            local_20 = _e136;
            uint _e138 = local_20;
            local_18 = int16_t(_e138);
            int16_t _e141 = local_18;
            local_8 = _e141;
            local_21 = true;
            break;
        }
        local_8 = int16_t(0);
        local_21 = true;
        break;
        break;
    }
    int16_t _e148 = local_8;
    local_7 = uint((base + 7u));
    uint _e155 = local_7;
    output.Store(_e155*4, asuint(uint(int(_e148))));
    uint _e157 = counter;
    local_9 = uint((base + 8u));
    uint _e162 = local_9;
    output.Store(_e162*4, asuint(_e157));
    const int16_t _e167 = return16_copy_short(int16_t(naga_neg(int(7))));
    local_10 = uint((base + 9u));
    uint _e174 = local_10;
    output.Store(_e174*4, asuint(uint(int(_e167))));
    const uint16_t _e178 = return16_copy_unsigned_u0020_short(uint16_t(int(65535)));
    local_11 = uint((base + 10u));
    uint _e184 = local_11;
    output.Store(_e184*4, asuint(uint(_e178)));
}
