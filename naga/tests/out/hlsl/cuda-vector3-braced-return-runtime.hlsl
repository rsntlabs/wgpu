struct int3_ {
    int x;
    int y;
    int z;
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

struct type_5 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_5 count; }

int ZeroValueint() {
    return (int)0;
}

int3_ return3_partial()
{
    int3_ local_22 = (int3_)0;

    local_22.x = int(7);
    local_22.y = ZeroValueint();
    local_22.z = ZeroValueint();
    int3_ _e7 = local_22;
    const int3_ int3_1 = _e7;
    return int3_1;
}

uint3_ ZeroValueuint3_() {
    return (uint3_)0;
}

uint3_ return3_empty()
{
    uint3_ local_23 = (uint3_)0;

    local_23 = ZeroValueuint3_();
    uint3_ _e2 = local_23;
    const uint3_ uint3_1 = _e2;
    return uint3_1;
}

float ZeroValuefloat() {
    return (float)0;
}

float3_ return3_reals()
{
    float3_ local_24 = (float3_)0;

    local_24.x = 1.0;
    local_24.y = 2.0;
    local_24.z = ZeroValuefloat();
    float3_ _e7 = local_24;
    const float3_ float3_1 = _e7;
    return float3_1;
}

int3_ return3_cycle(int3_ value)
{
    int3_ value_1 = (int3_)0;
    int3_ local_25 = (int3_)0;

    value_1 = value;
    int _e4 = value_1.z;
    local_25.x = _e4;
    int _e7 = value_1.x;
    local_25.y = _e7;
    int _e10 = value_1.y;
    local_25.z = _e10;
    int3_ _e12 = local_25;
    const int3_ int3_2 = _e12;
    return int3_2;
}

int3_ return3_copy_int3_(int3_ value_2)
{
    int3_ value_3 = (int3_)0;
    int3_ local_26 = (int3_)0;

    value_3 = value_2;
    int3_ _e3 = value_3;
    local_26 = _e3;
    int3_ _e4 = local_26;
    const int3_ int3_3 = _e4;
    return int3_3;
}

int3_ Constructint3_(int arg0, int arg1, int arg2) {
    int3_ ret = (int3_)0;
    ret.x = arg0;
    ret.y = arg1;
    ret.z = arg2;
    return ret;
}

bool ZeroValuebool() {
    return (bool)0;
}

int3_ ZeroValueint3_() {
    return (int3_)0;
}

uint ZeroValueuint() {
    return (uint)0;
}

int naga_f2i32(float value) {
    return int(clamp(value, -2147483600.0, 2147483500.0));
}

[numthreads(4, 1, 1)]
void vector3_braced_return(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint counter = (uint)0;
    int3_ local = (int3_)0;
    uint3_ empty = (uint3_)0;
    float3_ reals = (float3_)0;
    bool early = (bool)0;
    int3_ local_1 = (int3_)0;
    int local_2 = (int)0;
    int local_3 = (int)0;
    int local_4 = (int)0;
    int3_ local_5 = (int3_)0;
    int local_6 = (int)0;
    int local_7 = (int)0;
    int local_8 = (int)0;
    uint local_9 = (uint)0;
    uint local_10 = (uint)0;
    uint local_11 = (uint)0;
    uint local_12 = (uint)0;
    uint local_13 = (uint)0;
    uint local_14 = (uint)0;
    uint local_15 = (uint)0;
    uint local_16 = (uint)0;
    uint local_17 = (uint)0;
    uint local_18 = (uint)0;
    uint local_19 = (uint)0;
    uint local_20 = (uint)0;
    bool local_21 = (bool)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    counter = 0u;
    uint base = (1u + (lane * 8u));
    early = ZeroValuebool();
    local_1 = ZeroValueint3_();
    local_2 = ZeroValueint();
    local_3 = ZeroValueint();
    local_4 = ZeroValueint();
    local_5 = ZeroValueint3_();
    local_6 = ZeroValueint();
    local_7 = ZeroValueint();
    local_8 = ZeroValueint();
    local_9 = ZeroValueuint();
    local_10 = ZeroValueuint();
    local_11 = ZeroValueuint();
    local_12 = ZeroValueuint();
    local_13 = ZeroValueuint();
    local_14 = ZeroValueuint();
    local_15 = ZeroValueuint();
    local_16 = ZeroValueuint();
    local_17 = ZeroValueuint();
    local_18 = ZeroValueuint();
    local_19 = ZeroValueuint();
    local_20 = ZeroValueuint();
    local_21 = false;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        early = ((lane & 1u) != 0u);
        bool _e66 = early;
        if (_e66) {
            uint _e67 = counter;
            local_9 = _e67;
            uint _e69 = local_9;
            counter = (_e69 + uint(int(1)));
            uint _e73 = counter;
            local_10 = _e73;
            uint _e75 = local_10;
            local_2 = int(_e75);
            int _e78 = local_2;
            local_1.x = _e78;
            uint _e81 = counter;
            local_11 = _e81;
            uint _e83 = local_11;
            counter = (_e83 + uint(int(1)));
            uint _e87 = counter;
            local_12 = _e87;
            uint _e89 = local_12;
            local_3 = int(_e89);
            int _e92 = local_3;
            local_1.y = _e92;
            uint _e94 = counter;
            local_13 = _e94;
            uint _e96 = local_13;
            counter = (_e96 + uint(int(1)));
            uint _e100 = counter;
            local_14 = _e100;
            uint _e102 = local_14;
            local_4 = int(_e102);
            int _e105 = local_4;
            local_1.z = _e105;
            int3_ _e107 = local_1;
            local = _e107;
            local_21 = true;
            break;
        }
        uint _e110 = counter;
        counter = (_e110 + 3u);
        uint _e113 = counter;
        local_15 = _e113;
        uint _e115 = local_15;
        counter = (_e115 + uint(int(1)));
        uint _e119 = counter;
        local_16 = _e119;
        uint _e121 = local_16;
        local_6 = int(_e121);
        int _e124 = local_6;
        local_5.x = _e124;
        uint _e127 = counter;
        local_17 = _e127;
        uint _e129 = local_17;
        counter = (_e129 + uint(int(1)));
        uint _e133 = counter;
        local_18 = _e133;
        uint _e135 = local_18;
        local_7 = int(_e135);
        int _e138 = local_7;
        local_5.y = _e138;
        uint _e140 = counter;
        local_19 = _e140;
        uint _e142 = local_19;
        counter = (_e142 + uint(int(1)));
        uint _e146 = counter;
        local_20 = _e146;
        uint _e148 = local_20;
        local_8 = int(_e148);
        int _e151 = local_8;
        local_5.z = _e151;
        int3_ _e153 = local_5;
        local = _e153;
        local_21 = true;
        break;
        break;
    }
    int3_ _e157 = local;
    {
        int3_ _value2 = _e157;
        output.Store(base*12+0, asuint(_value2.x));
        output.Store(base*12+4, asuint(_value2.y));
        output.Store(base*12+8, asuint(_value2.z));
    }
    const int3_ _e160 = return3_partial();
    {
        int3_ _value2 = _e160;
        output.Store(uint((base + 1u))*12+0, asuint(_value2.x));
        output.Store(uint((base + 1u))*12+4, asuint(_value2.y));
        output.Store(uint((base + 1u))*12+8, asuint(_value2.z));
    }
    const uint3_ _e165 = return3_empty();
    empty = _e165;
    uint _e168 = empty.x;
    uint _e171 = empty.y;
    uint _e174 = empty.z;
    {
        int3_ _value2 = Constructint3_(int(_e168), int(_e171), int(_e174));
        output.Store(uint((base + 3u))*12+0, asuint(_value2.x));
        output.Store(uint((base + 3u))*12+4, asuint(_value2.y));
        output.Store(uint((base + 3u))*12+8, asuint(_value2.z));
    }
    const float3_ _e181 = return3_reals();
    reals = _e181;
    float _e184 = reals.x;
    float _e187 = reals.y;
    float _e190 = reals.z;
    {
        int3_ _value2 = Constructint3_(naga_f2i32(_e184), naga_f2i32(_e187), naga_f2i32(_e190));
        output.Store(uint((base + 4u))*12+0, asuint(_value2.x));
        output.Store(uint((base + 4u))*12+4, asuint(_value2.y));
        output.Store(uint((base + 4u))*12+8, asuint(_value2.z));
    }
    int3_ _e199 = Constructint3_(asint(input.Load(lane*12+0)), asint(input.Load(lane*12+4)), asint(input.Load(lane*12+8)));
    const int3_ _e200 = return3_cycle(_e199);
    const int3_ _e201 = return3_copy_int3_(_e200);
    {
        int3_ _value2 = _e201;
        output.Store(uint((base + 5u))*12+0, asuint(_value2.x));
        output.Store(uint((base + 5u))*12+4, asuint(_value2.y));
        output.Store(uint((base + 5u))*12+8, asuint(_value2.z));
    }
    uint _e206 = counter;
    {
        int3_ _value2 = Constructint3_(int(_e206), int(17), int(19));
        output.Store(uint((base + 6u))*12+0, asuint(_value2.x));
        output.Store(uint((base + 6u))*12+4, asuint(_value2.y));
        output.Store(uint((base + 6u))*12+8, asuint(_value2.z));
    }
}
