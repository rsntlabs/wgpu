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
    uint cursor = (uint)0;
    int3_ local_2 = (int3_)0;
    uint3_ words = (uint3_)0;
    uint3_ local_3 = (uint3_)0;
    float3_ floats = (float3_)0;
    float3_ local_4 = (float3_)0;
    float3_ empty = (float3_)0;
    float3_ local_5 = (float3_)0;
    int3_ local_6 = (int3_)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    int3_ _e13 = Constructint3_(asint(input.Load(lane*12+0)), asint(input.Load(lane*12+4)), asint(input.Load(lane*12+8)));
    value = _e13;
    int _e16 = value.z;
    local.x = _e16;
    int _e20 = value.x;
    local.y = _e20;
    int _e23 = value.y;
    local.z = _e23;
    int3_ _e25 = local;
    value = _e25;
    uint base = (1u + (lane * 6u));
    int3_ _e30 = value;
    {
        int3_ _value2 = _e30;
        output.Store(base*12+0, asuint(_value2.x));
        output.Store(base*12+4, asuint(_value2.y));
        output.Store(base*12+8, asuint(_value2.z));
    }
    int seed = asint(input.Load(0+lane*12));
    local_1.x = asint(asuint(seed) + asuint(int(30)));
    local_1.y = ZeroValueint();
    local_1.z = ZeroValueint();
    int3_ _e44 = local_1;
    value = _e44;
    int3_ _e45 = value;
    {
        int3_ _value2 = _e45;
        output.Store(uint((base + 1u))*12+0, asuint(_value2.x));
        output.Store(uint((base + 1u))*12+4, asuint(_value2.y));
        output.Store(uint((base + 1u))*12+8, asuint(_value2.z));
    }
    cursor = 0u;
    uint _e52 = cursor;
    cursor = (_e52 + uint(int(1)));
    uint _e56 = cursor;
    local_2.x = int(_e56);
    uint _e60 = cursor;
    cursor = (_e60 + uint(int(1)));
    uint _e64 = cursor;
    local_2.y = int(_e64);
    uint _e67 = cursor;
    cursor = (_e67 + uint(int(1)));
    uint _e71 = cursor;
    local_2.z = int(_e71);
    int3_ _e74 = local_2;
    uint _e75 = cursor;
    cursor = (_e75 + uint(int(1)));
    {
        int3_ _value2 = _e74;
        output.Store(uint((base + _e75))*12+0, asuint(_value2.x));
        output.Store(uint((base + _e75))*12+4, asuint(_value2.y));
        output.Store(uint((base + _e75))*12+8, asuint(_value2.z));
    }
    words.x = 9u;
    words.y = 8u;
    words.z = 7u;
    local_3.x = uint(seed);
    local_3.y = (uint(seed) + 1u);
    local_3.z = (uint(seed) + 2u);
    uint3_ _e100 = local_3;
    words = _e100;
    floats.x = 9.0;
    floats.y = 8.0;
    floats.z = 7.0;
    local_4 = ZeroValuefloat3_();
    float3_ _e110 = local_4;
    floats = _e110;
    float3_ _e111 = floats;
    empty = _e111;
    local_5.x = 1.0;
    local_5.y = 2.0;
    local_5.z = ZeroValuefloat();
    float3_ _e120 = local_5;
    floats = _e120;
    uint _e121 = cursor;
    local_6.x = int(_e121);
    uint _e126 = words.z;
    local_6.y = int(_e126);
    float _e131 = floats.z;
    float _e132 = empty.x;
    float _e135 = empty.y;
    float _e138 = empty.z;
    local_6.z = naga_f2i32((((_e131 + _e132) + _e135) + _e138));
    int3_ _e142 = local_6;
    {
        int3_ _value2 = _e142;
        output.Store(uint((base + 4u))*12+0, asuint(_value2.x));
        output.Store(uint((base + 4u))*12+4, asuint(_value2.y));
        output.Store(uint((base + 4u))*12+8, asuint(_value2.z));
    }
}
