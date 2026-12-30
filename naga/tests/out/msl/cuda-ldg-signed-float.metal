// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
    uint size2;
};

typedef int type_3[1];
typedef float type_4[1];
typedef uint type_5[1];
struct type_7 {
    uint inner[2];
};

uint kind(
    int value
) {
    return 1u;
}

uint kind_1(
    float value_1
) {
    return 3u;
}

struct load_valuesInput {
};
kernel void load_values(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_3 const& integers_1 [[buffer(0)]]
, device type_4 const& reals_1 [[buffer(1)]]
, device type_5& output_1 [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_7 integers = {};
    type_7 reals = {};
    type_7 output = {};
    type_7 alias = {};
    uint cursor = {};
    type_7 pointer = {};
    int local = {};
    type_7 pointer_1 = {};
    float local_1 = {};
    type_7 local_2 = {};
    uint local_3 = {};
    type_7 local_4 = {};
    uint local_5 = {};
    type_7 local_6 = {};
    uint local_7 = {};
    type_7 local_8 = {};
    uint local_9 = {};
    type_7 local_10 = {};
    uint local_11 = {};
    type_7 local_12 = {};
    uint local_13 = {};
    type_7 local_14 = {};
    uint local_15 = {};
    type_7 local_16 = {};
    uint local_17 = {};
    type_7 local_18 = {};
    uint local_19 = {};
    type_7 local_20 = {};
    uint local_21 = {};
    type_7 local_22 = {};
    uint local_23 = {};
    type_7 local_24 = {};
    uint local_25 = {};
    type_7 local_26 = {};
    uint local_27 = {};
    type_7 local_28 = {};
    uint local_29 = {};
    type_7 local_30 = {};
    uint local_31 = {};
    type_7 local_32 = {};
    uint local_33 = {};
    type_7 local_34 = {};
    uint local_35 = {};
    type_7 local_36 = {};
    uint local_37 = {};
    integers = type_7 {};
    integers.inner[0] = 2u;
    integers.inner[1] = 0u;
    reals = type_7 {};
    reals.inner[0] = 3u;
    reals.inner[1] = 0u;
    output = type_7 {};
    output.inner[0] = 4u;
    output.inner[1] = 0u;
    uint lane = threadIdx.x;
    uint base = 4u + (lane * 10u);
    type_7 _e25 = integers;
    alias = _e25;
    cursor = lane;
    type_7 _e28 = integers;
    local_2 = _e28;
    uint _e31 = local_2.inner[1];
    local_2.inner[1] = _e31 + lane;
    uint _e35 = local_2.inner[0];
    local_3 = static_cast<uint>(_e35);
    uint _e39 = local_2.inner[1];
    int _e43 = integers_1[static_cast<uint>(_e39)];
    type_7 _e46 = output;
    local_4 = _e46;
    uint _e49 = local_4.inner[1];
    local_4.inner[1] = _e49 + base;
    uint _e53 = local_4.inner[0];
    local_5 = static_cast<uint>(_e53);
    uint _e57 = local_4.inner[1];
    output_1[static_cast<uint>(_e57)] = static_cast<uint>(_e43);
    type_7 _e62 = alias;
    local = int {};
    pointer = _e62;
    uint _e67 = pointer.inner[1];
    pointer.inner[1] = _e67 + lane;
    type_7 _e71 = pointer;
    local_6 = _e71;
    uint _e74 = local_6.inner[0];
    local_7 = static_cast<uint>(_e74);
    uint _e78 = local_6.inner[1];
    int _e81 = integers_1[static_cast<uint>(_e78)];
    local = _e81;
    int _e83 = local;
    type_7 _e85 = output;
    local_8 = _e85;
    uint _e91 = local_8.inner[1];
    local_8.inner[1] = _e91 + static_cast<uint>(base + 1u);
    uint _e95 = local_8.inner[0];
    local_9 = static_cast<uint>(_e95);
    uint _e99 = local_8.inner[1];
    output_1[static_cast<uint>(_e99)] = static_cast<uint>(_e83);
    type_7 _e102 = integers;
    local_10 = _e102;
    uint _e105 = local_10.inner[1];
    local_10.inner[1] = _e105 + lane;
    uint _e109 = local_10.inner[0];
    local_11 = static_cast<uint>(_e109);
    uint _e113 = local_10.inner[1];
    int _e116 = integers_1[static_cast<uint>(_e113)];
    uint _e117 = kind(_e116);
    type_7 _e118 = output;
    local_12 = _e118;
    uint _e124 = local_12.inner[1];
    local_12.inner[1] = _e124 + static_cast<uint>(base + 2u);
    uint _e128 = local_12.inner[0];
    local_13 = static_cast<uint>(_e128);
    uint _e132 = local_12.inner[1];
    output_1[static_cast<uint>(_e132)] = _e117;
    type_7 _e136 = reals;
    local_14 = _e136;
    uint _e139 = local_14.inner[1];
    local_14.inner[1] = _e139 + lane;
    uint _e143 = local_14.inner[0];
    local_15 = static_cast<uint>(_e143);
    uint _e147 = local_14.inner[1];
    float _e151 = reals_1[static_cast<uint>(_e147)];
    type_7 _e153 = output;
    local_16 = _e153;
    uint _e159 = local_16.inner[1];
    local_16.inner[1] = _e159 + static_cast<uint>(base + 3u);
    uint _e163 = local_16.inner[0];
    local_17 = static_cast<uint>(_e163);
    uint _e167 = local_16.inner[1];
    output_1[static_cast<uint>(_e167)] = as_type<uint>(_e151);
    type_7 _e170 = reals;
    local_1 = float {};
    pointer_1 = _e170;
    uint _e175 = pointer_1.inner[1];
    pointer_1.inner[1] = _e175 + lane;
    type_7 _e179 = pointer_1;
    local_18 = _e179;
    uint _e182 = local_18.inner[0];
    local_19 = static_cast<uint>(_e182);
    uint _e186 = local_18.inner[1];
    float _e189 = reals_1[static_cast<uint>(_e186)];
    local_1 = _e189;
    float _e191 = local_1;
    type_7 _e193 = output;
    local_20 = _e193;
    uint _e199 = local_20.inner[1];
    local_20.inner[1] = _e199 + static_cast<uint>(base + 4u);
    uint _e203 = local_20.inner[0];
    local_21 = static_cast<uint>(_e203);
    uint _e207 = local_20.inner[1];
    output_1[static_cast<uint>(_e207)] = as_type<uint>(_e191);
    type_7 _e210 = reals;
    local_22 = _e210;
    uint _e213 = local_22.inner[1];
    local_22.inner[1] = _e213 + lane;
    uint _e217 = local_22.inner[0];
    local_23 = static_cast<uint>(_e217);
    uint _e221 = local_22.inner[1];
    float _e224 = reals_1[static_cast<uint>(_e221)];
    uint _e225 = kind_1(_e224);
    type_7 _e226 = output;
    local_24 = _e226;
    uint _e232 = local_24.inner[1];
    local_24.inner[1] = _e232 + static_cast<uint>(base + 5u);
    uint _e236 = local_24.inner[0];
    local_25 = static_cast<uint>(_e236);
    uint _e240 = local_24.inner[1];
    output_1[static_cast<uint>(_e240)] = _e225;
    type_7 _e243 = integers;
    uint _e244 = cursor;
    cursor = _e244 + static_cast<uint>(1);
    local_26 = _e243;
    uint _e250 = local_26.inner[1];
    local_26.inner[1] = _e250 + _e244;
    uint _e254 = local_26.inner[0];
    local_27 = static_cast<uint>(_e254);
    uint _e258 = local_26.inner[1];
    int _e261 = integers_1[static_cast<uint>(_e258)];
    type_7 _e263 = output;
    local_28 = _e263;
    uint _e269 = local_28.inner[1];
    local_28.inner[1] = _e269 + static_cast<uint>(base + 6u);
    uint _e273 = local_28.inner[0];
    local_29 = static_cast<uint>(_e273);
    uint _e277 = local_28.inner[1];
    output_1[static_cast<uint>(_e277)] = static_cast<uint>(_e261);
    uint _e280 = cursor;
    type_7 _e281 = output;
    local_30 = _e281;
    uint _e287 = local_30.inner[1];
    local_30.inner[1] = _e287 + static_cast<uint>(base + 7u);
    uint _e291 = local_30.inner[0];
    local_31 = static_cast<uint>(_e291);
    uint _e295 = local_30.inner[1];
    output_1[static_cast<uint>(_e295)] = _e280;
    cursor = lane;
    type_7 _e298 = reals;
    uint _e299 = cursor;
    cursor = _e299 + static_cast<uint>(1);
    local_32 = _e298;
    uint _e305 = local_32.inner[1];
    local_32.inner[1] = _e305 + _e299;
    uint _e309 = local_32.inner[0];
    local_33 = static_cast<uint>(_e309);
    uint _e313 = local_32.inner[1];
    float _e316 = reals_1[static_cast<uint>(_e313)];
    type_7 _e318 = output;
    local_34 = _e318;
    uint _e324 = local_34.inner[1];
    local_34.inner[1] = _e324 + static_cast<uint>(base + 8u);
    uint _e328 = local_34.inner[0];
    local_35 = static_cast<uint>(_e328);
    uint _e332 = local_34.inner[1];
    output_1[static_cast<uint>(_e332)] = as_type<uint>(_e316);
    uint _e335 = cursor;
    type_7 _e336 = output;
    local_36 = _e336;
    uint _e342 = local_36.inner[1];
    local_36.inner[1] = _e342 + static_cast<uint>(base + 9u);
    uint _e346 = local_36.inner[0];
    local_37 = static_cast<uint>(_e346);
    uint _e350 = local_36.inner[1];
    output_1[static_cast<uint>(_e350)] = _e335;
}
