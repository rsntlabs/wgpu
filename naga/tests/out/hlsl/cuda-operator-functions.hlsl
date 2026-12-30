struct Record_cuda_record_0_ {
    int value;
    int history[2];
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer out_ : register(u1);

int2 operator_u002b(int2 value)
{
    int2 value_1 = (int2)0;

    value_1 = value;
    int _e3 = value_1.x;
    int _e5 = value_1.y;
    return int2(_e3, _e5);
}

int naga_neg(int val) {
    return asint(-asuint(val));
}

int2 operator_u002d(int2 value_2)
{
    int2 value_3 = (int2)0;

    value_3 = value_2;
    int _e3 = value_3.x;
    int _e6 = value_3.y;
    return int2(naga_neg(_e3), naga_neg(_e6));
}

int2 operator_u007e(int2 value_4)
{
    int2 value_5 = (int2)0;

    value_5 = value_4;
    int _e3 = value_5.x;
    int _e6 = value_5.y;
    return int2(~(_e3), ~(_e6));
}

bool operator_u0021_(int2 value_6)
{
    int2 value_7 = (int2)0;
    bool local_1 = (bool)0;

    value_7 = value_6;
    int _e4 = value_7.x;
    bool _e5 = (_e4 == int(0));
    local_1 = _e5;
    if (_e5) {
        int _e9 = value_7.y;
        local_1 = (_e9 == int(0));
    }
    bool _e11 = local_1;
    return _e11;
}

int operator_u002a(int2 value_8)
{
    int2 value_9 = (int2)0;

    value_9 = value_8;
    int _e4 = value_9.x;
    int _e7 = value_9.y;
    return asint(asuint(asint(asuint(_e4) * asuint(int(10)))) + asuint(_e7));
}

int2 operator_u0026_(int2 value_10)
{
    int2 value_11 = (int2)0;

    value_11 = value_10;
    int _e3 = value_11.y;
    int _e5 = value_11.x;
    return int2(_e3, _e5);
}

int2 operator_u002b_1(int2 left_1, int2 right_1)
{
    int2 left_2 = (int2)0;
    int2 right_2 = (int2)0;

    left_2 = left_1;
    right_2 = right_1;
    int _e6 = left_2.x;
    int _e7 = right_2.x;
    int _e11 = left_2.y;
    int _e12 = right_2.y;
    return int2(asint(asuint(_e6) + asuint(_e7)), asint(asuint(_e11) + asuint(_e12)));
}

int2 operator_u002d_1(int2 left_3, int2 right_3)
{
    int2 left_4 = (int2)0;
    int2 right_4 = (int2)0;

    left_4 = left_3;
    right_4 = right_3;
    int _e6 = left_4.x;
    int _e7 = right_4.x;
    int _e11 = left_4.y;
    int _e12 = right_4.y;
    return int2(asint(asuint(_e6) - asuint(_e7)), asint(asuint(_e11) - asuint(_e12)));
}

int2 operator_u002a_1(int2 left_5, int2 right_5)
{
    int2 left_6 = (int2)0;
    int2 right_6 = (int2)0;

    left_6 = left_5;
    right_6 = right_5;
    int _e6 = left_6.x;
    int _e7 = right_6.x;
    int _e11 = left_6.y;
    int _e12 = right_6.y;
    return int2(asint(asuint(_e6) * asuint(_e7)), asint(asuint(_e11) * asuint(_e12)));
}

int naga_div(int lhs, int rhs) {
    return lhs / (((lhs == int(-2147483647 - 1) & rhs == -1) | (rhs == 0)) ? 1 : rhs);
}

int2 operator_u002f(int2 left_7, int2 right_7)
{
    int2 left_8 = (int2)0;
    int2 right_8 = (int2)0;

    left_8 = left_7;
    right_8 = right_7;
    int _e6 = left_8.x;
    int _e7 = right_8.x;
    int _e11 = left_8.y;
    int _e12 = right_8.y;
    return int2(naga_div(_e6, _e7), naga_div(_e11, _e12));
}

int naga_mod(int lhs, int rhs) {
    int divisor = ((lhs == int(-2147483647 - 1) & rhs == -1) | (rhs == 0)) ? 1 : rhs;
    return lhs - (lhs / divisor) * divisor;
}

int2 operator_u0025_(int2 left_9, int2 right_9)
{
    int2 left_10 = (int2)0;
    int2 right_10 = (int2)0;

    left_10 = left_9;
    right_10 = right_9;
    int _e6 = left_10.x;
    int _e7 = right_10.x;
    int _e11 = left_10.y;
    int _e12 = right_10.y;
    return int2(naga_mod(_e6, _e7), naga_mod(_e11, _e12));
}

int2 operator_u0026_1(int2 left_11, int2 right_11)
{
    int2 left_12 = (int2)0;
    int2 right_12 = (int2)0;

    left_12 = left_11;
    right_12 = right_11;
    int _e6 = left_12.x;
    int _e7 = right_12.x;
    int _e11 = left_12.y;
    int _e12 = right_12.y;
    return int2((_e6 & _e7), (_e11 & _e12));
}

int2 operator_u007c(int2 left_13, int2 right_13)
{
    int2 left_14 = (int2)0;
    int2 right_14 = (int2)0;

    left_14 = left_13;
    right_14 = right_13;
    int _e6 = left_14.x;
    int _e7 = right_14.x;
    int _e11 = left_14.y;
    int _e12 = right_14.y;
    return int2((_e6 | _e7), (_e11 | _e12));
}

int2 operator_u005e(int2 left_15, int2 right_15)
{
    int2 left_16 = (int2)0;
    int2 right_16 = (int2)0;

    left_16 = left_15;
    right_16 = right_15;
    int _e6 = left_16.x;
    int _e7 = right_16.x;
    int _e11 = left_16.y;
    int _e12 = right_16.y;
    return int2((_e6 ^ _e7), (_e11 ^ _e12));
}

int2 operator_(int2 left_17, int2 right_17)
{
    int2 left_18 = (int2)0;
    int2 right_18 = (int2)0;

    left_18 = left_17;
    right_18 = right_17;
    int _e5 = left_18.x;
    int _e7 = right_18.x;
    int _e11 = left_18.y;
    int _e13 = right_18.y;
    return int2((_e5 << uint(_e7)), (_e11 << uint(_e13)));
}

int2 operator_1(int2 left_19, int2 right_19)
{
    int2 left_20 = (int2)0;
    int2 right_20 = (int2)0;

    left_20 = left_19;
    right_20 = right_19;
    int _e5 = left_20.x;
    int _e7 = right_20.x;
    int _e11 = left_20.y;
    int _e13 = right_20.y;
    return int2((_e5 >> uint(_e7)), (_e11 >> uint(_e13)));
}

Record_cuda_record_0_ operator_u002a_2(Record_cuda_record_0_ value_12)
{
    Record_cuda_record_0_ value_13 = (Record_cuda_record_0_)0;

    value_13 = value_12;
    int _e3 = value_13.value;
    value_13.value = asint(asuint(_e3) + asuint(int(1)));
    Record_cuda_record_0_ _e6 = value_13;
    const Record_cuda_record_0_ record_cuda_record_0_ = _e6;
    return record_cuda_record_0_;
}

int operator_u0026_2(Record_cuda_record_0_ value_14)
{
    Record_cuda_record_0_ value_15 = (Record_cuda_record_0_)0;

    value_15 = value_14;
    int _e3 = value_15.value;
    return _e3;
}

Record_cuda_record_0_ operator_u002d_2(Record_cuda_record_0_ value_16)
{
    Record_cuda_record_0_ value_17 = (Record_cuda_record_0_)0;

    value_17 = value_16;
    int _e4 = value_17.value;
    value_17.value = naga_neg(_e4);
    Record_cuda_record_0_ _e6 = value_17;
    const Record_cuda_record_0_ record_cuda_record_0_1 = _e6;
    return record_cuda_record_0_1;
}

Record_cuda_record_0_ operator_u002a_3(Record_cuda_record_0_ value_18, int factor)
{
    Record_cuda_record_0_ value_19 = (Record_cuda_record_0_)0;

    value_19 = value_18;
    int _e4 = value_19.value;
    value_19.value = asint(asuint(_e4) * asuint(factor));
    int _e9 = value_19.history[int(1)];
    value_19.history[int(1)] = asint(asuint(_e9) + asuint(factor));
    Record_cuda_record_0_ _e11 = value_19;
    const Record_cuda_record_0_ record_cuda_record_0_2 = _e11;
    return record_cuda_record_0_2;
}

[numthreads(2, 1, 1)]
void operator_functions(uint3 threadIdx : SV_GroupThreadID)
{
    int2 left = (int2)0;
    int2 right = (int2)0;
    Record_cuda_record_0_ original = (Record_cuda_record_0_)0;
    Record_cuda_record_0_ scaled = (Record_cuda_record_0_)0;
    Record_cuda_record_0_ local = (Record_cuda_record_0_)0;

    uint base = (threadIdx.x * 36u);
    int2 _e8 = asint(input.Load2(uint(threadIdx.x)*8));
    left = _e8;
    right = int2(int(3), int(2));
    int2 _e14 = left;
    const int2 _e15 = operator_u002b(_e14);
    out_.Store(uint((base + 0u))*4, asuint(uint(_e15.x)));
    int2 _e23 = left;
    const int2 _e24 = operator_u002d(_e23);
    out_.Store(uint((base + 1u))*4, asuint(uint(_e24.y)));
    int2 _e31 = left;
    const int2 _e32 = operator_u007e(_e31);
    out_.Store(uint((base + 2u))*4, asuint(uint(_e32.x)));
    int2 _e39 = left;
    const bool _e40 = operator_u0021_(_e39);
    out_.Store(uint((base + 3u))*4, asuint(uint(_e40)));
    int2 _e46 = left;
    const int _e47 = operator_u002a(_e46);
    out_.Store(uint((base + 4u))*4, asuint(uint(_e47)));
    int2 _e53 = left;
    const int2 _e54 = operator_u0026_(_e53);
    out_.Store(uint((base + 5u))*4, asuint(uint(_e54.x)));
    int2 _e61 = left;
    int2 _e62 = right;
    const int2 _e63 = operator_u002b_1(_e61, _e62);
    out_.Store(uint((base + 6u))*4, asuint(uint(_e63.x)));
    int2 _e70 = left;
    int2 _e71 = right;
    const int2 _e72 = operator_u002d_1(_e70, _e71);
    out_.Store(uint((base + 7u))*4, asuint(uint(_e72.y)));
    int2 _e79 = left;
    int2 _e80 = right;
    const int2 _e81 = operator_u002a_1(_e79, _e80);
    out_.Store(uint((base + 8u))*4, asuint(uint(_e81.x)));
    int2 _e88 = left;
    int2 _e89 = right;
    const int2 _e90 = operator_u002f(_e88, _e89);
    out_.Store(uint((base + 9u))*4, asuint(uint(_e90.y)));
    int2 _e97 = left;
    int2 _e98 = right;
    const int2 _e99 = operator_u0025_(_e97, _e98);
    out_.Store(uint((base + 10u))*4, asuint(uint(_e99.y)));
    int2 _e106 = left;
    int2 _e107 = right;
    const int2 _e108 = operator_u0026_1(_e106, _e107);
    out_.Store(uint((base + 11u))*4, asuint(uint(_e108.x)));
    int2 _e115 = left;
    int2 _e116 = right;
    const int2 _e117 = operator_u007c(_e115, _e116);
    out_.Store(uint((base + 12u))*4, asuint(uint(_e117.y)));
    int2 _e124 = left;
    int2 _e125 = right;
    const int2 _e126 = operator_u005e(_e124, _e125);
    out_.Store(uint((base + 13u))*4, asuint(uint(_e126.x)));
    int2 _e133 = left;
    int2 _e134 = right;
    const int2 _e135 = operator_(_e133, _e134);
    out_.Store(uint((base + 14u))*4, asuint(uint(_e135.x)));
    int2 _e142 = left;
    int2 _e143 = right;
    const int2 _e144 = operator_1(_e142, _e143);
    out_.Store(uint((base + 15u))*4, asuint(uint(_e144.y)));
    int2 _e151 = left;
    const int2 _e152 = operator_u002b(_e151);
    out_.Store(uint((base + 16u))*4, asuint(uint(_e152.y)));
    int2 _e159 = left;
    int2 _e160 = right;
    const int2 _e161 = operator_u002d_1(_e159, _e160);
    out_.Store(uint((base + 17u))*4, asuint(uint(_e161.x)));
    int2 _e168 = left;
    const int _e169 = operator_u002a(_e168);
    out_.Store(uint((base + 18u))*4, asuint(uint(_e169)));
    int2 _e175 = left;
    int2 _e176 = right;
    const int2 _e177 = operator_u0026_1(_e175, _e176);
    out_.Store(uint((base + 19u))*4, asuint(uint(_e177.y)));
    int2 _e184 = left;
    const int2 _e185 = operator_u0026_(_e184);
    const int _e186 = operator_u002a(_e185);
    out_.Store(uint((base + 20u))*4, asuint(uint(_e186)));
    int2 _e192 = left;
    const int2 _e193 = operator_u0026_(_e192);
    const int2 _e194 = operator_u0026_(_e193);
    out_.Store(uint((base + 21u))*4, asuint(uint(_e194.x)));
    int2 _e201 = left;
    int2 _e202 = right;
    int2 _e203 = right;
    const int2 _e204 = operator_u002a_1(_e202, _e203);
    const int2 _e205 = operator_u002b_1(_e201, _e204);
    out_.Store(uint((base + 22u))*4, asuint(uint(_e205.x)));
    int2 _e212 = left;
    int2 _e213 = right;
    const int2 _e217 = operator_u002b_1(_e213, int2(int(1), int(1)));
    const int2 _e218 = operator_(_e212, _e217);
    out_.Store(uint((base + 23u))*4, asuint(uint(_e218.x)));
    int2 _e225 = left;
    int2 _e226 = right;
    const int2 _e230 = operator_u0026_1(_e226, int2(int(1), int(1)));
    const int2 _e231 = operator_u007c(_e225, _e230);
    out_.Store(uint((base + 24u))*4, asuint(uint(_e231.y)));
    int2 _e238 = left;
    int2 _e239 = right;
    const int2 _e240 = operator_u002d_1(_e238, _e239);
    int2 _e241 = right;
    const int2 _e242 = operator_u002d_1(_e240, _e241);
    out_.Store(uint((base + 25u))*4, asuint(uint(_e242.x)));
    original.value = int(9);
    original.history[0] = int(1);
    original.history[1] = int(2);
    Record_cuda_record_0_ _e257 = original;
    const Record_cuda_record_0_ _e259 = operator_u002a_3(_e257, int(3));
    scaled = _e259;
    local.value = int(9);
    local.history[0] = int(1);
    local.history[1] = int(2);
    Record_cuda_record_0_ _e269 = local;
    const int _e270 = operator_u0026_2(_e269);
    out_.Store(uint((base + 26u))*4, asuint(uint(_e270)));
    Record_cuda_record_0_ _e276 = original;
    const Record_cuda_record_0_ _e277 = operator_u002a_2(_e276);
    const int _e278 = operator_u0026_2(_e277);
    out_.Store(uint((base + 27u))*4, asuint(uint(_e278)));
    int _e285 = scaled.value;
    out_.Store(uint((base + 28u))*4, asuint(uint(_e285)));
    int _e294 = scaled.history[int(1)];
    out_.Store(uint((base + 29u))*4, asuint(uint(_e294)));
    int _e301 = original.value;
    out_.Store(uint((base + 30u))*4, asuint(uint(_e301)));
    int _e310 = original.history[int(1)];
    out_.Store(uint((base + 31u))*4, asuint(uint(_e310)));
    Record_cuda_record_0_ _e316 = original;
    const Record_cuda_record_0_ _e317 = operator_u002d_2(_e316);
    out_.Store(uint((base + 32u))*4, asuint(uint(_e317.value)));
    Record_cuda_record_0_ _e324 = original;
    const Record_cuda_record_0_ _e326 = operator_u002a_3(_e324, int(2));
    out_.Store(uint((base + 33u))*4, asuint(uint(_e326.value)));
    Record_cuda_record_0_ _e333 = original;
    const Record_cuda_record_0_ _e334 = operator_u002a_2(_e333);
    const int _e335 = operator_u0026_2(_e334);
    out_.Store(uint((base + 34u))*4, asuint(uint(_e335)));
    const bool _e344 = operator_u0021_(int2(int(0), int(0)));
    out_.Store(uint((base + 35u))*4, asuint(uint(_e344)));
}
