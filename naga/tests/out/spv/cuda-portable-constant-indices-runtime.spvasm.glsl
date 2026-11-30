/////////////////////////////////////////////////
// Entry point: "portable_indices<int>" (comp) //
/////////////////////////////////////////////////
#version 460
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _16
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) readonly buffer _22_21
{
    int _m0[][2][4];
} _21;

layout(set = 0, binding = 1, std430) buffer _25_24
{
    int _m0[][2];
} _24;

layout(set = 0, binding = 2, std140) uniform _28_27
{
    _16 _m0;
} _27;

layout(set = 0, binding = 0, std430) readonly buffer _31_30
{
    float _m0[][2][4];
} _30;

layout(set = 0, binding = 1, std430) buffer _34_33
{
    float _m0[][2];
} _33;

layout(set = 0, binding = 2, std140) uniform _37_36
{
    _16 _m0;
} _36;

void main()
{
    uint _132 = 0u;
    uint _126 = 0u;
    uint _120 = 0u;
    uint _114 = 0u;
    uint _108 = 0u;
    uint _102 = 0u;
    uint _96[2] = uint[](0u, 0u);
    uint _90 = 0u;
    uint _84 = 0u;
    uint _78 = 0u;
    uint _71[2] = uint[](0u, 0u);
    uint _63[2] = uint[](0u, 0u);
    uint _134 = 0u;
    uint _128 = 0u;
    uint _122 = 0u;
    uint _116 = 0u;
    uint _110 = 0u;
    uint _104 = 0u;
    uint _98 = 0u;
    uint _92[2] = uint[](0u, 0u);
    uint _86[2] = uint[](0u, 0u);
    uint _80[2] = uint[](0u, 0u);
    uint _73[2] = uint[](0u, 0u);
    uint _66[2] = uint[](0u, 0u);
    uint _130[2] = uint[](0u, 0u);
    uint _124[2] = uint[](0u, 0u);
    uint _118[2] = uint[](0u, 0u);
    uint _112[2] = uint[](0u, 0u);
    uint _106[2] = uint[](0u, 0u);
    uint _100[2] = uint[](0u, 0u);
    uint _94 = 0u;
    uint _88[2] = uint[](0u, 0u);
    uint _82[2] = uint[](0u, 0u);
    int _75[4] = int[](0, 0, 0, 0);
    uint _68 = 0u;
    _63 = uint[](0u, 0u);
    _63[0u] = 2u;
    _63[1u] = 0u;
    _66 = uint[](0u, 0u);
    _66[0u] = 3u;
    _66[1u] = 0u;
    uint _147 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_147 >= _27._m0._m0)
    {
        return;
    }
    _68 = _147;
    _71 = _63;
    uint _153 = _68;
    _68 = _153 + uint(1);
    _73 = _71;
    _73[1u] += _153;
    _75[0u] = 5;
    _75[1u] = 11;
    _75[2u] = 23;
    _75[3u] = 31;
    _78 = 1u;
    uint _166 = _78;
    _78 = _166 + uint(1);
    uint _172 = 1u + (_147 * 3u);
    _82 = _73;
    _84 = uint(0);
    _100 = _82;
    _100[1u] += _84;
    _102 = _100[0u];
    _104 = _100[1u];
    _80 = _66;
    _106 = _80;
    _106[1u] += _172;
    _108 = _106[0u];
    _110 = _106[1u];
    _24._m0[_110][uint(0)] = _21._m0[_104][1u][3u] + _75[2u];
    _88 = _73;
    _90 = uint(0);
    _112 = _88;
    _112[1u] += _90;
    _114 = _112[0u];
    _116 = _112[1u];
    _86 = _66;
    _118 = _86;
    _118[1u] += _172;
    _120 = _118[0u];
    _122 = _118[1u];
    _24._m0[_122][uint(1)] = _21._m0[_116][1u][3u] + _75[2u];
    _92 = _66;
    _94 = _172 + 1u;
    _124 = _92;
    _124[1u] += _94;
    _126 = _124[0u];
    _128 = _124[1u];
    _24._m0[_128][uint(0)] = int(_68);
    _96 = _66;
    _98 = _172 + 1u;
    _130 = _96;
    _130[1u] += _98;
    _132 = _130[0u];
    _134 = _130[1u];
    _24._m0[_134][uint(1)] = _75[_166] + int(_78);
}


///////////////////////////////////////////////////
// Entry point: "portable_indices<float>" (comp) //
///////////////////////////////////////////////////
#version 460
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _16
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) readonly buffer _22_21
{
    int _m0[][2][4];
} _21;

layout(set = 0, binding = 1, std430) buffer _25_24
{
    int _m0[][2];
} _24;

layout(set = 0, binding = 2, std140) uniform _28_27
{
    _16 _m0;
} _27;

layout(set = 0, binding = 0, std430) readonly buffer _31_30
{
    float _m0[][2][4];
} _30;

layout(set = 0, binding = 1, std430) buffer _34_33
{
    float _m0[][2];
} _33;

layout(set = 0, binding = 2, std140) uniform _37_36
{
    _16 _m0;
} _36;

void main()
{
    uint _352 = 0u;
    uint _346 = 0u;
    uint _340 = 0u;
    uint _334 = 0u;
    uint _328 = 0u;
    uint _322 = 0u;
    uint _316[2] = uint[](0u, 0u);
    uint _310 = 0u;
    uint _304 = 0u;
    uint _298 = 0u;
    uint _291[2] = uint[](0u, 0u);
    uint _285[2] = uint[](0u, 0u);
    uint _354 = 0u;
    uint _348 = 0u;
    uint _342 = 0u;
    uint _336 = 0u;
    uint _330 = 0u;
    uint _324 = 0u;
    uint _318 = 0u;
    uint _312[2] = uint[](0u, 0u);
    uint _306[2] = uint[](0u, 0u);
    uint _300[2] = uint[](0u, 0u);
    uint _293[2] = uint[](0u, 0u);
    uint _287[2] = uint[](0u, 0u);
    uint _350[2] = uint[](0u, 0u);
    uint _344[2] = uint[](0u, 0u);
    uint _338[2] = uint[](0u, 0u);
    uint _332[2] = uint[](0u, 0u);
    uint _326[2] = uint[](0u, 0u);
    uint _320[2] = uint[](0u, 0u);
    uint _314 = 0u;
    uint _308[2] = uint[](0u, 0u);
    uint _302[2] = uint[](0u, 0u);
    float _295[4] = float[](0.0, 0.0, 0.0, 0.0);
    uint _289 = 0u;
    _285 = uint[](0u, 0u);
    _285[0u] = 2u;
    _285[1u] = 0u;
    _287 = uint[](0u, 0u);
    _287[0u] = 3u;
    _287[1u] = 0u;
    uint _366 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_366 >= _36._m0._m0)
    {
        return;
    }
    _289 = _366;
    _291 = _285;
    uint _371 = _289;
    _289 = _371 + uint(1);
    _293 = _291;
    _293[1u] += _371;
    float _380 = float(5);
    _295[0u] = _380;
    float _382 = float(11);
    _295[1u] = _382;
    float _384 = float(23);
    _295[2u] = _384;
    float _386 = float(31);
    _295[3u] = _386;
    _298 = 1u;
    uint _388 = _298;
    _298 = _388 + uint(1);
    uint _394 = 1u + (_366 * 3u);
    _302 = _293;
    _304 = uint(0);
    _320 = _302;
    _320[1u] += _304;
    _322 = _320[0u];
    _324 = _320[1u];
    _300 = _287;
    _326 = _300;
    _326[1u] += _394;
    _328 = _326[0u];
    _330 = _326[1u];
    _33._m0[_330][uint(0)] = _30._m0[_324][1u][3u] + _295[2u];
    _308 = _293;
    _310 = uint(0);
    _332 = _308;
    _332[1u] += _310;
    _334 = _332[0u];
    _336 = _332[1u];
    _306 = _287;
    _338 = _306;
    _338[1u] += _394;
    _340 = _338[0u];
    _342 = _338[1u];
    _33._m0[_342][uint(1)] = _30._m0[_336][1u][3u] + _295[2u];
    _312 = _287;
    _314 = _394 + 1u;
    _344 = _312;
    _344[1u] += _314;
    _346 = _344[0u];
    _348 = _344[1u];
    _33._m0[_348][uint(0)] = float(_289);
    _316 = _287;
    _318 = _394 + 1u;
    _350 = _316;
    _350[1u] += _318;
    _352 = _350[0u];
    _354 = _350[1u];
    _33._m0[_354][uint(1)] = _295[_388] + float(_298);
}

