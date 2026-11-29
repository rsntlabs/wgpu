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

layout(set = 0, binding = 0, std430) readonly buffer _11_10
{
    int64_t _m0[];
} _10;

layout(set = 0, binding = 1, std430) readonly buffer _14_13
{
    uint64_t _m0[];
} _13;

layout(set = 0, binding = 2, std430) buffer _17_16
{
    uint64_t _m0[];
} _16;

layout(set = 0, binding = 3, std140) uniform _20_19
{
    _8 _m0;
} _19;

uint _24(int64_t _23)
{
    return 1u;
}

uint _30(uint64_t _29)
{
    return 2u;
}

uint _36(int64_t _35)
{
    return 3u;
}

uint _41(uint64_t _40)
{
    return 4u;
}

void main()
{
    uint _81 = 0u;
    uint _75 = 0u;
    uint _68 = 0u;
    uint _83 = 0u;
    uint _77 = 0u;
    uint _71 = 0u;
    uint _79 = 0u;
    uint _73 = 0u;
    uint _92 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_92 >= _19._m0._m0)
    {
        return;
    }
    _68 = _92;
    uint _97 = _68;
    _68 = _97 + uint(1);
    int64_t _102 = _10._m0[_97];
    uint64_t _105 = _13._m0[_92];
    uint _107 = 2u + (_92 * 8u);
    _16._m0[_107] = uint64_t(_102);
    _71 = _107 + 1u;
    _16._m0[_71] = _105;
    _73 = _107 + 2u;
    _16._m0[_73] = uint64_t(_24(_102));
    _75 = _107 + 3u;
    _16._m0[_75] = uint64_t(_30(_105));
    _77 = _107 + 4u;
    _16._m0[_77] = uint64_t(_36(_102));
    _79 = _107 + 5u;
    _16._m0[_79] = uint64_t(_41(_105));
    _81 = _107 + 6u;
    _16._m0[_81] = uint64_t(_102 < ((((-9223372036854775807l) - 1l) + 9223372036854775807l) + 1l));
    _83 = _107 + 7u;
    _16._m0[_83] = uint64_t(_68);
}

