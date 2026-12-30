// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
};

typedef uint type_2[1];
struct type_3 {
    uint inner[4];
};
struct type_5 {
    uint inner[2];
};

void synchronize(
) {
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    return;
}

uint selected(
) {
    return 7u;
}

uint selected_1(
    int value
) {
    return 13u;
}

void copied_decltype_u0028_nullptr_u0029_(
) {
    return;
}

struct source_nullInput {
};
kernel void source_null(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, uint __local_invocation_index [[thread_index_in_threadgroup]]
, device type_2& output_1 [[user(fake0)]]
, threadgroup type_3& values
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    if (__local_invocation_index == 0u) {
        values = {};
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    type_5 output = {};
    uint counter = {};
    type_5 pointer = {};
    type_5 local = {};
    uint local_1 = {};
    type_5 local_2 = {};
    uint local_3 = {};
    type_5 local_4 = {};
    uint local_5 = {};
    type_5 local_6 = {};
    type_5 local_7 = {};
    uint local_8 = {};
    type_5 local_9 = {};
    uint local_10 = {};
    type_5 local_11 = {};
    uint local_12 = {};
    type_5 local_13 = {};
    uint local_14 = {};
    type_5 local_15 = {};
    uint local_16 = {};
    output = type_5 {};
    output.inner[0] = 2u;
    output.inner[1] = 0u;
    uint lane = threadIdx.x;
    counter = 0u;
    copied_decltype_u0028_nullptr_u0029_();
    uint _e10 = counter;
    counter = _e10 + static_cast<uint>(1);
    pointer = type_5 {};
    pointer.inner[0] = 1u;
    values.inner[lane] = lane + 3u;
    synchronize();
    uint base = lane * 8u;
    uint _e27 = values.inner[3u - lane];
    type_5 _e29 = output;
    local = _e29;
    uint _e32 = local.inner[1];
    local.inner[1] = _e32 + base;
    uint _e36 = local.inner[0];
    local_1 = static_cast<uint>(_e36);
    uint _e40 = local.inner[1];
    output_1[static_cast<uint>(_e40)] = _e27;
    uint _e44 = selected();
    type_5 _e45 = output;
    local_2 = _e45;
    uint _e51 = local_2.inner[1];
    local_2.inner[1] = _e51 + static_cast<uint>(base + 1u);
    uint _e55 = local_2.inner[0];
    local_3 = static_cast<uint>(_e55);
    uint _e59 = local_2.inner[1];
    output_1[static_cast<uint>(_e59)] = _e44;
    uint _e63 = selected_1(0);
    type_5 _e64 = output;
    local_4 = _e64;
    uint _e70 = local_4.inner[1];
    local_4.inner[1] = _e70 + static_cast<uint>(base + 2u);
    uint _e74 = local_4.inner[0];
    local_5 = static_cast<uint>(_e74);
    uint _e78 = local_4.inner[1];
    output_1[static_cast<uint>(_e78)] = _e63;
    type_5 _e82 = pointer;
    local_6 = _e82;
    uint _e85 = local_6.inner[0];
    type_5 _e89 = output;
    local_7 = _e89;
    uint _e95 = local_7.inner[1];
    local_7.inner[1] = _e95 + static_cast<uint>(base + 3u);
    uint _e99 = local_7.inner[0];
    local_8 = static_cast<uint>(_e99);
    uint _e103 = local_7.inner[1];
    output_1[static_cast<uint>(_e103)] = static_cast<uint>(_e85 == 1u);
    uint _e106 = counter;
    type_5 _e107 = output;
    local_9 = _e107;
    uint _e113 = local_9.inner[1];
    local_9.inner[1] = _e113 + static_cast<uint>(base + 4u);
    uint _e117 = local_9.inner[0];
    local_10 = static_cast<uint>(_e117);
    uint _e121 = local_9.inner[1];
    output_1[static_cast<uint>(_e121)] = _e106;
    copied_decltype_u0028_nullptr_u0029_();
    uint _e124 = selected();
    type_5 _e125 = output;
    local_11 = _e125;
    uint _e131 = local_11.inner[1];
    local_11.inner[1] = _e131 + static_cast<uint>(base + 5u);
    uint _e135 = local_11.inner[0];
    local_12 = static_cast<uint>(_e135);
    uint _e139 = local_11.inner[1];
    output_1[static_cast<uint>(_e139)] = _e124;
    uint _e142 = selected();
    type_5 _e143 = output;
    local_13 = _e143;
    uint _e149 = local_13.inner[1];
    local_13.inner[1] = _e149 + static_cast<uint>(base + 6u);
    uint _e153 = local_13.inner[0];
    local_14 = static_cast<uint>(_e153);
    uint _e157 = local_13.inner[1];
    output_1[static_cast<uint>(_e157)] = _e142;
    type_5 _e162 = output;
    local_15 = _e162;
    uint _e168 = local_15.inner[1];
    local_15.inner[1] = _e168 + static_cast<uint>(base + 7u);
    uint _e172 = local_15.inner[0];
    local_16 = static_cast<uint>(_e172);
    uint _e176 = local_15.inner[1];
    output_1[static_cast<uint>(_e176)] = static_cast<uint>(false);
}
