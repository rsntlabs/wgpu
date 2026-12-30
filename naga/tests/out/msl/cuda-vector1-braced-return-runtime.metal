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
struct uint1_ {
    uint x;
};
struct float1_ {
    float x;
};
typedef int1_ type_4[1];
struct type_5 {
    uint value;
    char _pad1[12];
};

int1_ return1_zero(
) {
    int1_ local_10 = {};
    local_10 = int1_ {};
    int1_ _e2 = local_10;
    return _e2;
}

uint1_ return1_uzero(
) {
    uint1_ local_11 = {};
    local_11 = uint1_ {};
    uint1_ _e2 = local_11;
    return _e2;
}

float1_ return1_fzero(
) {
    float1_ local_12 = {};
    local_12 = float1_ {};
    float1_ _e2 = local_12;
    return _e2;
}

uint1_ return1_word(
    uint value
) {
    uint1_ local_13 = {};
    local_13.x = value;
    uint1_ _e3 = local_13;
    return _e3;
}

float1_ return1_real(
) {
    float1_ local_14 = {};
    local_14.x = static_cast<float>(3);
    float1_ _e4 = local_14;
    return _e4;
}

float1_ return1_real_copy(
    float1_ value_1
) {
    float1_ value_2 = {};
    float1_ local_15 = {};
    value_2 = value_1;
    float1_ _e3 = value_2;
    local_15 = _e3;
    float1_ _e4 = local_15;
    return _e4;
}

int1_ return1_copy_int1_(
    int1_ value_3
) {
    int1_ value_4 = {};
    int1_ local_16 = {};
    value_4 = value_3;
    int1_ _e3 = value_4;
    local_16 = _e3;
    int1_ _e4 = local_16;
    return _e4;
}

uint1_ return1_copy_uint1_(
    uint1_ value_5
) {
    uint1_ value_6 = {};
    uint1_ local_17 = {};
    value_6 = value_5;
    uint1_ _e3 = value_6;
    local_17 = _e3;
    uint1_ _e4 = local_17;
    return _e4;
}
int naga_f2i32(float value) {
    return static_cast<int>(metal::clamp(value, -2147483600.0, 2147483500.0));
}


struct vector1_braced_returnInput {
};
kernel void vector1_braced_return(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_4 const& input [[buffer(0)]]
, device type_4& output [[buffer(1)]]
, constant type_5& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    uint1_ empty_word = {};
    float1_ empty_real = {};
    uint1_ word = {};
    float1_ real = {};
    uint counter = {};
    int1_ local = {};
    uint1_ copied = {};
    float1_ copied_real = {};
    bool early = {};
    int1_ local_1 = {};
    int local_2 = {};
    int1_ local_3 = {};
    int local_4 = {};
    uint local_5 = {};
    uint local_6 = {};
    uint local_7 = {};
    uint local_8 = {};
    bool local_9 = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    uint base = 1u + (lane * 12u);
    int1_ _e15 = return1_zero();
    output[base] = _e15;
    uint1_ _e18 = return1_uzero();
    empty_word = _e18;
    uint _e21 = empty_word.x;
    output[static_cast<uint>(base + 1u)] = int1_ {static_cast<int>(_e21)};
    float1_ _e28 = return1_fzero();
    empty_real = _e28;
    float _e31 = empty_real.x;
    output[static_cast<uint>(base + 2u)] = int1_ {naga_f2i32(_e31)};
    int _e41 = input[lane].x;
    uint1_ _e43 = return1_word(static_cast<uint>(_e41));
    word = _e43;
    uint _e46 = word.x;
    output[static_cast<uint>(base + 3u)] = int1_ {static_cast<int>(_e46)};
    float1_ _e53 = return1_real();
    real = _e53;
    float _e56 = real.x;
    output[static_cast<uint>(base + 4u)] = int1_ {naga_f2i32(_e56)};
    counter = 0u;
    early = bool {};
    local_1 = int1_ {};
    local_2 = int {};
    local_3 = int1_ {};
    local_4 = int {};
    local_5 = uint {};
    local_6 = uint {};
    local_7 = uint {};
    local_8 = uint {};
    local_9 = false;
    uint2 loop_bound = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        early = (lane & 1u) != 0u;
        bool _e90 = early;
        if (_e90) {
            uint _e91 = counter;
            local_5 = _e91;
            uint _e93 = local_5;
            counter = _e93 + static_cast<uint>(1);
            uint _e97 = counter;
            local_6 = _e97;
            uint _e99 = local_6;
            local_2 = static_cast<int>(_e99);
            int _e102 = local_2;
            local_1.x = _e102;
            int1_ _e105 = local_1;
            local = _e105;
            local_9 = true;
            break;
        }
        uint _e108 = counter;
        counter = _e108 + 3u;
        uint _e111 = counter;
        local_7 = _e111;
        uint _e113 = local_7;
        counter = _e113 + static_cast<uint>(1);
        uint _e117 = counter;
        local_8 = _e117;
        uint _e119 = local_8;
        local_4 = static_cast<int>(_e119);
        int _e122 = local_4;
        local_3.x = _e122;
        int1_ _e125 = local_3;
        local = _e125;
        local_9 = true;
        break;
        break;
    }
    int1_ _e129 = local;
    output[static_cast<uint>(base + 5u)] = _e129;
    uint _e134 = counter;
    output[static_cast<uint>(base + 6u)] = int1_ {static_cast<int>(_e134)};
    int1_ _e142 = input[lane];
    int1_ _e143 = return1_copy_int1_(_e142);
    output[static_cast<uint>(base + 7u)] = _e143;
    int _e150 = input[lane].x;
    uint1_ _e154 = return1_word(static_cast<uint>(_e150) + 1u);
    uint1_ _e155 = return1_copy_uint1_(_e154);
    copied = _e155;
    uint _e158 = copied.x;
    output[static_cast<uint>(base + 8u)] = int1_ {static_cast<int>(_e158)};
    float1_ _e165 = real;
    float1_ _e166 = return1_real_copy(_e165);
    copied_real = _e166;
    float _e169 = copied_real.x;
    output[static_cast<uint>(base + 9u)] = int1_ {naga_f2i32(_e169)};
}
