struct type_4 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_4 count; }

int maximum(int a, int b, int c)
{
    return max(max(max(a, b), c), int(0));
}

int minimum(int a_1, int b_1, int c_1)
{
    return max(min(min(a_1, b_1), c_1), int(0));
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
    int a_2 = asint(input.Load(uint((index * 3u))*4));
    int b_2 = asint(input.Load(uint(((index * 3u) + 1u))*4));
    int c_2 = asint(input.Load(uint(((index * 3u) + 2u))*4));
    output.Store(base*4, asuint(uint(max(max(max(a_2, b_2), c_2), int(0)))));
    output.Store(uint((base + 1u))*4, asuint(uint(max(min(min(a_2, b_2), c_2), int(0)))));
    const int _e51 = maximum(a_2, b_2, c_2);
    output.Store(uint((base + 2u))*4, asuint(uint(_e51)));
    const int _e57 = minimum(a_2, b_2, c_2);
    output.Store(uint((base + 3u))*4, asuint(uint(_e57)));
    counter = 0u;
    uint _e65 = counter;
    counter = (_e65 + uint(int(1)));
    uint _e74 = counter;
    counter = (_e74 + uint(int(1)));
    uint _e83 = counter;
    counter = (_e83 + uint(int(1)));
    output.Store(uint((base + 4u))*4, asuint(uint(max(max(max(asint(asuint(asint(asuint(int(_e65)) * asuint(int(3)))) + asuint(int(1))), asint(asuint(int(10)) - asuint(asint(asuint(int(_e74)) * asuint(int(2)))))), asint(asuint(asint(asuint(int(_e83)) * asuint(int(5)))) + asuint(int(2)))), int(0)))));
    uint _e101 = counter;
    output.Store(uint((base + 6u))*4, asuint(_e101));
    counter = 0u;
    uint _e107 = counter;
    counter = (_e107 + uint(int(1)));
    uint _e116 = counter;
    counter = (_e116 + uint(int(1)));
    uint _e125 = counter;
    counter = (_e125 + uint(int(1)));
    output.Store(uint((base + 5u))*4, asuint(uint(max(min(min(asint(asuint(asint(asuint(int(_e107)) * asuint(int(3)))) + asuint(int(1))), asint(asuint(int(10)) - asuint(asint(asuint(int(_e116)) * asuint(int(2)))))), asint(asuint(asint(asuint(int(_e125)) * asuint(int(5)))) + asuint(int(2)))), int(0)))));
    uint _e143 = counter;
    output.Store(uint((base + 7u))*4, asuint(_e143));
    cursor = (index * 3u);
    uint _e151 = cursor;
    cursor = (_e151 + uint(int(1)));
    int _e156 = asint(input.Load(_e151*4));
    uint _e157 = cursor;
    cursor = (_e157 + uint(int(1)));
    int _e162 = asint(input.Load(_e157*4));
    uint _e163 = cursor;
    cursor = (_e163 + uint(int(1)));
    int _e168 = asint(input.Load(_e163*4));
    output.Store(uint((base + 8u))*4, asuint(uint(max(max(max(_e156, _e162), _e168), int(0)))));
    cursor = (index * 3u);
    uint _e180 = cursor;
    cursor = (_e180 + uint(int(1)));
    int _e185 = asint(input.Load(_e180*4));
    uint _e186 = cursor;
    cursor = (_e186 + uint(int(1)));
    int _e191 = asint(input.Load(_e186*4));
    uint _e192 = cursor;
    cursor = (_e192 + uint(int(1)));
    int _e197 = asint(input.Load(_e192*4));
    output.Store(uint((base + 9u))*4, asuint(uint(max(min(min(_e185, _e191), _e197), int(0)))));
    uint _e207 = cursor;
    output.Store(uint((base + 10u))*4, asuint(_e207));
    bool _e221 = (max(min(min(naga_neg(int(1)), int(3)), int(7)), int(0)) == int(0));
    local = _e221;
    if (_e221) {
        local = (max(max(max(naga_neg(int(1)), int(3)), int(7)), int(0)) == int(7));
    }
    bool _e233 = local;
    output.Store(uint((base + 11u))*4, asuint(uint(_e233)));
}
