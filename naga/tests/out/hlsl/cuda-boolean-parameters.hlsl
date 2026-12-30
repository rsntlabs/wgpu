struct type_3 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

cbuffer enabled_1 : register(b0) { type_3 enabled_1; }
cbuffer frozen : register(b1) { type_3 frozen; }
RWByteAddressBuffer output : register(u2);

int flag_overload(bool value)
{
    int local_1 = (int)0;

    if (value) {
        local_1 = int(31);
    } else {
        local_1 = int(17);
    }
    int _e6 = local_1;
    return _e6;
}

int ZeroValueint() {
    return (int)0;
}

[numthreads(4, 1, 1)]
void boolean_parameters(uint3 threadIdx : SV_GroupThreadID)
{
    bool enabled = (bool)0;
    int local = (int)0;

    uint _e3 = enabled_1.value;
    enabled = ((_e3 & 255u) != 0u);
    uint _e11 = frozen.value;
    bool frozen_1 = ((_e11 & 255u) != 0u);
    uint index = (4u + (threadIdx.x * 8u));
    bool original = enabled;
    bool _e22 = enabled;
    output.Store(index*4, asuint(uint(_e22)));
    bool _e26 = enabled;
    const int _e27 = flag_overload(_e26);
    output.Store(uint((index + 1u))*4, asuint(uint(_e27)));
    bool _e33 = enabled;
    enabled = !(_e33);
    bool _e35 = enabled;
    output.Store(uint((index + 2u))*4, asuint(uint(_e35)));
    bool _e41 = enabled;
    const int _e42 = flag_overload(_e41);
    output.Store(uint((index + 3u))*4, asuint(uint(_e42)));
    output.Store(uint((index + 4u))*4, asuint(uint(frozen_1)));
    local = ZeroValueint();
    if (frozen_1) {
        local = int(7);
    } else {
        local = int(9);
    }
    int _e60 = local;
    output.Store(uint((index + 5u))*4, asuint(uint(_e60)));
    const int _e66 = flag_overload(original);
    output.Store(uint((index + 6u))*4, asuint(uint(_e66)));
    bool _e72 = enabled;
    output.Store(uint((index + 7u))*4, asuint(uint((int(_e72) != int(frozen_1)))));
}
