// language: metal2.4
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
    uint size2;
};

struct short3_ {
    short x;
    short y;
    short z;
};
typedef short3_ type_1[1];
typedef uint type_3[1];
struct type_4 {
    uint value;
    char _pad1[12];
};
struct short1_ {
    short x;
};
struct ushort1_ {
    ushort x;
};
struct ushort3_ {
    ushort x;
    ushort y;
    ushort z;
};
int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}


struct braced_vector16_assignmentInput {
};
[[max_total_threads_per_threadgroup(4)]] kernel void braced_vector16_assignment(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1 const& input [[buffer(0)]]
, device type_1& output [[buffer(1)]]
, device type_3& observations [[buffer(2)]]
, constant type_4& count [[buffer(3)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(4)]]
) {
    short3_ value = {};
    short3_ local = {};
    short3_ local_1 = {};
    uint cursor = {};
    short3_ local_2 = {};
    short1_ one = {};
    short1_ local_3 = {};
    short1_ empty = {};
    short1_ local_4 = {};
    metal::short2 two = {};
    metal::short2 local_5 = {};
    metal::short4 four = {};
    metal::short4 local_6 = {};
    short3_ local_7 = {};
    short3_ local_8 = {};
    short3_ local_9 = {};
    ushort1_ uone = {};
    ushort1_ local_10 = {};
    ushort1_ copied = {};
    metal::ushort2 utwo = {};
    metal::ushort2 local_11 = {};
    ushort3_ uthree = {};
    ushort3_ local_12 = {};
    metal::ushort4 ufour = {};
    metal::ushort4 local_13 = {};
    metal::ushort4 local_14 = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    uint base = 1u + (lane * 8u);
    short3_ _e17 = input[lane];
    value = _e17;
    short _e20 = value.z;
    local.x = _e20;
    short _e24 = value.x;
    local.y = _e24;
    short _e27 = value.y;
    local.z = _e27;
    short3_ _e29 = local;
    value = _e29;
    short3_ _e30 = value;
    output[base] = _e30;
    local_1.x = static_cast<short>(naga_neg(7));
    local_1.y = short {};
    local_1.z = short {};
    short3_ _e42 = local_1;
    value = _e42;
    short3_ _e43 = value;
    output[static_cast<uint>(base + 1u)] = _e43;
    cursor = 0u;
    uint _e50 = cursor;
    cursor = _e50 + static_cast<uint>(1);
    uint _e54 = cursor;
    local_2.x = static_cast<short>(_e54);
    uint _e58 = cursor;
    cursor = _e58 + static_cast<uint>(1);
    uint _e62 = cursor;
    local_2.y = static_cast<short>(_e62);
    uint _e65 = cursor;
    cursor = _e65 + static_cast<uint>(1);
    uint _e69 = cursor;
    local_2.z = static_cast<short>(_e69);
    short3_ _e72 = local_2;
    uint _e73 = cursor;
    cursor = _e73 + static_cast<uint>(1);
    output[static_cast<uint>(base + _e73)] = _e72;
    one.x = static_cast<short>(naga_neg(99));
    local_3 = short1_ {};
    short1_ _e87 = local_3;
    one = _e87;
    short1_ _e88 = one;
    empty = _e88;
    local_4.x = static_cast<short>(naga_neg(3));
    short1_ _e95 = local_4;
    one = _e95;
    two.x = static_cast<short>(naga_neg(5));
    two.y = static_cast<short>(6);
    short _e105 = two.y;
    local_5.x = _e105;
    short _e109 = two.x;
    local_5.y = _e109;
    metal::short2 _e111 = local_5;
    two = _e111;
    four.x = static_cast<short>(1);
    four.y = static_cast<short>(2);
    four.z = static_cast<short>(3);
    four.w = static_cast<short>(4);
    local_6.x = static_cast<short>(naga_neg(9));
    local_6.y = short {};
    local_6.z = short {};
    local_6.w = short {};
    metal::short4 _e136 = local_6;
    four = _e136;
    uint _e137 = cursor;
    local_7.x = static_cast<short>(_e137);
    short _e142 = one.x;
    local_7.y = _e142;
    short _e145 = two.x;
    local_7.z = _e145;
    short3_ _e147 = local_7;
    output[static_cast<uint>(base + 4u)] = _e147;
    short _e153 = two.y;
    local_8.x = _e153;
    short _e157 = four.x;
    local_8.y = _e157;
    short _e160 = four.y;
    local_8.z = _e160;
    short3_ _e162 = local_8;
    output[static_cast<uint>(base + 5u)] = _e162;
    short _e168 = four.z;
    local_9.x = _e168;
    short _e172 = four.w;
    local_9.y = _e172;
    short _e175 = empty.x;
    local_9.z = _e175;
    short3_ _e177 = local_9;
    output[static_cast<uint>(base + 6u)] = _e177;
    uone.x = static_cast<ushort>(7);
    local_10.x = static_cast<ushort>(65535);
    ushort1_ _e190 = local_10;
    uone = _e190;
    copied.x = static_cast<ushort>(0);
    ushort1_ _e195 = uone;
    copied = _e195;
    utwo.x = static_cast<ushort>(1);
    utwo.y = static_cast<ushort>(2);
    local_11.x = static_cast<ushort>(65535);
    local_11.y = static_cast<ushort>(32768);
    metal::ushort2 _e210 = local_11;
    utwo = _e210;
    uthree.x = static_cast<ushort>(1);
    uthree.y = static_cast<ushort>(2);
    uthree.z = static_cast<ushort>(3);
    local_12.x = static_cast<ushort>(12);
    local_12.y = ushort {};
    local_12.z = ushort {};
    ushort3_ _e229 = local_12;
    uthree = _e229;
    ufour.x = static_cast<ushort>(1);
    ufour.y = static_cast<ushort>(2);
    ufour.z = static_cast<ushort>(3);
    ufour.w = static_cast<ushort>(4);
    local_13 = metal::ushort4 {};
    metal::ushort4 _e245 = local_13;
    ufour = _e245;
    local_14.x = static_cast<ushort>(65535);
    local_14.y = static_cast<ushort>(32768);
    local_14.z = ushort {};
    local_14.w = ushort {};
    metal::ushort4 _e257 = local_14;
    ufour = _e257;
    uint offset = 4u + (lane * 12u);
    ushort _e263 = copied.x;
    observations[offset] = static_cast<uint>(_e263);
    ushort _e268 = utwo.x;
    observations[static_cast<uint>(offset + 1u)] = static_cast<uint>(_e268);
    ushort _e275 = utwo.y;
    observations[static_cast<uint>(offset + 2u)] = static_cast<uint>(_e275);
    ushort _e282 = uthree.x;
    observations[static_cast<uint>(offset + 3u)] = static_cast<uint>(_e282);
    ushort _e289 = uthree.y;
    observations[static_cast<uint>(offset + 4u)] = static_cast<uint>(_e289);
    ushort _e296 = uthree.z;
    observations[static_cast<uint>(offset + 5u)] = static_cast<uint>(_e296);
    ushort _e303 = ufour.x;
    observations[static_cast<uint>(offset + 6u)] = static_cast<uint>(_e303);
    ushort _e310 = ufour.y;
    observations[static_cast<uint>(offset + 7u)] = static_cast<uint>(_e310);
    ushort _e317 = ufour.z;
    observations[static_cast<uint>(offset + 8u)] = static_cast<uint>(_e317);
    ushort _e324 = ufour.w;
    observations[static_cast<uint>(offset + 9u)] = static_cast<uint>(_e324);
}
