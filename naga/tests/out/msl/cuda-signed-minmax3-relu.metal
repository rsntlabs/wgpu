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
    int b,
    int c
) {
    return metal::max(metal::max(metal::max(a, b), c), 0);
}

int minimum(
    int a_1,
    int b_1,
    int c_1
) {
    return metal::max(metal::min(metal::min(a_1, b_1), c_1), 0);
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
    int a_2 = input[static_cast<uint>(index * 3u)];
    int b_2 = input[static_cast<uint>((index * 3u) + 1u)];
    int c_2 = input[static_cast<uint>((index * 3u) + 2u)];
    output[base] = static_cast<uint>(metal::max(metal::max(metal::max(a_2, b_2), c_2), 0));
    output[static_cast<uint>(base + 1u)] = static_cast<uint>(metal::max(metal::min(metal::min(a_2, b_2), c_2), 0));
    int _e51 = maximum(a_2, b_2, c_2);
    output[static_cast<uint>(base + 2u)] = static_cast<uint>(_e51);
    int _e57 = minimum(a_2, b_2, c_2);
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(_e57);
    counter = 0u;
    uint _e65 = counter;
    counter = _e65 + static_cast<uint>(1);
    uint _e74 = counter;
    counter = _e74 + static_cast<uint>(1);
    uint _e83 = counter;
    counter = _e83 + static_cast<uint>(1);
    output[static_cast<uint>(base + 4u)] = static_cast<uint>(metal::max(metal::max(metal::max(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e65)) * as_type<uint>(3))) + as_type<uint>(1)), as_type<int>(as_type<uint>(10) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e74)) * as_type<uint>(2))))), as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e83)) * as_type<uint>(5))) + as_type<uint>(2))), 0));
    uint _e101 = counter;
    output[static_cast<uint>(base + 6u)] = _e101;
    counter = 0u;
    uint _e107 = counter;
    counter = _e107 + static_cast<uint>(1);
    uint _e116 = counter;
    counter = _e116 + static_cast<uint>(1);
    uint _e125 = counter;
    counter = _e125 + static_cast<uint>(1);
    output[static_cast<uint>(base + 5u)] = static_cast<uint>(metal::max(metal::min(metal::min(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e107)) * as_type<uint>(3))) + as_type<uint>(1)), as_type<int>(as_type<uint>(10) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e116)) * as_type<uint>(2))))), as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e125)) * as_type<uint>(5))) + as_type<uint>(2))), 0));
    uint _e143 = counter;
    output[static_cast<uint>(base + 7u)] = _e143;
    cursor = index * 3u;
    uint _e151 = cursor;
    cursor = _e151 + static_cast<uint>(1);
    int _e156 = input[_e151];
    uint _e157 = cursor;
    cursor = _e157 + static_cast<uint>(1);
    int _e162 = input[_e157];
    uint _e163 = cursor;
    cursor = _e163 + static_cast<uint>(1);
    int _e168 = input[_e163];
    output[static_cast<uint>(base + 8u)] = static_cast<uint>(metal::max(metal::max(metal::max(_e156, _e162), _e168), 0));
    cursor = index * 3u;
    uint _e180 = cursor;
    cursor = _e180 + static_cast<uint>(1);
    int _e185 = input[_e180];
    uint _e186 = cursor;
    cursor = _e186 + static_cast<uint>(1);
    int _e191 = input[_e186];
    uint _e192 = cursor;
    cursor = _e192 + static_cast<uint>(1);
    int _e197 = input[_e192];
    output[static_cast<uint>(base + 9u)] = static_cast<uint>(metal::max(metal::min(metal::min(_e185, _e191), _e197), 0));
    uint _e207 = cursor;
    output[static_cast<uint>(base + 10u)] = _e207;
    bool _e221 = metal::max(metal::min(metal::min(naga_neg(1), 3), 7), 0) == 0;
    local = _e221;
    if (_e221) {
        local = metal::max(metal::max(metal::max(naga_neg(1), 3), 7), 0) == 7;
    }
    bool _e233 = local;
    output[static_cast<uint>(base + 11u)] = static_cast<uint>(_e233);
}
