struct dim3_ {
    uint x;
    uint y;
    uint z;
};

struct uint3_ {
    uint x;
    uint y;
    uint z;
};

struct type_2 {
    dim3_ value;
    int _end_pad_0;
};

RWByteAddressBuffer output : register(u0);
cbuffer shape_1 : register(b1) { type_2 shape_1; }
cbuffer fixed_1 : register(b2) { type_2 fixed_1; }

uint kind(dim3_ param)
{
    return 11u;
}

uint kind_1(uint3_ param_1)
{
    return 22u;
}

uint3_ Constructuint3_(uint arg0, uint arg1, uint arg2) {
    uint3_ ret = (uint3_)0;
    ret.x = arg0;
    ret.y = arg1;
    ret.z = arg2;
    return ret;
}

dim3_ Constructdim3_(uint arg0, uint arg1, uint arg2) {
    dim3_ ret = (dim3_)0;
    ret.x = arg0;
    ret.y = arg1;
    ret.z = arg2;
    return ret;
}

uint ZeroValueuint() {
    return (uint)0;
}

[numthreads(4, 1, 1)]
void dim3_values(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    dim3_ shape = (dim3_)0;
    dim3_ fixed = (dim3_)0;
    dim3_ original = (dim3_)0;
    uint3_ packed = (uint3_)0;
    dim3_ restored = (dim3_)0;
    dim3_ local = (dim3_)0;
    dim3_ partial = (dim3_)0;
    uint lane = (uint)0;

    dim3_ _e4 = shape_1.value;
    shape = _e4;
    dim3_ _e8 = fixed_1.value;
    fixed = _e8;
    uint lane_1 = (threadIdx.x + (blockIdx.x * 4u));
    if ((lane_1 >= 4u)) {
        return;
    }
    uint base = (4u + (lane_1 * 14u));
    dim3_ _e21 = shape;
    original = _e21;
    dim3_ _e23 = original;
    packed = Constructuint3_(_e23.x, _e23.y, _e23.z);
    uint3_ _e29 = packed;
    restored = Constructdim3_(_e29.x, _e29.y, _e29.z);
    lane = ZeroValueuint();
    lane = lane_1;
    uint _e38 = lane;
    uint _e40 = shape.x;
    shape.x = (_e40 + _e38);
    uint _e44 = shape.y;
    shape.y = (_e44 + 2u);
    uint _e49 = shape.x;
    uint _e51 = shape.y;
    shape = Constructdim3_(_e49, _e51, 1u);
    local = Constructdim3_(1u, 1u, 1u);
    partial = Constructdim3_(2u, 1u, 1u);
    uint _e65 = original.x;
    output.Store(base*4, asuint(_e65));
    uint _e69 = original.y;
    output.Store(uint((base + 1u))*4, asuint(_e69));
    uint _e75 = original.z;
    output.Store(uint((base + 2u))*4, asuint(_e75));
    uint _e81 = shape.x;
    output.Store(uint((base + 3u))*4, asuint(_e81));
    uint _e87 = shape.y;
    output.Store(uint((base + 4u))*4, asuint(_e87));
    uint _e93 = shape.z;
    output.Store(uint((base + 5u))*4, asuint(_e93));
    uint _e100 = local.x;
    uint _e101 = local.y;
    uint _e104 = local.z;
    output.Store(uint((base + 6u))*4, asuint(((_e100 + _e101) + _e104)));
    uint _e111 = fixed.x;
    output.Store(uint((base + 7u))*4, asuint(_e111));
    uint _e117 = fixed.y;
    output.Store(uint((base + 8u))*4, asuint(_e117));
    uint _e123 = fixed.z;
    output.Store(uint((base + 9u))*4, asuint(_e123));
    dim3_ _e128 = shape;
    const uint _e129 = kind(_e128);
    uint3_ _e130 = packed;
    const uint _e131 = kind_1(_e130);
    output.Store(uint((base + 10u))*4, asuint((_e129 + _e131)));
    uint _e139 = restored.x;
    uint _e140 = restored.y;
    uint _e143 = restored.z;
    output.Store(uint((base + 11u))*4, asuint(((_e139 ^ _e140) ^ _e143)));
    output.Store(uint((base + 12u))*4, asuint(4u));
    uint _e156 = partial.y;
    uint _e157 = partial.z;
    output.Store(uint((base + 13u))*4, asuint((_e156 + _e157)));
}
