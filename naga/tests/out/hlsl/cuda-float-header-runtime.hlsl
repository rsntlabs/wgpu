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
    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (4u + (lane * 16u));
    output.Store(base*4, asuint(asuint(3.4028235e38)));
    output.Store(uint((base + 1u))*4, asuint(asuint(1.1754944e-38)));
    output.Store(uint((base + 2u))*4, asuint(asuint(1.1920929e-7)));
    output.Store(uint((base + 3u))*4, asuint(uint(int(2))));
    output.Store(uint((base + 4u))*4, asuint(uint(int(24))));
    output.Store(uint((base + 5u))*4, asuint(uint(int(6))));
    output.Store(uint((base + 6u))*4, asuint(uint(int(9))));
    output.Store(uint((base + 7u))*4, asuint(uint(naga_neg(int(125)))));
    output.Store(uint((base + 8u))*4, asuint(uint(int(128))));
    const uint _e70 = float_limit_kind(naga_neg(int(125)));
    output.Store(uint((base + 9u))*4, asuint(_e70));
    const uint _e76 = float_limit_kind_1(1e-45);
    output.Store(uint((base + 10u))*4, asuint(_e76));
    uint _e83 = asuint(input.Load(lane*4));
    output.Store(uint((base + 11u))*4, asuint(uint((asfloat(_e83) >= 1.1754944e-38))));
}
