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
    uint _79 = 0u;
    uint _73 = 0u;
    uint _67 = 0u;
    uint _60 = 0u;
    uint _75 = 0u;
    uint _69 = 0u;
    uint _63 = 0u;
    uint _77 = 0u;
    uint _71 = 0u;
    uint _65 = 0u;
    uint _88 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_88 >= _14._m0._m0)
    {
        return;
    }
    _60 = _88;
    uint _93 = _60;
    _60 = _93 + uint(1);
    uint _98 = _8._m0[_93];
    int _99 = _31(_98);
    uint _101 = 4u + (_88 * 8u);
    _11._m0[_101] = uint(_99) & 4294967295u;
    int _107 = -2147483647;
    _63 = _101 + 1u;
    _11._m0[_63] = (_98 & uint(2147483647)) | (_98 & uint(_107 - 1));
    _65 = _101 + 2u;
    _11._m0[_65] = _19(_99);
    _67 = _101 + 3u;
    _11._m0[_67] = _25(_98);
    _69 = _101 + 4u;
    _11._m0[_69] = uint(_99 >> int(uint(31)));
    _71 = _101 + 5u;
    _11._m0[_71] = _98 >> 31u;
    _73 = 4294967295u;
    _77 = _101 + 6u;
    _11._m0[_77] = _98 ^ _73;
    _79 = _101 + 7u;
    _11._m0[_79] = _60;
}

