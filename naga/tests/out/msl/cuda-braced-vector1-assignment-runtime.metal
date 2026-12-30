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
    uint cursor = {};
    int1_ local_2 = {};
    uint1_ words = {};
    uint1_ local_3 = {};
    uint1_ empty_word = {};
    uint1_ local_4 = {};
    uint1_ copy = {};
    float1_ real = {};
    float1_ local_5 = {};
    float1_ empty_real = {};
    float1_ local_6 = {};
    float1_ copied_real = {};
    int1_ local_7 = {};
    int1_ local_8 = {};
    int1_ local_9 = {};
    int1_ local_10 = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    int1_ _e13 = input[lane];
    value = _e13;
    int _e16 = value.x;
    local.x = as_type<int>(as_type<uint>(_e16) + as_type<uint>(10));
    int1_ _e21 = local;
    value = _e21;
    uint base = 1u + (lane * 8u);
    int1_ _e26 = value;
    output[base] = _e26;
    local_1 = int1_ {};
    int1_ _e31 = local_1;
    value = _e31;
    int1_ _e32 = value;
    output[static_cast<uint>(base + 6u)] = _e32;
    cursor = 0u;
    uint _e39 = cursor;
    cursor = _e39 + static_cast<uint>(1);
    uint _e43 = cursor;
    local_2.x = static_cast<int>(_e43);
    int1_ _e47 = local_2;
    uint _e48 = cursor;
    cursor = _e48 + static_cast<uint>(1);
    output[static_cast<uint>(base + _e48)] = _e47;
    words.x = 7u;
    local_3 = uint1_ {};
    uint1_ _e60 = local_3;
    words = _e60;
    uint1_ _e61 = words;
    empty_word = _e61;
    int _e65 = input[lane].x;
    local_4.x = static_cast<uint>(_e65);
    uint1_ _e69 = local_4;
    words = _e69;
    copy.x = 0u;
    uint1_ _e73 = words;
    copy = _e73;
    real.x = 9.0;
    local_5 = float1_ {};
    float1_ _e79 = local_5;
    real = _e79;
    float1_ _e80 = real;
    empty_real = _e80;
    local_6.x = 2.0;
    float1_ _e85 = local_6;
    real = _e85;
    copied_real.x = 0.0;
    float1_ _e89 = real;
    copied_real = _e89;
    uint _e90 = cursor;
    local_7.x = static_cast<int>(_e90);
    int1_ _e94 = local_7;
    output[static_cast<uint>(base + 2u)] = _e94;
    uint _e100 = empty_word.x;
    float _e103 = empty_real.x;
    local_8.x = as_type<int>(as_type<uint>(static_cast<int>(_e100)) + as_type<uint>(naga_f2i32(_e103)));
    int1_ _e108 = local_8;
    output[static_cast<uint>(base + 3u)] = _e108;
    uint _e114 = copy.x;
    local_9.x = static_cast<int>(_e114);
    int1_ _e118 = local_9;
    output[static_cast<uint>(base + 4u)] = _e118;
    float _e124 = copied_real.x;
    local_10.x = naga_f2i32(_e124);
    int1_ _e128 = local_10;
    output[static_cast<uint>(base + 5u)] = _e128;
}
