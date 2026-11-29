#version 460
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _6
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) readonly buffer _9_8
{
    int _m0[];
} _8;

layout(set = 0, binding = 1, std430) buffer _12_11
{
    int _m0[];
} _11;

layout(set = 0, binding = 2, std140) uniform _15_14
{
    _6 _m0;
} _14;

int _37(int _36)
{
    return _36;
}

int _32(int _31)
{
    return _31 + 3;
}

int _25(int _24)
{
    return _24 + 3;
}

uint _19(int _18)
{
    return 1u;
}

void main()
{
    uint _76 = 0u;
    uint _69 = 0u;
    uint _62 = 0u;
    int _78 = 0;
    uint _71 = 0u;
    uint _65 = 0u;
    int _73 = 0;
    uint _67 = 0u;
    uint _87 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_87 >= _14._m0._m0)
    {
        return;
    }
    int _94 = _8._m0[_87];
    int _95 = _37(_94);
    _62 = 0u;
    uint _97 = 4u + (_87 * 8u);
    _11._m0[_97] = _32(_94);
    _65 = _97 + 1u;
    _11._m0[_65] = _25(_94);
    _67 = _97 + 2u;
    _11._m0[_67] = int(_19(_95));
    float _109 = -3.75;
    _69 = _97 + 3u;
    _11._m0[_69] = int(clamp(_109, -2147483648.0, 2147483520.0));
    _78 = 0;
    _78 = _94;
    _62++;
    _73 = _78 + int(_62);
    _71 = _97 + 4u;
    _11._m0[_71] = _73;
    _76 = _97 + 5u;
    _11._m0[_76] = int(_62);
}

