#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

const uint RowIndex = 1u;
const int ColumnIndex = 2;

layout(std430) buffer type_2_block_0Compute { uint _group_0_binding_0_cs[]; };


uint selected_offset_0u() {
    uint offset = 0u;
    offset = 16u;
    uint _e2 = offset;
    return _e2;
}

uint selected_offset_1u() {
    uint offset_1 = 0u;
    offset_1 = 32u;
    uint _e2 = offset_1;
    return _e2;
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    int cursor = 0;
    uint LocalColumn = 0u;
    int LocalRow = 0;
    uint Zero = 0u;
    bool LastRow = false;
    uint Global = 0u;
    uint Local = 0u;
    uint Mixed = 0u;
    uint ZeroIndex = 0u;
    uint BoolIndex = 0u;
    uint Macro = 0u;
    uint lane = threadIdx.x;
    uint base = (4u + (lane * 10u));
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
    _group_0_binding_0_cs[base] = _e28;
    uint _e31 = Local;
    _group_0_binding_0_cs[uint((base + 1u))] = _e31;
    uint _e36 = Mixed;
    _group_0_binding_0_cs[uint((base + 2u))] = _e36;
    uint _e41 = ZeroIndex;
    _group_0_binding_0_cs[uint((base + 3u))] = _e41;
    uint _e46 = BoolIndex;
    _group_0_binding_0_cs[uint((base + 4u))] = _e46;
    uint _e51 = Macro;
    _group_0_binding_0_cs[uint((base + 5u))] = _e51;
    uint _e56 = selected_offset_0u();
    _group_0_binding_0_cs[uint((base + 6u))] = _e56;
    uint _e61 = selected_offset_1u();
    _group_0_binding_0_cs[uint((base + 7u))] = _e61;
    int _e66 = cursor;
    _group_0_binding_0_cs[uint((base + 8u))] = uint(_e66);
    _group_0_binding_0_cs[uint((base + 9u))] = lane;
}

