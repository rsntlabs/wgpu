//////////////////////////////////////////////////////////
// Entry point: "conditional_extent_rows<int,0>" (comp) //
//////////////////////////////////////////////////////////
#version 460
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _20
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) readonly buffer _26_25
{
    int _m0[][4][2][3];
} _25;

layout(set = 0, binding = 1, std430) buffer _29_28
{
    int _m0[][2];
} _28;

layout(set = 0, binding = 2, std140) uniform _32_31
{
    _20 _m0;
} _31;

layout(set = 0, binding = 0, std430) readonly buffer _35_34
{
    float _m0[][2][3][3];
} _34;

layout(set = 0, binding = 1, std430) buffer _38_37
{
    float _m0[][2];
} _37;

layout(set = 0, binding = 2, std140) uniform _41_40
{
    _20 _m0;
} _40;

void main()
{
    uint _147 = 0u;
    uint _141 = 0u;
    uint _135 = 0u;
    uint _129 = 0u;
    uint _123 = 0u;
    uint _117 = 0u;
    uint _111[2] = uint[](0u, 0u);
    uint _105 = 0u;
    uint _99[2] = uint[](0u, 0u);
    uint _93 = 0u;
    uint _87[2] = uint[](0u, 0u);
    int _81 = 0;
    uint _73[2] = uint[](0u, 0u);
    int _65 = 0;
    uint _143[2] = uint[](0u, 0u);
    uint _137[2] = uint[](0u, 0u);
    uint _131[2] = uint[](0u, 0u);
    uint _125[2] = uint[](0u, 0u);
    uint _119[2] = uint[](0u, 0u);
    uint _113 = 0u;
    uint _107 = 0u;
    uint _101[2] = uint[](0u, 0u);
    uint _95 = 0u;
    uint _89[2] = uint[](0u, 0u);
    bool _83 = false;
    uint _76[2] = uint[](0u, 0u);
    bool _68 = false;
    uint _145 = 0u;
    uint _139 = 0u;
    uint _133 = 0u;
    uint _127 = 0u;
    uint _121 = 0u;
    uint _115[2] = uint[](0u, 0u);
    uint _109[2] = uint[](0u, 0u);
    uint _103 = 0u;
    uint _97 = 0u;
    uint _91 = 0u;
    int _85 = 0;
    uint _78 = 0u;
    int _71 = 0;
    _73 = uint[](0u, 0u);
    _73[0u] = 2u;
    _73[1u] = 0u;
    _76 = uint[](0u, 0u);
    _76[0u] = 3u;
    _76[1u] = 0u;
    uint _160 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_160 >= _31._m0._m0)
    {
        return;
    }
    _78 = _160;
    _87 = _73;
    uint _165 = _78;
    _78 = _165 + uint(1);
    _89 = _87;
    _89[1u] += _165;
    _91 = 96u;
    _93 = 24u;
    _95 = 4u;
    _97 = 2u;
    uint _174 = 1u + (_160 * 3u);
    _101 = _89;
    _103 = uint(0);
    _105 = _95 - 1u;
    _107 = _97 - 1u;
    _119 = _101;
    _119[1u] += _103;
    _121 = _119[0u];
    _123 = _119[1u];
    _99 = _76;
    _125 = _99;
    _125[1u] += _174;
    _127 = _125[0u];
    _129 = _125[1u];
    _28._m0[_129][uint(0)] = _25._m0[_123][_105][_107][uint(2)];
    _109 = _76;
    _131 = _109;
    _131[1u] += _174;
    _133 = _131[0u];
    _135 = _131[1u];
    _28._m0[_135][uint(1)] = int(_78);
    _111 = _76;
    _113 = _174 + 1u;
    _137 = _111;
    _137[1u] += _113;
    _139 = _137[0u];
    _141 = _137[1u];
    _28._m0[_141][uint(0)] = int(_91);
    _115 = _76;
    _117 = _174 + 1u;
    _143 = _115;
    _143[1u] += _117;
    _145 = _143[0u];
    _147 = _143[1u];
    _28._m0[_147][uint(1)] = int(_93);
}


////////////////////////////////////////////////////////////
// Entry point: "conditional_extent_rows<float,4>" (comp) //
////////////////////////////////////////////////////////////
#version 460
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _20
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) readonly buffer _26_25
{
    int _m0[][4][2][3];
} _25;

layout(set = 0, binding = 1, std430) buffer _29_28
{
    int _m0[][2];
} _28;

layout(set = 0, binding = 2, std140) uniform _32_31
{
    _20 _m0;
} _31;

layout(set = 0, binding = 0, std430) readonly buffer _35_34
{
    float _m0[][2][3][3];
} _34;

layout(set = 0, binding = 1, std430) buffer _38_37
{
    float _m0[][2];
} _37;

layout(set = 0, binding = 2, std140) uniform _41_40
{
    _20 _m0;
} _40;

void main()
{
    uint _355 = 0u;
    uint _349 = 0u;
    uint _343 = 0u;
    uint _337 = 0u;
    uint _331 = 0u;
    uint _325 = 0u;
    uint _319[2] = uint[](0u, 0u);
    uint _313 = 0u;
    uint _307[2] = uint[](0u, 0u);
    uint _301 = 0u;
    uint _295[2] = uint[](0u, 0u);
    int _289 = 0;
    uint _283[2] = uint[](0u, 0u);
    int _277 = 0;
    uint _351[2] = uint[](0u, 0u);
    uint _345[2] = uint[](0u, 0u);
    uint _339[2] = uint[](0u, 0u);
    uint _333[2] = uint[](0u, 0u);
    uint _327[2] = uint[](0u, 0u);
    uint _321 = 0u;
    uint _315 = 0u;
    uint _309[2] = uint[](0u, 0u);
    uint _303 = 0u;
    uint _297[2] = uint[](0u, 0u);
    bool _291 = false;
    uint _285[2] = uint[](0u, 0u);
    bool _279 = false;
    uint _353 = 0u;
    uint _347 = 0u;
    uint _341 = 0u;
    uint _335 = 0u;
    uint _329 = 0u;
    uint _323[2] = uint[](0u, 0u);
    uint _317[2] = uint[](0u, 0u);
    uint _311 = 0u;
    uint _305 = 0u;
    uint _299 = 0u;
    int _293 = 0;
    uint _287 = 0u;
    int _281 = 0;
    _283 = uint[](0u, 0u);
    _283[0u] = 2u;
    _283[1u] = 0u;
    _285 = uint[](0u, 0u);
    _285[0u] = 3u;
    _285[1u] = 0u;
    uint _367 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_367 >= _40._m0._m0)
    {
        return;
    }
    _287 = _367;
    _295 = _283;
    uint _372 = _287;
    _287 = _372 + uint(1);
    _297 = _295;
    _297[1u] += _372;
    _299 = 72u;
    _301 = 36u;
    _303 = 2u;
    _305 = 3u;
    uint _381 = 1u + (_367 * 3u);
    _309 = _297;
    _311 = uint(0);
    _313 = _303 - 1u;
    _315 = _305 - 1u;
    _327 = _309;
    _327[1u] += _311;
    _329 = _327[0u];
    _331 = _327[1u];
    _307 = _285;
    _333 = _307;
    _333[1u] += _381;
    _335 = _333[0u];
    _337 = _333[1u];
    _37._m0[_337][uint(0)] = _34._m0[_331][_313][_315][uint(2)];
    _317 = _285;
    _339 = _317;
    _339[1u] += _381;
    _341 = _339[0u];
    _343 = _339[1u];
    _37._m0[_343][uint(1)] = float(_287);
    _319 = _285;
    _321 = _381 + 1u;
    _345 = _319;
    _345[1u] += _321;
    _347 = _345[0u];
    _349 = _345[1u];
    _37._m0[_349][uint(0)] = float(_299);
    _323 = _285;
    _325 = _381 + 1u;
    _351 = _323;
    _351[1u] += _325;
    _353 = _351[0u];
    _355 = _351[1u];
    _37._m0[_355][uint(1)] = float(_301);
}

