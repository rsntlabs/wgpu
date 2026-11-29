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

int _31(uint _30)
{
    return int(_30);
}

uint _19(int _18)
{
    return 1u;
}

uint _25(uint _24)
{
    return 2u;
}

void main()
{
    uint _71 = 0u;
    uint _65 = 0u;
    uint _58 = 0u;
    uint _73 = 0u;
    uint _67 = 0u;
    uint _61 = 0u;
    uint _69 = 0u;
    uint _63 = 0u;
    uint _82 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_82 >= _14._m0._m0)
    {
        return;
    }
    _58 = _82;
    uint _87 = _58;
    _58 = _87 + uint(1);
    uint _92 = _8._m0[_87];
    int _93 = _31(_92);
    uint _95 = 4u + (_82 * 8u);
    _11._m0[_95] = uint(_93);
    _61 = _95 + 1u;
    _11._m0[_61] = _92;
    _63 = _95 + 2u;
    _11._m0[_63] = _19(_93);
    _65 = _95 + 3u;
    _11._m0[_65] = _25(_92);
    _67 = _95 + 4u;
    _11._m0[_67] = uint(_93 >> int(uint(31)));
    _69 = _95 + 5u;
    _11._m0[_69] = _92 >> 31u;
    _71 = _95 + 6u;
    _11._m0[_71] = ~_92;
    _73 = _95 + 7u;
    _11._m0[_73] = _58;
}

