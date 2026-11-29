#version 460
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _6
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
    _6 _m0;
} _14;

int _19(int _18)
{
    return _18 + 7;
}

int _26(int _25)
{
    return _25 + 7;
}

uint _31(uint _30)
{
    return _30;
}

void main()
{
    uint _65 = 0u;
    uint _58 = 0u;
    uint _69 = 0u;
    int _62 = 0;
    uint _55 = 0u;
    uint _67 = 0u;
    uint _60 = 0u;
    uint _78 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_78 >= _14._m0._m0)
    {
        return;
    }
    uint _85 = _8._m0[_78];
    _55 = 0u;
    uint _87 = 4u + (_78 * 8u);
    _11._m0[_87] = uint(_19(int(_85)));
    _58 = _87 + 1u;
    _11._m0[_58] = uint(_26(int(_85)));
    _55++;
    _62 = int(_55);
    _60 = _87 + 2u;
    _11._m0[_60] = uint(_62);
    _65 = _87 + 3u;
    _11._m0[_65] = _55;
    _67 = _87 + 4u;
    _11._m0[_67] = _31(_85);
    _69 = _87 + 5u;
    _11._m0[_69] = _85;
}

