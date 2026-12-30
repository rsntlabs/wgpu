struct type_4 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_4 count; }

int maximum(int a, int b)
{
    return max(max(a, b), int(0));
}

int minimum(int a_1, int b_1)
{
    return max(min(a_1, b_1), int(0));
}

int naga_neg(int val) {
    return asint(-asuint(val));
}

[numthreads(4, 1, 1)]
void select_relu(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    uint counter = (uint)0;
    uint cursor = (uint)0;
    bool local = (bool)0;

    uint count_1 = count.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 12u));
    int a_2 = asint(input.Load(uint((index * 2u))*4));
    int b_2 = asint(input.Load(uint(((index * 2u) + 1u))*4));
    output.Store(base*4, asuint(uint(max(max(a_2, b_2), int(0)))));
    output.Store(uint((base + 1u))*4, asuint(uint(max(min(a_2, b_2), int(0)))));
    const int _e42 = maximum(a_2, b_2);
    output.Store(uint((base + 2u))*4, asuint(uint(_e42)));
    const int _e48 = minimum(a_2, b_2);
    output.Store(uint((base + 3u))*4, asuint(uint(_e48)));
    counter = 0u;
    uint _e56 = counter;
    counter = (_e56 + uint(int(1)));
    uint _e65 = counter;
    counter = (_e65 + uint(int(1)));
    output.Store(uint((base + 4u))*4, asuint(uint(max(max(asint(asuint(asint(asuint(int(_e56)) * asuint(int(3)))) + asuint(int(1))), asint(asuint(int(10)) - asuint(asint(asuint(int(_e65)) * asuint(int(2)))))), int(0)))));
    uint _e82 = counter;
    output.Store(uint((base + 6u))*4, asuint(_e82));
    counter = 0u;
    uint _e88 = counter;
    counter = (_e88 + uint(int(1)));
    uint _e97 = counter;
    counter = (_e97 + uint(int(1)));
    output.Store(uint((base + 5u))*4, asuint(uint(max(min(asint(asuint(asint(asuint(int(_e88)) * asuint(int(3)))) + asuint(int(1))), asint(asuint(int(10)) - asuint(asint(asuint(int(_e97)) * asuint(int(2)))))), int(0)))));
    uint _e114 = counter;
    output.Store(uint((base + 7u))*4, asuint(_e114));
    cursor = (index * 2u);
    uint _e122 = cursor;
    cursor = (_e122 + uint(int(1)));
    int _e127 = asint(input.Load(_e122*4));
    uint _e128 = cursor;
    cursor = (_e128 + uint(int(1)));
    int _e133 = asint(input.Load(_e128*4));
    output.Store(uint((base + 8u))*4, asuint(uint(max(max(_e127, _e133), int(0)))));
    cursor = (index * 2u);
    uint _e144 = cursor;
    cursor = (_e144 + uint(int(1)));
    int _e149 = asint(input.Load(_e144*4));
    uint _e150 = cursor;
    cursor = (_e150 + uint(int(1)));
    int _e155 = asint(input.Load(_e150*4));
    output.Store(uint((base + 9u))*4, asuint(uint(max(min(_e149, _e155), int(0)))));
    uint _e164 = cursor;
    output.Store(uint((base + 10u))*4, asuint(_e164));
    bool _e176 = (max(min(naga_neg(int(1)), int(7)), int(0)) == int(0));
    local = _e176;
    if (_e176) {
        local = (max(max(naga_neg(int(1)), int(7)), int(0)) == int(7));
    }
    bool _e186 = local;
    output.Store(uint((base + 11u))*4, asuint(uint(_e186)));
}
