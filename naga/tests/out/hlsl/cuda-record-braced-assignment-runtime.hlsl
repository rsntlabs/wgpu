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
    AssignPair_cuda_record_0_ target = (AssignPair_cuda_record_0_)0;
    AssignPair_cuda_record_0_ snapshot = (AssignPair_cuda_record_0_)0;
    AssignPair_cuda_record_0_ local_3 = (AssignPair_cuda_record_0_)0;
    AssignBundle_cuda_record_1_ local_4 = (AssignBundle_cuda_record_1_)0;
    AssignPair_cuda_record_0_ pairs[3] = (AssignPair_cuda_record_0_[3])0;
    uint cursor = (uint)0;
    uint counter = (uint)0;
    AssignPair_cuda_record_0_ local_5 = (AssignPair_cuda_record_0_)0;
    AssignBundle_cuda_record_1_ local_6 = (AssignBundle_cuda_record_1_)0;
    AssignPair_cuda_record_0_ a = (AssignPair_cuda_record_0_)0;
    AssignPair_cuda_record_0_ b = (AssignPair_cuda_record_0_)0;
    AssignPair_cuda_record_0_ local_7 = (AssignPair_cuda_record_0_)0;
    AssignPair_cuda_record_0_ local_8 = (AssignPair_cuda_record_0_)0;
    AssignBundle_cuda_record_1_ local_9 = (AssignBundle_cuda_record_1_)0;
    AssignBundle_cuda_record_1_ copied = (AssignBundle_cuda_record_1_)0;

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
    {
        AssignBundle_cuda_record_1_ _value2 = _e68;
        {
            AssignPair_cuda_record_0_ _value3 = _value2.pair;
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
    AssignPair_cuda_record_0_ _e75 = ConstructAssignPair_cuda_record_0_(asint(input.Load(lane*8+0)), asint(input.Load(lane*8+4)));
    target = _e75;
    int _e78 = target.y;
    local_3.x = _e78;
    int _e83 = target.x;
    local_3.y = _e83;
    AssignPair_cuda_record_0_ _e84 = local_3;
    target = _e84;
    AssignPair_cuda_record_0_ _e85 = target;
    snapshot = _e85;
    target.x = int(99);
    AssignPair_cuda_record_0_ _e89 = snapshot;
    local_4.pair = _e89;
    int _e94 = target.x;
    local_4.values[0] = uint(_e94);
    int _e99 = target.y;
    local_4.values[1] = uint(_e99);
    local_4.shape = Constructdim3_(17u, 19u, 23u);
    AssignBundle_cuda_record_1_ _e106 = local_4;
    value = _e106;
    AssignBundle_cuda_record_1_ _e107 = value;
    {
        AssignBundle_cuda_record_1_ _value2 = _e107;
        {
            AssignPair_cuda_record_0_ _value3 = _value2.pair;
            output.Store(uint((base + 3u))*28+0+0, asuint(_value3.x));
            output.Store(uint((base + 3u))*28+0+4, asuint(_value3.y));
        }
        {
            uint _value3[2] = _value2.values;
            output.Store(uint((base + 3u))*28+8+0, asuint(_value3[0]));
            output.Store(uint((base + 3u))*28+8+4, asuint(_value3[1]));
        }
        {
            dim3_ _value3 = _value2.shape;
            output.Store(uint((base + 3u))*28+16+0, asuint(_value3.x));
            output.Store(uint((base + 3u))*28+16+4, asuint(_value3.y));
            output.Store(uint((base + 3u))*28+16+8, asuint(_value3.z));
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
    uint _e133 = counter;
    counter = (_e133 + uint(int(1)));
    uint _e137 = counter;
    local_5.x = int(_e137);
    uint _e142 = counter;
    counter = (_e142 + uint(int(1)));
    uint _e146 = counter;
    local_5.y = int(_e146);
    AssignPair_cuda_record_0_ _e148 = local_5;
    uint _e149 = cursor;
    cursor = (_e149 + uint(int(1)));
    pairs[min(uint(_e149), 2u)] = _e148;
    AssignPair_cuda_record_0_ _e156 = pairs[int(0)];
    local_6.pair = _e156;
    int _e163 = pairs[int(1)].x;
    local_6.values[0] = uint(_e163);
    int _e170 = pairs[int(1)].y;
    local_6.values[1] = uint(_e170);
    uint _e173 = cursor;
    uint _e174 = counter;
    int _e178 = pairs[int(2)].x;
    local_6.shape = Constructdim3_(_e173, _e174, uint(_e178));
    AssignBundle_cuda_record_1_ _e181 = local_6;
    value = _e181;
    AssignBundle_cuda_record_1_ _e182 = value;
    {
        AssignBundle_cuda_record_1_ _value2 = _e182;
        {
            AssignPair_cuda_record_0_ _value3 = _value2.pair;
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
    a.x = int(3);
    a.y = int(7);
    b.x = int(11);
    b.y = int(13);
    local_7.x = int(17);
    local_7.y = int(19);
    AssignPair_cuda_record_0_ _e202 = local_7;
    b = _e202;
    AssignPair_cuda_record_0_ _e203 = b;
    a = _e203;
    a.x = int(23);
    local_8.x = int(29);
    local_8.y = int(31);
    AssignPair_cuda_record_0_ _e211 = local_8;
    if (((lane & 1u) != 0u)) {
        a = _e211;
    } else {
        b = _e211;
    }
    AssignPair_cuda_record_0_ _e216 = a;
    local_9.pair = _e216;
    int _e221 = b.x;
    local_9.values[0] = uint(_e221);
    int _e226 = b.y;
    local_9.values[1] = uint(_e226);
    local_9.shape = Constructdim3_(1u, 1u, 1u);
    AssignBundle_cuda_record_1_ _e233 = local_9;
    value = _e233;
    AssignBundle_cuda_record_1_ _e234 = value;
    {
        AssignBundle_cuda_record_1_ _value2 = _e234;
        {
            AssignPair_cuda_record_0_ _value3 = _value2.pair;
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
    copied = ConstructAssignBundle_cuda_record_1_(ZeroValueAssignPair_cuda_record_0_(), ZeroValuearray2_uint_(), Constructdim3_(1u, 1u, 1u));
    AssignBundle_cuda_record_1_ _e247 = value;
    copied = _e247;
    value.pair.x = int(101);
    AssignBundle_cuda_record_1_ _e251 = copied;
    {
        AssignBundle_cuda_record_1_ _value2 = _e251;
        {
            AssignPair_cuda_record_0_ _value3 = _value2.pair;
            output.Store(uint((base + 6u))*28+0+0, asuint(_value3.x));
            output.Store(uint((base + 6u))*28+0+4, asuint(_value3.y));
        }
        {
            uint _value3[2] = _value2.values;
            output.Store(uint((base + 6u))*28+8+0, asuint(_value3[0]));
            output.Store(uint((base + 6u))*28+8+4, asuint(_value3[1]));
        }
        {
            dim3_ _value3 = _value2.shape;
            output.Store(uint((base + 6u))*28+16+0, asuint(_value3.x));
            output.Store(uint((base + 6u))*28+16+4, asuint(_value3.y));
            output.Store(uint((base + 6u))*28+16+8, asuint(_value3.z));
        }
    }
}
