// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_3[1];
struct type_4 {
    uint value;
    char _pad1[12];
};

uint float_limit_kind(
    int value
) {
    return 1u;
}

uint float_limit_kind_1(
    float value_1
) {
    return 2u;
}
int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}


struct float_header_runtimeInput {
};
kernel void float_header_runtime(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_3 const& input [[buffer(0)]]
, device type_3& output [[buffer(1)]]
, constant type_4& count [[buffer(2)]]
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
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    uint base = 4u + (lane * 16u);
    output[base] = as_type<uint>(340282350000000000000000000000000000000.0);
    local = static_cast<uint>(base + 1u);
    uint _e25 = local;
    output[_e25] = as_type<uint>(0.000000000000000000000000000000000000011754944);
    local_1 = static_cast<uint>(base + 2u);
    uint _e33 = local_1;
    output[_e33] = as_type<uint>(0.00000011920929);
    local_2 = static_cast<uint>(base + 3u);
    uint _e41 = local_2;
    output[_e41] = static_cast<uint>(2);
    local_3 = static_cast<uint>(base + 4u);
    uint _e49 = local_3;
    output[_e49] = static_cast<uint>(24);
    local_4 = static_cast<uint>(base + 5u);
    uint _e57 = local_4;
    output[_e57] = static_cast<uint>(6);
    local_5 = static_cast<uint>(base + 6u);
    uint _e65 = local_5;
    output[_e65] = static_cast<uint>(9);
    local_6 = static_cast<uint>(base + 7u);
    uint _e74 = local_6;
    output[_e74] = static_cast<uint>(naga_neg(125));
    local_7 = static_cast<uint>(base + 8u);
    uint _e82 = local_7;
    output[_e82] = static_cast<uint>(128);
    uint _e86 = float_limit_kind(naga_neg(125));
    local_8 = static_cast<uint>(base + 9u);
    uint _e91 = local_8;
    output[_e91] = _e86;
    uint _e94 = float_limit_kind_1(0.000000000000000000000000000000000000000000001);
    local_9 = static_cast<uint>(base + 10u);
    uint _e99 = local_9;
    output[_e99] = _e94;
    uint _e103 = input[lane];
    local_10 = static_cast<uint>(base + 11u);
    uint _e112 = local_10;
    output[_e112] = static_cast<uint>(as_type<float>(_e103) >= 0.000000000000000000000000000000000000011754944);
}
