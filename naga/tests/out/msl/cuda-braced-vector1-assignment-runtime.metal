// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

struct int1_ {
    int x;
};
typedef int1_ type_1[1];
struct type_3 {
    uint value;
    char _pad1[12];
};
struct uint1_ {
    uint x;
};
struct float1_ {
    float x;
};
int naga_f2i32(float value) {
    return static_cast<int>(metal::clamp(value, -2147483600.0, 2147483500.0));
}


struct braced_vector1_assignmentInput {
};
kernel void braced_vector1_assignment(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1 const& input [[buffer(0)]]
, device type_1& output [[buffer(1)]]
, constant type_3& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    int1_ value = {};
    int1_ local = {};
    int1_ local_1 = {};
    uint local_2 = {};
    uint cursor = {};
    uint local_3 = {};
    int1_ local_4 = {};
    uint1_ words = {};
    uint1_ local_5 = {};
    uint1_ empty_word = {};
    uint1_ local_6 = {};
    uint1_ copy = {};
    uint1_ local_7 = {};
    float1_ real = {};
    float1_ local_8 = {};
    float1_ empty_real = {};
    float1_ local_9 = {};
    float1_ copied_real = {};
    float1_ local_10 = {};
    uint local_11 = {};
    int1_ local_12 = {};
    uint local_13 = {};
    int1_ local_14 = {};
    uint local_15 = {};
    int1_ local_16 = {};
    uint local_17 = {};
    int1_ local_18 = {};
    int1_ local_19 = {};
    int1_ local_20 = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    int1_ _e13 = input[lane];
    local_20 = _e13;
    int1_ _e15 = local_20;
    local_19 = _e15;
    int1_ _e17 = local_19;
    value = _e17;
    int _e20 = value.x;
    local.x = as_type<int>(as_type<uint>(_e20) + as_type<uint>(10));
    int1_ _e25 = local;
    value = _e25;
    uint base = 1u + (lane * 8u);
    int1_ _e30 = value;
    output[base] = _e30;
    local_1 = int1_ {};
    int1_ _e35 = local_1;
    value = _e35;
    int1_ _e36 = value;
    local_2 = static_cast<uint>(base + 6u);
    uint _e41 = local_2;
    output[_e41] = _e36;
    cursor = 0u;
    uint _e45 = cursor;
    cursor = _e45 + static_cast<uint>(1);
    uint _e49 = cursor;
    local_4.x = static_cast<int>(_e49);
    int1_ _e53 = local_4;
    uint _e54 = cursor;
    cursor = _e54 + static_cast<uint>(1);
    local_3 = static_cast<uint>(base + _e54);
    uint _e61 = local_3;
    output[_e61] = _e53;
    words.x = 7u;
    local_5 = uint1_ {};
    uint1_ _e68 = local_5;
    words = _e68;
    uint1_ _e69 = words;
    empty_word = _e69;
    int _e73 = input[lane].x;
    local_6.x = static_cast<uint>(_e73);
    uint1_ _e77 = local_6;
    words = _e77;
    copy.x = 0u;
    uint1_ _e81 = words;
    local_7 = _e81;
    uint1_ _e83 = local_7;
    copy = _e83;
    real.x = 9.0;
    local_8 = float1_ {};
    float1_ _e89 = local_8;
    real = _e89;
    float1_ _e90 = real;
    empty_real = _e90;
    local_9.x = 2.0;
    float1_ _e95 = local_9;
    real = _e95;
    copied_real.x = 0.0;
    float1_ _e99 = real;
    local_10 = _e99;
    float1_ _e101 = local_10;
    copied_real = _e101;
    uint _e102 = cursor;
    local_12.x = static_cast<int>(_e102);
    int1_ _e106 = local_12;
    local_11 = static_cast<uint>(base + 2u);
    uint _e111 = local_11;
    output[_e111] = _e106;
    uint _e114 = empty_word.x;
    float _e117 = empty_real.x;
    local_14.x = as_type<int>(as_type<uint>(static_cast<int>(_e114)) + as_type<uint>(naga_f2i32(_e117)));
    int1_ _e122 = local_14;
    local_13 = static_cast<uint>(base + 3u);
    uint _e127 = local_13;
    output[_e127] = _e122;
    uint _e130 = copy.x;
    local_16.x = static_cast<int>(_e130);
    int1_ _e134 = local_16;
    local_15 = static_cast<uint>(base + 4u);
    uint _e139 = local_15;
    output[_e139] = _e134;
    float _e142 = copied_real.x;
    local_18.x = naga_f2i32(_e142);
    int1_ _e146 = local_18;
    local_17 = static_cast<uint>(base + 5u);
    uint _e151 = local_17;
    output[_e151] = _e146;
}
