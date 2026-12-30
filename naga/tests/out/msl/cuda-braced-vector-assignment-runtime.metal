// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_1[1];
struct type_2 {
    uint value;
    char _pad1[12];
};
struct type_7 {
    metal::int2 inner[4];
};
uint naga_f2u32(float value) {
    return static_cast<uint>(metal::clamp(value, 0.0, 4294967000.0));
}


struct braced_vector_assignmentInput {
};
kernel void braced_vector_assignment(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1 const& input [[buffer(0)]]
, device type_1& output [[buffer(1)]]
, constant type_2& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    metal::int2 swapped = {};
    metal::int2 local = {};
    metal::int4 partial = {};
    metal::int4 local_1 = {};
    type_7 values = {};
    uint cursor = {};
    metal::int2 local_2 = {};
    type_7 control = {};
    uint control_cursor = {};
    metal::int2 temporary = {};
    metal::float4 floats = {};
    metal::float4 local_3 = {};
    metal::float4 empty = {};
    metal::float4 local_4 = {};
    metal::uint4 words = {};
    metal::uint4 local_5 = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    uint seed = input[lane];
    swapped.x = static_cast<int>(seed + 10u);
    swapped.y = static_cast<int>(seed + 20u);
    int _e24 = swapped.y;
    local.x = _e24;
    int _e28 = swapped.x;
    local.y = _e28;
    metal::int2 _e30 = local;
    swapped = _e30;
    partial.x = 9;
    partial.y = 8;
    partial.z = 7;
    partial.w = 6;
    local_1.x = static_cast<int>(seed + 30u);
    local_1.y = int {};
    local_1.z = int {};
    local_1.w = int {};
    metal::int4 _e51 = local_1;
    partial = _e51;
    values.inner[0].x = 91;
    values.inner[0].y = 92;
    values.inner[1].x = 93;
    values.inner[1].y = 94;
    values.inner[2].x = 95;
    values.inner[2].y = 96;
    values.inner[3].x = 97;
    values.inner[3].y = 98;
    cursor = 0u;
    uint _e75 = cursor;
    cursor = _e75 + static_cast<uint>(1);
    uint _e79 = cursor;
    local_2.x = static_cast<int>(_e79);
    uint _e83 = cursor;
    cursor = _e83 + static_cast<uint>(1);
    uint _e87 = cursor;
    local_2.y = static_cast<int>(_e87);
    metal::int2 _e90 = local_2;
    uint _e91 = cursor;
    cursor = _e91 + static_cast<uint>(1);
    values.inner[_e91] = _e90;
    control.inner[0].x = 91;
    control.inner[0].y = 92;
    control.inner[1].x = 93;
    control.inner[1].y = 94;
    control.inner[2].x = 95;
    control.inner[2].y = 96;
    control.inner[3].x = 97;
    control.inner[3].y = 98;
    control_cursor = 0u;
    uint _e119 = control_cursor;
    control_cursor = _e119 + static_cast<uint>(1);
    uint _e123 = control_cursor;
    temporary.x = static_cast<int>(_e123);
    uint _e127 = control_cursor;
    control_cursor = _e127 + static_cast<uint>(1);
    uint _e131 = control_cursor;
    temporary.y = static_cast<int>(_e131);
    metal::int2 _e134 = temporary;
    uint _e135 = control_cursor;
    control_cursor = _e135 + static_cast<uint>(1);
    control.inner[_e135] = _e134;
    floats.x = 9.0;
    floats.y = 8.0;
    floats.z = 7.0;
    floats.w = 6.0;
    local_3 = metal::float4 {};
    metal::float4 _e151 = local_3;
    floats = _e151;
    metal::float4 _e152 = floats;
    empty = _e152;
    local_4.x = 1.0;
    local_4.y = 2.0;
    local_4.z = float {};
    local_4.w = float {};
    metal::float4 _e163 = local_4;
    floats = _e163;
    words.x = 99u;
    words.y = 99u;
    words.z = 99u;
    words.w = 99u;
    local_5.x = seed;
    local_5.y = seed + 1u;
    local_5.z = seed + 2u;
    local_5.w = seed + 3u;
    metal::uint4 _e184 = local_5;
    words = _e184;
    uint base = 4u + (lane * 40u);
    int _e190 = swapped.x;
    output[base] = static_cast<uint>(_e190);
    int _e195 = swapped.y;
    output[static_cast<uint>(base + 1u)] = static_cast<uint>(_e195);
    int _e202 = partial.x;
    output[static_cast<uint>(base + 2u)] = static_cast<uint>(_e202);
    int _e209 = partial.y;
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(_e209);
    int _e216 = partial.z;
    output[static_cast<uint>(base + 4u)] = static_cast<uint>(_e216);
    int _e223 = partial.w;
    output[static_cast<uint>(base + 5u)] = static_cast<uint>(_e223);
    uint _e229 = cursor;
    output[static_cast<uint>(base + 6u)] = _e229;
    int _e237 = values.inner[0].x;
    output[static_cast<uint>(base + 7u)] = static_cast<uint>(_e237);
    int _e246 = values.inner[0].y;
    output[static_cast<uint>(base + 8u)] = static_cast<uint>(_e246);
    int _e255 = values.inner[1].x;
    output[static_cast<uint>(base + 9u)] = static_cast<uint>(_e255);
    int _e264 = values.inner[1].y;
    output[static_cast<uint>(base + 10u)] = static_cast<uint>(_e264);
    int _e273 = values.inner[2].x;
    output[static_cast<uint>(base + 11u)] = static_cast<uint>(_e273);
    int _e282 = values.inner[2].y;
    output[static_cast<uint>(base + 12u)] = static_cast<uint>(_e282);
    int _e291 = values.inner[3].x;
    output[static_cast<uint>(base + 13u)] = static_cast<uint>(_e291);
    int _e300 = values.inner[3].y;
    output[static_cast<uint>(base + 14u)] = static_cast<uint>(_e300);
    uint _e306 = control_cursor;
    output[static_cast<uint>(base + 15u)] = _e306;
    int _e314 = control.inner[0].x;
    output[static_cast<uint>(base + 16u)] = static_cast<uint>(_e314);
    int _e323 = control.inner[0].y;
    output[static_cast<uint>(base + 17u)] = static_cast<uint>(_e323);
    int _e332 = control.inner[1].x;
    output[static_cast<uint>(base + 18u)] = static_cast<uint>(_e332);
    int _e341 = control.inner[1].y;
    output[static_cast<uint>(base + 19u)] = static_cast<uint>(_e341);
    int _e350 = control.inner[2].x;
    output[static_cast<uint>(base + 20u)] = static_cast<uint>(_e350);
    int _e359 = control.inner[2].y;
    output[static_cast<uint>(base + 21u)] = static_cast<uint>(_e359);
    int _e368 = control.inner[3].x;
    output[static_cast<uint>(base + 22u)] = static_cast<uint>(_e368);
    int _e377 = control.inner[3].y;
    output[static_cast<uint>(base + 23u)] = static_cast<uint>(_e377);
    float _e384 = floats.x;
    output[static_cast<uint>(base + 24u)] = naga_f2u32(_e384);
    float _e391 = floats.y;
    output[static_cast<uint>(base + 25u)] = naga_f2u32(_e391);
    float _e398 = floats.z;
    output[static_cast<uint>(base + 26u)] = naga_f2u32(_e398);
    float _e405 = floats.w;
    output[static_cast<uint>(base + 27u)] = naga_f2u32(_e405);
    uint _e412 = words.x;
    output[static_cast<uint>(base + 28u)] = _e412;
    uint _e418 = words.y;
    output[static_cast<uint>(base + 29u)] = _e418;
    uint _e424 = words.z;
    output[static_cast<uint>(base + 30u)] = _e424;
    uint _e430 = words.w;
    output[static_cast<uint>(base + 31u)] = _e430;
    float _e436 = empty.x;
    output[static_cast<uint>(base + 32u)] = naga_f2u32(_e436);
    float _e443 = empty.y;
    output[static_cast<uint>(base + 33u)] = naga_f2u32(_e443);
    float _e450 = empty.z;
    output[static_cast<uint>(base + 34u)] = naga_f2u32(_e450);
    float _e457 = empty.w;
    output[static_cast<uint>(base + 35u)] = naga_f2u32(_e457);
}
