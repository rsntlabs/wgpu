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
    uint _63 = 0u;
    uint _57 = 0u;
    uint _67 = 0u;
    uint _61 = 0u;
    uint _54 = 0u;
    uint _65 = 0u;
    uint _59 = 0u;
    uint _76 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_76 >= _14._m0._m0)
    {
        return;
    }
    uint _83 = _8._m0[_76];
    uint _85 = 4u + (_76 * 12u);
    int _88 = -2147483647;
    _11._m0[_85] = (_83 & uint(2147483647)) | (_83 & uint(_88 - 1));
    _54 = _85 + 1u;
    _11._m0[_54] = _83 ^ 4294967295u;
    int _98 = -32767;
    _57 = _85 + 2u;
    _11._m0[_57] = _19(_98 - 1);
    _59 = _85 + 3u;
    _11._m0[_59] = _19(32767);
    _61 = _85 + 4u;
    _11._m0[_61] = _19(65535);
    _63 = _85 + 5u;
    _11._m0[_63] = _25(4294967295u);
    _65 = _85 + 6u;
    _11._m0[_65] = uint(65535);
    int _120 = -32767;
    _67 = _85 + 7u;
    _11._m0[_67] = uint(_120 - 1);
}

