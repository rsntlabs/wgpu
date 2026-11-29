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

void main()
{
    uint _130 = 0u;
    uint _124 = 0u;
    uint _118 = 0u;
    uint _112 = 0u;
    uint _106 = 0u;
    uint _100 = 0u;
    uint _94 = 0u;
    uint _88 = 0u;
    uint _82 = 0u;
    uint _76 = 0u;
    uint _69 = 0u;
    bool _61 = false;
    uint _126 = 0u;
    uint _120 = 0u;
    uint _114 = 0u;
    uint _108 = 0u;
    uint _102 = 0u;
    uint _96 = 0u;
    uint _90 = 0u;
    uint _84 = 0u;
    uint _78 = 0u;
    uint _72 = 0u;
    uint _64[4] = uint[](0u, 0u, 0u, 0u);
    uint _128 = 0u;
    uint _122 = 0u;
    uint _116 = 0u;
    uint _110 = 0u;
    uint _104 = 0u;
    uint _98 = 0u;
    uint _92 = 0u;
    uint _86 = 0u;
    uint _80 = 0u;
    uint _74 = 0u;
    uint _67[4] = uint[](0u, 0u, 0u, 0u);
    uint _139 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_139 >= _16._m0._m0)
    {
        return;
    }
    uint _145 = _10._m0[_139];
    bool _147 = (_145 & 1u) != 0u;
    _61 = _147;
    _64[0u] = 10u;
    _64[1u] = 11u;
    _64[2u] = 12u;
    _64[3u] = 13u;
    _67[0u] = 20u;
    _67[1u] = 21u;
    _67[2u] = 22u;
    _67[3u] = 23u;
    _69 = 0u;
    if (_61)
    {
        _69++;
        _72 = 4u;
    }
    else
    {
        _69 += 2u;
        _72 = 5u;
    }
    uint _165 = _69;
    _69 = _165 + uint(1);
    switch (_72)
    {
        case 4u:
        {
            _120 = 4u;
            break;
        }
        default:
        {
            _120 = 5u;
            break;
        }
    }
    switch (_120)
    {
        case 4u:
        {
            _122 = _64[_165];
            break;
        }
        default:
        {
            _122 = _67[_165];
            break;
        }
    }
    uint _182 = 4u + (_139 * 20u);
    _13._m0[_182] = _122;
    _74 = _182 + 1u;
    _13._m0[_74] = _69;
    _76 = 0u;
    if (_61)
    {
        _78 = 4u;
    }
    else
    {
        _78 = 5u;
    }
    uint _192 = _76;
    _76 = _192 + uint(1);
    _80 = _182 + 17u;
    _13._m0[_80] = _76;
    _61 = !_61;
    _76 = 3u;
    uint _201 = 70u + _139;
    switch (_78)
    {
        case 4u:
        {
            _124 = 4u;
            break;
        }
        default:
        {
            _124 = 5u;
            break;
        }
    }
    switch (_124)
    {
        case 4u:
        {
            _64[_192] = _201;
            break;
        }
        default:
        {
            _67[_192] = _201;
            break;
        }
    }
    _82 = _182 + 2u;
    _13._m0[_82] = _64[0u];
    _84 = _182 + 3u;
    _13._m0[_84] = _67[0u];
    _86 = _182 + 4u;
    _13._m0[_86] = _76;
    _61 = _147;
    _88 = 1u;
    if (_61)
    {
        _90 = 4u;
    }
    else
    {
        _90 = 5u;
    }
    _61 = !_61;
    uint _232 = _88;
    _88 = _232 + uint(1);
    switch (_90)
    {
        case 4u:
        {
            _126 = 4u;
            break;
        }
        default:
        {
            _126 = 5u;
            break;
        }
    }
    switch (_126)
    {
        case 4u:
        {
            _128 = _64[_232];
            break;
        }
        default:
        {
            _128 = _67[_232];
            break;
        }
    }
    uint _248 = _128 + 5u;
    switch (_126)
    {
        case 4u:
        {
            _64[_232] = _248;
            break;
        }
        default:
        {
            _67[_232] = _248;
            break;
        }
    }
    _92 = _182 + 18u;
    _13._m0[_92] = _88;
    _94 = _182 + 5u;
    _13._m0[_94] = uint(_61);
    _96 = _182 + 6u;
    _13._m0[_96] = _64[1u];
    _98 = _182 + 7u;
    _13._m0[_98] = _67[1u];
    _61 = _147;
    _69 = 0u;
    uint _274 = 90u + _139;
    if (_61)
    {
        _69++;
        _100 = 4u;
    }
    else
    {
        _69 += 2u;
        _100 = 5u;
    }
    uint _284 = _69;
    _69 = _284 + uint(1);
    switch (_100)
    {
        case 4u:
        {
            _130 = 4u;
            break;
        }
        default:
        {
            _130 = 5u;
            break;
        }
    }
    switch (_130)
    {
        case 4u:
        {
            _64[_284] = _274;
            break;
        }
        default:
        {
            _67[_284] = _274;
            break;
        }
    }
    _102 = _182 + 8u;
    _13._m0[_102] = _69;
    _104 = _182 + 9u;
    _13._m0[_104] = _64[0u];
    _106 = _182 + 10u;
    _13._m0[_106] = _64[1u];
    _108 = _182 + 11u;
    _13._m0[_108] = _64[2u];
    _110 = _182 + 12u;
    _13._m0[_110] = _64[3u];
    _112 = _182 + 13u;
    _13._m0[_112] = _67[0u];
    _114 = _182 + 14u;
    _13._m0[_114] = _67[1u];
    _116 = _182 + 15u;
    _13._m0[_116] = _67[2u];
    _118 = _182 + 16u;
    _13._m0[_118] = _67[3u];
}

