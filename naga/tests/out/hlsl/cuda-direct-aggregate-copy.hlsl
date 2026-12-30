struct Packet_cuda_record_0_ {
    uint tag;
    int samples[2];
    int _pad2_0;
    int2 pair;
};

struct uint3_ {
    uint x;
    uint y;
    uint z;
};

RWByteAddressBuffer output : register(u0);

int ZeroValueint() {
    return (int)0;
}

Packet_cuda_record_0_ ZeroValuePacket_cuda_record_0_() {
    return (Packet_cuda_record_0_)0;
}

[numthreads(1, 1, 1)]
void direct_aggregate_copy()
{
    uint counter = (uint)0;
    Packet_cuda_record_0_ original = (Packet_cuda_record_0_)0;
    Packet_cuda_record_0_ copied = (Packet_cuda_record_0_)0;
    Packet_cuda_record_0_ following = (Packet_cuda_record_0_)0;
    Packet_cuda_record_0_ frozen = (Packet_cuda_record_0_)0;
    Packet_cuda_record_0_ called = (Packet_cuda_record_0_)0;
    Packet_cuda_record_0_ called_copy = (Packet_cuda_record_0_)0;
    int2 point_ = (int2)0;
    int2 point_copy = (int2)0;
    int2 changed = (int2)0;
    int2 frozen_point = (int2)0;
    int2 from_call = (int2)0;
    uint3_ triple = (uint3_)0;
    uint3_ triple_copy = (uint3_)0;
    int seed = (int)0;
    Packet_cuda_record_0_ result = (Packet_cuda_record_0_)0;
    int seed_1 = (int)0;

    counter = 0u;
    original.tag = 3u;
    original.samples[0] = int(5);
    original.samples[1] = int(7);
    original.pair.x = int(11);
    original.pair.y = int(13);
    Packet_cuda_record_0_ _e15 = original;
    copied = _e15;
    original.samples[int(0)] = int(17);
    Packet_cuda_record_0_ _e21 = original;
    following = _e21;
    Packet_cuda_record_0_ _e23 = copied;
    frozen = _e23;
    original.pair.x = int(19);
    original.samples[int(1)] = int(23);
    original.tag = 29u;
    int _e37 = copied.samples[int(1)];
    copied.samples[int(1)] = asint(asuint(_e37) + asuint(int(1)));
    seed = ZeroValueint();
    result = ZeroValuePacket_cuda_record_0_();
    seed = int(31);
    uint _e46 = counter;
    counter = (_e46 + uint(int(1)));
    uint _e50 = counter;
    result.tag = _e50;
    int _e54 = seed;
    result.samples[0] = _e54;
    int _e57 = seed;
    result.samples[1] = asint(asuint(_e57) + asuint(int(1)));
    int _e61 = seed;
    result.pair.x = asint(asuint(_e61) + asuint(int(2)));
    int _e66 = seed;
    result.pair.y = asint(asuint(_e66) + asuint(int(3)));
    Packet_cuda_record_0_ _e69 = result;
    called = _e69;
    Packet_cuda_record_0_ _e71 = called;
    called_copy = _e71;
    called.samples[int(0)] = int(41);
    point_.x = int(43);
    point_.y = int(47);
    int2 _e82 = point_;
    point_copy = _e82;
    point_.x = int(53);
    int2 _e86 = point_;
    changed = _e86;
    int2 _e88 = point_copy;
    frozen_point = _e88;
    point_copy.y = int(59);
    seed_1 = ZeroValueint();
    seed_1 = int(61);
    uint _e96 = counter;
    counter = (_e96 + uint(int(1)));
    int _e100 = seed_1;
    int _e101 = seed_1;
    from_call = int2(_e100, asint(asuint(_e101) + asuint(int(1))));
    triple.x = 67u;
    triple.y = 71u;
    triple.z = 73u;
    uint3_ _e113 = triple;
    triple_copy = _e113;
    triple.y = 79u;
    uint _e118 = copied.tag;
    output.Store(uint(int(0))*4, asuint(_e118));
    int _e126 = copied.samples[int(0)];
    output.Store(uint(int(1))*4, asuint(uint(_e126)));
    int _e134 = copied.samples[int(1)];
    output.Store(uint(int(2))*4, asuint(uint(_e134)));
    int _e142 = frozen.samples[int(1)];
    output.Store(uint(int(3))*4, asuint(uint(_e142)));
    int _e149 = copied.pair.x;
    output.Store(uint(int(4))*4, asuint(uint(_e149)));
    int _e156 = frozen.pair.y;
    output.Store(uint(int(5))*4, asuint(uint(_e156)));
    int _e164 = following.samples[int(0)];
    output.Store(uint(int(6))*4, asuint(uint(_e164)));
    int _e171 = following.pair.x;
    output.Store(uint(int(7))*4, asuint(uint(_e171)));
    int _e179 = original.samples[int(1)];
    output.Store(uint(int(8))*4, asuint(uint(_e179)));
    int _e186 = original.pair.x;
    output.Store(uint(int(9))*4, asuint(uint(_e186)));
    uint _e192 = called.tag;
    output.Store(uint(int(10))*4, asuint(_e192));
    int _e199 = called_copy.samples[int(0)];
    output.Store(uint(int(11))*4, asuint(uint(_e199)));
    int _e207 = called.samples[int(0)];
    output.Store(uint(int(12))*4, asuint(uint(_e207)));
    int _e214 = called_copy.pair.y;
    output.Store(uint(int(13))*4, asuint(uint(_e214)));
    int _e220 = point_copy.x;
    output.Store(uint(int(14))*4, asuint(uint(_e220)));
    int _e226 = point_copy.y;
    output.Store(uint(int(15))*4, asuint(uint(_e226)));
    int _e232 = changed.x;
    output.Store(uint(int(16))*4, asuint(uint(_e232)));
    int _e238 = frozen_point.y;
    output.Store(uint(int(17))*4, asuint(uint(_e238)));
    int _e244 = from_call.x;
    output.Store(uint(int(18))*4, asuint(uint(_e244)));
    int _e250 = from_call.y;
    output.Store(uint(int(19))*4, asuint(uint(_e250)));
    uint _e255 = counter;
    output.Store(uint(int(20))*4, asuint(_e255));
    uint _e260 = triple_copy.x;
    output.Store(uint(int(21))*4, asuint(_e260));
    uint _e265 = triple_copy.y;
    output.Store(uint(int(22))*4, asuint(_e265));
    uint _e270 = triple.y;
    output.Store(uint(int(23))*4, asuint(_e270));
}
