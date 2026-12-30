RWByteAddressBuffer output : register(u0);

typedef int ret_ZeroValuearray3_int_[3];
ret_ZeroValuearray3_int_ ZeroValuearray3_int_() {
    return (int[3])0;
}

[numthreads(4, 1, 1)]
void void_forms(uint3 threadIdx : SV_GroupThreadID)
{
    int value = (int)0;
    int index = (int)0;
    uint local = (uint)0;
    uint local_1 = (uint)0;
    int Count = (int)0;
    int array[3] = (int[3])0;

    uint lane = threadIdx.x;
    uint base = (4u + (lane * 6u));
    value = int(lane);
    int _e8 = value;
    value = asint(asuint(_e8) + asuint(int(1)));
    int _e11 = value;
    value = asint(asuint(_e11) + asuint(int(1)));
    int _e14 = value;
    output.Store(base*4, asuint(_e14));
    int _e17 = value;
    value = asint(asuint(_e17) + asuint(int(1)));
    int _e20 = value;
    value = asint(asuint(_e20) + asuint(int(1)));
    int _e23 = value;
    output.Store(uint((base + 1u))*4, asuint(_e23));
    if (((lane & 1u) == 0u)) {
        int _e32 = value;
        value = asint(asuint(_e32) + asuint(int(3)));
    } else {
        int _e35 = value;
        value = asint(asuint(_e35) + asuint(int(7)));
    }
    int _e38 = value;
    output.Store(uint((base + 2u))*4, asuint(_e38));
    int _e43 = value;
    value = asint(asuint(_e43) + asuint(int(1)));
    int _e46 = value;
    value = asint(asuint(_e46) + asuint(int(1)));
    int _e49 = value;
    output.Store(uint((base + 3u))*4, asuint(_e49));
    index = int(0);
    int _e56 = index;
    index = asint(asuint(_e56) + asuint(int(1)));
    local = uint(_e56);
    int _e61 = index;
    index = asint(asuint(_e61) + asuint(int(1)));
    local_1 = uint(_e61);
    int _e66 = index;
    output.Store(uint((base + 4u))*4, asuint(_e66));
    Count = int(3);
    array = ZeroValuearray3_int_();
    int _e77 = array[int(2)];
    output.Store(uint((base + 5u))*4, asuint(_e77));
}
