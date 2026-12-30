struct type_3 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

RWByteAddressBuffer out_ : register(u0);
ByteAddressBuffer input : register(t1);
cbuffer n : register(b2) { type_3 n; }

[numthreads(64, 1, 1)]
void float_separators(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint base = (uint)0;

    uint n_1 = n.value;
    uint i = ((blockIdx.x * 64u) + threadIdx.x);
    if ((i < n_1)) {
        base = (i * 12u);
        uint _e14 = base;
        out_.Store(_e14*4, asuint(1024.5));
        uint _e18 = base;
        out_.Store(uint((_e18 + 1u))*4, asuint(0.125));
        uint _e24 = base;
        out_.Store(uint((_e24 + 2u))*4, asuint(12.0));
        uint _e30 = base;
        out_.Store(uint((_e30 + 3u))*4, asuint(25.0));
        uint _e36 = base;
        out_.Store(uint((_e36 + 4u))*4, asuint(0.5));
        uint _e42 = base;
        out_.Store(uint((_e42 + 5u))*4, asuint(6.25));
        uint _e50 = base;
        out_.Store(uint((_e50 + 6u))*4, asuint(-(1024.5)));
        uint _e55 = base;
        out_.Store(uint((_e55 + 7u))*4, asuint(0.125));
        uint _e61 = base;
        out_.Store(uint((_e61 + 8u))*4, asuint(3.1415927));
        uint _e67 = base;
        out_.Store(uint((_e67 + 9u))*4, asuint(1.0));
        uint _e73 = base;
        out_.Store(uint((_e73 + 10u))*4, asuint(1.0000002));
        float _e81 = asfloat(input.Load(i*4));
        uint _e86 = base;
        out_.Store(uint((_e86 + 11u))*4, asuint(((_e81 * 0.25) + 10.0)));
    }
}
