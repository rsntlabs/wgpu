#version 460
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _5
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) readonly buffer _9_8
{
    uint _m0[];
} _8;

layout(set = 0, binding = 1, std430) buffer _12_11
{
    uint _m0[];
} _11;

layout(set = 0, binding = 2, std140) uniform _15_14
{
    _5 _m0;
} _14;

void _18()
{
}

void main()
{
    uint _93 = 0u;
    uint _87 = 0u;
    uint _81 = 0u;
    uint _75 = 0u;
    bool _68 = false;
    uint _62 = 0u;
    uint _56 = 0u;
    uint _91 = 0u;
    uint _85 = 0u;
    uint _79 = 0u;
    uint _73 = 0u;
    uint _66 = 0u;
    uint _60 = 0u;
    uint _53 = 0u;
    uint _89 = 0u;
    uint _83 = 0u;
    uint _77 = 0u;
    uint _71 = 0u;
    uint _64 = 0u;
    uint _58 = 0u;
    uint _102 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_102 >= _14._m0._m0)
    {
        return;
    }
    uint _107 = 4u + (_102 * 20u);
    _11._m0[_107] = uint(true);
    _53 = _107 + 1u;
    _11._m0[_53] = uint(true);
    _56 = _107 + 2u;
    _11._m0[_56] = uint(true);
    _58 = _107 + 3u;
    _11._m0[_58] = uint(true);
    _60 = 0u;
    _62 = 0u;
    _64 = 0u;
    _66 = 0u;
    _68 = (_8._m0[_102] & 1u) != 0u;
    _60 = (_60 * 10u) + 2u;
    _68 = !_68;
    _62++;
    _60 = (_60 * 10u) + 1u;
    if (_68)
    {
        _64++;
    }
    else
    {
        _66++;
    }
    _71 = _107 + 4u;
    _11._m0[_71] = _60;
    _73 = _107 + 5u;
    _11._m0[_73] = _62;
    _75 = _107 + 6u;
    _11._m0[_75] = _64;
    _77 = _107 + 7u;
    _11._m0[_77] = _66;
    _79 = _107 + 8u;
    _11._m0[_79] = uint(_68);
    _81 = _107 + 9u;
    _11._m0[_81] = uint(true);
    _93 = 0u;
    _93 = _62;
    _62 = _93 + uint(1);
    _83 = _107 + 10u;
    _11._m0[_83] = _62;
    _85 = _107 + 11u;
    _11._m0[_85] = uint(true);
    _18();
    _87 = _107 + 12u;
    _11._m0[_87] = uint(true);
    _62++;
    _89 = _107 + 13u;
    _11._m0[_89] = _62;
    _91 = _107 + 14u;
    _11._m0[_91] = uint(true);
}

