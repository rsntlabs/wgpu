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

int next_value(
    int value_1
) {
    return as_type<int>(as_type<uint>(value_1) + as_type<uint>(1));
}

int naga_f2i32(float value) {
    return static_cast<int>(metal::clamp(value, -2147483600.0, 2147483500.0));
}

void consume(
    bool stop,
    int value_2,
    uint count,
    float scale
) {
    int value_3 = {};
    value_3 = value_2;
    int _e5 = value_3;
    value_3 = static_cast<int>(static_cast<uint>(_e5) + count);
    if (stop) {
        return;
    }
    int _e9 = value_3;
    value_3 = naga_f2i32(static_cast<float>(_e9) * scale);
    return;
}

void forward(
    bool stop_1,
    int value_4
) {
    int _e2 = next_value(value_4);
    consume(stop_1, _e2, 2u, 0.5);
    return;
}
uint naga_mod(uint lhs, uint rhs) {
    return lhs % metal::select(rhs, 1u, rhs == 0u);
}


struct void_functionsInput {
};
kernel void void_functions(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_4& out [[user(fake0)]]
, constant type_5& n [[user(fake0)]]
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    uint base = {};
    int value = {};
    int iterations = {};
    uint n_1 = n.value;
    uint i = (blockIdx.x * 64u) + threadIdx.x;
    if (i < n_1) {
        base = i * 6u;
        value = 2;
        int _e16 = value;
        value = as_type<int>(as_type<uint>(_e16) + as_type<uint>(1));
        consume(false, _e16, 1u, 1.5);
        int _e22 = value;
        uint _e23 = base;
        out[_e23] = _e22;
        int _e26 = value;
        value = as_type<int>(as_type<uint>(_e26) + as_type<uint>(1));
        int _e29 = next_value(_e26);
        consume(true, _e29, 2u, 0.5);
        int _e33 = value;
        uint _e34 = base;
        out[static_cast<uint>(_e34 + 1u)] = _e33;
        int _e43 = value;
        value = as_type<int>(as_type<uint>(_e43) + as_type<uint>(1));
        forward(naga_mod(i, 2u) == 0u, _e43);
        int _e46 = value;
        uint _e47 = base;
        out[static_cast<uint>(_e47 + 2u)] = _e46;
        iterations = 0;
        {
            int _e57 = value;
            value = as_type<int>(as_type<uint>(_e57) + as_type<uint>(1));
            consume(0 != 0, _e57, static_cast<uint>(0), static_cast<float>(1u));
            uint2 loop_bound = uint2(4294967295u);
            bool loop_init = true;
            while(true) {
                if (metal::all(loop_bound == uint2(0u))) { break; }
                loop_bound -= uint2(loop_bound.y == 0u, 1u);
                if (!loop_init) {
                    int _e73 = value;
                    value = as_type<int>(as_type<uint>(_e73) + as_type<uint>(1));
                    int _e76 = value;
                    consume(false, _e76, 0u, 1.0);
                }
                loop_init = false;
                int _e64 = iterations;
                if (_e64 < 3) {
                } else {
                    break;
                }
                int _e67 = iterations;
                iterations = as_type<int>(as_type<uint>(_e67) + as_type<uint>(1));
                int _e70 = iterations;
                if (_e70 == 1) {
                    continue;
                }
            }
        }
        int _e80 = value;
        uint _e81 = base;
        out[static_cast<uint>(_e81 + 3u)] = _e80;
        int _e86 = iterations;
        uint _e87 = base;
        out[static_cast<uint>(_e87 + 4u)] = _e86;
        int _e92 = value;
        int _e93 = next_value(_e92);
        uint _e94 = base;
        out[static_cast<uint>(_e94 + 5u)] = _e93;
    }
}
