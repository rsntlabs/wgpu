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

void _18()
{
}

void _22()
{
}

void _30()
{
}

uint _25()
{
    return 17u;
}

void main()
{
    uint _114 = 0u;
    bool _108 = false;
    uint _102 = 0u;
    uint _96 = 0u;
    bool _90 = false;
    uint _83 = 0u;
    uint _77 = 0u;
    uint _71 = 0u;
    uint _65 = 0u;
    uint _112 = 0u;
    uint _106 = 0u;
    bool _100 = false;
    uint _94 = 0u;
    bool _87 = false;
    uint _81 = 0u;
    uint _75 = 0u;
    uint _69 = 0u;
    uint _62 = 0u;
    uint _116 = 0u;
    bool _110 = false;
    uint _104 = 0u;
    bool _98 = false;
    uint _92 = 0u;
    uint _85 = 0u;
    uint _79 = 0u;
    uint _73 = 0u;
    uint _67 = 0u;
    uvec2 _159 = uvec2(4294967295u);
    uvec2 _196 = uvec2(4294967295u);
    uvec2 _244 = uvec2(4294967295u);
    uint _125 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_125 >= _14._m0._m0)
    {
        return;
    }
    uint _130 = 4u + (_125 * 16u);
    _18();
    _11._m0[_130] = uint(true);
    _22();
    _62 = _130 + 1u;
    _11._m0[_62] = uint(true);
    _30();
    _65 = _130 + 2u;
    _11._m0[_65] = uint(true);
    _67 = 0u;
    bool _148 = (_8._m0[_125] & 1u) != 0u;
    _87 = false;
    _90 = false;
    for (;;)
    {
        if (all(equal(uvec2(0u), _159)))
        {
            break;
        }
        _159 -= uvec2(uint(_159.y == 0u), 1u);
        _87 = _148;
        if (_87)
        {
            _92 = _67;
            _67 = _92 + uint(1);
            _90 = true;
            break;
        }
        _94 = _67;
        _67 = _94 + 3u;
        _96 = _67;
        _67 = _96 + uint(1);
        _90 = true;
        break;
    }
    _69 = _130 + 3u;
    _11._m0[_69] = uint(true);
    _71 = _130 + 4u;
    _11._m0[_71] = _67;
    _98 = false;
    _100 = false;
    for (;;)
    {
        if (all(equal(uvec2(0u), _196)))
        {
            break;
        }
        _196 -= uvec2(uint(_196.y == 0u), 1u);
        _98 = false;
        if (_98)
        {
            _102 = _67;
            _67 = _102 + uint(1);
            _100 = true;
            break;
        }
        _104 = _67;
        _67 = _104 + 3u;
        _106 = _67;
        _67 = _106 + uint(1);
        _100 = true;
        break;
    }
    _73 = _130 + 5u;
    _11._m0[_73] = uint(true);
    _75 = _130 + 6u;
    _11._m0[_75] = _67;
    _67++;
    _77 = _130 + 7u;
    _11._m0[_77] = uint(true);
    _79 = _130 + 8u;
    _11._m0[_79] = _67;
    _108 = false;
    _110 = false;
    for (;;)
    {
        if (all(equal(uvec2(0u), _244)))
        {
            break;
        }
        _244 -= uvec2(uint(_244.y == 0u), 1u);
        _108 = true;
        if (_108)
        {
            _112 = _67;
            _67 = _112 + uint(1);
            _110 = true;
            break;
        }
        _114 = _67;
        _67 = _114 + 3u;
        _116 = _67;
        _67 = _116 + uint(1);
        _110 = true;
        break;
    }
    _81 = _130 + 9u;
    _11._m0[_81] = _25();
    _83 = _130 + 10u;
    _11._m0[_83] = _67;
    _22();
    _85 = _130 + 11u;
    _11._m0[_85] = uint(true);
}

