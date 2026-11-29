struct int3_ {
    int x;
    int y;
    int z;
};

struct type_3 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

struct uint3_ {
    uint x;
    uint y;
    uint z;
};

struct float3_ {
    float x;
    float y;
    float z;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_3 count; }

int ZeroValueint() {
    return (int)0;
}

float3_ ZeroValuefloat3_() {
    return (float3_)0;
}

float ZeroValuefloat() {
    return (float)0;
}

int naga_f2i32(float value) {
    return int(clamp(value, -2147483600.0, 2147483500.0));
}

int3_ Constructint3_(int arg0, int arg1, int arg2) {
    int3_ ret = (int3_)0;
    ret.x = arg0;
    ret.y = arg1;
    ret.z = arg2;
    return ret;
}

[numthreads(4, 1, 1)]
void braced_vector3_assignment(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    int3_ value = (int3_)0;
    int3_ local = (int3_)0;
    int3_ local_1 = (int3_)0;
    uint local_2 = (uint)0;
    uint cursor = (uint)0;
    uint local_3 = (uint)0;
    int3_ local_4 = (int3_)0;
    uint3_ words = (uint3_)0;
    uint3_ local_5 = (uint3_)0;
    float3_ floats = (float3_)0;
    float3_ local_6 = (float3_)0;
    float3_ empty = (float3_)0;
    float3_ local_7 = (float3_)0;
    uint local_8 = (uint)0;
    int3_ local_9 = (int3_)0;
    int3_ local_10 = (int3_)0;
    int3_ local_11 = (int3_)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    int3_ _e13 = Constructint3_(asint(input.Load(lane*12+0)), asint(input.Load(lane*12+4)), asint(input.Load(lane*12+8)));
    local_11 = _e13;
    int3_ _e15 = local_11;
    local_10 = _e15;
    int3_ _e17 = local_10;
    value = _e17;
    int _e20 = value.z;
    local.x = _e20;
    int _e24 = value.x;
    local.y = _e24;
    int _e27 = value.y;
    local.z = _e27;
    int3_ _e29 = local;
    value = _e29;
    uint base = (1u + (lane * 6u));
    int3_ _e34 = value;
    {
        int3_ _value2 = _e34;
        output.Store(base*12+0, asuint(_value2.x));
        output.Store(base*12+4, asuint(_value2.y));
        output.Store(base*12+8, asuint(_value2.z));
    }
    int seed = asint(input.Load(0+lane*12));
    local_1.x = asint(asuint(seed) + asuint(int(30)));
    local_1.y = ZeroValueint();
    local_1.z = ZeroValueint();
    int3_ _e48 = local_1;
    value = _e48;
    int3_ _e49 = value;
    local_2 = uint((base + 1u));
    uint _e54 = local_2;
    {
        int3_ _value2 = _e49;
        output.Store(_e54*12+0, asuint(_value2.x));
        output.Store(_e54*12+4, asuint(_value2.y));
        output.Store(_e54*12+8, asuint(_value2.z));
    }
    cursor = 0u;
    uint _e58 = cursor;
    cursor = (_e58 + uint(int(1)));
    uint _e62 = cursor;
    local_4.x = int(_e62);
    uint _e66 = cursor;
    cursor = (_e66 + uint(int(1)));
    uint _e70 = cursor;
    local_4.y = int(_e70);
    uint _e73 = cursor;
    cursor = (_e73 + uint(int(1)));
    uint _e77 = cursor;
    local_4.z = int(_e77);
    int3_ _e80 = local_4;
    uint _e81 = cursor;
    cursor = (_e81 + uint(int(1)));
    local_3 = uint((base + _e81));
    uint _e88 = local_3;
    {
        int3_ _value2 = _e80;
        output.Store(_e88*12+0, asuint(_value2.x));
        output.Store(_e88*12+4, asuint(_value2.y));
        output.Store(_e88*12+8, asuint(_value2.z));
    }
    words.x = 9u;
    words.y = 8u;
    words.z = 7u;
    local_5.x = uint(seed);
    local_5.y = (uint(seed) + 1u);
    local_5.z = (uint(seed) + 2u);
    uint3_ _e108 = local_5;
    words = _e108;
    floats.x = 9.0;
    floats.y = 8.0;
    floats.z = 7.0;
    local_6 = ZeroValuefloat3_();
    float3_ _e118 = local_6;
    floats = _e118;
    float3_ _e119 = floats;
    empty = _e119;
    local_7.x = 1.0;
    local_7.y = 2.0;
    local_7.z = ZeroValuefloat();
    float3_ _e128 = local_7;
    floats = _e128;
    uint _e129 = cursor;
    local_9.x = int(_e129);
    uint _e134 = words.z;
    local_9.y = int(_e134);
    float _e139 = floats.z;
    float _e140 = empty.x;
    float _e143 = empty.y;
    float _e146 = empty.z;
    local_9.z = naga_f2i32((((_e139 + _e140) + _e143) + _e146));
    int3_ _e150 = local_9;
    local_8 = uint((base + 4u));
    uint _e155 = local_8;
    {
        int3_ _value2 = _e150;
        output.Store(_e155*12+0, asuint(_value2.x));
        output.Store(_e155*12+4, asuint(_value2.y));
        output.Store(_e155*12+8, asuint(_value2.z));
    }
}
