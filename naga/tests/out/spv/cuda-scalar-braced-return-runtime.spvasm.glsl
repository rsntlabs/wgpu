#version 460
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

int _20()
{
    return 0;
}

bool _25()
{
    return false;
}

uint _30()
{
    return 0u;
}

float _35()
{
    return 0.0;
}

int _50(int _49)
{
    return _49;
}

uint _55(uint _54)
{
    return _54;
}

float _60(float _59)
{
    return _59;
}

bool _65(bool _64)
{
    return _64;
}

int _40()
{
    return 7;
}

bool _44()
{
    return 1 != 0;
}

void main()
{
    int _159 = 0;
    bool _153 = false;
    int _147 = 0;
    uint _140 = 0u;
    uint _134 = 0u;
    uint _128 = 0u;
    uint _122 = 0u;
    uint _115 = 0u;
    uint _109 = 0u;
    uint _102 = 0u;
    uint _161 = 0u;
    uint _155 = 0u;
    uint _149 = 0u;
    uint _142 = 0u;
    uint _136 = 0u;
    uint _130 = 0u;
    uint _124 = 0u;
    int _117 = 0;
    uint _111 = 0u;
    uint _105 = 0u;
    uint _163 = 0u;
    uint _157 = 0u;
    uint _151 = 0u;
    bool _144 = false;
    int _138 = 0;
    uint _132 = 0u;
    uint _126 = 0u;
    uint _120 = 0u;
    uint _113 = 0u;
    uint _107 = 0u;
    uvec2 _228 = uvec2(4294967295u);
    uint _172 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_172 >= _16._m0._m0)
    {
        return;
    }
    uint _178 = _10._m0[_172];
    bool _180 = (_178 & 1u) != 0u;
    uint _182 = 4u + (_172 * 20u);
    _13._m0[_182] = uint(_20());
    _102 = _182 + 1u;
    _13._m0[_102] = uint(_25());
    _105 = _182 + 2u;
    _13._m0[_105] = _30();
    _107 = _182 + 3u;
    _13._m0[_107] = uint(clamp(_35(), 0.0, 4294967040.0));
    _109 = 0u;
    _138 = 0;
    _140 = 0u;
    _142 = 0u;
    _140 = _109;
    _109 = _140 + uint(1);
    _142 = _109;
    _138 = int(_142);
    _111 = _182 + 4u;
    _13._m0[_111] = uint(_138);
    _113 = _182 + 5u;
    _13._m0[_113] = _109;
    _144 = false;
    _147 = 0;
    _149 = 0u;
    _151 = 0u;
    _153 = false;
    for (;;)
    {
        if (all(equal(uvec2(0u), _228)))
        {
            break;
        }
        _228 -= uvec2(uint(_228.y == 0u), 1u);
        _144 = _180;
        if (_144)
        {
            _155 = _109;
            _149 = _155;
            _109 = _149 + uint(1);
            _157 = _109;
            _151 = _157;
            _147 = int(_151);
            _117 = _147;
            _153 = true;
            break;
        }
        _117 = 0;
        _153 = true;
        break;
    }
    _115 = _182 + 6u;
    _13._m0[_115] = uint(_117);
    _120 = _182 + 7u;
    _13._m0[_120] = _109;
    _122 = _182 + 8u;
    _13._m0[_122] = uint(_50(int(_178)));
    _124 = _182 + 9u;
    _13._m0[_124] = _55(_178);
    _126 = _182 + 10u;
    _13._m0[_126] = uint(clamp(_60(3.0), 0.0, 4294967040.0));
    _128 = _182 + 11u;
    _13._m0[_128] = uint(_65(_180));
    _159 = 0;
    _161 = 0u;
    _163 = 0u;
    _161 = _109;
    _109 = _161 + uint(1);
    _163 = _109;
    _159 = int(_163);
    _130 = _182 + 12u;
    _13._m0[_130] = uint(_159);
    _132 = _182 + 13u;
    _13._m0[_132] = _109;
    _134 = _182 + 14u;
    _13._m0[_134] = uint(_40());
    _136 = _182 + 15u;
    _13._m0[_136] = uint(_44());
}

