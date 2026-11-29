#version 460
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _5
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) readonly buffer _11_10
{
    uint _m0[];
} _10;

layout(set = 0, binding = 1, std430) buffer _14_13
{
    uint _m0[];
} _13;

layout(set = 0, binding = 2, std140) uniform _17_16
{
    _5 _m0;
} _16;

layout(set = 0, binding = 3, std140) uniform _20_19
{
    _5 _m0;
} _19;

shared uint _22[4];
shared uint _24[4];

uint _39(uint _41, uint _42)
{
    return _41 % ((_42 == 0u) ? 1u : _42);
}

void _27(uint _26)
{
    if (!(_26 != 0u))
    {
        return;
    }
    memoryBarrierShared();
    memoryBarrierBuffer();
    barrier();
}

void main()
{
    uint _61 = 0u;
    uint _64 = 0u;
    uint _66 = 0u;
    if (gl_LocalInvocationIndex == 0u)
    {
        _22 = uint[](0u, 0u, 0u, 0u);
        _24 = uint[](0u, 0u, 0u, 0u);
    }
    barrier();
    if (!(_19._m0._m0 != 0u))
    {
        return;
    }
    if (gl_WorkGroupID.x >= _16._m0._m0)
    {
        return;
    }
    uint _93 = gl_WorkGroupID.x * 4u;
    _61 = _93 + gl_LocalInvocationID.x;
    _22[gl_LocalInvocationID.x] = _10._m0[_61];
    memoryBarrierShared();
    memoryBarrierBuffer();
    barrier();
    _64 = _22[_39(gl_LocalInvocationID.x + 1u, 4u)];
    _24[gl_LocalInvocationID.x] = _64;
    uint _109 = (_16._m0._m0 - gl_WorkGroupID.x) - 1u;
    _27(_109);
    if (_109 != 0u)
    {
        _64 = _24[_39(gl_LocalInvocationID.x + 1u, 4u)];
    }
    _66 = (4u + _93) + gl_LocalInvocationID.x;
    _13._m0[_66] = _64;
}

