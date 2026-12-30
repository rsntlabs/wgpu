struct type_2 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_2 count; }

int ZeroValueint() {
    return (int)0;
}

float4 ZeroValuefloat4() {
    return (float4)0;
}

float ZeroValuefloat() {
    return (float)0;
}

uint naga_f2u32(float value) {
    return uint(clamp(value, 0.0, 4294967000.0));
}

[numthreads(4, 1, 1)]
void braced_vector_assignment(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    int2 swapped = (int2)0;
    int2 local = (int2)0;
    int4 partial = (int4)0;
    int4 local_1 = (int4)0;
    int2 values[4] = (int2[4])0;
    uint cursor = (uint)0;
    int2 local_2 = (int2)0;
    int2 control[4] = (int2[4])0;
    uint control_cursor = (uint)0;
    int2 temporary = (int2)0;
    float4 floats = (float4)0;
    float4 local_3 = (float4)0;
    float4 empty = (float4)0;
    float4 local_4 = (float4)0;
    uint4 words = (uint4)0;
    uint4 local_5 = (uint4)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint seed = asuint(input.Load(lane*4));
    swapped.x = int((seed + 10u));
    swapped.y = int((seed + 20u));
    int _e24 = swapped.y;
    local.x = _e24;
    int _e28 = swapped.x;
    local.y = _e28;
    int2 _e30 = local;
    swapped = _e30;
    partial.x = int(9);
    partial.y = int(8);
    partial.z = int(7);
    partial.w = int(6);
    local_1.x = int((seed + 30u));
    local_1.y = ZeroValueint();
    local_1.z = ZeroValueint();
    local_1.w = ZeroValueint();
    int4 _e51 = local_1;
    partial = _e51;
    values[0].x = int(91);
    values[0].y = int(92);
    values[1].x = int(93);
    values[1].y = int(94);
    values[2].x = int(95);
    values[2].y = int(96);
    values[3].x = int(97);
    values[3].y = int(98);
    cursor = 0u;
    uint _e75 = cursor;
    cursor = (_e75 + uint(int(1)));
    uint _e79 = cursor;
    local_2.x = int(_e79);
    uint _e83 = cursor;
    cursor = (_e83 + uint(int(1)));
    uint _e87 = cursor;
    local_2.y = int(_e87);
    int2 _e90 = local_2;
    uint _e91 = cursor;
    cursor = (_e91 + uint(int(1)));
    values[min(uint(_e91), 3u)] = _e90;
    control[0].x = int(91);
    control[0].y = int(92);
    control[1].x = int(93);
    control[1].y = int(94);
    control[2].x = int(95);
    control[2].y = int(96);
    control[3].x = int(97);
    control[3].y = int(98);
    control_cursor = 0u;
    uint _e119 = control_cursor;
    control_cursor = (_e119 + uint(int(1)));
    uint _e123 = control_cursor;
    temporary.x = int(_e123);
    uint _e127 = control_cursor;
    control_cursor = (_e127 + uint(int(1)));
    uint _e131 = control_cursor;
    temporary.y = int(_e131);
    int2 _e134 = temporary;
    uint _e135 = control_cursor;
    control_cursor = (_e135 + uint(int(1)));
    control[min(uint(_e135), 3u)] = _e134;
    floats.x = 9.0;
    floats.y = 8.0;
    floats.z = 7.0;
    floats.w = 6.0;
    local_3 = ZeroValuefloat4();
    float4 _e151 = local_3;
    floats = _e151;
    float4 _e152 = floats;
    empty = _e152;
    local_4.x = 1.0;
    local_4.y = 2.0;
    local_4.z = ZeroValuefloat();
    local_4.w = ZeroValuefloat();
    float4 _e163 = local_4;
    floats = _e163;
    words.x = 99u;
    words.y = 99u;
    words.z = 99u;
    words.w = 99u;
    local_5.x = seed;
    local_5.y = (seed + 1u);
    local_5.z = (seed + 2u);
    local_5.w = (seed + 3u);
    uint4 _e184 = local_5;
    words = _e184;
    uint base = (4u + (lane * 40u));
    int _e190 = swapped.x;
    output.Store(base*4, asuint(uint(_e190)));
    int _e195 = swapped.y;
    output.Store(uint((base + 1u))*4, asuint(uint(_e195)));
    int _e202 = partial.x;
    output.Store(uint((base + 2u))*4, asuint(uint(_e202)));
    int _e209 = partial.y;
    output.Store(uint((base + 3u))*4, asuint(uint(_e209)));
    int _e216 = partial.z;
    output.Store(uint((base + 4u))*4, asuint(uint(_e216)));
    int _e223 = partial.w;
    output.Store(uint((base + 5u))*4, asuint(uint(_e223)));
    uint _e229 = cursor;
    output.Store(uint((base + 6u))*4, asuint(_e229));
    int _e237 = values[int(0)].x;
    output.Store(uint((base + 7u))*4, asuint(uint(_e237)));
    int _e246 = values[int(0)].y;
    output.Store(uint((base + 8u))*4, asuint(uint(_e246)));
    int _e255 = values[int(1)].x;
    output.Store(uint((base + 9u))*4, asuint(uint(_e255)));
    int _e264 = values[int(1)].y;
    output.Store(uint((base + 10u))*4, asuint(uint(_e264)));
    int _e273 = values[int(2)].x;
    output.Store(uint((base + 11u))*4, asuint(uint(_e273)));
    int _e282 = values[int(2)].y;
    output.Store(uint((base + 12u))*4, asuint(uint(_e282)));
    int _e291 = values[int(3)].x;
    output.Store(uint((base + 13u))*4, asuint(uint(_e291)));
    int _e300 = values[int(3)].y;
    output.Store(uint((base + 14u))*4, asuint(uint(_e300)));
    uint _e306 = control_cursor;
    output.Store(uint((base + 15u))*4, asuint(_e306));
    int _e314 = control[int(0)].x;
    output.Store(uint((base + 16u))*4, asuint(uint(_e314)));
    int _e323 = control[int(0)].y;
    output.Store(uint((base + 17u))*4, asuint(uint(_e323)));
    int _e332 = control[int(1)].x;
    output.Store(uint((base + 18u))*4, asuint(uint(_e332)));
    int _e341 = control[int(1)].y;
    output.Store(uint((base + 19u))*4, asuint(uint(_e341)));
    int _e350 = control[int(2)].x;
    output.Store(uint((base + 20u))*4, asuint(uint(_e350)));
    int _e359 = control[int(2)].y;
    output.Store(uint((base + 21u))*4, asuint(uint(_e359)));
    int _e368 = control[int(3)].x;
    output.Store(uint((base + 22u))*4, asuint(uint(_e368)));
    int _e377 = control[int(3)].y;
    output.Store(uint((base + 23u))*4, asuint(uint(_e377)));
    float _e384 = floats.x;
    output.Store(uint((base + 24u))*4, asuint(naga_f2u32(_e384)));
    float _e391 = floats.y;
    output.Store(uint((base + 25u))*4, asuint(naga_f2u32(_e391)));
    float _e398 = floats.z;
    output.Store(uint((base + 26u))*4, asuint(naga_f2u32(_e398)));
    float _e405 = floats.w;
    output.Store(uint((base + 27u))*4, asuint(naga_f2u32(_e405)));
    uint _e412 = words.x;
    output.Store(uint((base + 28u))*4, asuint(_e412));
    uint _e418 = words.y;
    output.Store(uint((base + 29u))*4, asuint(_e418));
    uint _e424 = words.z;
    output.Store(uint((base + 30u))*4, asuint(_e424));
    uint _e430 = words.w;
    output.Store(uint((base + 31u))*4, asuint(_e430));
    float _e436 = empty.x;
    output.Store(uint((base + 32u))*4, asuint(naga_f2u32(_e436)));
    float _e443 = empty.y;
    output.Store(uint((base + 33u))*4, asuint(naga_f2u32(_e443)));
    float _e450 = empty.z;
    output.Store(uint((base + 34u))*4, asuint(naga_f2u32(_e450)));
    float _e457 = empty.w;
    output.Store(uint((base + 35u))*4, asuint(naga_f2u32(_e457)));
}
