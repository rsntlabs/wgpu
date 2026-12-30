// language: metal2.3
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
};

struct float3_ {
    float x;
    float y;
    float z;
};
struct type_2 {
    int inner[3];
};
struct Inner_cuda_record_0_ {
    float3_ vector;
    type_2 row;
};
struct type_3 {
    type_2 inner[2];
};
struct Record_cuda_record_1_ {
    int scalar;
    float3_ vector;
    type_3 matrix_;
    Inner_cuda_record_0_ nested;
};
typedef uint type_5[1];
struct Local_cuda_record_2_ {
    uint token;
};
uint naga_f2u32(float value) {
    return static_cast<uint>(metal::clamp(value, 0.0, 4294967000.0));
}


struct record_assertionsInput {
};
[[max_total_threads_per_threadgroup(4)]] kernel void record_assertions(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_5& output [[buffer(0)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(1)]]
) {
    Record_cuda_record_1_ value = {};
    Local_cuda_record_2_ local = {};
    uint lane = threadIdx.x;
    value.scalar = static_cast<int>(lane + 3u);
    value.vector = float3_ {1.0, 2.0, static_cast<float>(lane + 5u)};
    value.matrix_.inner[1].inner[2] = static_cast<int>(lane + 9u);
    value.nested.row.inner[2] = static_cast<int>(lane + 15u);
    local.token = lane + 21u;
    uint index = 4u + (lane * 8u);
    int _e38 = value.scalar;
    output[index] = static_cast<uint>(_e38);
    float _e44 = value.vector.z;
    output[static_cast<uint>(index + 1u)] = naga_f2u32(_e44);
    int _e55 = value.matrix_.inner[1].inner[2];
    output[static_cast<uint>(index + 2u)] = static_cast<uint>(_e55);
    int _e65 = value.nested.row.inner[2];
    output[static_cast<uint>(index + 3u)] = static_cast<uint>(_e65);
    output[static_cast<uint>(index + 4u)] = static_cast<uint>(64uL);
    output[static_cast<uint>(index + 5u)] = static_cast<uint>(24uL);
    output[static_cast<uint>(index + 6u)] = static_cast<uint>(12uL);
    uint _e90 = local.token;
    output[static_cast<uint>(index + 7u)] = _e90;
}
