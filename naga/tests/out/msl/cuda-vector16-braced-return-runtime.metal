// language: metal2.4
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
    uint size2;
};

struct short1_ {
    short x;
};
struct ushort1_ {
    ushort x;
};
struct ushort3_ {
    ushort x;
    ushort y;
    ushort z;
};
struct short3_ {
    short x;
    short y;
    short z;
};
typedef short3_ type_8[1];
typedef uint type_9[1];
struct type_10 {
    uint value;
    char _pad1[12];
};

int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}

short1_ vreturn16_one(
) {
    short1_ local_22 = {};
    local_22.x = static_cast<short>(naga_neg(7));
    short1_ _e5 = local_22;
    return _e5;
}

metal::short2 vreturn16_pair(
) {
    metal::short2 local_23 = {};
    local_23.x = static_cast<short>(naga_neg(32768));
    local_23.y = static_cast<short>(32767);
    metal::short2 _e8 = local_23;
    return _e8;
}

metal::short4 vreturn16_four(
) {
    metal::short4 local_24 = {};
    local_24.x = static_cast<short>(naga_neg(9));
    local_24.y = short {};
    local_24.z = short {};
    local_24.w = short {};
    metal::short4 _e11 = local_24;
    return _e11;
}

ushort1_ vreturn16_uone(
) {
    ushort1_ local_25 = {};
    local_25.x = static_cast<ushort>(65535);
    ushort1_ _e4 = local_25;
    return _e4;
}

metal::ushort2 vreturn16_upair(
) {
    metal::ushort2 local_26 = {};
    local_26.x = static_cast<ushort>(65535);
    local_26.y = static_cast<ushort>(32768);
    metal::ushort2 _e7 = local_26;
    return _e7;
}

ushort3_ vreturn16_empty(
) {
    ushort3_ local_27 = {};
    local_27 = ushort3_ {};
    ushort3_ _e2 = local_27;
    return _e2;
}

metal::ushort4 vreturn16_ufour(
) {
    metal::ushort4 local_28 = {};
    local_28.x = static_cast<ushort>(65535);
    local_28.y = static_cast<ushort>(32768);
    local_28.z = ushort {};
    local_28.w = ushort {};
    metal::ushort4 _e11 = local_28;
    return _e11;
}

short3_ vreturn16_copy_short3_(
    short3_ value
) {
    short3_ value_1 = {};
    short3_ local_29 = {};
    value_1 = value;
    short3_ _e3 = value_1;
    local_29 = _e3;
    short3_ _e4 = local_29;
    return _e4;
}

struct vector16_braced_returnInput {
};
[[max_total_threads_per_threadgroup(4)]] kernel void vector16_braced_return(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_8 const& input [[buffer(0)]]
, device type_8& output [[buffer(1)]]
, device type_9& observations [[buffer(2)]]
, constant type_10& count [[buffer(3)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(4)]]
) {
    uint counter = {};
    short3_ local = {};
    short1_ one = {};
    metal::short2 pair = {};
    metal::short4 four = {};
    ushort3_ empty = {};
    ushort1_ uone = {};
    metal::ushort2 upair = {};
    metal::ushort4 ufour = {};
    bool early = {};
    short3_ local_1 = {};
    short local_2 = {};
    short local_3 = {};
    short local_4 = {};
    short3_ local_5 = {};
    short local_6 = {};
    short local_7 = {};
    short local_8 = {};
    uint local_9 = {};
    uint local_10 = {};
    uint local_11 = {};
    uint local_12 = {};
    uint local_13 = {};
    uint local_14 = {};
    uint local_15 = {};
    uint local_16 = {};
    uint local_17 = {};
    uint local_18 = {};
    uint local_19 = {};
    uint local_20 = {};
    bool local_21 = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    uint base = 1u + (lane * 8u);
    counter = 0u;
    early = bool {};
    local_1 = short3_ {};
    local_2 = short {};
    local_3 = short {};
    local_4 = short {};
    local_5 = short3_ {};
    local_6 = short {};
    local_7 = short {};
    local_8 = short {};
    local_9 = uint {};
    local_10 = uint {};
    local_11 = uint {};
    local_12 = uint {};
    local_13 = uint {};
    local_14 = uint {};
    local_15 = uint {};
    local_16 = uint {};
    local_17 = uint {};
    local_18 = uint {};
    local_19 = uint {};
    local_20 = uint {};
    local_21 = false;
    uint2 loop_bound = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        early = (lane & 1u) != 0u;
        bool _e66 = early;
        if (_e66) {
            uint _e67 = counter;
            local_9 = _e67;
            uint _e69 = local_9;
            counter = _e69 + static_cast<uint>(1);
            uint _e73 = counter;
            local_10 = _e73;
            uint _e75 = local_10;
            local_2 = static_cast<short>(_e75);
            short _e78 = local_2;
            local_1.x = _e78;
            uint _e81 = counter;
            local_11 = _e81;
            uint _e83 = local_11;
            counter = _e83 + static_cast<uint>(1);
            uint _e87 = counter;
            local_12 = _e87;
            uint _e89 = local_12;
            local_3 = static_cast<short>(_e89);
            short _e92 = local_3;
            local_1.y = _e92;
            uint _e94 = counter;
            local_13 = _e94;
            uint _e96 = local_13;
            counter = _e96 + static_cast<uint>(1);
            uint _e100 = counter;
            local_14 = _e100;
            uint _e102 = local_14;
            local_4 = static_cast<short>(_e102);
            short _e105 = local_4;
            local_1.z = _e105;
            short3_ _e107 = local_1;
            local = _e107;
            local_21 = true;
            break;
        }
        uint _e110 = counter;
        counter = _e110 + 3u;
        uint _e113 = counter;
        local_15 = _e113;
        uint _e115 = local_15;
        counter = _e115 + static_cast<uint>(1);
        uint _e119 = counter;
        local_16 = _e119;
        uint _e121 = local_16;
        local_6 = static_cast<short>(_e121);
        short _e124 = local_6;
        local_5.x = _e124;
        uint _e127 = counter;
        local_17 = _e127;
        uint _e129 = local_17;
        counter = _e129 + static_cast<uint>(1);
        uint _e133 = counter;
        local_18 = _e133;
        uint _e135 = local_18;
        local_7 = static_cast<short>(_e135);
        short _e138 = local_7;
        local_5.y = _e138;
        uint _e140 = counter;
        local_19 = _e140;
        uint _e142 = local_19;
        counter = _e142 + static_cast<uint>(1);
        uint _e146 = counter;
        local_20 = _e146;
        uint _e148 = local_20;
        local_8 = static_cast<short>(_e148);
        short _e151 = local_8;
        local_5.z = _e151;
        short3_ _e153 = local_5;
        local = _e153;
        local_21 = true;
        break;
        break;
    }
    short3_ _e157 = local;
    output[base] = _e157;
    short3_ _e162 = input[lane];
    short3_ _e163 = vreturn16_copy_short3_(_e162);
    output[static_cast<uint>(base + 1u)] = _e163;
    short1_ _e168 = vreturn16_one();
    one = _e168;
    metal::short2 _e170 = vreturn16_pair();
    pair = _e170;
    metal::short4 _e172 = vreturn16_four();
    four = _e172;
    ushort3_ _e174 = vreturn16_empty();
    empty = _e174;
    short _e177 = one.x;
    short _e179 = pair.x;
    short _e181 = pair.y;
    output[static_cast<uint>(base + 3u)] = short3_ {_e177, _e179, _e181};
    short _e188 = four.x;
    short _e190 = four.y;
    short _e192 = four.z;
    output[static_cast<uint>(base + 4u)] = short3_ {_e188, _e190, _e192};
    short _e199 = four.w;
    uint _e200 = counter;
    output[static_cast<uint>(base + 5u)] = short3_ {_e199, static_cast<short>(_e200), static_cast<short>(0)};
    ushort _e210 = empty.x;
    ushort _e213 = empty.y;
    ushort _e216 = empty.z;
    output[static_cast<uint>(base + 6u)] = short3_ {static_cast<short>(_e210), static_cast<short>(_e213), static_cast<short>(_e216)};
    ushort1_ _e223 = vreturn16_uone();
    uone = _e223;
    metal::ushort2 _e225 = vreturn16_upair();
    upair = _e225;
    metal::ushort4 _e227 = vreturn16_ufour();
    ufour = _e227;
    uint offset = 4u + (lane * 12u);
    ushort _e234 = uone.x;
    observations[offset] = static_cast<uint>(_e234);
    ushort _e239 = upair.x;
    observations[static_cast<uint>(offset + 1u)] = static_cast<uint>(_e239);
    ushort _e246 = upair.y;
    observations[static_cast<uint>(offset + 2u)] = static_cast<uint>(_e246);
    ushort _e253 = ufour.x;
    observations[static_cast<uint>(offset + 3u)] = static_cast<uint>(_e253);
    ushort _e260 = ufour.y;
    observations[static_cast<uint>(offset + 4u)] = static_cast<uint>(_e260);
    ushort _e267 = ufour.z;
    observations[static_cast<uint>(offset + 5u)] = static_cast<uint>(_e267);
    ushort _e274 = ufour.w;
    observations[static_cast<uint>(offset + 6u)] = static_cast<uint>(_e274);
    short _e281 = one.x;
    observations[static_cast<uint>(offset + 7u)] = static_cast<uint>(static_cast<int>(_e281));
    short _e289 = pair.x;
    observations[static_cast<uint>(offset + 8u)] = static_cast<uint>(static_cast<int>(_e289));
    uint _e296 = counter;
    observations[static_cast<uint>(offset + 9u)] = _e296;
}
