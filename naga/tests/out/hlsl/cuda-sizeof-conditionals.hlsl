ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);

int ZeroValueint() {
    return (int)0;
}

[numthreads(4, 1, 1)]
void sizeof_conditionals(uint3 threadIdx : SV_GroupThreadID)
{
    int cursor = (int)0;
    int grid[2][3] = (int[2][3])0;
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint SameType = (uint)0;
    uint Boolean = (uint)0;
    uint Promoted = (uint)0;
    uint BoolInt = (uint)0;
    uint Real = (uint)0;
    uint NestedMiddle = (uint)0;
    uint NestedFinal = (uint)0;
    uint Grouped = (uint)0;
    uint Logical = (uint)0;
    uint Row = (uint)0;
    uint Element = (uint)0;
    uint InvalidDivide = (uint)0;
    uint InvalidShift = (uint)0;
    uint Reference = (uint)0;
    uint Storage = (uint)0;
    uint UnaryBinding = (uint)0;
    uint AddBinding = (uint)0;

    uint lane = threadIdx.x;
    uint base = (4u + (lane * 20u));
    int seed = asint(input.Load(lane*4));
    bool flag = (seed != int(0));
    cursor = int(7);
    local = 0u;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    bool loop_init = true;
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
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
        uint2 loop_bound_1 = uint2(4294967295u, 4294967295u);
        bool loop_init_1 = true;
        while(true) {
            if (all(loop_bound_1 == uint2(0u, 0u))) { break; }
            loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
            if (!loop_init_1) {
                uint _e27 = local_1;
                local_1 = (_e27 + 1u);
            }
            loop_init_1 = false;
            uint _e22 = local_1;
            if ((_e22 >= 3u)) {
                break;
            }
            grid[min(uint(_e15), 1u)][min(uint(_e22), 2u)] = ZeroValueint();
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
    output.Store(base*4, asuint(_e67));
    uint _e70 = Boolean;
    output.Store(uint((base + 1u))*4, asuint(_e70));
    uint _e75 = Promoted;
    output.Store(uint((base + 2u))*4, asuint(_e75));
    uint _e80 = BoolInt;
    output.Store(uint((base + 3u))*4, asuint(_e80));
    uint _e85 = Real;
    output.Store(uint((base + 4u))*4, asuint(_e85));
    uint _e90 = NestedMiddle;
    output.Store(uint((base + 5u))*4, asuint(_e90));
    uint _e95 = NestedFinal;
    output.Store(uint((base + 6u))*4, asuint(_e95));
    uint _e100 = Grouped;
    output.Store(uint((base + 7u))*4, asuint(_e100));
    uint _e105 = Logical;
    output.Store(uint((base + 8u))*4, asuint(_e105));
    uint _e110 = Row;
    output.Store(uint((base + 9u))*4, asuint(_e110));
    uint _e115 = Element;
    output.Store(uint((base + 10u))*4, asuint(_e115));
    uint _e120 = InvalidDivide;
    output.Store(uint((base + 11u))*4, asuint(_e120));
    uint _e125 = InvalidShift;
    output.Store(uint((base + 12u))*4, asuint(_e125));
    uint _e130 = Reference;
    output.Store(uint((base + 13u))*4, asuint(_e130));
    uint _e135 = Storage;
    output.Store(uint((base + 14u))*4, asuint(_e135));
    uint _e140 = UnaryBinding;
    output.Store(uint((base + 15u))*4, asuint(_e140));
    uint _e145 = AddBinding;
    output.Store(uint((base + 16u))*4, asuint(_e145));
    int _e150 = cursor;
    output.Store(uint((base + 17u))*4, asuint(uint(_e150)));
    output.Store(uint((base + 18u))*4, asuint(uint(seed)));
    output.Store(uint((base + 19u))*4, asuint(uint(flag)));
}
