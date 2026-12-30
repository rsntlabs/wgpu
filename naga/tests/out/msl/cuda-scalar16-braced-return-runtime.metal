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
    uint counter = {};
    short local = {};
    short local_1 = {};
    bool take = {};
    short local_2 = {};
    uint local_3 = {};
    uint local_4 = {};
    bool local_5 = {};
    bool take_1 = {};
    short local_6 = {};
    uint local_7 = {};
    uint local_8 = {};
    bool local_9 = {};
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
    output[static_cast<uint>(base + 1u)] = static_cast<uint>(static_cast<int>(_e27));
    short _e34 = return16_zero();
    output[static_cast<uint>(base + 2u)] = static_cast<uint>(static_cast<int>(_e34));
    ushort _e41 = return16_umax();
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(_e41);
    ushort _e47 = return16_uzero();
    output[static_cast<uint>(base + 4u)] = static_cast<uint>(_e47);
    counter = 0u;
    take = bool {};
    local_2 = short {};
    local_3 = uint {};
    local_4 = uint {};
    local_5 = false;
    uint2 loop_bound = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        take = take_2;
        bool _e66 = take;
        if (_e66) {
            uint _e67 = counter;
            local_3 = _e67;
            uint _e69 = local_3;
            counter = _e69 + static_cast<uint>(1);
            uint _e73 = counter;
            local_4 = _e73;
            uint _e75 = local_4;
            local_2 = static_cast<short>(_e75);
            short _e78 = local_2;
            local = _e78;
            local_5 = true;
            break;
        }
        local = static_cast<short>(0);
        local_5 = true;
        break;
        break;
    }
    short _e85 = local;
    output[static_cast<uint>(base + 5u)] = static_cast<uint>(static_cast<int>(_e85));
    uint _e92 = counter;
    output[static_cast<uint>(base + 6u)] = _e92;
    take_1 = bool {};
    local_6 = short {};
    local_7 = uint {};
    local_8 = uint {};
    local_9 = false;
    uint2 loop_bound_1 = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound_1 == uint2(0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        take_1 = true;
        bool _e109 = take_1;
        if (_e109) {
            uint _e110 = counter;
            local_7 = _e110;
            uint _e112 = local_7;
            counter = _e112 + static_cast<uint>(1);
            uint _e116 = counter;
            local_8 = _e116;
            uint _e118 = local_8;
            local_6 = static_cast<short>(_e118);
            short _e121 = local_6;
            local_1 = _e121;
            local_9 = true;
            break;
        }
        local_1 = static_cast<short>(0);
        local_9 = true;
        break;
        break;
    }
    short _e128 = local_1;
    output[static_cast<uint>(base + 7u)] = static_cast<uint>(static_cast<int>(_e128));
    uint _e135 = counter;
    output[static_cast<uint>(base + 8u)] = _e135;
    short _e143 = return16_copy_short(static_cast<short>(naga_neg(7)));
    output[static_cast<uint>(base + 9u)] = static_cast<uint>(static_cast<int>(_e143));
    ushort _e152 = return16_copy_unsigned_u0020_short(static_cast<ushort>(65535));
    output[static_cast<uint>(base + 10u)] = static_cast<uint>(_e152);
}
