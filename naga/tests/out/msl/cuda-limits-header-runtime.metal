// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_2[1];
struct type_3 {
    uint value;
    char _pad1[12];
};

uint limit_kind(
    int value
) {
    return 1u;
}

uint limit_kind_1(
    uint value_1
) {
    return 2u;
}
int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}


struct limits_header_runtimeInput {
};
kernel void limits_header_runtime(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_2 const& input [[buffer(0)]]
, device type_2& output [[buffer(1)]]
, constant type_3& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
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
    uint bits = input[lane];
    uint base = 4u + (lane * 12u);
    output[base] = (bits & static_cast<uint>(2147483647)) | (bits & static_cast<uint>(as_type<int>(as_type<uint>(naga_neg(2147483647)) - as_type<uint>(1))));
    local = static_cast<uint>(base + 1u);
    uint _e36 = local;
    output[_e36] = bits ^ 4294967295u;
    uint _e42 = limit_kind(as_type<int>(as_type<uint>(naga_neg(32767)) - as_type<uint>(1)));
    local_1 = static_cast<uint>(base + 2u);
    uint _e47 = local_1;
    output[_e47] = _e42;
    uint _e50 = limit_kind(32767);
    local_2 = static_cast<uint>(base + 3u);
    uint _e55 = local_2;
    output[_e55] = _e50;
    uint _e58 = limit_kind(65535);
    local_3 = static_cast<uint>(base + 4u);
    uint _e63 = local_3;
    output[_e63] = _e58;
    uint _e66 = limit_kind_1(4294967295u);
    local_4 = static_cast<uint>(base + 5u);
    uint _e71 = local_4;
    output[_e71] = _e66;
    local_5 = static_cast<uint>(base + 6u);
    uint _e79 = local_5;
    output[_e79] = static_cast<uint>(65535);
    local_6 = static_cast<uint>(base + 7u);
    uint _e90 = local_6;
    output[_e90] = static_cast<uint>(as_type<int>(as_type<uint>(naga_neg(32767)) - as_type<uint>(1)));
}
