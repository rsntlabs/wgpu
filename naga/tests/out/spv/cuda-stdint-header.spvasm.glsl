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
    uint _73 = 0u;
    uint _67 = 0u;
    uint _60 = 0u;
    uint _75 = 0u;
    uint _69 = 0u;
    uint _63 = 0u;
    uint _71 = 0u;
    uint _65 = 0u;
    uint _84 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_84 >= _14._m0._m0)
    {
        return;
    }
    _60 = _84;
    uint _89 = _60;
    _60 = _89 + uint(1);
    uint _94 = _8._m0[_89];
    int _95 = _31(_94);
    uint _97 = 4u + (_84 * 8u);
    _11._m0[_97] = uint(_95) & 4294967295u;
    int _103 = -2147483647;
    _63 = _97 + 1u;
    _11._m0[_63] = (_94 & uint(2147483647)) | (_94 & uint(_103 - 1));
    _65 = _97 + 2u;
    _11._m0[_65] = _19(_95);
    _67 = _97 + 3u;
    _11._m0[_67] = _25(_94);
    _69 = _97 + 4u;
    _11._m0[_69] = uint(_95 >> int(uint(31)));
    _71 = _97 + 5u;
    _11._m0[_71] = _94 >> 31u;
    _73 = _97 + 6u;
    _11._m0[_73] = _94 ^ 4294967295u;
    _75 = _97 + 7u;
    _11._m0[_75] = _60;
}

