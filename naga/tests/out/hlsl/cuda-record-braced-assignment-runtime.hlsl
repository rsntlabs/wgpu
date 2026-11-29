struct AssignPair_cuda_record_0_ {
    int x;
    int y;
};

struct dim3_ {
    uint x;
    uint y;
    uint z;
};

struct AssignBundle_cuda_record_1_ {
    AssignPair_cuda_record_0_ pair;
    uint values[2];
    dim3_ shape;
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

dim3_ Constructdim3_(uint arg0, uint arg1, uint arg2) {
    dim3_ ret = (dim3_)0;
    ret.x = arg0;
    ret.y = arg1;
    ret.z = arg2;
    return ret;
}

AssignBundle_cuda_record_1_ ConstructAssignBundle_cuda_record_1_(AssignPair_cuda_record_0_ arg0, uint arg1[2], dim3_ arg2) {
    AssignBundle_cuda_record_1_ ret = (AssignBundle_cuda_record_1_)0;
    ret.pair = arg0;
    ret.values = arg1;
    ret.shape = arg2;
    return ret;
}

AssignPair_cuda_record_0_ ZeroValueAssignPair_cuda_record_0_() {
    return (AssignPair_cuda_record_0_)0;
}

typedef uint ret_ZeroValuearray2_uint_[2];
ret_ZeroValuearray2_uint_ ZeroValuearray2_uint_() {
    return (uint[2])0;
}

uint ZeroValueuint() {
    return (uint)0;
}

AssignPair_cuda_record_0_ ConstructAssignPair_cuda_record_0_(int arg0, int arg1) {
    AssignPair_cuda_record_0_ ret = (AssignPair_cuda_record_0_)0;
    ret.x = arg0;
    ret.y = arg1;
    return ret;
}

[numthreads(4, 1, 1)]
void record_braced_assignment(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    AssignBundle_cuda_record_1_ value = (AssignBundle_cuda_record_1_)0;
    AssignBundle_cuda_record_1_ local = (AssignBundle_cuda_record_1_)0;
    AssignBundle_cuda_record_1_ local_1 = (AssignBundle_cuda_record_1_)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    AssignPair_cuda_record_0_ target = (AssignPair_cuda_record_0_)0;
    AssignPair_cuda_record_0_ snapshot = (AssignPair_cuda_record_0_)0;
    AssignPair_cuda_record_0_ local_4 = (AssignPair_cuda_record_0_)0;
    AssignBundle_cuda_record_1_ local_5 = (AssignBundle_cuda_record_1_)0;
    uint local_6 = (uint)0;
    AssignPair_cuda_record_0_ pairs[3] = (AssignPair_cuda_record_0_[3])0;
    uint cursor = (uint)0;
    uint counter = (uint)0;
    AssignPair_cuda_record_0_ local_7 = (AssignPair_cuda_record_0_)0;
    int local_8 = (int)0;
    int local_9 = (int)0;
    AssignBundle_cuda_record_1_ local_10 = (AssignBundle_cuda_record_1_)0;
    uint local_11 = (uint)0;
    AssignPair_cuda_record_0_ a = (AssignPair_cuda_record_0_)0;
    AssignPair_cuda_record_0_ b = (AssignPair_cuda_record_0_)0;
    AssignPair_cuda_record_0_ local_12 = (AssignPair_cuda_record_0_)0;
    AssignPair_cuda_record_0_ local_13 = (AssignPair_cuda_record_0_)0;
    AssignBundle_cuda_record_1_ local_14 = (AssignBundle_cuda_record_1_)0;
    uint local_15 = (uint)0;
    AssignBundle_cuda_record_1_ copied = (AssignBundle_cuda_record_1_)0;
    AssignBundle_cuda_record_1_ local_16 = (AssignBundle_cuda_record_1_)0;
    uint local_17 = (uint)0;
    AssignPair_cuda_record_0_ local_18 = (AssignPair_cuda_record_0_)0;
    AssignPair_cuda_record_0_ local_19 = (AssignPair_cuda_record_0_)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (1u + (lane * 8u));
    value.pair.x = int(9);
    value.pair.y = int(8);
    value.values[0] = 7u;
    value.values[1] = 6u;
    value.shape = Constructdim3_(5u, 4u, 3u);
    local = ConstructAssignBundle_cuda_record_1_(ZeroValueAssignPair_cuda_record_0_(), ZeroValuearray2_uint_(), Constructdim3_(1u, 1u, 1u));
    AssignBundle_cuda_record_1_ _e39 = local;
    value = _e39;
    AssignBundle_cuda_record_1_ _e40 = value;
    {
        AssignBundle_cuda_record_1_ _value2 = _e40;
        {
            AssignPair_cuda_record_0_ _value3 = _value2.pair;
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
    local_1.pair.x = int(7);
    local_1.pair.y = int(11);
    local_1.values[0] = 13u;
    local_2 = 1u;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    bool loop_init = true;
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        if (!loop_init) {
            uint _e59 = local_2;
            local_2 = (_e59 + 1u);
        }
        loop_init = false;
        uint _e54 = local_2;
        if ((_e54 >= 2u)) {
            break;
        }
        local_1.values[min(uint(_e54), 1u)] = ZeroValueuint();
    }
    local_1.shape = Constructdim3_(1u, 1u, 1u);
    AssignBundle_cuda_record_1_ _e67 = local_1;
    value = _e67;
    AssignBundle_cuda_record_1_ _e68 = value;
    local_3 = uint((base + 1u));
    uint _e73 = local_3;
    {
        AssignBundle_cuda_record_1_ _value2 = _e68;
        {
            AssignPair_cuda_record_0_ _value3 = _value2.pair;
            output.Store(_e73*28+0+0, asuint(_value3.x));
            output.Store(_e73*28+0+4, asuint(_value3.y));
        }
        {
            uint _value3[2] = _value2.values;
            output.Store(_e73*28+8+0, asuint(_value3[0]));
            output.Store(_e73*28+8+4, asuint(_value3[1]));
        }
        {
            dim3_ _value3 = _value2.shape;
            output.Store(_e73*28+16+0, asuint(_value3.x));
            output.Store(_e73*28+16+4, asuint(_value3.y));
            output.Store(_e73*28+16+8, asuint(_value3.z));
        }
    }
    AssignPair_cuda_record_0_ _e77 = ConstructAssignPair_cuda_record_0_(asint(input.Load(lane*8+0)), asint(input.Load(lane*8+4)));
    local_19 = _e77;
    AssignPair_cuda_record_0_ _e79 = local_19;
    local_18 = _e79;
    AssignPair_cuda_record_0_ _e81 = local_18;
    target = _e81;
    int _e84 = target.y;
    local_4.x = _e84;
    int _e89 = target.x;
    local_4.y = _e89;
    AssignPair_cuda_record_0_ _e90 = local_4;
    target = _e90;
    AssignPair_cuda_record_0_ _e91 = target;
    snapshot = _e91;
    target.x = int(99);
    AssignPair_cuda_record_0_ _e95 = snapshot;
    local_5.pair = _e95;
    int _e100 = target.x;
    local_5.values[0] = uint(_e100);
    int _e105 = target.y;
    local_5.values[1] = uint(_e105);
    local_5.shape = Constructdim3_(17u, 19u, 23u);
    AssignBundle_cuda_record_1_ _e112 = local_5;
    value = _e112;
    AssignBundle_cuda_record_1_ _e113 = value;
    local_6 = uint((base + 3u));
    uint _e118 = local_6;
    {
        AssignBundle_cuda_record_1_ _value2 = _e113;
        {
            AssignPair_cuda_record_0_ _value3 = _value2.pair;
            output.Store(_e118*28+0+0, asuint(_value3.x));
            output.Store(_e118*28+0+4, asuint(_value3.y));
        }
        {
            uint _value3[2] = _value2.values;
            output.Store(_e118*28+8+0, asuint(_value3[0]));
            output.Store(_e118*28+8+4, asuint(_value3[1]));
        }
        {
            dim3_ _value3 = _value2.shape;
            output.Store(_e118*28+16+0, asuint(_value3.x));
            output.Store(_e118*28+16+4, asuint(_value3.y));
            output.Store(_e118*28+16+8, asuint(_value3.z));
        }
    }
    pairs[0].x = int(31);
    pairs[0].y = int(37);
    pairs[1].x = int(41);
    pairs[1].y = int(43);
    pairs[2].x = int(47);
    pairs[2].y = int(53);
    cursor = 0u;
    counter = 0u;
    cursor = 1u;
    uint _e141 = counter;
    counter = (_e141 + uint(int(1)));
    uint _e145 = counter;
    local_8 = int(_e145);
    int _e148 = local_8;
    local_7.x = _e148;
    uint _e152 = counter;
    counter = (_e152 + uint(int(1)));
    uint _e156 = counter;
    local_9 = int(_e156);
    int _e159 = local_9;
    local_7.y = _e159;
    AssignPair_cuda_record_0_ _e160 = local_7;
    uint _e161 = cursor;
    cursor = (_e161 + uint(int(1)));
    pairs[min(uint(_e161), 2u)] = _e160;
    AssignPair_cuda_record_0_ _e168 = pairs[int(0)];
    local_10.pair = _e168;
    int _e175 = pairs[int(1)].x;
    local_10.values[0] = uint(_e175);
    int _e182 = pairs[int(1)].y;
    local_10.values[1] = uint(_e182);
    uint _e185 = cursor;
    uint _e186 = counter;
    int _e190 = pairs[int(2)].x;
    local_10.shape = Constructdim3_(_e185, _e186, uint(_e190));
    AssignBundle_cuda_record_1_ _e193 = local_10;
    value = _e193;
    AssignBundle_cuda_record_1_ _e194 = value;
    local_11 = uint((base + 4u));
    uint _e199 = local_11;
    {
        AssignBundle_cuda_record_1_ _value2 = _e194;
        {
            AssignPair_cuda_record_0_ _value3 = _value2.pair;
            output.Store(_e199*28+0+0, asuint(_value3.x));
            output.Store(_e199*28+0+4, asuint(_value3.y));
        }
        {
            uint _value3[2] = _value2.values;
            output.Store(_e199*28+8+0, asuint(_value3[0]));
            output.Store(_e199*28+8+4, asuint(_value3[1]));
        }
        {
            dim3_ _value3 = _value2.shape;
            output.Store(_e199*28+16+0, asuint(_value3.x));
            output.Store(_e199*28+16+4, asuint(_value3.y));
            output.Store(_e199*28+16+8, asuint(_value3.z));
        }
    }
    a.x = int(3);
    a.y = int(7);
    b.x = int(11);
    b.y = int(13);
    local_12.x = int(17);
    local_12.y = int(19);
    AssignPair_cuda_record_0_ _e216 = local_12;
    b = _e216;
    AssignPair_cuda_record_0_ _e217 = b;
    a = _e217;
    a.x = int(23);
    local_13.x = int(29);
    local_13.y = int(31);
    AssignPair_cuda_record_0_ _e225 = local_13;
    if (((lane & 1u) != 0u)) {
        a = _e225;
    } else {
        b = _e225;
    }
    AssignPair_cuda_record_0_ _e230 = a;
    local_14.pair = _e230;
    int _e235 = b.x;
    local_14.values[0] = uint(_e235);
    int _e240 = b.y;
    local_14.values[1] = uint(_e240);
    local_14.shape = Constructdim3_(1u, 1u, 1u);
    AssignBundle_cuda_record_1_ _e247 = local_14;
    value = _e247;
    AssignBundle_cuda_record_1_ _e248 = value;
    local_15 = uint((base + 5u));
    uint _e253 = local_15;
    {
        AssignBundle_cuda_record_1_ _value2 = _e248;
        {
            AssignPair_cuda_record_0_ _value3 = _value2.pair;
            output.Store(_e253*28+0+0, asuint(_value3.x));
            output.Store(_e253*28+0+4, asuint(_value3.y));
        }
        {
            uint _value3[2] = _value2.values;
            output.Store(_e253*28+8+0, asuint(_value3[0]));
            output.Store(_e253*28+8+4, asuint(_value3[1]));
        }
        {
            dim3_ _value3 = _value2.shape;
            output.Store(_e253*28+16+0, asuint(_value3.x));
            output.Store(_e253*28+16+4, asuint(_value3.y));
            output.Store(_e253*28+16+8, asuint(_value3.z));
        }
    }
    copied = ConstructAssignBundle_cuda_record_1_(ZeroValueAssignPair_cuda_record_0_(), ZeroValuearray2_uint_(), Constructdim3_(1u, 1u, 1u));
    AssignBundle_cuda_record_1_ _e263 = value;
    local_16 = _e263;
    AssignBundle_cuda_record_1_ _e265 = local_16;
    copied = _e265;
    value.pair.x = int(101);
    AssignBundle_cuda_record_1_ _e269 = copied;
    local_17 = uint((base + 6u));
    uint _e274 = local_17;
    {
        AssignBundle_cuda_record_1_ _value2 = _e269;
        {
            AssignPair_cuda_record_0_ _value3 = _value2.pair;
            output.Store(_e274*28+0+0, asuint(_value3.x));
            output.Store(_e274*28+0+4, asuint(_value3.y));
        }
        {
            uint _value3[2] = _value2.values;
            output.Store(_e274*28+8+0, asuint(_value3[0]));
            output.Store(_e274*28+8+4, asuint(_value3[1]));
        }
        {
            dim3_ _value3 = _value2.shape;
            output.Store(_e274*28+16+0, asuint(_value3.x));
            output.Store(_e274*28+16+4, asuint(_value3.y));
            output.Store(_e274*28+16+8, asuint(_value3.z));
        }
    }
}
