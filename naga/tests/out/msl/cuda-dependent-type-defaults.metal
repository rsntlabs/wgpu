// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

struct R_cuda_record_0_ {
    int x;
    int y;
};
typedef uint type_2[1];
typedef int type_3[1];
struct float3_ {
    float x;
    float y;
    float z;
};
struct int1_ {
    int x;
};
struct dim3_ {
    uint x;
    uint y;
    uint z;
};
struct type_7 {
    uint inner[2];
};

int kind(
    int value
) {
    return 1;
}

int kind_1(
    uint value_1
) {
    return 2;
}

uint chain_unsigned_unsigned_const_u0020_unsigned(
) {
    uint value_2 = {};
    value_2 = 7u;
    uint _e2 = value_2;
    return _e2;
}

int selected_int_int(
    int input_2
) {
    int _e1 = kind(input_2);
    return _e1;
}

int selected_unsigned_unsigned(
    uint input_3
) {
    int _e1 = kind_1(input_3);
    return _e1;
}

int cv_value_int_const_u0020_int(
) {
    int value_3 = {};
    int local_52 = {};
    value_3 = 7;
    local_52 = 4;
    int _e3 = local_52;
    return _e3;
}

int cv_value_int_int(
) {
    int value_4 = {};
    int local_53 = {};
    value_4 = 7;
    local_53 = 3;
    int _e3 = local_53;
    return _e3;
}

uint merged_unsigned_unsigned(
    uint input_4
) {
    return input_4;
}

int naga_f2i32(float value) {
    return static_cast<int>(metal::clamp(value, -2147483600.0, 2147483500.0));
}

int vector3_float3_float3_(
    float3_ input_5
) {
    float3_ input_6 = {};
    float3_ value_5 = {};
    input_6 = input_5;
    float3_ _e3 = input_6;
    value_5 = _e3;
    float _e5 = value_5.z;
    return naga_f2i32(_e5);
}

int vector1_int1_int1_(
    int1_ input_7
) {
    int1_ input_8 = {};
    int1_ value_6 = {};
    input_8 = input_7;
    int1_ _e3 = input_8;
    value_6 = _e3;
    int _e5 = value_6.x;
    return _e5;
}

int record_value_R_R(
) {
    R_cuda_record_0_ value_7 = {};
    value_7.x = 4;
    value_7.y = 5;
    int _e7 = value_7.x;
    int _e8 = value_7.y;
    return as_type<int>(as_type<uint>(_e7) + as_type<uint>(_e8));
}

uint shape_dim3_dim3_(
) {
    dim3_ value_8 = {};
    value_8 = dim3_ {1u, 1u, 1u};
    uint _e7 = value_8.x;
    uint _e8 = value_8.y;
    uint _e11 = value_8.z;
    return (_e7 + _e8) + _e11;
}

void null_value_decltype_u0028_nullptr_u0029_decltype_u0028_nullptr_u0029_(
) {
    return;
}

struct dependent_type_defaultsInput {
};
kernel void dependent_type_defaults(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_2& output_1 [[buffer(0)]]
, device type_3 const& input_9 [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    type_7 output = {};
    type_7 input = {};
    float3_ vector = {};
    int1_ one = {};
    int local = {};
    int state = {};
    bool local_1 = {};
    bool local_2 = {};
    int index = {};
    type_7 input_1 = {};
    type_7 pointer = {};
    int local_3 = {};
    int amount = {};
    int copy = {};
    int old = {};
    uint amount_1 = {};
    uint copy_1 = {};
    int old_1 = {};
    int amount_2 = {};
    int copy_2 = {};
    int old_2 = {};
    int amount_3 = {};
    int copy_3 = {};
    int old_3 = {};
    int amount_4 = {};
    int copy_4 = {};
    int old_4 = {};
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
    uint local_32 = {};
    type_7 local_33 = {};
    uint local_34 = {};
    uint local_35 = {};
    type_7 local_36 = {};
    uint local_37 = {};
    type_7 local_38 = {};
    uint local_39 = {};
    type_7 local_40 = {};
    uint local_41 = {};
    type_7 local_42 = {};
    uint local_43 = {};
    type_7 local_44 = {};
    uint local_45 = {};
    type_7 local_46 = {};
    uint local_47 = {};
    type_7 local_48 = {};
    uint local_49 = {};
    type_7 local_50 = {};
    uint local_51 = {};
    output = type_7 {};
    output.inner[0] = 2u;
    output.inner[1] = 0u;
    input = type_7 {};
    input.inner[0] = 3u;
    input.inner[1] = 0u;
    uint lane = threadIdx.x;
    uint base = 4u + (lane * 20u);
    uint _e18 = chain_unsigned_unsigned_const_u0020_unsigned();
    type_7 _e20 = output;
    local_4 = _e20;
    uint _e23 = local_4.inner[1];
    local_4.inner[1] = _e23 + base;
    uint _e27 = local_4.inner[0];
    local_5 = static_cast<uint>(_e27);
    uint _e31 = local_4.inner[1];
    output_1[static_cast<uint>(_e31)] = _e18;
    uint _e35 = chain_unsigned_unsigned_const_u0020_unsigned();
    type_7 _e36 = output;
    local_6 = _e36;
    uint _e42 = local_6.inner[1];
    local_6.inner[1] = _e42 + static_cast<uint>(base + 1u);
    uint _e46 = local_6.inner[0];
    local_7 = static_cast<uint>(_e46);
    uint _e50 = local_6.inner[1];
    output_1[static_cast<uint>(_e50)] = _e35;
    uint _e53 = chain_unsigned_unsigned_const_u0020_unsigned();
    type_7 _e54 = output;
    local_8 = _e54;
    uint _e60 = local_8.inner[1];
    local_8.inner[1] = _e60 + static_cast<uint>(base + 2u);
    uint _e64 = local_8.inner[0];
    local_9 = static_cast<uint>(_e64);
    uint _e68 = local_8.inner[1];
    output_1[static_cast<uint>(_e68)] = _e53;
    int _e72 = selected_int_int(1);
    type_7 _e74 = output;
    local_10 = _e74;
    uint _e80 = local_10.inner[1];
    local_10.inner[1] = _e80 + static_cast<uint>(base + 3u);
    uint _e84 = local_10.inner[0];
    local_11 = static_cast<uint>(_e84);
    uint _e88 = local_10.inner[1];
    output_1[static_cast<uint>(_e88)] = static_cast<uint>(_e72);
    int _e92 = selected_unsigned_unsigned(1u);
    type_7 _e94 = output;
    local_12 = _e94;
    uint _e100 = local_12.inner[1];
    local_12.inner[1] = _e100 + static_cast<uint>(base + 4u);
    uint _e104 = local_12.inner[0];
    local_13 = static_cast<uint>(_e104);
    uint _e108 = local_12.inner[1];
    output_1[static_cast<uint>(_e108)] = static_cast<uint>(_e92);
    int _e111 = cv_value_int_const_u0020_int();
    type_7 _e113 = output;
    local_14 = _e113;
    uint _e119 = local_14.inner[1];
    local_14.inner[1] = _e119 + static_cast<uint>(base + 5u);
    uint _e123 = local_14.inner[0];
    local_15 = static_cast<uint>(_e123);
    uint _e127 = local_14.inner[1];
    output_1[static_cast<uint>(_e127)] = static_cast<uint>(_e111);
    int _e130 = cv_value_int_int();
    type_7 _e132 = output;
    local_16 = _e132;
    uint _e138 = local_16.inner[1];
    local_16.inner[1] = _e138 + static_cast<uint>(base + 6u);
    uint _e142 = local_16.inner[0];
    local_17 = static_cast<uint>(_e142);
    uint _e146 = local_16.inner[1];
    output_1[static_cast<uint>(_e146)] = static_cast<uint>(_e130);
    uint _e150 = merged_unsigned_unsigned(8u);
    type_7 _e151 = output;
    local_18 = _e151;
    uint _e157 = local_18.inner[1];
    local_18.inner[1] = _e157 + static_cast<uint>(base + 7u);
    uint _e161 = local_18.inner[0];
    local_19 = static_cast<uint>(_e161);
    uint _e165 = local_18.inner[1];
    output_1[static_cast<uint>(_e165)] = _e150;
    vector.x = static_cast<float>(1);
    vector.y = static_cast<float>(2);
    vector.z = static_cast<float>(3);
    one.x = 7;
    float3_ _e181 = vector;
    int _e182 = vector3_float3_float3_(_e181);
    type_7 _e184 = output;
    local_20 = _e184;
    uint _e190 = local_20.inner[1];
    local_20.inner[1] = _e190 + static_cast<uint>(base + 8u);
    uint _e194 = local_20.inner[0];
    local_21 = static_cast<uint>(_e194);
    uint _e198 = local_20.inner[1];
    output_1[static_cast<uint>(_e198)] = static_cast<uint>(_e182);
    int1_ _e201 = one;
    int _e202 = vector1_int1_int1_(_e201);
    type_7 _e204 = output;
    local_22 = _e204;
    uint _e210 = local_22.inner[1];
    local_22.inner[1] = _e210 + static_cast<uint>(base + 9u);
    uint _e214 = local_22.inner[0];
    local_23 = static_cast<uint>(_e214);
    uint _e218 = local_22.inner[1];
    output_1[static_cast<uint>(_e218)] = static_cast<uint>(_e202);
    int _e221 = record_value_R_R();
    type_7 _e223 = output;
    local_24 = _e223;
    uint _e229 = local_24.inner[1];
    local_24.inner[1] = _e229 + static_cast<uint>(base + 10u);
    uint _e233 = local_24.inner[0];
    local_25 = static_cast<uint>(_e233);
    uint _e237 = local_24.inner[1];
    output_1[static_cast<uint>(_e237)] = static_cast<uint>(_e221);
    uint _e240 = shape_dim3_dim3_();
    type_7 _e241 = output;
    local_26 = _e241;
    uint _e247 = local_26.inner[1];
    local_26.inner[1] = _e247 + static_cast<uint>(base + 11u);
    uint _e251 = local_26.inner[0];
    local_27 = static_cast<uint>(_e251);
    uint _e255 = local_26.inner[1];
    output_1[static_cast<uint>(_e255)] = _e240;
    null_value_decltype_u0028_nullptr_u0029_decltype_u0028_nullptr_u0029_();
    type_7 _e260 = output;
    local_28 = _e260;
    uint _e266 = local_28.inner[1];
    local_28.inner[1] = _e266 + static_cast<uint>(base + 12u);
    uint _e270 = local_28.inner[0];
    local_29 = static_cast<uint>(_e270);
    uint _e274 = local_28.inner[1];
    output_1[static_cast<uint>(_e274)] = static_cast<uint>(true);
    local = 0;
    local_3 = int {};
    input_1 = type_7 {};
    input_1.inner[0] = 4u;
    input_1.inner[1] = 0u;
    type_7 _e288 = input_1;
    pointer = _e288;
    type_7 _e291 = pointer;
    local_30 = _e291;
    uint _e294 = local_30.inner[0];
    local_31 = static_cast<uint>(_e294);
    uint _e298 = local_30.inner[1];
    local_32 = static_cast<uint>(_e298);
    local = 9;
    type_7 _e302 = pointer;
    local_33 = _e302;
    uint _e305 = local_33.inner[0];
    local_34 = static_cast<uint>(_e305);
    uint _e309 = local_33.inner[1];
    local_35 = static_cast<uint>(_e309);
    int _e312 = local;
    local_3 = _e312;
    int _e314 = local_3;
    type_7 _e316 = output;
    local_36 = _e316;
    uint _e322 = local_36.inner[1];
    local_36.inner[1] = _e322 + static_cast<uint>(base + 13u);
    uint _e326 = local_36.inner[0];
    local_37 = static_cast<uint>(_e326);
    uint _e330 = local_36.inner[1];
    output_1[static_cast<uint>(_e330)] = static_cast<uint>(_e314);
    int _e333 = local;
    type_7 _e335 = output;
    local_38 = _e335;
    uint _e341 = local_38.inner[1];
    local_38.inner[1] = _e341 + static_cast<uint>(base + 14u);
    uint _e345 = local_38.inner[0];
    local_39 = static_cast<uint>(_e345);
    uint _e349 = local_38.inner[1];
    output_1[static_cast<uint>(_e349)] = static_cast<uint>(_e333);
    state = as_type<int>(as_type<uint>(static_cast<int>(lane)) + as_type<uint>(1));
    amount = int {};
    copy = int {};
    old = int {};
    amount = 2;
    int _e364 = amount;
    copy = _e364;
    int _e366 = state;
    old = _e366;
    int _e368 = copy;
    int _e369 = state;
    state = as_type<int>(as_type<uint>(_e369) + as_type<uint>(_e368));
    int _e371 = old;
    type_7 _e373 = output;
    local_40 = _e373;
    uint _e379 = local_40.inner[1];
    local_40.inner[1] = _e379 + static_cast<uint>(base + 15u);
    uint _e383 = local_40.inner[0];
    local_41 = static_cast<uint>(_e383);
    uint _e387 = local_40.inner[1];
    output_1[static_cast<uint>(_e387)] = static_cast<uint>(_e371);
    amount_1 = uint {};
    copy_1 = uint {};
    old_1 = int {};
    amount_1 = 3u;
    uint _e398 = amount_1;
    copy_1 = _e398;
    int _e400 = state;
    old_1 = _e400;
    uint _e402 = copy_1;
    int _e404 = state;
    state = as_type<int>(as_type<uint>(_e404) + as_type<uint>(static_cast<int>(_e402)));
    int _e406 = old_1;
    type_7 _e408 = output;
    local_42 = _e408;
    uint _e414 = local_42.inner[1];
    local_42.inner[1] = _e414 + static_cast<uint>(base + 16u);
    uint _e418 = local_42.inner[0];
    local_43 = static_cast<uint>(_e418);
    uint _e422 = local_42.inner[1];
    output_1[static_cast<uint>(_e422)] = static_cast<uint>(_e406);
    local_1 = false;
    if (false) {
        amount_2 = int {};
        copy_2 = int {};
        old_2 = int {};
        amount_2 = 99;
        int _e435 = amount_2;
        copy_2 = _e435;
        int _e437 = state;
        old_2 = _e437;
        int _e439 = copy_2;
        int _e440 = state;
        state = as_type<int>(as_type<uint>(_e440) + as_type<uint>(_e439));
        int _e442 = old_2;
        local_1 = _e442 != 0;
    }
    local_2 = true;
    if (true) {
    } else {
        amount_3 = int {};
        copy_3 = int {};
        old_3 = int {};
        amount_3 = 99;
        int _e455 = amount_3;
        copy_3 = _e455;
        int _e457 = state;
        old_3 = _e457;
        int _e459 = copy_3;
        int _e460 = state;
        state = as_type<int>(as_type<uint>(_e460) + as_type<uint>(_e459));
        int _e462 = old_3;
        local_2 = _e462 != 0;
    }
    index = 0;
    type_7 _e468 = input;
    int _e469 = index;
    index = as_type<int>(as_type<uint>(_e469) + as_type<uint>(1));
    local_44 = _e468;
    uint _e475 = local_44.inner[1];
    local_44.inner[1] = _e475 + static_cast<uint>(_e469);
    uint _e479 = local_44.inner[0];
    local_45 = static_cast<uint>(_e479);
    uint _e483 = local_44.inner[1];
    int _e487 = input_9[static_cast<uint>(_e483)];
    amount_4 = int {};
    copy_4 = int {};
    old_4 = int {};
    amount_4 = _e487;
    int _e495 = amount_4;
    copy_4 = _e495;
    int _e497 = state;
    old_4 = _e497;
    int _e499 = copy_4;
    int _e500 = state;
    state = as_type<int>(as_type<uint>(_e500) + as_type<uint>(_e499));
    int _e502 = state;
    type_7 _e504 = output;
    local_46 = _e504;
    uint _e510 = local_46.inner[1];
    local_46.inner[1] = _e510 + static_cast<uint>(base + 17u);
    uint _e514 = local_46.inner[0];
    local_47 = static_cast<uint>(_e514);
    uint _e518 = local_46.inner[1];
    output_1[static_cast<uint>(_e518)] = static_cast<uint>(_e502);
    int _e521 = index;
    type_7 _e523 = output;
    local_48 = _e523;
    uint _e529 = local_48.inner[1];
    local_48.inner[1] = _e529 + static_cast<uint>(base + 18u);
    uint _e533 = local_48.inner[0];
    local_49 = static_cast<uint>(_e533);
    uint _e537 = local_48.inner[1];
    output_1[static_cast<uint>(_e537)] = static_cast<uint>(_e521);
    uint _e541 = merged_unsigned_unsigned(1u);
    int _e542 = kind_1(_e541);
    type_7 _e544 = output;
    local_50 = _e544;
    uint _e550 = local_50.inner[1];
    local_50.inner[1] = _e550 + static_cast<uint>(base + 19u);
    uint _e554 = local_50.inner[0];
    local_51 = static_cast<uint>(_e554);
    uint _e558 = local_50.inner[1];
    output_1[static_cast<uint>(_e558)] = static_cast<uint>(_e542);
}
