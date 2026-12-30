// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
    uint size3;
    uint size4;
};

struct type_2 {
    int inner[2];
};
struct type_3 {
    int inner[3];
};
struct type_5 {
    float inner[4];
};
typedef type_3 type_6[1];
typedef type_2 type_7[1];
struct type_8 {
    uint value;
    char _pad1[12];
};
typedef type_5 type_10[1];
struct type_11 {
    uint inner[2];
};

struct device_typed_bound_rows_int_3_Input {
};
kernel void device_typed_bound_rows_int_3_(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_6 const& input_2 [[buffer(0)]]
, device type_7& output_2 [[buffer(1)]]
, constant type_8& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_11 input = {};
    type_11 output = {};
    uint cursor = {};
    uint counter = {};
    uint bytes = {};
    int local = {};
    type_11 rows = {};
    uint local_1 = {};
    uint local_2 = {};
    int local_3 = {};
    type_11 rows_1 = {};
    uint local_4 = {};
    uint local_5 = {};
    int local_6 = {};
    type_11 rows_2 = {};
    uint local_7 = {};
    uint local_8 = {};
    int local_9 = {};
    type_11 rows_3 = {};
    type_11 local_10 = {};
    uint local_11 = {};
    type_11 local_12 = {};
    uint local_13 = {};
    type_11 local_14 = {};
    uint local_15 = {};
    type_11 local_16 = {};
    uint local_17 = {};
    type_11 local_18 = {};
    uint local_19 = {};
    type_11 local_20 = {};
    uint local_21 = {};
    type_11 local_22 = {};
    uint local_23 = {};
    type_11 local_24 = {};
    uint local_25 = {};
    type_11 local_26 = {};
    uint local_27 = {};
    input = type_11 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    output = type_11 {};
    output.inner[0] = 3u;
    output.inner[1] = 0u;
    uint count_2 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_2) {
        return;
    }
    cursor = lane;
    counter = 0u;
    type_11 _e27 = input;
    uint _e28 = cursor;
    cursor = _e28 + static_cast<uint>(1);
    local_1 = uint {};
    local_2 = uint {};
    local_3 = int {};
    rows = _e27;
    uint _e40 = rows.inner[1];
    rows.inner[1] = _e40 + _e28;
    uint _e43 = counter;
    counter = _e43 + static_cast<uint>(1);
    type_11 _e48 = rows;
    local_1 = static_cast<uint>(0);
    local_2 = static_cast<uint>(as_type<int>(as_type<uint>(3) - as_type<uint>(1)));
    local_10 = _e48;
    uint _e58 = local_1;
    uint _e60 = local_10.inner[1];
    local_10.inner[1] = _e60 + _e58;
    uint _e64 = local_10.inner[0];
    local_11 = static_cast<uint>(_e64);
    uint _e68 = local_10.inner[1];
    uint _e72 = local_2;
    int _e74 = input_2[static_cast<uint>(_e68)].inner[_e72];
    local_3 = _e74;
    int last = local_3;
    type_11 _e77 = input;
    local_4 = uint {};
    local_5 = uint {};
    local_6 = int {};
    rows_1 = _e77;
    uint _e86 = rows_1.inner[1];
    rows_1.inner[1] = _e86 + lane;
    uint _e89 = counter;
    counter = _e89 + static_cast<uint>(1);
    type_11 _e94 = rows_1;
    local_4 = static_cast<uint>(0);
    local_5 = static_cast<uint>(as_type<int>(as_type<uint>(3) - as_type<uint>(1)));
    local_12 = _e94;
    uint _e104 = local_4;
    uint _e106 = local_12.inner[1];
    local_12.inner[1] = _e106 + _e104;
    uint _e110 = local_12.inner[0];
    local_13 = static_cast<uint>(_e110);
    uint _e114 = local_12.inner[1];
    uint _e117 = local_5;
    int _e119 = input_2[static_cast<uint>(_e114)].inner[_e117];
    local_6 = _e119;
    uint base = 1u + (lane * 4u);
    bytes = 12u;
    type_11 _e128 = output;
    local_14 = _e128;
    uint _e133 = local_14.inner[1];
    local_14.inner[1] = _e133 + base;
    uint _e137 = local_14.inner[0];
    local_15 = static_cast<uint>(_e137);
    uint _e141 = local_14.inner[1];
    output_2[static_cast<uint>(_e141)].inner[static_cast<uint>(0)] = last;
    type_11 _e146 = input;
    local_7 = uint {};
    local_8 = uint {};
    local_9 = int {};
    rows_2 = _e146;
    uint _e155 = rows_2.inner[1];
    rows_2.inner[1] = _e155 + lane;
    type_11 _e159 = rows_2;
    local_7 = static_cast<uint>(0);
    local_8 = static_cast<uint>(0);
    local_16 = _e159;
    uint _e167 = local_7;
    uint _e169 = local_16.inner[1];
    local_16.inner[1] = _e169 + _e167;
    uint _e173 = local_16.inner[0];
    local_17 = static_cast<uint>(_e173);
    uint _e177 = local_16.inner[1];
    uint _e180 = local_8;
    int _e182 = input_2[static_cast<uint>(_e177)].inner[_e180];
    local_9 = _e182;
    int _e184 = local_9;
    type_11 _e185 = output;
    local_18 = _e185;
    uint _e190 = local_18.inner[1];
    local_18.inner[1] = _e190 + base;
    uint _e194 = local_18.inner[0];
    local_19 = static_cast<uint>(_e194);
    uint _e198 = local_18.inner[1];
    output_2[static_cast<uint>(_e198)].inner[static_cast<uint>(1)] = _e184;
    uint _e202 = cursor;
    type_11 _e204 = output;
    local_20 = _e204;
    uint _e212 = local_20.inner[1];
    local_20.inner[1] = _e212 + static_cast<uint>(base + 1u);
    uint _e216 = local_20.inner[0];
    local_21 = static_cast<uint>(_e216);
    uint _e220 = local_20.inner[1];
    output_2[static_cast<uint>(_e220)].inner[static_cast<uint>(0)] = static_cast<int>(_e202);
    uint _e224 = counter;
    type_11 _e226 = output;
    local_22 = _e226;
    uint _e234 = local_22.inner[1];
    local_22.inner[1] = _e234 + static_cast<uint>(base + 1u);
    uint _e238 = local_22.inner[0];
    local_23 = static_cast<uint>(_e238);
    uint _e242 = local_22.inner[1];
    output_2[static_cast<uint>(_e242)].inner[static_cast<uint>(1)] = static_cast<int>(_e224);
    type_11 _e246 = input;
    rows_3 = _e246;
    local = as_type<int>(as_type<uint>(30) + as_type<uint>(3));
    int _e252 = local;
    type_11 _e253 = output;
    local_24 = _e253;
    uint _e261 = local_24.inner[1];
    local_24.inner[1] = _e261 + static_cast<uint>(base + 2u);
    uint _e265 = local_24.inner[0];
    local_25 = static_cast<uint>(_e265);
    uint _e269 = local_24.inner[1];
    output_2[static_cast<uint>(_e269)].inner[static_cast<uint>(0)] = _e252;
    uint _e273 = bytes;
    type_11 _e275 = output;
    local_26 = _e275;
    uint _e283 = local_26.inner[1];
    local_26.inner[1] = _e283 + static_cast<uint>(base + 2u);
    uint _e287 = local_26.inner[0];
    local_27 = static_cast<uint>(_e287);
    uint _e291 = local_26.inner[1];
    output_2[static_cast<uint>(_e291)].inner[static_cast<uint>(1)] = static_cast<int>(_e273);
}

int naga_f2i32(float value) {
    return static_cast<int>(metal::clamp(value, -2147483600.0, 2147483500.0));
}


struct device_typed_bound_rows_float_4_Input {
};
kernel void device_typed_bound_rows_float_4_(
  metal::uint3 blockIdx_1 [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx_1 [[thread_position_in_threadgroup]]
, device type_10 const& input_3 [[buffer(0)]]
, device type_7& output_3 [[buffer(1)]]
, constant type_8& count_1 [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_11 input_1 = {};
    type_11 output_1 = {};
    uint cursor_1 = {};
    uint counter_1 = {};
    uint bytes_1 = {};
    int local_28 = {};
    type_11 rows_4 = {};
    uint local_29 = {};
    uint local_30 = {};
    float local_31 = {};
    type_11 rows_5 = {};
    uint local_32 = {};
    uint local_33 = {};
    float local_34 = {};
    type_11 rows_6 = {};
    uint local_35 = {};
    uint local_36 = {};
    float local_37 = {};
    type_11 rows_7 = {};
    type_11 local_38 = {};
    uint local_39 = {};
    type_11 local_40 = {};
    uint local_41 = {};
    type_11 local_42 = {};
    uint local_43 = {};
    type_11 local_44 = {};
    uint local_45 = {};
    type_11 local_46 = {};
    uint local_47 = {};
    type_11 local_48 = {};
    uint local_49 = {};
    type_11 local_50 = {};
    uint local_51 = {};
    type_11 local_52 = {};
    uint local_53 = {};
    type_11 local_54 = {};
    uint local_55 = {};
    input_1 = type_11 {};
    input_1.inner[0] = 2u;
    input_1.inner[1] = 0u;
    output_1 = type_11 {};
    output_1.inner[0] = 3u;
    output_1.inner[1] = 0u;
    uint count_3 = count_1.value;
    uint lane_1 = (blockIdx_1.x * 4u) + threadIdx_1.x;
    if (lane_1 >= count_3) {
        return;
    }
    cursor_1 = lane_1;
    counter_1 = 0u;
    type_11 _e27 = input_1;
    uint _e28 = cursor_1;
    cursor_1 = _e28 + static_cast<uint>(1);
    local_29 = uint {};
    local_30 = uint {};
    local_31 = float {};
    rows_4 = _e27;
    uint _e40 = rows_4.inner[1];
    rows_4.inner[1] = _e40 + _e28;
    uint _e43 = counter_1;
    counter_1 = _e43 + static_cast<uint>(1);
    type_11 _e48 = rows_4;
    local_29 = static_cast<uint>(0);
    local_30 = static_cast<uint>(as_type<int>(as_type<uint>(4) - as_type<uint>(1)));
    local_38 = _e48;
    uint _e58 = local_29;
    uint _e60 = local_38.inner[1];
    local_38.inner[1] = _e60 + _e58;
    uint _e64 = local_38.inner[0];
    local_39 = static_cast<uint>(_e64);
    uint _e68 = local_38.inner[1];
    uint _e72 = local_30;
    float _e74 = input_3[static_cast<uint>(_e68)].inner[_e72];
    local_31 = _e74;
    float last_1 = local_31;
    type_11 _e77 = input_1;
    local_32 = uint {};
    local_33 = uint {};
    local_34 = float {};
    rows_5 = _e77;
    uint _e86 = rows_5.inner[1];
    rows_5.inner[1] = _e86 + lane_1;
    uint _e89 = counter_1;
    counter_1 = _e89 + static_cast<uint>(1);
    type_11 _e94 = rows_5;
    local_32 = static_cast<uint>(0);
    local_33 = static_cast<uint>(as_type<int>(as_type<uint>(4) - as_type<uint>(1)));
    local_40 = _e94;
    uint _e104 = local_32;
    uint _e106 = local_40.inner[1];
    local_40.inner[1] = _e106 + _e104;
    uint _e110 = local_40.inner[0];
    local_41 = static_cast<uint>(_e110);
    uint _e114 = local_40.inner[1];
    uint _e117 = local_33;
    float _e119 = input_3[static_cast<uint>(_e114)].inner[_e117];
    local_34 = _e119;
    uint base_1 = 1u + (lane_1 * 4u);
    bytes_1 = 16u;
    type_11 _e129 = output_1;
    local_42 = _e129;
    uint _e134 = local_42.inner[1];
    local_42.inner[1] = _e134 + base_1;
    uint _e138 = local_42.inner[0];
    local_43 = static_cast<uint>(_e138);
    uint _e142 = local_42.inner[1];
    output_3[static_cast<uint>(_e142)].inner[static_cast<uint>(0)] = naga_f2i32(last_1);
    type_11 _e147 = input_1;
    local_35 = uint {};
    local_36 = uint {};
    local_37 = float {};
    rows_6 = _e147;
    uint _e156 = rows_6.inner[1];
    rows_6.inner[1] = _e156 + lane_1;
    type_11 _e160 = rows_6;
    local_35 = static_cast<uint>(0);
    local_36 = static_cast<uint>(0);
    local_44 = _e160;
    uint _e168 = local_35;
    uint _e170 = local_44.inner[1];
    local_44.inner[1] = _e170 + _e168;
    uint _e174 = local_44.inner[0];
    local_45 = static_cast<uint>(_e174);
    uint _e178 = local_44.inner[1];
    uint _e181 = local_36;
    float _e183 = input_3[static_cast<uint>(_e178)].inner[_e181];
    local_37 = _e183;
    float _e185 = local_37;
    type_11 _e187 = output_1;
    local_46 = _e187;
    uint _e192 = local_46.inner[1];
    local_46.inner[1] = _e192 + base_1;
    uint _e196 = local_46.inner[0];
    local_47 = static_cast<uint>(_e196);
    uint _e200 = local_46.inner[1];
    output_3[static_cast<uint>(_e200)].inner[static_cast<uint>(1)] = naga_f2i32(_e185);
    uint _e204 = cursor_1;
    type_11 _e206 = output_1;
    local_48 = _e206;
    uint _e214 = local_48.inner[1];
    local_48.inner[1] = _e214 + static_cast<uint>(base_1 + 1u);
    uint _e218 = local_48.inner[0];
    local_49 = static_cast<uint>(_e218);
    uint _e222 = local_48.inner[1];
    output_3[static_cast<uint>(_e222)].inner[static_cast<uint>(0)] = static_cast<int>(_e204);
    uint _e226 = counter_1;
    type_11 _e228 = output_1;
    local_50 = _e228;
    uint _e236 = local_50.inner[1];
    local_50.inner[1] = _e236 + static_cast<uint>(base_1 + 1u);
    uint _e240 = local_50.inner[0];
    local_51 = static_cast<uint>(_e240);
    uint _e244 = local_50.inner[1];
    output_3[static_cast<uint>(_e244)].inner[static_cast<uint>(1)] = static_cast<int>(_e226);
    type_11 _e248 = input_1;
    rows_7 = _e248;
    local_28 = 4;
    int _e252 = local_28;
    type_11 _e253 = output_1;
    local_52 = _e253;
    uint _e261 = local_52.inner[1];
    local_52.inner[1] = _e261 + static_cast<uint>(base_1 + 2u);
    uint _e265 = local_52.inner[0];
    local_53 = static_cast<uint>(_e265);
    uint _e269 = local_52.inner[1];
    output_3[static_cast<uint>(_e269)].inner[static_cast<uint>(0)] = _e252;
    uint _e273 = bytes_1;
    type_11 _e275 = output_1;
    local_54 = _e275;
    uint _e283 = local_54.inner[1];
    local_54.inner[1] = _e283 + static_cast<uint>(base_1 + 2u);
    uint _e287 = local_54.inner[0];
    local_55 = static_cast<uint>(_e287);
    uint _e291 = local_54.inner[1];
    output_3[static_cast<uint>(_e291)].inner[static_cast<uint>(1)] = static_cast<int>(_e273);
}
