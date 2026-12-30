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
    type_6 values = {};
    uint cursor = {};
    ushort word = {};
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
    output[static_cast<uint>(base + 1u)] = _e26;
    value = static_cast<short>(0);
    short _e32 = value;
    output[static_cast<uint>(base + 2u)] = _e32;
    values.inner[0] = static_cast<short>(9);
    values.inner[1] = static_cast<short>(8);
    values.inner[2] = static_cast<short>(7);
    cursor = 0u;
    uint _e49 = cursor;
    cursor = _e49 + static_cast<uint>(1);
    uint _e53 = cursor;
    uint _e55 = cursor;
    cursor = _e55 + static_cast<uint>(1);
    values.inner[_e55] = static_cast<short>(_e53);
    short _e62 = values.inner[1];
    output[static_cast<uint>(base + 3u)] = _e62;
    short _e69 = input[lane];
    value = _e69;
    short _e70 = value;
    output[static_cast<uint>(base + 4u)] = _e70;
    word = static_cast<ushort>(7);
    word = static_cast<ushort>(65535);
    uint offset = 4u + (lane * 8u);
    ushort _e84 = word;
    observations[offset] = static_cast<uint>(_e84);
    word = static_cast<ushort>(32768);
    ushort _e90 = word;
    observations[static_cast<uint>(offset + 1u)] = static_cast<uint>(_e90);
    word = static_cast<ushort>(0);
    ushort _e97 = word;
    observations[static_cast<uint>(offset + 2u)] = static_cast<uint>(_e97);
    uint _e103 = cursor;
    observations[static_cast<uint>(offset + 3u)] = _e103;
    short _e110 = values.inner[0];
    observations[static_cast<uint>(offset + 4u)] = static_cast<uint>(_e110);
    short _e118 = values.inner[2];
    observations[static_cast<uint>(offset + 5u)] = static_cast<uint>(_e118);
}
