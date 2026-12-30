// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_1[1];
struct type_2 {
    uint value;
    char _pad1[12];
};
struct type_4 {
    uint inner[4];
};

void synchronize(
    uint enabled
) {
    switch(enabled) {
        case 0u: {
            return;
        }
        default: {
            break;
        }
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    return;
}
uint naga_mod(uint lhs, uint rhs) {
    return lhs % metal::select(rhs, 1u, rhs == 0u);
}


struct exchange_tilesInput {
};
kernel void exchange_tiles(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, uint __local_invocation_index [[thread_index_in_threadgroup]]
, device type_1 const& input [[buffer(0)]]
, device type_1& output [[buffer(1)]]
, constant type_2& tiles [[buffer(2)]]
, constant type_2& enabled_1 [[buffer(3)]]
, threadgroup type_4& tile
, threadgroup type_4& staged
, constant _mslBufferSizes& _buffer_sizes [[buffer(4)]]
) {
    if (__local_invocation_index == 0u) {
        tile = {};
        staged = {};
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint neighbor = {};
    uint tiles_1 = tiles.value;
    uint enabled_2 = enabled_1.value;
    switch(enabled_2) {
        case 0u: {
            return;
        }
        default: {
            break;
        }
    }
    if (blockIdx.x >= tiles_1) {
        return;
    }
    uint lane = threadIdx.x;
    uint base = blockIdx.x * 4u;
    uint _e18 = input[static_cast<uint>(base + lane)];
    tile.inner[lane] = _e18;
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint _e26 = tile.inner[naga_mod(lane + 1u, 4u)];
    neighbor = _e26;
    uint _e28 = neighbor;
    staged.inner[lane] = _e28;
    uint remaining = (tiles_1 - blockIdx.x) - 1u;
    synchronize(remaining);
    if (remaining != 0u) {
        uint _e42 = staged.inner[naga_mod(lane + 1u, 4u)];
        neighbor = _e42;
    }
    uint _e43 = neighbor;
    output[static_cast<uint>((4u + base) + lane)] = _e43;
}
