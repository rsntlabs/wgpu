struct short3_ {
    int16_t x;
    int16_t y;
    int16_t z;
};

struct type_4 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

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

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
RWByteAddressBuffer observations : register(u2);
cbuffer count : register(b3) { type_4 count; }

int naga_neg(int val) {
    return asint(-asuint(val));
}

int16_t ZeroValueint16_t() {
    return (int16_t)0;
}

short1_ ZeroValueshort1_() {
    return (short1_)0;
}

uint16_t ZeroValueuint16_t() {
    return (uint16_t)0;
}

uint16_t4 ZeroValueuint16_t4() {
    return (uint16_t4)0;
}

short3_ Constructshort3_(int16_t arg0, int16_t arg1, int16_t arg2) {
    short3_ ret = (short3_)0;
    ret.x = arg0;
    ret.y = arg1;
    ret.z = arg2;
    return ret;
}

[numthreads(4, 1, 1)]
void braced_vector16_assignment(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    short3_ value = (short3_)0;
    short3_ local = (short3_)0;
    short3_ local_1 = (short3_)0;
    uint cursor = (uint)0;
    short3_ local_2 = (short3_)0;
    short1_ one = (short1_)0;
    short1_ local_3 = (short1_)0;
    short1_ empty = (short1_)0;
    short1_ local_4 = (short1_)0;
    int16_t2 two = (int16_t2)0;
    int16_t2 local_5 = (int16_t2)0;
    int16_t4 four = (int16_t4)0;
    int16_t4 local_6 = (int16_t4)0;
    short3_ local_7 = (short3_)0;
    short3_ local_8 = (short3_)0;
    short3_ local_9 = (short3_)0;
    ushort1_ uone = (ushort1_)0;
    ushort1_ local_10 = (ushort1_)0;
    ushort1_ copied = (ushort1_)0;
    uint16_t2 utwo = (uint16_t2)0;
    uint16_t2 local_11 = (uint16_t2)0;
    ushort3_ uthree = (ushort3_)0;
    ushort3_ local_12 = (ushort3_)0;
    uint16_t4 ufour = (uint16_t4)0;
    uint16_t4 local_13 = (uint16_t4)0;
    uint16_t4 local_14 = (uint16_t4)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (1u + (lane * 8u));
    short3_ _e17 = Constructshort3_(input.Load<int16_t>(lane*6+0), input.Load<int16_t>(lane*6+2), input.Load<int16_t>(lane*6+4));
    value = _e17;
    int16_t _e20 = value.z;
    local.x = _e20;
    int16_t _e24 = value.x;
    local.y = _e24;
    int16_t _e27 = value.y;
    local.z = _e27;
    short3_ _e29 = local;
    value = _e29;
    short3_ _e30 = value;
    {
        short3_ _value2 = _e30;
        output.Store(base*6+0, _value2.x);
        output.Store(base*6+2, _value2.y);
        output.Store(base*6+4, _value2.z);
    }
    local_1.x = int16_t(naga_neg(int(7)));
    local_1.y = ZeroValueint16_t();
    local_1.z = ZeroValueint16_t();
    short3_ _e42 = local_1;
    value = _e42;
    short3_ _e43 = value;
    {
        short3_ _value2 = _e43;
        output.Store(uint((base + 1u))*6+0, _value2.x);
        output.Store(uint((base + 1u))*6+2, _value2.y);
        output.Store(uint((base + 1u))*6+4, _value2.z);
    }
    cursor = 0u;
    uint _e50 = cursor;
    cursor = (_e50 + uint(int(1)));
    uint _e54 = cursor;
    local_2.x = int16_t(_e54);
    uint _e58 = cursor;
    cursor = (_e58 + uint(int(1)));
    uint _e62 = cursor;
    local_2.y = int16_t(_e62);
    uint _e65 = cursor;
    cursor = (_e65 + uint(int(1)));
    uint _e69 = cursor;
    local_2.z = int16_t(_e69);
    short3_ _e72 = local_2;
    uint _e73 = cursor;
    cursor = (_e73 + uint(int(1)));
    {
        short3_ _value2 = _e72;
        output.Store(uint((base + _e73))*6+0, _value2.x);
        output.Store(uint((base + _e73))*6+2, _value2.y);
        output.Store(uint((base + _e73))*6+4, _value2.z);
    }
    one.x = int16_t(naga_neg(int(99)));
    local_3 = ZeroValueshort1_();
    short1_ _e87 = local_3;
    one = _e87;
    short1_ _e88 = one;
    empty = _e88;
    local_4.x = int16_t(naga_neg(int(3)));
    short1_ _e95 = local_4;
    one = _e95;
    two.x = int16_t(naga_neg(int(5)));
    two.y = int16_t(int(6));
    int16_t _e105 = two.y;
    local_5.x = _e105;
    int16_t _e109 = two.x;
    local_5.y = _e109;
    int16_t2 _e111 = local_5;
    two = _e111;
    four.x = int16_t(int(1));
    four.y = int16_t(int(2));
    four.z = int16_t(int(3));
    four.w = int16_t(int(4));
    local_6.x = int16_t(naga_neg(int(9)));
    local_6.y = ZeroValueint16_t();
    local_6.z = ZeroValueint16_t();
    local_6.w = ZeroValueint16_t();
    int16_t4 _e136 = local_6;
    four = _e136;
    uint _e137 = cursor;
    local_7.x = int16_t(_e137);
    int16_t _e142 = one.x;
    local_7.y = _e142;
    int16_t _e145 = two.x;
    local_7.z = _e145;
    short3_ _e147 = local_7;
    {
        short3_ _value2 = _e147;
        output.Store(uint((base + 4u))*6+0, _value2.x);
        output.Store(uint((base + 4u))*6+2, _value2.y);
        output.Store(uint((base + 4u))*6+4, _value2.z);
    }
    int16_t _e153 = two.y;
    local_8.x = _e153;
    int16_t _e157 = four.x;
    local_8.y = _e157;
    int16_t _e160 = four.y;
    local_8.z = _e160;
    short3_ _e162 = local_8;
    {
        short3_ _value2 = _e162;
        output.Store(uint((base + 5u))*6+0, _value2.x);
        output.Store(uint((base + 5u))*6+2, _value2.y);
        output.Store(uint((base + 5u))*6+4, _value2.z);
    }
    int16_t _e168 = four.z;
    local_9.x = _e168;
    int16_t _e172 = four.w;
    local_9.y = _e172;
    int16_t _e175 = empty.x;
    local_9.z = _e175;
    short3_ _e177 = local_9;
    {
        short3_ _value2 = _e177;
        output.Store(uint((base + 6u))*6+0, _value2.x);
        output.Store(uint((base + 6u))*6+2, _value2.y);
        output.Store(uint((base + 6u))*6+4, _value2.z);
    }
    uone.x = uint16_t(int(7));
    local_10.x = uint16_t(int(65535));
    ushort1_ _e190 = local_10;
    uone = _e190;
    copied.x = uint16_t(int(0));
    ushort1_ _e195 = uone;
    copied = _e195;
    utwo.x = uint16_t(int(1));
    utwo.y = uint16_t(int(2));
    local_11.x = uint16_t(int(65535));
    local_11.y = uint16_t(int(32768));
    uint16_t2 _e210 = local_11;
    utwo = _e210;
    uthree.x = uint16_t(int(1));
    uthree.y = uint16_t(int(2));
    uthree.z = uint16_t(int(3));
    local_12.x = uint16_t(int(12));
    local_12.y = ZeroValueuint16_t();
    local_12.z = ZeroValueuint16_t();
    ushort3_ _e229 = local_12;
    uthree = _e229;
    ufour.x = uint16_t(int(1));
    ufour.y = uint16_t(int(2));
    ufour.z = uint16_t(int(3));
    ufour.w = uint16_t(int(4));
    local_13 = ZeroValueuint16_t4();
    uint16_t4 _e245 = local_13;
    ufour = _e245;
    local_14.x = uint16_t(int(65535));
    local_14.y = uint16_t(int(32768));
    local_14.z = ZeroValueuint16_t();
    local_14.w = ZeroValueuint16_t();
    uint16_t4 _e257 = local_14;
    ufour = _e257;
    uint offset = (4u + (lane * 12u));
    uint16_t _e263 = copied.x;
    observations.Store(offset*4, asuint(uint(_e263)));
    uint16_t _e268 = utwo.x;
    observations.Store(uint((offset + 1u))*4, asuint(uint(_e268)));
    uint16_t _e275 = utwo.y;
    observations.Store(uint((offset + 2u))*4, asuint(uint(_e275)));
    uint16_t _e282 = uthree.x;
    observations.Store(uint((offset + 3u))*4, asuint(uint(_e282)));
    uint16_t _e289 = uthree.y;
    observations.Store(uint((offset + 4u))*4, asuint(uint(_e289)));
    uint16_t _e296 = uthree.z;
    observations.Store(uint((offset + 5u))*4, asuint(uint(_e296)));
    uint16_t _e303 = ufour.x;
    observations.Store(uint((offset + 6u))*4, asuint(uint(_e303)));
    uint16_t _e310 = ufour.y;
    observations.Store(uint((offset + 7u))*4, asuint(uint(_e310)));
    uint16_t _e317 = ufour.z;
    observations.Store(uint((offset + 8u))*4, asuint(uint(_e317)));
    uint16_t _e324 = ufour.w;
    observations.Store(uint((offset + 9u))*4, asuint(uint(_e324)));
}
