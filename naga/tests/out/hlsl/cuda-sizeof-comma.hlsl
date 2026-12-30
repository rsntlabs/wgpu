struct Record_cuda_record_0_ {
    int first;
    uint second;
    float third;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);

int ZeroValueint() {
    return (int)0;
}

Record_cuda_record_0_ ZeroValueRecord_cuda_record_0_() {
    return (Record_cuda_record_0_)0;
}

[numthreads(4, 1, 1)]
void sizeof_comma(uint3 threadIdx : SV_GroupThreadID)
{
    int counter = (int)0;
    int matrix_[2][3] = (int[2][3])0;
    uint local = (uint)0;
    uint local_1 = (uint)0;
    Record_cuda_record_0_ record = (Record_cuda_record_0_)0;
    uint Scalar = (uint)0;
    uint Boolean = (uint)0;
    uint Array = (uint)0;
    uint Row = (uint)0;
    uint Element = (uint)0;
    uint Member = (uint)0;
    uint Pointer = (uint)0;
    uint Null = (uint)0;
    uint Middle = (uint)0;
    uint Outer = (uint)0;
    uint Nested = (uint)0;
    uint NoRead = (uint)0;
    uint InvalidMath = (uint)0;
    uint NullArm = (uint)0;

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
    record = ZeroValueRecord_cuda_record_0_();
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
    output.Store(base*4, asuint(_e59));
    uint _e62 = Boolean;
    output.Store(uint((base + 1u))*4, asuint(_e62));
    uint _e67 = Array;
    output.Store(uint((base + 2u))*4, asuint(_e67));
    uint _e72 = Row;
    output.Store(uint((base + 3u))*4, asuint(_e72));
    uint _e77 = Element;
    output.Store(uint((base + 4u))*4, asuint(_e77));
    uint _e82 = Member;
    output.Store(uint((base + 5u))*4, asuint(_e82));
    uint _e87 = Pointer;
    output.Store(uint((base + 6u))*4, asuint(_e87));
    uint _e92 = Null;
    output.Store(uint((base + 7u))*4, asuint(_e92));
    uint _e97 = Middle;
    output.Store(uint((base + 8u))*4, asuint(_e97));
    uint _e102 = Outer;
    output.Store(uint((base + 9u))*4, asuint(_e102));
    uint _e107 = Nested;
    output.Store(uint((base + 10u))*4, asuint(_e107));
    uint _e112 = NoRead;
    output.Store(uint((base + 11u))*4, asuint(_e112));
    uint _e117 = InvalidMath;
    output.Store(uint((base + 12u))*4, asuint(_e117));
    uint _e122 = NullArm;
    output.Store(uint((base + 13u))*4, asuint(_e122));
    int _e127 = counter;
    output.Store(uint((base + 14u))*4, asuint(uint(_e127)));
    int _e134 = asint(input.Load(lane*4));
    output.Store(uint((base + 15u))*4, asuint(uint(_e134)));
}
