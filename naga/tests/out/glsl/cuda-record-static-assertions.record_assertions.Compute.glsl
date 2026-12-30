#version 450 core
#extension GL_ARB_compute_shader : require
#extension GL_ARB_shader_storage_buffer_object : require
#extension GL_ARB_gpu_shader_int64 : require
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct float3_ {
    float x;
    float y;
    float z;
};
struct Inner_cuda_record_0_ {
    float3_ vector;
    int row[3];
};
struct Record_cuda_record_1_ {
    int scalar;
    float3_ vector;
    int matrix[2][3];
    Inner_cuda_record_0_ nested;
};
struct Local_cuda_record_2_ {
    uint token;
};
layout(std430) buffer type_5_block_0Compute { uint _group_0_binding_0_cs[]; };


void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    Record_cuda_record_1_ value = Record_cuda_record_1_(0, float3_(0.0, 0.0, 0.0), int[2][3](int[3](0, 0, 0), int[3](0, 0, 0)), Inner_cuda_record_0_(float3_(0.0, 0.0, 0.0), int[3](0, 0, 0)));
    Local_cuda_record_2_ local = Local_cuda_record_2_(0u);
    uint lane = threadIdx.x;
    value.scalar = int((lane + 3u));
    value.vector = float3_(1.0, 2.0, float((lane + 5u)));
    value.matrix[1][2] = int((lane + 9u));
    value.nested.row[2] = int((lane + 15u));
    local.token = (lane + 21u);
    uint index = (4u + (lane * 8u));
    int _e38 = value.scalar;
    _group_0_binding_0_cs[index] = uint(_e38);
    float _e44 = value.vector.z;
    _group_0_binding_0_cs[uint((index + 1u))] = uint(_e44);
    int _e55 = value.matrix[1][2];
    _group_0_binding_0_cs[uint((index + 2u))] = uint(_e55);
    int _e65 = value.nested.row[2];
    _group_0_binding_0_cs[uint((index + 3u))] = uint(_e65);
    _group_0_binding_0_cs[uint((index + 4u))] = uint(64ul);
    _group_0_binding_0_cs[uint((index + 5u))] = uint(24ul);
    _group_0_binding_0_cs[uint((index + 6u))] = uint(12ul);
    uint _e90 = local.token;
    _group_0_binding_0_cs[uint((index + 7u))] = _e90;
}

