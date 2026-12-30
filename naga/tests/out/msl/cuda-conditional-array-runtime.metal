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
    uint i = {};
    uint local_1 = {};
    uint next = {};
    uint local_2 = {};
    uint local_3 = {};
    uint local_4 = {};
    uint local_5 = {};
    uint local_6 = {};
    uint local_7 = {};
    uint local_8 = {};
    uint local_9 = {};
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
            local_4 = 4u;
            break;
        }
        default: {
            local_4 = 5u;
            break;
        }
    }
    uint _e62 = local_4;
    switch(_e62) {
        case 4u: {
            uint _e64 = a.inner[_e51];
            local_5 = _e64;
            break;
        }
        default: {
            uint _e67 = b.inner[_e51];
            local_5 = _e67;
            break;
        }
    }
    uint got = local_5;
    uint base = 4u + (lane * 20u);
    output[base] = got;
    uint _e77 = c;
    output[static_cast<uint>(base + 1u)] = _e77;
    i = 0u;
    bool _e84 = flag;
    if (_e84) {
        local_1 = 4u;
    } else {
        local_1 = 5u;
    }
    uint _e89 = i;
    i = _e89 + static_cast<uint>(1);
    uint _e93 = i;
    output[static_cast<uint>(base + 17u)] = _e93;
    bool _e98 = flag;
    flag = !(_e98);
    i = 3u;
    uint _e102 = 70u + lane;
    uint _e104 = local_1;
    switch(_e104) {
        case 4u: {
            local_6 = 4u;
            break;
        }
        default: {
            local_6 = 5u;
            break;
        }
    }
    uint _e110 = local_6;
    switch(_e110) {
        case 4u: {
            a.inner[_e89] = _e102;
            break;
        }
        default: {
            b.inner[_e89] = _e102;
            break;
        }
    }
    uint _e115 = a.inner[0];
    output[static_cast<uint>(base + 2u)] = _e115;
    uint _e122 = b.inner[0];
    output[static_cast<uint>(base + 3u)] = _e122;
    uint _e127 = i;
    output[static_cast<uint>(base + 4u)] = _e127;
    flag = seed;
    next = 1u;
    bool _e134 = flag;
    if (_e134) {
        local_2 = 4u;
    } else {
        local_2 = 5u;
    }
    bool _e139 = flag;
    flag = !(_e139);
    uint _e141 = next;
    next = _e141 + static_cast<uint>(1);
    uint _e146 = local_2;
    switch(_e146) {
        case 4u: {
            local_7 = 4u;
            break;
        }
        default: {
            local_7 = 5u;
            break;
        }
    }
    uint _e152 = local_7;
    switch(_e152) {
        case 4u: {
            uint _e154 = a.inner[_e141];
            local_8 = _e154;
            break;
        }
        default: {
            uint _e157 = b.inner[_e141];
            local_8 = _e157;
            break;
        }
    }
    uint _e160 = local_8;
    uint _e162 = _e160 + 5u;
    uint _e163 = local_7;
    switch(_e163) {
        case 4u: {
            a.inner[_e141] = _e162;
            break;
        }
        default: {
            b.inner[_e141] = _e162;
            break;
        }
    }
    uint _e166 = next;
    output[static_cast<uint>(base + 18u)] = _e166;
    bool _e171 = flag;
    output[static_cast<uint>(base + 5u)] = static_cast<uint>(_e171);
    uint _e179 = a.inner[1];
    output[static_cast<uint>(base + 6u)] = _e179;
    uint _e186 = b.inner[1];
    output[static_cast<uint>(base + 7u)] = _e186;
    flag = seed;
    c = 0u;
    uint _e193 = 90u + lane;
    bool _e194 = flag;
    if (_e194) {
        uint _e195 = c;
        c = _e195 + static_cast<uint>(1);
        local_3 = 4u;
    } else {
        uint _e201 = c;
        c = _e201 + 2u;
        local_3 = 5u;
    }
    uint _e206 = c;
    c = _e206 + static_cast<uint>(1);
    uint _e211 = local_3;
    switch(_e211) {
        case 4u: {
            local_9 = 4u;
            break;
        }
        default: {
            local_9 = 5u;
            break;
        }
    }
    uint _e217 = local_9;
    switch(_e217) {
        case 4u: {
            a.inner[_e206] = _e193;
            break;
        }
        default: {
            b.inner[_e206] = _e193;
            break;
        }
    }
    uint _e220 = c;
    output[static_cast<uint>(base + 8u)] = _e220;
    uint _e227 = a.inner[0];
    output[static_cast<uint>(base + 9u)] = _e227;
    uint _e234 = a.inner[1];
    output[static_cast<uint>(base + 10u)] = _e234;
    uint _e241 = a.inner[2];
    output[static_cast<uint>(base + 11u)] = _e241;
    uint _e248 = a.inner[3];
    output[static_cast<uint>(base + 12u)] = _e248;
    uint _e255 = b.inner[0];
    output[static_cast<uint>(base + 13u)] = _e255;
    uint _e262 = b.inner[1];
    output[static_cast<uint>(base + 14u)] = _e262;
    uint _e269 = b.inner[2];
    output[static_cast<uint>(base + 15u)] = _e269;
    uint _e276 = b.inner[3];
    output[static_cast<uint>(base + 16u)] = _e276;
}
