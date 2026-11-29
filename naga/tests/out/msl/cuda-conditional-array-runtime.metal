// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_1[1];
struct type_2 {
    uint value;
    char _pad1[12];
};
struct type_5 {
    uint inner[4];
};

struct conditional_array_runtimeInput {
};
kernel void conditional_array_runtime(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1 const& input [[buffer(0)]]
, device type_1& output [[buffer(1)]]
, constant type_2& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    bool flag = {};
    type_5 a = {};
    type_5 b = {};
    uint c = {};
    uint local = {};
    uint local_1 = {};
    uint i = {};
    uint local_2 = {};
    uint local_3 = {};
    uint local_4 = {};
    uint local_5 = {};
    uint local_6 = {};
    uint next = {};
    uint local_7 = {};
    uint local_8 = {};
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
    uint local_21 = {};
    uint local_22 = {};
    uint local_23 = {};
    uint local_24 = {};
    uint local_25 = {};
    uint local_26 = {};
    uint local_27 = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    uint _e13 = input[lane];
    bool seed = (_e13 & 1u) != 0u;
    flag = seed;
    a.inner[0] = 10u;
    a.inner[1] = 11u;
    a.inner[2] = 12u;
    a.inner[3] = 13u;
    b.inner[0] = 20u;
    b.inner[1] = 21u;
    b.inner[2] = 22u;
    b.inner[3] = 23u;
    c = 0u;
    bool _e39 = flag;
    if (_e39) {
        uint _e40 = c;
        c = _e40 + static_cast<uint>(1);
        local = 4u;
    } else {
        uint _e46 = c;
        c = _e46 + 2u;
        local = 5u;
    }
    uint _e51 = c;
    c = _e51 + static_cast<uint>(1);
    uint _e56 = local;
    switch(_e56) {
        case 4u: {
            local_22 = 4u;
            break;
        }
        default: {
            local_22 = 5u;
            break;
        }
    }
    uint _e62 = local_22;
    switch(_e62) {
        case 4u: {
            uint _e64 = a.inner[_e51];
            local_23 = _e64;
            break;
        }
        default: {
            uint _e67 = b.inner[_e51];
            local_23 = _e67;
            break;
        }
    }
    uint got = local_23;
    uint base = 4u + (lane * 20u);
    output[base] = got;
    uint _e77 = c;
    local_1 = static_cast<uint>(base + 1u);
    uint _e82 = local_1;
    output[_e82] = _e77;
    i = 0u;
    bool _e86 = flag;
    if (_e86) {
        local_2 = 4u;
    } else {
        local_2 = 5u;
    }
    uint _e91 = i;
    i = _e91 + static_cast<uint>(1);
    uint _e95 = i;
    local_3 = static_cast<uint>(base + 17u);
    uint _e100 = local_3;
    output[_e100] = _e95;
    bool _e102 = flag;
    flag = !(_e102);
    i = 3u;
    uint _e106 = 70u + lane;
    uint _e108 = local_2;
    switch(_e108) {
        case 4u: {
            local_24 = 4u;
            break;
        }
        default: {
            local_24 = 5u;
            break;
        }
    }
    uint _e114 = local_24;
    switch(_e114) {
        case 4u: {
            a.inner[_e91] = _e106;
            break;
        }
        default: {
            b.inner[_e91] = _e106;
            break;
        }
    }
    uint _e119 = a.inner[0];
    local_4 = static_cast<uint>(base + 2u);
    uint _e124 = local_4;
    output[_e124] = _e119;
    uint _e128 = b.inner[0];
    local_5 = static_cast<uint>(base + 3u);
    uint _e133 = local_5;
    output[_e133] = _e128;
    uint _e135 = i;
    local_6 = static_cast<uint>(base + 4u);
    uint _e140 = local_6;
    output[_e140] = _e135;
    flag = seed;
    next = 1u;
    bool _e144 = flag;
    if (_e144) {
        local_7 = 4u;
    } else {
        local_7 = 5u;
    }
    bool _e149 = flag;
    flag = !(_e149);
    uint _e151 = next;
    next = _e151 + static_cast<uint>(1);
    uint _e156 = local_7;
    switch(_e156) {
        case 4u: {
            local_25 = 4u;
            break;
        }
        default: {
            local_25 = 5u;
            break;
        }
    }
    uint _e162 = local_25;
    switch(_e162) {
        case 4u: {
            uint _e164 = a.inner[_e151];
            local_26 = _e164;
            break;
        }
        default: {
            uint _e167 = b.inner[_e151];
            local_26 = _e167;
            break;
        }
    }
    uint _e170 = local_26;
    uint _e172 = _e170 + 5u;
    uint _e173 = local_25;
    switch(_e173) {
        case 4u: {
            a.inner[_e151] = _e172;
            break;
        }
        default: {
            b.inner[_e151] = _e172;
            break;
        }
    }
    uint _e176 = next;
    local_8 = static_cast<uint>(base + 18u);
    uint _e181 = local_8;
    output[_e181] = _e176;
    bool _e183 = flag;
    local_9 = static_cast<uint>(base + 5u);
    uint _e189 = local_9;
    output[_e189] = static_cast<uint>(_e183);
    uint _e193 = a.inner[1];
    local_10 = static_cast<uint>(base + 6u);
    uint _e198 = local_10;
    output[_e198] = _e193;
    uint _e202 = b.inner[1];
    local_11 = static_cast<uint>(base + 7u);
    uint _e207 = local_11;
    output[_e207] = _e202;
    flag = seed;
    c = 0u;
    uint _e211 = 90u + lane;
    bool _e212 = flag;
    if (_e212) {
        uint _e213 = c;
        c = _e213 + static_cast<uint>(1);
        local_12 = 4u;
    } else {
        uint _e219 = c;
        c = _e219 + 2u;
        local_12 = 5u;
    }
    uint _e224 = c;
    c = _e224 + static_cast<uint>(1);
    uint _e229 = local_12;
    switch(_e229) {
        case 4u: {
            local_27 = 4u;
            break;
        }
        default: {
            local_27 = 5u;
            break;
        }
    }
    uint _e235 = local_27;
    switch(_e235) {
        case 4u: {
            a.inner[_e224] = _e211;
            break;
        }
        default: {
            b.inner[_e224] = _e211;
            break;
        }
    }
    uint _e238 = c;
    local_13 = static_cast<uint>(base + 8u);
    uint _e243 = local_13;
    output[_e243] = _e238;
    uint _e247 = a.inner[0];
    local_14 = static_cast<uint>(base + 9u);
    uint _e252 = local_14;
    output[_e252] = _e247;
    uint _e256 = a.inner[1];
    local_15 = static_cast<uint>(base + 10u);
    uint _e261 = local_15;
    output[_e261] = _e256;
    uint _e265 = a.inner[2];
    local_16 = static_cast<uint>(base + 11u);
    uint _e270 = local_16;
    output[_e270] = _e265;
    uint _e274 = a.inner[3];
    local_17 = static_cast<uint>(base + 12u);
    uint _e279 = local_17;
    output[_e279] = _e274;
    uint _e283 = b.inner[0];
    local_18 = static_cast<uint>(base + 13u);
    uint _e288 = local_18;
    output[_e288] = _e283;
    uint _e292 = b.inner[1];
    local_19 = static_cast<uint>(base + 14u);
    uint _e297 = local_19;
    output[_e297] = _e292;
    uint _e301 = b.inner[2];
    local_20 = static_cast<uint>(base + 15u);
    uint _e306 = local_20;
    output[_e306] = _e301;
    uint _e310 = b.inner[3];
    local_21 = static_cast<uint>(base + 16u);
    uint _e315 = local_21;
    output[_e315] = _e310;
}
