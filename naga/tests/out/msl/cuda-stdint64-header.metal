// language: metal2.3
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
    uint size2;
};

typedef long long_;
typedef ulong unsigned_long;
typedef long_ type_3[1];
typedef unsigned_long type_4[1];
struct type_5 {
    uint value;
    char _pad1[12];
};

uint kind(
    long_ value
) {
    return 1u;
}

uint kind_1(
    unsigned_long value_1
) {
    return 2u;
}

uint kind_2(
    long value_2
) {
    return 3u;
}

uint kind_3(
    ulong value_3
) {
    return 4u;
}
long naga_neg(long val) {
    return as_type<long>(-as_type<ulong>(val));
}


struct stdint64_wordsInput {
};
[[max_total_threads_per_threadgroup(4)]] kernel void stdint64_words(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_3 const& signed_input [[buffer(0)]]
, device type_4 const& unsigned_input [[buffer(1)]]
, device type_4& output [[buffer(2)]]
, constant type_5& count [[buffer(3)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(4)]]
) {
    uint cursor = {};
    uint local = {};
    uint local_1 = {};
    uint local_2 = {};
    uint local_3 = {};
    uint local_4 = {};
    uint local_5 = {};
    uint local_6 = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    cursor = lane;
    uint _e12 = cursor;
    cursor = _e12 + static_cast<uint>(1);
    long_ s = signed_input[_e12];
    unsigned_long u = unsigned_input[lane];
    uint base = 2u + (lane * 8u);
    output[base] = static_cast<ulong>(s);
    local = static_cast<uint>(base + 1u);
    uint _e33 = local;
    output[_e33] = u;
    uint _e35 = kind(s);
    local_1 = static_cast<uint>(base + 2u);
    uint _e41 = local_1;
    output[_e41] = static_cast<ulong>(_e35);
    uint _e43 = kind_1(u);
    local_2 = static_cast<uint>(base + 3u);
    uint _e49 = local_2;
    output[_e49] = static_cast<ulong>(_e43);
    uint _e51 = kind_2(s);
    local_3 = static_cast<uint>(base + 4u);
    uint _e57 = local_3;
    output[_e57] = static_cast<ulong>(_e51);
    uint _e59 = kind_3(u);
    local_4 = static_cast<uint>(base + 5u);
    uint _e65 = local_4;
    output[_e65] = static_cast<ulong>(_e59);
    local_5 = static_cast<uint>(base + 6u);
    uint _e81 = local_5;
    output[_e81] = static_cast<ulong>(s < as_type<long>(as_type<ulong>(as_type<long>(as_type<ulong>(as_type<long>(as_type<ulong>(naga_neg(9223372036854775807L)) - as_type<ulong>(1L))) + as_type<ulong>(9223372036854775807L))) + as_type<ulong>(1L)));
    uint _e83 = cursor;
    local_6 = static_cast<uint>(base + 7u);
    uint _e89 = local_6;
    output[_e89] = static_cast<ulong>(_e83);
}
