// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_3[1];
typedef int type_4[1];
struct type_5 {
    uint value;
    char _pad1[12];
};

float forward(
    float value
) {
    return value;
}
int naga_f2i32(float value) {
    return static_cast<int>(metal::clamp(value, -2147483600.0, 2147483500.0));
}


struct convert_valuesInput {
};
kernel void convert_values(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_3 const& input [[buffer(0)]]
, device type_4& output [[buffer(1)]]
, constant type_5& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    uint counter = {};
    int local = {};
    int local_1 = {};
    int extra = {};
    uint count_1 = count.value;
    uint index = threadIdx.x + (blockIdx.x * 4u);
    if (index >= count_1) {
        return;
    }
    uint base = 4u + (index * 8u);
    uint _e17 = input[index];
    float value_1 = as_type<float>(_e17);
    counter = 0u;
    output[base] = naga_f2i32(value_1);
    float _e24 = forward(value_1);
    output[static_cast<uint>(base + 1u)] = naga_f2i32(_e24);
    uint _e30 = counter;
    counter = _e30 + static_cast<uint>(1);
    output[static_cast<uint>(base + 2u)] = naga_f2i32(value_1);
    uint _e39 = counter;
    output[static_cast<uint>(base + 3u)] = static_cast<int>(_e39);
    if ((index & 1u) != 0u) {
        uint _e49 = counter;
        counter = _e49 + static_cast<uint>(1);
        local = naga_f2i32(value_1);
    } else {
        uint _e55 = counter;
        counter = _e55 + static_cast<uint>(1);
        local = naga_f2i32(value_1);
    }
    int _e62 = local;
    output[static_cast<uint>(base + 4u)] = _e62;
    uint _e67 = counter;
    output[static_cast<uint>(base + 5u)] = static_cast<int>(_e67);
    output[static_cast<uint>(base + 6u)] = naga_f2i32(static_cast<float>(16777217));
    local_1 = 7;
    extra = int {};
    extra = 3;
    int _e86 = local_1;
    int _e87 = extra;
    output[static_cast<uint>(base + 7u)] = as_type<int>(as_type<uint>(_e86) + as_type<uint>(_e87));
}
