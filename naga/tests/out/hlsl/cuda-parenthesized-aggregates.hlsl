struct Pair_cuda_record_0_ {
    int first;
    int second;
};

struct Snapshot_cuda_record_1_ {
    Pair_cuda_record_0_ pair;
    int marker;
};

struct Packet_cuda_record_2_ {
    int head;
    int values[2];
    Pair_cuda_record_0_ pair;
};

struct int1_ {
    int x;
};

struct SingleBox_cuda_record_3_ {
    int1_ value;
    int tail;
};

struct VectorBox_cuda_record_4_ {
    int2 value;
    uint tail;
    int _end_pad_0;
};

struct ArrayBox_cuda_record_5_ {
    int values[2];
    int tail;
};

struct dim3_ {
    uint x;
    uint y;
    uint z;
};

struct DimBox_cuda_record_6_ {
    dim3_ shape;
    int tail;
};

struct type_6 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

struct float1_ {
    float x;
};

struct float3_ {
    float x;
    float y;
    float z;
};

struct int3_ {
    int x;
    int y;
    int z;
};

struct uint1_ {
    uint x;
};

struct uint3_ {
    uint x;
    uint y;
    uint z;
};

struct short1_ {
    int16_t x;
};

struct short3_ {
    int16_t x;
    int16_t y;
    int16_t z;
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
RWByteAddressBuffer observations : register(u1);
cbuffer count : register(b2) { type_6 count; }

dim3_ Constructdim3_(uint arg0, uint arg1, uint arg2) {
    dim3_ ret = (dim3_)0;
    ret.x = arg0;
    ret.y = arg1;
    ret.z = arg2;
    return ret;
}

float ZeroValuefloat() {
    return (float)0;
}

int ZeroValueint() {
    return (int)0;
}

uint ZeroValueuint() {
    return (uint)0;
}

int16_t ZeroValueint16_t() {
    return (int16_t)0;
}

uint16_t ZeroValueuint16_t() {
    return (uint16_t)0;
}

typedef int ret_ZeroValuearray2_int_[2];
ret_ZeroValuearray2_int_ ZeroValuearray2_int_() {
    return (int[2])0;
}

Pair_cuda_record_0_ ZeroValuePair_cuda_record_0_() {
    return (Pair_cuda_record_0_)0;
}

int naga_f2i32(float value) {
    return int(clamp(value, -2147483600.0, 2147483500.0));
}

uint naga_f2u32(float value) {
    return uint(clamp(value, 0.0, 4294967000.0));
}

[numthreads(4, 1, 1)]
void parenthesized_aggregates(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    float1_ floating_one = (float1_)0;
    float2 floating_two = (float2)0;
    float3_ floating_three = (float3_)0;
    float4 floating_four = (float4)0;
    int1_ signed_one = (int1_)0;
    int2 signed_two = (int2)0;
    int3_ signed_three = (int3_)0;
    int4 signed_four = (int4)0;
    uint1_ unsigned_one = (uint1_)0;
    uint2 unsigned_two = (uint2)0;
    uint3_ unsigned_three = (uint3_)0;
    uint4 unsigned_four = (uint4)0;
    short1_ half_one = (short1_)0;
    int16_t2 half_two = (int16_t2)0;
    short3_ half_three = (short3_)0;
    int16_t4 half_four = (int16_t4)0;
    ushort1_ unsigned_half_one = (ushort1_)0;
    uint16_t2 unsigned_half_two = (uint16_t2)0;
    ushort3_ unsigned_half_three = (ushort3_)0;
    uint16_t4 unsigned_half_four = (uint16_t4)0;
    Pair_cuda_record_0_ self = (Pair_cuda_record_0_)0;
    int2 self_vector = (int2)0;
    int16_t4 self_half = (int16_t4)0;
    Pair_cuda_record_0_ source = (Pair_cuda_record_0_)0;
    Snapshot_cuda_record_1_ captured = (Snapshot_cuda_record_1_)0;
    Packet_cuda_record_2_ packet = (Packet_cuda_record_2_)0;
    dim3_ shape = (dim3_)0;
    dim3_ empty = (dim3_)0;
    int checksum = (int)0;
    int iteration = (int)0;
    int3_ reset = (int3_)0;
    Pair_cuda_record_0_ tagged = (Pair_cuda_record_0_)0;
    Pair_cuda_record_0_ truncated = (Pair_cuda_record_0_)0;
    Pair_cuda_record_0_ modified = (Pair_cuda_record_0_)0;
    Snapshot_cuda_record_1_ flattened_pair = (Snapshot_cuda_record_1_)0;
    SingleBox_cuda_record_3_ flattened_single = (SingleBox_cuda_record_3_)0;
    VectorBox_cuda_record_4_ flattened_vector = (VectorBox_cuda_record_4_)0;
    ArrayBox_cuda_record_5_ flattened_array = (ArrayBox_cuda_record_5_)0;
    ArrayBox_cuda_record_5_ flattened_comma = (ArrayBox_cuda_record_5_)0;
    Snapshot_cuda_record_1_ named_nested = (Snapshot_cuda_record_1_)0;
    Snapshot_cuda_record_1_ c_style_nested = (Snapshot_cuda_record_1_)0;
    DimBox_cuda_record_6_ shaped = (DimBox_cuda_record_6_)0;

    uint count_1 = count.value;
    uint index = ((blockIdx.x * 4u) + threadIdx.x);
    if ((index >= count_1)) {
        return;
    }
    int _e13 = asint(input.Load(index*4));
    int value = (_e13 & int(255));
    float real = (float(value) + 0.5);
    floating_one.x = real;
    floating_two.x = real;
    floating_two.y = ZeroValuefloat();
    floating_three.x = real;
    floating_three.y = ZeroValuefloat();
    floating_three.z = ZeroValuefloat();
    floating_four.x = real;
    floating_four.y = ZeroValuefloat();
    floating_four.z = ZeroValuefloat();
    floating_four.w = ZeroValuefloat();
    signed_one.x = asint(asuint(value) - asuint(int(128)));
    signed_two.x = asint(asuint(value) - asuint(int(128)));
    signed_two.y = ZeroValueint();
    signed_three.x = asint(asuint(value) - asuint(int(128)));
    signed_three.y = ZeroValueint();
    signed_three.z = ZeroValueint();
    signed_four.x = asint(asuint(value) - asuint(int(128)));
    signed_four.y = ZeroValueint();
    signed_four.z = ZeroValueint();
    signed_four.w = ZeroValueint();
    unsigned_one.x = (uint(value) + 65535u);
    unsigned_two.x = (uint(value) + 65535u);
    unsigned_two.y = ZeroValueuint();
    unsigned_three.x = (uint(value) + 65535u);
    unsigned_three.y = ZeroValueuint();
    unsigned_three.z = ZeroValueuint();
    unsigned_four.x = (uint(value) + 65535u);
    unsigned_four.y = ZeroValueuint();
    unsigned_four.z = ZeroValueuint();
    unsigned_four.w = ZeroValueuint();
    half_one.x = int16_t(asint(asuint(value) + asuint(int(32768))));
    half_two.x = int16_t(asint(asuint(value) + asuint(int(32768))));
    half_two.y = ZeroValueint16_t();
    half_three.x = int16_t(asint(asuint(value) + asuint(int(32768))));
    half_three.y = ZeroValueint16_t();
    half_three.z = ZeroValueint16_t();
    half_four.x = int16_t(asint(asuint(value) + asuint(int(32768))));
    half_four.y = ZeroValueint16_t();
    half_four.z = ZeroValueint16_t();
    half_four.w = ZeroValueint16_t();
    unsigned_half_one.x = uint16_t(asint(asuint(value) + asuint(int(65536))));
    unsigned_half_two.x = uint16_t(asint(asuint(value) + asuint(int(65536))));
    unsigned_half_two.y = ZeroValueuint16_t();
    unsigned_half_three.x = uint16_t(asint(asuint(value) + asuint(int(65536))));
    unsigned_half_three.y = ZeroValueuint16_t();
    unsigned_half_three.z = ZeroValueuint16_t();
    unsigned_half_four.x = uint16_t(asint(asuint(value) + asuint(int(65536))));
    unsigned_half_four.y = ZeroValueuint16_t();
    unsigned_half_four.z = ZeroValueuint16_t();
    unsigned_half_four.w = ZeroValueuint16_t();
    self.first = value;
    int _e167 = self.first;
    self.second = asint(asuint(_e167) + asuint(int(1)));
    self_vector.x = value;
    int _e174 = self_vector.x;
    self_vector.y = asint(asuint(_e174) + asuint(int(2)));
    self_half.x = int16_t(asint(asuint(value) + asuint(int(32768))));
    int16_t _e184 = self_half.x;
    self_half.y = int16_t(asint(asuint(int(_e184)) + asuint(int(1))));
    int16_t _e191 = self_half.y;
    self_half.z = int16_t(asint(asuint(int(_e191)) + asuint(int(1))));
    int16_t _e198 = self_half.z;
    self_half.w = int16_t(asint(asuint(int(_e198)) + asuint(int(1))));
    source.first = value;
    source.second = asint(asuint(value) + asuint(int(1)));
    Pair_cuda_record_0_ _e208 = source;
    captured.pair = _e208;
    int _e213 = source.first;
    source.first = asint(asuint(_e213) + asuint(int(100)));
    int _e218 = source.first;
    captured.marker = _e218;
    packet.head = value;
    packet.values = ZeroValuearray2_int_();
    packet.pair = ZeroValuePair_cuda_record_0_();
    shape = Constructdim3_(uint(value), 1u, 1u);
    empty = Constructdim3_(1u, 1u, 1u);
    checksum = int(0);
    {
        iteration = int(0);
        uint2 loop_bound = uint2(4294967295u, 4294967295u);
        bool loop_init = true;
        while(true) {
            if (all(loop_bound == uint2(0u, 0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                int _e259 = iteration;
                iteration = asint(asuint(_e259) + asuint(int(1)));
            }
            loop_init = false;
            int _e239 = iteration;
            if ((_e239 < int(2))) {
            } else {
                break;
            }
            reset.x = value;
            reset.y = ZeroValueint();
            reset.z = ZeroValueint();
            int _e250 = reset.y;
            int _e251 = reset.z;
            int _e253 = checksum;
            checksum = asint(asuint(_e253) + asuint(asint(asuint(_e250) + asuint(_e251))));
            reset.y = int(7);
            reset.z = int(11);
        }
    }
    tagged.first = value;
    tagged.second = int(7);
    truncated.first = naga_f2i32(real);
    truncated.second = naga_f2i32(3.75);
    modified.first = value;
    int _e276 = modified.first;
    modified.first = asint(asuint(_e276) + asuint(int(1)));
    int _e279 = modified.first;
    modified.second = _e279;
    flattened_pair.pair.first = value;
    flattened_pair.pair.second = asint(asuint(value) + asuint(int(1)));
    flattened_pair.marker = asint(asuint(value) + asuint(int(2)));
    flattened_single.value.x = value;
    flattened_single.tail = asint(asuint(value) + asuint(int(3)));
    flattened_vector.value.x = asint(asuint(value) + asuint(int(4)));
    flattened_vector.value.y = ZeroValueint();
    flattened_vector.tail = ZeroValueuint();
    flattened_array.values[0] = asint(asuint(value) + asuint(int(5)));
    flattened_array.values[1] = asint(asuint(value) + asuint(int(6)));
    flattened_array.tail = ZeroValueint();
    flattened_comma.values[0] = asint(asuint(value) + asuint(int(8)));
    flattened_comma.values[1] = asint(asuint(value) + asuint(int(9)));
    flattened_comma.tail = ZeroValueint();
    named_nested.pair.first = asint(asuint(value) + asuint(int(10)));
    named_nested.pair.second = ZeroValueint();
    named_nested.marker = ZeroValueint();
    c_style_nested.pair.first = asint(asuint(value) + asuint(int(11)));
    c_style_nested.pair.second = ZeroValueint();
    c_style_nested.marker = ZeroValueint();
    shaped.shape = Constructdim3_(2u, 1u, 1u);
    shaped.tail = int(3);
    uint base = (index * 64u);
    float _e353 = floating_one.x;
    observations.Store(base*4, asuint(asuint(_e353)));
    float _e358 = floating_two.x;
    observations.Store(uint((base + 1u))*4, asuint(asuint(_e358)));
    float _e365 = floating_three.x;
    observations.Store(uint((base + 2u))*4, asuint(asuint(_e365)));
    float _e372 = floating_four.x;
    observations.Store(uint((base + 3u))*4, asuint(asuint(_e372)));
    int _e379 = signed_one.x;
    observations.Store(uint((base + 4u))*4, asuint(uint(_e379)));
    int _e386 = signed_two.x;
    observations.Store(uint((base + 5u))*4, asuint(uint(_e386)));
    int _e393 = signed_three.x;
    observations.Store(uint((base + 6u))*4, asuint(uint(_e393)));
    int _e400 = signed_four.x;
    observations.Store(uint((base + 7u))*4, asuint(uint(_e400)));
    uint _e407 = unsigned_one.x;
    observations.Store(uint((base + 8u))*4, asuint(_e407));
    uint _e413 = unsigned_two.x;
    observations.Store(uint((base + 9u))*4, asuint(_e413));
    uint _e419 = unsigned_three.x;
    observations.Store(uint((base + 10u))*4, asuint(_e419));
    uint _e425 = unsigned_four.x;
    observations.Store(uint((base + 11u))*4, asuint(_e425));
    int16_t _e431 = half_one.x;
    observations.Store(uint((base + 12u))*4, asuint(uint(_e431)));
    int16_t _e438 = half_two.x;
    observations.Store(uint((base + 13u))*4, asuint(uint(_e438)));
    int16_t _e445 = half_three.x;
    observations.Store(uint((base + 14u))*4, asuint(uint(_e445)));
    int16_t _e452 = half_four.x;
    observations.Store(uint((base + 15u))*4, asuint(uint(_e452)));
    uint16_t _e459 = unsigned_half_one.x;
    observations.Store(uint((base + 16u))*4, asuint(uint(_e459)));
    uint16_t _e466 = unsigned_half_two.x;
    observations.Store(uint((base + 17u))*4, asuint(uint(_e466)));
    uint16_t _e473 = unsigned_half_three.x;
    observations.Store(uint((base + 18u))*4, asuint(uint(_e473)));
    uint16_t _e480 = unsigned_half_four.x;
    observations.Store(uint((base + 19u))*4, asuint(uint(_e480)));
    float _e488 = floating_four.y;
    float _e489 = floating_four.z;
    float _e492 = floating_four.w;
    int _e497 = signed_four.y;
    int _e498 = signed_four.z;
    int _e501 = signed_four.w;
    uint _e506 = unsigned_four.y;
    uint _e509 = unsigned_four.z;
    uint _e512 = unsigned_four.w;
    int16_t _e516 = half_four.y;
    int16_t _e518 = half_four.z;
    int16_t _e522 = half_four.w;
    uint16_t _e529 = unsigned_half_four.y;
    uint16_t _e531 = unsigned_half_four.z;
    uint16_t _e535 = unsigned_half_four.w;
    observations.Store(uint((base + 20u))*4, asuint(((((((naga_f2u32(((_e488 + _e489) + _e492)) | uint(asint(asuint(asint(asuint(_e497) + asuint(_e498))) + asuint(_e501)))) | _e506) | _e509) | _e512) | uint(asint(asuint(asint(asuint(int(_e516)) + asuint(int(_e518)))) + asuint(int(_e522))))) | uint(asint(asuint(asint(asuint(int(_e529)) + asuint(int(_e531)))) + asuint(int(_e535)))))));
    int _e545 = self.first;
    observations.Store(uint((base + 21u))*4, asuint(uint(_e545)));
    int _e552 = self.second;
    observations.Store(uint((base + 22u))*4, asuint(uint(_e552)));
    int _e559 = self_vector.x;
    observations.Store(uint((base + 23u))*4, asuint(uint(_e559)));
    int _e566 = self_vector.y;
    observations.Store(uint((base + 24u))*4, asuint(uint(_e566)));
    int16_t _e573 = self_half.w;
    observations.Store(uint((base + 25u))*4, asuint(uint(_e573)));
    int _e581 = captured.pair.first;
    observations.Store(uint((base + 26u))*4, asuint(uint(_e581)));
    int _e589 = captured.pair.second;
    observations.Store(uint((base + 27u))*4, asuint(uint(_e589)));
    int _e596 = captured.marker;
    observations.Store(uint((base + 28u))*4, asuint(uint(_e596)));
    int _e603 = source.first;
    observations.Store(uint((base + 29u))*4, asuint(uint(_e603)));
    int _e612 = packet.values[int(0)];
    observations.Store(uint((base + 30u))*4, asuint(uint(_e612)));
    int _e620 = packet.pair.second;
    observations.Store(uint((base + 31u))*4, asuint(uint(_e620)));
    uint _e627 = shape.y;
    observations.Store(uint((base + 32u))*4, asuint(_e627));
    uint _e633 = shape.z;
    observations.Store(uint((base + 33u))*4, asuint(_e633));
    uint _e640 = empty.x;
    uint _e641 = empty.y;
    uint _e644 = empty.z;
    observations.Store(uint((base + 34u))*4, asuint(((_e640 + _e641) + _e644)));
    int _e650 = checksum;
    observations.Store(uint((base + 35u))*4, asuint(uint(_e650)));
    int _e657 = tagged.second;
    observations.Store(uint((base + 36u))*4, asuint(uint(_e657)));
    int _e664 = truncated.second;
    observations.Store(uint((base + 37u))*4, asuint(uint(_e664)));
    int _e671 = modified.first;
    observations.Store(uint((base + 38u))*4, asuint(uint(_e671)));
    int _e678 = modified.second;
    observations.Store(uint((base + 39u))*4, asuint(uint(_e678)));
    int _e686 = flattened_pair.pair.first;
    observations.Store(uint((base + 40u))*4, asuint(uint(_e686)));
    int _e694 = flattened_pair.pair.second;
    observations.Store(uint((base + 41u))*4, asuint(uint(_e694)));
    int _e701 = flattened_pair.marker;
    observations.Store(uint((base + 42u))*4, asuint(uint(_e701)));
    int _e709 = flattened_single.value.x;
    observations.Store(uint((base + 43u))*4, asuint(uint(_e709)));
    int _e716 = flattened_single.tail;
    observations.Store(uint((base + 44u))*4, asuint(uint(_e716)));
    int _e724 = flattened_vector.value.x;
    observations.Store(uint((base + 45u))*4, asuint(uint(_e724)));
    int _e732 = flattened_vector.value.y;
    observations.Store(uint((base + 46u))*4, asuint(uint(_e732)));
    uint _e739 = flattened_vector.tail;
    observations.Store(uint((base + 47u))*4, asuint(_e739));
    int _e747 = flattened_array.values[int(0)];
    observations.Store(uint((base + 48u))*4, asuint(uint(_e747)));
    int _e756 = flattened_array.values[int(1)];
    observations.Store(uint((base + 49u))*4, asuint(uint(_e756)));
    int _e763 = flattened_array.tail;
    observations.Store(uint((base + 50u))*4, asuint(uint(_e763)));
    int _e772 = flattened_comma.values[int(0)];
    observations.Store(uint((base + 51u))*4, asuint(uint(_e772)));
    int _e781 = flattened_comma.values[int(1)];
    observations.Store(uint((base + 52u))*4, asuint(uint(_e781)));
    int _e788 = flattened_comma.tail;
    observations.Store(uint((base + 53u))*4, asuint(uint(_e788)));
    int _e796 = named_nested.pair.first;
    observations.Store(uint((base + 54u))*4, asuint(uint(_e796)));
    int _e804 = named_nested.pair.second;
    observations.Store(uint((base + 55u))*4, asuint(uint(_e804)));
    int _e811 = named_nested.marker;
    observations.Store(uint((base + 56u))*4, asuint(uint(_e811)));
    int _e819 = c_style_nested.pair.first;
    observations.Store(uint((base + 57u))*4, asuint(uint(_e819)));
    int _e827 = c_style_nested.pair.second;
    observations.Store(uint((base + 58u))*4, asuint(uint(_e827)));
    int _e834 = c_style_nested.marker;
    observations.Store(uint((base + 59u))*4, asuint(uint(_e834)));
    uint _e842 = shaped.shape.x;
    observations.Store(uint((base + 60u))*4, asuint(_e842));
    uint _e849 = shaped.shape.y;
    observations.Store(uint((base + 61u))*4, asuint(_e849));
    uint _e856 = shaped.shape.z;
    observations.Store(uint((base + 62u))*4, asuint(_e856));
    int _e862 = shaped.tail;
    observations.Store(uint((base + 63u))*4, asuint(uint(_e862)));
}
