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
    if (!((enabled != 0u))) {
        return;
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
    uint local = {};
    uint neighbor = {};
    uint local_1 = {};
    uint tiles_1 = tiles.value;
    uint enabled_2 = enabled_1.value;
    if (!((enabled_2 != 0u))) {
        return;
    }
    if (blockIdx.x >= tiles_1) {
        return;
    }
    uint lane = threadIdx.x;
    uint base = blockIdx.x * 4u;
    local = static_cast<uint>(base + lane);
    uint _e20 = local;
    uint _e23 = input[_e20];
    tile.inner[lane] = _e23;
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint _e31 = tile.inner[naga_mod(lane + 1u, 4u)];
    neighbor = _e31;
    uint _e33 = neighbor;
    staged.inner[lane] = _e33;
    uint remaining = (tiles_1 - blockIdx.x) - 1u;
    synchronize(remaining);
    if (remaining != 0u) {
        uint _e47 = staged.inner[naga_mod(lane + 1u, 4u)];
        neighbor = _e47;
    }
    uint _e48 = neighbor;
    local_1 = static_cast<uint>((4u + base) + lane);
    uint _e54 = local_1;
    output[_e54] = _e48;
}
