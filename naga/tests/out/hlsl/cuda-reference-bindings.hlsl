struct Record_cuda_record_0_ {
    int value;
    int samples[2];
};

RWByteAddressBuffer out_ : register(u0);

int adjust(int value_1)
{
    int value_2 = (int)0;

    value_2 = value_1;
    int _e2 = value_2;
    value_2 = asint(asuint(_e2) + asuint(int(2)));
    int _e5 = value_2;
    return _e5;
}

int ZeroValueint() {
    return (int)0;
}

uint naga_f2u32(float value) {
    return uint(clamp(value, 0.0, 4294967000.0));
}

int naga_f2i32(float value) {
    return int(clamp(value, -2147483600.0, 2147483500.0));
}

[numthreads(1, 1, 1)]
void reference_bindings()
{
    int value = (int)0;
    int left = (int)0;
    int right = (int)0;
    int source = (int)0;
    int uninitialized = (int)0;
    int original = (int)0;
    int replacement = (int)0;
    int local = (int)0;
    float local_1 = (float)0;
    int local_2 = (int)0;
    int updated = (int)0;
    int comma_left = (int)0;
    int comma_right = (int)0;
    int counter = (int)0;
    bool enabled = (bool)0;
    uint bits = (uint)0;
    float floating = (float)0;
    Record_cuda_record_0_ record = (Record_cuda_record_0_)0;

    value = int(1);
    value = int(5);
    int _e3 = value;
    value = asint(asuint(_e3) + asuint(int(2)));
    int _e6 = value;
    int _e7 = value;
    value = asint(asuint(_e7) + asuint(_e6));
    int _e9 = value;
    out_.Store(uint(int(0))*4, asuint(uint(_e9)));
    int _e15 = value;
    out_.Store(uint(int(1))*4, asuint(uint(_e15)));
    int _e20 = value;
    out_.Store(uint(int(2))*4, asuint(uint(_e20)));
    left = int(1);
    right = int(2);
    left = int(5);
    int _e30 = right;
    right = asint(asuint(_e30) + asuint(int(2)));
    int _e33 = right;
    int _e34 = left;
    left = asint(asuint(_e34) + asuint(_e33));
    int _e36 = left;
    out_.Store(uint(int(3))*4, asuint(uint(_e36)));
    int _e41 = right;
    out_.Store(uint(int(4))*4, asuint(uint(_e41)));
    source = int(3);
    int _e48 = source;
    source = int(9);
    out_.Store(uint(int(5))*4, asuint(naga_f2u32(float(_e48))));
    int _e55 = source;
    out_.Store(uint(int(6))*4, asuint(uint(_e55)));
    int _e60 = source;
    out_.Store(uint(int(7))*4, asuint(uint(_e60)));
    uninitialized = int(7);
    int _e69 = uninitialized;
    out_.Store(uint(int(8))*4, asuint(uint(_e69)));
    original = int(2);
    replacement = int(8);
    int _e76 = replacement;
    original = _e76;
    replacement = int(10);
    int _e78 = original;
    out_.Store(uint(int(9))*4, asuint(uint(_e78)));
    int _e83 = original;
    out_.Store(uint(int(10))*4, asuint(uint(_e83)));
    int _e88 = replacement;
    out_.Store(uint(int(11))*4, asuint(uint(_e88)));
    local = ZeroValueint();
    local_1 = 1.5;
    local_2 = naga_f2i32(3.75);
    int _e100 = local;
    out_.Store(uint(int(12))*4, asuint(uint(_e100)));
    float _e105 = local_1;
    out_.Store(uint(int(13))*4, asuint(asuint(_e105)));
    int _e110 = local_2;
    out_.Store(uint(int(14))*4, asuint(uint(_e110)));
    updated = int(1);
    int _e117 = updated;
    updated = asint(asuint(_e117) + asuint(int(1)));
    int _e120 = updated;
    updated = asint(asuint(_e120) + asuint(int(3)));
    int _e123 = updated;
    out_.Store(uint(int(15))*4, asuint(uint(_e123)));
    updated = int(9);
    int _e129 = updated;
    updated = asint(asuint(_e129) + asuint(int(2)));
    int _e132 = updated;
    out_.Store(uint(int(16))*4, asuint(uint(_e132)));
    comma_left = int(3);
    comma_right = int(4);
    counter = int(0);
    int _e143 = counter;
    counter = asint(asuint(_e143) + asuint(int(1)));
    int _e146 = comma_right;
    comma_right = asint(asuint(_e146) + asuint(int(5)));
    int _e149 = comma_left;
    out_.Store(uint(int(17))*4, asuint(uint(_e149)));
    int _e154 = comma_right;
    out_.Store(uint(int(18))*4, asuint(uint(_e154)));
    int _e159 = counter;
    out_.Store(uint(int(19))*4, asuint(uint(_e159)));
    enabled = false;
    enabled = true;
    bool _e167 = enabled;
    out_.Store(uint(int(20))*4, asuint(uint(_e167)));
    bits = 4294901760u;
    uint _e174 = bits;
    bits = (_e174 + 3u);
    uint _e177 = bits;
    out_.Store(uint(int(21))*4, asuint(_e177));
    floating = 2.0;
    float _e183 = floating;
    floating = (_e183 * 0.5);
    float _e186 = floating;
    out_.Store(uint(int(22))*4, asuint(asuint(_e186)));
    record.value = int(10);
    record.samples[0] = int(2);
    record.samples[1] = int(3);
    int _e200 = record.value;
    const int _e201 = adjust(_e200);
    record.value = _e201;
    int _e204 = record.value;
    out_.Store(uint(int(23))*4, asuint(uint(_e204)));
}
