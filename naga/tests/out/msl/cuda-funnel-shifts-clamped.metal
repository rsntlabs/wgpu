// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_1[1];

struct funnel_shifts_clampedInput {
};
kernel void funnel_shifts_clamped(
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
                uint _e81 = row;
                row = _e81 + 4u;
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
            uint _e50 = row;
            output[static_cast<uint>(4u + (_e50 * 2u))] = (_e36 >= 32u) ? _e34 : ((_e38 != 0u) ? ((_e35 << _e38) | (_e34 >> ((32u - _e38) & 31u))) : _e35);
            uint _e58 = lo;
            uint _e59 = hi;
            uint _e60 = shift;
            uint _e62 = _e60 & 31u;
            uint _e74 = row;
            output[static_cast<uint>(5u + (_e74 * 2u))] = (_e60 >= 32u) ? _e59 : ((_e62 != 0u) ? ((_e58 >> _e62) | (_e59 << ((32u - _e62) & 31u))) : _e58);
        }
    }
    uint base = (4u + (count * 2u)) + (lane * 6u);
    value = 1u;
    uint _e93 = value;
    value = _e93 + static_cast<uint>(1);
    uint _e97 = value;
    value = _e97 + static_cast<uint>(1);
    uint _e101 = value;
    value = _e101 + static_cast<uint>(1);
    uint _e106 = _e101 & 31u;
    output[base] = (_e101 >= 32u) ? _e93 : ((_e106 != 0u) ? ((_e97 << _e106) | (_e93 >> ((32u - _e106) & 31u))) : _e97);
    uint _e120 = value;
    value = _e120 + static_cast<uint>(1);
    uint _e124 = value;
    value = _e124 + static_cast<uint>(1);
    uint _e128 = value;
    value = _e128 + static_cast<uint>(1);
    uint _e133 = _e128 & 31u;
    output[static_cast<uint>(base + 1u)] = (_e128 >= 32u) ? _e124 : ((_e133 != 0u) ? ((_e120 >> _e133) | (_e124 << ((32u - _e133) & 31u))) : _e120);
    if ((lane & 1u) == 0u) {
        uint _e153 = value;
        value = _e153 + static_cast<uint>(1);
        uint _e157 = value;
        value = _e157 + static_cast<uint>(1);
        uint _e161 = value;
        value = _e161 + static_cast<uint>(1);
        uint _e166 = _e161 & 31u;
        local = (_e161 >= 32u) ? _e153 : ((_e166 != 0u) ? ((_e157 << _e166) | (_e153 >> ((32u - _e166) & 31u))) : _e157);
    } else {
        local = 0u;
    }
    uint _e181 = value;
    output[static_cast<uint>(base + 2u)] = _e181;
    local_1 = false;
    if (false) {
        uint _e188 = value;
        value = _e188 + static_cast<uint>(1);
        uint _e192 = value;
        value = _e192 + static_cast<uint>(1);
        uint _e196 = value;
        value = _e196 + static_cast<uint>(1);
        uint _e201 = _e196 & 31u;
        local_1 = ((_e196 >= 32u) ? _e192 : ((_e201 != 0u) ? ((_e188 >> _e201) | (_e192 << ((32u - _e201) & 31u))) : _e188)) != 0u;
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e217 = value;
        value = _e217 + static_cast<uint>(1);
        uint _e221 = value;
        value = _e221 + static_cast<uint>(1);
        uint _e225 = value;
        value = _e225 + static_cast<uint>(1);
        uint _e230 = _e225 & 31u;
        local_2 = ((_e225 >= 32u) ? _e217 : ((_e230 != 0u) ? ((_e221 << _e230) | (_e217 >> ((32u - _e230) & 31u))) : _e221)) != 0u;
    }
    uint _e244 = value;
    value = _e244 + static_cast<uint>(1);
    uint _e248 = value;
    value = _e248 + static_cast<uint>(1);
    uint _e252 = value;
    value = _e252 + static_cast<uint>(1);
    uint _e256 = value;
    output[static_cast<uint>(base + 3u)] = _e256;
    index = 1u;
    uint _e263 = index;
    index = _e263 + static_cast<uint>(1);
    uint _e268 = input[_e263];
    uint _e269 = index;
    index = _e269 + static_cast<uint>(1);
    uint _e274 = input[_e269];
    uint _e275 = index;
    index = _e275 + static_cast<uint>(1);
    uint _e280 = input[_e275];
    uint _e282 = _e280 & 31u;
    output[static_cast<uint>(base + 4u)] = (_e280 >= 32u) ? _e268 : ((_e282 != 0u) ? ((_e274 << _e282) | (_e268 >> ((32u - _e282) & 31u))) : _e274);
    uint _e298 = index;
    output[static_cast<uint>(base + 5u)] = _e298;
}
