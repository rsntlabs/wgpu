// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_2[1];
struct type_3 {
    uint value;
    char _pad1[12];
};

void null_return_empty(
) {
    return;
}

void null_return_copy(
) {
    return;
}

uint null_return_tag(
) {
    return 17u;
}

void null_return_template_decltype_u0028_nullptr_u0029_(
) {
    return;
}

struct nullptr_braced_returnInput {
};
kernel void nullptr_braced_return(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_2 const& input [[buffer(0)]]
, device type_2& output [[buffer(1)]]
, constant type_3& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    uint counter = {};
    bool early = {};
    bool local = {};
    bool early_1 = {};
    bool local_1 = {};
    bool early_2 = {};
    bool local_2 = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    uint base = 4u + (lane * 16u);
    null_return_empty();
    output[base] = static_cast<uint>(true);
    null_return_copy();
    output[static_cast<uint>(base + 1u)] = static_cast<uint>(true);
    null_return_template_decltype_u0028_nullptr_u0029_();
    output[static_cast<uint>(base + 2u)] = static_cast<uint>(true);
    counter = 0u;
    uint _e35 = input[lane];
    early = bool {};
    local = false;
    uint2 loop_bound = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        early = (_e35 & 1u) != 0u;
        bool _e45 = early;
        if (_e45) {
            uint _e46 = counter;
            counter = _e46 + static_cast<uint>(1);
            local = true;
            break;
        }
        uint _e51 = counter;
        counter = _e51 + 3u;
        uint _e54 = counter;
        counter = _e54 + static_cast<uint>(1);
        local = true;
        break;
        break;
    }
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(true);
    uint _e65 = counter;
    output[static_cast<uint>(base + 4u)] = _e65;
    early_1 = bool {};
    local_1 = false;
    uint2 loop_bound_1 = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound_1 == uint2(0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        early_1 = false;
        bool _e76 = early_1;
        if (_e76) {
            uint _e77 = counter;
            counter = _e77 + static_cast<uint>(1);
            local_1 = true;
            break;
        }
        uint _e82 = counter;
        counter = _e82 + 3u;
        uint _e85 = counter;
        counter = _e85 + static_cast<uint>(1);
        local_1 = true;
        break;
        break;
    }
    output[static_cast<uint>(base + 5u)] = static_cast<uint>(true);
    uint _e96 = counter;
    output[static_cast<uint>(base + 6u)] = _e96;
    uint _e101 = counter;
    counter = _e101 + static_cast<uint>(1);
    output[static_cast<uint>(base + 7u)] = static_cast<uint>(true);
    uint _e111 = counter;
    output[static_cast<uint>(base + 8u)] = _e111;
    early_2 = bool {};
    local_2 = false;
    uint2 loop_bound_2 = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound_2 == uint2(0u))) { break; }
        loop_bound_2 -= uint2(loop_bound_2.y == 0u, 1u);
        early_2 = true;
        bool _e122 = early_2;
        if (_e122) {
            uint _e123 = counter;
            counter = _e123 + static_cast<uint>(1);
            local_2 = true;
            break;
        }
        uint _e128 = counter;
        counter = _e128 + 3u;
        uint _e131 = counter;
        counter = _e131 + static_cast<uint>(1);
        local_2 = true;
        break;
        break;
    }
    uint _e136 = null_return_tag();
    output[static_cast<uint>(base + 9u)] = _e136;
    uint _e141 = counter;
    output[static_cast<uint>(base + 10u)] = _e141;
    null_return_copy();
    output[static_cast<uint>(base + 11u)] = static_cast<uint>(true);
}
