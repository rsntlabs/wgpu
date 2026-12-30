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

struct if_initializersInput {
};
kernel void if_initializers(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1 const& input [[buffer(0)]]
, device type_3& output [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    int state = {};
    int index = {};
    int header = {};
    int header_1 = {};
    int header_2 = {};
    int pass = {};
    int selected = {};
    int selected_1 = {};
    int read = {};
    uint lane = threadIdx.x;
    uint base = 4u + (lane * 16u);
    int seed = input[lane];
    int other = input[static_cast<uint>(lane + 4u)];
    state = as_type<int>(as_type<uint>(static_cast<int>(lane)) + as_type<uint>(1));
    if (seed > 0) {
        int _e20 = state;
        state = as_type<int>(as_type<uint>(_e20) + as_type<uint>(10));
    } else {
        int _e23 = state;
        state = as_type<int>(as_type<uint>(_e23) + as_type<uint>(20));
    }
    int _e26 = state;
    output[base] = static_cast<uint>(_e26);
    int _e30 = state;
    state = as_type<int>(as_type<uint>(_e30) + as_type<uint>(1));
    if (false) {
        int _e34 = state;
        state = as_type<int>(as_type<uint>(_e34) + as_type<uint>(99));
    } else {
        int _e37 = state;
        output[static_cast<uint>(base + 1u)] = static_cast<uint>(_e37);
    }
    index = 0;
    int _e45 = index;
    index = as_type<int>(as_type<uint>(_e45) + as_type<uint>(1));
    int _e48 = state;
    state = as_type<int>(as_type<uint>(_e48) + as_type<uint>(2));
    if (seed < other) {
        int _e52 = state;
        state = as_type<int>(as_type<uint>(_e52) + as_type<uint>(3));
    } else {
        int _e55 = state;
        state = as_type<int>(as_type<uint>(_e55) + as_type<uint>(5));
    }
    int _e58 = index;
    output[static_cast<uint>(base + 2u)] = static_cast<uint>(_e58);
    int _e64 = state;
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(_e64);
    if (seed < other) {
        output[static_cast<uint>(base + 4u)] = static_cast<uint>(as_type<int>(as_type<uint>(seed) + as_type<uint>(100)));
    } else {
        output[static_cast<uint>(base + 4u)] = static_cast<uint>(as_type<int>(as_type<uint>(other) + as_type<uint>(200)));
    }
    if (true) {
        output[static_cast<uint>(base + 5u)] = static_cast<uint>(as_type<int>(as_type<uint>(seed) + as_type<uint>(300)));
    }
    int _e93 = state;
    if (_e93 > 0) {
        int _e96 = state;
        state = as_type<int>(as_type<uint>(_e96) + as_type<uint>(7));
    }
    int _e99 = state;
    output[static_cast<uint>(base + 6u)] = static_cast<uint>(_e99);
    header = 50;
    if (seed > 0) {
        output[static_cast<uint>(base + 7u)] = static_cast<uint>(as_type<int>(as_type<uint>(seed) + as_type<uint>(400)));
    } else {
        header_1 = other;
        int _e117 = header_1;
        if (_e117 > 0) {
            int _e120 = header_1;
            output[static_cast<uint>(base + 7u)] = static_cast<uint>(as_type<int>(as_type<uint>(_e120) + as_type<uint>(500)));
        } else {
            int _e128 = header_1;
            output[static_cast<uint>(base + 7u)] = static_cast<uint>(as_type<int>(as_type<uint>(_e128) + as_type<uint>(600)));
        }
    }
    int _e136 = header;
    output[static_cast<uint>(base + 8u)] = static_cast<uint>(_e136);
    if (true) {
        {
            header_2 = 9;
            int _e145 = header_2;
            int _e146 = state;
            state = as_type<int>(as_type<uint>(_e146) + as_type<uint>(_e145));
        }
        output[static_cast<uint>(base + 9u)] = static_cast<uint>(as_type<int>(as_type<uint>(seed) + as_type<uint>(20)));
    }
    int _e155 = state;
    output[static_cast<uint>(base + 10u)] = static_cast<uint>(_e155);
    {
        pass = 0;
        uint2 loop_bound = uint2(4294967295u);
        bool loop_init = true;
        while(true) {
            if (metal::all(loop_bound == uint2(0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                int _e181 = pass;
                pass = as_type<int>(as_type<uint>(_e181) + as_type<uint>(1));
            }
            loop_init = false;
            int _e163 = pass;
            if (_e163 < 4) {
            } else {
                break;
            }
            int _e166 = pass;
            selected = _e166;
            int _e168 = selected;
            if (_e168 == 1) {
                continue;
            }
            int _e171 = pass;
            selected_1 = _e171;
            int _e173 = selected_1;
            if (_e173 == 3) {
                break;
            }
            int _e176 = pass;
            int _e179 = state;
            state = as_type<int>(as_type<uint>(_e179) + as_type<uint>(as_type<int>(as_type<uint>(_e176) + as_type<uint>(1))));
        }
    }
    int _e184 = state;
    output[static_cast<uint>(base + 11u)] = static_cast<uint>(_e184);
    int _e190 = state;
    state = as_type<int>(as_type<uint>(_e190) + as_type<uint>(1));
    if (true) {
        int _e194 = state;
        output[static_cast<uint>(base + 12u)] = static_cast<uint>(_e194);
    }
    read = 0;
    int _e202 = read;
    read = as_type<int>(as_type<uint>(_e202) + as_type<uint>(1));
    int saved = input[static_cast<uint>(lane + static_cast<uint>(_e202))];
    if (saved > 0) {
        int _e212 = read;
        output[static_cast<uint>(base + 13u)] = static_cast<uint>(as_type<int>(as_type<uint>(_e212) + as_type<uint>(100)));
    } else {
        int _e220 = read;
        output[static_cast<uint>(base + 13u)] = static_cast<uint>(as_type<int>(as_type<uint>(_e220) + as_type<uint>(200)));
    }
    int _e228 = state;
    output[static_cast<uint>(base + 14u)] = static_cast<uint>(_e228);
    int _e234 = index;
    output[static_cast<uint>(base + 15u)] = static_cast<uint>(_e234);
}
