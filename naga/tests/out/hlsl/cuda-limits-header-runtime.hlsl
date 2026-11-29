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
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    uint local_5 = (uint)0;
    uint local_6 = (uint)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint bits = asuint(input.Load(lane*4));
    uint base = (4u + (lane * 12u));
    output.Store(base*4, asuint(((bits & uint(int(2147483647))) | (bits & uint(asint(asuint(naga_neg(int(2147483647))) - asuint(int(1))))))));
    local = uint((base + 1u));
    uint _e36 = local;
    output.Store(_e36*4, asuint((bits ^ 4294967295u)));
    const uint _e42 = limit_kind(asint(asuint(naga_neg(int(32767))) - asuint(int(1))));
    local_1 = uint((base + 2u));
    uint _e47 = local_1;
    output.Store(_e47*4, asuint(_e42));
    const uint _e50 = limit_kind(int(32767));
    local_2 = uint((base + 3u));
    uint _e55 = local_2;
    output.Store(_e55*4, asuint(_e50));
    const uint _e58 = limit_kind(int(65535));
    local_3 = uint((base + 4u));
    uint _e63 = local_3;
    output.Store(_e63*4, asuint(_e58));
    const uint _e66 = limit_kind_1(4294967295u);
    local_4 = uint((base + 5u));
    uint _e71 = local_4;
    output.Store(_e71*4, asuint(_e66));
    local_5 = uint((base + 6u));
    uint _e79 = local_5;
    output.Store(_e79*4, asuint(uint(int(65535))));
    local_6 = uint((base + 7u));
    uint _e90 = local_6;
    output.Store(_e90*4, asuint(uint(asint(asuint(naga_neg(int(32767))) - asuint(int(1))))));
}
