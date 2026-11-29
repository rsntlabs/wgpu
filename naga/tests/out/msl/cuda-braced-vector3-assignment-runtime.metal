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
    uint local_2 = {};
    uint cursor = {};
    uint local_3 = {};
    int3_ local_4 = {};
    uint3_ words = {};
    uint3_ local_5 = {};
    float3_ floats = {};
    float3_ local_6 = {};
    float3_ empty = {};
    float3_ local_7 = {};
    uint local_8 = {};
    int3_ local_9 = {};
    int3_ local_10 = {};
    int3_ local_11 = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    int3_ _e13 = input[lane];
    local_11 = _e13;
    int3_ _e15 = local_11;
    local_10 = _e15;
    int3_ _e17 = local_10;
    value = _e17;
    int _e20 = value.z;
    local.x = _e20;
    int _e24 = value.x;
    local.y = _e24;
    int _e27 = value.y;
    local.z = _e27;
    int3_ _e29 = local;
    value = _e29;
    uint base = 1u + (lane * 6u);
    int3_ _e34 = value;
    output[base] = _e34;
    int seed = input[lane].x;
    local_1.x = as_type<int>(as_type<uint>(seed) + as_type<uint>(30));
    local_1.y = int {};
    local_1.z = int {};
    int3_ _e48 = local_1;
    value = _e48;
    int3_ _e49 = value;
    local_2 = static_cast<uint>(base + 1u);
    uint _e54 = local_2;
    output[_e54] = _e49;
    cursor = 0u;
    uint _e58 = cursor;
    cursor = _e58 + static_cast<uint>(1);
    uint _e62 = cursor;
    local_4.x = static_cast<int>(_e62);
    uint _e66 = cursor;
    cursor = _e66 + static_cast<uint>(1);
    uint _e70 = cursor;
    local_4.y = static_cast<int>(_e70);
    uint _e73 = cursor;
    cursor = _e73 + static_cast<uint>(1);
    uint _e77 = cursor;
    local_4.z = static_cast<int>(_e77);
    int3_ _e80 = local_4;
    uint _e81 = cursor;
    cursor = _e81 + static_cast<uint>(1);
    local_3 = static_cast<uint>(base + _e81);
    uint _e88 = local_3;
    output[_e88] = _e80;
    words.x = 9u;
    words.y = 8u;
    words.z = 7u;
    local_5.x = static_cast<uint>(seed);
    local_5.y = static_cast<uint>(seed) + 1u;
    local_5.z = static_cast<uint>(seed) + 2u;
    uint3_ _e108 = local_5;
    words = _e108;
    floats.x = 9.0;
    floats.y = 8.0;
    floats.z = 7.0;
    local_6 = float3_ {};
    float3_ _e118 = local_6;
    floats = _e118;
    float3_ _e119 = floats;
    empty = _e119;
    local_7.x = 1.0;
    local_7.y = 2.0;
    local_7.z = float {};
    float3_ _e128 = local_7;
    floats = _e128;
    uint _e129 = cursor;
    local_9.x = static_cast<int>(_e129);
    uint _e134 = words.z;
    local_9.y = static_cast<int>(_e134);
    float _e139 = floats.z;
    float _e140 = empty.x;
    float _e143 = empty.y;
    float _e146 = empty.z;
    local_9.z = naga_f2i32(((_e139 + _e140) + _e143) + _e146);
    int3_ _e150 = local_9;
    local_8 = static_cast<uint>(base + 4u);
    uint _e155 = local_8;
    output[_e155] = _e150;
}
