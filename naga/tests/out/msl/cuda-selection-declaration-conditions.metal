// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef int type_1[1];
typedef uint type_3[1];

uint _naga_fabsf(
    uint input_bits
) {
    uint _e2 = input_bits & 2147483647u;
    return (_e2 > 2139095040u) ? 2143289344u : _e2;
}
uint naga_mod(uint lhs, uint rhs) {
    return lhs % metal::select(rhs, 1u, rhs == 0u);
}


struct selection_conditionsInput {
};
kernel void selection_conditions(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_1 const& input [[buffer(0)]]
, device type_3& output [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    int cursor = {};
    int header = {};
    int state = {};
    int fixed = {};
    int pass = {};
    int skip = {};
    bool stop = {};
    int nested = {};
    float fraction = {};
    uint lane = threadIdx.x + (blockIdx.x * 4u);
    if (lane >= 4u) {
        return;
    }
    uint base = 4u + (lane * 12u);
    cursor = 0;
    int _e15 = cursor;
    cursor = as_type<int>(as_type<uint>(_e15) + as_type<uint>(1));
    int selected = input[static_cast<uint>(lane + static_cast<uint>(_e15))];
    if (selected != 0) {
        output[base] = static_cast<uint>(as_type<int>(as_type<uint>(selected) + as_type<uint>(100)));
    } else {
        output[base] = static_cast<uint>(as_type<int>(as_type<uint>(selected) + as_type<uint>(200)));
    }
    int _e36 = cursor;
    output[static_cast<uint>(base + 1u)] = static_cast<uint>(_e36);
    header = 50;
    int header_1 = input[lane];
    if (header_1 != 0) {
        output[static_cast<uint>(base + 2u)] = static_cast<uint>(as_type<int>(as_type<uint>(header_1) + as_type<uint>(300)));
    } else {
        output[static_cast<uint>(base + 2u)] = static_cast<uint>(as_type<int>(as_type<uint>(header_1) + as_type<uint>(400)));
    }
    int _e63 = header;
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(_e63);
    int seed = input[static_cast<uint>(lane + 4u)];
    bool ready = seed > 0;
    if (ready) {
        output[static_cast<uint>(base + 4u)] = static_cast<uint>(as_type<int>(as_type<uint>(seed) + as_type<uint>(500)));
    } else {
        output[static_cast<uint>(base + 4u)] = static_cast<uint>(as_type<int>(as_type<uint>(seed) + as_type<uint>(600)));
    }
    state = 0;
    int _e92 = cursor;
    cursor = as_type<int>(as_type<uint>(_e92) + as_type<uint>(1));
    uint mode = naga_mod(lane, 3u);
    switch(mode) {
        case 0u: {
            int _e97 = state;
            state = as_type<int>(as_type<uint>(_e97) + as_type<uint>(10));
            break;
        }
        case 1u: {
            int _e100 = state;
            state = as_type<int>(as_type<uint>(_e100) + as_type<uint>(20));
            int _e103 = state;
            state = as_type<int>(as_type<uint>(_e103) + as_type<uint>(30));
            break;
        }
        default: {
            int _e106 = state;
            state = as_type<int>(as_type<uint>(_e106) + as_type<uint>(30));
            break;
        }
    }
    int _e109 = state;
    output[static_cast<uint>(base + 5u)] = static_cast<uint>(_e109);
    fixed = 2;
    int _e117 = fixed;
    switch(_e117) {
        case 2: {
            int _e118 = state;
            state = as_type<int>(as_type<uint>(_e118) + as_type<uint>(7));
            break;
        }
        default: {
            break;
        }
    }
    {
        pass = 0;
        uint2 loop_bound = uint2(4294967295u);
        bool loop_init = true;
        while(true) {
            if (metal::all(loop_bound == uint2(0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                int _e144 = pass;
                pass = as_type<int>(as_type<uint>(_e144) + as_type<uint>(1));
            }
            loop_init = false;
            int _e123 = pass;
            if (_e123 < 4) {
            } else {
                break;
            }
            int _e126 = pass;
            skip = static_cast<int>(_e126 == 1);
            int _e131 = skip;
            if (_e131 != 0) {
                continue;
            }
            int _e134 = pass;
            stop = _e134 == 3;
            bool _e138 = stop;
            if (_e138) {
                break;
            }
            int _e139 = pass;
            int _e142 = state;
            state = as_type<int>(as_type<uint>(_e142) + as_type<uint>(as_type<int>(as_type<uint>(_e139) + as_type<uint>(1))));
        }
    }
    int _e147 = state;
    output[static_cast<uint>(base + 6u)] = static_cast<uint>(_e147);
    int nested_1 = input[lane];
    if (nested_1 != 0) {
        {
            nested = 9;
            int _e159 = nested;
            int _e160 = state;
            state = as_type<int>(as_type<uint>(_e160) + as_type<uint>(_e159));
        }
        output[static_cast<uint>(base + 7u)] = static_cast<uint>(as_type<int>(as_type<uint>(nested_1) + as_type<uint>(700)));
    } else {
        output[static_cast<uint>(base + 7u)] = 800u;
    }
    int _e174 = state;
    output[static_cast<uint>(base + 8u)] = static_cast<uint>(_e174);
    fraction = 0.5;
    float _e182 = fraction;
    uint _e184 = _naga_fabsf(as_type<uint>(_e182));
    if (_e184 != 0u) {
        int _e187 = state;
        state = as_type<int>(as_type<uint>(_e187) + as_type<uint>(1));
    }
    int _e190 = state;
    output[static_cast<uint>(base + 9u)] = static_cast<uint>(_e190);
    int _e197 = input[lane];
    if (_e197 != 0) {
        int _e200 = state;
        state = as_type<int>(as_type<uint>(_e200) + as_type<uint>(1));
    }
    int _e203 = state;
    output[static_cast<uint>(base + 10u)] = static_cast<uint>(_e203);
    int _e209 = cursor;
    output[static_cast<uint>(base + 11u)] = static_cast<uint>(_e209);
}
