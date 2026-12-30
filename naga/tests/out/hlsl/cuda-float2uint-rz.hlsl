struct type_4 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_4 count; }

float forward(float value)
{
    return value;
}

int ZeroValueint() {
    return (int)0;
}

uint naga_f2u32(float value) {
    return uint(clamp(value, 0.0, 4294967000.0));
}

[numthreads(4, 1, 1)]
void convert_values(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    uint counter = (uint)0;
    uint local = (uint)0;
    int local_1 = (int)0;
    int extra = (int)0;

    uint count_1 = count.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 10u));
    uint _e17 = asuint(input.Load(index*4));
    float value_1 = asfloat(_e17);
    counter = 0u;
    output.Store(base*4, asuint(naga_f2u32(value_1)));
    const float _e24 = forward(value_1);
    output.Store(uint((base + 1u))*4, asuint(naga_f2u32(_e24)));
    uint _e30 = counter;
    counter = (_e30 + uint(int(1)));
    output.Store(uint((base + 2u))*4, asuint(naga_f2u32(value_1)));
    uint _e39 = counter;
    output.Store(uint((base + 3u))*4, asuint(_e39));
    if (((index & 1u) != 0u)) {
        uint _e48 = counter;
        counter = (_e48 + uint(int(1)));
        local = naga_f2u32(value_1);
    } else {
        uint _e54 = counter;
        counter = (_e54 + uint(int(1)));
        local = naga_f2u32(value_1);
    }
    uint _e61 = local;
    output.Store(uint((base + 4u))*4, asuint(_e61));
    uint _e66 = counter;
    output.Store(uint((base + 5u))*4, asuint(_e66));
    output.Store(uint((base + 6u))*4, asuint(naga_f2u32(float(16777217u))));
    output.Store(uint((base + 7u))*4, asuint(naga_f2u32(float(2147483649u))));
    output.Store(uint((base + 8u))*4, asuint(naga_f2u32(float(true))));
    local_1 = int(7);
    extra = ZeroValueint();
    extra = int(3);
    int _e98 = local_1;
    int _e99 = extra;
    output.Store(uint((base + 9u))*4, asuint(uint(asint(asuint(_e98) + asuint(_e99)))));
}
