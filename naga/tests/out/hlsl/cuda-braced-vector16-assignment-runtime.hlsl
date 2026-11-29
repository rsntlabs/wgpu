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
    uint local_2 = (uint)0;
    uint cursor = (uint)0;
    uint local_3 = (uint)0;
    short3_ local_4 = (short3_)0;
    short1_ one = (short1_)0;
    short1_ local_5 = (short1_)0;
    short1_ empty = (short1_)0;
    short1_ local_6 = (short1_)0;
    int16_t2 two = (int16_t2)0;
    int16_t2 local_7 = (int16_t2)0;
    int16_t4 four = (int16_t4)0;
    int16_t4 local_8 = (int16_t4)0;
    uint local_9 = (uint)0;
    short3_ local_10 = (short3_)0;
    uint local_11 = (uint)0;
    short3_ local_12 = (short3_)0;
    uint local_13 = (uint)0;
    short3_ local_14 = (short3_)0;
    ushort1_ uone = (ushort1_)0;
    ushort1_ local_15 = (ushort1_)0;
    ushort1_ copied = (ushort1_)0;
    ushort1_ local_16 = (ushort1_)0;
    uint16_t2 utwo = (uint16_t2)0;
    uint16_t2 local_17 = (uint16_t2)0;
    ushort3_ uthree = (ushort3_)0;
    ushort3_ local_18 = (ushort3_)0;
    uint16_t4 ufour = (uint16_t4)0;
    uint16_t4 local_19 = (uint16_t4)0;
    uint16_t4 local_20 = (uint16_t4)0;
    uint local_21 = (uint)0;
    uint local_22 = (uint)0;
    uint local_23 = (uint)0;
    uint local_24 = (uint)0;
    uint local_25 = (uint)0;
    uint local_26 = (uint)0;
    uint local_27 = (uint)0;
    uint local_28 = (uint)0;
    uint local_29 = (uint)0;
    short3_ local_30 = (short3_)0;
    short3_ local_31 = (short3_)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (1u + (lane * 8u));
    short3_ _e17 = Constructshort3_(input.Load<int16_t>(lane*6+0), input.Load<int16_t>(lane*6+2), input.Load<int16_t>(lane*6+4));
    local_31 = _e17;
    short3_ _e19 = local_31;
    local_30 = _e19;
    short3_ _e21 = local_30;
    value = _e21;
    int16_t _e24 = value.z;
    local.x = _e24;
    int16_t _e28 = value.x;
    local.y = _e28;
    int16_t _e31 = value.y;
    local.z = _e31;
    short3_ _e33 = local;
    value = _e33;
    short3_ _e34 = value;
    {
        short3_ _value2 = _e34;
        output.Store(base*6+0, _value2.x);
        output.Store(base*6+2, _value2.y);
        output.Store(base*6+4, _value2.z);
    }
    local_1.x = int16_t(naga_neg(int(7)));
    local_1.y = ZeroValueint16_t();
    local_1.z = ZeroValueint16_t();
    short3_ _e46 = local_1;
    value = _e46;
    short3_ _e47 = value;
    local_2 = uint((base + 1u));
    uint _e52 = local_2;
    {
        short3_ _value2 = _e47;
        output.Store(_e52*6+0, _value2.x);
        output.Store(_e52*6+2, _value2.y);
        output.Store(_e52*6+4, _value2.z);
    }
    cursor = 0u;
    uint _e56 = cursor;
    cursor = (_e56 + uint(int(1)));
    uint _e60 = cursor;
    local_4.x = int16_t(_e60);
    uint _e64 = cursor;
    cursor = (_e64 + uint(int(1)));
    uint _e68 = cursor;
    local_4.y = int16_t(_e68);
    uint _e71 = cursor;
    cursor = (_e71 + uint(int(1)));
    uint _e75 = cursor;
    local_4.z = int16_t(_e75);
    short3_ _e78 = local_4;
    uint _e79 = cursor;
    cursor = (_e79 + uint(int(1)));
    local_3 = uint((base + _e79));
    uint _e86 = local_3;
    {
        short3_ _value2 = _e78;
        output.Store(_e86*6+0, _value2.x);
        output.Store(_e86*6+2, _value2.y);
        output.Store(_e86*6+4, _value2.z);
    }
    one.x = int16_t(naga_neg(int(99)));
    local_5 = ZeroValueshort1_();
    short1_ _e95 = local_5;
    one = _e95;
    short1_ _e96 = one;
    empty = _e96;
    local_6.x = int16_t(naga_neg(int(3)));
    short1_ _e103 = local_6;
    one = _e103;
    two.x = int16_t(naga_neg(int(5)));
    two.y = int16_t(int(6));
    int16_t _e113 = two.y;
    local_7.x = _e113;
    int16_t _e117 = two.x;
    local_7.y = _e117;
    int16_t2 _e119 = local_7;
    two = _e119;
    four.x = int16_t(int(1));
    four.y = int16_t(int(2));
    four.z = int16_t(int(3));
    four.w = int16_t(int(4));
    local_8.x = int16_t(naga_neg(int(9)));
    local_8.y = ZeroValueint16_t();
    local_8.z = ZeroValueint16_t();
    local_8.w = ZeroValueint16_t();
    int16_t4 _e144 = local_8;
    four = _e144;
    uint _e145 = cursor;
    local_10.x = int16_t(_e145);
    int16_t _e150 = one.x;
    local_10.y = _e150;
    int16_t _e153 = two.x;
    local_10.z = _e153;
    short3_ _e155 = local_10;
    local_9 = uint((base + 4u));
    uint _e160 = local_9;
    {
        short3_ _value2 = _e155;
        output.Store(_e160*6+0, _value2.x);
        output.Store(_e160*6+2, _value2.y);
        output.Store(_e160*6+4, _value2.z);
    }
    int16_t _e163 = two.y;
    local_12.x = _e163;
    int16_t _e167 = four.x;
    local_12.y = _e167;
    int16_t _e170 = four.y;
    local_12.z = _e170;
    short3_ _e172 = local_12;
    local_11 = uint((base + 5u));
    uint _e177 = local_11;
    {
        short3_ _value2 = _e172;
        output.Store(_e177*6+0, _value2.x);
        output.Store(_e177*6+2, _value2.y);
        output.Store(_e177*6+4, _value2.z);
    }
    int16_t _e180 = four.z;
    local_14.x = _e180;
    int16_t _e184 = four.w;
    local_14.y = _e184;
    int16_t _e187 = empty.x;
    local_14.z = _e187;
    short3_ _e189 = local_14;
    local_13 = uint((base + 6u));
    uint _e194 = local_13;
    {
        short3_ _value2 = _e189;
        output.Store(_e194*6+0, _value2.x);
        output.Store(_e194*6+2, _value2.y);
        output.Store(_e194*6+4, _value2.z);
    }
    uone.x = uint16_t(int(7));
    local_15.x = uint16_t(int(65535));
    ushort1_ _e204 = local_15;
    uone = _e204;
    copied.x = uint16_t(int(0));
    ushort1_ _e209 = uone;
    local_16 = _e209;
    ushort1_ _e211 = local_16;
    copied = _e211;
    utwo.x = uint16_t(int(1));
    utwo.y = uint16_t(int(2));
    local_17.x = uint16_t(int(65535));
    local_17.y = uint16_t(int(32768));
    uint16_t2 _e226 = local_17;
    utwo = _e226;
    uthree.x = uint16_t(int(1));
    uthree.y = uint16_t(int(2));
    uthree.z = uint16_t(int(3));
    local_18.x = uint16_t(int(12));
    local_18.y = ZeroValueuint16_t();
    local_18.z = ZeroValueuint16_t();
    ushort3_ _e245 = local_18;
    uthree = _e245;
    ufour.x = uint16_t(int(1));
    ufour.y = uint16_t(int(2));
    ufour.z = uint16_t(int(3));
    ufour.w = uint16_t(int(4));
    local_19 = ZeroValueuint16_t4();
    uint16_t4 _e261 = local_19;
    ufour = _e261;
    local_20.x = uint16_t(int(65535));
    local_20.y = uint16_t(int(32768));
    local_20.z = ZeroValueuint16_t();
    local_20.w = ZeroValueuint16_t();
    uint16_t4 _e273 = local_20;
    ufour = _e273;
    uint offset = (4u + (lane * 12u));
    uint16_t _e279 = copied.x;
    observations.Store(offset*4, asuint(uint(_e279)));
    uint16_t _e284 = utwo.x;
    local_21 = uint((offset + 1u));
    uint _e290 = local_21;
    observations.Store(_e290*4, asuint(uint(_e284)));
    uint16_t _e293 = utwo.y;
    local_22 = uint((offset + 2u));
    uint _e299 = local_22;
    observations.Store(_e299*4, asuint(uint(_e293)));
    uint16_t _e302 = uthree.x;
    local_23 = uint((offset + 3u));
    uint _e308 = local_23;
    observations.Store(_e308*4, asuint(uint(_e302)));
    uint16_t _e311 = uthree.y;
    local_24 = uint((offset + 4u));
    uint _e317 = local_24;
    observations.Store(_e317*4, asuint(uint(_e311)));
    uint16_t _e320 = uthree.z;
    local_25 = uint((offset + 5u));
    uint _e326 = local_25;
    observations.Store(_e326*4, asuint(uint(_e320)));
    uint16_t _e329 = ufour.x;
    local_26 = uint((offset + 6u));
    uint _e335 = local_26;
    observations.Store(_e335*4, asuint(uint(_e329)));
    uint16_t _e338 = ufour.y;
    local_27 = uint((offset + 7u));
    uint _e344 = local_27;
    observations.Store(_e344*4, asuint(uint(_e338)));
    uint16_t _e347 = ufour.z;
    local_28 = uint((offset + 8u));
    uint _e353 = local_28;
    observations.Store(_e353*4, asuint(uint(_e347)));
    uint16_t _e356 = ufour.w;
    local_29 = uint((offset + 9u));
    uint _e362 = local_29;
    observations.Store(_e362*4, asuint(uint(_e356)));
}
