struct Pair_cuda_record_0_ {
    uint low;
    uint high;
};

struct PacketTag_cuda_record_1_ {
    Pair_cuda_record_0_ pair;
    uint samples[2];
};

struct type_3 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

struct Bias_cuda_record_2_ {
    uint value;
};

RWByteAddressBuffer output : register(u0);
ByteAddressBuffer input : register(t1);
cbuffer count : register(b2) { type_3 count; }
RWByteAddressBuffer output_1 : register(u0);
ByteAddressBuffer input_1 : register(t1);
cbuffer count_1 : register(b2) { type_3 count_1; }
RWByteAddressBuffer output_2 : register(u0);
ByteAddressBuffer input_2 : register(t1);
cbuffer count_2 : register(b2) { type_3 count_2; }

Pair_cuda_record_0_ rotated_pair(Pair_cuda_record_0_ value)
{
    Pair_cuda_record_0_ value_1 = (Pair_cuda_record_0_)0;
    Pair_cuda_record_0_ local = (Pair_cuda_record_0_)0;

    value_1 = value;
    uint _e4 = value_1.high;
    local.low = _e4;
    uint _e8 = value_1.low;
    local.high = _e8;
    Pair_cuda_record_0_ _e9 = local;
    const Pair_cuda_record_0_ pair_cuda_record_0_ = _e9;
    return pair_cuda_record_0_;
}

Pair_cuda_record_0_ ConstructPair_cuda_record_0_(uint arg0, uint arg1) {
    Pair_cuda_record_0_ ret = (Pair_cuda_record_0_)0;
    ret.low = arg0;
    ret.high = arg1;
    return ret;
}

[numthreads(4, 1, 1)]
void copy_records_Pair(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint count_3 = count_1.value;
    uint index = ((blockIdx.x * 4u) + threadIdx.x);
    if ((index < count_3)) {
        Pair_cuda_record_0_ _e13 = ConstructPair_cuda_record_0_(asuint(input_1.Load(index*8+0)), asuint(input_1.Load(index*8+4)));
        {
            Pair_cuda_record_0_ _value3 = _e13;
            output_1.Store(index*8+0, asuint(_value3.low));
            output_1.Store(index*8+4, asuint(_value3.high));
        }
    }
}

typedef uint ret_Constructarray2_uint_[2];
ret_Constructarray2_uint_ Constructarray2_uint_(uint arg0, uint arg1) {
    uint ret[2] = { arg0, arg1 };
    return ret;
}

PacketTag_cuda_record_1_ ConstructPacketTag_cuda_record_1_(Pair_cuda_record_0_ arg0, uint arg1[2]) {
    PacketTag_cuda_record_1_ ret = (PacketTag_cuda_record_1_)0;
    ret.pair = arg0;
    ret.samples = arg1;
    return ret;
}

[numthreads(4, 1, 1)]
void copy_records_PacketTag(uint3 blockIdx_1 : SV_GroupID, uint3 threadIdx_1 : SV_GroupThreadID)
{
    uint count_4 = count_2.value;
    uint index_1 = ((blockIdx_1.x * 4u) + threadIdx_1.x);
    if ((index_1 < count_4)) {
        PacketTag_cuda_record_1_ _e13 = ConstructPacketTag_cuda_record_1_(ConstructPair_cuda_record_0_(asuint(input_2.Load(index_1*16+0+0)), asuint(input_2.Load(index_1*16+0+4))), Constructarray2_uint_(asuint(input_2.Load(index_1*16+8+0)), asuint(input_2.Load(index_1*16+8+4))));
        {
            PacketTag_cuda_record_1_ _value3 = _e13;
            {
                Pair_cuda_record_0_ _value4 = _value3.pair;
                output_2.Store(index_1*16+0+0, asuint(_value4.low));
                output_2.Store(index_1*16+0+4, asuint(_value4.high));
            }
            {
                uint _value4[2] = _value3.samples;
                output_2.Store(index_1*16+8+0, asuint(_value4[0]));
                output_2.Store(index_1*16+8+4, asuint(_value4[1]));
            }
        }
    }
}

[numthreads(4, 1, 1)]
void transform_records(uint3 blockIdx_2 : SV_GroupID, uint3 threadIdx_2 : SV_GroupThreadID)
{
    Bias_cuda_record_2_ bias = (Bias_cuda_record_2_)0;
    PacketTag_cuda_record_1_ packet = (PacketTag_cuda_record_1_)0;

    uint count_5 = count.value;
    uint index_2 = ((blockIdx_2.x * 4u) + threadIdx_2.x);
    if ((index_2 >= count_5)) {
        return;
    }
    bias.value = (index_2 + 1u);
    PacketTag_cuda_record_1_ _e17 = ConstructPacketTag_cuda_record_1_(ConstructPair_cuda_record_0_(asuint(input.Load(index_2*16+0+0)), asuint(input.Load(index_2*16+0+4))), Constructarray2_uint_(asuint(input.Load(index_2*16+8+0)), asuint(input.Load(index_2*16+8+4))));
    packet = _e17;
    Pair_cuda_record_0_ _e20 = packet.pair;
    const Pair_cuda_record_0_ _e21 = rotated_pair(_e20);
    packet.pair = _e21;
    uint _e24 = bias.value;
    uint _e28 = packet.samples[int(0)];
    packet.samples[int(0)] = (_e28 + _e24);
    uint _e33 = packet.samples[int(1)];
    packet.samples[int(1)] = (_e33 ^ 2779077210u);
    PacketTag_cuda_record_1_ _e36 = packet;
    {
        PacketTag_cuda_record_1_ _value2 = _e36;
        {
            Pair_cuda_record_0_ _value3 = _value2.pair;
            output.Store(index_2*16+0+0, asuint(_value3.low));
            output.Store(index_2*16+0+4, asuint(_value3.high));
        }
        {
            uint _value3[2] = _value2.samples;
            output.Store(index_2*16+8+0, asuint(_value3[0]));
            output.Store(index_2*16+8+4, asuint(_value3[1]));
        }
    }
}
