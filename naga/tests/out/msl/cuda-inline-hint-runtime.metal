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

int hinted_add(
    int value
) {
    return as_type<int>(as_type<uint>(value) + as_type<uint>(7));
}

int plain_add(
    int value_1
) {
    return as_type<int>(as_type<uint>(value_1) + as_type<uint>(7));
}

uint hinted_copy_unsigned(
    uint value_2
) {
    return value_2;
}

struct inline_hint_runtimeInput {
};
kernel void inline_hint_runtime(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_2 const& input [[buffer(0)]]
, device type_2& output [[buffer(1)]]
, constant type_3& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    uint counter = {};
    uint local = {};
    uint local_1 = {};
    int local_2 = {};
    uint local_3 = {};
    uint local_4 = {};
    uint local_5 = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    uint seed = input[lane];
    counter = 0u;
    uint base = 4u + (lane * 8u);
    int _e21 = hinted_add(static_cast<int>(seed));
    output[base] = static_cast<uint>(_e21);
    int _e26 = plain_add(static_cast<int>(seed));
    local = static_cast<uint>(base + 1u);
    uint _e32 = local;
    output[_e32] = static_cast<uint>(_e26);
    uint _e34 = counter;
    counter = _e34 + static_cast<uint>(1);
    uint _e38 = counter;
    local_2 = static_cast<int>(_e38);
    int _e41 = local_2;
    local_1 = static_cast<uint>(base + 2u);
    uint _e47 = local_1;
    output[_e47] = static_cast<uint>(_e41);
    uint _e49 = counter;
    local_3 = static_cast<uint>(base + 3u);
    uint _e54 = local_3;
    output[_e54] = _e49;
    uint _e56 = hinted_copy_unsigned(seed);
    local_4 = static_cast<uint>(base + 4u);
    uint _e61 = local_4;
    output[_e61] = _e56;
    local_5 = static_cast<uint>(base + 5u);
    uint _e67 = local_5;
    output[_e67] = seed;
}
