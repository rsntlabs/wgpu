// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_4[1];

int finite_value(
    float value
) {
    return static_cast<int>((as_type<uint>(value) & 2147483647u) < 2139095040u);
}

int infinite_value(
    float value_1
) {
    return static_cast<int>((as_type<uint>(value_1) & 2147483647u) == 2139095040u);
}

int nan_value(
    float value_2
) {
    return static_cast<int>((as_type<uint>(value_2) & 2147483647u) > 2139095040u);
}

int sign_value(
    float value_3
) {
    return static_cast<int>((as_type<uint>(value_3) & 2147483648u) != 0u);
}

uint result_kind(
    int value_4
) {
    return 10u + static_cast<uint>(value_4);
}

int signbit(
    bool value_5
) {
    int local_5 = {};
    if (value_5) {
        local_5 = 7;
    } else {
        local_5 = 9;
    }
    int _e6 = local_5;
    return _e6;
}
int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}


struct float_classificationInput {
};
kernel void float_classification(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_4 const& input [[buffer(0)]]
, device type_4& output [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    int cursor = {};
    bool local = {};
    uint local_1 = {};
    uint local_2 = {};
    uint local_3 = {};
    uint local_4 = {};
    int alias_cursor = {};
    uint index = threadIdx.x + (blockIdx.x * 32u);
    if (index >= 544u) {
        return;
    }
    uint bits = input[index];
    uint base = 4u + (index * 33u);
    float value_6 = as_type<float>(bits);
    output[base] = static_cast<uint>(static_cast<int>((as_type<uint>(value_6) & 2147483647u) < 2139095040u));
    output[static_cast<uint>(base + 1u)] = static_cast<uint>(static_cast<int>((as_type<uint>(value_6) & 2147483647u) == 2139095040u));
    output[static_cast<uint>(base + 2u)] = static_cast<uint>(static_cast<int>((as_type<uint>(value_6) & 2147483647u) > 2139095040u));
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(static_cast<int>((as_type<uint>(value_6) & 2147483648u) != 0u));
    int _e59 = finite_value(value_6);
    output[static_cast<uint>(base + 4u)] = static_cast<uint>(_e59);
    int _e65 = infinite_value(value_6);
    output[static_cast<uint>(base + 5u)] = static_cast<uint>(_e65);
    int _e71 = nan_value(value_6);
    output[static_cast<uint>(base + 6u)] = static_cast<uint>(_e71);
    int _e77 = sign_value(value_6);
    output[static_cast<uint>(base + 7u)] = static_cast<uint>(_e77);
    uint _e89 = result_kind(static_cast<int>((as_type<uint>(value_6) & 2147483647u) > 2139095040u));
    output[static_cast<uint>(base + 8u)] = _e89;
    cursor = 0;
    int _e96 = cursor;
    cursor = as_type<int>(as_type<uint>(_e96) + as_type<uint>(1));
    uint _e103 = input[static_cast<uint>(index + static_cast<uint>(_e96))];
    output[static_cast<uint>(base + 9u)] = static_cast<uint>(static_cast<int>((as_type<uint>(as_type<float>(_e103)) & 2147483648u) != 0u));
    int _e116 = cursor;
    output[static_cast<uint>(base + 10u)] = static_cast<uint>(_e116);
    int _e123 = signbit(true);
    output[static_cast<uint>(base + 11u)] = static_cast<uint>(_e123);
    if (static_cast<int>((as_type<uint>(value_6) & 2147483647u) < 2139095040u) != 0) {
        output[static_cast<uint>(base + 12u)] = 2u;
    } else {
        if (static_cast<int>((as_type<uint>(value_6) & 2147483647u) == 2139095040u) != 0) {
            output[static_cast<uint>(base + 12u)] = 3u;
        } else {
            output[static_cast<uint>(base + 12u)] = 4u;
        }
    }
    local = false;
    if (false) {
        int _e162 = cursor;
        cursor = as_type<int>(as_type<uint>(_e162) + as_type<uint>(1));
        local = static_cast<int>((as_type<uint>(value_6 + static_cast<float>(_e162)) & 2147483647u) > 2139095040u) != 0;
    }
    bool _e175 = local;
    output[static_cast<uint>(base + 13u)] = static_cast<uint>(_e175);
    int _e181 = cursor;
    output[static_cast<uint>(base + 14u)] = static_cast<uint>(_e181);
    output[static_cast<uint>(base + 15u)] = static_cast<uint>(static_cast<int>((as_type<uint>(static_cast<float>(3)) & 2147483647u) < 2139095040u));
    output[static_cast<uint>(base + 16u)] = static_cast<uint>(static_cast<int>((as_type<uint>(0.0) & 2147483648u) != 0u));
    output[static_cast<uint>(base + 17u)] = static_cast<uint>(static_cast<int>((as_type<uint>(-(0.0)) & 2147483648u) != 0u));
    int _e227 = sign_value(-(0.0));
    output[static_cast<uint>(base + 18u)] = static_cast<uint>(_e227);
    local_1 = 2139095040u;
    uint _e235 = local_1;
    output[static_cast<uint>(base + 19u)] = static_cast<uint>(static_cast<int>((as_type<uint>(as_type<float>(_e235)) & 2147483647u) < 2139095040u));
    local_2 = 2139095040u;
    uint _e250 = local_2;
    output[static_cast<uint>(base + 20u)] = static_cast<uint>(static_cast<int>((as_type<uint>(as_type<float>(_e250)) & 2147483647u) == 2139095040u));
    local_3 = 4286578689u;
    uint _e265 = local_3;
    output[static_cast<uint>(base + 21u)] = static_cast<uint>(static_cast<int>((as_type<uint>(as_type<float>(_e265)) & 2147483647u) > 2139095040u));
    local_4 = 4286578689u;
    uint _e280 = local_4;
    output[static_cast<uint>(base + 22u)] = static_cast<uint>(static_cast<int>((as_type<uint>(as_type<float>(_e280)) & 2147483648u) != 0u));
    output[static_cast<uint>(base + 23u)] = static_cast<uint>(static_cast<int>((as_type<uint>(value_6) & 2147483647u) < 2139095040u));
    output[static_cast<uint>(base + 24u)] = static_cast<uint>(static_cast<int>((as_type<uint>(value_6) & 2147483647u) == 2139095040u));
    output[static_cast<uint>(base + 25u)] = static_cast<uint>(static_cast<int>((as_type<uint>(value_6) & 2147483647u) > 2139095040u));
    output[static_cast<uint>(base + 26u)] = static_cast<uint>(static_cast<int>((as_type<uint>(value_6) & 2147483648u) != 0u));
    output[static_cast<uint>(base + 27u)] = static_cast<uint>(static_cast<int>((as_type<uint>(static_cast<float>(3)) & 2147483647u) < 2139095040u));
    output[static_cast<uint>(base + 28u)] = static_cast<uint>(static_cast<int>((as_type<uint>(static_cast<float>(0u)) & 2147483647u) == 2139095040u));
    output[static_cast<uint>(base + 29u)] = static_cast<uint>(static_cast<int>((as_type<uint>(static_cast<float>(true)) & 2147483647u) > 2139095040u));
    output[static_cast<uint>(base + 30u)] = static_cast<uint>(static_cast<int>((as_type<uint>(static_cast<float>(naga_neg(3))) & 2147483648u) != 0u));
    alias_cursor = 0;
    int _e392 = alias_cursor;
    alias_cursor = as_type<int>(as_type<uint>(_e392) + as_type<uint>(1));
    uint _e399 = input[static_cast<uint>(index + static_cast<uint>(_e392))];
    output[static_cast<uint>(base + 31u)] = static_cast<uint>(static_cast<int>((as_type<uint>(as_type<float>(_e399)) & 2147483648u) != 0u));
    int _e412 = alias_cursor;
    output[static_cast<uint>(base + 32u)] = static_cast<uint>(_e412);
}
