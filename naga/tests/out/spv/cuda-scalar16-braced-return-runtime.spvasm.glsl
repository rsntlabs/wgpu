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
    uint _m0[];
} _10;

layout(set = 0, binding = 1, std430) buffer _14_13
{
    uint _m0[];
} _13;

layout(set = 0, binding = 2, std140) uniform _17_16
{
    _8 _m0;
} _16;

int16_t _20()
{
    int _25 = -32768;
    return int16_t(_25);
}

int16_t _28()
{
    return int16_t(32767);
}

int16_t _33()
{
    return 0s;
}

uint16_t _37()
{
    return uint16_t(65535);
}

uint16_t _43()
{
    return 0us;
}

int16_t _48(int16_t _47)
{
    return _47;
}

uint16_t _53(uint16_t _52)
{
    return _52;
}

void main()
{
    uint _141 = 0u;
    uint _135 = 0u;
    uint _129 = 0u;
    uint _123 = 0u;
    bool _116 = false;
    uint _110 = 0u;
    uint _104 = 0u;
    uint _97 = 0u;
    uint _91 = 0u;
    bool _139 = false;
    int16_t _133 = 0s;
    uint _127 = 0u;
    uint _121 = 0u;
    uint _114 = 0u;
    int16_t _108 = 0s;
    int16_t _101 = 0s;
    uint _95 = 0u;
    uint _88 = 0u;
    uint _143 = 0u;
    uint _137 = 0u;
    bool _131 = false;
    bool _125 = false;
    int16_t _119 = 0s;
    uint _112 = 0u;
    uint _106 = 0u;
    uint _99 = 0u;
    uint _93 = 0u;
    uvec2 _199 = uvec2(4294967295u);
    uvec2 _238 = uvec2(4294967295u);
    uint _152 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_152 >= _16._m0._m0)
    {
        return;
    }
    uint _158 = _10._m0[_152];
    bool _160 = (_158 & 1u) != 0u;
    uint _162 = 4u + (_152 * 12u);
    _13._m0[_162] = uint(int(_20()));
    _88 = _162 + 1u;
    _13._m0[_88] = uint(int(_28()));
    _91 = _162 + 2u;
    _13._m0[_91] = uint(int(_33()));
    _93 = _162 + 3u;
    _13._m0[_93] = uint(_37());
    _95 = _162 + 4u;
    _13._m0[_95] = uint(_43());
    _97 = 0u;
    _116 = false;
    _119 = 0s;
    _121 = 0u;
    _123 = 0u;
    _125 = false;
    for (;;)
    {
        if (all(equal(uvec2(0u), _199)))
        {
            break;
        }
        _199 -= uvec2(uint(_199.y == 0u), 1u);
        _116 = _160;
        if (_116)
        {
            _127 = _97;
            _121 = _127;
            _97 = _121 + uint(1);
            _129 = _97;
            _123 = _129;
            _119 = int16_t(uint16_t(_123));
            _101 = _119;
            _125 = true;
            break;
        }
        _101 = 0s;
        _125 = true;
        break;
    }
    _99 = _162 + 5u;
    _13._m0[_99] = uint(int(_101));
    _104 = _162 + 6u;
    _13._m0[_104] = _97;
    _131 = false;
    _133 = 0s;
    _135 = 0u;
    _137 = 0u;
    _139 = false;
    for (;;)
    {
        if (all(equal(uvec2(0u), _238)))
        {
            break;
        }
        _238 -= uvec2(uint(_238.y == 0u), 1u);
        _131 = true;
        if (_131)
        {
            _141 = _97;
            _135 = _141;
            _97 = _135 + uint(1);
            _143 = _97;
            _137 = _143;
            _133 = int16_t(uint16_t(_137));
            _108 = _133;
            _139 = true;
            break;
        }
        _108 = 0s;
        _139 = true;
        break;
    }
    _106 = _162 + 7u;
    _13._m0[_106] = uint(int(_108));
    _110 = _162 + 8u;
    _13._m0[_110] = _97;
    int _273 = -7;
    _112 = _162 + 9u;
    _13._m0[_112] = uint(int(_48(int16_t(_273))));
    _114 = _162 + 10u;
    _13._m0[_114] = uint(_53(uint16_t(65535)));
}

