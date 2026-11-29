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
    int3_ local_42 = (int3_)0;

    local_42.x = int(7);
    local_42.y = ZeroValueint();
    local_42.z = ZeroValueint();
    int3_ _e7 = local_42;
    const int3_ int3_1 = _e7;
    return int3_1;
}

uint3_ ZeroValueuint3_() {
    return (uint3_)0;
}

uint3_ return3_empty()
{
    uint3_ local_43 = (uint3_)0;

    local_43 = ZeroValueuint3_();
    uint3_ _e2 = local_43;
    const uint3_ uint3_1 = _e2;
    return uint3_1;
}

float ZeroValuefloat() {
    return (float)0;
}

float3_ return3_reals()
{
    float3_ local_44 = (float3_)0;

    local_44.x = 1.0;
    local_44.y = 2.0;
    local_44.z = ZeroValuefloat();
    float3_ _e7 = local_44;
    const float3_ float3_1 = _e7;
    return float3_1;
}

int3_ return3_cycle(int3_ value)
{
    int3_ value_1 = (int3_)0;
    int3_ local_45 = (int3_)0;

    value_1 = value;
    int _e4 = value_1.z;
    local_45.x = _e4;
    int _e7 = value_1.x;
    local_45.y = _e7;
    int _e10 = value_1.y;
    local_45.z = _e10;
    int3_ _e12 = local_45;
    const int3_ int3_2 = _e12;
    return int3_2;
}

int3_ return3_copy_int3_(int3_ value_2)
{
    int3_ value_3 = (int3_)0;
    int3_ local_46 = (int3_)0;

    value_3 = value_2;
    int3_ _e3 = value_3;
    local_46 = _e3;
    int3_ _e4 = local_46;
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
    uint local_1 = (uint)0;
    uint3_ empty = (uint3_)0;
    uint local_2 = (uint)0;
    float3_ reals = (float3_)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    uint local_5 = (uint)0;
    bool early = (bool)0;
    int3_ local_6 = (int3_)0;
    int local_7 = (int)0;
    int local_8 = (int)0;
    int local_9 = (int)0;
    int3_ local_10 = (int3_)0;
    int local_11 = (int)0;
    int local_12 = (int)0;
    int local_13 = (int)0;
    uint local_14 = (uint)0;
    uint local_15 = (uint)0;
    uint local_16 = (uint)0;
    uint local_17 = (uint)0;
    uint local_18 = (uint)0;
    uint local_19 = (uint)0;
    uint local_20 = (uint)0;
    uint local_21 = (uint)0;
    uint local_22 = (uint)0;
    uint local_23 = (uint)0;
    uint local_24 = (uint)0;
    uint local_25 = (uint)0;
    bool local_26 = (bool)0;
    uint local_27 = (uint)0;
    uint local_28 = (uint)0;
    uint local_29 = (uint)0;
    uint local_30 = (uint)0;
    uint local_31 = (uint)0;
    uint local_32 = (uint)0;
    uint local_33 = (uint)0;
    uint local_34 = (uint)0;
    uint local_35 = (uint)0;
    uint local_36 = (uint)0;
    uint local_37 = (uint)0;
    uint local_38 = (uint)0;
    uint local_39 = (uint)0;
    int3_ local_40 = (int3_)0;
    int3_ local_41 = (int3_)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    counter = 0u;
    uint base = (1u + (lane * 8u));
    early = ZeroValuebool();
    local_6 = ZeroValueint3_();
    local_7 = ZeroValueint();
    local_8 = ZeroValueint();
    local_9 = ZeroValueint();
    local_10 = ZeroValueint3_();
    local_11 = ZeroValueint();
    local_12 = ZeroValueint();
    local_13 = ZeroValueint();
    local_14 = ZeroValueuint();
    local_15 = ZeroValueuint();
    local_16 = ZeroValueuint();
    local_17 = ZeroValueuint();
    local_18 = ZeroValueuint();
    local_19 = ZeroValueuint();
    local_20 = ZeroValueuint();
    local_21 = ZeroValueuint();
    local_22 = ZeroValueuint();
    local_23 = ZeroValueuint();
    local_24 = ZeroValueuint();
    local_25 = ZeroValueuint();
    local_26 = false;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        early = ((lane & 1u) != 0u);
        bool _e66 = early;
        if (_e66) {
            uint _e67 = counter;
            local_27 = _e67;
            uint _e69 = local_27;
            local_14 = _e69;
            uint _e71 = local_14;
            counter = (_e71 + uint(int(1)));
            uint _e75 = counter;
            local_28 = _e75;
            uint _e77 = local_28;
            local_15 = _e77;
            uint _e79 = local_15;
            local_7 = int(_e79);
            int _e82 = local_7;
            local_6.x = _e82;
            uint _e85 = counter;
            local_29 = _e85;
            uint _e87 = local_29;
            local_16 = _e87;
            uint _e89 = local_16;
            counter = (_e89 + uint(int(1)));
            uint _e93 = counter;
            local_30 = _e93;
            uint _e95 = local_30;
            local_17 = _e95;
            uint _e97 = local_17;
            local_8 = int(_e97);
            int _e100 = local_8;
            local_6.y = _e100;
            uint _e102 = counter;
            local_31 = _e102;
            uint _e104 = local_31;
            local_18 = _e104;
            uint _e106 = local_18;
            counter = (_e106 + uint(int(1)));
            uint _e110 = counter;
            local_32 = _e110;
            uint _e112 = local_32;
            local_19 = _e112;
            uint _e114 = local_19;
            local_9 = int(_e114);
            int _e117 = local_9;
            local_6.z = _e117;
            int3_ _e119 = local_6;
            local = _e119;
            local_26 = true;
            break;
        }
        uint _e122 = counter;
        local_33 = _e122;
        uint _e124 = local_33;
        counter = (_e124 + 3u);
        uint _e127 = counter;
        local_34 = _e127;
        uint _e129 = local_34;
        local_20 = _e129;
        uint _e131 = local_20;
        counter = (_e131 + uint(int(1)));
        uint _e135 = counter;
        local_35 = _e135;
        uint _e137 = local_35;
        local_21 = _e137;
        uint _e139 = local_21;
        local_11 = int(_e139);
        int _e142 = local_11;
        local_10.x = _e142;
        uint _e145 = counter;
        local_36 = _e145;
        uint _e147 = local_36;
        local_22 = _e147;
        uint _e149 = local_22;
        counter = (_e149 + uint(int(1)));
        uint _e153 = counter;
        local_37 = _e153;
        uint _e155 = local_37;
        local_23 = _e155;
        uint _e157 = local_23;
        local_12 = int(_e157);
        int _e160 = local_12;
        local_10.y = _e160;
        uint _e162 = counter;
        local_38 = _e162;
        uint _e164 = local_38;
        local_24 = _e164;
        uint _e166 = local_24;
        counter = (_e166 + uint(int(1)));
        uint _e170 = counter;
        local_39 = _e170;
        uint _e172 = local_39;
        local_25 = _e172;
        uint _e174 = local_25;
        local_13 = int(_e174);
        int _e177 = local_13;
        local_10.z = _e177;
        int3_ _e179 = local_10;
        local = _e179;
        local_26 = true;
        break;
        break;
    }
    int3_ _e183 = local;
    {
        int3_ _value2 = _e183;
        output.Store(base*12+0, asuint(_value2.x));
        output.Store(base*12+4, asuint(_value2.y));
        output.Store(base*12+8, asuint(_value2.z));
    }
    const int3_ _e186 = return3_partial();
    local_1 = uint((base + 1u));
    uint _e191 = local_1;
    {
        int3_ _value2 = _e186;
        output.Store(_e191*12+0, asuint(_value2.x));
        output.Store(_e191*12+4, asuint(_value2.y));
        output.Store(_e191*12+8, asuint(_value2.z));
    }
    const uint3_ _e193 = return3_empty();
    empty = _e193;
    uint _e196 = empty.x;
    uint _e199 = empty.y;
    uint _e202 = empty.z;
    local_2 = uint((base + 3u));
    uint _e209 = local_2;
    {
        int3_ _value2 = Constructint3_(int(_e196), int(_e199), int(_e202));
        output.Store(_e209*12+0, asuint(_value2.x));
        output.Store(_e209*12+4, asuint(_value2.y));
        output.Store(_e209*12+8, asuint(_value2.z));
    }
    const float3_ _e211 = return3_reals();
    reals = _e211;
    float _e214 = reals.x;
    float _e217 = reals.y;
    float _e220 = reals.z;
    local_3 = uint((base + 4u));
    uint _e227 = local_3;
    {
        int3_ _value2 = Constructint3_(naga_f2i32(_e214), naga_f2i32(_e217), naga_f2i32(_e220));
        output.Store(_e227*12+0, asuint(_value2.x));
        output.Store(_e227*12+4, asuint(_value2.y));
        output.Store(_e227*12+8, asuint(_value2.z));
    }
    int3_ _e231 = Constructint3_(asint(input.Load(lane*12+0)), asint(input.Load(lane*12+4)), asint(input.Load(lane*12+8)));
    local_41 = _e231;
    int3_ _e233 = local_41;
    local_40 = _e233;
    int3_ _e235 = local_40;
    const int3_ _e236 = return3_cycle(_e235);
    const int3_ _e237 = return3_copy_int3_(_e236);
    local_4 = uint((base + 5u));
    uint _e242 = local_4;
    {
        int3_ _value2 = _e237;
        output.Store(_e242*12+0, asuint(_value2.x));
        output.Store(_e242*12+4, asuint(_value2.y));
        output.Store(_e242*12+8, asuint(_value2.z));
    }
    uint _e244 = counter;
    local_5 = uint((base + 6u));
    uint _e253 = local_5;
    {
        int3_ _value2 = Constructint3_(int(_e244), int(17), int(19));
        output.Store(_e253*12+0, asuint(_value2.x));
        output.Store(_e253*12+4, asuint(_value2.y));
        output.Store(_e253*12+8, asuint(_value2.z));
    }
}
