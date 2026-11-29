#version 460
#extension GL_EXT_shader_explicit_arithmetic_types_int16 : require
#extension GL_EXT_shader_16bit_storage : require
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _8
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) readonly buffer _11_10
{
    int16_t _m0[];
} _10;

layout(set = 0, binding = 1, std430) buffer _14_13
{
    uint16_t _m0[];
} _13;

layout(set = 0, binding = 2, std140) uniform _17_16
{
    _8 _m0;
} _16;

void main()
{
    uint _36 = 0u;
    uint _46 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_46 >= _16._m0._m0)
    {
        return;
    }
    _36 = 2u + _46;
    _13._m0[_36] = uint16_t(_10._m0[_46]);
}

