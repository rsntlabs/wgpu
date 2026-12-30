// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_1[1];

struct funnel_shiftsInput {
};
kernel void funnel_shifts(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1& output [[buffer(0)]]
, device type_1 const& input [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    uint row = {};
    uint at = {};
    uint lo = {};
    uint hi = {};
    uint shift = {};
    uint value = {};
    uint local = {};
    bool local_1 = {};
    bool local_2 = {};
    uint index = {};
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
                uint _e77 = row;
                row = _e77 + 4u;
            }
            loop_init = false;
            uint _e8 = row;
            if (_e8 < count) {
            } else {
                break;
            }
            uint _e10 = row;
            at = 1u + (_e10 * 3u);
            uint _e16 = at;
            uint _e18 = input[_e16];
            lo = _e18;
            uint _e20 = at;
            uint _e25 = input[static_cast<uint>(_e20 + 1u)];
            hi = _e25;
            uint _e27 = at;
            uint _e32 = input[static_cast<uint>(_e27 + 2u)];
            shift = _e32;
            uint _e34 = lo;
            uint _e35 = hi;
            uint _e36 = shift;
            uint _e38 = _e36 & 31u;
            uint _e48 = row;
            output[static_cast<uint>(4u + (_e48 * 2u))] = (_e38 != 0u) ? ((_e35 << _e38) | (_e34 >> ((32u - _e38) & 31u))) : _e35;
            uint _e56 = lo;
            uint _e57 = hi;
            uint _e58 = shift;
            uint _e60 = _e58 & 31u;
            uint _e70 = row;
            output[static_cast<uint>(5u + (_e70 * 2u))] = (_e60 != 0u) ? ((_e56 >> _e60) | (_e57 << ((32u - _e60) & 31u))) : _e56;
        }
    }
    uint base = (4u + (count * 2u)) + (lane * 6u);
    value = 1u;
    uint _e89 = value;
    value = _e89 + static_cast<uint>(1);
    uint _e93 = value;
    value = _e93 + static_cast<uint>(1);
    uint _e97 = value;
    value = _e97 + static_cast<uint>(1);
    uint _e102 = _e97 & 31u;
    output[base] = (_e102 != 0u) ? ((_e93 << _e102) | (_e89 >> ((32u - _e102) & 31u))) : _e93;
    uint _e114 = value;
    value = _e114 + static_cast<uint>(1);
    uint _e118 = value;
    value = _e118 + static_cast<uint>(1);
    uint _e122 = value;
    value = _e122 + static_cast<uint>(1);
    uint _e127 = _e122 & 31u;
    output[static_cast<uint>(base + 1u)] = (_e127 != 0u) ? ((_e114 >> _e127) | (_e118 << ((32u - _e127) & 31u))) : _e114;
    if ((lane & 1u) == 0u) {
        uint _e145 = value;
        value = _e145 + static_cast<uint>(1);
        uint _e149 = value;
        value = _e149 + static_cast<uint>(1);
        uint _e153 = value;
        value = _e153 + static_cast<uint>(1);
        uint _e158 = _e153 & 31u;
        local = (_e158 != 0u) ? ((_e149 << _e158) | (_e145 >> ((32u - _e158) & 31u))) : _e149;
    } else {
        local = 0u;
    }
    uint _e171 = value;
    output[static_cast<uint>(base + 2u)] = _e171;
    local_1 = false;
    if (false) {
        uint _e178 = value;
        value = _e178 + static_cast<uint>(1);
        uint _e182 = value;
        value = _e182 + static_cast<uint>(1);
        uint _e186 = value;
        value = _e186 + static_cast<uint>(1);
        uint _e191 = _e186 & 31u;
        local_1 = ((_e191 != 0u) ? ((_e178 >> _e191) | (_e182 << ((32u - _e191) & 31u))) : _e178) != 0u;
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e205 = value;
        value = _e205 + static_cast<uint>(1);
        uint _e209 = value;
        value = _e209 + static_cast<uint>(1);
        uint _e213 = value;
        value = _e213 + static_cast<uint>(1);
        uint _e218 = _e213 & 31u;
        local_2 = ((_e218 != 0u) ? ((_e209 << _e218) | (_e205 >> ((32u - _e218) & 31u))) : _e209) != 0u;
    }
    uint _e230 = value;
    value = _e230 + static_cast<uint>(1);
    uint _e234 = value;
    value = _e234 + static_cast<uint>(1);
    uint _e238 = value;
    value = _e238 + static_cast<uint>(1);
    uint _e242 = value;
    output[static_cast<uint>(base + 3u)] = _e242;
    index = 1u;
    uint _e249 = index;
    index = _e249 + static_cast<uint>(1);
    uint _e254 = input[_e249];
    uint _e255 = index;
    index = _e255 + static_cast<uint>(1);
    uint _e260 = input[_e255];
    uint _e261 = index;
    index = _e261 + static_cast<uint>(1);
    uint _e266 = input[_e261];
    uint _e268 = _e266 & 31u;
    output[static_cast<uint>(base + 4u)] = (_e268 != 0u) ? ((_e260 << _e268) | (_e254 >> ((32u - _e268) & 31u))) : _e260;
    uint _e282 = index;
    output[static_cast<uint>(base + 5u)] = _e282;
}
