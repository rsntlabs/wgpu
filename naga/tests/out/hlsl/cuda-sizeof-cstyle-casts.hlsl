ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);

int ZeroValueint() {
    return (int)0;
}

[numthreads(4, 1, 1)]
void sizeof_cstyle_casts(uint3 threadIdx : SV_GroupThreadID)
{
    int counter = (int)0;
    int matrix_[2][3] = (int[2][3])0;
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint Short = (uint)0;
    uint Boolean = (uint)0;
    uint Alias = (uint)0;
    uint Wide = (uint)0;
    uint PointerBool = (uint)0;
    uint Nested = (uint)0;
    uint Comma = (uint)0;
    uint SameType = (uint)0;
    uint Mixed = (uint)0;
    uint Row = (uint)0;
    uint InvalidRange = (uint)0;
    uint InvalidMath = (uint)0;
    uint Binding = (uint)0;
    uint NullBool = (uint)0;

    uint lane = threadIdx.x;
    uint base = (4u + (lane * 16u));
    counter = int(7);
    local = 0u;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    bool loop_init = true;
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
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
        uint2 loop_bound_1 = uint2(4294967295u, 4294967295u);
        bool loop_init_1 = true;
        while(true) {
            if (all(loop_bound_1 == uint2(0u, 0u))) { break; }
            loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
            if (!loop_init_1) {
                uint _e23 = local_1;
                local_1 = (_e23 + 1u);
            }
            loop_init_1 = false;
            uint _e18 = local_1;
            if ((_e18 >= 3u)) {
                break;
            }
            matrix_[min(uint(_e11), 1u)][min(uint(_e18), 2u)] = ZeroValueint();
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
    output.Store(base*4, asuint(_e57));
    uint _e60 = Boolean;
    output.Store(uint((base + 1u))*4, asuint(_e60));
    uint _e65 = Alias;
    output.Store(uint((base + 2u))*4, asuint(_e65));
    uint _e70 = Wide;
    output.Store(uint((base + 3u))*4, asuint(_e70));
    uint _e75 = PointerBool;
    output.Store(uint((base + 4u))*4, asuint(_e75));
    uint _e80 = Nested;
    output.Store(uint((base + 5u))*4, asuint(_e80));
    uint _e85 = Comma;
    output.Store(uint((base + 6u))*4, asuint(_e85));
    uint _e90 = SameType;
    output.Store(uint((base + 7u))*4, asuint(_e90));
    uint _e95 = Mixed;
    output.Store(uint((base + 8u))*4, asuint(_e95));
    uint _e100 = Row;
    output.Store(uint((base + 9u))*4, asuint(_e100));
    uint _e105 = InvalidRange;
    output.Store(uint((base + 10u))*4, asuint(_e105));
    uint _e110 = InvalidMath;
    output.Store(uint((base + 11u))*4, asuint(_e110));
    uint _e115 = Binding;
    output.Store(uint((base + 12u))*4, asuint(_e115));
    uint _e120 = NullBool;
    output.Store(uint((base + 13u))*4, asuint(_e120));
    int _e125 = counter;
    output.Store(uint((base + 14u))*4, asuint(uint(_e125)));
    int _e132 = asint(input.Load(lane*4));
    output.Store(uint((base + 15u))*4, asuint(uint(_e132)));
}
