#version 460
#if defined(GL_ARB_gpu_shader_int64)
#extension GL_ARB_gpu_shader_int64 : require
#else
#error No extension available for 64-bit integers.
#endif
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _8
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) readonly buffer _13_12
{
    int64_t _m0[];
} _12;

layout(set = 0, binding = 1, std430) buffer _16_15
{
    uint64_t _m0[];
} _15;

layout(set = 0, binding = 2, std140) uniform _19_18
{
    _8 _m0;
} _18;

uint _23(int64_t _22)
{
    return 1u;
}

uint _29(uint64_t _28)
{
    return 2u;
}

uint _35(int64_t _34)
{
    return 3u;
}

uint _39(uint64_t _38)
{
    return 4u;
}

void main()
{
    uint _123 = 0u;
    uint _116 = 0u;
    uint _110 = 0u;
    uint64_t _104 = 0ul;
    int64_t _98 = 0l;
    uint64_t _91 = 0ul;
    uint _84 = 0u;
    uint _121 = 0u;
    uint _114 = 0u;
    uint _108 = 0u;
    uint _102 = 0u;
    uint _96 = 0u;
    uint _89 = 0u;
    int64_t _81 = 0l;
    uint _125 = 0u;
    int64_t _118[3] = int64_t[](0l, 0l, 0l);
    uint _112 = 0u;
    uint _106 = 0u;
    uint _100 = 0u;
    uint _94 = 0u;
    uint _87 = 0u;
    uint _134 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_134 >= _18._m0._m0)
    {
        return;
    }
    uint _140 = 4u + (_134 * 20u);
    _81 = 9l;
    _81 = _12._m0[_134];
    _15._m0[_140] = uint64_t(_81);
    _81 = (-9223372036854775807l) - 1l;
    _84 = _140 + 1u;
    _15._m0[_84] = uint64_t(_81);
    _81 = 9223372036854775807l;
    _87 = _140 + 2u;
    _15._m0[_87] = uint64_t(_81);
    _81 = 0l;
    _89 = _140 + 3u;
    _15._m0[_89] = uint64_t(_81);
    _91 = 7ul;
    _91 = 18446744073709551615ul;
    _94 = _140 + 4u;
    _15._m0[_94] = _91;
    _91 = 0ul;
    _96 = _140 + 5u;
    _15._m0[_96] = _91;
    _98 = 9l;
    _98 = (-9223372036854775807l) - 1l;
    _100 = _140 + 6u;
    _15._m0[_100] = uint64_t(_98);
    _98 = 0l;
    _102 = _140 + 7u;
    _15._m0[_102] = uint64_t(_98);
    _104 = 7ul;
    _104 = 18446744073709551615ul;
    _106 = _140 + 8u;
    _15._m0[_106] = _104;
    _104 = 0ul;
    _108 = _140 + 9u;
    _15._m0[_108] = _104;
    _81 = 1l;
    _110 = _140 + 10u;
    _15._m0[_110] = uint64_t(_23(_81));
    _91 = 1ul;
    _112 = _140 + 11u;
    _15._m0[_112] = uint64_t(_29(_91));
    _98 = 1l;
    _114 = _140 + 12u;
    _15._m0[_114] = uint64_t(_35(_98));
    _104 = 1ul;
    _116 = _140 + 13u;
    _15._m0[_116] = uint64_t(_39(_104));
    _118[0u] = 9l;
    _118[1u] = 8l;
    _118[2u] = 7l;
    _121 = 0u;
    _121++;
    uint _223 = _121;
    uint _226 = _121;
    _121 = _226 + uint(1);
    _118[_226] = int64_t(uint64_t(_223));
    _123 = _140 + 14u;
    _15._m0[_123] = uint64_t(_121);
    _125 = _140 + 15u;
    _15._m0[_125] = uint64_t(_118[1u]);
}

