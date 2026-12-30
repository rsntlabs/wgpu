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
    uint order = {};
    uint counter = {};
    uint left_hits = {};
    uint right_hits = {};
    bool flag = {};
    uint local = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    uint base = 4u + (lane * 20u);
    output[base] = static_cast<uint>(true);
    output[static_cast<uint>(base + 1u)] = static_cast<uint>(true);
    output[static_cast<uint>(base + 2u)] = static_cast<uint>(true);
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(true);
    order = 0u;
    counter = 0u;
    left_hits = 0u;
    right_hits = 0u;
    uint _e47 = input[lane];
    flag = (_e47 & 1u) != 0u;
    uint _e53 = order;
    order = (_e53 * 10u) + 2u;
    bool _e58 = flag;
    flag = !(_e58);
    uint _e60 = counter;
    counter = _e60 + static_cast<uint>(1);
    uint _e64 = order;
    order = (_e64 * 10u) + 1u;
    bool _e69 = flag;
    if (_e69) {
        uint _e70 = left_hits;
        left_hits = _e70 + static_cast<uint>(1);
    } else {
        uint _e74 = right_hits;
        right_hits = _e74 + static_cast<uint>(1);
    }
    uint _e78 = order;
    output[static_cast<uint>(base + 4u)] = _e78;
    uint _e83 = counter;
    output[static_cast<uint>(base + 5u)] = _e83;
    uint _e88 = left_hits;
    output[static_cast<uint>(base + 6u)] = _e88;
    uint _e93 = right_hits;
    output[static_cast<uint>(base + 7u)] = _e93;
    bool _e98 = flag;
    output[static_cast<uint>(base + 8u)] = static_cast<uint>(_e98);
    bool _e104 = flag;
    if (_e104) {
    }
    output[static_cast<uint>(base + 9u)] = static_cast<uint>(true);
    local = uint {};
    uint _e113 = counter;
    local = _e113;
    uint _e115 = local;
    counter = _e115 + static_cast<uint>(1);
    uint _e119 = counter;
    output[static_cast<uint>(base + 10u)] = _e119;
    output[static_cast<uint>(base + 11u)] = static_cast<uint>(true);
    null_assign_copy_decltype_u0028_nullptr_u0029_();
    output[static_cast<uint>(base + 12u)] = static_cast<uint>(true);
    uint _e136 = counter;
    counter = _e136 + static_cast<uint>(1);
    uint _e140 = counter;
    output[static_cast<uint>(base + 13u)] = _e140;
    output[static_cast<uint>(base + 14u)] = static_cast<uint>(true);
}
