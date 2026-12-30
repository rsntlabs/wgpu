// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
};

typedef int type_1[1];
struct type_2 {
    int value;
    char _pad1[12];
};

struct updatesInput {
};
kernel void updates(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1& out [[user(fake0)]]
, constant type_2& value_1 [[user(fake0)]]
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    int value = {};
    int _e3 = value_1.value;
    value = _e3;
    int previous = value;
    value = as_type<int>(as_type<uint>(previous) + as_type<uint>(1));
    uint _e9 = static_cast<uint>(threadIdx.x);
    int _e12 = out[_e9];
    out[_e9] = as_type<int>(as_type<uint>(_e12) + as_type<uint>(previous));
    int _e15 = value;
    value = as_type<int>(as_type<uint>(_e15) + as_type<uint>(1));
    int _e18 = value;
    out[static_cast<uint>(threadIdx.x)] = _e18;
}
