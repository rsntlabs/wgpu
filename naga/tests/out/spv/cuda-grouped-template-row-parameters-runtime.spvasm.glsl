////////////////////////////////////////////////////
// Entry point: "grouped_template_rows<7>" (comp) //
////////////////////////////////////////////////////
#version 460
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _11
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) readonly buffer _15_14
{
    int _m0[][3];
} _14;

layout(set = 0, binding = 1, std430) buffer _18_17
{
    int _m0[][2];
} _17;

layout(set = 0, binding = 2, std140) uniform _21_20
{
    _11 _m0;
} _20;

layout(set = 0, binding = 0, std430) readonly buffer _24_23
{
    int _m0[][3];
} _23;

layout(set = 0, binding = 1, std430) buffer _27_26
{
    int _m0[][2];
} _26;

layout(set = 0, binding = 2, std140) uniform _30_29
{
    _11 _m0;
} _29;

void main()
{
    uint _149 = 0u;
    uint _143 = 0u;
    uint _137 = 0u;
    uint _131 = 0u;
    uint _125 = 0u;
    uint _119 = 0u;
    uint _113 = 0u;
    int _107 = 0;
    uint _101[2] = uint[](0u, 0u);
    int _95 = 0;
    uint _89[2] = uint[](0u, 0u);
    uint _83[2] = uint[](0u, 0u);
    uint _77[2] = uint[](0u, 0u);
    uint _71[2] = uint[](0u, 0u);
    uint _64[2] = uint[](0u, 0u);
    uint _56[2] = uint[](0u, 0u);
    uint _145[2] = uint[](0u, 0u);
    uint _139[2] = uint[](0u, 0u);
    uint _133[2] = uint[](0u, 0u);
    uint _127[2] = uint[](0u, 0u);
    uint _121[2] = uint[](0u, 0u);
    uint _115[2] = uint[](0u, 0u);
    uint _109[2] = uint[](0u, 0u);
    uint _103 = 0u;
    uint _97[2] = uint[](0u, 0u);
    uint _91 = 0u;
    uint _85 = 0u;
    uint _79 = 0u;
    uint _73[2] = uint[](0u, 0u);
    uint _66[2] = uint[](0u, 0u);
    uint _59[2] = uint[](0u, 0u);
    uint _147 = 0u;
    uint _141 = 0u;
    uint _135 = 0u;
    uint _129 = 0u;
    uint _123 = 0u;
    uint _117 = 0u;
    uint _111 = 0u;
    uint _105 = 0u;
    uint _99 = 0u;
    uint _93 = 0u;
    uint _87[2] = uint[](0u, 0u);
    uint _81[2] = uint[](0u, 0u);
    int _75 = 0;
    int _68 = 0;
    uint _61 = 0u;
    _56 = uint[](0u, 0u);
    _56[0u] = 2u;
    _56[1u] = 0u;
    _59 = uint[](0u, 0u);
    _59[0u] = 3u;
    _59[1u] = 0u;
    uint _162 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_162 >= _20._m0._m0)
    {
        return;
    }
    uint _168 = 1u + (_162 * 3u);
    _61 = _162;
    _66 = _56;
    _91 = 0u;
    _93 = 0u;
    _95 = 0;
    _87 = _66;
    _89 = _87;
    uint _172 = _61;
    _61 = _172 + uint(1);
    _91 = _172;
    _93 = uint(2);
    _109 = _89;
    _109[1u] += _91;
    _111 = _109[0u];
    _113 = _109[1u];
    _95 = _14._m0[_113][_93];
    _68 = _95 + 7;
    _64 = _59;
    _115 = _64;
    _115[1u] += _168;
    _117 = _115[0u];
    _119 = _115[1u];
    _17._m0[_119][uint(0)] = _68;
    _73 = _56;
    _99 = 0u;
    _103 = 0u;
    _105 = 0u;
    _107 = 0;
    _97 = _73;
    _99 = _162;
    _101 = _97;
    _103 = _99;
    _105 = uint(1);
    _121 = _101;
    _121[1u] += _103;
    _123 = _121[0u];
    _125 = _121[1u];
    _107 = _14._m0[_125][_105];
    _75 = _107 + 7;
    _71 = _59;
    _127 = _71;
    _127[1u] += _168;
    _129 = _127[0u];
    _131 = _127[1u];
    _17._m0[_131][uint(1)] = _75;
    _81 = _56;
    _133 = _81;
    _133[1u] += _162;
    _135 = _133[0u];
    _137 = _133[1u];
    _77 = _59;
    _79 = _168 + 1u;
    _139 = _77;
    _139[1u] += _79;
    _141 = _139[0u];
    _143 = _139[1u];
    _17._m0[_143][uint(0)] = _14._m0[_137][uint(0)];
    _83 = _59;
    _85 = _168 + 1u;
    _145 = _83;
    _145[1u] += _85;
    _147 = _145[0u];
    _149 = _145[1u];
    _17._m0[_149][uint(1)] = int(_61);
}


/////////////////////////////////////////////////////
// Entry point: "grouped_template_rows<11>" (comp) //
/////////////////////////////////////////////////////
#version 460
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _11
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) readonly buffer _15_14
{
    int _m0[][3];
} _14;

layout(set = 0, binding = 1, std430) buffer _18_17
{
    int _m0[][2];
} _17;

layout(set = 0, binding = 2, std140) uniform _21_20
{
    _11 _m0;
} _20;

layout(set = 0, binding = 0, std430) readonly buffer _24_23
{
    int _m0[][3];
} _23;

layout(set = 0, binding = 1, std430) buffer _27_26
{
    int _m0[][2];
} _26;

layout(set = 0, binding = 2, std140) uniform _30_29
{
    _11 _m0;
} _29;

void main()
{
    uint _390 = 0u;
    uint _384 = 0u;
    uint _378 = 0u;
    uint _372 = 0u;
    uint _366 = 0u;
    uint _360 = 0u;
    uint _354 = 0u;
    int _348 = 0;
    uint _342[2] = uint[](0u, 0u);
    int _336 = 0;
    uint _330[2] = uint[](0u, 0u);
    uint _324[2] = uint[](0u, 0u);
    uint _318[2] = uint[](0u, 0u);
    uint _312[2] = uint[](0u, 0u);
    uint _306[2] = uint[](0u, 0u);
    uint _300[2] = uint[](0u, 0u);
    uint _386[2] = uint[](0u, 0u);
    uint _380[2] = uint[](0u, 0u);
    uint _374[2] = uint[](0u, 0u);
    uint _368[2] = uint[](0u, 0u);
    uint _362[2] = uint[](0u, 0u);
    uint _356[2] = uint[](0u, 0u);
    uint _350[2] = uint[](0u, 0u);
    uint _344 = 0u;
    uint _338[2] = uint[](0u, 0u);
    uint _332 = 0u;
    uint _326 = 0u;
    uint _320 = 0u;
    uint _314[2] = uint[](0u, 0u);
    uint _308[2] = uint[](0u, 0u);
    uint _302[2] = uint[](0u, 0u);
    uint _388 = 0u;
    uint _382 = 0u;
    uint _376 = 0u;
    uint _370 = 0u;
    uint _364 = 0u;
    uint _358 = 0u;
    uint _352 = 0u;
    uint _346 = 0u;
    uint _340 = 0u;
    uint _334 = 0u;
    uint _328[2] = uint[](0u, 0u);
    uint _322[2] = uint[](0u, 0u);
    int _316 = 0;
    int _310 = 0;
    uint _304 = 0u;
    _300 = uint[](0u, 0u);
    _300[0u] = 2u;
    _300[1u] = 0u;
    _302 = uint[](0u, 0u);
    _302[0u] = 3u;
    _302[1u] = 0u;
    uint _402 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_402 >= _29._m0._m0)
    {
        return;
    }
    uint _407 = 1u + (_402 * 3u);
    _304 = _402;
    _308 = _300;
    _332 = 0u;
    _334 = 0u;
    _336 = 0;
    _328 = _308;
    _330 = _328;
    uint _411 = _304;
    _304 = _411 + uint(1);
    _332 = _411;
    _334 = uint(2);
    _350 = _330;
    _350[1u] += _332;
    _352 = _350[0u];
    _354 = _350[1u];
    _336 = _23._m0[_354][_334];
    _310 = _336 + 11;
    _306 = _302;
    _356 = _306;
    _356[1u] += _407;
    _358 = _356[0u];
    _360 = _356[1u];
    _26._m0[_360][uint(0)] = _310;
    _314 = _300;
    _340 = 0u;
    _344 = 0u;
    _346 = 0u;
    _348 = 0;
    _338 = _314;
    _340 = _402;
    _342 = _338;
    _344 = _340;
    _346 = uint(1);
    _362 = _342;
    _362[1u] += _344;
    _364 = _362[0u];
    _366 = _362[1u];
    _348 = _23._m0[_366][_346];
    _316 = _348 + 11;
    _312 = _302;
    _368 = _312;
    _368[1u] += _407;
    _370 = _368[0u];
    _372 = _368[1u];
    _26._m0[_372][uint(1)] = _316;
    _322 = _300;
    _374 = _322;
    _374[1u] += _402;
    _376 = _374[0u];
    _378 = _374[1u];
    _318 = _302;
    _320 = _407 + 1u;
    _380 = _318;
    _380[1u] += _320;
    _382 = _380[0u];
    _384 = _380[1u];
    _26._m0[_384][uint(0)] = _23._m0[_378][uint(0)];
    _324 = _302;
    _326 = _407 + 1u;
    _386 = _324;
    _386[1u] += _326;
    _388 = _386[0u];
    _390 = _386[1u];
    _26._m0[_390][uint(1)] = int(_304);
}

