struct type_3 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_3 count; }

uint limit_kind(int value)
{
    return 1u;
}

uint limit_kind_1(uint value_1)
{
    return 2u;
}

int naga_neg(int val) {
    return asint(-asuint(val));
}

[numthreads(4, 1, 1)]
void limits_header_runtime(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint bits = asuint(input.Load(lane*4));
    uint base = (4u + (lane * 12u));
    output.Store(base*4, asuint(((bits & uint(int(2147483647))) | (bits & uint(asint(asuint(naga_neg(int(2147483647))) - asuint(int(1))))))));
    output.Store(uint((base + 1u))*4, asuint((bits ^ 4294967295u)));
    const uint _e40 = limit_kind(asint(asuint(naga_neg(int(32767))) - asuint(int(1))));
    output.Store(uint((base + 2u))*4, asuint(_e40));
    const uint _e46 = limit_kind(int(32767));
    output.Store(uint((base + 3u))*4, asuint(_e46));
    const uint _e52 = limit_kind(int(65535));
    output.Store(uint((base + 4u))*4, asuint(_e52));
    const uint _e58 = limit_kind_1(4294967295u);
    output.Store(uint((base + 5u))*4, asuint(_e58));
    output.Store(uint((base + 6u))*4, asuint(uint(int(65535))));
    output.Store(uint((base + 7u))*4, asuint(uint(asint(asuint(naga_neg(int(32767))) - asuint(int(1))))));
}
