struct Packet_cuda_record_0_ {
    uint first;
    uint second;
};

RWByteAddressBuffer out_ : register(u0);

uint later(uint value)
{
    return (value + 5u);
}

[numthreads(2, 1, 1)]
void preprocessing(uint3 threadIdx : SV_GroupThreadID)
{
    uint local = (uint)0;
    Packet_cuda_record_0_ original = (Packet_cuda_record_0_)0;
    Packet_cuda_record_0_ copied = (Packet_cuda_record_0_)0;
    uint SELF = (uint)0;
    uint LEFT = (uint)0;
    uint RIGHT = (uint)0;
    uint counter = (uint)0;
    Packet_cuda_record_0_ ordered = (Packet_cuda_record_0_)0;
    uint values[3] = (uint[3])0;
    uint index = (uint)0;

    uint lane = threadIdx.x;
    if ((lane >= 2u)) {
        return;
    }
    uint start = (lane * 24u);
    out_.Store(uint((start + 0u))*4, asuint(7u));
    out_.Store(uint((start + 1u))*4, asuint(11u));
    out_.Store(uint((start + 2u))*4, asuint(22u));
    out_.Store(uint((start + 3u))*4, asuint((2u + (3u * 4u))));
    out_.Store(uint((start + 4u))*4, asuint((2u + 3u)));
    local = 2u;
    uint _e40 = local;
    out_.Store(uint((start + 5u))*4, asuint((3u << _e40)));
    const uint _e47 = later(lane);
    out_.Store(uint((start + 6u))*4, asuint(_e47));
    original.first = (lane + 1u);
    original.second = (lane + 2u);
    Packet_cuda_record_0_ _e59 = original;
    copied = _e59;
    uint _e62 = copied.first;
    out_.Store(uint((start + 7u))*4, asuint(_e62));
    uint _e68 = copied.second;
    out_.Store(uint((start + 8u))*4, asuint(_e68));
    SELF = 17u;
    LEFT = 19u;
    RIGHT = 23u;
    uint _e79 = SELF;
    out_.Store(uint((start + 9u))*4, asuint(_e79));
    uint _e84 = LEFT;
    out_.Store(uint((start + 10u))*4, asuint(_e84));
    uint _e89 = RIGHT;
    out_.Store(uint((start + 11u))*4, asuint(_e89));
    counter = 0u;
    uint _e96 = counter;
    counter = (_e96 + uint(int(1)));
    uint _e100 = counter;
    ordered.first = _e100;
    uint _e104 = counter;
    counter = (_e104 + uint(int(1)));
    uint _e108 = counter;
    ordered.second = _e108;
    uint _e110 = ordered.first;
    out_.Store(uint((start + 12u))*4, asuint(_e110));
    uint _e116 = ordered.second;
    out_.Store(uint((start + 13u))*4, asuint(_e116));
    uint _e121 = counter;
    out_.Store(uint((start + 14u))*4, asuint(_e121));
    out_.Store(uint((start + 15u))*4, asuint(31u));
    values[0] = 2u;
    values[1] = 4u;
    values[2] = 6u;
    uint _e139 = values[min(uint(lane), 2u)];
    out_.Store(uint((start + 16u))*4, asuint(_e139));
    index = 0u;
    uint _e146 = index;
    index = (_e146 + uint(int(1)));
    uint _e151 = values[min(uint(_e146), 2u)];
    out_.Store(uint((start + 17u))*4, asuint(_e151));
    uint _e156 = index;
    out_.Store(uint((start + 18u))*4, asuint(_e156));
    out_.Store(uint((start + 19u))*4, asuint(uint(true)));
    out_.Store(uint((start + 20u))*4, asuint(61u));
    out_.Store(uint((start + 21u))*4, asuint(lane));
    out_.Store(uint((start + 22u))*4, asuint(asuint(-(0.0))));
    out_.Store(uint((start + 23u))*4, asuint(4294967295u));
}
