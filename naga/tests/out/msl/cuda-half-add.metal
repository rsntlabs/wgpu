// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_1[1];
int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}


struct half_addInput {
};
kernel void half_add(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1& output [[buffer(0)]]
, device type_1 const& input [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    uint row = {};
    uint a = {};
    uint b = {};
    uint base = {};
    uint value = {};
    uint local = {};
    bool local_1 = {};
    bool local_2 = {};
    uint index = {};
    uint scale = {};
    uint scale_1 = {};
    uint scale_2 = {};
    uint scale_3 = {};
    uint scale_4 = {};
    uint scale_5 = {};
    uint scale_6 = {};
    uint scale_7 = {};
    uint lane = threadIdx.x;
    uint count = input[static_cast<uint>(0)];
    {
        row = lane;
        uint2 loop_bound = uint2(4294967295u);
        bool loop_init = true;
        while(true) {
            if (metal::all(loop_bound == uint2(0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                uint _e86 = row;
                row = _e86 + 4u;
            }
            loop_init = false;
            uint _e8 = row;
            if (_e8 < count) {
            } else {
                break;
            }
            uint _e10 = row;
            uint _e17 = input[static_cast<uint>(1u + (_e10 * 2u))];
            a = _e17;
            uint _e19 = row;
            uint _e26 = input[static_cast<uint>(2u + (_e19 * 2u))];
            b = _e26;
            uint _e28 = row;
            base = 4u + (_e28 * 4u);
            uint _e34 = a;
            int _e35 = static_cast<int>(_e34);
            uint _e36 = b;
            int _e37 = static_cast<int>(_e36);
            uint _e44 = base;
            output[_e44] = static_cast<uint>(as_type<int>(as_type<uint>(_e35 & _e37) + as_type<uint>((_e35 ^ _e37) >> 1u)));
            uint _e47 = a;
            int _e48 = static_cast<int>(_e47);
            uint _e49 = b;
            int _e50 = static_cast<int>(_e49);
            uint _e57 = base;
            output[static_cast<uint>(_e57 + 1u)] = static_cast<uint>(as_type<int>(as_type<uint>(_e48 | _e50) - as_type<uint>((_e48 ^ _e50) >> 1u)));
            uint _e62 = a;
            uint _e63 = b;
            uint _e69 = base;
            output[static_cast<uint>(_e69 + 2u)] = (_e62 & _e63) + ((_e62 ^ _e63) >> 1u);
            uint _e74 = a;
            uint _e75 = b;
            uint _e81 = base;
            output[static_cast<uint>(_e81 + 3u)] = (_e74 | _e75) - ((_e74 ^ _e75) >> 1u);
        }
    }
    uint base_1 = (4u + (count * 4u)) + (lane * 10u);
    value = 1u;
    scale = uint {};
    scale = 3u;
    uint _e102 = value;
    value = _e102 + static_cast<uint>(1);
    uint _e106 = scale;
    int _e108 = static_cast<int>(_e102 * _e106);
    scale_1 = uint {};
    scale_1 = 5u;
    uint _e113 = value;
    value = _e113 + static_cast<uint>(1);
    uint _e117 = scale_1;
    int _e119 = static_cast<int>(_e113 * _e117);
    output[base_1] = static_cast<uint>(as_type<int>(as_type<uint>(_e108 & _e119) + as_type<uint>((_e108 ^ _e119) >> 1u)));
    scale_2 = uint {};
    scale_2 = 3u;
    uint _e132 = value;
    value = _e132 + static_cast<uint>(1);
    uint _e136 = scale_2;
    int _e138 = static_cast<int>(_e132 * _e136);
    scale_3 = uint {};
    scale_3 = 5u;
    uint _e143 = value;
    value = _e143 + static_cast<uint>(1);
    uint _e147 = scale_3;
    int _e149 = static_cast<int>(_e143 * _e147);
    output[static_cast<uint>(base_1 + 1u)] = static_cast<uint>(as_type<int>(as_type<uint>(_e138 | _e149) - as_type<uint>((_e138 ^ _e149) >> 1u)));
    scale_4 = uint {};
    scale_4 = 3u;
    uint _e164 = value;
    value = _e164 + static_cast<uint>(1);
    uint _e168 = scale_4;
    uint _e169 = _e164 * _e168;
    scale_5 = uint {};
    scale_5 = 5u;
    uint _e174 = value;
    value = _e174 + static_cast<uint>(1);
    uint _e178 = scale_5;
    uint _e179 = _e174 * _e178;
    output[static_cast<uint>(base_1 + 2u)] = (_e169 & _e179) + ((_e169 ^ _e179) >> 1u);
    scale_6 = uint {};
    scale_6 = 3u;
    uint _e193 = value;
    value = _e193 + static_cast<uint>(1);
    uint _e197 = scale_6;
    uint _e198 = _e193 * _e197;
    scale_7 = uint {};
    scale_7 = 5u;
    uint _e203 = value;
    value = _e203 + static_cast<uint>(1);
    uint _e207 = scale_7;
    uint _e208 = _e203 * _e207;
    output[static_cast<uint>(base_1 + 3u)] = (_e198 | _e208) - ((_e198 ^ _e208) >> 1u);
    if ((lane & 1u) == 0u) {
        uint _e222 = value;
        value = _e222 + static_cast<uint>(1);
        uint _e226 = value;
        value = _e226 + static_cast<uint>(1);
        local = (_e222 & _e226) + ((_e222 ^ _e226) >> 1u);
    } else {
        local = 0u;
    }
    uint _e238 = value;
    output[static_cast<uint>(base_1 + 4u)] = _e238;
    local_1 = false;
    if (false) {
        uint _e245 = value;
        value = _e245 + static_cast<uint>(1);
        int _e249 = static_cast<int>(_e245);
        uint _e250 = value;
        value = _e250 + static_cast<uint>(1);
        int _e254 = static_cast<int>(_e250);
        local_1 = as_type<int>(as_type<uint>(_e249 & _e254) + as_type<uint>((_e249 ^ _e254) >> 1u)) != 0;
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e264 = value;
        value = _e264 + static_cast<uint>(1);
        uint _e268 = value;
        value = _e268 + static_cast<uint>(1);
        local_2 = ((_e264 | _e268) - ((_e264 ^ _e268) >> 1u)) != 0u;
    }
    uint _e279 = value;
    value = _e279 + static_cast<uint>(1);
    uint _e283 = value;
    value = _e283 + static_cast<uint>(1);
    uint _e287 = value;
    output[static_cast<uint>(base_1 + 5u)] = _e287;
    index = 1u;
    uint _e294 = index;
    index = _e294 + static_cast<uint>(1);
    uint _e299 = input[_e294];
    uint _e300 = index;
    index = _e300 + static_cast<uint>(1);
    uint _e305 = input[_e300];
    output[static_cast<uint>(base_1 + 6u)] = (_e299 & _e305) + ((_e299 ^ _e305) >> 1u);
    uint _e315 = index;
    output[static_cast<uint>(base_1 + 7u)] = _e315;
    int _e321 = naga_neg(1);
    output[static_cast<uint>(base_1 + 8u)] = static_cast<uint>(as_type<int>(as_type<uint>(_e321 & 0) + as_type<uint>((_e321 ^ 0) >> 1u)));
    int _e334 = naga_neg(1);
    output[static_cast<uint>(base_1 + 9u)] = static_cast<uint>(as_type<int>(as_type<uint>(_e334 | 0) - as_type<uint>((_e334 ^ 0) >> 1u)));
}
