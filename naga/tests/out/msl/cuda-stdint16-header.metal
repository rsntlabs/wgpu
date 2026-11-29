// language: metal2.4
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef short type_1[1];
typedef ushort type_4[1];
struct type_5 {
    uint value;
    char _pad1[12];
};

struct copy_halfwordsInput {
};
[[max_total_threads_per_threadgroup(4)]] kernel void copy_halfwords(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1 const& input [[buffer(0)]]
, device type_4& output [[buffer(1)]]
, constant type_5& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    uint local = {};
    uint count_1 = count.value;
    uint index = (blockIdx.x * 4u) + threadIdx.x;
    if (index >= count_1) {
        return;
    }
    short _e13 = input[index];
    local = static_cast<uint>(2u + index);
    uint _e19 = local;
    output[_e19] = static_cast<ushort>(_e13);
}
