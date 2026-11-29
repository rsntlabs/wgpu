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
    uint local = {};
    uint local_1 = {};
    uint counter = {};
    uint local_2 = {};
    uint local_3 = {};
    uint local_4 = {};
    uint local_5 = {};
    uint local_6 = {};
    uint local_7 = {};
    uint local_8 = {};
    uint local_9 = {};
    uint local_10 = {};
    bool early = {};
    bool local_11 = {};
    uint local_12 = {};
    uint local_13 = {};
    uint local_14 = {};
    bool early_1 = {};
    bool local_15 = {};
    uint local_16 = {};
    uint local_17 = {};
    uint local_18 = {};
    bool early_2 = {};
    bool local_19 = {};
    uint local_20 = {};
    uint local_21 = {};
    uint local_22 = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    uint base = 4u + (lane * 16u);
    null_return_empty();
    output[base] = static_cast<uint>(true);
    null_return_copy();
    local = static_cast<uint>(base + 1u);
    uint _e25 = local;
    output[_e25] = static_cast<uint>(true);
    null_return_template_decltype_u0028_nullptr_u0029_();
    local_1 = static_cast<uint>(base + 2u);
    uint _e33 = local_1;
    output[_e33] = static_cast<uint>(true);
    counter = 0u;
    uint _e39 = input[lane];
    early = bool {};
    local_11 = false;
    uint2 loop_bound = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        early = (_e39 & 1u) != 0u;
        bool _e49 = early;
        if (_e49) {
            uint _e50 = counter;
            local_12 = _e50;
            uint _e52 = local_12;
            counter = _e52 + static_cast<uint>(1);
            local_11 = true;
            break;
        }
        uint _e57 = counter;
        local_13 = _e57;
        uint _e59 = local_13;
        counter = _e59 + 3u;
        uint _e62 = counter;
        local_14 = _e62;
        uint _e64 = local_14;
        counter = _e64 + static_cast<uint>(1);
        local_11 = true;
        break;
        break;
    }
    local_2 = static_cast<uint>(base + 3u);
    uint _e75 = local_2;
    output[_e75] = static_cast<uint>(true);
    uint _e77 = counter;
    local_3 = static_cast<uint>(base + 4u);
    uint _e82 = local_3;
    output[_e82] = _e77;
    early_1 = bool {};
    local_15 = false;
    uint2 loop_bound_1 = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound_1 == uint2(0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        early_1 = false;
        bool _e90 = early_1;
        if (_e90) {
            uint _e91 = counter;
            local_16 = _e91;
            uint _e93 = local_16;
            counter = _e93 + static_cast<uint>(1);
            local_15 = true;
            break;
        }
        uint _e98 = counter;
        local_17 = _e98;
        uint _e100 = local_17;
        counter = _e100 + 3u;
        uint _e103 = counter;
        local_18 = _e103;
        uint _e105 = local_18;
        counter = _e105 + static_cast<uint>(1);
        local_15 = true;
        break;
        break;
    }
    local_4 = static_cast<uint>(base + 5u);
    uint _e116 = local_4;
    output[_e116] = static_cast<uint>(true);
    uint _e118 = counter;
    local_5 = static_cast<uint>(base + 6u);
    uint _e123 = local_5;
    output[_e123] = _e118;
    uint _e125 = counter;
    counter = _e125 + static_cast<uint>(1);
    local_6 = static_cast<uint>(base + 7u);
    uint _e135 = local_6;
    output[_e135] = static_cast<uint>(true);
    uint _e137 = counter;
    local_7 = static_cast<uint>(base + 8u);
    uint _e142 = local_7;
    output[_e142] = _e137;
    early_2 = bool {};
    local_19 = false;
    uint2 loop_bound_2 = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound_2 == uint2(0u))) { break; }
        loop_bound_2 -= uint2(loop_bound_2.y == 0u, 1u);
        early_2 = true;
        bool _e150 = early_2;
        if (_e150) {
            uint _e151 = counter;
            local_20 = _e151;
            uint _e153 = local_20;
            counter = _e153 + static_cast<uint>(1);
            local_19 = true;
            break;
        }
        uint _e158 = counter;
        local_21 = _e158;
        uint _e160 = local_21;
        counter = _e160 + 3u;
        uint _e163 = counter;
        local_22 = _e163;
        uint _e165 = local_22;
        counter = _e165 + static_cast<uint>(1);
        local_19 = true;
        break;
        break;
    }
    uint _e170 = null_return_tag();
    local_8 = static_cast<uint>(base + 9u);
    uint _e175 = local_8;
    output[_e175] = _e170;
    uint _e177 = counter;
    local_9 = static_cast<uint>(base + 10u);
    uint _e182 = local_9;
    output[_e182] = _e177;
    null_return_copy();
    local_10 = static_cast<uint>(base + 11u);
    uint _e190 = local_10;
    output[_e190] = static_cast<uint>(true);
}
