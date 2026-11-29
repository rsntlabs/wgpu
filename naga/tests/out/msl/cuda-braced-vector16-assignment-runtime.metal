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
    uint local_2 = {};
    uint cursor = {};
    uint local_3 = {};
    short3_ local_4 = {};
    short1_ one = {};
    short1_ local_5 = {};
    short1_ empty = {};
    short1_ local_6 = {};
    metal::short2 two = {};
    metal::short2 local_7 = {};
    metal::short4 four = {};
    metal::short4 local_8 = {};
    uint local_9 = {};
    short3_ local_10 = {};
    uint local_11 = {};
    short3_ local_12 = {};
    uint local_13 = {};
    short3_ local_14 = {};
    ushort1_ uone = {};
    ushort1_ local_15 = {};
    ushort1_ copied = {};
    ushort1_ local_16 = {};
    metal::ushort2 utwo = {};
    metal::ushort2 local_17 = {};
    ushort3_ uthree = {};
    ushort3_ local_18 = {};
    metal::ushort4 ufour = {};
    metal::ushort4 local_19 = {};
    metal::ushort4 local_20 = {};
    uint local_21 = {};
    uint local_22 = {};
    uint local_23 = {};
    uint local_24 = {};
    uint local_25 = {};
    uint local_26 = {};
    uint local_27 = {};
    uint local_28 = {};
    uint local_29 = {};
    short3_ local_30 = {};
    short3_ local_31 = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    uint base = 1u + (lane * 8u);
    short3_ _e17 = input[lane];
    local_31 = _e17;
    short3_ _e19 = local_31;
    local_30 = _e19;
    short3_ _e21 = local_30;
    value = _e21;
    short _e24 = value.z;
    local.x = _e24;
    short _e28 = value.x;
    local.y = _e28;
    short _e31 = value.y;
    local.z = _e31;
    short3_ _e33 = local;
    value = _e33;
    short3_ _e34 = value;
    output[base] = _e34;
    local_1.x = static_cast<short>(naga_neg(7));
    local_1.y = short {};
    local_1.z = short {};
    short3_ _e46 = local_1;
    value = _e46;
    short3_ _e47 = value;
    local_2 = static_cast<uint>(base + 1u);
    uint _e52 = local_2;
    output[_e52] = _e47;
    cursor = 0u;
    uint _e56 = cursor;
    cursor = _e56 + static_cast<uint>(1);
    uint _e60 = cursor;
    local_4.x = static_cast<short>(_e60);
    uint _e64 = cursor;
    cursor = _e64 + static_cast<uint>(1);
    uint _e68 = cursor;
    local_4.y = static_cast<short>(_e68);
    uint _e71 = cursor;
    cursor = _e71 + static_cast<uint>(1);
    uint _e75 = cursor;
    local_4.z = static_cast<short>(_e75);
    short3_ _e78 = local_4;
    uint _e79 = cursor;
    cursor = _e79 + static_cast<uint>(1);
    local_3 = static_cast<uint>(base + _e79);
    uint _e86 = local_3;
    output[_e86] = _e78;
    one.x = static_cast<short>(naga_neg(99));
    local_5 = short1_ {};
    short1_ _e95 = local_5;
    one = _e95;
    short1_ _e96 = one;
    empty = _e96;
    local_6.x = static_cast<short>(naga_neg(3));
    short1_ _e103 = local_6;
    one = _e103;
    two.x = static_cast<short>(naga_neg(5));
    two.y = static_cast<short>(6);
    short _e113 = two.y;
    local_7.x = _e113;
    short _e117 = two.x;
    local_7.y = _e117;
    metal::short2 _e119 = local_7;
    two = _e119;
    four.x = static_cast<short>(1);
    four.y = static_cast<short>(2);
    four.z = static_cast<short>(3);
    four.w = static_cast<short>(4);
    local_8.x = static_cast<short>(naga_neg(9));
    local_8.y = short {};
    local_8.z = short {};
    local_8.w = short {};
    metal::short4 _e144 = local_8;
    four = _e144;
    uint _e145 = cursor;
    local_10.x = static_cast<short>(_e145);
    short _e150 = one.x;
    local_10.y = _e150;
    short _e153 = two.x;
    local_10.z = _e153;
    short3_ _e155 = local_10;
    local_9 = static_cast<uint>(base + 4u);
    uint _e160 = local_9;
    output[_e160] = _e155;
    short _e163 = two.y;
    local_12.x = _e163;
    short _e167 = four.x;
    local_12.y = _e167;
    short _e170 = four.y;
    local_12.z = _e170;
    short3_ _e172 = local_12;
    local_11 = static_cast<uint>(base + 5u);
    uint _e177 = local_11;
    output[_e177] = _e172;
    short _e180 = four.z;
    local_14.x = _e180;
    short _e184 = four.w;
    local_14.y = _e184;
    short _e187 = empty.x;
    local_14.z = _e187;
    short3_ _e189 = local_14;
    local_13 = static_cast<uint>(base + 6u);
    uint _e194 = local_13;
    output[_e194] = _e189;
    uone.x = static_cast<ushort>(7);
    local_15.x = static_cast<ushort>(65535);
    ushort1_ _e204 = local_15;
    uone = _e204;
    copied.x = static_cast<ushort>(0);
    ushort1_ _e209 = uone;
    local_16 = _e209;
    ushort1_ _e211 = local_16;
    copied = _e211;
    utwo.x = static_cast<ushort>(1);
    utwo.y = static_cast<ushort>(2);
    local_17.x = static_cast<ushort>(65535);
    local_17.y = static_cast<ushort>(32768);
    metal::ushort2 _e226 = local_17;
    utwo = _e226;
    uthree.x = static_cast<ushort>(1);
    uthree.y = static_cast<ushort>(2);
    uthree.z = static_cast<ushort>(3);
    local_18.x = static_cast<ushort>(12);
    local_18.y = ushort {};
    local_18.z = ushort {};
    ushort3_ _e245 = local_18;
    uthree = _e245;
    ufour.x = static_cast<ushort>(1);
    ufour.y = static_cast<ushort>(2);
    ufour.z = static_cast<ushort>(3);
    ufour.w = static_cast<ushort>(4);
    local_19 = metal::ushort4 {};
    metal::ushort4 _e261 = local_19;
    ufour = _e261;
    local_20.x = static_cast<ushort>(65535);
    local_20.y = static_cast<ushort>(32768);
    local_20.z = ushort {};
    local_20.w = ushort {};
    metal::ushort4 _e273 = local_20;
    ufour = _e273;
    uint offset = 4u + (lane * 12u);
    ushort _e279 = copied.x;
    observations[offset] = static_cast<uint>(_e279);
    ushort _e284 = utwo.x;
    local_21 = static_cast<uint>(offset + 1u);
    uint _e290 = local_21;
    observations[_e290] = static_cast<uint>(_e284);
    ushort _e293 = utwo.y;
    local_22 = static_cast<uint>(offset + 2u);
    uint _e299 = local_22;
    observations[_e299] = static_cast<uint>(_e293);
    ushort _e302 = uthree.x;
    local_23 = static_cast<uint>(offset + 3u);
    uint _e308 = local_23;
    observations[_e308] = static_cast<uint>(_e302);
    ushort _e311 = uthree.y;
    local_24 = static_cast<uint>(offset + 4u);
    uint _e317 = local_24;
    observations[_e317] = static_cast<uint>(_e311);
    ushort _e320 = uthree.z;
    local_25 = static_cast<uint>(offset + 5u);
    uint _e326 = local_25;
    observations[_e326] = static_cast<uint>(_e320);
    ushort _e329 = ufour.x;
    local_26 = static_cast<uint>(offset + 6u);
    uint _e335 = local_26;
    observations[_e335] = static_cast<uint>(_e329);
    ushort _e338 = ufour.y;
    local_27 = static_cast<uint>(offset + 7u);
    uint _e344 = local_27;
    observations[_e344] = static_cast<uint>(_e338);
    ushort _e347 = ufour.z;
    local_28 = static_cast<uint>(offset + 8u);
    uint _e353 = local_28;
    observations[_e353] = static_cast<uint>(_e347);
    ushort _e356 = ufour.w;
    local_29 = static_cast<uint>(offset + 9u);
    uint _e362 = local_29;
    observations[_e362] = static_cast<uint>(_e356);
}
