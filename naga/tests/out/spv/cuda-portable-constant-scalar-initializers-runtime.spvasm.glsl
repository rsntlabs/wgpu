//////////////////////////////////////////////////////
// Entry point: "portable_initializers<int>" (comp) //
//////////////////////////////////////////////////////
#version 460
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _9
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) buffer _13_12
{
    int _m0[][2];
} _12;

layout(set = 0, binding = 1, std140) uniform _16_15
{
    _9 _m0;
} _15;

layout(set = 0, binding = 0, std430) buffer _19_18
{
    uint _m0[][2];
} _18;

layout(set = 0, binding = 1, std140) uniform _22_21
{
    _9 _m0;
} _21;

void main()
{
    uint _73 = 0u;
    uint _67 = 0u;
    uint _61 = 0u;
    uint _55 = 0u;
    int _47 = 0;
    uint _69 = 0u;
    uint _63 = 0u;
    uint _57 = 0u;
    uint _50 = 0u;
    uint _71 = 0u;
    uint _65 = 0u;
    int _59 = 0;
    int _53 = 0;
    uint _82 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_82 >= _15._m0._m0)
    {
        return;
    }
    uint _88 = 1u + (_82 * 4u);
    _47 = 3;
    _50 = 7u;
    _12._m0[_88][uint(0)] = _47;
    _12._m0[_88][uint(1)] = int(_50);
    _53 = -3;
    _55 = 11u;
    _57 = _88 + 1u;
    _12._m0[_57][uint(0)] = _53 + 5;
    _59 = 1;
    if (_59 != 0)
    {
        _61 = _88 + 1u;
        _63 = uint(1);
        _73 = _61;
        _12._m0[_73][_63] = int(_55 + uint(_59));
    }
    _65 = _82 + 1u;
    _65 *= 4u;
    _67 = 20u;
    _69 = _88 + 2u;
    _12._m0[_69][uint(0)] = int(_67 + _65);
    _71 = _88 + 2u;
    _12._m0[_71][uint(1)] = int(_65);
}


///////////////////////////////////////////////////////////
// Entry point: "portable_initializers<unsigned>" (comp) //
///////////////////////////////////////////////////////////
#version 460
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct _9
{
    uint _m0;
};

layout(set = 0, binding = 0, std430) buffer _13_12
{
    int _m0[][2];
} _12;

layout(set = 0, binding = 1, std140) uniform _16_15
{
    _9 _m0;
} _15;

layout(set = 0, binding = 0, std430) buffer _19_18
{
    uint _m0[][2];
} _18;

layout(set = 0, binding = 1, std140) uniform _22_21
{
    _9 _m0;
} _21;

void main()
{
    uint _169 = 0u;
    uint _163 = 0u;
    uint _157 = 0u;
    uint _151 = 0u;
    int _145 = 0;
    uint _165 = 0u;
    uint _159 = 0u;
    uint _153 = 0u;
    uint _147 = 0u;
    uint _167 = 0u;
    uint _161 = 0u;
    int _155 = 0;
    int _149 = 0;
    uint _177 = (gl_WorkGroupID.x * 4u) + gl_LocalInvocationID.x;
    if (_177 >= _21._m0._m0)
    {
        return;
    }
    uint _182 = 1u + (_177 * 4u);
    _145 = 3;
    _147 = 7u;
    _18._m0[_182][uint(0)] = uint(_145);
    _18._m0[_182][uint(1)] = _147;
    _149 = -3;
    _151 = 11u;
    _153 = _182 + 1u;
    _18._m0[_153][uint(0)] = uint(_149 + 5);
    _155 = 1;
    if (_155 != 0)
    {
        _157 = _182 + 1u;
        _159 = uint(1);
        _169 = _157;
        _18._m0[_169][_159] = _151 + uint(_155);
    }
    _161 = _177 + 1u;
    _161 *= 4u;
    _163 = 20u;
    _165 = _182 + 2u;
    _18._m0[_165][uint(0)] = _163 + _161;
    _167 = _182 + 2u;
    _18._m0[_167][uint(1)] = _161;
}

