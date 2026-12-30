#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

layout(std430) readonly buffer type_1_block_0Compute { int _group_0_binding_0_cs[]; };

layout(std430) buffer type_3_block_1Compute { uint _group_0_binding_1_cs[]; };


void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    int cursor = 0;
    int grid[2][3] = int[2][3](int[3](0, 0, 0), int[3](0, 0, 0));
    uint local = 0u;
    uint local_1 = 0u;
    uint SameType = 0u;
    uint Boolean = 0u;
    uint Promoted = 0u;
    uint BoolInt = 0u;
    uint Real = 0u;
    uint NestedMiddle = 0u;
    uint NestedFinal = 0u;
    uint Grouped = 0u;
    uint Logical = 0u;
    uint Row = 0u;
    uint Element = 0u;
    uint InvalidDivide = 0u;
    uint InvalidShift = 0u;
    uint Reference = 0u;
    uint Storage = 0u;
    uint UnaryBinding = 0u;
    uint AddBinding = 0u;
    uint lane = threadIdx.x;
    uint base = (4u + (lane * 20u));
    int seed = _group_0_binding_0_cs[lane];
    bool flag = (seed != 0);
    cursor = 7;
    local = 0u;
    bool loop_init = true;
    while(true) {
        if (!loop_init) {
            uint _e30 = local;
            local = (_e30 + 1u);
        }
        loop_init = false;
        uint _e15 = local;
        if ((_e15 >= 2u)) {
            break;
        }
        local_1 = 0u;
        bool loop_init_1 = true;
        while(true) {
            if (!loop_init_1) {
                uint _e27 = local_1;
                local_1 = (_e27 + 1u);
            }
            loop_init_1 = false;
            uint _e22 = local_1;
            if ((_e22 >= 3u)) {
                break;
            }
            grid[_e15][_e22] = 0;
        }
    }
    SameType = 4u;
    Boolean = 1u;
    Promoted = 4u;
    BoolInt = 4u;
    Real = 4u;
    NestedMiddle = 4u;
    NestedFinal = 4u;
    Grouped = 4u;
    Logical = 4u;
    Row = 12u;
    Element = 4u;
    InvalidDivide = 4u;
    InvalidShift = 4u;
    Reference = 4u;
    Storage = 4u;
    UnaryBinding = 7u;
    AddBinding = 5u;
    uint _e67 = SameType;
    _group_0_binding_1_cs[base] = _e67;
    uint _e70 = Boolean;
    _group_0_binding_1_cs[uint((base + 1u))] = _e70;
    uint _e75 = Promoted;
    _group_0_binding_1_cs[uint((base + 2u))] = _e75;
    uint _e80 = BoolInt;
    _group_0_binding_1_cs[uint((base + 3u))] = _e80;
    uint _e85 = Real;
    _group_0_binding_1_cs[uint((base + 4u))] = _e85;
    uint _e90 = NestedMiddle;
    _group_0_binding_1_cs[uint((base + 5u))] = _e90;
    uint _e95 = NestedFinal;
    _group_0_binding_1_cs[uint((base + 6u))] = _e95;
    uint _e100 = Grouped;
    _group_0_binding_1_cs[uint((base + 7u))] = _e100;
    uint _e105 = Logical;
    _group_0_binding_1_cs[uint((base + 8u))] = _e105;
    uint _e110 = Row;
    _group_0_binding_1_cs[uint((base + 9u))] = _e110;
    uint _e115 = Element;
    _group_0_binding_1_cs[uint((base + 10u))] = _e115;
    uint _e120 = InvalidDivide;
    _group_0_binding_1_cs[uint((base + 11u))] = _e120;
    uint _e125 = InvalidShift;
    _group_0_binding_1_cs[uint((base + 12u))] = _e125;
    uint _e130 = Reference;
    _group_0_binding_1_cs[uint((base + 13u))] = _e130;
    uint _e135 = Storage;
    _group_0_binding_1_cs[uint((base + 14u))] = _e135;
    uint _e140 = UnaryBinding;
    _group_0_binding_1_cs[uint((base + 15u))] = _e140;
    uint _e145 = AddBinding;
    _group_0_binding_1_cs[uint((base + 16u))] = _e145;
    int _e150 = cursor;
    _group_0_binding_1_cs[uint((base + 17u))] = uint(_e150);
    _group_0_binding_1_cs[uint((base + 18u))] = uint(seed);
    _group_0_binding_1_cs[uint((base + 19u))] = uint(flag);
}

