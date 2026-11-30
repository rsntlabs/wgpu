////////////////////////////////////////////////////
// Entry point: "named_layout_rows<int,0>" (comp) //
////////////////////////////////////////////////////
#version 460
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _21
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) readonly buffer _27_26
{
    int _m0[][4][1][3];
} _26;

layout(set = 0, binding = 1, std430) buffer _30_29
{
    int _m0[][2];
} _29;

layout(set = 0, binding = 2, std140) uniform _33_32
{
    _21 _m0;
} _32;

layout(set = 0, binding = 0, std430) readonly buffer _36_35
{
    float _m0[][6][3][3];
} _35;

layout(set = 0, binding = 1, std430) buffer _39_38
{
    float _m0[][2];
} _38;

layout(set = 0, binding = 2, std140) uniform _42_41
{
    _21 _m0;
} _41;

void main()
{
    uint _133 = 0u;
    uint _127 = 0u;
    uint _121 = 0u;
    uint _115 = 0u;
    uint _109 = 0u;
    uint _103 = 0u;
    uint _97[2] = uint[](0u, 0u);
    uint _91 = 0u;
    uint _85[2] = uint[](0u, 0u);
    uint _79 = 0u;
    uint _73[2] = uint[](0u, 0u);
    uint _65[2] = uint[](0u, 0u);
    uint _129[2] = uint[](0u, 0u);
    uint _123[2] = uint[](0u, 0u);
    uint _117[2] = uint[](0u, 0u);
    uint _111[2] = uint[](0u, 0u);
    uint _105[2] = uint[](0u, 0u);
    uint _99 = 0u;
    uint _93 = 0u;
    uint _87[2] = uint[](0u, 0u);
    uint _81 = 0u;
    uint _75[2] = uint[](0u, 0u);
    uint _68[2] = uint[](0u, 0u);
    uint _131 = 0u;
    uint _125 = 0u;
    uint _119 = 0u;
    uint _113 = 0u;
    uint _107 = 0u;
    uint _101[2] = uint[](0u, 0u);
    uint _95[2] = uint[](0u, 0u);
    uint _89 = 0u;
    uint _83 = 0u;
    uint _77 = 0u;
    uint _70 = 0u;
    _65 = uint[](0u, 0u);
    _65[0u] = 2u;
    _65[1u] = 0u;
    _68 = uint[](0u, 0u);
    _68[0u] = 3u;
    _68[1u] = 0u;
    uint _146 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_146 >= _32._m0._m0)
    {
        return;
    }
    _70 = _146;
    _73 = _65;
    uint _152 = _70;
    _70 = _152 + uint(1);
    _75 = _73;
    _75[1u] += _152;
    _77 = 48u;
    _79 = 12u;
    _81 = 4u;
    _83 = 1u;
    uint _161 = 1u + (_146 * 3u);
    _87 = _75;
    _89 = uint(0);
    _91 = _81 - 1u;
    _93 = _83 - 1u;
    _105 = _87;
    _105[1u] += _89;
    _107 = _105[0u];
    _109 = _105[1u];
    _85 = _68;
    _111 = _85;
    _111[1u] += _161;
    _113 = _111[0u];
    _115 = _111[1u];
    _29._m0[_115][uint(0)] = _26._m0[_109][_91][_93][uint(2)];
    _95 = _68;
    _117 = _95;
    _117[1u] += _161;
    _119 = _117[0u];
    _121 = _117[1u];
    _29._m0[_121][uint(1)] = int(_70);
    _97 = _68;
    _99 = _161 + 1u;
    _123 = _97;
    _123[1u] += _99;
    _125 = _123[0u];
    _127 = _123[1u];
    _29._m0[_127][uint(0)] = int(_77);
    _101 = _68;
    _103 = _161 + 1u;
    _129 = _101;
    _129[1u] += _103;
    _131 = _129[0u];
    _133 = _129[1u];
    _29._m0[_133][uint(1)] = int(_79);
}


//////////////////////////////////////////////////////
// Entry point: "named_layout_rows<float,2>" (comp) //
//////////////////////////////////////////////////////
#version 460
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _21
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) readonly buffer _27_26
{
    int _m0[][4][1][3];
} _26;

layout(set = 0, binding = 1, std430) buffer _30_29
{
    int _m0[][2];
} _29;

layout(set = 0, binding = 2, std140) uniform _33_32
{
    _21 _m0;
} _32;

layout(set = 0, binding = 0, std430) readonly buffer _36_35
{
    float _m0[][6][3][3];
} _35;

layout(set = 0, binding = 1, std430) buffer _39_38
{
    float _m0[][2];
} _38;

layout(set = 0, binding = 2, std140) uniform _42_41
{
    _21 _m0;
} _41;

void main()
{
    uint _330 = 0u;
    uint _324 = 0u;
    uint _318 = 0u;
    uint _312 = 0u;
    uint _306 = 0u;
    uint _300 = 0u;
    uint _294[2] = uint[](0u, 0u);
    uint _288 = 0u;
    uint _282[2] = uint[](0u, 0u);
    uint _276 = 0u;
    uint _270[2] = uint[](0u, 0u);
    uint _264[2] = uint[](0u, 0u);
    uint _326[2] = uint[](0u, 0u);
    uint _320[2] = uint[](0u, 0u);
    uint _314[2] = uint[](0u, 0u);
    uint _308[2] = uint[](0u, 0u);
    uint _302[2] = uint[](0u, 0u);
    uint _296 = 0u;
    uint _290 = 0u;
    uint _284[2] = uint[](0u, 0u);
    uint _278 = 0u;
    uint _272[2] = uint[](0u, 0u);
    uint _266[2] = uint[](0u, 0u);
    uint _328 = 0u;
    uint _322 = 0u;
    uint _316 = 0u;
    uint _310 = 0u;
    uint _304 = 0u;
    uint _298[2] = uint[](0u, 0u);
    uint _292[2] = uint[](0u, 0u);
    uint _286 = 0u;
    uint _280 = 0u;
    uint _274 = 0u;
    uint _268 = 0u;
    _264 = uint[](0u, 0u);
    _264[0u] = 2u;
    _264[1u] = 0u;
    _266 = uint[](0u, 0u);
    _266[0u] = 3u;
    _266[1u] = 0u;
    uint _342 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_342 >= _41._m0._m0)
    {
        return;
    }
    _268 = _342;
    _270 = _264;
    uint _347 = _268;
    _268 = _347 + uint(1);
    _272 = _270;
    _272[1u] += _347;
    _274 = 216u;
    _276 = 36u;
    _278 = 6u;
    _280 = 3u;
    uint _356 = 1u + (_342 * 3u);
    _284 = _272;
    _286 = uint(0);
    _288 = _278 - 1u;
    _290 = _280 - 1u;
    _302 = _284;
    _302[1u] += _286;
    _304 = _302[0u];
    _306 = _302[1u];
    _282 = _266;
    _308 = _282;
    _308[1u] += _356;
    _310 = _308[0u];
    _312 = _308[1u];
    _38._m0[_312][uint(0)] = _35._m0[_306][_288][_290][uint(2)];
    _292 = _266;
    _314 = _292;
    _314[1u] += _356;
    _316 = _314[0u];
    _318 = _314[1u];
    _38._m0[_318][uint(1)] = float(_268);
    _294 = _266;
    _296 = _356 + 1u;
    _320 = _294;
    _320[1u] += _296;
    _322 = _320[0u];
    _324 = _320[1u];
    _38._m0[_324][uint(0)] = float(_274);
    _298 = _266;
    _300 = _356 + 1u;
    _326 = _298;
    _326[1u] += _300;
    _328 = _326[0u];
    _330 = _326[1u];
    _38._m0[_330][uint(1)] = float(_276);
}

