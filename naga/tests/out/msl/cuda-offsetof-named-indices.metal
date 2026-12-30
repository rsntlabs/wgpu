// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
};

typedef uint type_2[1];
constant uint RowIndex = 1u;
constant int ColumnIndex = 2;

uint selected_offset_0u(
) {
    uint offset = {};
    offset = 16u;
    uint _e2 = offset;
    return _e2;
}

uint selected_offset_1u(
) {
    uint offset_1 = {};
    offset_1 = 32u;
    uint _e2 = offset_1;
    return _e2;
}

struct named_offsetsInput {
};
kernel void named_offsets(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_2& output [[buffer(0)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(1)]]
) {
    int cursor = {};
    uint LocalColumn = {};
    int LocalRow = {};
    uint Zero = {};
    bool LastRow = {};
    uint Global = {};
    uint Local = {};
    uint Mixed = {};
    uint ZeroIndex = {};
    uint BoolIndex = {};
    uint Macro = {};
    uint lane = threadIdx.x;
    uint base = 4u + (lane * 10u);
    cursor = 7;
    LocalColumn = 1u;
    LocalRow = 1;
    Zero = 0u;
    LastRow = true;
    Global = 56u;
    Local = 52u;
    Mixed = 28u;
    ZeroIndex = 8u;
    BoolIndex = 48u;
    Macro = 56u;
    uint _e28 = Global;
    output[base] = _e28;
    uint _e31 = Local;
    output[static_cast<uint>(base + 1u)] = _e31;
    uint _e36 = Mixed;
    output[static_cast<uint>(base + 2u)] = _e36;
    uint _e41 = ZeroIndex;
    output[static_cast<uint>(base + 3u)] = _e41;
    uint _e46 = BoolIndex;
    output[static_cast<uint>(base + 4u)] = _e46;
    uint _e51 = Macro;
    output[static_cast<uint>(base + 5u)] = _e51;
    uint _e56 = selected_offset_0u();
    output[static_cast<uint>(base + 6u)] = _e56;
    uint _e61 = selected_offset_1u();
    output[static_cast<uint>(base + 7u)] = _e61;
    int _e66 = cursor;
    output[static_cast<uint>(base + 8u)] = static_cast<uint>(_e66);
    output[static_cast<uint>(base + 9u)] = lane;
}
