// language: metal2.4
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

struct type_1 {
    int inner[3];
};
typedef type_1 type_2[1];
typedef uint type_4[1];
struct type_5 {
    uint value;
    char _pad1[12];
};
struct type_7 {
    int inner[1];
};
struct type_8 {
    int inner[2];
};
struct type_9 {
    type_1 inner[2];
};
struct type_10 {
    uint inner[2];
};

struct incomplete_array_aliasesInput {
};
[[max_total_threads_per_threadgroup(4)]] kernel void incomplete_array_aliases(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_2 const& input_1 [[buffer(0)]]
, device type_4& output_1 [[buffer(1)]]
, constant type_5& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_10 input = {};
    type_10 output = {};
    int value = {};
    type_7 first = {};
    type_8 second = {};
    type_1 third = {};
    type_8 frozen = {};
    type_9 rows = {};
    uint local = {};
    uint local_1 = {};
    type_10 values = {};
    uint index = {};
    uint local_2 = {};
    int local_3 = {};
    type_10 values_1 = {};
    uint index_1 = {};
    uint local_4 = {};
    int local_5 = {};
    type_10 local_6 = {};
    uint local_7 = {};
    type_10 local_8 = {};
    uint local_9 = {};
    type_10 local_10 = {};
    uint local_11 = {};
    type_10 local_12 = {};
    uint local_13 = {};
    type_10 local_14 = {};
    uint local_15 = {};
    type_10 local_16 = {};
    uint local_17 = {};
    type_10 local_18 = {};
    uint local_19 = {};
    type_10 local_20 = {};
    uint local_21 = {};
    type_10 local_22 = {};
    uint local_23 = {};
    type_10 local_24 = {};
    uint local_25 = {};
    type_10 local_26 = {};
    uint local_27 = {};
    type_10 local_28 = {};
    uint local_29 = {};
    type_10 local_30 = {};
    uint local_31 = {};
    type_10 local_32 = {};
    uint local_33 = {};
    type_10 local_34 = {};
    uint local_35 = {};
    type_10 local_36 = {};
    uint local_37 = {};
    type_10 local_38 = {};
    uint local_39 = {};
    type_10 local_40 = {};
    uint local_41 = {};
    type_10 local_42 = {};
    uint local_43 = {};
    input = type_10 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    output = type_10 {};
    output.inner[0] = 3u;
    output.inner[1] = 0u;
    uint count_1 = count.value;
    uint index_2 = (blockIdx.x * 4u) + threadIdx.x;
    if (index_2 >= count_1) {
        return;
    }
    type_10 _e24 = input;
    local_6 = _e24;
    uint _e29 = local_6.inner[1];
    local_6.inner[1] = _e29 + index_2;
    uint _e33 = local_6.inner[0];
    local_7 = static_cast<uint>(_e33);
    uint _e37 = local_6.inner[1];
    int _e42 = input_1[static_cast<uint>(_e37)].inner[static_cast<uint>(0)];
    value = _e42 & 255;
    int _e48 = value;
    first.inner[0] = _e48;
    int _e51 = value;
    second.inner[0] = _e51;
    int _e53 = value;
    second.inner[1] = as_type<int>(as_type<uint>(_e53) + as_type<uint>(1));
    int _e58 = value;
    third.inner[0] = _e58;
    int _e60 = value;
    third.inner[1] = as_type<int>(as_type<uint>(_e60) + as_type<uint>(1));
    int _e64 = value;
    third.inner[2] = as_type<int>(as_type<uint>(_e64) + as_type<uint>(2));
    int _e69 = value;
    frozen.inner[0] = as_type<int>(as_type<uint>(_e69) + as_type<uint>(3));
    int _e73 = value;
    frozen.inner[1] = as_type<int>(as_type<uint>(_e73) + as_type<uint>(4));
    int _e79 = value;
    rows.inner[0].inner[0] = as_type<int>(as_type<uint>(_e79) + as_type<uint>(5));
    local = 1u;
    uint2 loop_bound = uint2(4294967295u);
    bool loop_init = true;
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        if (!loop_init) {
            uint _e89 = local;
            local = _e89 + 1u;
        }
        loop_init = false;
        uint _e84 = local;
        if (_e84 >= 3u) {
            break;
        }
        rows.inner[0].inner[_e84] = int {};
    }
    int _e94 = value;
    rows.inner[1].inner[0] = as_type<int>(as_type<uint>(_e94) + as_type<uint>(6));
    int _e98 = value;
    rows.inner[1].inner[1] = as_type<int>(as_type<uint>(_e98) + as_type<uint>(7));
    local_1 = 2u;
    uint2 loop_bound_1 = uint2(4294967295u);
    bool loop_init_1 = true;
    while(true) {
        if (metal::all(loop_bound_1 == uint2(0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        if (!loop_init_1) {
            uint _e108 = local_1;
            local_1 = _e108 + 1u;
        }
        loop_init_1 = false;
        uint _e103 = local_1;
        if (_e103 >= 3u) {
            break;
        }
        rows.inner[1].inner[_e103] = int {};
    }
    value = 0;
    uint base = (index_2 + 1u) * 16u;
    int _e118 = first.inner[0];
    type_10 _e121 = output;
    local_8 = _e121;
    uint _e124 = local_8.inner[1];
    local_8.inner[1] = _e124 + base;
    uint _e128 = local_8.inner[0];
    local_9 = static_cast<uint>(_e128);
    uint _e132 = local_8.inner[1];
    output_1[static_cast<uint>(_e132)] = static_cast<uint>(_e118);
    int _e138 = second.inner[0];
    type_10 _e140 = output;
    local_10 = _e140;
    uint _e146 = local_10.inner[1];
    local_10.inner[1] = _e146 + static_cast<uint>(base + 1u);
    uint _e150 = local_10.inner[0];
    local_11 = static_cast<uint>(_e150);
    uint _e154 = local_10.inner[1];
    output_1[static_cast<uint>(_e154)] = static_cast<uint>(_e138);
    int _e159 = second.inner[1];
    type_10 _e161 = output;
    local_12 = _e161;
    uint _e167 = local_12.inner[1];
    local_12.inner[1] = _e167 + static_cast<uint>(base + 2u);
    uint _e171 = local_12.inner[0];
    local_13 = static_cast<uint>(_e171);
    uint _e175 = local_12.inner[1];
    output_1[static_cast<uint>(_e175)] = static_cast<uint>(_e159);
    int _e180 = third.inner[0];
    type_10 _e182 = output;
    local_14 = _e182;
    uint _e188 = local_14.inner[1];
    local_14.inner[1] = _e188 + static_cast<uint>(base + 3u);
    uint _e192 = local_14.inner[0];
    local_15 = static_cast<uint>(_e192);
    uint _e196 = local_14.inner[1];
    output_1[static_cast<uint>(_e196)] = static_cast<uint>(_e180);
    int _e201 = third.inner[1];
    type_10 _e203 = output;
    local_16 = _e203;
    uint _e209 = local_16.inner[1];
    local_16.inner[1] = _e209 + static_cast<uint>(base + 4u);
    uint _e213 = local_16.inner[0];
    local_17 = static_cast<uint>(_e213);
    uint _e217 = local_16.inner[1];
    output_1[static_cast<uint>(_e217)] = static_cast<uint>(_e201);
    int _e222 = third.inner[2];
    type_10 _e224 = output;
    local_18 = _e224;
    uint _e230 = local_18.inner[1];
    local_18.inner[1] = _e230 + static_cast<uint>(base + 5u);
    uint _e234 = local_18.inner[0];
    local_19 = static_cast<uint>(_e234);
    uint _e238 = local_18.inner[1];
    output_1[static_cast<uint>(_e238)] = static_cast<uint>(_e222);
    int _e243 = frozen.inner[0];
    type_10 _e245 = output;
    local_20 = _e245;
    uint _e251 = local_20.inner[1];
    local_20.inner[1] = _e251 + static_cast<uint>(base + 6u);
    uint _e255 = local_20.inner[0];
    local_21 = static_cast<uint>(_e255);
    uint _e259 = local_20.inner[1];
    output_1[static_cast<uint>(_e259)] = static_cast<uint>(_e243);
    int _e264 = frozen.inner[1];
    type_10 _e266 = output;
    local_22 = _e266;
    uint _e272 = local_22.inner[1];
    local_22.inner[1] = _e272 + static_cast<uint>(base + 7u);
    uint _e276 = local_22.inner[0];
    local_23 = static_cast<uint>(_e276);
    uint _e280 = local_22.inner[1];
    output_1[static_cast<uint>(_e280)] = static_cast<uint>(_e264);
    int _e287 = rows.inner[0].inner[0];
    type_10 _e289 = output;
    local_24 = _e289;
    uint _e295 = local_24.inner[1];
    local_24.inner[1] = _e295 + static_cast<uint>(base + 8u);
    uint _e299 = local_24.inner[0];
    local_25 = static_cast<uint>(_e299);
    uint _e303 = local_24.inner[1];
    output_1[static_cast<uint>(_e303)] = static_cast<uint>(_e287);
    int _e310 = rows.inner[0].inner[1];
    type_10 _e312 = output;
    local_26 = _e312;
    uint _e318 = local_26.inner[1];
    local_26.inner[1] = _e318 + static_cast<uint>(base + 9u);
    uint _e322 = local_26.inner[0];
    local_27 = static_cast<uint>(_e322);
    uint _e326 = local_26.inner[1];
    output_1[static_cast<uint>(_e326)] = static_cast<uint>(_e310);
    int _e333 = rows.inner[0].inner[2];
    type_10 _e335 = output;
    local_28 = _e335;
    uint _e341 = local_28.inner[1];
    local_28.inner[1] = _e341 + static_cast<uint>(base + 10u);
    uint _e345 = local_28.inner[0];
    local_29 = static_cast<uint>(_e345);
    uint _e349 = local_28.inner[1];
    output_1[static_cast<uint>(_e349)] = static_cast<uint>(_e333);
    int _e356 = rows.inner[1].inner[0];
    type_10 _e358 = output;
    local_30 = _e358;
    uint _e364 = local_30.inner[1];
    local_30.inner[1] = _e364 + static_cast<uint>(base + 11u);
    uint _e368 = local_30.inner[0];
    local_31 = static_cast<uint>(_e368);
    uint _e372 = local_30.inner[1];
    output_1[static_cast<uint>(_e372)] = static_cast<uint>(_e356);
    int _e379 = rows.inner[1].inner[1];
    type_10 _e381 = output;
    local_32 = _e381;
    uint _e387 = local_32.inner[1];
    local_32.inner[1] = _e387 + static_cast<uint>(base + 12u);
    uint _e391 = local_32.inner[0];
    local_33 = static_cast<uint>(_e391);
    uint _e395 = local_32.inner[1];
    output_1[static_cast<uint>(_e395)] = static_cast<uint>(_e379);
    int _e402 = rows.inner[1].inner[2];
    type_10 _e404 = output;
    local_34 = _e404;
    uint _e410 = local_34.inner[1];
    local_34.inner[1] = _e410 + static_cast<uint>(base + 13u);
    uint _e414 = local_34.inner[0];
    local_35 = static_cast<uint>(_e414);
    uint _e418 = local_34.inner[1];
    output_1[static_cast<uint>(_e418)] = static_cast<uint>(_e402);
    index = uint {};
    local_2 = uint {};
    local_3 = int {};
    values = type_10 {};
    values.inner[0] = 4u;
    values.inner[1] = 0u;
    index = static_cast<uint>(0);
    type_10 _e437 = values;
    uint _e438 = index;
    local_2 = _e438;
    local_36 = _e437;
    uint _e441 = local_2;
    uint _e443 = local_36.inner[1];
    local_36.inner[1] = _e443 + _e441;
    uint _e447 = local_36.inner[0];
    local_37 = static_cast<uint>(_e447);
    uint _e451 = local_36.inner[1];
    int _e454 = first.inner[static_cast<uint>(_e451)];
    local_3 = _e454;
    int _e456 = local_3;
    type_10 _e458 = output;
    local_38 = _e458;
    uint _e464 = local_38.inner[1];
    local_38.inner[1] = _e464 + static_cast<uint>(base + 14u);
    uint _e468 = local_38.inner[0];
    local_39 = static_cast<uint>(_e468);
    uint _e472 = local_38.inner[1];
    output_1[static_cast<uint>(_e472)] = static_cast<uint>(_e456);
    index_1 = uint {};
    local_4 = uint {};
    local_5 = int {};
    values_1 = type_10 {};
    values_1.inner[0] = 5u;
    values_1.inner[1] = 0u;
    index_1 = static_cast<uint>(2);
    type_10 _e491 = values_1;
    uint _e492 = index_1;
    local_4 = _e492;
    local_40 = _e491;
    uint _e495 = local_4;
    uint _e497 = local_40.inner[1];
    local_40.inner[1] = _e497 + _e495;
    uint _e501 = local_40.inner[0];
    local_41 = static_cast<uint>(_e501);
    uint _e505 = local_40.inner[1];
    int _e508 = third.inner[static_cast<uint>(_e505)];
    local_5 = _e508;
    int _e510 = local_5;
    type_10 _e512 = output;
    local_42 = _e512;
    uint _e518 = local_42.inner[1];
    local_42.inner[1] = _e518 + static_cast<uint>(base + 15u);
    uint _e522 = local_42.inner[0];
    local_43 = static_cast<uint>(_e522);
    uint _e526 = local_42.inner[1];
    output_1[static_cast<uint>(_e526)] = static_cast<uint>(_e510);
}
