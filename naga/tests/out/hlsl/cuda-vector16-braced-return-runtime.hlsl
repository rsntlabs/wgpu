struct short1_ {
    int16_t x;
};

struct ushort1_ {
    uint16_t x;
};

struct ushort3_ {
    uint16_t x;
    uint16_t y;
    uint16_t z;
};

struct short3_ {
    int16_t x;
    int16_t y;
    int16_t z;
};

struct type_10 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
RWByteAddressBuffer observations : register(u2);
cbuffer count : register(b3) { type_10 count; }

int naga_neg(int val) {
    return asint(-asuint(val));
}

short1_ vreturn16_one()
{
    short1_ local_22 = (short1_)0;

    local_22.x = int16_t(naga_neg(int(7)));
    short1_ _e5 = local_22;
    const short1_ short1_1 = _e5;
    return short1_1;
}

int16_t2 vreturn16_pair()
{
    int16_t2 local_23 = (int16_t2)0;

    local_23.x = int16_t(naga_neg(int(32768)));
    local_23.y = int16_t(int(32767));
    int16_t2 _e8 = local_23;
    return _e8;
}

int16_t ZeroValueint16_t() {
    return (int16_t)0;
}

int16_t4 vreturn16_four()
{
    int16_t4 local_24 = (int16_t4)0;

    local_24.x = int16_t(naga_neg(int(9)));
    local_24.y = ZeroValueint16_t();
    local_24.z = ZeroValueint16_t();
    local_24.w = ZeroValueint16_t();
    int16_t4 _e11 = local_24;
    return _e11;
}

ushort1_ vreturn16_uone()
{
    ushort1_ local_25 = (ushort1_)0;

    local_25.x = uint16_t(int(65535));
    ushort1_ _e4 = local_25;
    const ushort1_ ushort1_1 = _e4;
    return ushort1_1;
}

uint16_t2 vreturn16_upair()
{
    uint16_t2 local_26 = (uint16_t2)0;

    local_26.x = uint16_t(int(65535));
    local_26.y = uint16_t(int(32768));
    uint16_t2 _e7 = local_26;
    return _e7;
}

ushort3_ ZeroValueushort3_() {
    return (ushort3_)0;
}

ushort3_ vreturn16_empty()
{
    ushort3_ local_27 = (ushort3_)0;

    local_27 = ZeroValueushort3_();
    ushort3_ _e2 = local_27;
    const ushort3_ ushort3_1 = _e2;
    return ushort3_1;
}

uint16_t ZeroValueuint16_t() {
    return (uint16_t)0;
}

uint16_t4 vreturn16_ufour()
{
    uint16_t4 local_28 = (uint16_t4)0;

    local_28.x = uint16_t(int(65535));
    local_28.y = uint16_t(int(32768));
    local_28.z = ZeroValueuint16_t();
    local_28.w = ZeroValueuint16_t();
    uint16_t4 _e11 = local_28;
    return _e11;
}

short3_ vreturn16_copy_short3_(short3_ value)
{
    short3_ value_1 = (short3_)0;
    short3_ local_29 = (short3_)0;

    value_1 = value;
    short3_ _e3 = value_1;
    local_29 = _e3;
    short3_ _e4 = local_29;
    const short3_ short3_1 = _e4;
    return short3_1;
}

short3_ Constructshort3_(int16_t arg0, int16_t arg1, int16_t arg2) {
    short3_ ret = (short3_)0;
    ret.x = arg0;
    ret.y = arg1;
    ret.z = arg2;
    return ret;
}

bool ZeroValuebool() {
    return (bool)0;
}

short3_ ZeroValueshort3_() {
    return (short3_)0;
}

uint ZeroValueuint() {
    return (uint)0;
}

[numthreads(4, 1, 1)]
void vector16_braced_return(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint counter = (uint)0;
    short3_ local = (short3_)0;
    short1_ one = (short1_)0;
    int16_t2 pair = (int16_t2)0;
    int16_t4 four = (int16_t4)0;
    ushort3_ empty = (ushort3_)0;
    ushort1_ uone = (ushort1_)0;
    uint16_t2 upair = (uint16_t2)0;
    uint16_t4 ufour = (uint16_t4)0;
    bool early = (bool)0;
    short3_ local_1 = (short3_)0;
    int16_t local_2 = (int16_t)0;
    int16_t local_3 = (int16_t)0;
    int16_t local_4 = (int16_t)0;
    short3_ local_5 = (short3_)0;
    int16_t local_6 = (int16_t)0;
    int16_t local_7 = (int16_t)0;
    int16_t local_8 = (int16_t)0;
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
    uint base = (1u + (lane * 8u));
    counter = 0u;
    early = ZeroValuebool();
    local_1 = ZeroValueshort3_();
    local_2 = ZeroValueint16_t();
    local_3 = ZeroValueint16_t();
    local_4 = ZeroValueint16_t();
    local_5 = ZeroValueshort3_();
    local_6 = ZeroValueint16_t();
    local_7 = ZeroValueint16_t();
    local_8 = ZeroValueint16_t();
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
            local_2 = int16_t(_e75);
            int16_t _e78 = local_2;
            local_1.x = _e78;
            uint _e81 = counter;
            local_11 = _e81;
            uint _e83 = local_11;
            counter = (_e83 + uint(int(1)));
            uint _e87 = counter;
            local_12 = _e87;
            uint _e89 = local_12;
            local_3 = int16_t(_e89);
            int16_t _e92 = local_3;
            local_1.y = _e92;
            uint _e94 = counter;
            local_13 = _e94;
            uint _e96 = local_13;
            counter = (_e96 + uint(int(1)));
            uint _e100 = counter;
            local_14 = _e100;
            uint _e102 = local_14;
            local_4 = int16_t(_e102);
            int16_t _e105 = local_4;
            local_1.z = _e105;
            short3_ _e107 = local_1;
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
        local_6 = int16_t(_e121);
        int16_t _e124 = local_6;
        local_5.x = _e124;
        uint _e127 = counter;
        local_17 = _e127;
        uint _e129 = local_17;
        counter = (_e129 + uint(int(1)));
        uint _e133 = counter;
        local_18 = _e133;
        uint _e135 = local_18;
        local_7 = int16_t(_e135);
        int16_t _e138 = local_7;
        local_5.y = _e138;
        uint _e140 = counter;
        local_19 = _e140;
        uint _e142 = local_19;
        counter = (_e142 + uint(int(1)));
        uint _e146 = counter;
        local_20 = _e146;
        uint _e148 = local_20;
        local_8 = int16_t(_e148);
        int16_t _e151 = local_8;
        local_5.z = _e151;
        short3_ _e153 = local_5;
        local = _e153;
        local_21 = true;
        break;
        break;
    }
    short3_ _e157 = local;
    {
        short3_ _value2 = _e157;
        output.Store(base*6+0, _value2.x);
        output.Store(base*6+2, _value2.y);
        output.Store(base*6+4, _value2.z);
    }
    short3_ _e162 = Constructshort3_(input.Load<int16_t>(lane*6+0), input.Load<int16_t>(lane*6+2), input.Load<int16_t>(lane*6+4));
    const short3_ _e163 = vreturn16_copy_short3_(_e162);
    {
        short3_ _value2 = _e163;
        output.Store(uint((base + 1u))*6+0, _value2.x);
        output.Store(uint((base + 1u))*6+2, _value2.y);
        output.Store(uint((base + 1u))*6+4, _value2.z);
    }
    const short1_ _e168 = vreturn16_one();
    one = _e168;
    const int16_t2 _e170 = vreturn16_pair();
    pair = _e170;
    const int16_t4 _e172 = vreturn16_four();
    four = _e172;
    const ushort3_ _e174 = vreturn16_empty();
    empty = _e174;
    int16_t _e177 = one.x;
    int16_t _e179 = pair.x;
    int16_t _e181 = pair.y;
    {
        short3_ _value2 = Constructshort3_(_e177, _e179, _e181);
        output.Store(uint((base + 3u))*6+0, _value2.x);
        output.Store(uint((base + 3u))*6+2, _value2.y);
        output.Store(uint((base + 3u))*6+4, _value2.z);
    }
    int16_t _e188 = four.x;
    int16_t _e190 = four.y;
    int16_t _e192 = four.z;
    {
        short3_ _value2 = Constructshort3_(_e188, _e190, _e192);
        output.Store(uint((base + 4u))*6+0, _value2.x);
        output.Store(uint((base + 4u))*6+2, _value2.y);
        output.Store(uint((base + 4u))*6+4, _value2.z);
    }
    int16_t _e199 = four.w;
    uint _e200 = counter;
    {
        short3_ _value2 = Constructshort3_(_e199, int16_t(_e200), int16_t(int(0)));
        output.Store(uint((base + 5u))*6+0, _value2.x);
        output.Store(uint((base + 5u))*6+2, _value2.y);
        output.Store(uint((base + 5u))*6+4, _value2.z);
    }
    uint16_t _e210 = empty.x;
    uint16_t _e213 = empty.y;
    uint16_t _e216 = empty.z;
    {
        short3_ _value2 = Constructshort3_(int16_t(_e210), int16_t(_e213), int16_t(_e216));
        output.Store(uint((base + 6u))*6+0, _value2.x);
        output.Store(uint((base + 6u))*6+2, _value2.y);
        output.Store(uint((base + 6u))*6+4, _value2.z);
    }
    const ushort1_ _e223 = vreturn16_uone();
    uone = _e223;
    const uint16_t2 _e225 = vreturn16_upair();
    upair = _e225;
    const uint16_t4 _e227 = vreturn16_ufour();
    ufour = _e227;
    uint offset = (4u + (lane * 12u));
    uint16_t _e234 = uone.x;
    observations.Store(offset*4, asuint(uint(_e234)));
    uint16_t _e239 = upair.x;
    observations.Store(uint((offset + 1u))*4, asuint(uint(_e239)));
    uint16_t _e246 = upair.y;
    observations.Store(uint((offset + 2u))*4, asuint(uint(_e246)));
    uint16_t _e253 = ufour.x;
    observations.Store(uint((offset + 3u))*4, asuint(uint(_e253)));
    uint16_t _e260 = ufour.y;
    observations.Store(uint((offset + 4u))*4, asuint(uint(_e260)));
    uint16_t _e267 = ufour.z;
    observations.Store(uint((offset + 5u))*4, asuint(uint(_e267)));
    uint16_t _e274 = ufour.w;
    observations.Store(uint((offset + 6u))*4, asuint(uint(_e274)));
    int16_t _e281 = one.x;
    observations.Store(uint((offset + 7u))*4, asuint(uint(int(_e281))));
    int16_t _e289 = pair.x;
    observations.Store(uint((offset + 8u))*4, asuint(uint(int(_e289))));
    uint _e296 = counter;
    observations.Store(uint((offset + 9u))*4, asuint(_e296));
}
