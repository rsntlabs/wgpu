struct type_5 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_5 count; }

float forward(float value)
{
    return value;
}

int ZeroValueint() {
    return (int)0;
}

int naga_f2i32(float value) {
    return int(clamp(value, -2147483600.0, 2147483500.0));
}

[numthreads(4, 1, 1)]
void convert_values(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    uint counter = (uint)0;
    int local = (int)0;
    int local_1 = (int)0;
    int extra = (int)0;

    uint count_1 = count.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 8u));
    uint _e17 = asuint(input.Load(index*4));
    float value_1 = asfloat(_e17);
    counter = 0u;
    output.Store(base*4, asuint(naga_f2i32(value_1)));
    const float _e24 = forward(value_1);
    output.Store(uint((base + 1u))*4, asuint(naga_f2i32(_e24)));
    uint _e30 = counter;
    counter = (_e30 + uint(int(1)));
    output.Store(uint((base + 2u))*4, asuint(naga_f2i32(value_1)));
    uint _e39 = counter;
    output.Store(uint((base + 3u))*4, asuint(int(_e39)));
    if (((index & 1u) != 0u)) {
        uint _e49 = counter;
        counter = (_e49 + uint(int(1)));
        local = naga_f2i32(value_1);
    } else {
        uint _e55 = counter;
        counter = (_e55 + uint(int(1)));
        local = naga_f2i32(value_1);
    }
    int _e62 = local;
    output.Store(uint((base + 4u))*4, asuint(_e62));
    uint _e67 = counter;
    output.Store(uint((base + 5u))*4, asuint(int(_e67)));
    output.Store(uint((base + 6u))*4, asuint(naga_f2i32(float(int(16777217)))));
    local_1 = int(7);
    extra = ZeroValueint();
    extra = int(3);
    int _e86 = local_1;
    int _e87 = extra;
    output.Store(uint((base + 7u))*4, asuint(asint(asuint(_e86) + asuint(_e87))));
}
