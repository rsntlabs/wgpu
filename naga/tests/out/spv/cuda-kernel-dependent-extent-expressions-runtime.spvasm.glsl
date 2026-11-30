/////////////////////////////////////////////////////
// Entry point: "extent_expr_rows<int,3,2>" (comp) //
/////////////////////////////////////////////////////
#version 460
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _21
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) readonly buffer _27_26
{
    int _m0[][8][1][3];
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
    float _m0[][5][3][3];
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
    uint _129 = 0u;
    uint _123 = 0u;
    uint _117 = 0u;
    uint _111 = 0u;
    uint _105 = 0u;
    uint _99[2] = uint[](0u, 0u);
    uint _93[2] = uint[](0u, 0u);
    uint _87 = 0u;
    uint _81 = 0u;
    uint _75[2] = uint[](0u, 0u);
    uint _67[2] = uint[](0u, 0u);
    uint _131 = 0u;
    uint _125 = 0u;
    uint _119 = 0u;
    uint _113 = 0u;
    uint _107 = 0u;
    uint _101 = 0u;
    uint _95[2] = uint[](0u, 0u);
    uint _89 = 0u;
    uint _83[2] = uint[](0u, 0u);
    uint _77[2] = uint[](0u, 0u);
    uint _70[2] = uint[](0u, 0u);
    uint _127[2] = uint[](0u, 0u);
    uint _121[2] = uint[](0u, 0u);
    uint _115[2] = uint[](0u, 0u);
    uint _109[2] = uint[](0u, 0u);
    uint _103[2] = uint[](0u, 0u);
    uint _97 = 0u;
    uint _91 = 0u;
    uint _85[2] = uint[](0u, 0u);
    uint _79 = 0u;
    uint _72 = 0u;
    _67 = uint[](0u, 0u);
    _67[0u] = 2u;
    _67[1u] = 0u;
    _70 = uint[](0u, 0u);
    _70[0u] = 3u;
    _70[1u] = 0u;
    uint _144 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_144 >= _32._m0._m0)
    {
        return;
    }
    _72 = _144;
    _75 = _67;
    uint _150 = _72;
    _72 = _150 + uint(1);
    _77 = _75;
    _77[1u] += _150;
    uint _159 = 1u + (_144 * 3u);
    _79 = 96u;
    _81 = 12u;
    _85 = _77;
    _87 = uint(0);
    int _162 = 3 + 1;
    _89 = uint((_162 * 2) - 1);
    int _166 = 3 - 2;
    _91 = uint(_166 - 1);
    _103 = _85;
    _103[1u] += _87;
    _105 = _103[0u];
    _107 = _103[1u];
    _83 = _70;
    _109 = _83;
    _109[1u] += _159;
    _111 = _109[0u];
    _113 = _109[1u];
    _29._m0[_113][uint(0)] = _26._m0[_107][_89][_91][uint(2)];
    _93 = _70;
    _115 = _93;
    _115[1u] += _159;
    _117 = _115[0u];
    _119 = _115[1u];
    _29._m0[_119][uint(1)] = int(_72);
    _95 = _70;
    _97 = _159 + 1u;
    _121 = _95;
    _121[1u] += _97;
    _123 = _121[0u];
    _125 = _121[1u];
    _29._m0[_125][uint(0)] = int(_79);
    _99 = _70;
    _101 = _159 + 1u;
    _127 = _99;
    _127[1u] += _101;
    _129 = _127[0u];
    _131 = _127[1u];
    _29._m0[_131][uint(1)] = int(_81);
}


///////////////////////////////////////////////////////
// Entry point: "extent_expr_rows<float,4,1>" (comp) //
///////////////////////////////////////////////////////
#version 460
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _21
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) readonly buffer _27_26
{
    int _m0[][8][1][3];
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
    float _m0[][5][3][3];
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
    uint _326 = 0u;
    uint _320 = 0u;
    uint _314 = 0u;
    uint _308 = 0u;
    uint _302 = 0u;
    uint _296[2] = uint[](0u, 0u);
    uint _290[2] = uint[](0u, 0u);
    uint _284 = 0u;
    uint _278 = 0u;
    uint _272[2] = uint[](0u, 0u);
    uint _266[2] = uint[](0u, 0u);
    uint _328 = 0u;
    uint _322 = 0u;
    uint _316 = 0u;
    uint _310 = 0u;
    uint _304 = 0u;
    uint _298 = 0u;
    uint _292[2] = uint[](0u, 0u);
    uint _286 = 0u;
    uint _280[2] = uint[](0u, 0u);
    uint _274[2] = uint[](0u, 0u);
    uint _268[2] = uint[](0u, 0u);
    uint _324[2] = uint[](0u, 0u);
    uint _318[2] = uint[](0u, 0u);
    uint _312[2] = uint[](0u, 0u);
    uint _306[2] = uint[](0u, 0u);
    uint _300[2] = uint[](0u, 0u);
    uint _294 = 0u;
    uint _288 = 0u;
    uint _282[2] = uint[](0u, 0u);
    uint _276 = 0u;
    uint _270 = 0u;
    _266 = uint[](0u, 0u);
    _266[0u] = 2u;
    _266[1u] = 0u;
    _268 = uint[](0u, 0u);
    _268[0u] = 3u;
    _268[1u] = 0u;
    uint _340 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_340 >= _41._m0._m0)
    {
        return;
    }
    _270 = _340;
    _272 = _266;
    uint _345 = _270;
    _270 = _345 + uint(1);
    _274 = _272;
    _274[1u] += _345;
    uint _354 = 1u + (_340 * 3u);
    _276 = 180u;
    _278 = 36u;
    _282 = _274;
    _284 = uint(0);
    int _357 = 4 + 1;
    _286 = uint((_357 * 1) - 1);
    int _361 = 4 - 1;
    _288 = uint(_361 - 1);
    _300 = _282;
    _300[1u] += _284;
    _302 = _300[0u];
    _304 = _300[1u];
    _280 = _268;
    _306 = _280;
    _306[1u] += _354;
    _308 = _306[0u];
    _310 = _306[1u];
    _38._m0[_310][uint(0)] = _35._m0[_304][_286][_288][uint(2)];
    _290 = _268;
    _312 = _290;
    _312[1u] += _354;
    _314 = _312[0u];
    _316 = _312[1u];
    _38._m0[_316][uint(1)] = float(_270);
    _292 = _268;
    _294 = _354 + 1u;
    _318 = _292;
    _318[1u] += _294;
    _320 = _318[0u];
    _322 = _318[1u];
    _38._m0[_322][uint(0)] = float(_276);
    _296 = _268;
    _298 = _354 + 1u;
    _324 = _296;
    _324[1u] += _298;
    _326 = _324[0u];
    _328 = _324[1u];
    _38._m0[_328][uint(1)] = float(_278);
}

