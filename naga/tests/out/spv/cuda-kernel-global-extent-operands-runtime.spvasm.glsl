/////////////////////////////////////////////////////
// Entry point: "global_extent_rows<int,0>" (comp) //
/////////////////////////////////////////////////////
#version 460
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _22
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) readonly buffer _30_29
{
    int _m0[][2][1][3];
} _29;

layout(set = 0, binding = 1, std430) buffer _33_32
{
    int _m0[][2];
} _32;

layout(set = 0, binding = 2, std140) uniform _36_35
{
    _22 _m0;
} _35;

layout(set = 0, binding = 0, std430) readonly buffer _39_38
{
    float _m0[][5][4][3];
} _38;

layout(set = 0, binding = 1, std430) buffer _42_41
{
    float _m0[][2];
} _41;

layout(set = 0, binding = 2, std140) uniform _45_44
{
    _22 _m0;
} _44;

void main()
{
    uint _142 = 0u;
    uint _136 = 0u;
    uint _130 = 0u;
    uint _124 = 0u;
    uint _118 = 0u;
    uint _112[2] = uint[](0u, 0u);
    uint _106[2] = uint[](0u, 0u);
    uint _100 = 0u;
    uint _94 = 0u;
    uint _88 = 0u;
    uint _82 = 0u;
    uint _76[2] = uint[](0u, 0u);
    bool _67 = false;
    uint _144 = 0u;
    uint _138 = 0u;
    uint _132 = 0u;
    uint _126 = 0u;
    uint _120 = 0u;
    uint _114 = 0u;
    uint _108[2] = uint[](0u, 0u);
    uint _102 = 0u;
    uint _96[2] = uint[](0u, 0u);
    uint _90 = 0u;
    uint _84[2] = uint[](0u, 0u);
    uint _78 = 0u;
    uint _70 = 0u;
    uint _140[2] = uint[](0u, 0u);
    uint _134[2] = uint[](0u, 0u);
    uint _128[2] = uint[](0u, 0u);
    uint _122[2] = uint[](0u, 0u);
    uint _116[2] = uint[](0u, 0u);
    uint _110 = 0u;
    uint _104 = 0u;
    uint _98[2] = uint[](0u, 0u);
    uint _92 = 0u;
    uint _86[2] = uint[](0u, 0u);
    bool _80 = false;
    uint _73[2] = uint[](0u, 0u);
    _73 = uint[](0u, 0u);
    _73[0u] = 2u;
    _73[1u] = 0u;
    _76 = uint[](0u, 0u);
    _76[0u] = 3u;
    _76[1u] = 0u;
    uint _157 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_157 >= _35._m0._m0)
    {
        return;
    }
    _78 = _157;
    _84 = _73;
    uint _162 = _78;
    _78 = _162 + uint(1);
    _86 = _84;
    _86[1u] += _162;
    _88 = 24u;
    _90 = 12u;
    _92 = 2u;
    _94 = 1u;
    uint _171 = 1u + (_157 * 3u);
    _98 = _86;
    _100 = uint(0);
    _102 = _92 - 1u;
    _104 = _94 - 1u;
    _116 = _98;
    _116[1u] += _100;
    _118 = _116[0u];
    _120 = _116[1u];
    _96 = _76;
    _122 = _96;
    _122[1u] += _171;
    _124 = _122[0u];
    _126 = _122[1u];
    _32._m0[_126][uint(0)] = _29._m0[_120][_102][_104][uint(2)];
    _106 = _76;
    _128 = _106;
    _128[1u] += _171;
    _130 = _128[0u];
    _132 = _128[1u];
    _32._m0[_132][uint(1)] = int(_78);
    _108 = _76;
    _110 = _171 + 1u;
    _134 = _108;
    _134[1u] += _110;
    _136 = _134[0u];
    _138 = _134[1u];
    _32._m0[_138][uint(0)] = int(_88);
    _112 = _76;
    _114 = _171 + 1u;
    _140 = _112;
    _140[1u] += _114;
    _142 = _140[0u];
    _144 = _140[1u];
    _32._m0[_144][uint(1)] = int(_90);
}


///////////////////////////////////////////////////////
// Entry point: "global_extent_rows<float,3>" (comp) //
///////////////////////////////////////////////////////
#version 460
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _22
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) readonly buffer _30_29
{
    int _m0[][2][1][3];
} _29;

layout(set = 0, binding = 1, std430) buffer _33_32
{
    int _m0[][2];
} _32;

layout(set = 0, binding = 2, std140) uniform _36_35
{
    _22 _m0;
} _35;

layout(set = 0, binding = 0, std430) readonly buffer _39_38
{
    float _m0[][5][4][3];
} _38;

layout(set = 0, binding = 1, std430) buffer _42_41
{
    float _m0[][2];
} _41;

layout(set = 0, binding = 2, std140) uniform _45_44
{
    _22 _m0;
} _44;

void main()
{
    uint _346 = 0u;
    uint _340 = 0u;
    uint _334 = 0u;
    uint _328 = 0u;
    uint _322 = 0u;
    uint _316[2] = uint[](0u, 0u);
    uint _310[2] = uint[](0u, 0u);
    uint _304 = 0u;
    uint _298 = 0u;
    uint _292 = 0u;
    uint _286 = 0u;
    uint _280[2] = uint[](0u, 0u);
    bool _274 = false;
    uint _348 = 0u;
    uint _342 = 0u;
    uint _336 = 0u;
    uint _330 = 0u;
    uint _324 = 0u;
    uint _318 = 0u;
    uint _312[2] = uint[](0u, 0u);
    uint _306 = 0u;
    uint _300[2] = uint[](0u, 0u);
    uint _294 = 0u;
    uint _288[2] = uint[](0u, 0u);
    uint _282 = 0u;
    uint _276 = 0u;
    uint _344[2] = uint[](0u, 0u);
    uint _338[2] = uint[](0u, 0u);
    uint _332[2] = uint[](0u, 0u);
    uint _326[2] = uint[](0u, 0u);
    uint _320[2] = uint[](0u, 0u);
    uint _314 = 0u;
    uint _308 = 0u;
    uint _302[2] = uint[](0u, 0u);
    uint _296 = 0u;
    uint _290[2] = uint[](0u, 0u);
    bool _284 = false;
    uint _278[2] = uint[](0u, 0u);
    _278 = uint[](0u, 0u);
    _278[0u] = 2u;
    _278[1u] = 0u;
    _280 = uint[](0u, 0u);
    _280[0u] = 3u;
    _280[1u] = 0u;
    uint _360 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_360 >= _44._m0._m0)
    {
        return;
    }
    _282 = _360;
    _288 = _278;
    uint _365 = _282;
    _282 = _365 + uint(1);
    _290 = _288;
    _290[1u] += _365;
    _292 = 240u;
    _294 = 48u;
    _296 = 5u;
    _298 = 4u;
    uint _374 = 1u + (_360 * 3u);
    _302 = _290;
    _304 = uint(0);
    _306 = _296 - 1u;
    _308 = _298 - 1u;
    _320 = _302;
    _320[1u] += _304;
    _322 = _320[0u];
    _324 = _320[1u];
    _300 = _280;
    _326 = _300;
    _326[1u] += _374;
    _328 = _326[0u];
    _330 = _326[1u];
    _41._m0[_330][uint(0)] = _38._m0[_324][_306][_308][uint(2)];
    _310 = _280;
    _332 = _310;
    _332[1u] += _374;
    _334 = _332[0u];
    _336 = _332[1u];
    _41._m0[_336][uint(1)] = float(_282);
    _312 = _280;
    _314 = _374 + 1u;
    _338 = _312;
    _338[1u] += _314;
    _340 = _338[0u];
    _342 = _338[1u];
    _41._m0[_342][uint(0)] = float(_292);
    _316 = _280;
    _318 = _374 + 1u;
    _344 = _316;
    _344[1u] += _318;
    _346 = _344[0u];
    _348 = _344[1u];
    _41._m0[_348][uint(1)] = float(_294);
}

