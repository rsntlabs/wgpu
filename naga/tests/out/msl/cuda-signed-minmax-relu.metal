// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef int type_2[1];
typedef uint type_3[1];
struct type_4 {
    uint value;
    char _pad1[12];
};

int maximum(
    int a,
    int b
) {
    return metal::max(metal::max(a, b), 0);
}

int minimum(
    int a_1,
    int b_1
) {
    return metal::max(metal::min(a_1, b_1), 0);
}
int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}


struct select_reluInput {
};
kernel void select_relu(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_2 const& input [[buffer(0)]]
, device type_3& output [[buffer(1)]]
, constant type_4& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    uint counter = {};
    uint cursor = {};
    bool local = {};
    uint count_1 = count.value;
    uint index = threadIdx.x + (blockIdx.x * 4u);
    if (index >= count_1) {
        return;
    }
    uint base = 4u + (index * 12u);
    int a_2 = input[static_cast<uint>(index * 2u)];
    int b_2 = input[static_cast<uint>((index * 2u) + 1u)];
    output[base] = static_cast<uint>(metal::max(metal::max(a_2, b_2), 0));
    output[static_cast<uint>(base + 1u)] = static_cast<uint>(metal::max(metal::min(a_2, b_2), 0));
    int _e42 = maximum(a_2, b_2);
    output[static_cast<uint>(base + 2u)] = static_cast<uint>(_e42);
    int _e48 = minimum(a_2, b_2);
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(_e48);
    counter = 0u;
    uint _e56 = counter;
    counter = _e56 + static_cast<uint>(1);
    uint _e65 = counter;
    counter = _e65 + static_cast<uint>(1);
    output[static_cast<uint>(base + 4u)] = static_cast<uint>(metal::max(metal::max(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e56)) * as_type<uint>(3))) + as_type<uint>(1)), as_type<int>(as_type<uint>(10) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e65)) * as_type<uint>(2))))), 0));
    uint _e82 = counter;
    output[static_cast<uint>(base + 6u)] = _e82;
    counter = 0u;
    uint _e88 = counter;
    counter = _e88 + static_cast<uint>(1);
    uint _e97 = counter;
    counter = _e97 + static_cast<uint>(1);
    output[static_cast<uint>(base + 5u)] = static_cast<uint>(metal::max(metal::min(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e88)) * as_type<uint>(3))) + as_type<uint>(1)), as_type<int>(as_type<uint>(10) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e97)) * as_type<uint>(2))))), 0));
    uint _e114 = counter;
    output[static_cast<uint>(base + 7u)] = _e114;
    cursor = index * 2u;
    uint _e122 = cursor;
    cursor = _e122 + static_cast<uint>(1);
    int _e127 = input[_e122];
    uint _e128 = cursor;
    cursor = _e128 + static_cast<uint>(1);
    int _e133 = input[_e128];
    output[static_cast<uint>(base + 8u)] = static_cast<uint>(metal::max(metal::max(_e127, _e133), 0));
    cursor = index * 2u;
    uint _e144 = cursor;
    cursor = _e144 + static_cast<uint>(1);
    int _e149 = input[_e144];
    uint _e150 = cursor;
    cursor = _e150 + static_cast<uint>(1);
    int _e155 = input[_e150];
    output[static_cast<uint>(base + 9u)] = static_cast<uint>(metal::max(metal::min(_e149, _e155), 0));
    uint _e164 = cursor;
    output[static_cast<uint>(base + 10u)] = _e164;
    bool _e176 = metal::max(metal::min(naga_neg(1), 7), 0) == 0;
    local = _e176;
    if (_e176) {
        local = metal::max(metal::max(naga_neg(1), 7), 0) == 7;
    }
    bool _e186 = local;
    output[static_cast<uint>(base + 11u)] = static_cast<uint>(_e186);
}
