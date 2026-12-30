// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_2[1];
struct type_4 {
    uint inner[4];
};

uint _naga_fns(
    uint mask,
    uint base,
    int offset
) {
    int position = {};
    int remaining = {};
    if (base > 31u) {
        return 4294967295u;
    }
    uint _e8 = base & 31u;
    if (offset == 0) {
        return (((mask >> _e8) & 1u) != 0u) ? base : 4294967295u;
    }
    int _e18 = (offset > 0) ? 1 : -1;
    position = static_cast<int>(_e8);
    remaining = offset;
    uint2 loop_bound = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        int _e23 = position;
        if ((_e23 < 0) || (_e23 > 31)) {
            break;
        }
        uint _e27 = static_cast<uint>(_e23);
        if (((mask >> (_e27 & 31u)) & 1u) != 0u) {
            int _e32 = remaining;
            if (_e32 == _e18) {
                return _e27;
            }
            remaining = as_type<int>(as_type<uint>(_e32) - as_type<uint>(_e18));
        }
        position = as_type<int>(as_type<uint>(_e23) + as_type<uint>(_e18));
    }
    return 4294967295u;
}
int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}


struct fnsInput {
};
kernel void fns(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, uint __local_invocation_index [[thread_index_in_threadgroup]]
, device type_2& output [[buffer(0)]]
, device type_2 const& input [[buffer(1)]]
, threadgroup type_4& shared_values
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    if (__local_invocation_index == 0u) {
        shared_values = {};
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint row = {};
    uint at = {};
    uint value = {};
    uint local = {};
    bool local_1 = {};
    bool local_2 = {};
    uint index = {};
    uint lane = threadIdx.x;
    uint count = input[static_cast<uint>(0)];
    shared_values.inner[lane] = lane + 1u;
    uint _e14 = _naga_fns(1u, 0u, 1);
    if (_e14 == 0u) {
        metal::threadgroup_barrier(metal::mem_flags::mem_device);
        metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    }
    {
        row = lane;
        uint2 loop_bound_1 = uint2(4294967295u);
        bool loop_init = true;
        while(true) {
            if (metal::all(loop_bound_1 == uint2(0u))) { break; }
            loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
            if (!loop_init) {
                uint _e49 = row;
                row = _e49 + 4u;
            }
            loop_init = false;
            uint _e18 = row;
            if (_e18 < count) {
            } else {
                break;
            }
            uint _e20 = row;
            at = 1u + (_e20 * 3u);
            uint _e26 = at;
            uint _e28 = input[_e26];
            uint _e29 = at;
            uint _e34 = input[static_cast<uint>(_e29 + 1u)];
            uint _e35 = at;
            uint _e40 = input[static_cast<uint>(_e35 + 2u)];
            uint _e42 = _naga_fns(_e28, _e34, static_cast<int>(_e40));
            uint _e43 = row;
            output[static_cast<uint>(4u + _e43)] = _e42;
        }
    }
    uint base_1 = (4u + count) + (lane * 11u);
    value = 1u;
    uint _e59 = value;
    value = _e59 + static_cast<uint>(1);
    uint _e67 = value;
    value = _e67 + static_cast<uint>(1);
    uint _e75 = value;
    value = _e75 + static_cast<uint>(1);
    uint _e82 = _naga_fns((_e59 * 16909060u) ^ 2164195711u, (_e67 * 5u) & 31u, as_type<int>(as_type<uint>(2) - as_type<uint>(static_cast<int>(_e75))));
    output[base_1] = _e82;
    uint _e85 = value;
    output[static_cast<uint>(base_1 + 1u)] = _e85;
    if ((lane & 1u) == 0u) {
        uint _e94 = value;
        value = _e94 + static_cast<uint>(1);
        uint _e100 = _naga_fns(_e94, 0u, 1);
        local = _e100;
    } else {
        local = 0u;
    }
    uint _e104 = value;
    output[static_cast<uint>(base_1 + 2u)] = _e104;
    local_1 = false;
    if (false) {
        uint _e111 = value;
        value = _e111 + static_cast<uint>(1);
        uint _e117 = _naga_fns(_e111, 0u, 1);
        local_1 = _e117 != 0u;
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e122 = value;
        value = _e122 + static_cast<uint>(1);
        uint _e128 = _naga_fns(_e122, 0u, 1);
        local_2 = _e128 != 0u;
    }
    uint _e131 = value;
    value = _e131 + static_cast<uint>(1);
    uint _e137 = _naga_fns(_e131, 0u, 1);
    uint _e138 = value;
    output[static_cast<uint>(base_1 + 3u)] = _e138;
    index = 1u;
    uint _e145 = index;
    index = _e145 + static_cast<uint>(1);
    uint _e150 = input[_e145];
    uint _e151 = index;
    index = _e151 + static_cast<uint>(1);
    uint _e156 = input[_e151];
    uint _e157 = index;
    index = _e157 + static_cast<uint>(1);
    uint _e162 = input[_e157];
    uint _e164 = _naga_fns(_e150, _e156, static_cast<int>(_e162));
    output[static_cast<uint>(base_1 + 4u)] = _e164;
    uint _e169 = index;
    output[static_cast<uint>(base_1 + 5u)] = _e169;
    uint _e177 = _naga_fns(2863311530u, 2u, 0);
    output[static_cast<uint>(base_1 + 6u)] = _e177;
    uint _e185 = _naga_fns(2863311530u, 2u, 1);
    output[static_cast<uint>(base_1 + 7u)] = _e185;
    uint _e194 = _naga_fns(2863311530u, 2u, naga_neg(1));
    output[static_cast<uint>(base_1 + 8u)] = _e194;
    uint _e205 = _naga_fns(4294967295u, 31u, as_type<int>(as_type<uint>(naga_neg(2147483647)) - as_type<uint>(1)));
    output[static_cast<uint>(base_1 + 9u)] = _e205;
    uint _e215 = shared_values.inner[(lane + 1u) & 3u];
    output[static_cast<uint>(base_1 + 10u)] = _e215;
}
