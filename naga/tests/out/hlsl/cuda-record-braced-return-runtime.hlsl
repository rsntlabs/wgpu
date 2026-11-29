struct ReturnPair_cuda_record_0_ {
    int x;
    int y;
};

struct dim3_ {
    uint x;
    uint y;
    uint z;
};

struct ReturnBundle_cuda_record_1_ {
    ReturnPair_cuda_record_0_ pair;
    uint values[2];
    dim3_ shape;
};

struct type_6 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_6 count; }

dim3_ Constructdim3_(uint arg0, uint arg1, uint arg2) {
    dim3_ ret = (dim3_)0;
    ret.x = arg0;
    ret.y = arg1;
    ret.z = arg2;
    return ret;
}

ReturnBundle_cuda_record_1_ ConstructReturnBundle_cuda_record_1_(ReturnPair_cuda_record_0_ arg0, uint arg1[2], dim3_ arg2) {
    ReturnBundle_cuda_record_1_ ret = (ReturnBundle_cuda_record_1_)0;
    ret.pair = arg0;
    ret.values = arg1;
    ret.shape = arg2;
    return ret;
}

ReturnPair_cuda_record_0_ ZeroValueReturnPair_cuda_record_0_() {
    return (ReturnPair_cuda_record_0_)0;
}

typedef uint ret_ZeroValuearray2_uint_[2];
ret_ZeroValuearray2_uint_ ZeroValuearray2_uint_() {
    return (uint[2])0;
}

ReturnBundle_cuda_record_1_ record_return_empty()
{
    ReturnBundle_cuda_record_1_ local_72 = (ReturnBundle_cuda_record_1_)0;

    local_72 = ConstructReturnBundle_cuda_record_1_(ZeroValueReturnPair_cuda_record_0_(), ZeroValuearray2_uint_(), Constructdim3_(1u, 1u, 1u));
    ReturnBundle_cuda_record_1_ _e8 = local_72;
    const ReturnBundle_cuda_record_1_ returnbundle_cuda_record_1_ = _e8;
    return returnbundle_cuda_record_1_;
}

uint ZeroValueuint() {
    return (uint)0;
}

ReturnBundle_cuda_record_1_ record_return_partial()
{
    ReturnBundle_cuda_record_1_ local_73 = (ReturnBundle_cuda_record_1_)0;
    uint local_74 = (uint)0;

    local_73.pair.x = int(7);
    local_73.pair.y = int(11);
    local_73.values[0] = uint(int(13));
    local_74 = 1u;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    bool loop_init = true;
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        if (!loop_init) {
            uint _e17 = local_74;
            local_74 = (_e17 + 1u);
        }
        loop_init = false;
        uint _e13 = local_74;
        if ((_e13 >= 2u)) {
            break;
        }
        local_73.values[min(uint(_e13), 1u)] = ZeroValueuint();
    }
    local_73.shape = Constructdim3_(1u, 1u, 1u);
    ReturnBundle_cuda_record_1_ _e25 = local_73;
    const ReturnBundle_cuda_record_1_ returnbundle_cuda_record_1_1 = _e25;
    return returnbundle_cuda_record_1_1;
}

ReturnPair_cuda_record_0_ record_return_choose(bool flag, ReturnPair_cuda_record_0_ a, ReturnPair_cuda_record_0_ b)
{
    ReturnPair_cuda_record_0_ a_1 = (ReturnPair_cuda_record_0_)0;
    ReturnPair_cuda_record_0_ b_1 = (ReturnPair_cuda_record_0_)0;
    ReturnPair_cuda_record_0_ local_75 = (ReturnPair_cuda_record_0_)0;
    ReturnPair_cuda_record_0_ local_76 = (ReturnPair_cuda_record_0_)0;

    a_1 = a;
    b_1 = b;
    if (flag) {
        ReturnPair_cuda_record_0_ _e5 = a_1;
        local_76 = _e5;
    } else {
        ReturnPair_cuda_record_0_ _e7 = b_1;
        local_76 = _e7;
    }
    ReturnPair_cuda_record_0_ _e10 = local_76;
    local_75 = _e10;
    ReturnPair_cuda_record_0_ _e12 = local_75;
    const ReturnPair_cuda_record_0_ returnpair_cuda_record_0_ = _e12;
    return returnpair_cuda_record_0_;
}

ReturnBundle_cuda_record_1_ record_return_copy_ReturnBundle(ReturnBundle_cuda_record_1_ value)
{
    ReturnBundle_cuda_record_1_ value_1 = (ReturnBundle_cuda_record_1_)0;
    ReturnBundle_cuda_record_1_ local_77 = (ReturnBundle_cuda_record_1_)0;

    value_1 = value;
    ReturnBundle_cuda_record_1_ _e3 = value_1;
    local_77 = _e3;
    ReturnBundle_cuda_record_1_ _e4 = local_77;
    const ReturnBundle_cuda_record_1_ returnbundle_cuda_record_1_2 = _e4;
    return returnbundle_cuda_record_1_2;
}

bool ZeroValuebool() {
    return (bool)0;
}

ReturnBundle_cuda_record_1_ ZeroValueReturnBundle_cuda_record_1_() {
    return (ReturnBundle_cuda_record_1_)0;
}

ReturnPair_cuda_record_0_ ConstructReturnPair_cuda_record_0_(int arg0, int arg1) {
    ReturnPair_cuda_record_0_ ret = (ReturnPair_cuda_record_0_)0;
    ret.x = arg0;
    ret.y = arg1;
    return ret;
}

[numthreads(4, 1, 1)]
void record_braced_return(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint local = (uint)0;
    uint counter = (uint)0;
    uint local_1 = (uint)0;
    ReturnBundle_cuda_record_1_ local_2 = (ReturnBundle_cuda_record_1_)0;
    ReturnPair_cuda_record_0_ selected = (ReturnPair_cuda_record_0_)0;
    ReturnPair_cuda_record_0_ local_3 = (ReturnPair_cuda_record_0_)0;
    ReturnBundle_cuda_record_1_ original = (ReturnBundle_cuda_record_1_)0;
    uint local_4 = (uint)0;
    ReturnBundle_cuda_record_1_ metadata = (ReturnBundle_cuda_record_1_)0;
    uint local_5 = (uint)0;
    bool early = (bool)0;
    ReturnBundle_cuda_record_1_ local_6 = (ReturnBundle_cuda_record_1_)0;
    uint local_7 = (uint)0;
    uint local_8 = (uint)0;
    uint local_9 = (uint)0;
    uint local_10 = (uint)0;
    uint local_11 = (uint)0;
    uint local_12 = (uint)0;
    ReturnBundle_cuda_record_1_ local_13 = (ReturnBundle_cuda_record_1_)0;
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
    uint local_26 = (uint)0;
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
    uint local_40 = (uint)0;
    uint local_41 = (uint)0;
    uint local_42 = (uint)0;
    uint local_43 = (uint)0;
    bool local_44 = (bool)0;
    uint local_45 = (uint)0;
    uint local_46 = (uint)0;
    uint local_47 = (uint)0;
    uint local_48 = (uint)0;
    uint local_49 = (uint)0;
    uint local_50 = (uint)0;
    uint local_51 = (uint)0;
    uint local_52 = (uint)0;
    uint local_53 = (uint)0;
    uint local_54 = (uint)0;
    uint local_55 = (uint)0;
    uint local_56 = (uint)0;
    uint local_57 = (uint)0;
    uint local_58 = (uint)0;
    uint local_59 = (uint)0;
    uint local_60 = (uint)0;
    uint local_61 = (uint)0;
    uint local_62 = (uint)0;
    uint local_63 = (uint)0;
    uint local_64 = (uint)0;
    uint local_65 = (uint)0;
    uint local_66 = (uint)0;
    uint local_67 = (uint)0;
    uint local_68 = (uint)0;
    uint local_69 = (uint)0;
    ReturnPair_cuda_record_0_ local_70 = (ReturnPair_cuda_record_0_)0;
    ReturnPair_cuda_record_0_ local_71 = (ReturnPair_cuda_record_0_)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (1u + (lane * 6u));
    const ReturnBundle_cuda_record_1_ _e15 = record_return_empty();
    {
        ReturnBundle_cuda_record_1_ _value2 = _e15;
        {
            ReturnPair_cuda_record_0_ _value3 = _value2.pair;
            output.Store(base*28+0+0, asuint(_value3.x));
            output.Store(base*28+0+4, asuint(_value3.y));
        }
        {
            uint _value3[2] = _value2.values;
            output.Store(base*28+8+0, asuint(_value3[0]));
            output.Store(base*28+8+4, asuint(_value3[1]));
        }
        {
            dim3_ _value3 = _value2.shape;
            output.Store(base*28+16+0, asuint(_value3.x));
            output.Store(base*28+16+4, asuint(_value3.y));
            output.Store(base*28+16+8, asuint(_value3.z));
        }
    }
    const ReturnBundle_cuda_record_1_ _e18 = record_return_partial();
    local = uint((base + 1u));
    uint _e23 = local;
    {
        ReturnBundle_cuda_record_1_ _value2 = _e18;
        {
            ReturnPair_cuda_record_0_ _value3 = _value2.pair;
            output.Store(_e23*28+0+0, asuint(_value3.x));
            output.Store(_e23*28+0+4, asuint(_value3.y));
        }
        {
            uint _value3[2] = _value2.values;
            output.Store(_e23*28+8+0, asuint(_value3[0]));
            output.Store(_e23*28+8+4, asuint(_value3[1]));
        }
        {
            dim3_ _value3 = _value2.shape;
            output.Store(_e23*28+16+0, asuint(_value3.x));
            output.Store(_e23*28+16+4, asuint(_value3.y));
            output.Store(_e23*28+16+8, asuint(_value3.z));
        }
    }
    counter = 0u;
    early = ZeroValuebool();
    local_6 = ZeroValueReturnBundle_cuda_record_1_();
    local_7 = ZeroValueuint();
    local_8 = ZeroValueuint();
    local_9 = ZeroValueuint();
    local_10 = ZeroValueuint();
    local_11 = ZeroValueuint();
    local_12 = ZeroValueuint();
    local_13 = ZeroValueReturnBundle_cuda_record_1_();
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
    local_26 = ZeroValueuint();
    local_27 = ZeroValueuint();
    local_28 = ZeroValueuint();
    local_29 = ZeroValueuint();
    local_30 = ZeroValueuint();
    local_31 = ZeroValueuint();
    local_32 = ZeroValueuint();
    local_33 = ZeroValueuint();
    local_34 = ZeroValueuint();
    local_35 = ZeroValueuint();
    local_36 = ZeroValueuint();
    local_37 = ZeroValueuint();
    local_38 = ZeroValueuint();
    local_39 = ZeroValueuint();
    local_40 = ZeroValueuint();
    local_41 = ZeroValueuint();
    local_42 = ZeroValueuint();
    local_43 = ZeroValueuint();
    local_44 = false;
    uint2 loop_bound_1 = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound_1 == uint2(0u, 0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        early = ((lane & 1u) != 0u);
        bool _e112 = early;
        if (_e112) {
            uint _e115 = counter;
            local_45 = _e115;
            uint _e117 = local_45;
            local_20 = _e117;
            uint _e119 = local_20;
            counter = (_e119 + uint(int(1)));
            uint _e123 = counter;
            local_46 = _e123;
            uint _e125 = local_46;
            local_21 = _e125;
            uint _e127 = local_21;
            local_7 = _e127;
            uint _e129 = local_7;
            local_6.pair.x = int(_e129);
            uint _e133 = counter;
            local_47 = _e133;
            uint _e135 = local_47;
            local_22 = _e135;
            uint _e137 = local_22;
            counter = (_e137 + uint(int(1)));
            uint _e141 = counter;
            local_48 = _e141;
            uint _e143 = local_48;
            local_23 = _e143;
            uint _e145 = local_23;
            local_8 = _e145;
            uint _e147 = local_8;
            local_6.pair.y = int(_e147);
            uint _e150 = counter;
            local_49 = _e150;
            uint _e152 = local_49;
            local_24 = _e152;
            uint _e154 = local_24;
            counter = (_e154 + uint(int(1)));
            uint _e158 = counter;
            local_50 = _e158;
            uint _e160 = local_50;
            local_25 = _e160;
            uint _e162 = local_25;
            local_9 = _e162;
            uint _e164 = local_9;
            local_6.values[0] = _e164;
            uint _e167 = counter;
            local_51 = _e167;
            uint _e169 = local_51;
            local_26 = _e169;
            uint _e171 = local_26;
            counter = (_e171 + uint(int(1)));
            uint _e175 = counter;
            local_52 = _e175;
            uint _e177 = local_52;
            local_27 = _e177;
            uint _e179 = local_27;
            local_10 = _e179;
            uint _e181 = local_10;
            local_6.values[1] = _e181;
            uint _e183 = counter;
            local_53 = _e183;
            uint _e185 = local_53;
            local_28 = _e185;
            uint _e187 = local_28;
            counter = (_e187 + uint(int(1)));
            uint _e191 = counter;
            local_54 = _e191;
            uint _e193 = local_54;
            local_29 = _e193;
            uint _e195 = local_29;
            local_11 = _e195;
            uint _e197 = local_11;
            uint _e198 = counter;
            local_55 = _e198;
            uint _e200 = local_55;
            local_30 = _e200;
            uint _e202 = local_30;
            counter = (_e202 + uint(int(1)));
            uint _e206 = counter;
            local_56 = _e206;
            uint _e208 = local_56;
            local_31 = _e208;
            uint _e210 = local_31;
            local_12 = _e210;
            uint _e212 = local_12;
            local_6.shape = Constructdim3_(_e197, _e212, 1u);
            ReturnBundle_cuda_record_1_ _e215 = local_6;
            local_2 = _e215;
            local_44 = true;
            break;
        }
        uint _e218 = counter;
        local_57 = _e218;
        uint _e220 = local_57;
        counter = (_e220 + 3u);
        uint _e225 = counter;
        local_58 = _e225;
        uint _e227 = local_58;
        local_32 = _e227;
        uint _e229 = local_32;
        counter = (_e229 + uint(int(1)));
        uint _e233 = counter;
        local_59 = _e233;
        uint _e235 = local_59;
        local_33 = _e235;
        uint _e237 = local_33;
        local_14 = _e237;
        uint _e239 = local_14;
        local_13.pair.x = int(_e239);
        uint _e243 = counter;
        local_60 = _e243;
        uint _e245 = local_60;
        local_34 = _e245;
        uint _e247 = local_34;
        counter = (_e247 + uint(int(1)));
        uint _e251 = counter;
        local_61 = _e251;
        uint _e253 = local_61;
        local_35 = _e253;
        uint _e255 = local_35;
        local_15 = _e255;
        uint _e257 = local_15;
        local_13.pair.y = int(_e257);
        uint _e260 = counter;
        local_62 = _e260;
        uint _e262 = local_62;
        local_36 = _e262;
        uint _e264 = local_36;
        counter = (_e264 + uint(int(1)));
        uint _e268 = counter;
        local_63 = _e268;
        uint _e270 = local_63;
        local_37 = _e270;
        uint _e272 = local_37;
        local_16 = _e272;
        uint _e274 = local_16;
        local_13.values[0] = _e274;
        uint _e277 = counter;
        local_64 = _e277;
        uint _e279 = local_64;
        local_38 = _e279;
        uint _e281 = local_38;
        counter = (_e281 + uint(int(1)));
        uint _e285 = counter;
        local_65 = _e285;
        uint _e287 = local_65;
        local_39 = _e287;
        uint _e289 = local_39;
        local_17 = _e289;
        uint _e291 = local_17;
        local_13.values[1] = _e291;
        uint _e293 = counter;
        local_66 = _e293;
        uint _e295 = local_66;
        local_40 = _e295;
        uint _e297 = local_40;
        counter = (_e297 + uint(int(1)));
        uint _e301 = counter;
        local_67 = _e301;
        uint _e303 = local_67;
        local_41 = _e303;
        uint _e305 = local_41;
        local_18 = _e305;
        uint _e307 = local_18;
        uint _e308 = counter;
        local_68 = _e308;
        uint _e310 = local_68;
        local_42 = _e310;
        uint _e312 = local_42;
        counter = (_e312 + uint(int(1)));
        uint _e316 = counter;
        local_69 = _e316;
        uint _e318 = local_69;
        local_43 = _e318;
        uint _e320 = local_43;
        local_19 = _e320;
        uint _e322 = local_19;
        local_13.shape = Constructdim3_(_e307, _e322, 1u);
        ReturnBundle_cuda_record_1_ _e325 = local_13;
        local_2 = _e325;
        local_44 = true;
        break;
        break;
    }
    ReturnBundle_cuda_record_1_ _e329 = local_2;
    local_1 = uint((base + 2u));
    uint _e334 = local_1;
    {
        ReturnBundle_cuda_record_1_ _value2 = _e329;
        {
            ReturnPair_cuda_record_0_ _value3 = _value2.pair;
            output.Store(_e334*28+0+0, asuint(_value3.x));
            output.Store(_e334*28+0+4, asuint(_value3.y));
        }
        {
            uint _value3[2] = _value2.values;
            output.Store(_e334*28+8+0, asuint(_value3[0]));
            output.Store(_e334*28+8+4, asuint(_value3[1]));
        }
        {
            dim3_ _value3 = _value2.shape;
            output.Store(_e334*28+16+0, asuint(_value3.x));
            output.Store(_e334*28+16+4, asuint(_value3.y));
            output.Store(_e334*28+16+8, asuint(_value3.z));
        }
    }
    ReturnPair_cuda_record_0_ _e342 = ConstructReturnPair_cuda_record_0_(asint(input.Load(lane*8+0)), asint(input.Load(lane*8+4)));
    local_71 = _e342;
    ReturnPair_cuda_record_0_ _e344 = local_71;
    local_70 = _e344;
    ReturnPair_cuda_record_0_ _e346 = local_70;
    local_3.x = int(71);
    local_3.y = int(73);
    ReturnPair_cuda_record_0_ _e352 = local_3;
    const ReturnPair_cuda_record_0_ _e353 = record_return_choose(((lane & 1u) != 0u), _e346, _e352);
    selected = _e353;
    ReturnPair_cuda_record_0_ _e355 = selected;
    original.pair = _e355;
    original.values[0] = 17u;
    original.values[1] = 19u;
    original.shape = Constructdim3_(23u, 29u, 31u);
    ReturnBundle_cuda_record_1_ _e368 = original;
    const ReturnBundle_cuda_record_1_ _e369 = record_return_copy_ReturnBundle(_e368);
    local_4 = uint((base + 4u));
    uint _e374 = local_4;
    {
        ReturnBundle_cuda_record_1_ _value2 = _e369;
        {
            ReturnPair_cuda_record_0_ _value3 = _value2.pair;
            output.Store(_e374*28+0+0, asuint(_value3.x));
            output.Store(_e374*28+0+4, asuint(_value3.y));
        }
        {
            uint _value3[2] = _value2.values;
            output.Store(_e374*28+8+0, asuint(_value3[0]));
            output.Store(_e374*28+8+4, asuint(_value3[1]));
        }
        {
            dim3_ _value3 = _value2.shape;
            output.Store(_e374*28+16+0, asuint(_value3.x));
            output.Store(_e374*28+16+4, asuint(_value3.y));
            output.Store(_e374*28+16+8, asuint(_value3.z));
        }
    }
    uint _e378 = counter;
    metadata.pair.x = int(_e378);
    metadata.pair.y = int(41);
    metadata.values[0] = 43u;
    metadata.values[1] = 47u;
    metadata.shape = Constructdim3_(53u, 59u, 61u);
    ReturnBundle_cuda_record_1_ _e393 = metadata;
    local_5 = uint((base + 5u));
    uint _e398 = local_5;
    {
        ReturnBundle_cuda_record_1_ _value2 = _e393;
        {
            ReturnPair_cuda_record_0_ _value3 = _value2.pair;
            output.Store(_e398*28+0+0, asuint(_value3.x));
            output.Store(_e398*28+0+4, asuint(_value3.y));
        }
        {
            uint _value3[2] = _value2.values;
            output.Store(_e398*28+8+0, asuint(_value3[0]));
            output.Store(_e398*28+8+4, asuint(_value3[1]));
        }
        {
            dim3_ _value3 = _value2.shape;
            output.Store(_e398*28+16+0, asuint(_value3.x));
            output.Store(_e398*28+16+4, asuint(_value3.y));
            output.Store(_e398*28+16+8, asuint(_value3.z));
        }
    }
}
