#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

layout(std430) readonly buffer type_1_block_0Compute { int _group_0_binding_0_cs[]; };

layout(std430) buffer type_3_block_1Compute { uint _group_0_binding_1_cs[]; };


void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uint other = 0u;
    float real = 0.0;
    int counter = 0;
    int grid[2][3] = int[2][3](int[3](0, 0, 0), int[3](0, 0, 0));
    uint local = 0u;
    uint local_1 = 0u;
    uint Add = 0u;
    uint Subtract = 0u;
    uint Multiply = 0u;
    uint Divide = 0u;
    uint Modulo = 0u;
    uint Left = 0u;
    uint Right = 0u;
    uint And = 0u;
    uint Or = 0u;
    uint Xor = 0u;
    uint Less = 0u;
    uint Equal = 0u;
    uint LogicalAnd = 0u;
    uint LogicalOr = 0u;
    uint Nested = 0u;
    uint Row = 0u;
    uint Element = 0u;
    uint Reference = 0u;
    uint BinaryIndex = 0u;
    uint InvalidShift = 0u;
    uint ReferenceDivide = 0u;
    uint GroupedComparison = 0u;
    uint lane = threadIdx.x;
    uint base = (4u + (lane * 24u));
    int seed = _group_0_binding_0_cs[lane];
    other = 33u;
    real = 2.0;
    counter = 7;
    local = 0u;
    bool loop_init = true;
    while(true) {
        if (!loop_init) {
            uint _e32 = local;
            local = (_e32 + 1u);
        }
        loop_init = false;
        uint _e17 = local;
        if ((_e17 >= 2u)) {
            break;
        }
        local_1 = 0u;
        bool loop_init_1 = true;
        while(true) {
            if (!loop_init_1) {
                uint _e29 = local_1;
                local_1 = (_e29 + 1u);
            }
            loop_init_1 = false;
            uint _e24 = local_1;
            if ((_e24 >= 3u)) {
                break;
            }
            grid[_e17][_e24] = 0;
        }
    }
    Add = 4u;
    Subtract = 4u;
    Multiply = 4u;
    Divide = 4u;
    Modulo = 4u;
    Left = 4u;
    Right = 4u;
    And = 4u;
    Or = 4u;
    Xor = 4u;
    Less = 1u;
    Equal = 1u;
    LogicalAnd = 1u;
    LogicalOr = 1u;
    Nested = 4u;
    Row = 12u;
    Element = 4u;
    Reference = 4u;
    BinaryIndex = 12u;
    InvalidShift = 4u;
    ReferenceDivide = 4u;
    GroupedComparison = 1u;
    uint _e79 = Add;
    _group_0_binding_1_cs[base] = _e79;
    uint _e82 = Subtract;
    _group_0_binding_1_cs[uint((base + 1u))] = _e82;
    uint _e87 = Multiply;
    _group_0_binding_1_cs[uint((base + 2u))] = _e87;
    uint _e92 = Divide;
    _group_0_binding_1_cs[uint((base + 3u))] = _e92;
    uint _e97 = Modulo;
    _group_0_binding_1_cs[uint((base + 4u))] = _e97;
    uint _e102 = Left;
    _group_0_binding_1_cs[uint((base + 5u))] = _e102;
    uint _e107 = Right;
    _group_0_binding_1_cs[uint((base + 6u))] = _e107;
    uint _e112 = And;
    _group_0_binding_1_cs[uint((base + 7u))] = _e112;
    uint _e117 = Or;
    _group_0_binding_1_cs[uint((base + 8u))] = _e117;
    uint _e122 = Xor;
    _group_0_binding_1_cs[uint((base + 9u))] = _e122;
    uint _e127 = Less;
    _group_0_binding_1_cs[uint((base + 10u))] = _e127;
    uint _e132 = Equal;
    _group_0_binding_1_cs[uint((base + 11u))] = _e132;
    uint _e137 = LogicalAnd;
    _group_0_binding_1_cs[uint((base + 12u))] = _e137;
    uint _e142 = LogicalOr;
    _group_0_binding_1_cs[uint((base + 13u))] = _e142;
    uint _e147 = Nested;
    _group_0_binding_1_cs[uint((base + 14u))] = _e147;
    uint _e152 = Row;
    _group_0_binding_1_cs[uint((base + 15u))] = _e152;
    uint _e157 = Element;
    _group_0_binding_1_cs[uint((base + 16u))] = _e157;
    uint _e162 = Reference;
    _group_0_binding_1_cs[uint((base + 17u))] = _e162;
    uint _e167 = BinaryIndex;
    _group_0_binding_1_cs[uint((base + 18u))] = _e167;
    uint _e172 = InvalidShift;
    _group_0_binding_1_cs[uint((base + 19u))] = _e172;
    int _e177 = counter;
    _group_0_binding_1_cs[uint((base + 20u))] = uint(_e177);
    _group_0_binding_1_cs[uint((base + 21u))] = uint(seed);
    uint _e188 = ReferenceDivide;
    _group_0_binding_1_cs[uint((base + 22u))] = _e188;
    uint _e193 = GroupedComparison;
    _group_0_binding_1_cs[uint((base + 23u))] = _e193;
}

