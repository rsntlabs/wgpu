// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

struct type_1 {
    int inner[2];
};
struct QueryRecord_cuda_record_0_ {
    int value;
    type_1 pair;
};
struct type_3 {
    int inner[3];
};
struct type_4 {
    type_3 inner[2];
};
typedef uint type_6[1];
typedef int type_7[1];
struct type_9 {
    uint inner[2];
};
constant int Item_2 = 7;

int scalar_query_int(
    int unused_6,
    int value_7,
    int bytes_9
) {
    return bytes_9;
}

int own_query_3_(
    int value_8
) {
    return as_type<int>(as_type<uint>(value_8) + as_type<uint>(3));
}

int vector_query_int(
    int unused_7,
    metal::float2 item_2,
    int bytes_10,
    int element_5
) {
    metal::float2 item_3 = {};
    item_3 = item_2;
    return as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(bytes_10) * as_type<uint>(10))) + as_type<uint>(element_5));
}

int null_query_int(
    int unused_8,
    int bytes_11
) {
    return bytes_11;
}

int frozen_query_int(
    int renamed,
    metal::float2 other,
    int width
) {
    metal::float2 other_1 = {};
    other_1 = other;
    return width;
}

int shadow_query_int(
    int unused_9,
    metal::float2 Item,
    int bytes_12
) {
    metal::float2 Item_1 = {};
    Item_1 = Item;
    return bytes_12;
}

int alias_query_int(
    int unused_10,
    int Alias,
    int bytes_13
) {
    return bytes_13;
}

struct template_default_type_queriesInput {
};
kernel void template_default_type_queries(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_6& output_1 [[buffer(0)]]
, device type_7 const& input_1 [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    type_9 output = {};
    type_9 input = {};
    int value = {};
    int original = {};
    QueryRecord_cuda_record_0_ item = {};
    metal::float2 pair = {};
    type_3 row = {};
    type_4 grid = {};
    int index = {};
    uint local = {};
    int unused = {};
    int bytes = {};
    int unused_1 = {};
    type_9 value_1 = {};
    int bytes_1 = {};
    int element = {};
    int unused_2 = {};
    type_9 value_2 = {};
    int bytes_2 = {};
    int element_1 = {};
    int unused_3 = {};
    int bytes_3 = {};
    int pair_1 = {};
    int element_2 = {};
    int unused_4 = {};
    type_9 item_1 = {};
    int bytes_4 = {};
    int unused_5 = {};
    type_9 value_3 = {};
    int bytes_5 = {};
    int element_3 = {};
    type_9 value_4 = {};
    int bytes_6 = {};
    int element_4 = {};
    type_9 value_5 = {};
    int bytes_7 = {};
    int row_1 = {};
    type_9 value_6 = {};
    int bytes_8 = {};
    int row_2 = {};
    type_9 local_1 = {};
    uint local_2 = {};
    type_9 local_3 = {};
    uint local_4 = {};
    type_9 local_5 = {};
    uint local_6 = {};
    type_9 local_7 = {};
    uint local_8 = {};
    type_9 local_9 = {};
    uint local_10 = {};
    type_9 local_11 = {};
    uint local_12 = {};
    type_9 local_13 = {};
    uint local_14 = {};
    type_9 local_15 = {};
    uint local_16 = {};
    type_9 local_17 = {};
    uint local_18 = {};
    type_9 local_19 = {};
    uint local_20 = {};
    type_9 local_21 = {};
    uint local_22 = {};
    type_9 local_23 = {};
    uint local_24 = {};
    type_9 local_25 = {};
    uint local_26 = {};
    type_9 local_27 = {};
    uint local_28 = {};
    type_9 local_29 = {};
    uint local_30 = {};
    type_9 local_31 = {};
    uint local_32 = {};
    type_9 local_33 = {};
    uint local_34 = {};
    type_9 local_35 = {};
    uint local_36 = {};
    type_9 local_37 = {};
    uint local_38 = {};
    type_9 local_39 = {};
    uint local_40 = {};
    output = type_9 {};
    output.inner[0] = 2u;
    output.inner[1] = 0u;
    input = type_9 {};
    input.inner[0] = 3u;
    input.inner[1] = 0u;
    uint lane = threadIdx.x;
    uint base = 4u + (lane * 19u);
    value = as_type<int>(as_type<uint>(static_cast<int>(lane)) + as_type<uint>(1));
    original = 99;
    item.value = 1;
    item.pair.inner[0] = 2;
    item.pair.inner[1] = 3;
    pair = metal::float2(1.0, 2.0);
    row.inner[0] = 1;
    row.inner[1] = 2;
    row.inner[2] = 3;
    grid.inner[0].inner[0] = 4;
    grid.inner[0].inner[1] = 5;
    grid.inner[0].inner[2] = 6;
    grid.inner[1].inner[0] = 7;
    grid.inner[1].inner[1] = 8;
    grid.inner[1].inner[2] = 9;
    int _e58 = value;
    value = as_type<int>(as_type<uint>(_e58) + as_type<uint>(1));
    int _e63 = scalar_query_int(1, _e58, 4);
    type_9 _e66 = output;
    local_1 = _e66;
    uint _e69 = local_1.inner[1];
    local_1.inner[1] = _e69 + base;
    uint _e73 = local_1.inner[0];
    local_2 = static_cast<uint>(_e73);
    uint _e77 = local_1.inner[1];
    output_1[static_cast<uint>(_e77)] = static_cast<uint>(_e63);
    int _e81 = value;
    value = as_type<int>(as_type<uint>(_e81) + as_type<uint>(1));
    int _e86 = scalar_query_int(1, _e81, 9);
    type_9 _e88 = output;
    local_3 = _e88;
    uint _e94 = local_3.inner[1];
    local_3.inner[1] = _e94 + static_cast<uint>(base + 1u);
    uint _e98 = local_3.inner[0];
    local_4 = static_cast<uint>(_e98);
    uint _e102 = local_3.inner[1];
    output_1[static_cast<uint>(_e102)] = static_cast<uint>(_e86);
    int _e105 = value;
    type_9 _e107 = output;
    local_5 = _e107;
    uint _e113 = local_5.inner[1];
    local_5.inner[1] = _e113 + static_cast<uint>(base + 2u);
    uint _e117 = local_5.inner[0];
    local_6 = static_cast<uint>(_e117);
    uint _e121 = local_5.inner[1];
    output_1[static_cast<uint>(_e121)] = static_cast<uint>(_e105);
    int _e125 = own_query_3_(4);
    type_9 _e127 = output;
    local_7 = _e127;
    uint _e133 = local_7.inner[1];
    local_7.inner[1] = _e133 + static_cast<uint>(base + 3u);
    uint _e137 = local_7.inner[0];
    local_8 = static_cast<uint>(_e137);
    uint _e141 = local_7.inner[1];
    output_1[static_cast<uint>(_e141)] = static_cast<uint>(_e125);
    unused = int {};
    bytes = int {};
    unused = 1;
    bytes = 4;
    int _e152 = bytes;
    type_9 _e154 = output;
    local_9 = _e154;
    uint _e160 = local_9.inner[1];
    local_9.inner[1] = _e160 + static_cast<uint>(base + 4u);
    uint _e164 = local_9.inner[0];
    local_10 = static_cast<uint>(_e164);
    uint _e168 = local_9.inner[1];
    output_1[static_cast<uint>(_e168)] = static_cast<uint>(_e152);
    type_9 _e172 = input;
    unused_1 = int {};
    bytes_1 = int {};
    element = int {};
    unused_1 = 1;
    value_1 = _e172;
    bytes_1 = 8;
    element = 4;
    int _e186 = bytes_1;
    int _e189 = element;
    type_9 _e192 = output;
    local_11 = _e192;
    uint _e198 = local_11.inner[1];
    local_11.inner[1] = _e198 + static_cast<uint>(base + 5u);
    uint _e202 = local_11.inner[0];
    local_12 = static_cast<uint>(_e202);
    uint _e206 = local_11.inner[1];
    output_1[static_cast<uint>(_e206)] = static_cast<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e186) * as_type<uint>(100))) + as_type<uint>(_e189)));
    type_9 _e209 = input;
    unused_2 = int {};
    bytes_2 = int {};
    element_1 = int {};
    unused_2 = 1;
    value_2 = _e209;
    bytes_2 = 8;
    element_1 = 4;
    int _e223 = bytes_2;
    int _e226 = element_1;
    type_9 _e229 = output;
    local_13 = _e229;
    uint _e235 = local_13.inner[1];
    local_13.inner[1] = _e235 + static_cast<uint>(base + 6u);
    uint _e239 = local_13.inner[0];
    local_14 = static_cast<uint>(_e239);
    uint _e243 = local_13.inner[1];
    output_1[static_cast<uint>(_e243)] = static_cast<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e223) * as_type<uint>(100))) + as_type<uint>(_e226)));
    unused_3 = int {};
    bytes_3 = int {};
    pair_1 = int {};
    element_2 = int {};
    unused_3 = 1;
    bytes_3 = 12;
    pair_1 = 8;
    element_2 = 4;
    int _e262 = bytes_3;
    int _e265 = pair_1;
    int _e269 = element_2;
    type_9 _e272 = output;
    local_15 = _e272;
    uint _e278 = local_15.inner[1];
    local_15.inner[1] = _e278 + static_cast<uint>(base + 7u);
    uint _e282 = local_15.inner[0];
    local_16 = static_cast<uint>(_e282);
    uint _e286 = local_15.inner[1];
    output_1[static_cast<uint>(_e286)] = static_cast<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e262) * as_type<uint>(100))) + as_type<uint>(as_type<int>(as_type<uint>(_e265) * as_type<uint>(10))))) + as_type<uint>(_e269)));
    metal::float2 _e289 = pair;
    int _e293 = vector_query_int(1, _e289, 8, 4);
    type_9 _e295 = output;
    local_17 = _e295;
    uint _e301 = local_17.inner[1];
    local_17.inner[1] = _e301 + static_cast<uint>(base + 8u);
    uint _e305 = local_17.inner[0];
    local_18 = static_cast<uint>(_e305);
    uint _e309 = local_17.inner[1];
    output_1[static_cast<uint>(_e309)] = static_cast<uint>(_e293);
    unused_4 = int {};
    bytes_4 = int {};
    unused_4 = 1;
    item_1 = type_9 {};
    item_1.inner[0] = 4u;
    item_1.inner[1] = 0u;
    bytes_4 = 8;
    int _e326 = bytes_4;
    type_9 _e328 = output;
    local_19 = _e328;
    uint _e334 = local_19.inner[1];
    local_19.inner[1] = _e334 + static_cast<uint>(base + 9u);
    uint _e338 = local_19.inner[0];
    local_20 = static_cast<uint>(_e338);
    uint _e342 = local_19.inner[1];
    output_1[static_cast<uint>(_e342)] = static_cast<uint>(_e326);
    int _e347 = null_query_int(1, 8);
    type_9 _e349 = output;
    local_21 = _e349;
    uint _e355 = local_21.inner[1];
    local_21.inner[1] = _e355 + static_cast<uint>(base + 10u);
    uint _e359 = local_21.inner[0];
    local_22 = static_cast<uint>(_e359);
    uint _e363 = local_21.inner[1];
    output_1[static_cast<uint>(_e363)] = static_cast<uint>(_e347);
    metal::float2 _e366 = pair;
    int _e369 = frozen_query_int(1, _e366, 8);
    type_9 _e371 = output;
    local_23 = _e371;
    uint _e377 = local_23.inner[1];
    local_23.inner[1] = _e377 + static_cast<uint>(base + 11u);
    uint _e381 = local_23.inner[0];
    local_24 = static_cast<uint>(_e381);
    uint _e385 = local_23.inner[1];
    output_1[static_cast<uint>(_e385)] = static_cast<uint>(_e369);
    metal::float2 _e388 = pair;
    int _e391 = shadow_query_int(1, _e388, 8);
    type_9 _e393 = output;
    local_25 = _e393;
    uint _e399 = local_25.inner[1];
    local_25.inner[1] = _e399 + static_cast<uint>(base + 12u);
    uint _e403 = local_25.inner[0];
    local_26 = static_cast<uint>(_e403);
    uint _e407 = local_25.inner[1];
    output_1[static_cast<uint>(_e407)] = static_cast<uint>(_e391);
    int _e413 = alias_query_int(1, 9, 4);
    type_9 _e415 = output;
    local_27 = _e415;
    uint _e421 = local_27.inner[1];
    local_27.inner[1] = _e421 + static_cast<uint>(base + 13u);
    uint _e425 = local_27.inner[0];
    local_28 = static_cast<uint>(_e425);
    uint _e429 = local_27.inner[1];
    output_1[static_cast<uint>(_e429)] = static_cast<uint>(_e413);
    index = 0;
    type_9 _e434 = input;
    int _e435 = index;
    index = as_type<int>(as_type<uint>(_e435) + as_type<uint>(1));
    unused_5 = int {};
    bytes_5 = int {};
    element_3 = int {};
    unused_5 = 1;
    value_3 = _e434;
    uint _e449 = value_3.inner[1];
    value_3.inner[1] = _e449 + static_cast<uint>(_e435);
    bytes_5 = 8;
    element_3 = 4;
    int _e456 = bytes_5;
    int _e459 = element_3;
    type_9 _e462 = output;
    local_29 = _e462;
    uint _e468 = local_29.inner[1];
    local_29.inner[1] = _e468 + static_cast<uint>(base + 14u);
    uint _e472 = local_29.inner[0];
    local_30 = static_cast<uint>(_e472);
    uint _e476 = local_29.inner[1];
    output_1[static_cast<uint>(_e476)] = static_cast<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e456) * as_type<uint>(100))) + as_type<uint>(_e459)));
    type_9 _e479 = input;
    local = static_cast<uint>(0);
    int _e483 = index;
    local_31 = _e479;
    uint _e485 = local;
    uint _e487 = local_31.inner[1];
    local_31.inner[1] = _e487 + _e485;
    uint _e491 = local_31.inner[0];
    local_32 = static_cast<uint>(_e491);
    uint _e495 = local_31.inner[1];
    int _e499 = input_1[static_cast<uint>(_e495)];
    type_9 _e502 = output;
    local_33 = _e502;
    uint _e508 = local_33.inner[1];
    local_33.inner[1] = _e508 + static_cast<uint>(base + 15u);
    uint _e512 = local_33.inner[0];
    local_34 = static_cast<uint>(_e512);
    uint _e516 = local_33.inner[1];
    output_1[static_cast<uint>(_e516)] = static_cast<uint>(as_type<int>(as_type<uint>(_e483) + as_type<uint>(_e499)));
    bytes_6 = int {};
    element_4 = int {};
    value_4 = type_9 {};
    value_4.inner[0] = 5u;
    value_4.inner[1] = 0u;
    bytes_6 = 8;
    element_4 = 4;
    int _e533 = bytes_6;
    int _e534 = element_4;
    type_9 _e539 = output;
    local_35 = _e539;
    uint _e545 = local_35.inner[1];
    local_35.inner[1] = _e545 + static_cast<uint>(base + 16u);
    uint _e549 = local_35.inner[0];
    local_36 = static_cast<uint>(_e549);
    uint _e553 = local_35.inner[1];
    output_1[static_cast<uint>(_e553)] = static_cast<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e533) + as_type<uint>(_e534))) + as_type<uint>(0)));
    bytes_7 = int {};
    row_1 = int {};
    value_5 = type_9 {};
    value_5.inner[0] = 6u;
    value_5.inner[1] = 0u;
    bytes_7 = 8;
    row_1 = 12;
    int _e570 = bytes_7;
    int _e571 = row_1;
    type_9 _e576 = output;
    local_37 = _e576;
    uint _e582 = local_37.inner[1];
    local_37.inner[1] = _e582 + static_cast<uint>(base + 17u);
    uint _e586 = local_37.inner[0];
    local_38 = static_cast<uint>(_e586);
    uint _e590 = local_37.inner[1];
    output_1[static_cast<uint>(_e590)] = static_cast<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e570) + as_type<uint>(_e571))) + as_type<uint>(0)));
    bytes_8 = int {};
    row_2 = int {};
    value_6 = type_9 {};
    value_6.inner[0] = 7u;
    value_6.inner[1] = 0u;
    bytes_8 = 8;
    row_2 = 12;
    int _e607 = bytes_8;
    int _e608 = row_2;
    type_9 _e613 = output;
    local_39 = _e613;
    uint _e619 = local_39.inner[1];
    local_39.inner[1] = _e619 + static_cast<uint>(base + 18u);
    uint _e623 = local_39.inner[0];
    local_40 = static_cast<uint>(_e623);
    uint _e627 = local_39.inner[1];
    output_1[static_cast<uint>(_e627)] = static_cast<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e607) + as_type<uint>(_e608))) + as_type<uint>(0)));
}
