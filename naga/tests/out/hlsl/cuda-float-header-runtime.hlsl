struct type_4 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_4 count; }

uint float_limit_kind(int value)
{
    return 1u;
}

uint float_limit_kind_1(float value_1)
{
    return 2u;
}

int naga_neg(int val) {
    return asint(-asuint(val));
}

[numthreads(4, 1, 1)]
void float_header_runtime(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    uint local_5 = (uint)0;
    uint local_6 = (uint)0;
    uint local_7 = (uint)0;
    uint local_8 = (uint)0;
    uint local_9 = (uint)0;
    uint local_10 = (uint)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (4u + (lane * 16u));
    output.Store(base*4, asuint(asuint(3.4028235e38)));
    local = uint((base + 1u));
    uint _e25 = local;
    output.Store(_e25*4, asuint(asuint(1.1754944e-38)));
    local_1 = uint((base + 2u));
    uint _e33 = local_1;
    output.Store(_e33*4, asuint(asuint(1.1920929e-7)));
    local_2 = uint((base + 3u));
    uint _e41 = local_2;
    output.Store(_e41*4, asuint(uint(int(2))));
    local_3 = uint((base + 4u));
    uint _e49 = local_3;
    output.Store(_e49*4, asuint(uint(int(24))));
    local_4 = uint((base + 5u));
    uint _e57 = local_4;
    output.Store(_e57*4, asuint(uint(int(6))));
    local_5 = uint((base + 6u));
    uint _e65 = local_5;
    output.Store(_e65*4, asuint(uint(int(9))));
    local_6 = uint((base + 7u));
    uint _e74 = local_6;
    output.Store(_e74*4, asuint(uint(naga_neg(int(125)))));
    local_7 = uint((base + 8u));
    uint _e82 = local_7;
    output.Store(_e82*4, asuint(uint(int(128))));
    const uint _e86 = float_limit_kind(naga_neg(int(125)));
    local_8 = uint((base + 9u));
    uint _e91 = local_8;
    output.Store(_e91*4, asuint(_e86));
    const uint _e94 = float_limit_kind_1(1e-45);
    local_9 = uint((base + 10u));
    uint _e99 = local_9;
    output.Store(_e99*4, asuint(_e94));
    uint _e103 = asuint(input.Load(lane*4));
    local_10 = uint((base + 11u));
    uint _e112 = local_10;
    output.Store(_e112*4, asuint(uint((asfloat(_e103) >= 1.1754944e-38))));
}
