struct Sample_cuda_record_0_ {
    int value;
    int payload_[2];
};

RWByteAddressBuffer out_ : register(u0);

Sample_cuda_record_0_ operator_u0026_u0026_(Sample_cuda_record_0_ left_1, Sample_cuda_record_0_ right_1)
{
    Sample_cuda_record_0_ left_2 = (Sample_cuda_record_0_)0;
    Sample_cuda_record_0_ right_2 = (Sample_cuda_record_0_)0;

    left_2 = left_1;
    right_2 = right_1;
    int _e7 = left_2.value;
    int _e10 = right_2.value;
    left_2.value = asint(asuint(asint(asuint(_e7) * asuint(int(10)))) + asuint(_e10));
    int _e18 = right_2.payload_[int(0)];
    int _e19 = left_2.payload_[int(1)];
    left_2.payload_[int(1)] = asint(asuint(_e19) + asuint(_e18));
    Sample_cuda_record_0_ _e21 = left_2;
    const Sample_cuda_record_0_ sample_cuda_record_0_ = _e21;
    return sample_cuda_record_0_;
}

Sample_cuda_record_0_ operator_u007c_u007c(Sample_cuda_record_0_ left_3, Sample_cuda_record_0_ right_3)
{
    Sample_cuda_record_0_ left_4 = (Sample_cuda_record_0_)0;
    Sample_cuda_record_0_ right_4 = (Sample_cuda_record_0_)0;

    left_4 = left_3;
    right_4 = right_3;
    int _e7 = left_4.value;
    int _e10 = right_4.value;
    left_4.value = asint(asuint(asint(asuint(_e7) * asuint(int(100)))) + asuint(_e10));
    int _e18 = right_4.payload_[int(1)];
    int _e19 = left_4.payload_[int(0)];
    left_4.payload_[int(0)] = asint(asuint(_e19) + asuint(_e18));
    Sample_cuda_record_0_ _e21 = left_4;
    const Sample_cuda_record_0_ sample_cuda_record_0_1 = _e21;
    return sample_cuda_record_0_1;
}

int operator_u0026_u0026_1(Sample_cuda_record_0_ left_5, int right_5)
{
    Sample_cuda_record_0_ left_6 = (Sample_cuda_record_0_)0;

    left_6 = left_5;
    int _e4 = left_6.value;
    return asint(asuint(asint(asuint(_e4) * asuint(int(10)))) + asuint(right_5));
}

int operator_u007c_u007c_1(int left_7, Sample_cuda_record_0_ right_6)
{
    Sample_cuda_record_0_ right_7 = (Sample_cuda_record_0_)0;

    right_7 = right_6;
    int _e6 = right_7.value;
    return asint(asuint(asint(asuint(left_7) * asuint(int(100)))) + asuint(_e6));
}

int2 operator_u0026_u0026_2(int2 left_8, int2 right_8)
{
    int2 left_9 = (int2)0;
    int2 right_9 = (int2)0;

    left_9 = left_8;
    right_9 = right_8;
    int _e6 = left_9.x;
    int _e9 = right_9.x;
    int _e13 = left_9.y;
    int _e16 = right_9.y;
    return int2(asint(asuint(asint(asuint(_e6) * asuint(int(10)))) + asuint(_e9)), asint(asuint(asint(asuint(_e13) * asuint(int(10)))) + asuint(_e16)));
}

int2 operator_u007c_u007c_2(int2 left_10, int2 right_10)
{
    int2 left_11 = (int2)0;
    int2 right_11 = (int2)0;

    left_11 = left_10;
    right_11 = right_10;
    int _e6 = left_11.x;
    int _e9 = right_11.x;
    int _e13 = left_11.y;
    int _e16 = right_11.y;
    return int2(asint(asuint(asint(asuint(_e6) * asuint(int(100)))) + asuint(_e9)), asint(asuint(asint(asuint(_e13) * asuint(int(100)))) + asuint(_e16)));
}

[numthreads(2, 1, 1)]
void logical_operators(uint3 threadIdx : SV_GroupThreadID)
{
    Sample_cuda_record_0_ left = (Sample_cuda_record_0_)0;
    Sample_cuda_record_0_ right = (Sample_cuda_record_0_)0;
    Sample_cuda_record_0_ both = (Sample_cuda_record_0_)0;
    Sample_cuda_record_0_ either = (Sample_cuda_record_0_)0;
    int2 first = (int2)0;
    int2 second = (int2)0;
    Sample_cuda_record_0_ local = (Sample_cuda_record_0_)0;
    Sample_cuda_record_0_ local_1 = (Sample_cuda_record_0_)0;
    int counter = (int)0;
    Sample_cuda_record_0_ evaluated = (Sample_cuda_record_0_)0;
    Sample_cuda_record_0_ local_2 = (Sample_cuda_record_0_)0;
    Sample_cuda_record_0_ local_3 = (Sample_cuda_record_0_)0;
    bool local_4 = (bool)0;
    bool local_5 = (bool)0;
    bool local_6 = (bool)0;
    bool local_7 = (bool)0;

    uint base = (threadIdx.x * 24u);
    left.value = int(2);
    left.payload_[0] = int(3);
    left.payload_[1] = int(4);
    right.value = int(5);
    right.payload_[0] = int(6);
    right.payload_[1] = int(7);
    Sample_cuda_record_0_ _e20 = left;
    Sample_cuda_record_0_ _e21 = right;
    const Sample_cuda_record_0_ _e22 = operator_u0026_u0026_(_e20, _e21);
    both = _e22;
    Sample_cuda_record_0_ _e24 = left;
    Sample_cuda_record_0_ _e25 = right;
    const Sample_cuda_record_0_ _e26 = operator_u007c_u007c(_e24, _e25);
    either = _e26;
    int _e29 = both.value;
    out_.Store(uint((base + 0u))*4, asuint(uint(_e29)));
    int _e39 = both.payload_[int(1)];
    out_.Store(uint((base + 1u))*4, asuint(uint(_e39)));
    int _e46 = either.value;
    out_.Store(uint((base + 2u))*4, asuint(uint(_e46)));
    int _e55 = either.payload_[int(0)];
    out_.Store(uint((base + 3u))*4, asuint(uint(_e55)));
    int _e62 = left.value;
    out_.Store(uint((base + 4u))*4, asuint(uint(_e62)));
    int _e71 = left.payload_[int(1)];
    out_.Store(uint((base + 5u))*4, asuint(uint(_e71)));
    Sample_cuda_record_0_ _e77 = left;
    const int _e79 = operator_u0026_u0026_1(_e77, int(9));
    out_.Store(uint((base + 6u))*4, asuint(uint(_e79)));
    Sample_cuda_record_0_ _e85 = right;
    const int _e87 = operator_u007c_u007c_1(int(0), _e85);
    out_.Store(uint((base + 7u))*4, asuint(uint(_e87)));
    Sample_cuda_record_0_ _e93 = left;
    Sample_cuda_record_0_ _e94 = right;
    const Sample_cuda_record_0_ _e95 = operator_u0026_u0026_(_e93, _e94);
    out_.Store(uint((base + 8u))*4, asuint(uint(_e95.value)));
    Sample_cuda_record_0_ _e102 = left;
    Sample_cuda_record_0_ _e103 = right;
    const Sample_cuda_record_0_ _e104 = operator_u007c_u007c(_e102, _e103);
    out_.Store(uint((base + 9u))*4, asuint(uint(_e104.payload_[int(0)])));
    first = int2(int(2), int(3));
    second = int2(int(4), int(5));
    int2 _e121 = first;
    int2 _e122 = second;
    const int2 _e123 = operator_u0026_u0026_2(_e121, _e122);
    out_.Store(uint((base + 10u))*4, asuint(uint(_e123.x)));
    int2 _e130 = first;
    int2 _e131 = second;
    const int2 _e132 = operator_u007c_u007c_2(_e130, _e131);
    out_.Store(uint((base + 11u))*4, asuint(uint(_e132.y)));
    int2 _e139 = first;
    int2 _e140 = second;
    const int2 _e141 = operator_u0026_u0026_2(_e139, _e140);
    int2 _e142 = first;
    const int2 _e143 = operator_u0026_u0026_2(_e141, _e142);
    out_.Store(uint((base + 12u))*4, asuint(uint(_e143.x)));
    int2 _e150 = first;
    int2 _e151 = second;
    int2 _e152 = first;
    const int2 _e153 = operator_u0026_u0026_2(_e151, _e152);
    const int2 _e154 = operator_u007c_u007c_2(_e150, _e153);
    out_.Store(uint((base + 13u))*4, asuint(uint(_e154.y)));
    int2 _e161 = first;
    int2 _e162 = second;
    const int2 _e163 = operator_u007c_u007c_2(_e161, _e162);
    int2 _e164 = first;
    const int2 _e165 = operator_u0026_u0026_2(_e163, _e164);
    out_.Store(uint((base + 14u))*4, asuint(uint(_e165.x)));
    if (true) {
        Sample_cuda_record_0_ _e173 = left;
        local = _e173;
    } else {
        Sample_cuda_record_0_ _e175 = right;
        local = _e175;
    }
    Sample_cuda_record_0_ _e178 = local;
    const int _e180 = operator_u0026_u0026_1(_e178, int(1));
    out_.Store(uint((base + 15u))*4, asuint(uint(_e180)));
    if (true) {
        Sample_cuda_record_0_ _e187 = left;
        Sample_cuda_record_0_ _e188 = right;
        const Sample_cuda_record_0_ _e189 = operator_u0026_u0026_(_e187, _e188);
        local_1 = _e189;
    } else {
        Sample_cuda_record_0_ _e191 = right;
        Sample_cuda_record_0_ _e192 = left;
        const Sample_cuda_record_0_ _e193 = operator_u007c_u007c(_e191, _e192);
        local_1 = _e193;
    }
    Sample_cuda_record_0_ _e196 = local_1;
    out_.Store(uint((base + 16u))*4, asuint(uint(_e196.value)));
    counter = int(0);
    if (false) {
        int _e206 = counter;
        counter = asint(asuint(_e206) + asuint(int(1)));
        local_2.value = _e206;
        local_2.payload_[0] = int(1);
        local_2.payload_[1] = int(2);
        Sample_cuda_record_0_ _e216 = local_2;
        Sample_cuda_record_0_ _e217 = right;
        const Sample_cuda_record_0_ _e218 = operator_u0026_u0026_(_e216, _e217);
        evaluated = _e218;
    } else {
        Sample_cuda_record_0_ _e220 = left;
        int _e221 = counter;
        counter = asint(asuint(_e221) + asuint(int(1)));
        local_3.value = _e221;
        local_3.payload_[0] = int(1);
        local_3.payload_[1] = int(2);
        Sample_cuda_record_0_ _e231 = local_3;
        const Sample_cuda_record_0_ _e232 = operator_u007c_u007c(_e220, _e231);
        evaluated = _e232;
    }
    int _e236 = evaluated.value;
    out_.Store(uint((base + 17u))*4, asuint(uint(_e236)));
    int _e242 = counter;
    out_.Store(uint((base + 18u))*4, asuint(uint(_e242)));
    local_4 = false;
    if (false) {
        Sample_cuda_record_0_ _e250 = left;
        Sample_cuda_record_0_ _e251 = right;
        const Sample_cuda_record_0_ _e252 = operator_u0026_u0026_(_e250, _e251);
        local_4 = (_e252.value != int(0));
    }
    bool _e256 = local_4;
    out_.Store(uint((base + 19u))*4, asuint(uint(_e256)));
    local_5 = true;
    if (true) {
    } else {
        Sample_cuda_record_0_ _e264 = left;
        Sample_cuda_record_0_ _e265 = right;
        const Sample_cuda_record_0_ _e266 = operator_u007c_u007c(_e264, _e265);
        local_5 = (_e266.value != int(0));
    }
    bool _e270 = local_5;
    out_.Store(uint((base + 20u))*4, asuint(uint(_e270)));
    bool _e278 = (int(2) != int(0));
    local_6 = _e278;
    if (_e278) {
        local_6 = (int(3) != int(0));
    }
    bool _e283 = local_6;
    out_.Store(uint((base + 21u))*4, asuint(uint(_e283)));
    bool _e291 = (int(0) != int(0));
    local_7 = _e291;
    if (_e291) {
    } else {
        local_7 = (int(4) != int(0));
    }
    bool _e296 = local_7;
    out_.Store(uint((base + 22u))*4, asuint(uint(_e296)));
    out_.Store(uint((base + 23u))*4, asuint(threadIdx.x));
}
