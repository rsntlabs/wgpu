#version 460
#if defined(GL_ARB_gpu_shader_int64)
#extension GL_ARB_gpu_shader_int64 : require
#else
#error No extension available for 64-bit integers.
#endif
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _9
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) readonly buffer _12_11
{
    uint _m0[];
} _11;

layout(set = 0, binding = 1, std430) buffer _15_14
{
    uint64_t _m0[];
} _14;

layout(set = 0, binding = 2, std140) uniform _18_17
{
    _9 _m0;
} _17;

int64_t _21()
{
    return (-9223372036854775807l) - 1l;
}

int64_t _29()
{
    return 9223372036854775807l;
}

uint64_t _32()
{
    return 18446744073709551615ul;
}

int64_t _37()
{
    return (-9223372036854775807l) - 1l;
}

uint64_t _42()
{
    return 18446744073709551615ul;
}

int64_t _45()
{
    return 0l;
}

uint64_t _49()
{
    return 0ul;
}

int64_t _53()
{
    return 0l;
}

uint64_t _56()
{
    return 0ul;
}

uint _60(int64_t _59)
{
    return 1u;
}

uint _66(uint64_t _65)
{
    return 2u;
}

uint _72(int64_t _71)
{
    return 3u;
}

uint _77(uint64_t _76)
{
    return 4u;
}

int64_t _82(int64_t _81)
{
    return _81;
}

int64_t _87(int64_t _86)
{
    return _86;
}

void main()
{
    uint _195 = 0u;
    uint _189 = 0u;
    uint _183 = 0u;
    uint _177 = 0u;
    bool _170 = false;
    uint _164 = 0u;
    uint _158 = 0u;
    uint _151 = 0u;
    uint _145 = 0u;
    uint _139 = 0u;
    uint _133 = 0u;
    uint _126 = 0u;
    uint _197 = 0u;
    uint _191 = 0u;
    bool _185 = false;
    bool _179 = false;
    int64_t _173 = 0l;
    uint _166 = 0u;
    uint _160 = 0u;
    uint _153 = 0u;
    uint _147 = 0u;
    uint _141 = 0u;
    uint _135 = 0u;
    uint _129 = 0u;
    bool _193 = false;
    int64_t _187 = 0l;
    uint _181 = 0u;
    uint _175 = 0u;
    uint _168 = 0u;
    int64_t _162 = 0l;
    int64_t _155 = 0l;
    uint _149 = 0u;
    uint _143 = 0u;
    uint _137 = 0u;
    uint _131 = 0u;
    uvec2 _291 = uvec2(4294967295u);
    uvec2 _330 = uvec2(4294967295u);
    uint _206 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_206 >= _17._m0._m0)
    {
        return;
    }
    uint _211 = 4u + (_206 * 24u);
    _14._m0[_211] = uint64_t(_21());
    _126 = _211 + 1u;
    _14._m0[_126] = uint64_t(_29());
    _129 = _211 + 2u;
    _14._m0[_129] = _32();
    _131 = _211 + 3u;
    _14._m0[_131] = uint64_t(_37());
    _133 = _211 + 4u;
    _14._m0[_133] = _42();
    _135 = _211 + 5u;
    _14._m0[_135] = uint64_t(_45());
    _137 = _211 + 6u;
    _14._m0[_137] = _49();
    _139 = _211 + 7u;
    _14._m0[_139] = uint64_t(_53());
    _141 = _211 + 8u;
    _14._m0[_141] = _56();
    _143 = _211 + 9u;
    _14._m0[_143] = uint64_t(_60(_21()));
    _145 = _211 + 10u;
    _14._m0[_145] = uint64_t(_66(_32()));
    _147 = _211 + 11u;
    _14._m0[_147] = uint64_t(_72(_37()));
    _149 = _211 + 12u;
    _14._m0[_149] = uint64_t(_77(_42()));
    _151 = 0u;
    bool _280 = (_11._m0[_206] & 1u) != 0u;
    _170 = false;
    _173 = 0l;
    _175 = 0u;
    _177 = 0u;
    _179 = false;
    for (;;)
    {
        if (all(equal(uvec2(0u), _291)))
        {
            break;
        }
        _291 -= uvec2(uint(_291.y == 0u), 1u);
        _170 = _280;
        if (_170)
        {
            _181 = _151;
            _175 = _181;
            _151 = _175 + uint(1);
            _183 = _151;
            _177 = _183;
            _173 = int64_t(uint64_t(_177));
            _155 = _173;
            _179 = true;
            break;
        }
        _155 = 0l;
        _179 = true;
        break;
    }
    _153 = _211 + 13u;
    _14._m0[_153] = uint64_t(_155);
    _158 = _211 + 14u;
    _14._m0[_158] = uint64_t(_151);
    _185 = false;
    _187 = 0l;
    _189 = 0u;
    _191 = 0u;
    _193 = false;
    for (;;)
    {
        if (all(equal(uvec2(0u), _330)))
        {
            break;
        }
        _330 -= uvec2(uint(_330.y == 0u), 1u);
        _185 = true;
        if (_185)
        {
            _195 = _151;
            _189 = _195;
            _151 = _189 + uint(1);
            _197 = _151;
            _191 = _197;
            _187 = int64_t(uint64_t(_191));
            _162 = _187;
            _193 = true;
            break;
        }
        _162 = 0l;
        _193 = true;
        break;
    }
    _160 = _211 + 15u;
    _14._m0[_160] = uint64_t(_162);
    _164 = _211 + 16u;
    _14._m0[_164] = uint64_t(_151);
    _166 = _211 + 17u;
    _14._m0[_166] = uint64_t(_60(_82(1l)));
    _168 = _211 + 18u;
    _14._m0[_168] = uint64_t(_72(_87(1l)));
}

