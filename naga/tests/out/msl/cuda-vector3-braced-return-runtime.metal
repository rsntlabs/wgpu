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
    int3_ local_42 = {};
    local_42.x = 7;
    local_42.y = int {};
    local_42.z = int {};
    int3_ _e7 = local_42;
    return _e7;
}

uint3_ return3_empty(
) {
    uint3_ local_43 = {};
    local_43 = uint3_ {};
    uint3_ _e2 = local_43;
    return _e2;
}

float3_ return3_reals(
) {
    float3_ local_44 = {};
    local_44.x = 1.0;
    local_44.y = 2.0;
    local_44.z = float {};
    float3_ _e7 = local_44;
    return _e7;
}

int3_ return3_cycle(
    int3_ value
) {
    int3_ value_1 = {};
    int3_ local_45 = {};
    value_1 = value;
    int _e4 = value_1.z;
    local_45.x = _e4;
    int _e7 = value_1.x;
    local_45.y = _e7;
    int _e10 = value_1.y;
    local_45.z = _e10;
    int3_ _e12 = local_45;
    return _e12;
}

int3_ return3_copy_int3_(
    int3_ value_2
) {
    int3_ value_3 = {};
    int3_ local_46 = {};
    value_3 = value_2;
    int3_ _e3 = value_3;
    local_46 = _e3;
    int3_ _e4 = local_46;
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
    uint local_1 = {};
    uint3_ empty = {};
    uint local_2 = {};
    float3_ reals = {};
    uint local_3 = {};
    uint local_4 = {};
    uint local_5 = {};
    bool early = {};
    int3_ local_6 = {};
    int local_7 = {};
    int local_8 = {};
    int local_9 = {};
    int3_ local_10 = {};
    int local_11 = {};
    int local_12 = {};
    int local_13 = {};
    uint local_14 = {};
    uint local_15 = {};
    uint local_16 = {};
    uint local_17 = {};
    uint local_18 = {};
    uint local_19 = {};
    uint local_20 = {};
    uint local_21 = {};
    uint local_22 = {};
    uint local_23 = {};
    uint local_24 = {};
    uint local_25 = {};
    bool local_26 = {};
    uint local_27 = {};
    uint local_28 = {};
    uint local_29 = {};
    uint local_30 = {};
    uint local_31 = {};
    uint local_32 = {};
    uint local_33 = {};
    uint local_34 = {};
    uint local_35 = {};
    uint local_36 = {};
    uint local_37 = {};
    uint local_38 = {};
    uint local_39 = {};
    int3_ local_40 = {};
    int3_ local_41 = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    counter = 0u;
    uint base = 1u + (lane * 8u);
    early = bool {};
    local_6 = int3_ {};
    local_7 = int {};
    local_8 = int {};
    local_9 = int {};
    local_10 = int3_ {};
    local_11 = int {};
    local_12 = int {};
    local_13 = int {};
    local_14 = uint {};
    local_15 = uint {};
    local_16 = uint {};
    local_17 = uint {};
    local_18 = uint {};
    local_19 = uint {};
    local_20 = uint {};
    local_21 = uint {};
    local_22 = uint {};
    local_23 = uint {};
    local_24 = uint {};
    local_25 = uint {};
    local_26 = false;
    uint2 loop_bound = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        early = (lane & 1u) != 0u;
        bool _e66 = early;
        if (_e66) {
            uint _e67 = counter;
            local_27 = _e67;
            uint _e69 = local_27;
            local_14 = _e69;
            uint _e71 = local_14;
            counter = _e71 + static_cast<uint>(1);
            uint _e75 = counter;
            local_28 = _e75;
            uint _e77 = local_28;
            local_15 = _e77;
            uint _e79 = local_15;
            local_7 = static_cast<int>(_e79);
            int _e82 = local_7;
            local_6.x = _e82;
            uint _e85 = counter;
            local_29 = _e85;
            uint _e87 = local_29;
            local_16 = _e87;
            uint _e89 = local_16;
            counter = _e89 + static_cast<uint>(1);
            uint _e93 = counter;
            local_30 = _e93;
            uint _e95 = local_30;
            local_17 = _e95;
            uint _e97 = local_17;
            local_8 = static_cast<int>(_e97);
            int _e100 = local_8;
            local_6.y = _e100;
            uint _e102 = counter;
            local_31 = _e102;
            uint _e104 = local_31;
            local_18 = _e104;
            uint _e106 = local_18;
            counter = _e106 + static_cast<uint>(1);
            uint _e110 = counter;
            local_32 = _e110;
            uint _e112 = local_32;
            local_19 = _e112;
            uint _e114 = local_19;
            local_9 = static_cast<int>(_e114);
            int _e117 = local_9;
            local_6.z = _e117;
            int3_ _e119 = local_6;
            local = _e119;
            local_26 = true;
            break;
        }
        uint _e122 = counter;
        local_33 = _e122;
        uint _e124 = local_33;
        counter = _e124 + 3u;
        uint _e127 = counter;
        local_34 = _e127;
        uint _e129 = local_34;
        local_20 = _e129;
        uint _e131 = local_20;
        counter = _e131 + static_cast<uint>(1);
        uint _e135 = counter;
        local_35 = _e135;
        uint _e137 = local_35;
        local_21 = _e137;
        uint _e139 = local_21;
        local_11 = static_cast<int>(_e139);
        int _e142 = local_11;
        local_10.x = _e142;
        uint _e145 = counter;
        local_36 = _e145;
        uint _e147 = local_36;
        local_22 = _e147;
        uint _e149 = local_22;
        counter = _e149 + static_cast<uint>(1);
        uint _e153 = counter;
        local_37 = _e153;
        uint _e155 = local_37;
        local_23 = _e155;
        uint _e157 = local_23;
        local_12 = static_cast<int>(_e157);
        int _e160 = local_12;
        local_10.y = _e160;
        uint _e162 = counter;
        local_38 = _e162;
        uint _e164 = local_38;
        local_24 = _e164;
        uint _e166 = local_24;
        counter = _e166 + static_cast<uint>(1);
        uint _e170 = counter;
        local_39 = _e170;
        uint _e172 = local_39;
        local_25 = _e172;
        uint _e174 = local_25;
        local_13 = static_cast<int>(_e174);
        int _e177 = local_13;
        local_10.z = _e177;
        int3_ _e179 = local_10;
        local = _e179;
        local_26 = true;
        break;
        break;
    }
    int3_ _e183 = local;
    output[base] = _e183;
    int3_ _e186 = return3_partial();
    local_1 = static_cast<uint>(base + 1u);
    uint _e191 = local_1;
    output[_e191] = _e186;
    uint3_ _e193 = return3_empty();
    empty = _e193;
    uint _e196 = empty.x;
    uint _e199 = empty.y;
    uint _e202 = empty.z;
    local_2 = static_cast<uint>(base + 3u);
    uint _e209 = local_2;
    output[_e209] = int3_ {static_cast<int>(_e196), static_cast<int>(_e199), static_cast<int>(_e202)};
    float3_ _e211 = return3_reals();
    reals = _e211;
    float _e214 = reals.x;
    float _e217 = reals.y;
    float _e220 = reals.z;
    local_3 = static_cast<uint>(base + 4u);
    uint _e227 = local_3;
    output[_e227] = int3_ {naga_f2i32(_e214), naga_f2i32(_e217), naga_f2i32(_e220)};
    int3_ _e231 = input[lane];
    local_41 = _e231;
    int3_ _e233 = local_41;
    local_40 = _e233;
    int3_ _e235 = local_40;
    int3_ _e236 = return3_cycle(_e235);
    int3_ _e237 = return3_copy_int3_(_e236);
    local_4 = static_cast<uint>(base + 5u);
    uint _e242 = local_4;
    output[_e242] = _e237;
    uint _e244 = counter;
    local_5 = static_cast<uint>(base + 6u);
    uint _e253 = local_5;
    output[_e253] = int3_ {static_cast<int>(_e244), 17, 19};
}
