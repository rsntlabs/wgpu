// language: metal2.4
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_4[1];
struct type_5 {
    uint value;
    char _pad1[12];
};

int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}

short return16_min(
) {
    return static_cast<short>(naga_neg(32768));
}

short return16_max(
) {
    return static_cast<short>(32767);
}

short return16_zero(
) {
    return static_cast<short>(0);
}

ushort return16_umax(
) {
    return static_cast<ushort>(65535);
}

ushort return16_uzero(
) {
    return static_cast<ushort>(0);
}

short return16_copy_short(
    short value
) {
    return value;
}

ushort return16_copy_unsigned_u0020_short(
    ushort value_1
) {
    return value_1;
}

struct scalar16_braced_returnInput {
};
[[max_total_threads_per_threadgroup(4)]] kernel void scalar16_braced_return(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_4 const& input [[buffer(0)]]
, device type_4& output [[buffer(1)]]
, constant type_5& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    uint local = {};
    uint local_1 = {};
    uint local_2 = {};
    uint local_3 = {};
    uint counter = {};
    uint local_4 = {};
    short local_5 = {};
    uint local_6 = {};
    uint local_7 = {};
    short local_8 = {};
    uint local_9 = {};
    uint local_10 = {};
    uint local_11 = {};
    bool take = {};
    short local_12 = {};
    uint local_13 = {};
    uint local_14 = {};
    bool local_15 = {};
    uint local_16 = {};
    uint local_17 = {};
    bool take_1 = {};
    short local_18 = {};
    uint local_19 = {};
    uint local_20 = {};
    bool local_21 = {};
    uint local_22 = {};
    uint local_23 = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    uint _e13 = input[lane];
    bool take_2 = (_e13 & 1u) != 0u;
    uint base = 4u + (lane * 12u);
    short _e22 = return16_min();
    output[base] = static_cast<uint>(static_cast<int>(_e22));
    short _e27 = return16_max();
    local = static_cast<uint>(base + 1u);
    uint _e34 = local;
    output[_e34] = static_cast<uint>(static_cast<int>(_e27));
    short _e36 = return16_zero();
    local_1 = static_cast<uint>(base + 2u);
    uint _e43 = local_1;
    output[_e43] = static_cast<uint>(static_cast<int>(_e36));
    ushort _e45 = return16_umax();
    local_2 = static_cast<uint>(base + 3u);
    uint _e51 = local_2;
    output[_e51] = static_cast<uint>(_e45);
    ushort _e53 = return16_uzero();
    local_3 = static_cast<uint>(base + 4u);
    uint _e59 = local_3;
    output[_e59] = static_cast<uint>(_e53);
    counter = 0u;
    take = bool {};
    local_12 = short {};
    local_13 = uint {};
    local_14 = uint {};
    local_15 = false;
    uint2 loop_bound = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        take = take_2;
        bool _e74 = take;
        if (_e74) {
            uint _e75 = counter;
            local_16 = _e75;
            uint _e77 = local_16;
            local_13 = _e77;
            uint _e79 = local_13;
            counter = _e79 + static_cast<uint>(1);
            uint _e83 = counter;
            local_17 = _e83;
            uint _e85 = local_17;
            local_14 = _e85;
            uint _e87 = local_14;
            local_12 = static_cast<short>(_e87);
            short _e90 = local_12;
            local_5 = _e90;
            local_15 = true;
            break;
        }
        local_5 = static_cast<short>(0);
        local_15 = true;
        break;
        break;
    }
    short _e97 = local_5;
    local_4 = static_cast<uint>(base + 5u);
    uint _e104 = local_4;
    output[_e104] = static_cast<uint>(static_cast<int>(_e97));
    uint _e106 = counter;
    local_6 = static_cast<uint>(base + 6u);
    uint _e111 = local_6;
    output[_e111] = _e106;
    take_1 = bool {};
    local_18 = short {};
    local_19 = uint {};
    local_20 = uint {};
    local_21 = false;
    uint2 loop_bound_1 = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound_1 == uint2(0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        take_1 = true;
        bool _e125 = take_1;
        if (_e125) {
            uint _e126 = counter;
            local_22 = _e126;
            uint _e128 = local_22;
            local_19 = _e128;
            uint _e130 = local_19;
            counter = _e130 + static_cast<uint>(1);
            uint _e134 = counter;
            local_23 = _e134;
            uint _e136 = local_23;
            local_20 = _e136;
            uint _e138 = local_20;
            local_18 = static_cast<short>(_e138);
            short _e141 = local_18;
            local_8 = _e141;
            local_21 = true;
            break;
        }
        local_8 = static_cast<short>(0);
        local_21 = true;
        break;
        break;
    }
    short _e148 = local_8;
    local_7 = static_cast<uint>(base + 7u);
    uint _e155 = local_7;
    output[_e155] = static_cast<uint>(static_cast<int>(_e148));
    uint _e157 = counter;
    local_9 = static_cast<uint>(base + 8u);
    uint _e162 = local_9;
    output[_e162] = _e157;
    short _e167 = return16_copy_short(static_cast<short>(naga_neg(7)));
    local_10 = static_cast<uint>(base + 9u);
    uint _e174 = local_10;
    output[_e174] = static_cast<uint>(static_cast<int>(_e167));
    ushort _e178 = return16_copy_unsigned_u0020_short(static_cast<ushort>(65535));
    local_11 = static_cast<uint>(base + 10u);
    uint _e184 = local_11;
    output[_e184] = static_cast<uint>(_e178);
}
