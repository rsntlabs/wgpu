struct type_3 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_3 count; }

uint signed_kind(int value_1)
{
    return 1u;
}

int canonical_add(int value_2)
{
    return asint(asuint(value_2) + asuint(int(3)));
}

int alternate_add(int value_3)
{
    return asint(asuint(value_3) + asuint(int(3)));
}

int signed_copy_int(int value_4)
{
    return value_4;
}

int ZeroValueint() {
    return (int)0;
}

int naga_f2i32(float value) {
    return int(clamp(value, -2147483600.0, 2147483500.0));
}

[numthreads(4, 1, 1)]
void gnu_signed_runtime(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint counter = (uint)0;
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    int local_4 = (int)0;
    uint local_5 = (uint)0;
    int value = (int)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    int seed = asint(input.Load(lane*4));
    const int _e14 = signed_copy_int(seed);
    counter = 0u;
    uint base = (4u + (lane * 8u));
    const int _e21 = alternate_add(seed);
    output.Store(base*4, asuint(_e21));
    const int _e24 = canonical_add(seed);
    local = uint((base + 1u));
    uint _e29 = local;
    output.Store(_e29*4, asuint(_e24));
    const uint _e31 = signed_kind(_e14);
    local_1 = uint((base + 2u));
    uint _e37 = local_1;
    output.Store(_e37*4, asuint(int(_e31)));
    local_2 = uint((base + 3u));
    uint _e46 = local_2;
    output.Store(_e46*4, asuint(naga_f2i32(-(3.75))));
    value = ZeroValueint();
    value = seed;
    uint _e51 = counter;
    counter = (_e51 + uint(int(1)));
    uint _e55 = counter;
    int _e57 = value;
    local_4 = asint(asuint(_e57) + asuint(int(_e55)));
    int _e60 = local_4;
    local_3 = uint((base + 4u));
    uint _e65 = local_3;
    output.Store(_e65*4, asuint(_e60));
    uint _e67 = counter;
    local_5 = uint((base + 5u));
    uint _e73 = local_5;
    output.Store(_e73*4, asuint(int(_e67)));
}
