#version 460
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _7
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) readonly buffer _10_9
{
    uint _m0[];
} _9;

layout(set = 0, binding = 1, std430) buffer _13_12
{
    uint _m0[];
} _12;

layout(set = 0, binding = 2, std140) uniform _16_15
{
    _7 _m0;
} _15;

uint _20(int _19)
{
    return 1u;
}

uint _26(float _25)
{
    return 2u;
}

void main()
{
    uint _83 = 0u;
    uint _77 = 0u;
    uint _71 = 0u;
    uint _64 = 0u;
    uint _85 = 0u;
    uint _79 = 0u;
    uint _73 = 0u;
    uint _67 = 0u;
    uint _81 = 0u;
    uint _75 = 0u;
    uint _69 = 0u;
    uint _94 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_94 >= _15._m0._m0)
    {
        return;
    }
    uint _100 = 4u + (_94 * 16u);
    _12._m0[_100] = floatBitsToUint(3.4028234663852885981170418348452e+38);
    _64 = _100 + 1u;
    _12._m0[_64] = floatBitsToUint(1.1754943508222875079687365372222e-38);
    _67 = _100 + 2u;
    _12._m0[_67] = floatBitsToUint(1.1920928955078125e-07);
    _69 = _100 + 3u;
    _12._m0[_69] = uint(2);
    _71 = _100 + 4u;
    _12._m0[_71] = uint(24);
    _73 = _100 + 5u;
    _12._m0[_73] = uint(6);
    _75 = _100 + 6u;
    _12._m0[_75] = uint(9);
    int _128 = -125;
    _77 = _100 + 7u;
    _12._m0[_77] = uint(_128);
    _79 = _100 + 8u;
    _12._m0[_79] = uint(128);
    int _137 = -125;
    _81 = _100 + 9u;
    _12._m0[_81] = _20(_137);
    _83 = _100 + 10u;
    _12._m0[_83] = _26(1.4012984643248170709237295832899e-45);
    _85 = _100 + 11u;
    _12._m0[_85] = uint(uintBitsToFloat(_9._m0[_94]) >= 1.1754943508222875079687365372222e-38);
}

