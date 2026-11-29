// language: metal2.4
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
    uint size2;
};

typedef short type_1[1];
typedef uint type_3[1];
struct type_4 {
    uint value;
    char _pad1[12];
};
struct type_6 {
    short inner[3];
};
int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}


struct scalar16_braced_assignmentInput {
};
[[max_total_threads_per_threadgroup(4)]] kernel void scalar16_braced_assignment(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1 const& input [[buffer(0)]]
, device type_1& output [[buffer(1)]]
, device type_3& observations [[buffer(2)]]
, constant type_4& count [[buffer(3)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(4)]]
) {
    short value = {};
    uint local = {};
    uint local_1 = {};
    type_6 values = {};
    uint cursor = {};
    uint local_2 = {};
    uint local_3 = {};
    ushort word = {};
    uint local_4 = {};
    uint local_5 = {};
    uint local_6 = {};
    uint local_7 = {};
    uint local_8 = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    uint base = 2u + (lane * 8u);
    value = static_cast<short>(9);
    value = static_cast<short>(naga_neg(32768));
    short _e21 = value;
    output[base] = _e21;
    value = static_cast<short>(32767);
    short _e26 = value;
    local = static_cast<uint>(base + 1u);
    uint _e31 = local;
    output[_e31] = _e26;
    value = static_cast<short>(0);
    short _e34 = value;
    local_1 = static_cast<uint>(base + 2u);
    uint _e39 = local_1;
    output[_e39] = _e34;
    values.inner[0] = static_cast<short>(9);
    values.inner[1] = static_cast<short>(8);
    values.inner[2] = static_cast<short>(7);
    cursor = 0u;
    uint _e53 = cursor;
    cursor = _e53 + static_cast<uint>(1);
    uint _e57 = cursor;
    uint _e59 = cursor;
    cursor = _e59 + static_cast<uint>(1);
    values.inner[_e59] = static_cast<short>(_e57);
    short _e66 = values.inner[1];
    local_2 = static_cast<uint>(base + 3u);
    uint _e71 = local_2;
    output[_e71] = _e66;
    short _e75 = input[lane];
    value = _e75;
    short _e76 = value;
    local_3 = static_cast<uint>(base + 4u);
    uint _e81 = local_3;
    output[_e81] = _e76;
    word = static_cast<ushort>(7);
    word = static_cast<ushort>(65535);
    uint offset = 4u + (lane * 8u);
    ushort _e92 = word;
    observations[offset] = static_cast<uint>(_e92);
    word = static_cast<ushort>(32768);
    ushort _e98 = word;
    local_4 = static_cast<uint>(offset + 1u);
    uint _e104 = local_4;
    observations[_e104] = static_cast<uint>(_e98);
    word = static_cast<ushort>(0);
    ushort _e107 = word;
    local_5 = static_cast<uint>(offset + 2u);
    uint _e113 = local_5;
    observations[_e113] = static_cast<uint>(_e107);
    uint _e115 = cursor;
    local_6 = static_cast<uint>(offset + 3u);
    uint _e120 = local_6;
    observations[_e120] = _e115;
    short _e124 = values.inner[0];
    local_7 = static_cast<uint>(offset + 4u);
    uint _e130 = local_7;
    observations[_e130] = static_cast<uint>(_e124);
    short _e134 = values.inner[2];
    local_8 = static_cast<uint>(offset + 5u);
    uint _e140 = local_8;
    observations[_e140] = static_cast<uint>(_e134);
}
