struct Record_cuda_record_0_ {
    int16_t signed_value;
    uint16_t unsigned_value;
    uint wide;
    int16_t tail;
    uint16_t tag;
};

struct type_6 {
    uint16_t value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
RWByteAddressBuffer observations : register(u2);
cbuffer count : register(b3) { type_6 count; }

int promoted(int value)
{
    return int(31);
}

int exact(int16_t value_1)
{
    return int(41);
}

int exact_1(uint16_t value_2)
{
    return int(43);
}

int16_t identity_short(int16_t value_3)
{
    return value_3;
}

uint16_t identity_unsigned_u0020_short(uint16_t value_4)
{
    return value_4;
}

int signed_type_u002d_1_()
{
    const int _e1 = exact(int16_t(-1));
    return _e1;
}

int unsigned_type_65535u()
{
    const int _e1 = exact_1(uint16_t(65535));
    return _e1;
}

int naga_neg(int val) {
    return asint(-asuint(val));
}

int naga_div(int lhs, int rhs) {
    return lhs / (((lhs == int(-2147483647 - 1) & rhs == -1) | (rhs == 0)) ? 1 : rhs);
}

int16_t naga_f2i16(float value) {
    return int16_t(clamp(value, -32768.0, 32767.0));
}

uint16_t naga_f2u16(float value) {
    return uint16_t(clamp(value, 0.0, 65535.0));
}

Record_cuda_record_0_ ConstructRecord_cuda_record_0_(int16_t arg0, uint16_t arg1, uint arg2, int16_t arg3, uint16_t arg4) {
    Record_cuda_record_0_ ret = (Record_cuda_record_0_)0;
    ret.signed_value = arg0;
    ret.unsigned_value = arg1;
    ret.wide = arg2;
    ret.tail = arg3;
    ret.tag = arg4;
    return ret;
}

[numthreads(4, 1, 1)]
void integer16_(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    Record_cuda_record_0_ original = (Record_cuda_record_0_)0;
    Record_cuda_record_0_ result = (Record_cuda_record_0_)0;
    int16_t signed_value = (int16_t)0;
    uint16_t unsigned_value = (uint16_t)0;
    uint local = (uint)0;
    int16_t local_1 = (int16_t)0;

    uint16_t count_1 = count.value;
    uint index = ((blockIdx.x * 4u) + threadIdx.x);
    if ((index >= uint(count_1))) {
        return;
    }
    Record_cuda_record_0_ _e14 = ConstructRecord_cuda_record_0_(input.Load<int16_t>(index*12+0), input.Load<uint16_t>(index*12+2), asuint(input.Load(index*12+4)), input.Load<int16_t>(index*12+8), input.Load<uint16_t>(index*12+10));
    original = _e14;
    Record_cuda_record_0_ _e16 = original;
    result = _e16;
    uint16_t _e20 = original.unsigned_value;
    uint16_t _e22 = original.unsigned_value;
    int promoted_sum = asint(asuint(int(_e20)) + asuint(int(_e22)));
    int16_t _e26 = original.signed_value;
    const int16_t _e27 = identity_short(_e26);
    signed_value = _e27;
    uint16_t _e30 = original.unsigned_value;
    const uint16_t _e31 = identity_unsigned_u0020_short(_e30);
    unsigned_value = _e31;
    int16_t _e33 = signed_value;
    signed_value = int16_t(asint(asuint(int(_e33)) + asuint(int(3))));
    int16_t _e41 = signed_value;
    signed_value = int16_t(naga_div(int(_e41), int(int16_t(naga_neg(int(1))))));
    uint16_t _e48 = unsigned_value;
    unsigned_value = uint16_t(asint(asuint(int(_e48)) + asuint(int(uint16_t(int(1))))));
    uint16_t _e53 = unsigned_value;
    local = uint(int(1));
    uint _e58 = local;
    unsigned_value = uint16_t((int(_e53) << _e58));
    int16_t _e61 = signed_value;
    result.signed_value = naga_f2i16(float(_e61));
    uint16_t _e65 = unsigned_value;
    result.unsigned_value = naga_f2u16(float(_e65));
    result.wide = uint(promoted_sum);
    int16_t _e72 = original.tail;
    result.tail = int16_t(~(int(_e72)));
    uint16_t _e78 = original.tag;
    result.tag = uint16_t(asint(asuint(int(_e78)) + asuint(int(1))));
    Record_cuda_record_0_ _e84 = result;
    {
        Record_cuda_record_0_ _value2 = _e84;
        output.Store(index*12+0, _value2.signed_value);
        output.Store(index*12+2, _value2.unsigned_value);
        output.Store(index*12+4, asuint(_value2.wide));
        output.Store(index*12+8, _value2.tail);
        output.Store(index*12+10, _value2.tag);
    }
    uint base = (index * 16u);
    observations.Store(base*4, asuint(uint(promoted_sum)));
    uint16_t _e93 = original.unsigned_value;
    const int _e95 = promoted(int(_e93));
    observations.Store(uint((base + 1u))*4, asuint(uint(_e95)));
    int16_t _e102 = original.signed_value;
    const int _e103 = exact(_e102);
    observations.Store(uint((base + 2u))*4, asuint(uint(_e103)));
    uint16_t _e110 = original.unsigned_value;
    const int _e111 = exact_1(_e110);
    observations.Store(uint((base + 3u))*4, asuint(uint(_e111)));
    const int _e117 = signed_type_u002d_1_();
    observations.Store(uint((base + 4u))*4, asuint(uint(_e117)));
    const int _e123 = unsigned_type_65535u();
    observations.Store(uint((base + 5u))*4, asuint(uint(_e123)));
    uint16_t _e130 = original.unsigned_value;
    observations.Store(uint((base + 6u))*4, asuint(uint(int(_e130))));
    uint16_t _e138 = original.unsigned_value;
    observations.Store(uint((base + 7u))*4, asuint(uint(naga_neg(int(_e138)))));
    uint16_t _e147 = original.unsigned_value;
    observations.Store(uint((base + 8u))*4, asuint(uint(~(int(_e147)))));
    observations.Store(uint((base + 9u))*4, asuint(uint(naga_div(int(int16_t(naga_neg(int(32768)))), int(int16_t(naga_neg(int(1))))))));
    int16_t _e171 = original.signed_value;
    uint16_t _e173 = original.unsigned_value;
    observations.Store(uint((base + 10u))*4, asuint(uint((int(_e171) < int(_e173)))));
    int16_t _e182 = original.signed_value;
    observations.Store(uint((base + 11u))*4, asuint(uint((uint(_e182) < 1u))));
    int16_t _e192 = result.signed_value;
    observations.Store(uint((base + 12u))*4, asuint(uint(_e192)));
    uint16_t _e199 = result.unsigned_value;
    observations.Store(uint((base + 13u))*4, asuint(uint(_e199)));
    int16_t _e206 = original.tail;
    observations.Store(uint((base + 14u))*4, asuint(uint(_e206)));
    if (((index & 1u) != 0u)) {
        int16_t _e217 = original.signed_value;
        local_1 = _e217;
    } else {
        int16_t _e220 = result.tail;
        local_1 = _e220;
    }
    int16_t _e223 = local_1;
    const int _e224 = exact(_e223);
    observations.Store(uint((base + 15u))*4, asuint(uint(_e224)));
}
