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
    short1_ local_51 = {};
    local_51.x = static_cast<short>(naga_neg(7));
    short1_ _e5 = local_51;
    return _e5;
}

metal::short2 vreturn16_pair(
) {
    metal::short2 local_52 = {};
    local_52.x = static_cast<short>(naga_neg(32768));
    local_52.y = static_cast<short>(32767);
    metal::short2 _e8 = local_52;
    return _e8;
}

metal::short4 vreturn16_four(
) {
    metal::short4 local_53 = {};
    local_53.x = static_cast<short>(naga_neg(9));
    local_53.y = short {};
    local_53.z = short {};
    local_53.w = short {};
    metal::short4 _e11 = local_53;
    return _e11;
}

ushort1_ vreturn16_uone(
) {
    ushort1_ local_54 = {};
    local_54.x = static_cast<ushort>(65535);
    ushort1_ _e4 = local_54;
    return _e4;
}

metal::ushort2 vreturn16_upair(
) {
    metal::ushort2 local_55 = {};
    local_55.x = static_cast<ushort>(65535);
    local_55.y = static_cast<ushort>(32768);
    metal::ushort2 _e7 = local_55;
    return _e7;
}

ushort3_ vreturn16_empty(
) {
    ushort3_ local_56 = {};
    local_56 = ushort3_ {};
    ushort3_ _e2 = local_56;
    return _e2;
}

metal::ushort4 vreturn16_ufour(
) {
    metal::ushort4 local_57 = {};
    local_57.x = static_cast<ushort>(65535);
    local_57.y = static_cast<ushort>(32768);
    local_57.z = ushort {};
    local_57.w = ushort {};
    metal::ushort4 _e11 = local_57;
    return _e11;
}

short3_ vreturn16_copy_short3_(
    short3_ value
) {
    short3_ value_1 = {};
    short3_ local_58 = {};
    value_1 = value;
    short3_ _e3 = value_1;
    local_58 = _e3;
    short3_ _e4 = local_58;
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
    uint local_1 = {};
    short1_ one = {};
    metal::short2 pair = {};
    metal::short4 four = {};
    ushort3_ empty = {};
    uint local_2 = {};
    uint local_3 = {};
    uint local_4 = {};
    uint local_5 = {};
    ushort1_ uone = {};
    metal::ushort2 upair = {};
    metal::ushort4 ufour = {};
    uint local_6 = {};
    uint local_7 = {};
    uint local_8 = {};
    uint local_9 = {};
    uint local_10 = {};
    uint local_11 = {};
    uint local_12 = {};
    uint local_13 = {};
    uint local_14 = {};
    bool early = {};
    short3_ local_15 = {};
    short local_16 = {};
    short local_17 = {};
    short local_18 = {};
    short3_ local_19 = {};
    short local_20 = {};
    short local_21 = {};
    short local_22 = {};
    uint local_23 = {};
    uint local_24 = {};
    uint local_25 = {};
    uint local_26 = {};
    uint local_27 = {};
    uint local_28 = {};
    uint local_29 = {};
    uint local_30 = {};
    uint local_31 = {};
    uint local_32 = {};
    uint local_33 = {};
    uint local_34 = {};
    bool local_35 = {};
    uint local_36 = {};
    uint local_37 = {};
    uint local_38 = {};
    uint local_39 = {};
    uint local_40 = {};
    uint local_41 = {};
    uint local_42 = {};
    uint local_43 = {};
    uint local_44 = {};
    uint local_45 = {};
    uint local_46 = {};
    uint local_47 = {};
    uint local_48 = {};
    short3_ local_49 = {};
    short3_ local_50 = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    uint base = 1u + (lane * 8u);
    counter = 0u;
    early = bool {};
    local_15 = short3_ {};
    local_16 = short {};
    local_17 = short {};
    local_18 = short {};
    local_19 = short3_ {};
    local_20 = short {};
    local_21 = short {};
    local_22 = short {};
    local_23 = uint {};
    local_24 = uint {};
    local_25 = uint {};
    local_26 = uint {};
    local_27 = uint {};
    local_28 = uint {};
    local_29 = uint {};
    local_30 = uint {};
    local_31 = uint {};
    local_32 = uint {};
    local_33 = uint {};
    local_34 = uint {};
    local_35 = false;
    uint2 loop_bound = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        early = (lane & 1u) != 0u;
        bool _e66 = early;
        if (_e66) {
            uint _e67 = counter;
            local_36 = _e67;
            uint _e69 = local_36;
            local_23 = _e69;
            uint _e71 = local_23;
            counter = _e71 + static_cast<uint>(1);
            uint _e75 = counter;
            local_37 = _e75;
            uint _e77 = local_37;
            local_24 = _e77;
            uint _e79 = local_24;
            local_16 = static_cast<short>(_e79);
            short _e82 = local_16;
            local_15.x = _e82;
            uint _e85 = counter;
            local_38 = _e85;
            uint _e87 = local_38;
            local_25 = _e87;
            uint _e89 = local_25;
            counter = _e89 + static_cast<uint>(1);
            uint _e93 = counter;
            local_39 = _e93;
            uint _e95 = local_39;
            local_26 = _e95;
            uint _e97 = local_26;
            local_17 = static_cast<short>(_e97);
            short _e100 = local_17;
            local_15.y = _e100;
            uint _e102 = counter;
            local_40 = _e102;
            uint _e104 = local_40;
            local_27 = _e104;
            uint _e106 = local_27;
            counter = _e106 + static_cast<uint>(1);
            uint _e110 = counter;
            local_41 = _e110;
            uint _e112 = local_41;
            local_28 = _e112;
            uint _e114 = local_28;
            local_18 = static_cast<short>(_e114);
            short _e117 = local_18;
            local_15.z = _e117;
            short3_ _e119 = local_15;
            local = _e119;
            local_35 = true;
            break;
        }
        uint _e122 = counter;
        local_42 = _e122;
        uint _e124 = local_42;
        counter = _e124 + 3u;
        uint _e127 = counter;
        local_43 = _e127;
        uint _e129 = local_43;
        local_29 = _e129;
        uint _e131 = local_29;
        counter = _e131 + static_cast<uint>(1);
        uint _e135 = counter;
        local_44 = _e135;
        uint _e137 = local_44;
        local_30 = _e137;
        uint _e139 = local_30;
        local_20 = static_cast<short>(_e139);
        short _e142 = local_20;
        local_19.x = _e142;
        uint _e145 = counter;
        local_45 = _e145;
        uint _e147 = local_45;
        local_31 = _e147;
        uint _e149 = local_31;
        counter = _e149 + static_cast<uint>(1);
        uint _e153 = counter;
        local_46 = _e153;
        uint _e155 = local_46;
        local_32 = _e155;
        uint _e157 = local_32;
        local_21 = static_cast<short>(_e157);
        short _e160 = local_21;
        local_19.y = _e160;
        uint _e162 = counter;
        local_47 = _e162;
        uint _e164 = local_47;
        local_33 = _e164;
        uint _e166 = local_33;
        counter = _e166 + static_cast<uint>(1);
        uint _e170 = counter;
        local_48 = _e170;
        uint _e172 = local_48;
        local_34 = _e172;
        uint _e174 = local_34;
        local_22 = static_cast<short>(_e174);
        short _e177 = local_22;
        local_19.z = _e177;
        short3_ _e179 = local_19;
        local = _e179;
        local_35 = true;
        break;
        break;
    }
    short3_ _e183 = local;
    output[base] = _e183;
    short3_ _e188 = input[lane];
    local_50 = _e188;
    short3_ _e190 = local_50;
    local_49 = _e190;
    short3_ _e192 = local_49;
    short3_ _e193 = vreturn16_copy_short3_(_e192);
    local_1 = static_cast<uint>(base + 1u);
    uint _e198 = local_1;
    output[_e198] = _e193;
    short1_ _e200 = vreturn16_one();
    one = _e200;
    metal::short2 _e202 = vreturn16_pair();
    pair = _e202;
    metal::short4 _e204 = vreturn16_four();
    four = _e204;
    ushort3_ _e206 = vreturn16_empty();
    empty = _e206;
    short _e209 = one.x;
    short _e211 = pair.x;
    short _e213 = pair.y;
    local_2 = static_cast<uint>(base + 3u);
    uint _e219 = local_2;
    output[_e219] = short3_ {_e209, _e211, _e213};
    short _e222 = four.x;
    short _e224 = four.y;
    short _e226 = four.z;
    local_3 = static_cast<uint>(base + 4u);
    uint _e232 = local_3;
    output[_e232] = short3_ {_e222, _e224, _e226};
    short _e235 = four.w;
    uint _e236 = counter;
    local_4 = static_cast<uint>(base + 5u);
    uint _e245 = local_4;
    output[_e245] = short3_ {_e235, static_cast<short>(_e236), static_cast<short>(0)};
    ushort _e248 = empty.x;
    ushort _e251 = empty.y;
    ushort _e254 = empty.z;
    local_5 = static_cast<uint>(base + 6u);
    uint _e261 = local_5;
    output[_e261] = short3_ {static_cast<short>(_e248), static_cast<short>(_e251), static_cast<short>(_e254)};
    ushort1_ _e263 = vreturn16_uone();
    uone = _e263;
    metal::ushort2 _e265 = vreturn16_upair();
    upair = _e265;
    metal::ushort4 _e267 = vreturn16_ufour();
    ufour = _e267;
    uint offset = 4u + (lane * 12u);
    ushort _e274 = uone.x;
    observations[offset] = static_cast<uint>(_e274);
    ushort _e279 = upair.x;
    local_6 = static_cast<uint>(offset + 1u);
    uint _e285 = local_6;
    observations[_e285] = static_cast<uint>(_e279);
    ushort _e288 = upair.y;
    local_7 = static_cast<uint>(offset + 2u);
    uint _e294 = local_7;
    observations[_e294] = static_cast<uint>(_e288);
    ushort _e297 = ufour.x;
    local_8 = static_cast<uint>(offset + 3u);
    uint _e303 = local_8;
    observations[_e303] = static_cast<uint>(_e297);
    ushort _e306 = ufour.y;
    local_9 = static_cast<uint>(offset + 4u);
    uint _e312 = local_9;
    observations[_e312] = static_cast<uint>(_e306);
    ushort _e315 = ufour.z;
    local_10 = static_cast<uint>(offset + 5u);
    uint _e321 = local_10;
    observations[_e321] = static_cast<uint>(_e315);
    ushort _e324 = ufour.w;
    local_11 = static_cast<uint>(offset + 6u);
    uint _e330 = local_11;
    observations[_e330] = static_cast<uint>(_e324);
    short _e333 = one.x;
    local_12 = static_cast<uint>(offset + 7u);
    uint _e340 = local_12;
    observations[_e340] = static_cast<uint>(static_cast<int>(_e333));
    short _e343 = pair.x;
    local_13 = static_cast<uint>(offset + 8u);
    uint _e350 = local_13;
    observations[_e350] = static_cast<uint>(static_cast<int>(_e343));
    uint _e352 = counter;
    local_14 = static_cast<uint>(offset + 9u);
    uint _e357 = local_14;
    observations[_e357] = _e352;
}
