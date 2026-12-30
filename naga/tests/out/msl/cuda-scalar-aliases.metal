// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_3[1];
typedef int type_4[1];
struct type_5 {
    uint value;
    char _pad1[12];
};
struct type_6 {
    uint inner[64];
};

int naga_f2i32(float value) {
    return static_cast<int>(metal::clamp(value, -2147483600.0, 2147483500.0));
}

int transform(
    float value,
    float multiplier,
    int offset
) {
    return naga_f2i32((value * multiplier) + static_cast<float>(offset));
}
int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}

uint naga_f2u32(float value) {
    return static_cast<uint>(metal::clamp(value, 0.0, 4294967000.0));
}

uint naga_mod(uint lhs, uint rhs) {
    return lhs % metal::select(rhs, 1u, rhs == 0u);
}


struct scalar_aliasesInput {
};
kernel void scalar_aliases(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, uint __local_invocation_index [[thread_index_in_threadgroup]]
, device type_3& out [[user(fake0)]]
, device type_4 const& input [[user(fake0)]]
, constant type_5& n [[user(fake0)]]
, threadgroup type_6& shared_values
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    if (__local_invocation_index == 0u) {
        shared_values = {};
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint base = {};
    uint lane = {};
    int signed_count = {};
    float fraction = {};
    int after_block = {};
    float coefficient = {};
    bool selected = {};
    int total = {};
    int current = {};
    float after_loop = {};
    uint n_1 = n.value;
    uint i = (blockIdx.x * 64u) + threadIdx.x;
    if (i < n_1) {
        base = i * 10u;
        lane = threadIdx.x;
        uint _e18 = lane;
        shared_values.inner[_e18] = i + 10u;
        uint _e21 = lane;
        uint _e23 = shared_values.inner[_e21];
        uint _e24 = base;
        out[_e24] = _e23;
        int _e29 = input[i];
        int _e33 = transform(static_cast<float>(_e29), 2.0, 1);
        uint _e35 = base;
        out[static_cast<uint>(_e35 + 1u)] = static_cast<uint>(_e33);
        signed_count = naga_neg(3);
        int _e43 = signed_count;
        uint _e45 = base;
        out[static_cast<uint>(_e45 + 2u)] = static_cast<uint>(_e43);
        {
            fraction = 3.75;
            float _e52 = fraction;
            uint _e54 = base;
            out[static_cast<uint>(_e54 + 3u)] = naga_f2u32(_e52);
        }
        after_block = naga_neg(5);
        int _e62 = after_block;
        uint _e64 = base;
        out[static_cast<uint>(_e64 + 4u)] = static_cast<uint>(_e62);
        coefficient = 1.25;
        float _e71 = coefficient;
        uint _e75 = base;
        out[static_cast<uint>(_e75 + 5u)] = naga_f2u32(_e71 * 4.0);
        selected = naga_mod(i, 2u) == 0u;
        bool _e85 = selected;
        uint _e87 = base;
        out[static_cast<uint>(_e87 + 6u)] = static_cast<uint>(_e85);
        total = 0;
        {
            uint2 loop_bound = uint2(4294967295u);
            while(true) {
                if (metal::all(loop_bound == uint2(0u))) { break; }
                loop_bound -= uint2(loop_bound.y == 0u, 1u);
                int _e94 = total;
                if (_e94 < 3) {
                } else {
                    break;
                }
                int _e97 = total;
                current = _e97;
                int _e99 = current;
                total = as_type<int>(as_type<uint>(_e99) + as_type<uint>(1));
            }
        }
        int _e102 = total;
        uint _e104 = base;
        out[static_cast<uint>(_e104 + 7u)] = static_cast<uint>(_e102);
        after_loop = 1.5;
        float _e111 = after_loop;
        uint _e115 = base;
        out[static_cast<uint>(_e115 + 8u)] = naga_f2u32(_e111 * 2.0);
        uint _e122 = base;
        out[static_cast<uint>(_e122 + 9u)] = naga_f2u32(static_cast<float>(n_1));
    }
}
