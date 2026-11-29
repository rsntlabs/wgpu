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
    short1_ local_51 = (short1_)0;

    local_51.x = int16_t(naga_neg(int(7)));
    short1_ _e5 = local_51;
    const short1_ short1_1 = _e5;
    return short1_1;
}

int16_t2 vreturn16_pair()
{
    int16_t2 local_52 = (int16_t2)0;

    local_52.x = int16_t(naga_neg(int(32768)));
    local_52.y = int16_t(int(32767));
    int16_t2 _e8 = local_52;
    return _e8;
}

int16_t ZeroValueint16_t() {
    return (int16_t)0;
}

int16_t4 vreturn16_four()
{
    int16_t4 local_53 = (int16_t4)0;

    local_53.x = int16_t(naga_neg(int(9)));
    local_53.y = ZeroValueint16_t();
    local_53.z = ZeroValueint16_t();
    local_53.w = ZeroValueint16_t();
    int16_t4 _e11 = local_53;
    return _e11;
}

ushort1_ vreturn16_uone()
{
    ushort1_ local_54 = (ushort1_)0;

    local_54.x = uint16_t(int(65535));
    ushort1_ _e4 = local_54;
    const ushort1_ ushort1_1 = _e4;
    return ushort1_1;
}

uint16_t2 vreturn16_upair()
{
    uint16_t2 local_55 = (uint16_t2)0;

    local_55.x = uint16_t(int(65535));
    local_55.y = uint16_t(int(32768));
    uint16_t2 _e7 = local_55;
    return _e7;
}

ushort3_ ZeroValueushort3_() {
    return (ushort3_)0;
}

ushort3_ vreturn16_empty()
{
    ushort3_ local_56 = (ushort3_)0;

    local_56 = ZeroValueushort3_();
    ushort3_ _e2 = local_56;
    const ushort3_ ushort3_1 = _e2;
    return ushort3_1;
}

uint16_t ZeroValueuint16_t() {
    return (uint16_t)0;
}

uint16_t4 vreturn16_ufour()
{
    uint16_t4 local_57 = (uint16_t4)0;

    local_57.x = uint16_t(int(65535));
    local_57.y = uint16_t(int(32768));
    local_57.z = ZeroValueuint16_t();
    local_57.w = ZeroValueuint16_t();
    uint16_t4 _e11 = local_57;
    return _e11;
}

short3_ vreturn16_copy_short3_(short3_ value)
{
    short3_ value_1 = (short3_)0;
    short3_ local_58 = (short3_)0;

    value_1 = value;
    short3_ _e3 = value_1;
    local_58 = _e3;
    short3_ _e4 = local_58;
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
    uint local_1 = (uint)0;
    short1_ one = (short1_)0;
    int16_t2 pair = (int16_t2)0;
    int16_t4 four = (int16_t4)0;
    ushort3_ empty = (ushort3_)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    uint local_5 = (uint)0;
    ushort1_ uone = (ushort1_)0;
    uint16_t2 upair = (uint16_t2)0;
    uint16_t4 ufour = (uint16_t4)0;
    uint local_6 = (uint)0;
    uint local_7 = (uint)0;
    uint local_8 = (uint)0;
    uint local_9 = (uint)0;
    uint local_10 = (uint)0;
    uint local_11 = (uint)0;
    uint local_12 = (uint)0;
    uint local_13 = (uint)0;
    uint local_14 = (uint)0;
    bool early = (bool)0;
    short3_ local_15 = (short3_)0;
    int16_t local_16 = (int16_t)0;
    int16_t local_17 = (int16_t)0;
    int16_t local_18 = (int16_t)0;
    short3_ local_19 = (short3_)0;
    int16_t local_20 = (int16_t)0;
    int16_t local_21 = (int16_t)0;
    int16_t local_22 = (int16_t)0;
    uint local_23 = (uint)0;
    uint local_24 = (uint)0;
    uint local_25 = (uint)0;
    uint local_26 = (uint)0;
    uint local_27 = (uint)0;
    uint local_28 = (uint)0;
    uint local_29 = (uint)0;
    uint local_30 = (uint)0;
    uint local_31 = (uint)0;
    uint local_32 = (uint)0;
    uint local_33 = (uint)0;
    uint local_34 = (uint)0;
    bool local_35 = (bool)0;
    uint local_36 = (uint)0;
    uint local_37 = (uint)0;
    uint local_38 = (uint)0;
    uint local_39 = (uint)0;
    uint local_40 = (uint)0;
    uint local_41 = (uint)0;
    uint local_42 = (uint)0;
    uint local_43 = (uint)0;
    uint local_44 = (uint)0;
    uint local_45 = (uint)0;
    uint local_46 = (uint)0;
    uint local_47 = (uint)0;
    uint local_48 = (uint)0;
    short3_ local_49 = (short3_)0;
    short3_ local_50 = (short3_)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (1u + (lane * 8u));
    counter = 0u;
    early = ZeroValuebool();
    local_15 = ZeroValueshort3_();
    local_16 = ZeroValueint16_t();
    local_17 = ZeroValueint16_t();
    local_18 = ZeroValueint16_t();
    local_19 = ZeroValueshort3_();
    local_20 = ZeroValueint16_t();
    local_21 = ZeroValueint16_t();
    local_22 = ZeroValueint16_t();
    local_23 = ZeroValueuint();
    local_24 = ZeroValueuint();
    local_25 = ZeroValueuint();
    local_26 = ZeroValueuint();
    local_27 = ZeroValueuint();
    local_28 = ZeroValueuint();
    local_29 = ZeroValueuint();
    local_30 = ZeroValueuint();
    local_31 = ZeroValueuint();
    local_32 = ZeroValueuint();
    local_33 = ZeroValueuint();
    local_34 = ZeroValueuint();
    local_35 = false;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        early = ((lane & 1u) != 0u);
        bool _e66 = early;
        if (_e66) {
            uint _e67 = counter;
            local_36 = _e67;
            uint _e69 = local_36;
            local_23 = _e69;
            uint _e71 = local_23;
            counter = (_e71 + uint(int(1)));
            uint _e75 = counter;
            local_37 = _e75;
            uint _e77 = local_37;
            local_24 = _e77;
            uint _e79 = local_24;
            local_16 = int16_t(_e79);
            int16_t _e82 = local_16;
            local_15.x = _e82;
            uint _e85 = counter;
            local_38 = _e85;
            uint _e87 = local_38;
            local_25 = _e87;
            uint _e89 = local_25;
            counter = (_e89 + uint(int(1)));
            uint _e93 = counter;
            local_39 = _e93;
            uint _e95 = local_39;
            local_26 = _e95;
            uint _e97 = local_26;
            local_17 = int16_t(_e97);
            int16_t _e100 = local_17;
            local_15.y = _e100;
            uint _e102 = counter;
            local_40 = _e102;
            uint _e104 = local_40;
            local_27 = _e104;
            uint _e106 = local_27;
            counter = (_e106 + uint(int(1)));
            uint _e110 = counter;
            local_41 = _e110;
            uint _e112 = local_41;
            local_28 = _e112;
            uint _e114 = local_28;
            local_18 = int16_t(_e114);
            int16_t _e117 = local_18;
            local_15.z = _e117;
            short3_ _e119 = local_15;
            local = _e119;
            local_35 = true;
            break;
        }
        uint _e122 = counter;
        local_42 = _e122;
        uint _e124 = local_42;
        counter = (_e124 + 3u);
        uint _e127 = counter;
        local_43 = _e127;
        uint _e129 = local_43;
        local_29 = _e129;
        uint _e131 = local_29;
        counter = (_e131 + uint(int(1)));
        uint _e135 = counter;
        local_44 = _e135;
        uint _e137 = local_44;
        local_30 = _e137;
        uint _e139 = local_30;
        local_20 = int16_t(_e139);
        int16_t _e142 = local_20;
        local_19.x = _e142;
        uint _e145 = counter;
        local_45 = _e145;
        uint _e147 = local_45;
        local_31 = _e147;
        uint _e149 = local_31;
        counter = (_e149 + uint(int(1)));
        uint _e153 = counter;
        local_46 = _e153;
        uint _e155 = local_46;
        local_32 = _e155;
        uint _e157 = local_32;
        local_21 = int16_t(_e157);
        int16_t _e160 = local_21;
        local_19.y = _e160;
        uint _e162 = counter;
        local_47 = _e162;
        uint _e164 = local_47;
        local_33 = _e164;
        uint _e166 = local_33;
        counter = (_e166 + uint(int(1)));
        uint _e170 = counter;
        local_48 = _e170;
        uint _e172 = local_48;
        local_34 = _e172;
        uint _e174 = local_34;
        local_22 = int16_t(_e174);
        int16_t _e177 = local_22;
        local_19.z = _e177;
        short3_ _e179 = local_19;
        local = _e179;
        local_35 = true;
        break;
        break;
    }
    short3_ _e183 = local;
    {
        short3_ _value2 = _e183;
        output.Store(base*6+0, _value2.x);
        output.Store(base*6+2, _value2.y);
        output.Store(base*6+4, _value2.z);
    }
    short3_ _e188 = Constructshort3_(input.Load<int16_t>(lane*6+0), input.Load<int16_t>(lane*6+2), input.Load<int16_t>(lane*6+4));
    local_50 = _e188;
    short3_ _e190 = local_50;
    local_49 = _e190;
    short3_ _e192 = local_49;
    const short3_ _e193 = vreturn16_copy_short3_(_e192);
    local_1 = uint((base + 1u));
    uint _e198 = local_1;
    {
        short3_ _value2 = _e193;
        output.Store(_e198*6+0, _value2.x);
        output.Store(_e198*6+2, _value2.y);
        output.Store(_e198*6+4, _value2.z);
    }
    const short1_ _e200 = vreturn16_one();
    one = _e200;
    const int16_t2 _e202 = vreturn16_pair();
    pair = _e202;
    const int16_t4 _e204 = vreturn16_four();
    four = _e204;
    const ushort3_ _e206 = vreturn16_empty();
    empty = _e206;
    int16_t _e209 = one.x;
    int16_t _e211 = pair.x;
    int16_t _e213 = pair.y;
    local_2 = uint((base + 3u));
    uint _e219 = local_2;
    {
        short3_ _value2 = Constructshort3_(_e209, _e211, _e213);
        output.Store(_e219*6+0, _value2.x);
        output.Store(_e219*6+2, _value2.y);
        output.Store(_e219*6+4, _value2.z);
    }
    int16_t _e222 = four.x;
    int16_t _e224 = four.y;
    int16_t _e226 = four.z;
    local_3 = uint((base + 4u));
    uint _e232 = local_3;
    {
        short3_ _value2 = Constructshort3_(_e222, _e224, _e226);
        output.Store(_e232*6+0, _value2.x);
        output.Store(_e232*6+2, _value2.y);
        output.Store(_e232*6+4, _value2.z);
    }
    int16_t _e235 = four.w;
    uint _e236 = counter;
    local_4 = uint((base + 5u));
    uint _e245 = local_4;
    {
        short3_ _value2 = Constructshort3_(_e235, int16_t(_e236), int16_t(int(0)));
        output.Store(_e245*6+0, _value2.x);
        output.Store(_e245*6+2, _value2.y);
        output.Store(_e245*6+4, _value2.z);
    }
    uint16_t _e248 = empty.x;
    uint16_t _e251 = empty.y;
    uint16_t _e254 = empty.z;
    local_5 = uint((base + 6u));
    uint _e261 = local_5;
    {
        short3_ _value2 = Constructshort3_(int16_t(_e248), int16_t(_e251), int16_t(_e254));
        output.Store(_e261*6+0, _value2.x);
        output.Store(_e261*6+2, _value2.y);
        output.Store(_e261*6+4, _value2.z);
    }
    const ushort1_ _e263 = vreturn16_uone();
    uone = _e263;
    const uint16_t2 _e265 = vreturn16_upair();
    upair = _e265;
    const uint16_t4 _e267 = vreturn16_ufour();
    ufour = _e267;
    uint offset = (4u + (lane * 12u));
    uint16_t _e274 = uone.x;
    observations.Store(offset*4, asuint(uint(_e274)));
    uint16_t _e279 = upair.x;
    local_6 = uint((offset + 1u));
    uint _e285 = local_6;
    observations.Store(_e285*4, asuint(uint(_e279)));
    uint16_t _e288 = upair.y;
    local_7 = uint((offset + 2u));
    uint _e294 = local_7;
    observations.Store(_e294*4, asuint(uint(_e288)));
    uint16_t _e297 = ufour.x;
    local_8 = uint((offset + 3u));
    uint _e303 = local_8;
    observations.Store(_e303*4, asuint(uint(_e297)));
    uint16_t _e306 = ufour.y;
    local_9 = uint((offset + 4u));
    uint _e312 = local_9;
    observations.Store(_e312*4, asuint(uint(_e306)));
    uint16_t _e315 = ufour.z;
    local_10 = uint((offset + 5u));
    uint _e321 = local_10;
    observations.Store(_e321*4, asuint(uint(_e315)));
    uint16_t _e324 = ufour.w;
    local_11 = uint((offset + 6u));
    uint _e330 = local_11;
    observations.Store(_e330*4, asuint(uint(_e324)));
    int16_t _e333 = one.x;
    local_12 = uint((offset + 7u));
    uint _e340 = local_12;
    observations.Store(_e340*4, asuint(uint(int(_e333))));
    int16_t _e343 = pair.x;
    local_13 = uint((offset + 8u));
    uint _e350 = local_13;
    observations.Store(_e350*4, asuint(uint(int(_e343))));
    uint _e352 = counter;
    local_14 = uint((offset + 9u));
    uint _e357 = local_14;
    observations.Store(_e357*4, asuint(_e352));
}
