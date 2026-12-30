// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef int type_1[1];
struct type_4 {
    int inner[3];
};

struct void_castsInput {
};
kernel void void_casts(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1& output [[buffer(0)]]
, device type_1 const& input [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    int value = {};
    int index = {};
    uint local = {};
    uint local_1 = {};
    int turn = {};
    int Count = {};
    type_4 array = {};
    int step = {};
    int previous = {};
    int step_1 = {};
    int previous_1 = {};
    int local_2 = {};
    uint lane = threadIdx.x;
    uint base = 4u + (lane * 8u);
    value = as_type<int>(as_type<uint>(static_cast<int>(lane)) + as_type<uint>(1));
    int _e10 = value;
    value = as_type<int>(as_type<uint>(_e10) + as_type<uint>(1));
    int _e13 = value;
    value = as_type<int>(as_type<uint>(_e13) + as_type<uint>(1));
    int _e16 = value;
    value = as_type<int>(as_type<uint>(_e16) + as_type<uint>(1));
    int _e19 = value;
    output[base] = _e19;
    bool choose = (lane & 1u) == 0u;
    if (choose) {
        step = int {};
        previous = int {};
        step = 3;
        int _e32 = value;
        previous = _e32;
        int _e34 = step;
        int _e35 = value;
        value = as_type<int>(as_type<uint>(_e35) + as_type<uint>(_e34));
    } else {
        step_1 = int {};
        previous_1 = int {};
        step_1 = 7;
        int _e43 = value;
        previous_1 = _e43;
        int _e45 = step_1;
        int _e46 = value;
        value = as_type<int>(as_type<uint>(_e46) + as_type<uint>(_e45));
    }
    int _e48 = value;
    output[static_cast<uint>(base + 1u)] = _e48;
    int _e53 = value;
    value = as_type<int>(as_type<uint>(_e53) + as_type<uint>(1));
    int _e56 = value;
    value = as_type<int>(as_type<uint>(_e56) + as_type<uint>(1));
    int _e59 = value;
    output[static_cast<uint>(base + 2u)] = _e59;
    index = 0;
    int _e66 = index;
    index = as_type<int>(as_type<uint>(_e66) + as_type<uint>(1));
    local = static_cast<uint>(_e66);
    int _e71 = index;
    index = as_type<int>(as_type<uint>(_e71) + as_type<uint>(1));
    local_1 = static_cast<uint>(_e71);
    int _e76 = index;
    output[static_cast<uint>(base + 3u)] = _e76;
    int _e85 = input[static_cast<uint>(0)];
    output[static_cast<uint>(base + 4u)] = _e85;
    local_2 = int {};
    int _e92 = value;
    local_2 = _e92;
    int _e94 = local_2;
    value = as_type<int>(as_type<uint>(_e94) + as_type<uint>(1));
    int _e97 = value;
    output[static_cast<uint>(base + 5u)] = _e97;
    {
        turn = 0;
        uint2 loop_bound = uint2(4294967295u);
        bool loop_init = true;
        while(true) {
            if (metal::all(loop_bound == uint2(0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                int _e110 = turn;
                turn = as_type<int>(as_type<uint>(_e110) + as_type<uint>(1));
            }
            loop_init = false;
            int _e104 = turn;
            if (_e104 < 2) {
            } else {
                break;
            }
            int _e107 = value;
            value = as_type<int>(as_type<uint>(_e107) + as_type<uint>(1));
        }
    }
    int _e113 = value;
    output[static_cast<uint>(base + 6u)] = _e113;
    Count = 3;
    array = type_4 {};
    int _e124 = array.inner[2];
    output[static_cast<uint>(base + 7u)] = _e124;
}
