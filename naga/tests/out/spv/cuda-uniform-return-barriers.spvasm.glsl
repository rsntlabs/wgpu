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

uint _36(uint _38, uint _39)
{
    return _38 % ((_39 == 0u) ? 1u : _39);
}

void _27(uint _26)
{
    switch (_26)
    {
        case 0u:
        {
            return;
        }
        default:
        {
            break;
        }
    }
    memoryBarrierShared();
    memoryBarrierBuffer();
    barrier();
}

void main()
{
    uint _60 = 0u;
    uint _63 = 0u;
    uint _65 = 0u;
    if (gl_LocalInvocationIndex == 0u)
    {
        _22 = uint[](0u, 0u, 0u, 0u);
        _24 = uint[](0u, 0u, 0u, 0u);
    }
    barrier();
    switch (_19._m0._m0)
    {
        case 0u:
        {
            return;
        }
        default:
        {
            break;
        }
    }
    if (gl_WorkGroupID.x >= _16._m0._m0)
    {
        return;
    }
    uint _91 = gl_WorkGroupID.x * 4u;
    _60 = _91 + gl_LocalInvocationID.x;
    _22[gl_LocalInvocationID.x] = _10._m0[_60];
    memoryBarrierShared();
    memoryBarrierBuffer();
    barrier();
    _63 = _22[_36(gl_LocalInvocationID.x + 1u, 4u)];
    _24[gl_LocalInvocationID.x] = _63;
    uint _107 = (_16._m0._m0 - gl_WorkGroupID.x) - 1u;
    _27(_107);
    if (_107 != 0u)
    {
        _63 = _24[_36(gl_LocalInvocationID.x + 1u, 4u)];
    }
    _65 = (4u + _91) + gl_LocalInvocationID.x;
    _13._m0[_65] = _63;
}

