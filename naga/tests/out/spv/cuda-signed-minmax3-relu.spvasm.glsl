#version 460
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _7
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) readonly buffer _11_10
{
    int _m0[];
} _10;

layout(set = 0, binding = 1, std430) buffer _14_13
{
    uint _m0[];
} _13;

layout(set = 0, binding = 2, std140) uniform _17_16
{
    _7 _m0;
} _16;

int _23(int _20, int _21, int _22)
{
    return max(max(max(_20, _21), _22), 0);
}

int _34(int _31, int _32, int _33)
{
    return max(min(min(_31, _32), _33), 0);
}

void main()
{
    bool _118 = false;
    uint _112 = 0u;
    uint _106 = 0u;
    int _100 = 0;
    int _94 = 0;
    uint _87 = 0u;
    uint _81 = 0u;
    uint _75 = 0u;
    uint _116 = 0u;
    uint _110 = 0u;
    int _104 = 0;
    uint _98 = 0u;
    int _92 = 0;
    uint _85 = 0u;
    uint _79 = 0u;
    uint _72 = 0u;
    uint _114 = 0u;
    uint _108 = 0u;
    int _102 = 0;
    uint _96 = 0u;
    int _89 = 0;
    uint _83 = 0u;
    uint _77 = 0u;
    uint _128 = gl_LocalInvocationID.x + (gl_WorkGroupID.x * 4u);
    if (_128 >= _16._m0._m0)
    {
        return;
    }
    uint _133 = 4u + (_128 * 12u);
    _72 = _128 * 3u;
    int _138 = _10._m0[_72];
    _75 = (_128 * 3u) + 1u;
    int _143 = _10._m0[_75];
    _77 = (_128 * 3u) + 2u;
    int _148 = _10._m0[_77];
    _13._m0[_133] = uint(max(max(max(_138, _143), _148), 0));
    _79 = _133 + 1u;
    _13._m0[_79] = uint(max(min(min(_138, _143), _148), 0));
    _81 = _133 + 2u;
    _13._m0[_81] = uint(_23(_138, _143, _148));
    _83 = _133 + 3u;
    _13._m0[_83] = uint(_34(_138, _143, _148));
    _85 = 0u;
    uint _172 = _85;
    _85 = _172 + uint(1);
    _89 = (int(_172) * 3) + 1;
    uint _179 = _85;
    _85 = _179 + uint(1);
    _92 = 10 - (int(_179) * 2);
    uint _186 = _85;
    _85 = _186 + uint(1);
    _94 = (int(_186) * 5) + 2;
    _87 = _133 + 4u;
    _13._m0[_87] = uint(max(max(max(_89, _92), _94), 0));
    _96 = _133 + 6u;
    _13._m0[_96] = _85;
    _85 = 0u;
    uint _204 = _85;
    _85 = _204 + uint(1);
    _100 = (int(_204) * 3) + 1;
    uint _211 = _85;
    _85 = _211 + uint(1);
    _102 = 10 - (int(_211) * 2);
    uint _218 = _85;
    _85 = _218 + uint(1);
    _104 = (int(_218) * 5) + 2;
    _98 = _133 + 5u;
    _13._m0[_98] = uint(max(min(min(_100, _102), _104), 0));
    _106 = _133 + 7u;
    _13._m0[_106] = _85;
    _108 = _128 * 3u;
    uint _237 = _108;
    _108 = _237 + uint(1);
    uint _242 = _108;
    _108 = _242 + uint(1);
    uint _247 = _108;
    _108 = _247 + uint(1);
    _110 = _133 + 8u;
    _13._m0[_110] = uint(max(max(max(_10._m0[_237], _10._m0[_242]), _10._m0[_247]), 0));
    _108 = _128 * 3u;
    uint _260 = _108;
    _108 = _260 + uint(1);
    uint _265 = _108;
    _108 = _265 + uint(1);
    uint _270 = _108;
    _108 = _270 + uint(1);
    _112 = _133 + 9u;
    _13._m0[_112] = uint(max(min(min(_10._m0[_260], _10._m0[_265]), _10._m0[_270]), 0));
    _114 = _133 + 10u;
    _13._m0[_114] = _108;
    int _286 = -1;
    bool _290 = max(min(min(_286, 3), 7), 0) == 0;
    _118 = _290;
    if (_290)
    {
        int _293 = -1;
        _118 = max(max(max(_293, 3), 7), 0) == 7;
    }
    _116 = _133 + 11u;
    _13._m0[_116] = uint(_118);
}

