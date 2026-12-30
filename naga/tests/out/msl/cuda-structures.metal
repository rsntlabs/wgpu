// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

struct float3_ {
    float x;
    float y;
    float z;
};
struct Sample_cuda_record_0_ {
    float3_ position;
    uint tag;
};
struct type_3 {
    Sample_cuda_record_0_ inner[2];
};
struct type_4 {
    float inner[2];
};
struct type_5 {
    type_4 inner[2];
};
struct Packet_cuda_record_1_ {
    uint serial;
    char _pad1[4];
    metal::float2 uv;
    type_3 samples;
    type_5 weights;
    metal::float4 colour;
};
typedef Packet_cuda_record_1_ type_8[1];
struct Packet_cuda_record_2_ {
    int w;
    int x;
};

Packet_cuda_record_1_ adjust(
    Packet_cuda_record_1_ value,
    int bias
) {
    Packet_cuda_record_1_ value_1 = {};
    value_1 = value;
    uint _e5 = value_1.serial;
    value_1.serial = _e5 + static_cast<uint>(bias);
    float _e12 = value_1.weights.inner[0].inner[1];
    float _e18 = value_1.samples.inner[1].position.x;
    value_1.samples.inner[1].position.x = _e18 + _e12;
    uint _e24 = value_1.samples.inner[0].tag;
    value_1.weights.inner[1].inner[0] = static_cast<float>(_e24);
    Packet_cuda_record_1_ _e31 = value_1;
    return _e31;
}

Packet_cuda_record_1_ operator_u002b(
    Packet_cuda_record_1_ left,
    Packet_cuda_record_1_ right
) {
    Packet_cuda_record_1_ left_1 = {};
    Packet_cuda_record_1_ right_1 = {};
    left_1 = left;
    right_1 = right;
    uint _e6 = right_1.serial;
    uint _e7 = left_1.serial;
    left_1.serial = _e7 + _e6;
    float _e13 = right_1.uv.y;
    float _e14 = left_1.uv.x;
    left_1.uv.x = _e14 + _e13;
    Packet_cuda_record_1_ _e16 = left_1;
    return _e16;
}

struct structuresInput {
};
kernel void structures(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_8 const& input [[user(fake0)]]
, device type_8& output [[user(fake0)]]
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    Packet_cuda_record_1_ original = {};
    Packet_cuda_record_1_ changed = {};
    Packet_cuda_record_2_ local = {};
    Packet_cuda_record_1_ combined = {};
    int sample = {};
    int row = {};
    int column = {};
    uint lane = threadIdx.x;
    if (lane >= 2u) {
        return;
    }
    Packet_cuda_record_1_ _e6 = input[lane];
    original = _e6;
    Packet_cuda_record_1_ _e8 = original;
    Packet_cuda_record_1_ _e12 = adjust(_e8, as_type<int>(as_type<uint>(3) + as_type<uint>(static_cast<int>(lane))));
    changed = _e12;
    {
        local.w = 7;
        local.x = 11;
        int _e21 = local.w;
        int _e22 = local.x;
        uint _e29 = changed.samples.inner[0].tag;
        changed.samples.inner[0].tag = _e29 + static_cast<uint>(as_type<int>(as_type<uint>(_e21) + as_type<uint>(_e22)));
    }
    Packet_cuda_record_1_ _e31 = changed;
    Packet_cuda_record_1_ _e32 = original;
    Packet_cuda_record_1_ _e33 = operator_u002b(_e31, _e32);
    combined = _e33;
    uint _e36 = original.serial;
    float _e43 = combined.weights.inner[0].inner[0];
    combined.weights.inner[0].inner[0] = _e43 + static_cast<float>(_e36);
    uint _e46 = combined.serial;
    combined.colour.w = static_cast<float>(_e46);
    uint slot = lane + 1u;
    uint _e53 = combined.serial;
    output[slot].serial = _e53;
    metal::float2 _e58 = combined.uv;
    output[slot].uv = _e58;
    {
        sample = 0;
        uint2 loop_bound = uint2(4294967295u);
        bool loop_init = true;
        while(true) {
            if (metal::all(loop_bound == uint2(0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                int _e75 = sample;
                sample = as_type<int>(as_type<uint>(_e75) + as_type<uint>(1));
            }
            loop_init = false;
            int _e63 = sample;
            if (_e63 < 2) {
            } else {
                break;
            }
            int _e67 = sample;
            Sample_cuda_record_0_ _e69 = combined.samples.inner[_e67];
            int _e70 = sample;
            output[slot].samples.inner[static_cast<uint>(_e70)] = _e69;
        }
    }
    {
        row = 0;
        uint2 loop_bound_1 = uint2(4294967295u);
        bool loop_init_1 = true;
        while(true) {
            if (metal::all(loop_bound_1 == uint2(0u))) { break; }
            loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
            if (!loop_init_1) {
                int _e105 = row;
                row = as_type<int>(as_type<uint>(_e105) + as_type<uint>(1));
            }
            loop_init_1 = false;
            int _e80 = row;
            if (_e80 < 2) {
            } else {
                break;
            }
            {
                column = 0;
                uint2 loop_bound_2 = uint2(4294967295u);
                bool loop_init_2 = true;
                while(true) {
                    if (metal::all(loop_bound_2 == uint2(0u))) { break; }
                    loop_bound_2 -= uint2(loop_bound_2.y == 0u, 1u);
                    if (!loop_init_2) {
                        int _e102 = column;
                        column = as_type<int>(as_type<uint>(_e102) + as_type<uint>(1));
                    }
                    loop_init_2 = false;
                    int _e85 = column;
                    if (_e85 < 2) {
                    } else {
                        break;
                    }
                    int _e89 = row;
                    int _e91 = column;
                    float _e93 = combined.weights.inner[_e89].inner[_e91];
                    int _e94 = row;
                    int _e96 = column;
                    output[slot].weights.inner[static_cast<uint>(_e94)].inner[static_cast<uint>(_e96)] = _e93;
                }
            }
        }
    }
    metal::float4 _e109 = combined.colour;
    output[slot].colour = _e109;
}
