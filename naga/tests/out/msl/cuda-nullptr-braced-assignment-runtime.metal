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

void null_assign_copy_decltype_u0028_nullptr_u0029_(
) {
    return;
}

struct nullptr_braced_assignmentInput {
};
kernel void nullptr_braced_assignment(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1 const& input [[buffer(0)]]
, device type_1& output [[buffer(1)]]
, constant type_2& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    uint local = {};
    uint local_1 = {};
    uint local_2 = {};
    uint order = {};
    uint counter = {};
    uint left_hits = {};
    uint right_hits = {};
    bool flag = {};
    uint local_3 = {};
    uint local_4 = {};
    uint local_5 = {};
    uint local_6 = {};
    uint local_7 = {};
    uint local_8 = {};
    uint local_9 = {};
    uint local_10 = {};
    uint local_11 = {};
    uint local_12 = {};
    uint local_13 = {};
    uint local_14 = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    uint base = 4u + (lane * 20u);
    output[base] = static_cast<uint>(true);
    local = static_cast<uint>(base + 1u);
    uint _e25 = local;
    output[_e25] = static_cast<uint>(true);
    local_1 = static_cast<uint>(base + 2u);
    uint _e33 = local_1;
    output[_e33] = static_cast<uint>(true);
    local_2 = static_cast<uint>(base + 3u);
    uint _e41 = local_2;
    output[_e41] = static_cast<uint>(true);
    order = 0u;
    counter = 0u;
    left_hits = 0u;
    right_hits = 0u;
    uint _e53 = input[lane];
    flag = (_e53 & 1u) != 0u;
    uint _e59 = order;
    order = (_e59 * 10u) + 2u;
    bool _e64 = flag;
    flag = !(_e64);
    uint _e66 = counter;
    counter = _e66 + static_cast<uint>(1);
    uint _e70 = order;
    order = (_e70 * 10u) + 1u;
    bool _e75 = flag;
    if (_e75) {
        uint _e76 = left_hits;
        left_hits = _e76 + static_cast<uint>(1);
    } else {
        uint _e80 = right_hits;
        right_hits = _e80 + static_cast<uint>(1);
    }
    uint _e84 = order;
    local_3 = static_cast<uint>(base + 4u);
    uint _e89 = local_3;
    output[_e89] = _e84;
    uint _e91 = counter;
    local_4 = static_cast<uint>(base + 5u);
    uint _e96 = local_4;
    output[_e96] = _e91;
    uint _e98 = left_hits;
    local_5 = static_cast<uint>(base + 6u);
    uint _e103 = local_5;
    output[_e103] = _e98;
    uint _e105 = right_hits;
    local_6 = static_cast<uint>(base + 7u);
    uint _e110 = local_6;
    output[_e110] = _e105;
    bool _e112 = flag;
    local_7 = static_cast<uint>(base + 8u);
    uint _e118 = local_7;
    output[_e118] = static_cast<uint>(_e112);
    bool _e120 = flag;
    if (_e120) {
    }
    local_8 = static_cast<uint>(base + 9u);
    uint _e127 = local_8;
    output[_e127] = static_cast<uint>(true);
    local_14 = uint {};
    uint _e131 = counter;
    local_14 = _e131;
    uint _e133 = local_14;
    counter = _e133 + static_cast<uint>(1);
    uint _e137 = counter;
    local_9 = static_cast<uint>(base + 10u);
    uint _e142 = local_9;
    output[_e142] = _e137;
    local_10 = static_cast<uint>(base + 11u);
    uint _e150 = local_10;
    output[_e150] = static_cast<uint>(true);
    null_assign_copy_decltype_u0028_nullptr_u0029_();
    local_11 = static_cast<uint>(base + 12u);
    uint _e158 = local_11;
    output[_e158] = static_cast<uint>(true);
    uint _e160 = counter;
    counter = _e160 + static_cast<uint>(1);
    uint _e164 = counter;
    local_12 = static_cast<uint>(base + 13u);
    uint _e169 = local_12;
    output[_e169] = _e164;
    local_13 = static_cast<uint>(base + 14u);
    uint _e177 = local_13;
    output[_e177] = static_cast<uint>(true);
}
