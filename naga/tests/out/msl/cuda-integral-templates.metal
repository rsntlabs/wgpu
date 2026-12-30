// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
    uint size3;
    uint size4;
};

typedef uint type_1[1];
struct type_2 {
    uint inner[4];
};
struct type_4 {
    uint inner[8];
};

uint adjusted_4_(
    uint value
) {
    return value + static_cast<uint>(4);
}

uint adjusted_8_(
    uint value_1
) {
    return value_1 + static_cast<uint>(8);
}

struct reduce_4_Input {
};
kernel void reduce_4_(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, uint __local_invocation_index [[thread_index_in_threadgroup]]
, device type_1& output [[user(fake0)]]
, device type_1 const& input [[user(fake0)]]
, threadgroup type_2& values
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    if (__local_invocation_index == 0u) {
        values = {};
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint stride = {};
    uint lane = threadIdx.x;
    uint base = blockIdx.x * 4u;
    uint _e10 = input[static_cast<uint>(base + lane)];
    values.inner[lane] = _e10;
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    {
        stride = 2u;
        uint2 loop_bound = uint2(4294967295u);
        bool loop_init = true;
        while(true) {
            if (metal::all(loop_bound == uint2(0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                uint _e27 = stride;
                stride = _e27 >> 1u;
            }
            loop_init = false;
            uint _e15 = stride;
            if (_e15 > 0u) {
            } else {
                break;
            }
            uint _e18 = stride;
            if (lane < _e18) {
                uint _e20 = stride;
                uint _e23 = values.inner[lane + _e20];
                uint _e25 = values.inner[lane];
                values.inner[lane] = _e25 + _e23;
            }
            metal::threadgroup_barrier(metal::mem_flags::mem_device);
            metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
        }
    }
    uint _e32 = values.inner[0];
    uint _e33 = adjusted_4_(_e32);
    output[static_cast<uint>(base + lane)] = _e33;
}


struct reduce_8_Input {
};
kernel void reduce_8_(
  metal::uint3 threadIdx_1 [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx_1 [[threadgroup_position_in_grid]]
, uint __local_invocation_index [[thread_index_in_threadgroup]]
, device type_1& output_1 [[user(fake0)]]
, device type_1 const& input_1 [[user(fake0)]]
, threadgroup type_4& values_1
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    if (__local_invocation_index == 0u) {
        values_1 = {};
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint stride_1 = {};
    uint lane_1 = threadIdx_1.x;
    uint base_1 = blockIdx_1.x * 4u;
    uint _e10 = input_1[static_cast<uint>(base_1 + lane_1)];
    values_1.inner[lane_1] = _e10;
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    {
        stride_1 = 2u;
        uint2 loop_bound_1 = uint2(4294967295u);
        bool loop_init_1 = true;
        while(true) {
            if (metal::all(loop_bound_1 == uint2(0u))) { break; }
            loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
            if (!loop_init_1) {
                uint _e27 = stride_1;
                stride_1 = _e27 >> 1u;
            }
            loop_init_1 = false;
            uint _e15 = stride_1;
            if (_e15 > 0u) {
            } else {
                break;
            }
            uint _e18 = stride_1;
            if (lane_1 < _e18) {
                uint _e20 = stride_1;
                uint _e23 = values_1.inner[lane_1 + _e20];
                uint _e25 = values_1.inner[lane_1];
                values_1.inner[lane_1] = _e25 + _e23;
            }
            metal::threadgroup_barrier(metal::mem_flags::mem_device);
            metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
        }
    }
    uint _e32 = values_1.inner[0];
    uint _e33 = adjusted_8_(_e32);
    output_1[static_cast<uint>(base_1 + lane_1)] = _e33;
}
