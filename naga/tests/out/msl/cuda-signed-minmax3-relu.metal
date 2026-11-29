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
    uint local = {};
    uint local_1 = {};
    uint local_2 = {};
    uint local_3 = {};
    uint local_4 = {};
    uint local_5 = {};
    uint counter = {};
    uint local_6 = {};
    int local_7 = {};
    int local_8 = {};
    int local_9 = {};
    uint local_10 = {};
    uint local_11 = {};
    int local_12 = {};
    int local_13 = {};
    int local_14 = {};
    uint local_15 = {};
    uint cursor = {};
    uint local_16 = {};
    uint local_17 = {};
    uint local_18 = {};
    uint local_19 = {};
    bool local_20 = {};
    uint count_1 = count.value;
    uint index = threadIdx.x + (blockIdx.x * 4u);
    if (index >= count_1) {
        return;
    }
    uint base = 4u + (index * 12u);
    local = static_cast<uint>(index * 3u);
    uint _e19 = local;
    int a_2 = input[_e19];
    local_1 = static_cast<uint>((index * 3u) + 1u);
    uint _e29 = local_1;
    int b_2 = input[_e29];
    local_2 = static_cast<uint>((index * 3u) + 2u);
    uint _e38 = local_2;
    int c_2 = input[_e38];
    output[base] = static_cast<uint>(metal::max(metal::max(metal::max(a_2, b_2), c_2), 0));
    local_3 = static_cast<uint>(base + 1u);
    uint _e57 = local_3;
    output[_e57] = static_cast<uint>(metal::max(metal::min(metal::min(a_2, b_2), c_2), 0));
    int _e59 = maximum(a_2, b_2, c_2);
    local_4 = static_cast<uint>(base + 2u);
    uint _e65 = local_4;
    output[_e65] = static_cast<uint>(_e59);
    int _e67 = minimum(a_2, b_2, c_2);
    local_5 = static_cast<uint>(base + 3u);
    uint _e73 = local_5;
    output[_e73] = static_cast<uint>(_e67);
    counter = 0u;
    uint _e77 = counter;
    counter = _e77 + static_cast<uint>(1);
    local_7 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e77)) * as_type<uint>(3))) + as_type<uint>(1));
    int _e87 = local_7;
    uint _e88 = counter;
    counter = _e88 + static_cast<uint>(1);
    local_8 = as_type<int>(as_type<uint>(10) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e88)) * as_type<uint>(2))));
    int _e98 = local_8;
    uint _e99 = counter;
    counter = _e99 + static_cast<uint>(1);
    local_9 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e99)) * as_type<uint>(5))) + as_type<uint>(2));
    int _e109 = local_9;
    local_6 = static_cast<uint>(base + 4u);
    uint _e119 = local_6;
    output[_e119] = static_cast<uint>(metal::max(metal::max(metal::max(_e87, _e98), _e109), 0));
    uint _e121 = counter;
    local_10 = static_cast<uint>(base + 6u);
    uint _e126 = local_10;
    output[_e126] = _e121;
    counter = 0u;
    uint _e129 = counter;
    counter = _e129 + static_cast<uint>(1);
    local_12 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e129)) * as_type<uint>(3))) + as_type<uint>(1));
    int _e139 = local_12;
    uint _e140 = counter;
    counter = _e140 + static_cast<uint>(1);
    local_13 = as_type<int>(as_type<uint>(10) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e140)) * as_type<uint>(2))));
    int _e150 = local_13;
    uint _e151 = counter;
    counter = _e151 + static_cast<uint>(1);
    local_14 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e151)) * as_type<uint>(5))) + as_type<uint>(2));
    int _e161 = local_14;
    local_11 = static_cast<uint>(base + 5u);
    uint _e171 = local_11;
    output[_e171] = static_cast<uint>(metal::max(metal::min(metal::min(_e139, _e150), _e161), 0));
    uint _e173 = counter;
    local_15 = static_cast<uint>(base + 7u);
    uint _e178 = local_15;
    output[_e178] = _e173;
    cursor = index * 3u;
    uint _e183 = cursor;
    cursor = _e183 + static_cast<uint>(1);
    int _e188 = input[_e183];
    uint _e189 = cursor;
    cursor = _e189 + static_cast<uint>(1);
    int _e194 = input[_e189];
    uint _e195 = cursor;
    cursor = _e195 + static_cast<uint>(1);
    int _e200 = input[_e195];
    local_16 = static_cast<uint>(base + 8u);
    uint _e210 = local_16;
    output[_e210] = static_cast<uint>(metal::max(metal::max(metal::max(_e188, _e194), _e200), 0));
    cursor = index * 3u;
    uint _e214 = cursor;
    cursor = _e214 + static_cast<uint>(1);
    int _e219 = input[_e214];
    uint _e220 = cursor;
    cursor = _e220 + static_cast<uint>(1);
    int _e225 = input[_e220];
    uint _e226 = cursor;
    cursor = _e226 + static_cast<uint>(1);
    int _e231 = input[_e226];
    local_17 = static_cast<uint>(base + 9u);
    uint _e241 = local_17;
    output[_e241] = static_cast<uint>(metal::max(metal::min(metal::min(_e219, _e225), _e231), 0));
    uint _e243 = cursor;
    local_18 = static_cast<uint>(base + 10u);
    uint _e248 = local_18;
    output[_e248] = _e243;
    bool _e259 = metal::max(metal::min(metal::min(naga_neg(1), 3), 7), 0) == 0;
    local_20 = _e259;
    if (_e259) {
        local_20 = metal::max(metal::max(metal::max(naga_neg(1), 3), 7), 0) == 7;
    }
    bool _e271 = local_20;
    local_19 = static_cast<uint>(base + 11u);
    uint _e277 = local_19;
    output[_e277] = static_cast<uint>(_e271);
}
