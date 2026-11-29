#version 460
#extension GL_EXT_shader_explicit_arithmetic_types_int16 : require
#extension GL_EXT_shader_16bit_storage : require
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _7
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) readonly buffer _13_12
{
    int16_t _m0[];
} _12;

layout(set = 0, binding = 1, std430) buffer _16_15
{
    int16_t _m0[];
} _15;

layout(set = 0, binding = 2, std430) buffer _19_18
{
    uint _m0[];
} _18;

layout(set = 0, binding = 3, std140) uniform _22_21
{
    _7 _m0;
} _21;

void main()
{
    uint _85 = 0u;
    uint _79 = 0u;
    uint _72 = 0u;
    int16_t _65[3] = int16_t[](0s, 0s, 0s);
    int16_t _57 = 0s;
    uint _81 = 0u;
    uint16_t _74 = 0us;
    uint _68 = 0u;
    uint _60 = 0u;
    uint _83 = 0u;
    uint _77 = 0u;
    uint _70 = 0u;
    uint _63 = 0u;
    uint _94 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_94 >= _21._m0._m0)
    {
        return;
    }
    uint _100 = 2u + (_94 * 8u);
    _57 = int16_t(9);
    int _102 = -32768;
    _57 = int16_t(_102);
    _15._m0[_100] = _57;
    _57 = int16_t(32767);
    _60 = _100 + 1u;
    _15._m0[_60] = _57;
    _57 = 0s;
    _63 = _100 + 2u;
    _15._m0[_63] = _57;
    _65[0u] = int16_t(9);
    _65[1u] = int16_t(8);
    _65[2u] = int16_t(7);
    _68 = 0u;
    _68++;
    uint _125 = _68;
    uint _128 = _68;
    _68 = _128 + uint(1);
    _65[_128] = int16_t(uint16_t(_125));
    _70 = _100 + 3u;
    _15._m0[_70] = _65[1u];
    _57 = _12._m0[_94];
    _72 = _100 + 4u;
    _15._m0[_72] = _57;
    _74 = uint16_t(7);
    _74 = uint16_t(65535);
    uint _146 = 4u + (_94 * 8u);
    _18._m0[_146] = uint(_74);
    _74 = uint16_t(32768);
    _77 = _146 + 1u;
    _18._m0[_77] = uint(_74);
    _74 = 0us;
    _79 = _146 + 2u;
    _18._m0[_79] = uint(_74);
    _81 = _146 + 3u;
    _18._m0[_81] = _68;
    _83 = _146 + 4u;
    _18._m0[_83] = uint(_65[0u]);
    _85 = _146 + 5u;
    _18._m0[_85] = uint(_65[2u]);
}

