struct type_2 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_2 count; }

void null_assign_copy_decltype_u0028_nullptr_u0029_()
{
    return;
}

uint ZeroValueuint() {
    return (uint)0;
}

[numthreads(4, 1, 1)]
void nullptr_braced_assignment(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint order = (uint)0;
    uint counter = (uint)0;
    uint left_hits = (uint)0;
    uint right_hits = (uint)0;
    bool flag = (bool)0;
    uint local = (uint)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (4u + (lane * 20u));
    output.Store(base*4, asuint(uint(true)));
    output.Store(uint((base + 1u))*4, asuint(uint(true)));
    output.Store(uint((base + 2u))*4, asuint(uint(true)));
    output.Store(uint((base + 3u))*4, asuint(uint(true)));
    order = 0u;
    counter = 0u;
    left_hits = 0u;
    right_hits = 0u;
    uint _e47 = asuint(input.Load(lane*4));
    flag = ((_e47 & 1u) != 0u);
    uint _e53 = order;
    order = ((_e53 * 10u) + 2u);
    bool _e58 = flag;
    flag = !(_e58);
    uint _e60 = counter;
    counter = (_e60 + uint(int(1)));
    uint _e64 = order;
    order = ((_e64 * 10u) + 1u);
    bool _e69 = flag;
    if (_e69) {
        uint _e70 = left_hits;
        left_hits = (_e70 + uint(int(1)));
    } else {
        uint _e74 = right_hits;
        right_hits = (_e74 + uint(int(1)));
    }
    uint _e78 = order;
    output.Store(uint((base + 4u))*4, asuint(_e78));
    uint _e83 = counter;
    output.Store(uint((base + 5u))*4, asuint(_e83));
    uint _e88 = left_hits;
    output.Store(uint((base + 6u))*4, asuint(_e88));
    uint _e93 = right_hits;
    output.Store(uint((base + 7u))*4, asuint(_e93));
    bool _e98 = flag;
    output.Store(uint((base + 8u))*4, asuint(uint(_e98)));
    bool _e104 = flag;
    if (_e104) {
    }
    output.Store(uint((base + 9u))*4, asuint(uint(true)));
    local = ZeroValueuint();
    uint _e113 = counter;
    local = _e113;
    uint _e115 = local;
    counter = (_e115 + uint(int(1)));
    uint _e119 = counter;
    output.Store(uint((base + 10u))*4, asuint(_e119));
    output.Store(uint((base + 11u))*4, asuint(uint(true)));
    null_assign_copy_decltype_u0028_nullptr_u0029_();
    output.Store(uint((base + 12u))*4, asuint(uint(true)));
    uint _e136 = counter;
    counter = (_e136 + uint(int(1)));
    uint _e140 = counter;
    output.Store(uint((base + 13u))*4, asuint(_e140));
    output.Store(uint((base + 14u))*4, asuint(uint(true)));
}
