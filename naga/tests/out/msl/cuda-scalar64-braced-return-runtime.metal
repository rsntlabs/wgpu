// language: metal2.3
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef long long_;
typedef ulong unsigned_long;
typedef uint type_4[1];
typedef unsigned_long type_5[1];
struct type_6 {
    uint value;
    char _pad1[12];
};

long naga_neg(long val) {
    return as_type<long>(-as_type<ulong>(val));
}

long_ return64_min(
) {
    return as_type<long>(as_type<ulong>(naga_neg(9223372036854775807L)) - as_type<ulong>(1L));
}

long_ return64_max(
) {
    return 9223372036854775807L;
}

unsigned_long return64_umax(
) {
    return 18446744073709551615uL;
}

long return64_llmin(
) {
    return as_type<long>(as_type<ulong>(naga_neg(9223372036854775807L)) - as_type<ulong>(1L));
}

ulong return64_ullmax(
) {
    return 18446744073709551615uL;
}

long_ return64_zero(
) {
    return 0L;
}

unsigned_long return64_uzero(
) {
    return 0uL;
}

long return64_llzero(
) {
    return 0L;
}

ulong return64_ullzero(
) {
    return 0uL;
}

uint return64_kind(
    long_ value
) {
    return 1u;
}

uint return64_kind_1(
    unsigned_long value_1
) {
    return 2u;
}

uint return64_kind_2(
    long value_2
) {
    return 3u;
}

uint return64_kind_3(
    ulong value_3
) {
    return 4u;
}

long_ return64_copy_long(
    long_ value_4
) {
    return value_4;
}

long return64_copy_long_u0020_long(
    long value_5
) {
    return value_5;
}

struct scalar64_braced_returnInput {
};
[[max_total_threads_per_threadgroup(4)]] kernel void scalar64_braced_return(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_4 const& input [[buffer(0)]]
, device type_5& output [[buffer(1)]]
, constant type_6& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    uint local = {};
    uint local_1 = {};
    uint local_2 = {};
    uint local_3 = {};
    uint local_4 = {};
    uint local_5 = {};
    uint local_6 = {};
    uint local_7 = {};
    uint local_8 = {};
    uint local_9 = {};
    uint local_10 = {};
    uint local_11 = {};
    uint counter = {};
    uint local_12 = {};
    long_ local_13 = {};
    uint local_14 = {};
    uint local_15 = {};
    long_ local_16 = {};
    uint local_17 = {};
    uint local_18 = {};
    uint local_19 = {};
    bool take = {};
    long_ local_20 = {};
    uint local_21 = {};
    uint local_22 = {};
    bool local_23 = {};
    uint local_24 = {};
    uint local_25 = {};
    bool take_1 = {};
    long_ local_26 = {};
    uint local_27 = {};
    uint local_28 = {};
    bool local_29 = {};
    uint local_30 = {};
    uint local_31 = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    uint base = 4u + (lane * 24u);
    long_ _e15 = return64_min();
    output[base] = static_cast<ulong>(_e15);
    long_ _e19 = return64_max();
    local = static_cast<uint>(base + 1u);
    uint _e25 = local;
    output[_e25] = static_cast<ulong>(_e19);
    unsigned_long _e27 = return64_umax();
    local_1 = static_cast<uint>(base + 2u);
    uint _e32 = local_1;
    output[_e32] = _e27;
    long _e34 = return64_llmin();
    local_2 = static_cast<uint>(base + 3u);
    uint _e40 = local_2;
    output[_e40] = static_cast<ulong>(_e34);
    ulong _e42 = return64_ullmax();
    local_3 = static_cast<uint>(base + 4u);
    uint _e47 = local_3;
    output[_e47] = _e42;
    long_ _e49 = return64_zero();
    local_4 = static_cast<uint>(base + 5u);
    uint _e55 = local_4;
    output[_e55] = static_cast<ulong>(_e49);
    unsigned_long _e57 = return64_uzero();
    local_5 = static_cast<uint>(base + 6u);
    uint _e62 = local_5;
    output[_e62] = _e57;
    long _e64 = return64_llzero();
    local_6 = static_cast<uint>(base + 7u);
    uint _e70 = local_6;
    output[_e70] = static_cast<ulong>(_e64);
    ulong _e72 = return64_ullzero();
    local_7 = static_cast<uint>(base + 8u);
    uint _e77 = local_7;
    output[_e77] = _e72;
    long_ _e79 = return64_min();
    uint _e80 = return64_kind(_e79);
    local_8 = static_cast<uint>(base + 9u);
    uint _e86 = local_8;
    output[_e86] = static_cast<ulong>(_e80);
    unsigned_long _e88 = return64_umax();
    uint _e89 = return64_kind_1(_e88);
    local_9 = static_cast<uint>(base + 10u);
    uint _e95 = local_9;
    output[_e95] = static_cast<ulong>(_e89);
    long _e97 = return64_llmin();
    uint _e98 = return64_kind_2(_e97);
    local_10 = static_cast<uint>(base + 11u);
    uint _e104 = local_10;
    output[_e104] = static_cast<ulong>(_e98);
    ulong _e106 = return64_ullmax();
    uint _e107 = return64_kind_3(_e106);
    local_11 = static_cast<uint>(base + 12u);
    uint _e113 = local_11;
    output[_e113] = static_cast<ulong>(_e107);
    counter = 0u;
    uint _e119 = input[lane];
    bool take_2 = (_e119 & 1u) != 0u;
    take = bool {};
    local_20 = long_ {};
    local_21 = uint {};
    local_22 = uint {};
    local_23 = false;
    uint2 loop_bound = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        take = take_2;
        bool _e135 = take;
        if (_e135) {
            uint _e136 = counter;
            local_24 = _e136;
            uint _e138 = local_24;
            local_21 = _e138;
            uint _e140 = local_21;
            counter = _e140 + static_cast<uint>(1);
            uint _e144 = counter;
            local_25 = _e144;
            uint _e146 = local_25;
            local_22 = _e146;
            uint _e148 = local_22;
            local_20 = static_cast<long>(_e148);
            long_ _e151 = local_20;
            local_13 = _e151;
            local_23 = true;
            break;
        }
        local_13 = 0L;
        local_23 = true;
        break;
        break;
    }
    long_ _e158 = local_13;
    local_12 = static_cast<uint>(base + 13u);
    uint _e164 = local_12;
    output[_e164] = static_cast<ulong>(_e158);
    uint _e166 = counter;
    local_14 = static_cast<uint>(base + 14u);
    uint _e172 = local_14;
    output[_e172] = static_cast<ulong>(_e166);
    take_1 = bool {};
    local_26 = long_ {};
    local_27 = uint {};
    local_28 = uint {};
    local_29 = false;
    uint2 loop_bound_1 = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound_1 == uint2(0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        take_1 = true;
        bool _e186 = take_1;
        if (_e186) {
            uint _e187 = counter;
            local_30 = _e187;
            uint _e189 = local_30;
            local_27 = _e189;
            uint _e191 = local_27;
            counter = _e191 + static_cast<uint>(1);
            uint _e195 = counter;
            local_31 = _e195;
            uint _e197 = local_31;
            local_28 = _e197;
            uint _e199 = local_28;
            local_26 = static_cast<long>(_e199);
            long_ _e202 = local_26;
            local_16 = _e202;
            local_29 = true;
            break;
        }
        local_16 = 0L;
        local_29 = true;
        break;
        break;
    }
    long_ _e209 = local_16;
    local_15 = static_cast<uint>(base + 15u);
    uint _e215 = local_15;
    output[_e215] = static_cast<ulong>(_e209);
    uint _e217 = counter;
    local_17 = static_cast<uint>(base + 16u);
    uint _e223 = local_17;
    output[_e223] = static_cast<ulong>(_e217);
    long_ _e226 = return64_copy_long(1L);
    uint _e227 = return64_kind(_e226);
    local_18 = static_cast<uint>(base + 17u);
    uint _e233 = local_18;
    output[_e233] = static_cast<ulong>(_e227);
    long _e236 = return64_copy_long_u0020_long(1L);
    uint _e237 = return64_kind_2(_e236);
    local_19 = static_cast<uint>(base + 18u);
    uint _e243 = local_19;
    output[_e243] = static_cast<ulong>(_e237);
}
