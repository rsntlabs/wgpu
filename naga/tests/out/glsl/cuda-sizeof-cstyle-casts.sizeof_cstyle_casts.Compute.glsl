#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

layout(std430) readonly buffer type_1_block_0Compute { int _group_0_binding_0_cs[]; };

layout(std430) buffer type_3_block_1Compute { uint _group_0_binding_1_cs[]; };


void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    int counter = 0;
    int matrix[2][3] = int[2][3](int[3](0, 0, 0), int[3](0, 0, 0));
    uint local = 0u;
    uint local_1 = 0u;
    uint Short = 0u;
    uint Boolean = 0u;
    uint Alias = 0u;
    uint Wide = 0u;
    uint PointerBool = 0u;
    uint Nested = 0u;
    uint Comma = 0u;
    uint SameType = 0u;
    uint Mixed = 0u;
    uint Row = 0u;
    uint InvalidRange = 0u;
    uint InvalidMath = 0u;
    uint Binding = 0u;
    uint NullBool = 0u;
    uint lane = threadIdx.x;
    uint base = (4u + (lane * 16u));
    counter = 7;
    local = 0u;
    bool loop_init = true;
    while(true) {
        if (!loop_init) {
            uint _e26 = local;
            local = (_e26 + 1u);
        }
        loop_init = false;
        uint _e11 = local;
        if ((_e11 >= 2u)) {
            break;
        }
        local_1 = 0u;
        bool loop_init_1 = true;
        while(true) {
            if (!loop_init_1) {
                uint _e23 = local_1;
                local_1 = (_e23 + 1u);
            }
            loop_init_1 = false;
            uint _e18 = local_1;
            if ((_e18 >= 3u)) {
                break;
            }
            matrix[_e11][_e18] = 0;
        }
    }
    Short = 2u;
    Boolean = 1u;
    Alias = 4u;
    Wide = 8u;
    PointerBool = 1u;
    Nested = 2u;
    Comma = 1u;
    SameType = 2u;
    Mixed = 4u;
    Row = 12u;
    InvalidRange = 4u;
    InvalidMath = 1u;
    Binding = 5u;
    NullBool = 1u;
    uint _e57 = Short;
    _group_0_binding_1_cs[base] = _e57;
    uint _e60 = Boolean;
    _group_0_binding_1_cs[uint((base + 1u))] = _e60;
    uint _e65 = Alias;
    _group_0_binding_1_cs[uint((base + 2u))] = _e65;
    uint _e70 = Wide;
    _group_0_binding_1_cs[uint((base + 3u))] = _e70;
    uint _e75 = PointerBool;
    _group_0_binding_1_cs[uint((base + 4u))] = _e75;
    uint _e80 = Nested;
    _group_0_binding_1_cs[uint((base + 5u))] = _e80;
    uint _e85 = Comma;
    _group_0_binding_1_cs[uint((base + 6u))] = _e85;
    uint _e90 = SameType;
    _group_0_binding_1_cs[uint((base + 7u))] = _e90;
    uint _e95 = Mixed;
    _group_0_binding_1_cs[uint((base + 8u))] = _e95;
    uint _e100 = Row;
    _group_0_binding_1_cs[uint((base + 9u))] = _e100;
    uint _e105 = InvalidRange;
    _group_0_binding_1_cs[uint((base + 10u))] = _e105;
    uint _e110 = InvalidMath;
    _group_0_binding_1_cs[uint((base + 11u))] = _e110;
    uint _e115 = Binding;
    _group_0_binding_1_cs[uint((base + 12u))] = _e115;
    uint _e120 = NullBool;
    _group_0_binding_1_cs[uint((base + 13u))] = _e120;
    int _e125 = counter;
    _group_0_binding_1_cs[uint((base + 14u))] = uint(_e125);
    int _e132 = _group_0_binding_0_cs[lane];
    _group_0_binding_1_cs[uint((base + 15u))] = uint(_e132);
}

