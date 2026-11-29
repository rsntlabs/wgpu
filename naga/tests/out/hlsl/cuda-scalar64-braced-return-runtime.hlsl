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
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    uint local_5 = (uint)0;
    uint local_6 = (uint)0;
    uint local_7 = (uint)0;
    uint local_8 = (uint)0;
    uint local_9 = (uint)0;
    uint local_10 = (uint)0;
    uint local_11 = (uint)0;
    uint counter = (uint)0;
    uint local_12 = (uint)0;
    int64_t local_13 = (int64_t)0;
    uint local_14 = (uint)0;
    uint local_15 = (uint)0;
    int64_t local_16 = (int64_t)0;
    uint local_17 = (uint)0;
    uint local_18 = (uint)0;
    uint local_19 = (uint)0;
    bool take = (bool)0;
    int64_t local_20 = (int64_t)0;
    uint local_21 = (uint)0;
    uint local_22 = (uint)0;
    bool local_23 = (bool)0;
    uint local_24 = (uint)0;
    uint local_25 = (uint)0;
    bool take_1 = (bool)0;
    int64_t local_26 = (int64_t)0;
    uint local_27 = (uint)0;
    uint local_28 = (uint)0;
    bool local_29 = (bool)0;
    uint local_30 = (uint)0;
    uint local_31 = (uint)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (4u + (lane * 24u));
    const int64_t _e15 = return64_min();
    output.Store(base*8, uint64_t(_e15));
    const int64_t _e19 = return64_max();
    local = uint((base + 1u));
    uint _e25 = local;
    output.Store(_e25*8, uint64_t(_e19));
    const uint64_t _e27 = return64_umax();
    local_1 = uint((base + 2u));
    uint _e32 = local_1;
    output.Store(_e32*8, _e27);
    const int64_t _e34 = return64_llmin();
    local_2 = uint((base + 3u));
    uint _e40 = local_2;
    output.Store(_e40*8, uint64_t(_e34));
    const uint64_t _e42 = return64_ullmax();
    local_3 = uint((base + 4u));
    uint _e47 = local_3;
    output.Store(_e47*8, _e42);
    const int64_t _e49 = return64_zero();
    local_4 = uint((base + 5u));
    uint _e55 = local_4;
    output.Store(_e55*8, uint64_t(_e49));
    const uint64_t _e57 = return64_uzero();
    local_5 = uint((base + 6u));
    uint _e62 = local_5;
    output.Store(_e62*8, _e57);
    const int64_t _e64 = return64_llzero();
    local_6 = uint((base + 7u));
    uint _e70 = local_6;
    output.Store(_e70*8, uint64_t(_e64));
    const uint64_t _e72 = return64_ullzero();
    local_7 = uint((base + 8u));
    uint _e77 = local_7;
    output.Store(_e77*8, _e72);
    const int64_t _e79 = return64_min();
    const uint _e80 = return64_kind(_e79);
    local_8 = uint((base + 9u));
    uint _e86 = local_8;
    output.Store(_e86*8, uint64_t(_e80));
    const uint64_t _e88 = return64_umax();
    const uint _e89 = return64_kind_1(_e88);
    local_9 = uint((base + 10u));
    uint _e95 = local_9;
    output.Store(_e95*8, uint64_t(_e89));
    const int64_t _e97 = return64_llmin();
    const uint _e98 = return64_kind_2(_e97);
    local_10 = uint((base + 11u));
    uint _e104 = local_10;
    output.Store(_e104*8, uint64_t(_e98));
    const uint64_t _e106 = return64_ullmax();
    const uint _e107 = return64_kind_3(_e106);
    local_11 = uint((base + 12u));
    uint _e113 = local_11;
    output.Store(_e113*8, uint64_t(_e107));
    counter = 0u;
    uint _e119 = asuint(input.Load(lane*4));
    bool take_2 = ((_e119 & 1u) != 0u);
    take = ZeroValuebool();
    local_20 = ZeroValueint64_t();
    local_21 = ZeroValueuint();
    local_22 = ZeroValueuint();
    local_23 = false;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        take = take_2;
        bool _e135 = take;
        if (_e135) {
            uint _e136 = counter;
            local_24 = _e136;
            uint _e138 = local_24;
            local_21 = _e138;
            uint _e140 = local_21;
            counter = (_e140 + uint(int(1)));
            uint _e144 = counter;
            local_25 = _e144;
            uint _e146 = local_25;
            local_22 = _e146;
            uint _e148 = local_22;
            local_20 = int64_t(_e148);
            int64_t _e151 = local_20;
            local_13 = _e151;
            local_23 = true;
            break;
        }
        local_13 = 0L;
        local_23 = true;
        break;
        break;
    }
    int64_t _e158 = local_13;
    local_12 = uint((base + 13u));
    uint _e164 = local_12;
    output.Store(_e164*8, uint64_t(_e158));
    uint _e166 = counter;
    local_14 = uint((base + 14u));
    uint _e172 = local_14;
    output.Store(_e172*8, uint64_t(_e166));
    take_1 = ZeroValuebool();
    local_26 = ZeroValueint64_t();
    local_27 = ZeroValueuint();
    local_28 = ZeroValueuint();
    local_29 = false;
    uint2 loop_bound_1 = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound_1 == uint2(0u, 0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        take_1 = true;
        bool _e186 = take_1;
        if (_e186) {
            uint _e187 = counter;
            local_30 = _e187;
            uint _e189 = local_30;
            local_27 = _e189;
            uint _e191 = local_27;
            counter = (_e191 + uint(int(1)));
            uint _e195 = counter;
            local_31 = _e195;
            uint _e197 = local_31;
            local_28 = _e197;
            uint _e199 = local_28;
            local_26 = int64_t(_e199);
            int64_t _e202 = local_26;
            local_16 = _e202;
            local_29 = true;
            break;
        }
        local_16 = 0L;
        local_29 = true;
        break;
        break;
    }
    int64_t _e209 = local_16;
    local_15 = uint((base + 15u));
    uint _e215 = local_15;
    output.Store(_e215*8, uint64_t(_e209));
    uint _e217 = counter;
    local_17 = uint((base + 16u));
    uint _e223 = local_17;
    output.Store(_e223*8, uint64_t(_e217));
    const int64_t _e226 = return64_copy_long(1L);
    const uint _e227 = return64_kind(_e226);
    local_18 = uint((base + 17u));
    uint _e233 = local_18;
    output.Store(_e233*8, uint64_t(_e227));
    const int64_t _e236 = return64_copy_long_u0020_long(1L);
    const uint _e237 = return64_kind_2(_e236);
    local_19 = uint((base + 18u));
    uint _e243 = local_19;
    output.Store(_e243*8, uint64_t(_e237));
}
