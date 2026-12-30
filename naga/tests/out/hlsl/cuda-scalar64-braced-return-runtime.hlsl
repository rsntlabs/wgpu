struct type_6 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_6 count; }

int64_t return64_min()
{
    return (-(9223372036854775807L) - 1L);
}

int64_t return64_max()
{
    return 9223372036854775807L;
}

uint64_t return64_umax()
{
    return 18446744073709551615uL;
}

int64_t return64_llmin()
{
    return (-(9223372036854775807L) - 1L);
}

uint64_t return64_ullmax()
{
    return 18446744073709551615uL;
}

int64_t return64_zero()
{
    return 0L;
}

uint64_t return64_uzero()
{
    return 0uL;
}

int64_t return64_llzero()
{
    return 0L;
}

uint64_t return64_ullzero()
{
    return 0uL;
}

uint return64_kind(int64_t value)
{
    return 1u;
}

uint return64_kind_1(uint64_t value_1)
{
    return 2u;
}

uint return64_kind_2(int64_t value_2)
{
    return 3u;
}

uint return64_kind_3(uint64_t value_3)
{
    return 4u;
}

int64_t return64_copy_long(int64_t value_4)
{
    return value_4;
}

int64_t return64_copy_long_u0020_long(int64_t value_5)
{
    return value_5;
}

bool ZeroValuebool() {
    return (bool)0;
}

int64_t ZeroValueint64_t() {
    return (int64_t)0;
}

uint ZeroValueuint() {
    return (uint)0;
}

[numthreads(4, 1, 1)]
void scalar64_braced_return(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint counter = (uint)0;
    int64_t local = (int64_t)0;
    int64_t local_1 = (int64_t)0;
    bool take = (bool)0;
    int64_t local_2 = (int64_t)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    bool local_5 = (bool)0;
    bool take_1 = (bool)0;
    int64_t local_6 = (int64_t)0;
    uint local_7 = (uint)0;
    uint local_8 = (uint)0;
    bool local_9 = (bool)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (4u + (lane * 24u));
    const int64_t _e15 = return64_min();
    output.Store(base*8, uint64_t(_e15));
    const int64_t _e19 = return64_max();
    output.Store(uint((base + 1u))*8, uint64_t(_e19));
    const uint64_t _e25 = return64_umax();
    output.Store(uint((base + 2u))*8, _e25);
    const int64_t _e30 = return64_llmin();
    output.Store(uint((base + 3u))*8, uint64_t(_e30));
    const uint64_t _e36 = return64_ullmax();
    output.Store(uint((base + 4u))*8, _e36);
    const int64_t _e41 = return64_zero();
    output.Store(uint((base + 5u))*8, uint64_t(_e41));
    const uint64_t _e47 = return64_uzero();
    output.Store(uint((base + 6u))*8, _e47);
    const int64_t _e52 = return64_llzero();
    output.Store(uint((base + 7u))*8, uint64_t(_e52));
    const uint64_t _e58 = return64_ullzero();
    output.Store(uint((base + 8u))*8, _e58);
    const int64_t _e63 = return64_min();
    const uint _e64 = return64_kind(_e63);
    output.Store(uint((base + 9u))*8, uint64_t(_e64));
    const uint64_t _e70 = return64_umax();
    const uint _e71 = return64_kind_1(_e70);
    output.Store(uint((base + 10u))*8, uint64_t(_e71));
    const int64_t _e77 = return64_llmin();
    const uint _e78 = return64_kind_2(_e77);
    output.Store(uint((base + 11u))*8, uint64_t(_e78));
    const uint64_t _e84 = return64_ullmax();
    const uint _e85 = return64_kind_3(_e84);
    output.Store(uint((base + 12u))*8, uint64_t(_e85));
    counter = 0u;
    uint _e95 = asuint(input.Load(lane*4));
    bool take_2 = ((_e95 & 1u) != 0u);
    take = ZeroValuebool();
    local_2 = ZeroValueint64_t();
    local_3 = ZeroValueuint();
    local_4 = ZeroValueuint();
    local_5 = false;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        take = take_2;
        bool _e111 = take;
        if (_e111) {
            uint _e112 = counter;
            local_3 = _e112;
            uint _e114 = local_3;
            counter = (_e114 + uint(int(1)));
            uint _e118 = counter;
            local_4 = _e118;
            uint _e120 = local_4;
            local_2 = int64_t(_e120);
            int64_t _e123 = local_2;
            local = _e123;
            local_5 = true;
            break;
        }
        local = 0L;
        local_5 = true;
        break;
        break;
    }
    int64_t _e130 = local;
    output.Store(uint((base + 13u))*8, uint64_t(_e130));
    uint _e136 = counter;
    output.Store(uint((base + 14u))*8, uint64_t(_e136));
    take_1 = ZeroValuebool();
    local_6 = ZeroValueint64_t();
    local_7 = ZeroValueuint();
    local_8 = ZeroValueuint();
    local_9 = false;
    uint2 loop_bound_1 = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound_1 == uint2(0u, 0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        take_1 = true;
        bool _e154 = take_1;
        if (_e154) {
            uint _e155 = counter;
            local_7 = _e155;
            uint _e157 = local_7;
            counter = (_e157 + uint(int(1)));
            uint _e161 = counter;
            local_8 = _e161;
            uint _e163 = local_8;
            local_6 = int64_t(_e163);
            int64_t _e166 = local_6;
            local_1 = _e166;
            local_9 = true;
            break;
        }
        local_1 = 0L;
        local_9 = true;
        break;
        break;
    }
    int64_t _e173 = local_1;
    output.Store(uint((base + 15u))*8, uint64_t(_e173));
    uint _e179 = counter;
    output.Store(uint((base + 16u))*8, uint64_t(_e179));
    const int64_t _e186 = return64_copy_long(1L);
    const uint _e187 = return64_kind(_e186);
    output.Store(uint((base + 17u))*8, uint64_t(_e187));
    const int64_t _e194 = return64_copy_long_u0020_long(1L);
    const uint _e195 = return64_kind_2(_e194);
    output.Store(uint((base + 18u))*8, uint64_t(_e195));
}
