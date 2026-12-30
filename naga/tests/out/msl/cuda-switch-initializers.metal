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

struct switch_initializersInput {
};
kernel void switch_initializers(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1 const& input [[buffer(0)]]
, device type_3& output [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    int state = {};
    int bias = {};
    int key = {};
    int key_1 = {};
    int One = {};
    int pass = {};
    int selected = {};
    int counter = {};
    int inner = {};
    uint lane = threadIdx.x;
    uint base = 4u + (lane * 16u);
    int seed = input[lane];
    state = as_type<int>(as_type<uint>(static_cast<int>(lane)) + as_type<uint>(1));
    switch(seed) {
        case 0: {
            int _e13 = state;
            state = as_type<int>(as_type<uint>(_e13) + as_type<uint>(1));
            break;
        }
        default: {
            int _e16 = state;
            state = as_type<int>(as_type<uint>(_e16) + as_type<uint>(2));
            break;
        }
    }
    int _e19 = state;
    output[base] = static_cast<uint>(_e19);
    int _e23 = state;
    state = as_type<int>(as_type<uint>(_e23) + as_type<uint>(1));
    switch(seed) {
        case 0: {
            int _e26 = state;
            state = as_type<int>(as_type<uint>(_e26) + as_type<uint>(10));
            break;
        }
        case 1: {
            int _e29 = state;
            state = as_type<int>(as_type<uint>(_e29) + as_type<uint>(20));
            int _e32 = state;
            state = as_type<int>(as_type<uint>(_e32) + as_type<uint>(30));
            break;
        }
        case 2: {
            int _e35 = state;
            state = as_type<int>(as_type<uint>(_e35) + as_type<uint>(30));
            break;
        }
        default: {
            int _e38 = state;
            state = as_type<int>(as_type<uint>(_e38) + as_type<uint>(40));
            break;
        }
    }
    int _e41 = state;
    output[static_cast<uint>(base + 1u)] = static_cast<uint>(_e41);
    bias = 5;
    switch(seed) {
        case 0: {
            int _e49 = bias;
            output[static_cast<uint>(base + 2u)] = static_cast<uint>(_e49);
            break;
        }
        case 1: {
            int _e55 = bias;
            output[static_cast<uint>(base + 2u)] = static_cast<uint>(as_type<int>(as_type<uint>(_e55) + as_type<uint>(seed)));
            break;
        }
        default: {
            int _e62 = bias;
            output[static_cast<uint>(base + 2u)] = static_cast<uint>(as_type<int>(as_type<uint>(_e62) + as_type<uint>(seed)));
            break;
        }
    }
    int key_2 = as_type<int>(as_type<uint>(seed) + as_type<uint>(1));
    switch(key_2) {
        case 1: {
            int _e71 = state;
            state = as_type<int>(as_type<uint>(_e71) + as_type<uint>(3));
            break;
        }
        default: {
            int _e74 = state;
            state = as_type<int>(as_type<uint>(_e74) + as_type<uint>(4));
            break;
        }
    }
    int _e77 = state;
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(_e77);
    int _e83 = state;
    switch(_e83) {
        default: {
            int _e84 = state;
            state = as_type<int>(as_type<uint>(_e84) + as_type<uint>(7));
            break;
        }
    }
    int _e87 = state;
    output[static_cast<uint>(base + 4u)] = static_cast<uint>(_e87);
    key = 99;
    switch(seed) {
        case 0: {
            output[static_cast<uint>(base + 5u)] = static_cast<uint>(as_type<int>(as_type<uint>(seed) + as_type<uint>(10)));
            break;
        }
        default: {
            output[static_cast<uint>(base + 5u)] = static_cast<uint>(as_type<int>(as_type<uint>(seed) + as_type<uint>(20)));
            break;
        }
    }
    int _e109 = key;
    output[static_cast<uint>(base + 6u)] = static_cast<uint>(_e109);
    switch(seed) {
        default: {
            {
                {
                    key_1 = 9;
                    int _e117 = key_1;
                    int _e118 = state;
                    state = as_type<int>(as_type<uint>(_e118) + as_type<uint>(_e117));
                }
                output[static_cast<uint>(base + 7u)] = static_cast<uint>(as_type<int>(as_type<uint>(seed) + as_type<uint>(30)));
            }
            break;
        }
    }
    int _e127 = state;
    output[static_cast<uint>(base + 8u)] = static_cast<uint>(_e127);
    One = 1;
    switch(seed) {
        case 1: {
            int _e135 = state;
            state = as_type<int>(as_type<uint>(_e135) + as_type<uint>(1));
            break;
        }
        default: {
            int _e138 = state;
            state = as_type<int>(as_type<uint>(_e138) + as_type<uint>(2));
            break;
        }
    }
    int _e141 = state;
    output[static_cast<uint>(base + 9u)] = static_cast<uint>(_e141);
    {
        pass = 0;
        uint2 loop_bound = uint2(4294967295u);
        bool loop_init = true;
        while(true) {
            if (metal::all(loop_bound == uint2(0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                int _e164 = pass;
                pass = as_type<int>(as_type<uint>(_e164) + as_type<uint>(1));
            }
            loop_init = false;
            int _e149 = pass;
            if (_e149 < 4) {
            } else {
                break;
            }
            int _e152 = pass;
            selected = _e152;
            int _e154 = selected;
            switch(_e154) {
                case 1: {
                    continue;
                }
                case 2: {
                    int _e155 = state;
                    state = as_type<int>(as_type<uint>(_e155) + as_type<uint>(10));
                    break;
                }
                default: {
                    int _e158 = state;
                    state = as_type<int>(as_type<uint>(_e158) + as_type<uint>(1));
                    break;
                }
            }
            int _e161 = state;
            state = as_type<int>(as_type<uint>(_e161) + as_type<uint>(2));
        }
    }
    int _e167 = state;
    output[static_cast<uint>(base + 10u)] = static_cast<uint>(_e167);
    counter = 0;
    int _e175 = counter;
    counter = as_type<int>(as_type<uint>(_e175) + as_type<uint>(1));
    int _e178 = state;
    state = as_type<int>(as_type<uint>(_e178) + as_type<uint>(2));
    switch(seed) {
        default: {
            int _e181 = state;
            state = as_type<int>(as_type<uint>(_e181) + as_type<uint>(3));
            break;
        }
    }
    int _e184 = counter;
    output[static_cast<uint>(base + 11u)] = static_cast<uint>(_e184);
    int _e190 = state;
    output[static_cast<uint>(base + 12u)] = static_cast<uint>(_e190);
    switch(seed) {
        case 0: {
            inner = as_type<int>(as_type<uint>(seed) + as_type<uint>(1));
            int _e199 = inner;
            switch(_e199) {
                default: {
                    int _e200 = inner;
                    int _e201 = state;
                    state = as_type<int>(as_type<uint>(_e201) + as_type<uint>(_e200));
                    break;
                }
            }
            break;
        }
        default: {
            int _e203 = state;
            state = as_type<int>(as_type<uint>(_e203) + as_type<uint>(4));
            break;
        }
    }
    int _e206 = state;
    output[static_cast<uint>(base + 13u)] = static_cast<uint>(_e206);
    output[static_cast<uint>(base + 14u)] = static_cast<uint>(seed);
    int _e217 = counter;
    output[static_cast<uint>(base + 15u)] = static_cast<uint>(_e217);
}
