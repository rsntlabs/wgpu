struct type_3 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_3 count; }

uint naga_f2u32(float value) {
    return uint(clamp(value, 0.0, 4294967000.0));
}

[numthreads(4, 1, 1)]
void scalar_braced_assignment(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    bool flag = (bool)0;
    int value = (int)0;
    uint word = (uint)0;
    float real = (float)0;
    int values[4] = (int[4])0;
    uint cursor = (uint)0;
    int left = (int)0;
    int right = (int)0;
    uint counter = (uint)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint seed = asuint(input.Load(lane*4));
    uint base = (4u + (lane * 24u));
    flag = true;
    flag = false;
    bool _e21 = flag;
    output.Store(base*4, asuint(uint(_e21)));
    flag = (int(1) != int(0));
    bool _e28 = flag;
    output.Store(uint((base + 1u))*4, asuint(uint(_e28)));
    value = int(9);
    value = int(0);
    int _e37 = value;
    output.Store(uint((base + 2u))*4, asuint(uint(_e37)));
    int _e43 = value;
    value = asint(asuint(_e43) + asuint(int(7)));
    int _e46 = value;
    output.Store(uint((base + 3u))*4, asuint(uint(_e46)));
    word = 99u;
    word = 0u;
    uint _e55 = word;
    output.Store(uint((base + 4u))*4, asuint(_e55));
    word = (seed + 3u);
    uint _e62 = word;
    output.Store(uint((base + 5u))*4, asuint(_e62));
    real = 9.0;
    real = 0.0;
    float _e70 = real;
    output.Store(uint((base + 6u))*4, asuint(naga_f2u32(_e70)));
    real = float(int(3));
    float _e78 = real;
    output.Store(uint((base + 7u))*4, asuint(naga_f2u32(_e78)));
    values[0] = int(91);
    values[1] = int(92);
    values[2] = int(93);
    values[3] = int(94);
    cursor = 0u;
    uint _e95 = cursor;
    cursor = (_e95 + uint(int(1)));
    uint _e99 = cursor;
    uint _e101 = cursor;
    cursor = (_e101 + uint(int(1)));
    values[min(uint(_e101), 3u)] = int(_e99);
    uint _e106 = cursor;
    output.Store(uint((base + 8u))*4, asuint(_e106));
    int _e113 = values[int(0)];
    output.Store(uint((base + 9u))*4, asuint(uint(_e113)));
    int _e121 = values[int(1)];
    output.Store(uint((base + 10u))*4, asuint(uint(_e121)));
    int _e129 = values[int(2)];
    output.Store(uint((base + 11u))*4, asuint(uint(_e129)));
    int _e137 = values[int(3)];
    output.Store(uint((base + 12u))*4, asuint(uint(_e137)));
    left = int(2);
    right = int(3);
    right = int(7);
    int _e148 = right;
    left = _e148;
    left = int(11);
    int _e150 = left;
    output.Store(uint((base + 13u))*4, asuint(uint(_e150)));
    int _e156 = right;
    output.Store(uint((base + 14u))*4, asuint(uint(_e156)));
    flag = ((seed & 1u) != 0u);
    bool _e166 = flag;
    if (_e166) {
        left = int(19);
    } else {
        right = int(19);
    }
    int _e169 = left;
    output.Store(uint((base + 15u))*4, asuint(uint(_e169)));
    int _e175 = right;
    output.Store(uint((base + 16u))*4, asuint(uint(_e175)));
    bool _e181 = flag;
    output.Store(uint((base + 17u))*4, asuint(uint(_e181)));
    counter = 0u;
    uint _e189 = counter;
    counter = (_e189 + uint(int(1)));
    uint _e193 = counter;
    value = int(_e193);
    int _e195 = value;
    output.Store(uint((base + 18u))*4, asuint(uint(_e195)));
    uint _e201 = counter;
    output.Store(uint((base + 19u))*4, asuint(_e201));
}
