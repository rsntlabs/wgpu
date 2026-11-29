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

int _22(int _20, int _21)
{
    return max(max(_20, _21), 0);
}

int _31(int _29, int _30)
{
    return max(min(_29, _30), 0);
}

void main()
{
    bool _107 = false;
    uint _101 = 0u;
    uint _95 = 0u;
    uint _89 = 0u;
    int _82 = 0;
    uint _76 = 0u;
    uint _70 = 0u;
    uint _105 = 0u;
    uint _99 = 0u;
    int _93 = 0;
    uint _87 = 0u;
    uint _80 = 0u;
    uint _74 = 0u;
    uint _67 = 0u;
    uint _103 = 0u;
    uint _97 = 0u;
    int _91 = 0;
    int _85 = 0;
    uint _78 = 0u;
    uint _72 = 0u;
    uint _117 = gl_LocalInvocationID.x + (gl_WorkGroupID.x * 4u);
    if (_117 >= _16._m0._m0)
    {
        return;
    }
    uint _122 = 4u + (_117 * 12u);
    _67 = _117 * 2u;
    int _127 = _10._m0[_67];
    _70 = (_117 * 2u) + 1u;
    int _132 = _10._m0[_70];
    _13._m0[_122] = uint(max(max(_127, _132), 0));
    _72 = _122 + 1u;
    _13._m0[_72] = uint(max(min(_127, _132), 0));
    _74 = _122 + 2u;
    _13._m0[_74] = uint(_22(_127, _132));
    _76 = _122 + 3u;
    _13._m0[_76] = uint(_31(_127, _132));
    _78 = 0u;
    uint _154 = _78;
    _78 = _154 + uint(1);
    _82 = (int(_154) * 3) + 1;
    uint _161 = _78;
    _78 = _161 + uint(1);
    _85 = 10 - (int(_161) * 2);
    _80 = _122 + 4u;
    _13._m0[_80] = uint(max(max(_82, _85), 0));
    _87 = _122 + 6u;
    _13._m0[_87] = _78;
    _78 = 0u;
    uint _178 = _78;
    _78 = _178 + uint(1);
    _91 = (int(_178) * 3) + 1;
    uint _185 = _78;
    _78 = _185 + uint(1);
    _93 = 10 - (int(_185) * 2);
    _89 = _122 + 5u;
    _13._m0[_89] = uint(max(min(_91, _93), 0));
    _95 = _122 + 7u;
    _13._m0[_95] = _78;
    _97 = _117 * 2u;
    uint _203 = _97;
    _97 = _203 + uint(1);
    uint _208 = _97;
    _97 = _208 + uint(1);
    _99 = _122 + 8u;
    _13._m0[_99] = uint(max(max(_10._m0[_203], _10._m0[_208]), 0));
    _97 = _117 * 2u;
    uint _220 = _97;
    _97 = _220 + uint(1);
    uint _225 = _97;
    _97 = _225 + uint(1);
    _101 = _122 + 9u;
    _13._m0[_101] = uint(max(min(_10._m0[_220], _10._m0[_225]), 0));
    _103 = _122 + 10u;
    _13._m0[_103] = _97;
    int _240 = -1;
    bool _243 = max(min(_240, 7), 0) == 0;
    _107 = _243;
    if (_243)
    {
        int _246 = -1;
        _107 = max(max(_246, 7), 0) == 7;
    }
    _105 = _122 + 11u;
    _13._m0[_105] = uint(_107);
}

