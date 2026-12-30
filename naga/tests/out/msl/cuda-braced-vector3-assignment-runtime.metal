// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

struct int3_ {
    int x;
    int y;
    int z;
};
typedef int3_ type_1[1];
struct type_3 {
    uint value;
    char _pad1[12];
};
struct uint3_ {
    uint x;
    uint y;
    uint z;
};
struct float3_ {
    float x;
    float y;
    float z;
};
int naga_f2i32(float value) {
    return static_cast<int>(metal::clamp(value, -2147483600.0, 2147483500.0));
}


struct braced_vector3_assignmentInput {
};
kernel void braced_vector3_assignment(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1 const& input [[buffer(0)]]
, device type_1& output [[buffer(1)]]
, constant type_3& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    int3_ value = {};
    int3_ local = {};
    int3_ local_1 = {};
    uint cursor = {};
    int3_ local_2 = {};
    uint3_ words = {};
    uint3_ local_3 = {};
    float3_ floats = {};
    float3_ local_4 = {};
    float3_ empty = {};
    float3_ local_5 = {};
    int3_ local_6 = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    int3_ _e13 = input[lane];
    value = _e13;
    int _e16 = value.z;
    local.x = _e16;
    int _e20 = value.x;
    local.y = _e20;
    int _e23 = value.y;
    local.z = _e23;
    int3_ _e25 = local;
    value = _e25;
    uint base = 1u + (lane * 6u);
    int3_ _e30 = value;
    output[base] = _e30;
    int seed = input[lane].x;
    local_1.x = as_type<int>(as_type<uint>(seed) + as_type<uint>(30));
    local_1.y = int {};
    local_1.z = int {};
    int3_ _e44 = local_1;
    value = _e44;
    int3_ _e45 = value;
    output[static_cast<uint>(base + 1u)] = _e45;
    cursor = 0u;
    uint _e52 = cursor;
    cursor = _e52 + static_cast<uint>(1);
    uint _e56 = cursor;
    local_2.x = static_cast<int>(_e56);
    uint _e60 = cursor;
    cursor = _e60 + static_cast<uint>(1);
    uint _e64 = cursor;
    local_2.y = static_cast<int>(_e64);
    uint _e67 = cursor;
    cursor = _e67 + static_cast<uint>(1);
    uint _e71 = cursor;
    local_2.z = static_cast<int>(_e71);
    int3_ _e74 = local_2;
    uint _e75 = cursor;
    cursor = _e75 + static_cast<uint>(1);
    output[static_cast<uint>(base + _e75)] = _e74;
    words.x = 9u;
    words.y = 8u;
    words.z = 7u;
    local_3.x = static_cast<uint>(seed);
    local_3.y = static_cast<uint>(seed) + 1u;
    local_3.z = static_cast<uint>(seed) + 2u;
    uint3_ _e100 = local_3;
    words = _e100;
    floats.x = 9.0;
    floats.y = 8.0;
    floats.z = 7.0;
    local_4 = float3_ {};
    float3_ _e110 = local_4;
    floats = _e110;
    float3_ _e111 = floats;
    empty = _e111;
    local_5.x = 1.0;
    local_5.y = 2.0;
    local_5.z = float {};
    float3_ _e120 = local_5;
    floats = _e120;
    uint _e121 = cursor;
    local_6.x = static_cast<int>(_e121);
    uint _e126 = words.z;
    local_6.y = static_cast<int>(_e126);
    float _e131 = floats.z;
    float _e132 = empty.x;
    float _e135 = empty.y;
    float _e138 = empty.z;
    local_6.z = naga_f2i32(((_e131 + _e132) + _e135) + _e138);
    int3_ _e142 = local_6;
    output[static_cast<uint>(base + 4u)] = _e142;
}
