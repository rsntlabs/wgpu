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

uint _26(uint _25)
{
    return _25;
}

void main()
{
    uint _59 = 0u;
    uint _52 = 0u;
    uint _57 = 0u;
    uint _49 = 0u;
    int _54 = 0;
    uint _68 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_68 >= _14._m0._m0)
    {
        return;
    }
    uint _75 = _8._m0[_68];
    _49 = 0u;
    uint _77 = 4u + (_68 * 8u);
    _11._m0[_77] = uint(_19(int(_75)));
    _49++;
    _54 = int(_49);
    _52 = _77 + 1u;
    _11._m0[_52] = uint(_54);
    _57 = _77 + 2u;
    _11._m0[_57] = _49;
    _59 = _77 + 3u;
    _11._m0[_59] = _26(_75);
}

