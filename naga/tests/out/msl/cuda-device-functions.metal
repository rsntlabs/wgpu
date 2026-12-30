// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
};

typedef int type_4[1];
struct type_5 {
    uint value;
    char _pad1[12];
};

float affine(
    float value_1,
    float scale,
    int offset
) {
    float value_2 = {};
    value_2 = value_1;
    float _e4 = value_2;
    value_2 = _e4 * scale;
    float _e6 = value_2;
    return _e6 + static_cast<float>(offset);
}

bool nonnegative(
    int value_3
) {
    return value_3 >= 0;
}

uint naga_mod(uint lhs, uint rhs) {
    return lhs % metal::select(rhs, 1u, rhs == 0u);
}

uint sum_steps(
    uint count,
    bool include_even
) {
    uint total = {};
    uint i = {};
    bool local = {};
    total = 0u;
    {
        i = 0u;
        uint2 loop_bound = uint2(4294967295u);
        bool loop_init = true;
        while(true) {
            if (metal::all(loop_bound == uint2(0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                uint _e18 = i;
                i = _e18 + static_cast<uint>(1);
            }
            loop_init = false;
            uint _e6 = i;
            if (_e6 < count) {
            } else {
                break;
            }
            local = include_even;
            if (include_even) {
            } else {
                uint _e9 = i;
                local = naga_mod(_e9, 2u) != 0u;
            }
            bool _e14 = local;
            if (_e14) {
                uint _e15 = i;
                uint _e16 = total;
                total = _e16 + _e15;
            }
        }
    }
    uint _e22 = total;
    return _e22;
}

int naga_f2i32(float value) {
    return static_cast<int>(metal::clamp(value, -2147483600.0, 2147483500.0));
}

int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}

int choose(
    int value_4
) {
    bool _e1 = nonnegative(value_4);
    if (_e1) {
        float _e5 = affine(static_cast<float>(value_4), 2.0, 1);
        return naga_f2i32(_e5);
    }
    return naga_neg(value_4);
}

int pair(
    int a,
    int b
) {
    return as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(a) * as_type<uint>(10))) + as_type<uint>(b));
}

struct device_functionsInput {
};
kernel void device_functions(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_4& out [[user(fake0)]]
, constant type_5& n [[user(fake0)]]
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    uint base = {};
    int value = {};
    int argument = {};
    uint n_1 = n.value;
    uint i_1 = (blockIdx.x * 64u) + threadIdx.x;
    if (i_1 < n_1) {
        base = i_1 * 10u;
        value = as_type<int>(as_type<uint>(static_cast<int>(i_1)) - as_type<uint>(35));
        argument = 3;
        int _e20 = value;
        int _e21 = choose(_e20);
        uint _e22 = base;
        out[_e22] = _e21;
        int _e25 = value;
        float _e29 = affine(static_cast<float>(_e25), 1.5, 2);
        uint _e30 = base;
        out[static_cast<uint>(_e30 + 1u)] = naga_f2i32(_e29);
        uint _e39 = sum_steps(static_cast<uint>(5), true);
        uint _e40 = base;
        out[static_cast<uint>(_e40 + 2u)] = static_cast<int>(_e39);
        uint _e50 = sum_steps(5u, 0 != 0);
        uint _e51 = base;
        out[static_cast<uint>(_e51 + 3u)] = static_cast<int>(_e50);
        int _e57 = value;
        float _e63 = affine(static_cast<float>(_e57), static_cast<float>(2u), static_cast<int>(true));
        uint _e64 = base;
        out[static_cast<uint>(_e64 + 4u)] = naga_f2i32(_e63);
        int _e70 = value;
        uint _e71 = base;
        out[static_cast<uint>(_e71 + 5u)] = _e70;
        int _e76 = value;
        int _e77 = choose(_e76);
        int _e78 = value;
        int _e81 = choose(as_type<int>(as_type<uint>(_e78) + as_type<uint>(1)));
        uint _e83 = base;
        out[static_cast<uint>(_e83 + 6u)] = as_type<int>(as_type<uint>(_e77) + as_type<uint>(_e81));
        int _e88 = value;
        bool _e89 = nonnegative(_e88);
        uint _e90 = base;
        out[static_cast<uint>(_e90 + 7u)] = static_cast<int>(_e89);
        int _e96 = argument;
        int _e97 = argument;
        argument = as_type<int>(as_type<uint>(_e97) + as_type<uint>(1));
        int _e100 = pair(_e96, _e97);
        uint _e101 = base;
        out[static_cast<uint>(_e101 + 8u)] = _e100;
        int _e106 = argument;
        uint _e107 = base;
        out[static_cast<uint>(_e107 + 9u)] = _e106;
    }
}
