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
    uint local = (uint)0;
    int value = (int)0;
    uint local_1 = (uint)0;
    uint local_2 = (uint)0;
    uint word = (uint)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    float real = (float)0;
    uint local_5 = (uint)0;
    uint local_6 = (uint)0;
    int values[4] = (int[4])0;
    uint cursor = (uint)0;
    uint local_7 = (uint)0;
    uint local_8 = (uint)0;
    uint local_9 = (uint)0;
    uint local_10 = (uint)0;
    uint local_11 = (uint)0;
    int left = (int)0;
    int right = (int)0;
    uint local_12 = (uint)0;
    uint local_13 = (uint)0;
    uint local_14 = (uint)0;
    uint local_15 = (uint)0;
    uint local_16 = (uint)0;
    uint counter = (uint)0;
    int local_17 = (int)0;
    uint local_18 = (uint)0;
    uint local_19 = (uint)0;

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
    local = uint((base + 1u));
    uint _e34 = local;
    output.Store(_e34*4, asuint(uint(_e28)));
    value = int(9);
    value = int(0);
    int _e39 = value;
    local_1 = uint((base + 2u));
    uint _e45 = local_1;
    output.Store(_e45*4, asuint(uint(_e39)));
    int _e47 = value;
    value = asint(asuint(_e47) + asuint(int(7)));
    int _e50 = value;
    local_2 = uint((base + 3u));
    uint _e56 = local_2;
    output.Store(_e56*4, asuint(uint(_e50)));
    word = 99u;
    word = 0u;
    uint _e61 = word;
    local_3 = uint((base + 4u));
    uint _e66 = local_3;
    output.Store(_e66*4, asuint(_e61));
    word = (seed + 3u);
    uint _e70 = word;
    local_4 = uint((base + 5u));
    uint _e75 = local_4;
    output.Store(_e75*4, asuint(_e70));
    real = 9.0;
    real = 0.0;
    float _e80 = real;
    local_5 = uint((base + 6u));
    uint _e86 = local_5;
    output.Store(_e86*4, asuint(naga_f2u32(_e80)));
    real = float(int(3));
    float _e90 = real;
    local_6 = uint((base + 7u));
    uint _e96 = local_6;
    output.Store(_e96*4, asuint(naga_f2u32(_e90)));
    values[0] = int(91);
    values[1] = int(92);
    values[2] = int(93);
    values[3] = int(94);
    cursor = 0u;
    uint _e109 = cursor;
    cursor = (_e109 + uint(int(1)));
    uint _e113 = cursor;
    uint _e115 = cursor;
    cursor = (_e115 + uint(int(1)));
    values[min(uint(_e115), 3u)] = int(_e113);
    uint _e120 = cursor;
    local_7 = uint((base + 8u));
    uint _e125 = local_7;
    output.Store(_e125*4, asuint(_e120));
    int _e129 = values[int(0)];
    local_8 = uint((base + 9u));
    uint _e135 = local_8;
    output.Store(_e135*4, asuint(uint(_e129)));
    int _e139 = values[int(1)];
    local_9 = uint((base + 10u));
    uint _e145 = local_9;
    output.Store(_e145*4, asuint(uint(_e139)));
    int _e149 = values[int(2)];
    local_10 = uint((base + 11u));
    uint _e155 = local_10;
    output.Store(_e155*4, asuint(uint(_e149)));
    int _e159 = values[int(3)];
    local_11 = uint((base + 12u));
    uint _e165 = local_11;
    output.Store(_e165*4, asuint(uint(_e159)));
    left = int(2);
    right = int(3);
    right = int(7);
    int _e172 = right;
    left = _e172;
    left = int(11);
    int _e174 = left;
    local_12 = uint((base + 13u));
    uint _e180 = local_12;
    output.Store(_e180*4, asuint(uint(_e174)));
    int _e182 = right;
    local_13 = uint((base + 14u));
    uint _e188 = local_13;
    output.Store(_e188*4, asuint(uint(_e182)));
    flag = ((seed & 1u) != 0u);
    bool _e194 = flag;
    if (_e194) {
        left = int(19);
    } else {
        right = int(19);
    }
    int _e197 = left;
    local_14 = uint((base + 15u));
    uint _e203 = local_14;
    output.Store(_e203*4, asuint(uint(_e197)));
    int _e205 = right;
    local_15 = uint((base + 16u));
    uint _e211 = local_15;
    output.Store(_e211*4, asuint(uint(_e205)));
    bool _e213 = flag;
    local_16 = uint((base + 17u));
    uint _e219 = local_16;
    output.Store(_e219*4, asuint(uint(_e213)));
    counter = 0u;
    uint _e223 = counter;
    counter = (_e223 + uint(int(1)));
    uint _e227 = counter;
    local_17 = int(_e227);
    int _e230 = local_17;
    value = _e230;
    int _e231 = value;
    local_18 = uint((base + 18u));
    uint _e237 = local_18;
    output.Store(_e237*4, asuint(uint(_e231)));
    uint _e239 = counter;
    local_19 = uint((base + 19u));
    uint _e244 = local_19;
    output.Store(_e244*4, asuint(_e239));
}
