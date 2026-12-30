// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
};

typedef int type_1[1];
struct type_4 {
    int inner[3];
};

struct void_formsInput {
};
kernel void void_forms(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1& output [[buffer(0)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    int value = {};
    int index = {};
    uint local = {};
    uint local_1 = {};
    int Count = {};
    type_4 array = {};
    uint lane = threadIdx.x;
    uint base = 4u + (lane * 6u);
    value = static_cast<int>(lane);
    int _e8 = value;
    value = as_type<int>(as_type<uint>(_e8) + as_type<uint>(1));
    int _e11 = value;
    value = as_type<int>(as_type<uint>(_e11) + as_type<uint>(1));
    int _e14 = value;
    output[base] = _e14;
    int _e17 = value;
    value = as_type<int>(as_type<uint>(_e17) + as_type<uint>(1));
    int _e20 = value;
    value = as_type<int>(as_type<uint>(_e20) + as_type<uint>(1));
    int _e23 = value;
    output[static_cast<uint>(base + 1u)] = _e23;
    if ((lane & 1u) == 0u) {
        int _e32 = value;
        value = as_type<int>(as_type<uint>(_e32) + as_type<uint>(3));
    } else {
        int _e35 = value;
        value = as_type<int>(as_type<uint>(_e35) + as_type<uint>(7));
    }
    int _e38 = value;
    output[static_cast<uint>(base + 2u)] = _e38;
    int _e43 = value;
    value = as_type<int>(as_type<uint>(_e43) + as_type<uint>(1));
    int _e46 = value;
    value = as_type<int>(as_type<uint>(_e46) + as_type<uint>(1));
    int _e49 = value;
    output[static_cast<uint>(base + 3u)] = _e49;
    index = 0;
    int _e56 = index;
    index = as_type<int>(as_type<uint>(_e56) + as_type<uint>(1));
    local = static_cast<uint>(_e56);
    int _e61 = index;
    index = as_type<int>(as_type<uint>(_e61) + as_type<uint>(1));
    local_1 = static_cast<uint>(_e61);
    int _e66 = index;
    output[static_cast<uint>(base + 4u)] = _e66;
    Count = 3;
    array = type_4 {};
    int _e77 = array.inner[2];
    output[static_cast<uint>(base + 5u)] = _e77;
}
