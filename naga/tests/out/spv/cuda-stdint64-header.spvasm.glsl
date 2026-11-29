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
    uint _80 = 0u;
    uint _74 = 0u;
    uint _67 = 0u;
    uint _82 = 0u;
    uint _76 = 0u;
    uint _70 = 0u;
    uint _78 = 0u;
    uint _72 = 0u;
    uint _91 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_91 >= _19._m0._m0)
    {
        return;
    }
    _67 = _91;
    uint _96 = _67;
    _67 = _96 + uint(1);
    int64_t _101 = _10._m0[_96];
    uint64_t _104 = _13._m0[_91];
    uint _106 = 2u + (_91 * 8u);
    _16._m0[_106] = uint64_t(_101);
    _70 = _106 + 1u;
    _16._m0[_70] = _104;
    _72 = _106 + 2u;
    _16._m0[_72] = uint64_t(_24(_101));
    _74 = _106 + 3u;
    _16._m0[_74] = uint64_t(_30(_104));
    _76 = _106 + 4u;
    _16._m0[_76] = uint64_t(_36(_101));
    _78 = _106 + 5u;
    _16._m0[_78] = uint64_t(_41(_104));
    _80 = _106 + 6u;
    _16._m0[_80] = uint64_t(_101 < int64_t(0));
    _82 = _106 + 7u;
    _16._m0[_82] = uint64_t(_67);
}

