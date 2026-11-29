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
typedef long_ type_3[1];
typedef unsigned_long type_4[1];
struct type_5 {
    uint value;
    char _pad1[12];
};
struct type_7 {
    long_ inner[3];
};

uint scalar64_kind(
    long_ value
) {
    return 1u;
}

uint scalar64_kind_1(
    unsigned_long value_1
) {
    return 2u;
}

uint scalar64_kind_2(
    long value_2
) {
    return 3u;
}

uint scalar64_kind_3(
    ulong value_3
) {
    return 4u;
}
long naga_neg(long val) {
    return as_type<long>(-as_type<ulong>(val));
}


struct scalar64_braced_assignmentInput {
};
[[max_total_threads_per_threadgroup(4)]] kernel void scalar64_braced_assignment(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_3 const& input [[buffer(0)]]
, device type_4& output [[buffer(1)]]
, constant type_5& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    long_ s = {};
    uint local = {};
    uint local_1 = {};
    uint local_2 = {};
    unsigned_long u = {};
    uint local_3 = {};
    uint local_4 = {};
    long ll = {};
    uint local_5 = {};
    uint local_6 = {};
    ulong ull = {};
    uint local_7 = {};
    uint local_8 = {};
    uint local_9 = {};
    uint local_10 = {};
    uint local_11 = {};
    uint local_12 = {};
    type_7 values = {};
    uint cursor = {};
    uint local_13 = {};
    uint local_14 = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    uint base = 4u + (lane * 20u);
    s = 9L;
    long_ _e19 = input[lane];
    s = _e19;
    long_ _e20 = s;
    output[base] = static_cast<ulong>(_e20);
    s = as_type<long>(as_type<ulong>(naga_neg(9223372036854775807L)) - as_type<ulong>(1L));
    long_ _e28 = s;
    local = static_cast<uint>(base + 1u);
    uint _e34 = local;
    output[_e34] = static_cast<ulong>(_e28);
    s = 9223372036854775807L;
    long_ _e37 = s;
    local_1 = static_cast<uint>(base + 2u);
    uint _e43 = local_1;
    output[_e43] = static_cast<ulong>(_e37);
    s = 0L;
    long_ _e46 = s;
    local_2 = static_cast<uint>(base + 3u);
    uint _e52 = local_2;
    output[_e52] = static_cast<ulong>(_e46);
    u = 7uL;
    u = 18446744073709551615uL;
    unsigned_long _e57 = u;
    local_3 = static_cast<uint>(base + 4u);
    uint _e62 = local_3;
    output[_e62] = _e57;
    u = 0uL;
    unsigned_long _e65 = u;
    local_4 = static_cast<uint>(base + 5u);
    uint _e70 = local_4;
    output[_e70] = _e65;
    ll = 9L;
    ll = as_type<long>(as_type<ulong>(naga_neg(9223372036854775807L)) - as_type<ulong>(1L));
    long _e78 = ll;
    local_5 = static_cast<uint>(base + 6u);
    uint _e84 = local_5;
    output[_e84] = static_cast<ulong>(_e78);
    ll = 0L;
    long _e87 = ll;
    local_6 = static_cast<uint>(base + 7u);
    uint _e93 = local_6;
    output[_e93] = static_cast<ulong>(_e87);
    ull = 7uL;
    ull = 18446744073709551615uL;
    ulong _e98 = ull;
    local_7 = static_cast<uint>(base + 8u);
    uint _e103 = local_7;
    output[_e103] = _e98;
    ull = 0uL;
    ulong _e106 = ull;
    local_8 = static_cast<uint>(base + 9u);
    uint _e111 = local_8;
    output[_e111] = _e106;
    s = 1L;
    long_ _e114 = s;
    uint _e115 = scalar64_kind(_e114);
    local_9 = static_cast<uint>(base + 10u);
    uint _e121 = local_9;
    output[_e121] = static_cast<ulong>(_e115);
    u = 1uL;
    unsigned_long _e124 = u;
    uint _e125 = scalar64_kind_1(_e124);
    local_10 = static_cast<uint>(base + 11u);
    uint _e131 = local_10;
    output[_e131] = static_cast<ulong>(_e125);
    ll = 1L;
    long _e134 = ll;
    uint _e135 = scalar64_kind_2(_e134);
    local_11 = static_cast<uint>(base + 12u);
    uint _e141 = local_11;
    output[_e141] = static_cast<ulong>(_e135);
    ull = 1uL;
    ulong _e144 = ull;
    uint _e145 = scalar64_kind_3(_e144);
    local_12 = static_cast<uint>(base + 13u);
    uint _e151 = local_12;
    output[_e151] = static_cast<ulong>(_e145);
    values.inner[0] = 9L;
    values.inner[1] = 8L;
    values.inner[2] = 7L;
    cursor = 0u;
    uint _e162 = cursor;
    cursor = _e162 + static_cast<uint>(1);
    uint _e166 = cursor;
    uint _e168 = cursor;
    cursor = _e168 + static_cast<uint>(1);
    values.inner[_e168] = static_cast<long>(_e166);
    uint _e173 = cursor;
    local_13 = static_cast<uint>(base + 14u);
    uint _e179 = local_13;
    output[_e179] = static_cast<ulong>(_e173);
    long_ _e183 = values.inner[1];
    local_14 = static_cast<uint>(base + 15u);
    uint _e189 = local_14;
    output[_e189] = static_cast<ulong>(_e183);
}
