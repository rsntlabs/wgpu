//////////////////////////////////////////////////
// Entry point: "inner_axis_rows<int,3>" (comp) //
//////////////////////////////////////////////////
#version 460
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _19
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) readonly buffer _25_24
{
    int _m0[][2][3][3];
} _24;

layout(set = 0, binding = 1, std430) buffer _28_27
{
    int _m0[][2];
} _27;

layout(set = 0, binding = 2, std140) uniform _31_30
{
    _19 _m0;
} _30;

layout(set = 0, binding = 0, std430) readonly buffer _34_33
{
    float _m0[][2][4][3];
} _33;

layout(set = 0, binding = 1, std430) buffer _37_36
{
    float _m0[][2];
} _36;

layout(set = 0, binding = 2, std140) uniform _40_39
{
    _19 _m0;
} _39;

void main()
{
    uint _135[2] = uint[](0u, 0u);
    uint _129[2] = uint[](0u, 0u);
    uint _123[2] = uint[](0u, 0u);
    uint _117[2] = uint[](0u, 0u);
    uint _111[2] = uint[](0u, 0u);
    uint _105 = 0u;
    uint _99 = 0u;
    uint _93 = 0u;
    uint _86[2] = uint[](0u, 0u);
    uint _80[2] = uint[](0u, 0u);
    uint _74[2] = uint[](0u, 0u);
    uint _66[2] = uint[](0u, 0u);
    uint _137 = 0u;
    uint _131 = 0u;
    uint _125 = 0u;
    uint _119 = 0u;
    uint _113 = 0u;
    int _107 = 0;
    uint _101 = 0u;
    uint _95[2] = uint[](0u, 0u);
    int _88 = 0;
    uint _82[2] = uint[](0u, 0u);
    uint _76 = 0u;
    uint _69[2] = uint[](0u, 0u);
    uint _139 = 0u;
    uint _133 = 0u;
    uint _127 = 0u;
    uint _121 = 0u;
    uint _115 = 0u;
    uint _109[2] = uint[](0u, 0u);
    uint _103 = 0u;
    uint _97[2] = uint[](0u, 0u);
    uint _91[2] = uint[](0u, 0u);
    uint _84 = 0u;
    uint _78[2] = uint[](0u, 0u);
    uint _71 = 0u;
    _66 = uint[](0u, 0u);
    _66[0u] = 2u;
    _66[1u] = 0u;
    _69 = uint[](0u, 0u);
    _69[0u] = 3u;
    _69[1u] = 0u;
    uint _152 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_152 >= _30._m0._m0)
    {
        return;
    }
    _71 = _152;
    _74 = _66;
    uint _158 = _71;
    _71 = _158 + uint(1);
    _99 = 0u;
    _101 = 0u;
    _103 = 0u;
    _105 = 0u;
    _107 = 0;
    _95 = _74;
    _95[1u] += _158;
    _97 = _95;
    _99 = uint(0);
    _101 = uint(1);
    int _169 = 3 - 1;
    _103 = uint(_169);
    _105 = uint(2);
    _111 = _97;
    _111[1u] += _99;
    _113 = _111[0u];
    _115 = _111[1u];
    _107 = _24._m0[_115][_101][_103][_105];
    uint _194 = 1u + (_152 * 3u);
    _76 = 72u;
    _78 = _69;
    _117 = _78;
    _117[1u] += _194;
    _119 = _117[0u];
    _121 = _117[1u];
    _27._m0[_121][uint(0)] = _107;
    _80 = _69;
    _123 = _80;
    _123[1u] += _194;
    _125 = _123[0u];
    _127 = _123[1u];
    _27._m0[_127][uint(1)] = int(_71);
    _86 = _66;
    _109 = _86;
    _88 = 3;
    _82 = _69;
    _84 = _194 + 1u;
    _129 = _82;
    _129[1u] += _84;
    _131 = _129[0u];
    _133 = _129[1u];
    _27._m0[_133][uint(0)] = _88;
    _91 = _69;
    _93 = _194 + 1u;
    _135 = _91;
    _135[1u] += _93;
    _137 = _135[0u];
    _139 = _135[1u];
    _27._m0[_139][uint(1)] = int(_76);
}


////////////////////////////////////////////////////
// Entry point: "inner_axis_rows<float,4>" (comp) //
////////////////////////////////////////////////////
#version 460
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _19
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) readonly buffer _25_24
{
    int _m0[][2][3][3];
} _24;

layout(set = 0, binding = 1, std430) buffer _28_27
{
    int _m0[][2];
} _27;

layout(set = 0, binding = 2, std140) uniform _31_30
{
    _19 _m0;
} _30;

layout(set = 0, binding = 0, std430) readonly buffer _34_33
{
    float _m0[][2][4][3];
} _33;

layout(set = 0, binding = 1, std430) buffer _37_36
{
    float _m0[][2];
} _36;

layout(set = 0, binding = 2, std140) uniform _40_39
{
    _19 _m0;
} _39;

void main()
{
    uint _340[2] = uint[](0u, 0u);
    uint _334[2] = uint[](0u, 0u);
    uint _328[2] = uint[](0u, 0u);
    uint _322[2] = uint[](0u, 0u);
    uint _316[2] = uint[](0u, 0u);
    uint _309 = 0u;
    uint _303 = 0u;
    uint _297 = 0u;
    uint _291[2] = uint[](0u, 0u);
    uint _285[2] = uint[](0u, 0u);
    uint _279[2] = uint[](0u, 0u);
    uint _273[2] = uint[](0u, 0u);
    uint _342 = 0u;
    uint _336 = 0u;
    uint _330 = 0u;
    uint _324 = 0u;
    uint _318 = 0u;
    float _311 = 0.0;
    uint _305 = 0u;
    uint _299[2] = uint[](0u, 0u);
    int _293 = 0;
    uint _287[2] = uint[](0u, 0u);
    uint _281 = 0u;
    uint _275[2] = uint[](0u, 0u);
    uint _344 = 0u;
    uint _338 = 0u;
    uint _332 = 0u;
    uint _326 = 0u;
    uint _320 = 0u;
    uint _314[2] = uint[](0u, 0u);
    uint _307 = 0u;
    uint _301[2] = uint[](0u, 0u);
    uint _295[2] = uint[](0u, 0u);
    uint _289 = 0u;
    uint _283[2] = uint[](0u, 0u);
    uint _277 = 0u;
    _273 = uint[](0u, 0u);
    _273[0u] = 2u;
    _273[1u] = 0u;
    _275 = uint[](0u, 0u);
    _275[0u] = 3u;
    _275[1u] = 0u;
    uint _356 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_356 >= _39._m0._m0)
    {
        return;
    }
    _277 = _356;
    _279 = _273;
    uint _361 = _277;
    _277 = _361 + uint(1);
    _303 = 0u;
    _305 = 0u;
    _307 = 0u;
    _309 = 0u;
    _311 = 0.0;
    _299 = _279;
    _299[1u] += _361;
    _301 = _299;
    _303 = uint(0);
    _305 = uint(1);
    int _372 = 4 - 1;
    _307 = uint(_372);
    _309 = uint(2);
    _316 = _301;
    _316[1u] += _303;
    _318 = _316[0u];
    _320 = _316[1u];
    _311 = _33._m0[_320][_305][_307][_309];
    uint _397 = 1u + (_356 * 3u);
    _281 = 96u;
    _283 = _275;
    _322 = _283;
    _322[1u] += _397;
    _324 = _322[0u];
    _326 = _322[1u];
    _36._m0[_326][uint(0)] = _311;
    _285 = _275;
    _328 = _285;
    _328[1u] += _397;
    _330 = _328[0u];
    _332 = _328[1u];
    _36._m0[_332][uint(1)] = float(_277);
    _291 = _273;
    _314 = _291;
    _293 = 4;
    _287 = _275;
    _289 = _397 + 1u;
    _334 = _287;
    _334[1u] += _289;
    _336 = _334[0u];
    _338 = _334[1u];
    _36._m0[_338][uint(0)] = float(_293);
    _295 = _275;
    _297 = _397 + 1u;
    _340 = _295;
    _340[1u] += _297;
    _342 = _340[0u];
    _344 = _340[1u];
    _36._m0[_344][uint(1)] = float(_281);
}

