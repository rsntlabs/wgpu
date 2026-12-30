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
    unsigned_long u = {};
    long ll = {};
    ulong ull = {};
    type_7 values = {};
    uint cursor = {};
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
    output[static_cast<uint>(base + 1u)] = static_cast<ulong>(_e28);
    s = 9223372036854775807L;
    long_ _e35 = s;
    output[static_cast<uint>(base + 2u)] = static_cast<ulong>(_e35);
    s = 0L;
    long_ _e42 = s;
    output[static_cast<uint>(base + 3u)] = static_cast<ulong>(_e42);
    u = 7uL;
    u = 18446744073709551615uL;
    unsigned_long _e51 = u;
    output[static_cast<uint>(base + 4u)] = _e51;
    u = 0uL;
    unsigned_long _e57 = u;
    output[static_cast<uint>(base + 5u)] = _e57;
    ll = 9L;
    ll = as_type<long>(as_type<ulong>(naga_neg(9223372036854775807L)) - as_type<ulong>(1L));
    long _e68 = ll;
    output[static_cast<uint>(base + 6u)] = static_cast<ulong>(_e68);
    ll = 0L;
    long _e75 = ll;
    output[static_cast<uint>(base + 7u)] = static_cast<ulong>(_e75);
    ull = 7uL;
    ull = 18446744073709551615uL;
    ulong _e84 = ull;
    output[static_cast<uint>(base + 8u)] = _e84;
    ull = 0uL;
    ulong _e90 = ull;
    output[static_cast<uint>(base + 9u)] = _e90;
    s = 1L;
    long_ _e96 = s;
    uint _e97 = scalar64_kind(_e96);
    output[static_cast<uint>(base + 10u)] = static_cast<ulong>(_e97);
    u = 1uL;
    unsigned_long _e104 = u;
    uint _e105 = scalar64_kind_1(_e104);
    output[static_cast<uint>(base + 11u)] = static_cast<ulong>(_e105);
    ll = 1L;
    long _e112 = ll;
    uint _e113 = scalar64_kind_2(_e112);
    output[static_cast<uint>(base + 12u)] = static_cast<ulong>(_e113);
    ull = 1uL;
    ulong _e120 = ull;
    uint _e121 = scalar64_kind_3(_e120);
    output[static_cast<uint>(base + 13u)] = static_cast<ulong>(_e121);
    values.inner[0] = 9L;
    values.inner[1] = 8L;
    values.inner[2] = 7L;
    cursor = 0u;
    uint _e136 = cursor;
    cursor = _e136 + static_cast<uint>(1);
    uint _e140 = cursor;
    uint _e142 = cursor;
    cursor = _e142 + static_cast<uint>(1);
    values.inner[_e142] = static_cast<long>(_e140);
    uint _e147 = cursor;
    output[static_cast<uint>(base + 14u)] = static_cast<ulong>(_e147);
    long_ _e155 = values.inner[1];
    output[static_cast<uint>(base + 15u)] = static_cast<ulong>(_e155);
}
