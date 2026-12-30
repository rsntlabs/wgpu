ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);

int ZeroValueint() {
    return (int)0;
}

[numthreads(4, 1, 1)]
void sizeof_binary(uint3 threadIdx : SV_GroupThreadID)
{
    uint other = (uint)0;
    float real = (float)0;
    int counter = (int)0;
    int grid[2][3] = (int[2][3])0;
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint Add = (uint)0;
    uint Subtract = (uint)0;
    uint Multiply = (uint)0;
    uint Divide = (uint)0;
    uint Modulo = (uint)0;
    uint Left = (uint)0;
    uint Right = (uint)0;
    uint And = (uint)0;
    uint Or = (uint)0;
    uint Xor = (uint)0;
    uint Less = (uint)0;
    uint Equal = (uint)0;
    uint LogicalAnd = (uint)0;
    uint LogicalOr = (uint)0;
    uint Nested = (uint)0;
    uint Row = (uint)0;
    uint Element = (uint)0;
    uint Reference = (uint)0;
    uint BinaryIndex = (uint)0;
    uint InvalidShift = (uint)0;
    uint ReferenceDivide = (uint)0;
    uint GroupedComparison = (uint)0;

    uint lane = threadIdx.x;
    uint base = (4u + (lane * 24u));
    int seed = asint(input.Load(lane*4));
    other = 33u;
    real = 2.0;
    counter = int(7);
    local = 0u;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    bool loop_init = true;
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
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
        uint2 loop_bound_1 = uint2(4294967295u, 4294967295u);
        bool loop_init_1 = true;
        while(true) {
            if (all(loop_bound_1 == uint2(0u, 0u))) { break; }
            loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
            if (!loop_init_1) {
                uint _e29 = local_1;
                local_1 = (_e29 + 1u);
            }
            loop_init_1 = false;
            uint _e24 = local_1;
            if ((_e24 >= 3u)) {
                break;
            }
            grid[min(uint(_e17), 1u)][min(uint(_e24), 2u)] = ZeroValueint();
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
    output.Store(base*4, asuint(_e79));
    uint _e82 = Subtract;
    output.Store(uint((base + 1u))*4, asuint(_e82));
    uint _e87 = Multiply;
    output.Store(uint((base + 2u))*4, asuint(_e87));
    uint _e92 = Divide;
    output.Store(uint((base + 3u))*4, asuint(_e92));
    uint _e97 = Modulo;
    output.Store(uint((base + 4u))*4, asuint(_e97));
    uint _e102 = Left;
    output.Store(uint((base + 5u))*4, asuint(_e102));
    uint _e107 = Right;
    output.Store(uint((base + 6u))*4, asuint(_e107));
    uint _e112 = And;
    output.Store(uint((base + 7u))*4, asuint(_e112));
    uint _e117 = Or;
    output.Store(uint((base + 8u))*4, asuint(_e117));
    uint _e122 = Xor;
    output.Store(uint((base + 9u))*4, asuint(_e122));
    uint _e127 = Less;
    output.Store(uint((base + 10u))*4, asuint(_e127));
    uint _e132 = Equal;
    output.Store(uint((base + 11u))*4, asuint(_e132));
    uint _e137 = LogicalAnd;
    output.Store(uint((base + 12u))*4, asuint(_e137));
    uint _e142 = LogicalOr;
    output.Store(uint((base + 13u))*4, asuint(_e142));
    uint _e147 = Nested;
    output.Store(uint((base + 14u))*4, asuint(_e147));
    uint _e152 = Row;
    output.Store(uint((base + 15u))*4, asuint(_e152));
    uint _e157 = Element;
    output.Store(uint((base + 16u))*4, asuint(_e157));
    uint _e162 = Reference;
    output.Store(uint((base + 17u))*4, asuint(_e162));
    uint _e167 = BinaryIndex;
    output.Store(uint((base + 18u))*4, asuint(_e167));
    uint _e172 = InvalidShift;
    output.Store(uint((base + 19u))*4, asuint(_e172));
    int _e177 = counter;
    output.Store(uint((base + 20u))*4, asuint(uint(_e177)));
    output.Store(uint((base + 21u))*4, asuint(uint(seed)));
    uint _e188 = ReferenceDivide;
    output.Store(uint((base + 22u))*4, asuint(_e188));
    uint _e193 = GroupedComparison;
    output.Store(uint((base + 23u))*4, asuint(_e193));
}
