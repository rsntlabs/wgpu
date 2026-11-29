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
    int1_ local_26 = {};
    local_26 = int1_ {};
    int1_ _e2 = local_26;
    return _e2;
}

uint1_ return1_uzero(
) {
    uint1_ local_27 = {};
    local_27 = uint1_ {};
    uint1_ _e2 = local_27;
    return _e2;
}

float1_ return1_fzero(
) {
    float1_ local_28 = {};
    local_28 = float1_ {};
    float1_ _e2 = local_28;
    return _e2;
}

uint1_ return1_word(
    uint value
) {
    uint1_ local_29 = {};
    local_29.x = value;
    uint1_ _e3 = local_29;
    return _e3;
}

float1_ return1_real(
) {
    float1_ local_30 = {};
    local_30.x = static_cast<float>(3);
    float1_ _e4 = local_30;
    return _e4;
}

float1_ return1_real_copy(
    float1_ value_1
) {
    float1_ value_2 = {};
    float1_ local_31 = {};
    value_2 = value_1;
    float1_ _e3 = value_2;
    local_31 = _e3;
    float1_ _e4 = local_31;
    return _e4;
}

int1_ return1_copy_int1_(
    int1_ value_3
) {
    int1_ value_4 = {};
    int1_ local_32 = {};
    value_4 = value_3;
    int1_ _e3 = value_4;
    local_32 = _e3;
    int1_ _e4 = local_32;
    return _e4;
}

uint1_ return1_copy_uint1_(
    uint1_ value_5
) {
    uint1_ value_6 = {};
    uint1_ local_33 = {};
    value_6 = value_5;
    uint1_ _e3 = value_6;
    local_33 = _e3;
    uint1_ _e4 = local_33;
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
    uint local = {};
    float1_ empty_real = {};
    uint local_1 = {};
    uint1_ word = {};
    uint local_2 = {};
    float1_ real = {};
    uint local_3 = {};
    uint counter = {};
    uint local_4 = {};
    int1_ local_5 = {};
    uint local_6 = {};
    uint local_7 = {};
    uint1_ copied = {};
    uint local_8 = {};
    float1_ copied_real = {};
    uint local_9 = {};
    bool early = {};
    int1_ local_10 = {};
    int local_11 = {};
    int1_ local_12 = {};
    int local_13 = {};
    uint local_14 = {};
    uint local_15 = {};
    uint local_16 = {};
    uint local_17 = {};
    bool local_18 = {};
    uint local_19 = {};
    uint local_20 = {};
    uint local_21 = {};
    uint local_22 = {};
    uint local_23 = {};
    int1_ local_24 = {};
    int1_ local_25 = {};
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
    local = static_cast<uint>(base + 1u);
    uint _e28 = local;
    output[_e28] = int1_ {static_cast<int>(_e21)};
    float1_ _e30 = return1_fzero();
    empty_real = _e30;
    float _e33 = empty_real.x;
    local_1 = static_cast<uint>(base + 2u);
    uint _e40 = local_1;
    output[_e40] = int1_ {naga_f2i32(_e33)};
    int _e45 = input[lane].x;
    uint1_ _e47 = return1_word(static_cast<uint>(_e45));
    word = _e47;
    uint _e50 = word.x;
    local_2 = static_cast<uint>(base + 3u);
    uint _e57 = local_2;
    output[_e57] = int1_ {static_cast<int>(_e50)};
    float1_ _e59 = return1_real();
    real = _e59;
    float _e62 = real.x;
    local_3 = static_cast<uint>(base + 4u);
    uint _e69 = local_3;
    output[_e69] = int1_ {naga_f2i32(_e62)};
    counter = 0u;
    early = bool {};
    local_10 = int1_ {};
    local_11 = int {};
    local_12 = int1_ {};
    local_13 = int {};
    local_14 = uint {};
    local_15 = uint {};
    local_16 = uint {};
    local_17 = uint {};
    local_18 = false;
    uint2 loop_bound = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        early = (lane & 1u) != 0u;
        bool _e98 = early;
        if (_e98) {
            uint _e99 = counter;
            local_19 = _e99;
            uint _e101 = local_19;
            local_14 = _e101;
            uint _e103 = local_14;
            counter = _e103 + static_cast<uint>(1);
            uint _e107 = counter;
            local_20 = _e107;
            uint _e109 = local_20;
            local_15 = _e109;
            uint _e111 = local_15;
            local_11 = static_cast<int>(_e111);
            int _e114 = local_11;
            local_10.x = _e114;
            int1_ _e117 = local_10;
            local_5 = _e117;
            local_18 = true;
            break;
        }
        uint _e120 = counter;
        local_21 = _e120;
        uint _e122 = local_21;
        counter = _e122 + 3u;
        uint _e125 = counter;
        local_22 = _e125;
        uint _e127 = local_22;
        local_16 = _e127;
        uint _e129 = local_16;
        counter = _e129 + static_cast<uint>(1);
        uint _e133 = counter;
        local_23 = _e133;
        uint _e135 = local_23;
        local_17 = _e135;
        uint _e137 = local_17;
        local_13 = static_cast<int>(_e137);
        int _e140 = local_13;
        local_12.x = _e140;
        int1_ _e143 = local_12;
        local_5 = _e143;
        local_18 = true;
        break;
        break;
    }
    int1_ _e147 = local_5;
    local_4 = static_cast<uint>(base + 5u);
    uint _e152 = local_4;
    output[_e152] = _e147;
    uint _e154 = counter;
    local_6 = static_cast<uint>(base + 6u);
    uint _e161 = local_6;
    output[_e161] = int1_ {static_cast<int>(_e154)};
    int1_ _e164 = input[lane];
    local_25 = _e164;
    int1_ _e166 = local_25;
    local_24 = _e166;
    int1_ _e168 = local_24;
    int1_ _e169 = return1_copy_int1_(_e168);
    local_7 = static_cast<uint>(base + 7u);
    uint _e174 = local_7;
    output[_e174] = _e169;
    int _e178 = input[lane].x;
    uint1_ _e182 = return1_word(static_cast<uint>(_e178) + 1u);
    uint1_ _e183 = return1_copy_uint1_(_e182);
    copied = _e183;
    uint _e186 = copied.x;
    local_8 = static_cast<uint>(base + 8u);
    uint _e193 = local_8;
    output[_e193] = int1_ {static_cast<int>(_e186)};
    float1_ _e195 = real;
    float1_ _e196 = return1_real_copy(_e195);
    copied_real = _e196;
    float _e199 = copied_real.x;
    local_9 = static_cast<uint>(base + 9u);
    uint _e206 = local_9;
    output[_e206] = int1_ {naga_f2i32(_e199)};
}
