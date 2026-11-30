////////////////////////////////////////////////////
// Entry point: "multi_axis_rows<int,2,3>" (comp) //
////////////////////////////////////////////////////
#version 460
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _22
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) readonly buffer _28_27
{
    int _m0[][2][2][3][2][3];
} _27;

layout(set = 0, binding = 1, std430) buffer _31_30
{
    int _m0[][2];
} _30;

layout(set = 0, binding = 2, std140) uniform _34_33
{
    _22 _m0;
} _33;

layout(set = 0, binding = 0, std430) readonly buffer _37_36
{
    float _m0[][2][3][2][3][3];
} _36;

layout(set = 0, binding = 1, std430) buffer _40_39
{
    float _m0[][2];
} _39;

layout(set = 0, binding = 2, std140) uniform _43_42
{
    _22 _m0;
} _42;

void main()
{
    uint _146 = 0u;
    uint _140 = 0u;
    uint _134 = 0u;
    uint _128 = 0u;
    uint _122 = 0u;
    int _116 = 0;
    uint _110 = 0u;
    uint _104 = 0u;
    uint _98 = 0u;
    uint _91[2] = uint[](0u, 0u);
    uint _85[2] = uint[](0u, 0u);
    uint _79[2] = uint[](0u, 0u);
    uint _71[2] = uint[](0u, 0u);
    uint _148 = 0u;
    uint _142 = 0u;
    uint _136 = 0u;
    uint _130 = 0u;
    uint _124 = 0u;
    uint _118[2] = uint[](0u, 0u);
    uint _112 = 0u;
    uint _106 = 0u;
    uint _100[2] = uint[](0u, 0u);
    int _93 = 0;
    uint _87[2] = uint[](0u, 0u);
    uint _81 = 0u;
    uint _74[2] = uint[](0u, 0u);
    uint _144[2] = uint[](0u, 0u);
    uint _138[2] = uint[](0u, 0u);
    uint _132[2] = uint[](0u, 0u);
    uint _126[2] = uint[](0u, 0u);
    uint _120[2] = uint[](0u, 0u);
    uint _114 = 0u;
    uint _108 = 0u;
    uint _102[2] = uint[](0u, 0u);
    uint _96[2] = uint[](0u, 0u);
    uint _89 = 0u;
    uint _83[2] = uint[](0u, 0u);
    uint _76 = 0u;
    _71 = uint[](0u, 0u);
    _71[0u] = 2u;
    _71[1u] = 0u;
    _74 = uint[](0u, 0u);
    _74[0u] = 3u;
    _74[1u] = 0u;
    uint _161 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_161 >= _33._m0._m0)
    {
        return;
    }
    _76 = _161;
    _79 = _71;
    uint _167 = _76;
    _76 = _167 + uint(1);
    _104 = 0u;
    _106 = 0u;
    _108 = 0u;
    _110 = 0u;
    _112 = 0u;
    _114 = 0u;
    _116 = 0;
    _100 = _79;
    _100[1u] += _167;
    _102 = _100;
    _104 = uint(0);
    _106 = uint(1);
    int _178 = 2 - 1;
    _108 = uint(_178);
    int _180 = 3 - 1;
    _110 = uint(_180);
    int _182 = 2 - 1;
    _112 = uint(_182);
    _114 = uint(2);
    _120 = _102;
    _120[1u] += _104;
    _122 = _120[0u];
    _124 = _120[1u];
    _116 = _27._m0[_124][_106][_108][_110][_112][_114];
    uint _211 = 1u + (_161 * 3u);
    _81 = 288u;
    _83 = _74;
    _126 = _83;
    _126[1u] += _211;
    _128 = _126[0u];
    _130 = _126[1u];
    _30._m0[_130][uint(0)] = _116;
    _85 = _74;
    _132 = _85;
    _132[1u] += _211;
    _134 = _132[0u];
    _136 = _132[1u];
    _30._m0[_136][uint(1)] = int(_76);
    _91 = _71;
    _118 = _91;
    int _243 = 10 * 2;
    _93 = _243 + 3;
    _87 = _74;
    _89 = _211 + 1u;
    _138 = _87;
    _138[1u] += _89;
    _140 = _138[0u];
    _142 = _138[1u];
    _30._m0[_142][uint(0)] = _93;
    _96 = _74;
    _98 = _211 + 1u;
    _144 = _96;
    _144[1u] += _98;
    _146 = _144[0u];
    _148 = _144[1u];
    _30._m0[_148][uint(1)] = int(_81);
}


//////////////////////////////////////////////////////
// Entry point: "multi_axis_rows<float,3,2>" (comp) //
//////////////////////////////////////////////////////
#version 460
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _22
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) readonly buffer _28_27
{
    int _m0[][2][2][3][2][3];
} _27;

layout(set = 0, binding = 1, std430) buffer _31_30
{
    int _m0[][2];
} _30;

layout(set = 0, binding = 2, std140) uniform _34_33
{
    _22 _m0;
} _33;

layout(set = 0, binding = 0, std430) readonly buffer _37_36
{
    float _m0[][2][3][2][3][3];
} _36;

layout(set = 0, binding = 1, std430) buffer _40_39
{
    float _m0[][2];
} _39;

layout(set = 0, binding = 2, std140) uniform _43_42
{
    _22 _m0;
} _42;

void main()
{
    uint _364 = 0u;
    uint _358 = 0u;
    uint _352 = 0u;
    uint _346 = 0u;
    uint _340 = 0u;
    float _333 = 0.0;
    uint _327 = 0u;
    uint _321 = 0u;
    uint _315 = 0u;
    uint _309[2] = uint[](0u, 0u);
    uint _303[2] = uint[](0u, 0u);
    uint _297[2] = uint[](0u, 0u);
    uint _291[2] = uint[](0u, 0u);
    uint _366 = 0u;
    uint _360 = 0u;
    uint _354 = 0u;
    uint _348 = 0u;
    uint _342 = 0u;
    uint _336[2] = uint[](0u, 0u);
    uint _329 = 0u;
    uint _323 = 0u;
    uint _317[2] = uint[](0u, 0u);
    int _311 = 0;
    uint _305[2] = uint[](0u, 0u);
    uint _299 = 0u;
    uint _293[2] = uint[](0u, 0u);
    uint _362[2] = uint[](0u, 0u);
    uint _356[2] = uint[](0u, 0u);
    uint _350[2] = uint[](0u, 0u);
    uint _344[2] = uint[](0u, 0u);
    uint _338[2] = uint[](0u, 0u);
    uint _331 = 0u;
    uint _325 = 0u;
    uint _319[2] = uint[](0u, 0u);
    uint _313[2] = uint[](0u, 0u);
    uint _307 = 0u;
    uint _301[2] = uint[](0u, 0u);
    uint _295 = 0u;
    _291 = uint[](0u, 0u);
    _291[0u] = 2u;
    _291[1u] = 0u;
    _293 = uint[](0u, 0u);
    _293[0u] = 3u;
    _293[1u] = 0u;
    uint _378 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_378 >= _42._m0._m0)
    {
        return;
    }
    _295 = _378;
    _297 = _291;
    uint _383 = _295;
    _295 = _383 + uint(1);
    _321 = 0u;
    _323 = 0u;
    _325 = 0u;
    _327 = 0u;
    _329 = 0u;
    _331 = 0u;
    _333 = 0.0;
    _317 = _297;
    _317[1u] += _383;
    _319 = _317;
    _321 = uint(0);
    _323 = uint(1);
    int _394 = 3 - 1;
    _325 = uint(_394);
    int _396 = 2 - 1;
    _327 = uint(_396);
    int _398 = 3 - 1;
    _329 = uint(_398);
    _331 = uint(2);
    _338 = _319;
    _338[1u] += _321;
    _340 = _338[0u];
    _342 = _338[1u];
    _333 = _36._m0[_342][_323][_325][_327][_329][_331];
    uint _427 = 1u + (_378 * 3u);
    _299 = 432u;
    _301 = _293;
    _344 = _301;
    _344[1u] += _427;
    _346 = _344[0u];
    _348 = _344[1u];
    _39._m0[_348][uint(0)] = _333;
    _303 = _293;
    _350 = _303;
    _350[1u] += _427;
    _352 = _350[0u];
    _354 = _350[1u];
    _39._m0[_354][uint(1)] = float(_295);
    _309 = _291;
    _336 = _309;
    int _459 = 10 * 3;
    _311 = _459 + 2;
    _305 = _293;
    _307 = _427 + 1u;
    _356 = _305;
    _356[1u] += _307;
    _358 = _356[0u];
    _360 = _356[1u];
    _39._m0[_360][uint(0)] = float(_311);
    _313 = _293;
    _315 = _427 + 1u;
    _362 = _313;
    _362[1u] += _315;
    _364 = _362[0u];
    _366 = _362[1u];
    _39._m0[_366][uint(1)] = float(_299);
}

