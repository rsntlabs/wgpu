struct type_2 {
    int value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

RWByteAddressBuffer out_ : register(u0);
cbuffer value_1 : register(b1) { type_2 value_1; }

[numthreads(1, 1, 1)]
void updates(uint3 threadIdx : SV_GroupThreadID)
{
    int value = (int)0;

    int _e3 = value_1.value;
    value = _e3;
    int previous = value;
    value = asint(asuint(previous) + asuint(int(1)));
    uint _e9 = uint(threadIdx.x);
    int _e12 = asint(out_.Load(_e9*4));
    out_.Store(_e9*4, asuint(asint(asuint(_e12) + asuint(previous))));
    int _e15 = value;
    value = asint(asuint(_e15) + asuint(int(1)));
    int _e18 = value;
    out_.Store(uint(threadIdx.x)*4, asuint(_e18));
}
