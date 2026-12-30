struct type_3 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

RWByteAddressBuffer output : register(u0);
ByteAddressBuffer input : register(t1);
cbuffer count : register(b2) { type_3 count; }
RWByteAddressBuffer output_1 : register(u0);
ByteAddressBuffer input_1 : register(t1);
cbuffer count_1 : register(b2) { type_3 count_1; }

uint copied_unsigned(uint value)
{
    return value;
}

float copied_float(float value_1)
{
    return value_1;
}

[numthreads(4, 1, 1)]
void copy_typed_unsigned(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint count_2 = count.value;
    uint index = ((blockIdx.x * 4u) + threadIdx.x);
    if ((index < count_2)) {
        uint _e13 = asuint(input.Load(index*4));
        const uint _e14 = copied_unsigned(_e13);
        output.Store(index*4, asuint(_e14));
    }
}

[numthreads(4, 1, 1)]
void copy_typed_float(uint3 blockIdx_1 : SV_GroupID, uint3 threadIdx_1 : SV_GroupThreadID)
{
    uint count_3 = count_1.value;
    uint index_1 = ((blockIdx_1.x * 4u) + threadIdx_1.x);
    if ((index_1 < count_3)) {
        float _e13 = asfloat(input_1.Load(index_1*4));
        const float _e14 = copied_float(_e13);
        output_1.Store(index_1*4, asuint(_e14));
    }
}
