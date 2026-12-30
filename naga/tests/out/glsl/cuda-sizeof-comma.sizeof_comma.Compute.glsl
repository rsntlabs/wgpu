#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct Record_cuda_record_0_ {
    int first;
    uint second;
    float third;
};
layout(std430) readonly buffer type_3_block_0Compute { int _group_0_binding_0_cs[]; };

layout(std430) buffer type_4_block_1Compute { uint _group_0_binding_1_cs[]; };


void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    int counter = 0;
    int matrix[2][3] = int[2][3](int[3](0, 0, 0), int[3](0, 0, 0));
    uint local = 0u;
    uint local_1 = 0u;
    Record_cuda_record_0_ record = Record_cuda_record_0_(0, 0u, 0.0);
    uint Scalar = 0u;
    uint Boolean = 0u;
    uint Array = 0u;
    uint Row = 0u;
    uint Element = 0u;
    uint Member = 0u;
    uint Pointer = 0u;
    uint Null = 0u;
    uint Middle = 0u;
    uint Outer = 0u;
    uint Nested = 0u;
    uint NoRead = 0u;
    uint InvalidMath = 0u;
    uint NullArm = 0u;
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
    record = Record_cuda_record_0_(0, 0u, 0.0);
    Scalar = 4u;
    Boolean = 1u;
    Array = 24u;
    Row = 12u;
    Element = 4u;
    Member = 4u;
    Pointer = 8u;
    Null = 8u;
    Middle = 1u;
    Outer = 1u;
    Nested = 1u;
    NoRead = 4u;
    InvalidMath = 1u;
    NullArm = 8u;
    uint _e59 = Scalar;
    _group_0_binding_1_cs[base] = _e59;
    uint _e62 = Boolean;
    _group_0_binding_1_cs[uint((base + 1u))] = _e62;
    uint _e67 = Array;
    _group_0_binding_1_cs[uint((base + 2u))] = _e67;
    uint _e72 = Row;
    _group_0_binding_1_cs[uint((base + 3u))] = _e72;
    uint _e77 = Element;
    _group_0_binding_1_cs[uint((base + 4u))] = _e77;
    uint _e82 = Member;
    _group_0_binding_1_cs[uint((base + 5u))] = _e82;
    uint _e87 = Pointer;
    _group_0_binding_1_cs[uint((base + 6u))] = _e87;
    uint _e92 = Null;
    _group_0_binding_1_cs[uint((base + 7u))] = _e92;
    uint _e97 = Middle;
    _group_0_binding_1_cs[uint((base + 8u))] = _e97;
    uint _e102 = Outer;
    _group_0_binding_1_cs[uint((base + 9u))] = _e102;
    uint _e107 = Nested;
    _group_0_binding_1_cs[uint((base + 10u))] = _e107;
    uint _e112 = NoRead;
    _group_0_binding_1_cs[uint((base + 11u))] = _e112;
    uint _e117 = InvalidMath;
    _group_0_binding_1_cs[uint((base + 12u))] = _e117;
    uint _e122 = NullArm;
    _group_0_binding_1_cs[uint((base + 13u))] = _e122;
    int _e127 = counter;
    _group_0_binding_1_cs[uint((base + 14u))] = uint(_e127);
    int _e134 = _group_0_binding_0_cs[lane];
    _group_0_binding_1_cs[uint((base + 15u))] = uint(_e134);
}

