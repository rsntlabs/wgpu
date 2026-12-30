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
    uint counter = {};
    long_ local = {};
    long_ local_1 = {};
    bool take = {};
    long_ local_2 = {};
    uint local_3 = {};
    uint local_4 = {};
    bool local_5 = {};
    bool take_1 = {};
    long_ local_6 = {};
    uint local_7 = {};
    uint local_8 = {};
    bool local_9 = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    uint base = 4u + (lane * 24u);
    long_ _e15 = return64_min();
    output[base] = static_cast<ulong>(_e15);
    long_ _e19 = return64_max();
    output[static_cast<uint>(base + 1u)] = static_cast<ulong>(_e19);
    unsigned_long _e25 = return64_umax();
    output[static_cast<uint>(base + 2u)] = _e25;
    long _e30 = return64_llmin();
    output[static_cast<uint>(base + 3u)] = static_cast<ulong>(_e30);
    ulong _e36 = return64_ullmax();
    output[static_cast<uint>(base + 4u)] = _e36;
    long_ _e41 = return64_zero();
    output[static_cast<uint>(base + 5u)] = static_cast<ulong>(_e41);
    unsigned_long _e47 = return64_uzero();
    output[static_cast<uint>(base + 6u)] = _e47;
    long _e52 = return64_llzero();
    output[static_cast<uint>(base + 7u)] = static_cast<ulong>(_e52);
    ulong _e58 = return64_ullzero();
    output[static_cast<uint>(base + 8u)] = _e58;
    long_ _e63 = return64_min();
    uint _e64 = return64_kind(_e63);
    output[static_cast<uint>(base + 9u)] = static_cast<ulong>(_e64);
    unsigned_long _e70 = return64_umax();
    uint _e71 = return64_kind_1(_e70);
    output[static_cast<uint>(base + 10u)] = static_cast<ulong>(_e71);
    long _e77 = return64_llmin();
    uint _e78 = return64_kind_2(_e77);
    output[static_cast<uint>(base + 11u)] = static_cast<ulong>(_e78);
    ulong _e84 = return64_ullmax();
    uint _e85 = return64_kind_3(_e84);
    output[static_cast<uint>(base + 12u)] = static_cast<ulong>(_e85);
    counter = 0u;
    uint _e95 = input[lane];
    bool take_2 = (_e95 & 1u) != 0u;
    take = bool {};
    local_2 = long_ {};
    local_3 = uint {};
    local_4 = uint {};
    local_5 = false;
    uint2 loop_bound = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        take = take_2;
        bool _e111 = take;
        if (_e111) {
            uint _e112 = counter;
            local_3 = _e112;
            uint _e114 = local_3;
            counter = _e114 + static_cast<uint>(1);
            uint _e118 = counter;
            local_4 = _e118;
            uint _e120 = local_4;
            local_2 = static_cast<long>(_e120);
            long_ _e123 = local_2;
            local = _e123;
            local_5 = true;
            break;
        }
        local = 0L;
        local_5 = true;
        break;
        break;
    }
    long_ _e130 = local;
    output[static_cast<uint>(base + 13u)] = static_cast<ulong>(_e130);
    uint _e136 = counter;
    output[static_cast<uint>(base + 14u)] = static_cast<ulong>(_e136);
    take_1 = bool {};
    local_6 = long_ {};
    local_7 = uint {};
    local_8 = uint {};
    local_9 = false;
    uint2 loop_bound_1 = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound_1 == uint2(0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        take_1 = true;
        bool _e154 = take_1;
        if (_e154) {
            uint _e155 = counter;
            local_7 = _e155;
            uint _e157 = local_7;
            counter = _e157 + static_cast<uint>(1);
            uint _e161 = counter;
            local_8 = _e161;
            uint _e163 = local_8;
            local_6 = static_cast<long>(_e163);
            long_ _e166 = local_6;
            local_1 = _e166;
            local_9 = true;
            break;
        }
        local_1 = 0L;
        local_9 = true;
        break;
        break;
    }
    long_ _e173 = local_1;
    output[static_cast<uint>(base + 15u)] = static_cast<ulong>(_e173);
    uint _e179 = counter;
    output[static_cast<uint>(base + 16u)] = static_cast<ulong>(_e179);
    long_ _e186 = return64_copy_long(1L);
    uint _e187 = return64_kind(_e186);
    output[static_cast<uint>(base + 17u)] = static_cast<ulong>(_e187);
    long _e194 = return64_copy_long_u0020_long(1L);
    uint _e195 = return64_kind_2(_e194);
    output[static_cast<uint>(base + 18u)] = static_cast<ulong>(_e195);
}
