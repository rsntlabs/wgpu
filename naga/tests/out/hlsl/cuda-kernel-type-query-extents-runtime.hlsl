struct type_12 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input_2 : register(t0);
RWByteAddressBuffer output_2 : register(u1);
cbuffer count : register(b2) { type_12 count; }
ByteAddressBuffer input_3 : register(t0);
RWByteAddressBuffer output_3 : register(u1);
cbuffer count_1 : register(b2) { type_12 count_1; }

int sample_value(int value)
{
    return value;
}

int naga_f2i32(float value) {
    return int(clamp(value, -2147483600.0, 2147483500.0));
}

int sample_value_1(float2 value_1)
{
    float2 value_2 = (float2)0;

    value_2 = value_1;
    float _e4 = value_2.x;
    float _e5 = value_2.y;
    return naga_f2i32((_e4 + _e5));
}

typedef uint ret_ZeroValuearray2_uint_[2];
ret_ZeroValuearray2_uint_ ZeroValuearray2_uint_() {
    return (uint[2])0;
}

[numthreads(4, 1, 1)]
void query_extent_rows_int(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint input[2] = (uint[2])0;
    uint output[2] = (uint[2])0;
    uint cursor = (uint)0;
    uint local[2] = (uint[2])0;
    uint row[2] = (uint[2])0;
    uint bytes = (uint)0;
    uint slice_bytes = (uint)0;
    uint outer = (uint)0;
    uint inner = (uint)0;
    uint local_1[2] = (uint[2])0;
    uint local_2[2] = (uint[2])0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    uint local_5 = (uint)0;
    uint local_6[2] = (uint[2])0;
    uint local_7[2] = (uint[2])0;
    uint local_8 = (uint)0;
    uint local_9[2] = (uint[2])0;
    uint local_10 = (uint)0;
    uint local_11[2] = (uint[2])0;
    uint local_12 = (uint)0;
    uint local_13 = (uint)0;
    uint local_14[2] = (uint[2])0;
    uint local_15 = (uint)0;
    uint local_16 = (uint)0;
    uint local_17[2] = (uint[2])0;
    uint local_18 = (uint)0;
    uint local_19 = (uint)0;
    uint local_20[2] = (uint[2])0;
    uint local_21 = (uint)0;
    uint local_22 = (uint)0;
    uint local_23[2] = (uint[2])0;
    uint local_24 = (uint)0;
    uint local_25 = (uint)0;

    input = ZeroValuearray2_uint_();
    input[0] = 2u;
    input[1] = 0u;
    output = ZeroValuearray2_uint_();
    output[0] = 3u;
    output[1] = 0u;
    uint count_2 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_2)) {
        return;
    }
    cursor = lane;
    uint _e25[2] = input;
    local = _e25;
    uint _e27 = cursor;
    cursor = (_e27 + uint(int(1)));
    uint _e31[2] = local;
    row = _e31;
    uint _e34 = row[1];
    row[1] = (_e34 + _e27);
    bytes = 12u;
    slice_bytes = 12u;
    outer = 1u;
    inner = 1u;
    uint base = (1u + (lane * 3u));
    uint _e50[2] = row;
    local_2 = _e50;
    local_3 = uint(int(0));
    uint _e55 = outer;
    local_4 = uint((_e55 - 1u));
    uint _e60 = inner;
    local_5 = uint((_e60 - 1u));
    uint _e67[2] = local_2;
    local_11 = _e67;
    uint _e69 = local_3;
    uint _e71 = local_11[1];
    local_11[1] = (_e71 + _e69);
    uint _e75 = local_11[0];
    local_12 = uint(_e75);
    uint _e79 = local_11[1];
    local_13 = uint(_e79);
    uint _e82 = local_13;
    uint _e85 = local_4;
    uint _e87 = local_5;
    int _e90 = asint(input_2.Load(uint(int(2))*4+_e87*12+_e85*12+_e82*12));
    const int _e91 = sample_value(_e90);
    uint _e93[2] = output;
    local_1 = _e93;
    uint _e97[2] = local_1;
    local_14 = _e97;
    uint _e100 = local_14[1];
    local_14[1] = (_e100 + base);
    uint _e104 = local_14[0];
    local_15 = uint(_e104);
    uint _e108 = local_14[1];
    local_16 = uint(_e108);
    uint _e111 = local_16;
    output_2.Store(uint(int(0))*4+_e111*8, asuint(_e91));
    uint _e115 = cursor;
    uint _e117[2] = output;
    local_6 = _e117;
    uint _e121[2] = local_6;
    local_17 = _e121;
    uint _e124 = local_17[1];
    local_17[1] = (_e124 + base);
    uint _e128 = local_17[0];
    local_18 = uint(_e128);
    uint _e132 = local_17[1];
    local_19 = uint(_e132);
    uint _e135 = local_19;
    output_2.Store(uint(int(1))*4+_e135*8, asuint(int(_e115)));
    uint _e138 = bytes;
    uint _e140[2] = output;
    local_7 = _e140;
    local_8 = uint((base + 1u));
    uint _e148[2] = local_7;
    local_20 = _e148;
    uint _e150 = local_8;
    uint _e152 = local_20[1];
    local_20[1] = (_e152 + _e150);
    uint _e156 = local_20[0];
    local_21 = uint(_e156);
    uint _e160 = local_20[1];
    local_22 = uint(_e160);
    uint _e163 = local_22;
    output_2.Store(uint(int(0))*4+_e163*8, asuint(int(_e138)));
    uint _e166 = slice_bytes;
    uint _e168[2] = output;
    local_9 = _e168;
    local_10 = uint((base + 1u));
    uint _e176[2] = local_9;
    local_23 = _e176;
    uint _e178 = local_10;
    uint _e180 = local_23[1];
    local_23[1] = (_e180 + _e178);
    uint _e184 = local_23[0];
    local_24 = uint(_e184);
    uint _e188 = local_23[1];
    local_25 = uint(_e188);
    uint _e191 = local_25;
    output_2.Store(uint(int(1))*4+_e191*8, asuint(int(_e166)));
}

[numthreads(4, 1, 1)]
void query_extent_rows_float2_(uint3 blockIdx_1 : SV_GroupID, uint3 threadIdx_1 : SV_GroupThreadID)
{
    uint input_1[2] = (uint[2])0;
    uint output_1[2] = (uint[2])0;
    uint cursor_1 = (uint)0;
    uint local_26[2] = (uint[2])0;
    uint row_1[2] = (uint[2])0;
    uint bytes_1 = (uint)0;
    uint slice_bytes_1 = (uint)0;
    uint outer_1 = (uint)0;
    uint inner_1 = (uint)0;
    uint local_27[2] = (uint[2])0;
    uint local_28[2] = (uint[2])0;
    uint local_29 = (uint)0;
    uint local_30 = (uint)0;
    uint local_31 = (uint)0;
    uint local_32[2] = (uint[2])0;
    uint local_33[2] = (uint[2])0;
    uint local_34 = (uint)0;
    uint local_35[2] = (uint[2])0;
    uint local_36 = (uint)0;
    float2 local_37 = (float2)0;
    uint local_38[2] = (uint[2])0;
    uint local_39 = (uint)0;
    uint local_40 = (uint)0;
    float2 local_41 = (float2)0;
    uint local_42[2] = (uint[2])0;
    uint local_43 = (uint)0;
    uint local_44 = (uint)0;
    uint local_45[2] = (uint[2])0;
    uint local_46 = (uint)0;
    uint local_47 = (uint)0;
    uint local_48[2] = (uint[2])0;
    uint local_49 = (uint)0;
    uint local_50 = (uint)0;
    uint local_51[2] = (uint[2])0;
    uint local_52 = (uint)0;
    uint local_53 = (uint)0;

    input_1 = ZeroValuearray2_uint_();
    input_1[0] = 2u;
    input_1[1] = 0u;
    output_1 = ZeroValuearray2_uint_();
    output_1[0] = 3u;
    output_1[1] = 0u;
    uint count_3 = count_1.value;
    uint lane_1 = ((blockIdx_1.x * 4u) + threadIdx_1.x);
    if ((lane_1 >= count_3)) {
        return;
    }
    cursor_1 = lane_1;
    uint _e25[2] = input_1;
    local_26 = _e25;
    uint _e27 = cursor_1;
    cursor_1 = (_e27 + uint(int(1)));
    uint _e31[2] = local_26;
    row_1 = _e31;
    uint _e34 = row_1[1];
    row_1[1] = (_e34 + _e27);
    bytes_1 = 96u;
    slice_bytes_1 = 48u;
    outer_1 = 2u;
    inner_1 = 2u;
    uint base_1 = (1u + (lane_1 * 3u));
    uint _e50[2] = row_1;
    local_28 = _e50;
    local_29 = uint(int(0));
    uint _e55 = outer_1;
    local_30 = uint((_e55 - 1u));
    uint _e60 = inner_1;
    local_31 = uint((_e60 - 1u));
    uint _e67[2] = local_28;
    local_38 = _e67;
    uint _e69 = local_29;
    uint _e71 = local_38[1];
    local_38[1] = (_e71 + _e69);
    uint _e75 = local_38[0];
    local_39 = uint(_e75);
    uint _e79 = local_38[1];
    local_40 = uint(_e79);
    uint _e82 = local_40;
    uint _e85 = local_30;
    uint _e87 = local_31;
    float2 _e90 = asfloat(input_3.Load2(uint(int(2))*8+_e87*24+_e85*48+_e82*96));
    local_41 = _e90;
    float2 _e92 = local_41;
    local_37 = _e92;
    float2 _e94 = local_37;
    const int _e95 = sample_value_1(_e94);
    uint _e97[2] = output_1;
    local_27 = _e97;
    uint _e101[2] = local_27;
    local_42 = _e101;
    uint _e104 = local_42[1];
    local_42[1] = (_e104 + base_1);
    uint _e108 = local_42[0];
    local_43 = uint(_e108);
    uint _e112 = local_42[1];
    local_44 = uint(_e112);
    uint _e115 = local_44;
    output_3.Store(uint(int(0))*4+_e115*8, asuint(_e95));
    uint _e119 = cursor_1;
    uint _e121[2] = output_1;
    local_32 = _e121;
    uint _e125[2] = local_32;
    local_45 = _e125;
    uint _e128 = local_45[1];
    local_45[1] = (_e128 + base_1);
    uint _e132 = local_45[0];
    local_46 = uint(_e132);
    uint _e136 = local_45[1];
    local_47 = uint(_e136);
    uint _e139 = local_47;
    output_3.Store(uint(int(1))*4+_e139*8, asuint(int(_e119)));
    uint _e142 = bytes_1;
    uint _e144[2] = output_1;
    local_33 = _e144;
    local_34 = uint((base_1 + 1u));
    uint _e152[2] = local_33;
    local_48 = _e152;
    uint _e154 = local_34;
    uint _e156 = local_48[1];
    local_48[1] = (_e156 + _e154);
    uint _e160 = local_48[0];
    local_49 = uint(_e160);
    uint _e164 = local_48[1];
    local_50 = uint(_e164);
    uint _e167 = local_50;
    output_3.Store(uint(int(0))*4+_e167*8, asuint(int(_e142)));
    uint _e170 = slice_bytes_1;
    uint _e172[2] = output_1;
    local_35 = _e172;
    local_36 = uint((base_1 + 1u));
    uint _e180[2] = local_35;
    local_51 = _e180;
    uint _e182 = local_36;
    uint _e184 = local_51[1];
    local_51[1] = (_e184 + _e182);
    uint _e188 = local_51[0];
    local_52 = uint(_e188);
    uint _e192 = local_51[1];
    local_53 = uint(_e192);
    uint _e195 = local_53;
    output_3.Store(uint(int(1))*4+_e195*8, asuint(int(_e170)));
}
