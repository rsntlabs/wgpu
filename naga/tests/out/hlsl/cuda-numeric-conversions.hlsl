struct type_3 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer n : register(b2) { type_3 n; }

[numthreads(1, 1, 1)]
void convert(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    float offset = (float)0;

    uint n_1 = n.value;
    int i = int(((blockIdx.x * 1u) + threadIdx.x));
    if ((uint(i) < n_1)) {
        offset = float(i);
        float _e18 = asfloat(input.Load(uint(i)*4));
        float _e19 = offset;
        output.Store(uint(i)*4, asuint((_e18 + _e19)));
    }
}
