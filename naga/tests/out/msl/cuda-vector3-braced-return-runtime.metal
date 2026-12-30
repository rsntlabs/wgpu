// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

struct int3_ {
    int x;
    int y;
    int z;
};
struct uint3_ {
    uint x;
    uint y;
    uint z;
};
struct float3_ {
    float x;
    float y;
    float z;
};
typedef int3_ type_4[1];
struct type_5 {
    uint value;
    char _pad1[12];
};

int3_ return3_partial(
) {
    int3_ local_22 = {};
    local_22.x = 7;
    local_22.y = int {};
    local_22.z = int {};
    int3_ _e7 = local_22;
    return _e7;
}

uint3_ return3_empty(
) {
    uint3_ local_23 = {};
    local_23 = uint3_ {};
    uint3_ _e2 = local_23;
    return _e2;
}

float3_ return3_reals(
) {
    float3_ local_24 = {};
    local_24.x = 1.0;
    local_24.y = 2.0;
    local_24.z = float {};
    float3_ _e7 = local_24;
    return _e7;
}

int3_ return3_cycle(
    int3_ value
) {
    int3_ value_1 = {};
    int3_ local_25 = {};
    value_1 = value;
    int _e4 = value_1.z;
    local_25.x = _e4;
    int _e7 = value_1.x;
    local_25.y = _e7;
    int _e10 = value_1.y;
    local_25.z = _e10;
    int3_ _e12 = local_25;
    return _e12;
}

int3_ return3_copy_int3_(
    int3_ value_2
) {
    int3_ value_3 = {};
    int3_ local_26 = {};
    value_3 = value_2;
    int3_ _e3 = value_3;
    local_26 = _e3;
    int3_ _e4 = local_26;
    return _e4;
}
int naga_f2i32(float value) {
    return static_cast<int>(metal::clamp(value, -2147483600.0, 2147483500.0));
}


struct vector3_braced_returnInput {
};
kernel void vector3_braced_return(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_4 const& input [[buffer(0)]]
, device type_4& output [[buffer(1)]]
, constant type_5& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    uint counter = {};
    int3_ local = {};
    uint3_ empty = {};
    float3_ reals = {};
    bool early = {};
    int3_ local_1 = {};
    int local_2 = {};
    int local_3 = {};
    int local_4 = {};
    int3_ local_5 = {};
    int local_6 = {};
    int local_7 = {};
    int local_8 = {};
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
    counter = 0u;
    uint base = 1u + (lane * 8u);
    early = bool {};
    local_1 = int3_ {};
    local_2 = int {};
    local_3 = int {};
    local_4 = int {};
    local_5 = int3_ {};
    local_6 = int {};
    local_7 = int {};
    local_8 = int {};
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
            local_2 = static_cast<int>(_e75);
            int _e78 = local_2;
            local_1.x = _e78;
            uint _e81 = counter;
            local_11 = _e81;
            uint _e83 = local_11;
            counter = _e83 + static_cast<uint>(1);
            uint _e87 = counter;
            local_12 = _e87;
            uint _e89 = local_12;
            local_3 = static_cast<int>(_e89);
            int _e92 = local_3;
            local_1.y = _e92;
            uint _e94 = counter;
            local_13 = _e94;
            uint _e96 = local_13;
            counter = _e96 + static_cast<uint>(1);
            uint _e100 = counter;
            local_14 = _e100;
            uint _e102 = local_14;
            local_4 = static_cast<int>(_e102);
            int _e105 = local_4;
            local_1.z = _e105;
            int3_ _e107 = local_1;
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
        local_6 = static_cast<int>(_e121);
        int _e124 = local_6;
        local_5.x = _e124;
        uint _e127 = counter;
        local_17 = _e127;
        uint _e129 = local_17;
        counter = _e129 + static_cast<uint>(1);
        uint _e133 = counter;
        local_18 = _e133;
        uint _e135 = local_18;
        local_7 = static_cast<int>(_e135);
        int _e138 = local_7;
        local_5.y = _e138;
        uint _e140 = counter;
        local_19 = _e140;
        uint _e142 = local_19;
        counter = _e142 + static_cast<uint>(1);
        uint _e146 = counter;
        local_20 = _e146;
        uint _e148 = local_20;
        local_8 = static_cast<int>(_e148);
        int _e151 = local_8;
        local_5.z = _e151;
        int3_ _e153 = local_5;
        local = _e153;
        local_21 = true;
        break;
        break;
    }
    int3_ _e157 = local;
    output[base] = _e157;
    int3_ _e160 = return3_partial();
    output[static_cast<uint>(base + 1u)] = _e160;
    uint3_ _e165 = return3_empty();
    empty = _e165;
    uint _e168 = empty.x;
    uint _e171 = empty.y;
    uint _e174 = empty.z;
    output[static_cast<uint>(base + 3u)] = int3_ {static_cast<int>(_e168), static_cast<int>(_e171), static_cast<int>(_e174)};
    float3_ _e181 = return3_reals();
    reals = _e181;
    float _e184 = reals.x;
    float _e187 = reals.y;
    float _e190 = reals.z;
    output[static_cast<uint>(base + 4u)] = int3_ {naga_f2i32(_e184), naga_f2i32(_e187), naga_f2i32(_e190)};
    int3_ _e199 = input[lane];
    int3_ _e200 = return3_cycle(_e199);
    int3_ _e201 = return3_copy_int3_(_e200);
    output[static_cast<uint>(base + 5u)] = _e201;
    uint _e206 = counter;
    output[static_cast<uint>(base + 6u)] = int3_ {static_cast<int>(_e206), 17, 19};
}
