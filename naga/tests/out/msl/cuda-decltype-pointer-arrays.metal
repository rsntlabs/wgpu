// language: metal1.0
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
struct Record_cuda_record_0_ {
    int x;
    int y;
};
typedef int type_3[1];
typedef uint type_4[1];
struct type_6 {
    int inner[2];
};
struct type_7 {
    type_1 inner[2];
};
struct int1_ {
    int x;
};
struct type_8 {
    int1_ inner[2];
};
struct float3_ {
    float x;
    float y;
    float z;
};
struct type_10 {
    float3_ inner[2];
};
struct type_11 {
    Record_cuda_record_0_ inner[2];
};
struct type_12 {
    uint inner[2];
};
uint naga_f2u32(float value) {
    return static_cast<uint>(metal::clamp(value, 0.0, 4294967000.0));
}


struct decltype_pointer_arraysInput {
};
kernel void decltype_pointer_arrays(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_3 const& input_1 [[buffer(0)]]
, device type_4& output_1 [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    type_12 input = {};
    type_12 output = {};
    int local = {};
    type_12 pointer = {};
    type_12 copy = {};
    type_12 fixed = {};
    type_12 fixed_copy = {};
    type_12 readonly = {};
    uint local_1 = {};
    int cursor = {};
    type_6 values = {};
    type_12 selected = {};
    type_12 alias = {};
    type_1 row = {};
    type_1 fresh_row = {};
    uint RowBytes = {};
    type_7 grid = {};
    uint local_2 = {};
    uint local_3 = {};
    type_7 fresh_grid = {};
    uint local_4 = {};
    uint local_5 = {};
    uint GridBytes = {};
    type_8 ones = {};
    type_8 fresh_ones = {};
    int1_ local_6 = {};
    uint OneBytes = {};
    type_10 triples = {};
    type_10 fresh_triples = {};
    float3_ local_7 = {};
    uint TripleBytes = {};
    type_11 records = {};
    type_11 fresh_records = {};
    Record_cuda_record_0_ local_8 = {};
    uint RecordBytes = {};
    type_6 constants = {};
    type_6 fresh_constants = {};
    type_12 grid_1 = {};
    type_12 copy_1 = {};
    uint Shape = {};
    type_12 local_9 = {};
    uint local_10 = {};
    type_12 local_11 = {};
    uint local_12 = {};
    uint local_13 = {};
    type_12 local_14 = {};
    uint local_15 = {};
    uint local_16 = {};
    type_12 local_17 = {};
    uint local_18 = {};
    type_12 local_19 = {};
    type_12 local_20 = {};
    uint local_21 = {};
    type_12 local_22 = {};
    uint local_23 = {};
    type_12 local_24 = {};
    uint local_25 = {};
    type_12 local_26 = {};
    uint local_27 = {};
    type_12 local_28 = {};
    uint local_29 = {};
    type_12 local_30 = {};
    uint local_31 = {};
    type_12 local_32 = {};
    uint local_33 = {};
    type_12 local_34 = {};
    uint local_35 = {};
    type_12 local_36 = {};
    uint local_37 = {};
    type_12 local_38 = {};
    uint local_39 = {};
    type_12 local_40 = {};
    uint local_41 = {};
    type_12 local_42 = {};
    uint local_43 = {};
    type_12 local_44 = {};
    uint local_45 = {};
    type_12 local_46 = {};
    uint local_47 = {};
    type_12 local_48 = {};
    uint local_49 = {};
    type_12 local_50 = {};
    uint local_51 = {};
    type_12 local_52 = {};
    uint local_53 = {};
    type_12 local_54 = {};
    uint local_55 = {};
    input = type_12 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    output = type_12 {};
    output.inner[0] = 3u;
    output.inner[1] = 0u;
    uint lane = threadIdx.x;
    uint base = 4u + (lane * 16u);
    type_12 _e19 = input;
    local_9 = _e19;
    uint _e22 = local_9.inner[1];
    local_9.inner[1] = _e22 + lane;
    uint _e26 = local_9.inner[0];
    local_10 = static_cast<uint>(_e26);
    uint _e30 = local_9.inner[1];
    int _e34 = input_1[static_cast<uint>(_e30)];
    local = _e34;
    pointer = type_12 {};
    pointer.inner[0] = 4u;
    pointer.inner[1] = 0u;
    type_12 _e43 = pointer;
    copy = _e43;
    type_12 _e46 = copy;
    local_11 = _e46;
    uint _e49 = local_11.inner[0];
    local_12 = static_cast<uint>(_e49);
    uint _e53 = local_11.inner[1];
    local_13 = static_cast<uint>(_e53);
    int _e56 = local;
    local = as_type<int>(as_type<uint>(_e56) + as_type<uint>(2));
    fixed = type_12 {};
    fixed.inner[0] = 4u;
    fixed.inner[1] = 0u;
    fixed_copy = type_12 {};
    fixed_copy.inner[0] = 4u;
    fixed_copy.inner[1] = 0u;
    type_12 _e72 = fixed_copy;
    local_14 = _e72;
    uint _e75 = local_14.inner[0];
    local_15 = static_cast<uint>(_e75);
    uint _e79 = local_14.inner[1];
    local_16 = static_cast<uint>(_e79);
    int _e82 = local;
    local = as_type<int>(as_type<uint>(_e82) + as_type<uint>(3));
    int _e85 = local;
    type_12 _e88 = output;
    local_17 = _e88;
    uint _e91 = local_17.inner[1];
    local_17.inner[1] = _e91 + base;
    uint _e95 = local_17.inner[0];
    local_18 = static_cast<uint>(_e95);
    uint _e99 = local_17.inner[1];
    output_1[static_cast<uint>(_e99)] = static_cast<uint>(_e85);
    type_12 _e103 = input;
    readonly = _e103;
    uint _e106 = readonly.inner[1];
    readonly.inner[1] = _e106 + lane;
    type_12 _e109 = input;
    local_1 = static_cast<uint>(1u);
    uint _e115 = local_19.inner[1];
    local_19.inner[1] = _e115 + lane;
    uint _e118 = local_1;
    uint _e120 = local_19.inner[1];
    local_19.inner[1] = _e120 + _e118;
    readonly = _e109;
    type_12 _e124 = readonly;
    local_20 = _e124;
    uint _e127 = local_20.inner[0];
    local_21 = static_cast<uint>(_e127);
    uint _e131 = local_20.inner[1];
    int _e134 = input_1[static_cast<uint>(_e131)];
    type_12 _e136 = output;
    local_22 = _e136;
    uint _e142 = local_22.inner[1];
    local_22.inner[1] = _e142 + static_cast<uint>(base + 1u);
    uint _e146 = local_22.inner[0];
    local_23 = static_cast<uint>(_e146);
    uint _e150 = local_22.inner[1];
    output_1[static_cast<uint>(_e150)] = static_cast<uint>(_e134);
    cursor = 0;
    type_12 _e157 = input;
    local_24 = _e157;
    uint _e160 = local_24.inner[1];
    local_24.inner[1] = _e160 + lane;
    uint _e164 = local_24.inner[0];
    local_25 = static_cast<uint>(_e164);
    uint _e168 = local_24.inner[1];
    int _e171 = input_1[static_cast<uint>(_e168)];
    values.inner[0] = _e171;
    values.inner[1] = 10;
    int _e174 = cursor;
    cursor = as_type<int>(as_type<uint>(_e174) + as_type<uint>(1));
    selected = type_12 {};
    selected.inner[0] = 5u;
    selected.inner[1] = 0u;
    uint _e185 = selected.inner[1];
    selected.inner[1] = _e185 + static_cast<uint>(_e174);
    type_12 _e189 = selected;
    alias = _e189;
    type_12 _e192 = alias;
    local_26 = _e192;
    uint _e195 = local_26.inner[0];
    local_27 = static_cast<uint>(_e195);
    uint _e199 = local_26.inner[1];
    uint _e200 = static_cast<uint>(_e199);
    int _e202 = values.inner[_e200];
    values.inner[_e200] = as_type<int>(as_type<uint>(_e202) + as_type<uint>(7));
    int _e206 = cursor;
    type_12 _e208 = output;
    local_28 = _e208;
    uint _e214 = local_28.inner[1];
    local_28.inner[1] = _e214 + static_cast<uint>(base + 2u);
    uint _e218 = local_28.inner[0];
    local_29 = static_cast<uint>(_e218);
    uint _e222 = local_28.inner[1];
    output_1[static_cast<uint>(_e222)] = static_cast<uint>(_e206);
    int _e227 = values.inner[0];
    type_12 _e229 = output;
    local_30 = _e229;
    uint _e235 = local_30.inner[1];
    local_30.inner[1] = _e235 + static_cast<uint>(base + 3u);
    uint _e239 = local_30.inner[0];
    local_31 = static_cast<uint>(_e239);
    uint _e243 = local_30.inner[1];
    output_1[static_cast<uint>(_e243)] = static_cast<uint>(_e227);
    row.inner[0] = 1;
    row.inner[1] = 2;
    row.inner[2] = 3;
    fresh_row.inner[0] = 4;
    fresh_row.inner[1] = 5;
    fresh_row.inner[2] = 6;
    int _e262 = fresh_row.inner[1];
    type_12 _e264 = output;
    local_32 = _e264;
    uint _e270 = local_32.inner[1];
    local_32.inner[1] = _e270 + static_cast<uint>(base + 4u);
    uint _e274 = local_32.inner[0];
    local_33 = static_cast<uint>(_e274);
    uint _e278 = local_32.inner[1];
    output_1[static_cast<uint>(_e278)] = static_cast<uint>(_e262);
    RowBytes = 12u;
    uint _e283 = RowBytes;
    type_12 _e284 = output;
    local_34 = _e284;
    uint _e290 = local_34.inner[1];
    local_34.inner[1] = _e290 + static_cast<uint>(base + 5u);
    uint _e294 = local_34.inner[0];
    local_35 = static_cast<uint>(_e294);
    uint _e298 = local_34.inner[1];
    output_1[static_cast<uint>(_e298)] = _e283;
    local_2 = 0u;
    uint2 loop_bound = uint2(4294967295u);
    bool loop_init = true;
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        if (!loop_init) {
            uint _e318 = local_2;
            local_2 = _e318 + 1u;
        }
        loop_init = false;
        uint _e303 = local_2;
        if (_e303 >= 2u) {
            break;
        }
        local_3 = 0u;
        uint2 loop_bound_1 = uint2(4294967295u);
        bool loop_init_1 = true;
        while(true) {
            if (metal::all(loop_bound_1 == uint2(0u))) { break; }
            loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
            if (!loop_init_1) {
                uint _e315 = local_3;
                local_3 = _e315 + 1u;
            }
            loop_init_1 = false;
            uint _e310 = local_3;
            if (_e310 >= 3u) {
                break;
            }
            grid.inner[_e303].inner[_e310] = int {};
        }
    }
    local_4 = 0u;
    uint2 loop_bound_2 = uint2(4294967295u);
    bool loop_init_2 = true;
    while(true) {
        if (metal::all(loop_bound_2 == uint2(0u))) { break; }
        loop_bound_2 -= uint2(loop_bound_2.y == 0u, 1u);
        if (!loop_init_2) {
            uint _e338 = local_4;
            local_4 = _e338 + 1u;
        }
        loop_init_2 = false;
        uint _e323 = local_4;
        if (_e323 >= 2u) {
            break;
        }
        local_5 = 0u;
        uint2 loop_bound_3 = uint2(4294967295u);
        bool loop_init_3 = true;
        while(true) {
            if (metal::all(loop_bound_3 == uint2(0u))) { break; }
            loop_bound_3 -= uint2(loop_bound_3.y == 0u, 1u);
            if (!loop_init_3) {
                uint _e335 = local_5;
                local_5 = _e335 + 1u;
            }
            loop_init_3 = false;
            uint _e330 = local_5;
            if (_e330 >= 3u) {
                break;
            }
            fresh_grid.inner[_e323].inner[_e330] = int {};
        }
    }
    int _e341 = local;
    fresh_grid.inner[1].inner[2] = _e341;
    int _e351 = fresh_grid.inner[1].inner[2];
    type_12 _e353 = output;
    local_36 = _e353;
    uint _e359 = local_36.inner[1];
    local_36.inner[1] = _e359 + static_cast<uint>(base + 6u);
    uint _e363 = local_36.inner[0];
    local_37 = static_cast<uint>(_e363);
    uint _e367 = local_36.inner[1];
    output_1[static_cast<uint>(_e367)] = static_cast<uint>(_e351);
    Shape = uint {};
    grid_1 = type_12 {};
    grid_1.inner[0] = 6u;
    grid_1.inner[1] = 0u;
    type_12 _e379 = grid_1;
    copy_1 = _e379;
    Shape = 20u;
    uint _e383 = Shape;
    type_12 _e384 = output;
    local_38 = _e384;
    uint _e390 = local_38.inner[1];
    local_38.inner[1] = _e390 + static_cast<uint>(base + 7u);
    uint _e394 = local_38.inner[0];
    local_39 = static_cast<uint>(_e394);
    uint _e398 = local_38.inner[1];
    output_1[static_cast<uint>(_e398)] = _e383;
    GridBytes = 24u;
    uint _e403 = GridBytes;
    type_12 _e404 = output;
    local_40 = _e404;
    uint _e410 = local_40.inner[1];
    local_40.inner[1] = _e410 + static_cast<uint>(base + 8u);
    uint _e414 = local_40.inner[0];
    local_41 = static_cast<uint>(_e414);
    uint _e418 = local_40.inner[1];
    output_1[static_cast<uint>(_e418)] = _e403;
    ones = type_8 {};
    fresh_ones = type_8 {};
    local_6.x = 9;
    int1_ _e428 = local_6;
    fresh_ones.inner[1] = _e428;
    int _e434 = fresh_ones.inner[1].x;
    type_12 _e436 = output;
    local_42 = _e436;
    uint _e442 = local_42.inner[1];
    local_42.inner[1] = _e442 + static_cast<uint>(base + 9u);
    uint _e446 = local_42.inner[0];
    local_43 = static_cast<uint>(_e446);
    uint _e450 = local_42.inner[1];
    output_1[static_cast<uint>(_e450)] = static_cast<uint>(_e434);
    OneBytes = 8u;
    uint _e455 = OneBytes;
    type_12 _e456 = output;
    local_44 = _e456;
    uint _e462 = local_44.inner[1];
    local_44.inner[1] = _e462 + static_cast<uint>(base + 10u);
    uint _e466 = local_44.inner[0];
    local_45 = static_cast<uint>(_e466);
    uint _e470 = local_44.inner[1];
    output_1[static_cast<uint>(_e470)] = _e455;
    triples = type_10 {};
    fresh_triples = type_10 {};
    local_7.x = 1.0;
    local_7.y = 2.0;
    local_7.z = 3.0;
    float3_ _e484 = local_7;
    fresh_triples.inner[1] = _e484;
    float _e490 = fresh_triples.inner[1].z;
    type_12 _e492 = output;
    local_46 = _e492;
    uint _e498 = local_46.inner[1];
    local_46.inner[1] = _e498 + static_cast<uint>(base + 11u);
    uint _e502 = local_46.inner[0];
    local_47 = static_cast<uint>(_e502);
    uint _e506 = local_46.inner[1];
    output_1[static_cast<uint>(_e506)] = naga_f2u32(_e490);
    TripleBytes = 24u;
    uint _e511 = TripleBytes;
    type_12 _e512 = output;
    local_48 = _e512;
    uint _e518 = local_48.inner[1];
    local_48.inner[1] = _e518 + static_cast<uint>(base + 12u);
    uint _e522 = local_48.inner[0];
    local_49 = static_cast<uint>(_e522);
    uint _e526 = local_48.inner[1];
    output_1[static_cast<uint>(_e526)] = _e511;
    records = type_11 {};
    fresh_records = type_11 {};
    local_8.x = 4;
    local_8.y = 5;
    Record_cuda_record_0_ _e538 = local_8;
    fresh_records.inner[1] = _e538;
    int _e547 = fresh_records.inner[1].x;
    int _e548 = fresh_records.inner[1].y;
    type_12 _e551 = output;
    local_50 = _e551;
    uint _e557 = local_50.inner[1];
    local_50.inner[1] = _e557 + static_cast<uint>(base + 13u);
    uint _e561 = local_50.inner[0];
    local_51 = static_cast<uint>(_e561);
    uint _e565 = local_50.inner[1];
    output_1[static_cast<uint>(_e565)] = static_cast<uint>(as_type<int>(as_type<uint>(_e547) + as_type<uint>(_e548)));
    RecordBytes = 16u;
    uint _e570 = RecordBytes;
    type_12 _e571 = output;
    local_52 = _e571;
    uint _e577 = local_52.inner[1];
    local_52.inner[1] = _e577 + static_cast<uint>(base + 14u);
    uint _e581 = local_52.inner[0];
    local_53 = static_cast<uint>(_e581);
    uint _e585 = local_52.inner[1];
    output_1[static_cast<uint>(_e585)] = _e570;
    constants.inner[0] = 3;
    constants.inner[1] = 4;
    fresh_constants.inner[0] = 5;
    fresh_constants.inner[1] = 6;
    int _e600 = fresh_constants.inner[1];
    type_12 _e602 = output;
    local_54 = _e602;
    uint _e608 = local_54.inner[1];
    local_54.inner[1] = _e608 + static_cast<uint>(base + 15u);
    uint _e612 = local_54.inner[0];
    local_55 = static_cast<uint>(_e612);
    uint _e616 = local_54.inner[1];
    output_1[static_cast<uint>(_e616)] = static_cast<uint>(_e600);
}
