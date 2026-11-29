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
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint local_2 = (uint)0;
    uint order = (uint)0;
    uint counter = (uint)0;
    uint left_hits = (uint)0;
    uint right_hits = (uint)0;
    bool flag = (bool)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    uint local_5 = (uint)0;
    uint local_6 = (uint)0;
    uint local_7 = (uint)0;
    uint local_8 = (uint)0;
    uint local_9 = (uint)0;
    uint local_10 = (uint)0;
    uint local_11 = (uint)0;
    uint local_12 = (uint)0;
    uint local_13 = (uint)0;
    uint local_14 = (uint)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (4u + (lane * 20u));
    output.Store(base*4, asuint(uint(true)));
    local = uint((base + 1u));
    uint _e25 = local;
    output.Store(_e25*4, asuint(uint(true)));
    local_1 = uint((base + 2u));
    uint _e33 = local_1;
    output.Store(_e33*4, asuint(uint(true)));
    local_2 = uint((base + 3u));
    uint _e41 = local_2;
    output.Store(_e41*4, asuint(uint(true)));
    order = 0u;
    counter = 0u;
    left_hits = 0u;
    right_hits = 0u;
    uint _e53 = asuint(input.Load(lane*4));
    flag = ((_e53 & 1u) != 0u);
    uint _e59 = order;
    order = ((_e59 * 10u) + 2u);
    bool _e64 = flag;
    flag = !(_e64);
    uint _e66 = counter;
    counter = (_e66 + uint(int(1)));
    uint _e70 = order;
    order = ((_e70 * 10u) + 1u);
    bool _e75 = flag;
    if (_e75) {
        uint _e76 = left_hits;
        left_hits = (_e76 + uint(int(1)));
    } else {
        uint _e80 = right_hits;
        right_hits = (_e80 + uint(int(1)));
    }
    uint _e84 = order;
    local_3 = uint((base + 4u));
    uint _e89 = local_3;
    output.Store(_e89*4, asuint(_e84));
    uint _e91 = counter;
    local_4 = uint((base + 5u));
    uint _e96 = local_4;
    output.Store(_e96*4, asuint(_e91));
    uint _e98 = left_hits;
    local_5 = uint((base + 6u));
    uint _e103 = local_5;
    output.Store(_e103*4, asuint(_e98));
    uint _e105 = right_hits;
    local_6 = uint((base + 7u));
    uint _e110 = local_6;
    output.Store(_e110*4, asuint(_e105));
    bool _e112 = flag;
    local_7 = uint((base + 8u));
    uint _e118 = local_7;
    output.Store(_e118*4, asuint(uint(_e112)));
    bool _e120 = flag;
    if (_e120) {
    }
    local_8 = uint((base + 9u));
    uint _e127 = local_8;
    output.Store(_e127*4, asuint(uint(true)));
    local_14 = ZeroValueuint();
    uint _e131 = counter;
    local_14 = _e131;
    uint _e133 = local_14;
    counter = (_e133 + uint(int(1)));
    uint _e137 = counter;
    local_9 = uint((base + 10u));
    uint _e142 = local_9;
    output.Store(_e142*4, asuint(_e137));
    local_10 = uint((base + 11u));
    uint _e150 = local_10;
    output.Store(_e150*4, asuint(uint(true)));
    null_assign_copy_decltype_u0028_nullptr_u0029_();
    local_11 = uint((base + 12u));
    uint _e158 = local_11;
    output.Store(_e158*4, asuint(uint(true)));
    uint _e160 = counter;
    counter = (_e160 + uint(int(1)));
    uint _e164 = counter;
    local_12 = uint((base + 13u));
    uint _e169 = local_12;
    output.Store(_e169*4, asuint(_e164));
    local_13 = uint((base + 14u));
    uint _e177 = local_13;
    output.Store(_e177*4, asuint(uint(true)));
}
