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
    ReturnBundle_cuda_record_1_ local_41 = (ReturnBundle_cuda_record_1_)0;

    local_41 = ConstructReturnBundle_cuda_record_1_(ZeroValueReturnPair_cuda_record_0_(), ZeroValuearray2_uint_(), Constructdim3_(1u, 1u, 1u));
    ReturnBundle_cuda_record_1_ _e8 = local_41;
    const ReturnBundle_cuda_record_1_ returnbundle_cuda_record_1_ = _e8;
    return returnbundle_cuda_record_1_;
}

uint ZeroValueuint() {
    return (uint)0;
}

ReturnBundle_cuda_record_1_ record_return_partial()
{
    ReturnBundle_cuda_record_1_ local_42 = (ReturnBundle_cuda_record_1_)0;
    uint local_43 = (uint)0;

    local_42.pair.x = int(7);
    local_42.pair.y = int(11);
    local_42.values[0] = uint(int(13));
    local_43 = 1u;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    bool loop_init = true;
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        if (!loop_init) {
            uint _e17 = local_43;
            local_43 = (_e17 + 1u);
        }
        loop_init = false;
        uint _e13 = local_43;
        if ((_e13 >= 2u)) {
            break;
        }
        local_42.values[min(uint(_e13), 1u)] = ZeroValueuint();
    }
    local_42.shape = Constructdim3_(1u, 1u, 1u);
    ReturnBundle_cuda_record_1_ _e25 = local_42;
    const ReturnBundle_cuda_record_1_ returnbundle_cuda_record_1_1 = _e25;
    return returnbundle_cuda_record_1_1;
}

ReturnPair_cuda_record_0_ record_return_choose(bool flag, ReturnPair_cuda_record_0_ a, ReturnPair_cuda_record_0_ b)
{
    ReturnPair_cuda_record_0_ a_1 = (ReturnPair_cuda_record_0_)0;
    ReturnPair_cuda_record_0_ b_1 = (ReturnPair_cuda_record_0_)0;
    ReturnPair_cuda_record_0_ local_44 = (ReturnPair_cuda_record_0_)0;

    a_1 = a;
    b_1 = b;
    if (flag) {
        ReturnPair_cuda_record_0_ _e5 = a_1;
        local_44 = _e5;
    } else {
        ReturnPair_cuda_record_0_ _e7 = b_1;
        local_44 = _e7;
    }
    ReturnPair_cuda_record_0_ _e10 = local_44;
    const ReturnPair_cuda_record_0_ returnpair_cuda_record_0_ = _e10;
    return returnpair_cuda_record_0_;
}

ReturnBundle_cuda_record_1_ record_return_copy_ReturnBundle(ReturnBundle_cuda_record_1_ value)
{
    ReturnBundle_cuda_record_1_ value_1 = (ReturnBundle_cuda_record_1_)0;
    ReturnBundle_cuda_record_1_ local_45 = (ReturnBundle_cuda_record_1_)0;

    value_1 = value;
    ReturnBundle_cuda_record_1_ _e3 = value_1;
    local_45 = _e3;
    ReturnBundle_cuda_record_1_ _e4 = local_45;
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
    uint counter = (uint)0;
    ReturnBundle_cuda_record_1_ local = (ReturnBundle_cuda_record_1_)0;
    ReturnPair_cuda_record_0_ selected = (ReturnPair_cuda_record_0_)0;
    ReturnPair_cuda_record_0_ local_1 = (ReturnPair_cuda_record_0_)0;
    ReturnBundle_cuda_record_1_ original = (ReturnBundle_cuda_record_1_)0;
    ReturnBundle_cuda_record_1_ metadata = (ReturnBundle_cuda_record_1_)0;
    bool early = (bool)0;
    ReturnBundle_cuda_record_1_ local_2 = (ReturnBundle_cuda_record_1_)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    uint local_5 = (uint)0;
    uint local_6 = (uint)0;
    uint local_7 = (uint)0;
    uint local_8 = (uint)0;
    ReturnBundle_cuda_record_1_ local_9 = (ReturnBundle_cuda_record_1_)0;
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
    bool local_40 = (bool)0;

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
    {
        ReturnBundle_cuda_record_1_ _value2 = _e18;
        {
            ReturnPair_cuda_record_0_ _value3 = _value2.pair;
            output.Store(uint((base + 1u))*28+0+0, asuint(_value3.x));
            output.Store(uint((base + 1u))*28+0+4, asuint(_value3.y));
        }
        {
            uint _value3[2] = _value2.values;
            output.Store(uint((base + 1u))*28+8+0, asuint(_value3[0]));
            output.Store(uint((base + 1u))*28+8+4, asuint(_value3[1]));
        }
        {
            dim3_ _value3 = _value2.shape;
            output.Store(uint((base + 1u))*28+16+0, asuint(_value3.x));
            output.Store(uint((base + 1u))*28+16+4, asuint(_value3.y));
            output.Store(uint((base + 1u))*28+16+8, asuint(_value3.z));
        }
    }
    counter = 0u;
    early = ZeroValuebool();
    local_2 = ZeroValueReturnBundle_cuda_record_1_();
    local_3 = ZeroValueuint();
    local_4 = ZeroValueuint();
    local_5 = ZeroValueuint();
    local_6 = ZeroValueuint();
    local_7 = ZeroValueuint();
    local_8 = ZeroValueuint();
    local_9 = ZeroValueReturnBundle_cuda_record_1_();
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
    local_40 = false;
    uint2 loop_bound_1 = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound_1 == uint2(0u, 0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        early = ((lane & 1u) != 0u);
        bool _e110 = early;
        if (_e110) {
            uint _e113 = counter;
            local_16 = _e113;
            uint _e115 = local_16;
            counter = (_e115 + uint(int(1)));
            uint _e119 = counter;
            local_17 = _e119;
            uint _e121 = local_17;
            local_3 = _e121;
            uint _e123 = local_3;
            local_2.pair.x = int(_e123);
            uint _e127 = counter;
            local_18 = _e127;
            uint _e129 = local_18;
            counter = (_e129 + uint(int(1)));
            uint _e133 = counter;
            local_19 = _e133;
            uint _e135 = local_19;
            local_4 = _e135;
            uint _e137 = local_4;
            local_2.pair.y = int(_e137);
            uint _e140 = counter;
            local_20 = _e140;
            uint _e142 = local_20;
            counter = (_e142 + uint(int(1)));
            uint _e146 = counter;
            local_21 = _e146;
            uint _e148 = local_21;
            local_5 = _e148;
            uint _e150 = local_5;
            local_2.values[0] = _e150;
            uint _e153 = counter;
            local_22 = _e153;
            uint _e155 = local_22;
            counter = (_e155 + uint(int(1)));
            uint _e159 = counter;
            local_23 = _e159;
            uint _e161 = local_23;
            local_6 = _e161;
            uint _e163 = local_6;
            local_2.values[1] = _e163;
            uint _e165 = counter;
            local_24 = _e165;
            uint _e167 = local_24;
            counter = (_e167 + uint(int(1)));
            uint _e171 = counter;
            local_25 = _e171;
            uint _e173 = local_25;
            local_7 = _e173;
            uint _e175 = local_7;
            uint _e176 = counter;
            local_26 = _e176;
            uint _e178 = local_26;
            counter = (_e178 + uint(int(1)));
            uint _e182 = counter;
            local_27 = _e182;
            uint _e184 = local_27;
            local_8 = _e184;
            uint _e186 = local_8;
            local_2.shape = Constructdim3_(_e175, _e186, 1u);
            ReturnBundle_cuda_record_1_ _e189 = local_2;
            local = _e189;
            local_40 = true;
            break;
        }
        uint _e192 = counter;
        counter = (_e192 + 3u);
        uint _e197 = counter;
        local_28 = _e197;
        uint _e199 = local_28;
        counter = (_e199 + uint(int(1)));
        uint _e203 = counter;
        local_29 = _e203;
        uint _e205 = local_29;
        local_10 = _e205;
        uint _e207 = local_10;
        local_9.pair.x = int(_e207);
        uint _e211 = counter;
        local_30 = _e211;
        uint _e213 = local_30;
        counter = (_e213 + uint(int(1)));
        uint _e217 = counter;
        local_31 = _e217;
        uint _e219 = local_31;
        local_11 = _e219;
        uint _e221 = local_11;
        local_9.pair.y = int(_e221);
        uint _e224 = counter;
        local_32 = _e224;
        uint _e226 = local_32;
        counter = (_e226 + uint(int(1)));
        uint _e230 = counter;
        local_33 = _e230;
        uint _e232 = local_33;
        local_12 = _e232;
        uint _e234 = local_12;
        local_9.values[0] = _e234;
        uint _e237 = counter;
        local_34 = _e237;
        uint _e239 = local_34;
        counter = (_e239 + uint(int(1)));
        uint _e243 = counter;
        local_35 = _e243;
        uint _e245 = local_35;
        local_13 = _e245;
        uint _e247 = local_13;
        local_9.values[1] = _e247;
        uint _e249 = counter;
        local_36 = _e249;
        uint _e251 = local_36;
        counter = (_e251 + uint(int(1)));
        uint _e255 = counter;
        local_37 = _e255;
        uint _e257 = local_37;
        local_14 = _e257;
        uint _e259 = local_14;
        uint _e260 = counter;
        local_38 = _e260;
        uint _e262 = local_38;
        counter = (_e262 + uint(int(1)));
        uint _e266 = counter;
        local_39 = _e266;
        uint _e268 = local_39;
        local_15 = _e268;
        uint _e270 = local_15;
        local_9.shape = Constructdim3_(_e259, _e270, 1u);
        ReturnBundle_cuda_record_1_ _e273 = local_9;
        local = _e273;
        local_40 = true;
        break;
        break;
    }
    ReturnBundle_cuda_record_1_ _e277 = local;
    {
        ReturnBundle_cuda_record_1_ _value2 = _e277;
        {
            ReturnPair_cuda_record_0_ _value3 = _value2.pair;
            output.Store(uint((base + 2u))*28+0+0, asuint(_value3.x));
            output.Store(uint((base + 2u))*28+0+4, asuint(_value3.y));
        }
        {
            uint _value3[2] = _value2.values;
            output.Store(uint((base + 2u))*28+8+0, asuint(_value3[0]));
            output.Store(uint((base + 2u))*28+8+4, asuint(_value3[1]));
        }
        {
            dim3_ _value3 = _value2.shape;
            output.Store(uint((base + 2u))*28+16+0, asuint(_value3.x));
            output.Store(uint((base + 2u))*28+16+4, asuint(_value3.y));
            output.Store(uint((base + 2u))*28+16+8, asuint(_value3.z));
        }
    }
    ReturnPair_cuda_record_0_ _e288 = ConstructReturnPair_cuda_record_0_(asint(input.Load(lane*8+0)), asint(input.Load(lane*8+4)));
    local_1.x = int(71);
    local_1.y = int(73);
    ReturnPair_cuda_record_0_ _e294 = local_1;
    const ReturnPair_cuda_record_0_ _e295 = record_return_choose(((lane & 1u) != 0u), _e288, _e294);
    selected = _e295;
    ReturnPair_cuda_record_0_ _e297 = selected;
    original.pair = _e297;
    original.values[0] = 17u;
    original.values[1] = 19u;
    original.shape = Constructdim3_(23u, 29u, 31u);
    ReturnBundle_cuda_record_1_ _e310 = original;
    const ReturnBundle_cuda_record_1_ _e311 = record_return_copy_ReturnBundle(_e310);
    {
        ReturnBundle_cuda_record_1_ _value2 = _e311;
        {
            ReturnPair_cuda_record_0_ _value3 = _value2.pair;
            output.Store(uint((base + 4u))*28+0+0, asuint(_value3.x));
            output.Store(uint((base + 4u))*28+0+4, asuint(_value3.y));
        }
        {
            uint _value3[2] = _value2.values;
            output.Store(uint((base + 4u))*28+8+0, asuint(_value3[0]));
            output.Store(uint((base + 4u))*28+8+4, asuint(_value3[1]));
        }
        {
            dim3_ _value3 = _value2.shape;
            output.Store(uint((base + 4u))*28+16+0, asuint(_value3.x));
            output.Store(uint((base + 4u))*28+16+4, asuint(_value3.y));
            output.Store(uint((base + 4u))*28+16+8, asuint(_value3.z));
        }
    }
    uint _e318 = counter;
    metadata.pair.x = int(_e318);
    metadata.pair.y = int(41);
    metadata.values[0] = 43u;
    metadata.values[1] = 47u;
    metadata.shape = Constructdim3_(53u, 59u, 61u);
    ReturnBundle_cuda_record_1_ _e333 = metadata;
    {
        ReturnBundle_cuda_record_1_ _value2 = _e333;
        {
            ReturnPair_cuda_record_0_ _value3 = _value2.pair;
            output.Store(uint((base + 5u))*28+0+0, asuint(_value3.x));
            output.Store(uint((base + 5u))*28+0+4, asuint(_value3.y));
        }
        {
            uint _value3[2] = _value2.values;
            output.Store(uint((base + 5u))*28+8+0, asuint(_value3[0]));
            output.Store(uint((base + 5u))*28+8+4, asuint(_value3[1]));
        }
        {
            dim3_ _value3 = _value2.shape;
            output.Store(uint((base + 5u))*28+16+0, asuint(_value3.x));
            output.Store(uint((base + 5u))*28+16+4, asuint(_value3.y));
            output.Store(uint((base + 5u))*28+16+8, asuint(_value3.z));
        }
    }
}
