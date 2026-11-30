//////////////////////////////////////////////////
// Entry point: "query_extent_rows<int>" (comp) //
//////////////////////////////////////////////////
#version 460
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _19
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) readonly buffer _24_23
{
    int _m0[][1][1][3];
} _23;

layout(set = 0, binding = 1, std430) buffer _27_26
{
    int _m0[][2];
} _26;

layout(set = 0, binding = 2, std140) uniform _30_29
{
    _19 _m0;
} _29;

layout(set = 0, binding = 0, std430) readonly buffer _33_32
{
    vec2 _m0[][2][2][3];
} _32;

layout(set = 0, binding = 1, std430) buffer _36_35
{
    int _m0[][2];
} _35;

layout(set = 0, binding = 2, std140) uniform _39_38
{
    _19 _m0;
} _38;

int _43(int _42)
{
    return _42;
}

void main()
{
    uint _153 = 0u;
    uint _147 = 0u;
    uint _141 = 0u;
    uint _135 = 0u;
    uint _129 = 0u;
    uint _123 = 0u;
    uint _117[2] = uint[](0u, 0u);
    uint _111 = 0u;
    uint _105[2] = uint[](0u, 0u);
    uint _99 = 0u;
    uint _93[2] = uint[](0u, 0u);
    uint _85[2] = uint[](0u, 0u);
    uint _149[2] = uint[](0u, 0u);
    uint _143[2] = uint[](0u, 0u);
    uint _137[2] = uint[](0u, 0u);
    uint _131[2] = uint[](0u, 0u);
    uint _125[2] = uint[](0u, 0u);
    uint _119 = 0u;
    uint _113 = 0u;
    uint _107[2] = uint[](0u, 0u);
    uint _101 = 0u;
    uint _95[2] = uint[](0u, 0u);
    uint _88[2] = uint[](0u, 0u);
    uint _151 = 0u;
    uint _145 = 0u;
    uint _139 = 0u;
    uint _133 = 0u;
    uint _127 = 0u;
    uint _121[2] = uint[](0u, 0u);
    uint _115[2] = uint[](0u, 0u);
    uint _109 = 0u;
    uint _103 = 0u;
    uint _97 = 0u;
    uint _90 = 0u;
    _85 = uint[](0u, 0u);
    _85[0u] = 2u;
    _85[1u] = 0u;
    _88 = uint[](0u, 0u);
    _88[0u] = 3u;
    _88[1u] = 0u;
    uint _166 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_166 >= _29._m0._m0)
    {
        return;
    }
    _90 = _166;
    _93 = _85;
    uint _172 = _90;
    _90 = _172 + uint(1);
    _95 = _93;
    _95[1u] += _172;
    _97 = 12u;
    _99 = 12u;
    _101 = 1u;
    _103 = 1u;
    uint _181 = 1u + (_166 * 3u);
    _107 = _95;
    _109 = uint(0);
    _111 = _101 - 1u;
    _113 = _103 - 1u;
    _125 = _107;
    _125[1u] += _109;
    _127 = _125[0u];
    _129 = _125[1u];
    _105 = _88;
    _131 = _105;
    _131[1u] += _181;
    _133 = _131[0u];
    _135 = _131[1u];
    _26._m0[_135][uint(0)] = _43(_23._m0[_129][_111][_113][uint(2)]);
    _115 = _88;
    _137 = _115;
    _137[1u] += _181;
    _139 = _137[0u];
    _141 = _137[1u];
    _26._m0[_141][uint(1)] = int(_90);
    _117 = _88;
    _119 = _181 + 1u;
    _143 = _117;
    _143[1u] += _119;
    _145 = _143[0u];
    _147 = _143[1u];
    _26._m0[_147][uint(0)] = int(_97);
    _121 = _88;
    _123 = _181 + 1u;
    _149 = _121;
    _149[1u] += _123;
    _151 = _149[0u];
    _153 = _149[1u];
    _26._m0[_153][uint(1)] = int(_99);
}


/////////////////////////////////////////////////////
// Entry point: "query_extent_rows<float2>" (comp) //
/////////////////////////////////////////////////////
#version 460
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _19
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) readonly buffer _24_23
{
    int _m0[][1][1][3];
} _23;

layout(set = 0, binding = 1, std430) buffer _27_26
{
    int _m0[][2];
} _26;

layout(set = 0, binding = 2, std140) uniform _30_29
{
    _19 _m0;
} _29;

layout(set = 0, binding = 0, std430) readonly buffer _33_32
{
    vec2 _m0[][2][2][3];
} _32;

layout(set = 0, binding = 1, std430) buffer _36_35
{
    int _m0[][2];
} _35;

layout(set = 0, binding = 2, std140) uniform _39_38
{
    _19 _m0;
} _38;

int _48(vec2 _47)
{
    vec2 _50 = vec2(0.0);
    _50 = _47;
    return int(clamp(_50.x + _50.y, -2147483648.0, 2147483520.0));
}

void main()
{
    uint _350[2] = uint[](0u, 0u);
    uint _344[2] = uint[](0u, 0u);
    uint _338[2] = uint[](0u, 0u);
    uint _332[2] = uint[](0u, 0u);
    uint _326 = 0u;
    uint _320 = 0u;
    uint _314[2] = uint[](0u, 0u);
    uint _308 = 0u;
    uint _302[2] = uint[](0u, 0u);
    uint _296 = 0u;
    uint _290[2] = uint[](0u, 0u);
    uint _284[2] = uint[](0u, 0u);
    uint _352 = 0u;
    uint _346 = 0u;
    uint _340 = 0u;
    uint _334 = 0u;
    uint _328 = 0u;
    vec2 _322 = vec2(0.0);
    uint _316 = 0u;
    uint _310 = 0u;
    uint _304[2] = uint[](0u, 0u);
    uint _298 = 0u;
    uint _292[2] = uint[](0u, 0u);
    uint _286[2] = uint[](0u, 0u);
    uint _354 = 0u;
    uint _348 = 0u;
    uint _342 = 0u;
    uint _336 = 0u;
    vec2 _330 = vec2(0.0);
    uint _324[2] = uint[](0u, 0u);
    uint _318[2] = uint[](0u, 0u);
    uint _312[2] = uint[](0u, 0u);
    uint _306 = 0u;
    uint _300 = 0u;
    uint _294 = 0u;
    uint _288 = 0u;
    _284 = uint[](0u, 0u);
    _284[0u] = 2u;
    _284[1u] = 0u;
    _286 = uint[](0u, 0u);
    _286[0u] = 3u;
    _286[1u] = 0u;
    uint _366 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_366 >= _38._m0._m0)
    {
        return;
    }
    _288 = _366;
    _290 = _284;
    uint _371 = _288;
    _288 = _371 + uint(1);
    _292 = _290;
    _292[1u] += _371;
    _294 = 96u;
    _296 = 48u;
    _298 = 2u;
    _300 = 2u;
    uint _380 = 1u + (_366 * 3u);
    _304 = _292;
    _306 = uint(0);
    _308 = _298 - 1u;
    _310 = _300 - 1u;
    _324 = _304;
    _324[1u] += _306;
    _326 = _324[0u];
    _328 = _324[1u];
    _330 = _32._m0[_328][_308][_310][uint(2)];
    _322 = _330;
    _302 = _286;
    _332 = _302;
    _332[1u] += _380;
    _334 = _332[0u];
    _336 = _332[1u];
    _35._m0[_336][uint(0)] = _48(_322);
    _312 = _286;
    _338 = _312;
    _338[1u] += _380;
    _340 = _338[0u];
    _342 = _338[1u];
    _35._m0[_342][uint(1)] = int(_288);
    _314 = _286;
    _316 = _380 + 1u;
    _344 = _314;
    _344[1u] += _316;
    _346 = _344[0u];
    _348 = _344[1u];
    _35._m0[_348][uint(0)] = int(_294);
    _318 = _286;
    _320 = _380 + 1u;
    _350 = _318;
    _350[1u] += _320;
    _352 = _350[0u];
    _354 = _350[1u];
    _35._m0[_354][uint(1)] = int(_296);
}

