/////////////////////////////////////////////////////
// Entry point: "portable_assignments<int>" (comp) //
/////////////////////////////////////////////////////
#version 460
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _9
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) buffer _13_12
{
    int _m0[][2];
} _12;

layout(set = 0, binding = 1, std140) uniform _16_15
{
    _9 _m0;
} _15;

layout(set = 0, binding = 0, std430) buffer _19_18
{
    uint _m0[][2];
} _18;

layout(set = 0, binding = 1, std140) uniform _22_21
{
    _9 _m0;
} _21;

void main()
{
    uint _60 = 0u;
    uint _54 = 0u;
    int _46 = 0;
    uint _62 = 0u;
    uint _56 = 0u;
    uint _49 = 0u;
    uint _58 = 0u;
    uint _52 = 0u;
    uint _71 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_71 >= _15._m0._m0)
    {
        return;
    }
    uint _77 = 1u + (_71 * 4u);
    _12._m0[_77][uint(0)] = 3;
    _12._m0[_77][uint(1)] = 7;
    _46 = 0;
    _49 = 0u;
    _46 = -3;
    _49 = 11u;
    _52 = _77 + 1u;
    _12._m0[_52][uint(0)] = _46 + 5;
    _54 = _77 + 1u;
    _12._m0[_54][uint(1)] = int(_49);
    _56 = _71 + 1u;
    _56 *= 4u;
    uint _99 = _56;
    _58 = _77 + 2u;
    uint _101 = _56;
    _56 = _101 + uint(1);
    _60 = _101 & 1u;
    _12._m0[_58][_60] = int(_99);
    _62 = _77 + 2u;
    _12._m0[_62][uint(1)] = int(_56);
}


//////////////////////////////////////////////////////////
// Entry point: "portable_assignments<unsigned>" (comp) //
//////////////////////////////////////////////////////////
#version 460
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _9
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) buffer _13_12
{
    int _m0[][2];
} _12;

layout(set = 0, binding = 1, std140) uniform _16_15
{
    _9 _m0;
} _15;

layout(set = 0, binding = 0, std430) buffer _19_18
{
    uint _m0[][2];
} _18;

layout(set = 0, binding = 1, std140) uniform _22_21
{
    _9 _m0;
} _21;

void main()
{
    uint _138 = 0u;
    uint _132 = 0u;
    int _126 = 0;
    uint _140 = 0u;
    uint _134 = 0u;
    uint _128 = 0u;
    uint _136 = 0u;
    uint _130 = 0u;
    uint _148 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_148 >= _21._m0._m0)
    {
        return;
    }
    uint _153 = 1u + (_148 * 4u);
    _18._m0[_153][uint(0)] = 3u;
    _18._m0[_153][uint(1)] = 7u;
    _126 = 0;
    _128 = 0u;
    _126 = -3;
    _128 = 11u;
    _130 = _153 + 1u;
    _18._m0[_130][uint(0)] = uint(_126 + 5);
    _132 = _153 + 1u;
    _18._m0[_132][uint(1)] = _128;
    _134 = _148 + 1u;
    _134 *= 4u;
    uint _175 = _134;
    _136 = _153 + 2u;
    uint _177 = _134;
    _134 = _177 + uint(1);
    _138 = _177 & 1u;
    _18._m0[_136][_138] = _175;
    _140 = _153 + 2u;
    _18._m0[_140][uint(1)] = _134;
}

