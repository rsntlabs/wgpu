// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef int type_4[1];
struct type_5 {
    uint value;
    char _pad1[12];
};

int select_value(
    int value_1,
    bool choose_first
) {
    int result = {};
    if (choose_first) {
        result = as_type<int>(as_type<uint>(value_1) + as_type<uint>(3));
    } else {
        result = as_type<int>(as_type<uint>(value_1) - as_type<uint>(2));
    }
    int _e9 = result;
    return _e9;
}

float scaled(
    float value_2
) {
    float result_1 = (value_2 * 2.0) + 4.0;
    return result_1;
}

uint naga_mod(uint lhs, uint rhs) {
    return lhs % metal::select(rhs, 1u, rhs == 0u);
}

uint accumulate(
    uint limit
) {
    uint sum = {};
    uint i = {};
    uint term = {};
    sum = 0u;
    {
        i = 0u;
        uint2 loop_bound = uint2(4294967295u);
        bool loop_init = true;
        while(true) {
            if (metal::all(loop_bound == uint2(0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                uint _e24 = i;
                i = _e24 + static_cast<uint>(1);
            }
            loop_init = false;
            uint _e5 = i;
            if (_e5 < limit) {
            } else {
                break;
            }
            uint _e7 = i;
            if (naga_mod(_e7, 2u) == 0u) {
                uint _e12 = i;
                term = _e12 + 1u;
            } else {
                uint _e16 = i;
                term = _e16 * 2u;
            }
            uint _e21 = term;
            uint _e22 = sum;
            sum = _e22 + _e21;
        }
    }
    uint _e28 = sum;
    return _e28;
}
int naga_f2i32(float value) {
    return static_cast<int>(metal::clamp(value, -2147483600.0, 2147483500.0));
}


struct uninitializedInput {
};
kernel void uninitialized(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_4& out [[user(fake0)]]
, device type_4 const& input [[user(fake0)]]
, constant type_5& n [[user(fake0)]]
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    uint base = {};
    int value = {};
    int chosen = {};
    float weighted = {};
    bool negative = {};
    uint magnitude = {};
    int total = {};
    int iteration = {};
    int copied = {};
    int descending = {};
    int iteration_1 = {};
    int staged = {};
    int remaining = {};
    int partial = {};
    int next = {};
    int shadow = {};
    int shadow_1 = {};
    uint n_1 = n.value;
    uint i_1 = (blockIdx.x * 64u) + threadIdx.x;
    if (i_1 < n_1) {
        base = i_1 * 12u;
        int _e16 = input[i_1];
        value = _e16;
        if (naga_mod(i_1, 2u) == 0u) {
            int _e22 = value;
            chosen = as_type<int>(as_type<uint>(_e22) + as_type<uint>(7));
        } else {
            int _e26 = value;
            chosen = as_type<int>(as_type<uint>(_e26) - as_type<uint>(4));
        }
        int _e31 = chosen;
        uint _e32 = base;
        out[_e32] = _e31;
        int _e35 = value;
        int _e40 = select_value(_e35, naga_mod(i_1, 3u) == 0u);
        uint _e41 = base;
        out[static_cast<uint>(_e41 + 1u)] = _e40;
        int _e46 = value;
        weighted = (static_cast<float>(_e46) * 1.5) + 2.0;
        float _e53 = weighted;
        uint _e55 = base;
        out[static_cast<uint>(_e55 + 2u)] = naga_f2i32(_e53);
        int _e60 = value;
        negative = _e60 < 0;
        bool _e64 = negative;
        uint _e65 = base;
        out[static_cast<uint>(_e65 + 3u)] = static_cast<int>(_e64);
        int _e71 = value;
        magnitude = static_cast<uint>(as_type<int>(as_type<uint>(_e71) + as_type<uint>(5)));
        uint _e76 = magnitude;
        uint _e79 = base;
        out[static_cast<uint>(_e79 + 4u)] = static_cast<int>(_e76 * 3u);
        uint _e87 = accumulate(naga_mod(i_1, 5u));
        uint _e88 = base;
        out[static_cast<uint>(_e88 + 5u)] = static_cast<int>(_e87);
        total = 0;
        {
            iteration = 0;
            uint2 loop_bound_1 = uint2(4294967295u);
            bool loop_init_1 = true;
            while(true) {
                if (metal::all(loop_bound_1 == uint2(0u))) { break; }
                loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
                if (!loop_init_1) {
                    int _e108 = iteration;
                    iteration = as_type<int>(as_type<uint>(_e108) + as_type<uint>(1));
                }
                loop_init_1 = false;
                int _e98 = iteration;
                if (_e98 < 3) {
                } else {
                    break;
                }
                int _e101 = value;
                int _e102 = iteration;
                copied = as_type<int>(as_type<uint>(_e101) + as_type<uint>(_e102));
                int _e105 = copied;
                int _e106 = total;
                total = as_type<int>(as_type<uint>(_e106) + as_type<uint>(_e105));
            }
        }
        int _e111 = total;
        uint _e112 = base;
        out[static_cast<uint>(_e112 + 6u)] = _e111;
        descending = 0;
        iteration_1 = 0;
        {
            uint2 loop_bound_2 = uint2(4294967295u);
            bool loop_init_2 = true;
            while(true) {
                if (metal::all(loop_bound_2 == uint2(0u))) { break; }
                loop_bound_2 -= uint2(loop_bound_2.y == 0u, 1u);
                if (!loop_init_2) {
                    int _e131 = iteration_1;
                    iteration_1 = as_type<int>(as_type<uint>(_e131) + as_type<uint>(1));
                }
                loop_init_2 = false;
                int _e121 = iteration_1;
                if (_e121 < 3) {
                } else {
                    break;
                }
                int _e124 = value;
                int _e125 = iteration_1;
                staged = as_type<int>(as_type<uint>(_e124) - as_type<uint>(_e125));
                int _e128 = staged;
                int _e129 = descending;
                descending = as_type<int>(as_type<uint>(_e129) + as_type<uint>(_e128));
            }
        }
        int _e134 = descending;
        uint _e135 = base;
        out[static_cast<uint>(_e135 + 7u)] = _e134;
        remaining = 2;
        int _e142 = value;
        partial = _e142;
        uint2 loop_bound_3 = uint2(4294967295u);
        while(true) {
            if (metal::all(loop_bound_3 == uint2(0u))) { break; }
            loop_bound_3 -= uint2(loop_bound_3.y == 0u, 1u);
            int _e144 = remaining;
            if (_e144 > 0) {
            } else {
                break;
            }
            {
                int _e147 = partial;
                int _e148 = remaining;
                next = as_type<int>(as_type<uint>(_e147) + as_type<uint>(_e148));
                int _e151 = next;
                partial = _e151;
                int _e152 = remaining;
                remaining = as_type<int>(as_type<uint>(_e152) - as_type<uint>(1));
            }
        }
        int _e155 = partial;
        uint _e156 = base;
        out[static_cast<uint>(_e156 + 8u)] = _e155;
        int _e161 = value;
        shadow = _e161;
        {
            int _e163 = value;
            shadow_1 = as_type<int>(as_type<uint>(_e163) + as_type<uint>(10));
            int _e167 = shadow_1;
            uint _e168 = base;
            out[static_cast<uint>(_e168 + 9u)] = _e167;
        }
        int _e173 = shadow;
        uint _e174 = base;
        out[static_cast<uint>(_e174 + 10u)] = _e173;
        int _e179 = value;
        float _e181 = scaled(static_cast<float>(_e179));
        uint _e182 = base;
        out[static_cast<uint>(_e182 + 11u)] = naga_f2i32(_e181);
    }
}
