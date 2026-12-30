struct type_6 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input_2 : register(t0);
RWByteAddressBuffer output_2 : register(u1);
cbuffer count : register(b2) { type_6 count; }
ByteAddressBuffer input_3 : register(t0);
RWByteAddressBuffer output_3 : register(u1);
cbuffer count_1 : register(b2) { type_6 count_1; }

typedef uint ret_ZeroValuearray2_uint_[2];
ret_ZeroValuearray2_uint_ ZeroValuearray2_uint_() {
    return (uint[2])0;
}

uint ZeroValueuint() {
    return (uint)0;
}

int ZeroValueint() {
    return (int)0;
}

[numthreads(4, 1, 1)]
void grouped_template_rows_7_(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint input[2] = (uint[2])0;
    uint output[2] = (uint[2])0;
    uint cursor = (uint)0;
    uint rows[2] = (uint[2])0;
    uint local = (uint)0;
    uint local_1 = (uint)0;
    int local_2 = (int)0;
    uint rows_1[2] = (uint[2])0;
    uint lane = (uint)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    int local_5 = (int)0;
    uint local_6[2] = (uint[2])0;
    uint local_7 = (uint)0;
    uint local_8[2] = (uint[2])0;
    uint local_9 = (uint)0;
    uint local_10[2] = (uint[2])0;
    uint local_11 = (uint)0;
    uint local_12[2] = (uint[2])0;
    uint local_13 = (uint)0;
    uint local_14[2] = (uint[2])0;
    uint local_15 = (uint)0;
    uint local_16[2] = (uint[2])0;
    uint local_17 = (uint)0;
    uint local_18[2] = (uint[2])0;
    uint local_19 = (uint)0;

    input = ZeroValuearray2_uint_();
    input[0] = 2u;
    input[1] = 0u;
    output = ZeroValuearray2_uint_();
    output[0] = 3u;
    output[1] = 0u;
    uint count_2 = count.value;
    uint lane_2 = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane_2 >= count_2)) {
        return;
    }
    uint row = (1u + (lane_2 * 3u));
    cursor = lane_2;
    uint _e29[2] = input;
    local = ZeroValueuint();
    local_1 = ZeroValueuint();
    local_2 = ZeroValueint();
    rows = _e29;
    uint _e38[2] = rows;
    uint _e39 = cursor;
    cursor = (_e39 + uint(int(1)));
    local = uint(_e39);
    local_1 = uint(int(2));
    local_6 = _e38;
    uint _e49 = local;
    uint _e51 = local_6[1];
    local_6[1] = (_e51 + _e49);
    uint _e55 = local_6[0];
    local_7 = uint(_e55);
    uint _e59 = local_6[1];
    uint _e63 = local_1;
    int _e65 = asint(input_2.Load(_e63*4+uint(_e59)*12));
    local_2 = _e65;
    int _e67 = local_2;
    uint _e71[2] = output;
    local_8 = _e71;
    uint _e76 = local_8[1];
    local_8[1] = (_e76 + row);
    uint _e80 = local_8[0];
    local_9 = uint(_e80);
    uint _e84 = local_8[1];
    output_2.Store(uint(int(0))*4+uint(_e84)*8, asuint(asint(asuint(_e67) + asuint(int(7)))));
    uint _e89[2] = input;
    lane = ZeroValueuint();
    local_3 = ZeroValueuint();
    local_4 = ZeroValueuint();
    local_5 = ZeroValueint();
    rows_1 = _e89;
    lane = lane_2;
    uint _e101[2] = rows_1;
    uint _e102 = lane;
    local_3 = _e102;
    local_4 = uint(int(1));
    local_10 = _e101;
    uint _e108 = local_3;
    uint _e110 = local_10[1];
    local_10[1] = (_e110 + _e108);
    uint _e114 = local_10[0];
    local_11 = uint(_e114);
    uint _e118 = local_10[1];
    uint _e121 = local_4;
    int _e123 = asint(input_2.Load(_e121*4+uint(_e118)*12));
    local_5 = _e123;
    int _e125 = local_5;
    uint _e128[2] = output;
    local_12 = _e128;
    uint _e133 = local_12[1];
    local_12[1] = (_e133 + row);
    uint _e137 = local_12[0];
    local_13 = uint(_e137);
    uint _e141 = local_12[1];
    output_2.Store(uint(int(1))*4+uint(_e141)*8, asuint(asint(asuint(_e125) + asuint(int(7)))));
    uint _e145[2] = input;
    local_14 = _e145;
    uint _e150 = local_14[1];
    local_14[1] = (_e150 + lane_2);
    uint _e154 = local_14[0];
    local_15 = uint(_e154);
    uint _e158 = local_14[1];
    int _e162 = asint(input_2.Load(uint(int(0))*4+uint(_e158)*12));
    uint _e163[2] = output;
    local_16 = _e163;
    uint _e171 = local_16[1];
    local_16[1] = (_e171 + uint((row + 1u)));
    uint _e175 = local_16[0];
    local_17 = uint(_e175);
    uint _e179 = local_16[1];
    output_2.Store(uint(int(0))*4+uint(_e179)*8, asuint(_e162));
    uint _e183 = cursor;
    uint _e185[2] = output;
    local_18 = _e185;
    uint _e193 = local_18[1];
    local_18[1] = (_e193 + uint((row + 1u)));
    uint _e197 = local_18[0];
    local_19 = uint(_e197);
    uint _e201 = local_18[1];
    output_2.Store(uint(int(1))*4+uint(_e201)*8, asuint(int(_e183)));
}

[numthreads(4, 1, 1)]
void grouped_template_rows_11_(uint3 blockIdx_1 : SV_GroupID, uint3 threadIdx_1 : SV_GroupThreadID)
{
    uint input_1[2] = (uint[2])0;
    uint output_1[2] = (uint[2])0;
    uint cursor_1 = (uint)0;
    uint rows_2[2] = (uint[2])0;
    uint local_20 = (uint)0;
    uint local_21 = (uint)0;
    int local_22 = (int)0;
    uint rows_3[2] = (uint[2])0;
    uint lane_1 = (uint)0;
    uint local_23 = (uint)0;
    uint local_24 = (uint)0;
    int local_25 = (int)0;
    uint local_26[2] = (uint[2])0;
    uint local_27 = (uint)0;
    uint local_28[2] = (uint[2])0;
    uint local_29 = (uint)0;
    uint local_30[2] = (uint[2])0;
    uint local_31 = (uint)0;
    uint local_32[2] = (uint[2])0;
    uint local_33 = (uint)0;
    uint local_34[2] = (uint[2])0;
    uint local_35 = (uint)0;
    uint local_36[2] = (uint[2])0;
    uint local_37 = (uint)0;
    uint local_38[2] = (uint[2])0;
    uint local_39 = (uint)0;

    input_1 = ZeroValuearray2_uint_();
    input_1[0] = 2u;
    input_1[1] = 0u;
    output_1 = ZeroValuearray2_uint_();
    output_1[0] = 3u;
    output_1[1] = 0u;
    uint count_3 = count_1.value;
    uint lane_3 = ((blockIdx_1.x * 4u) + threadIdx_1.x);
    if ((lane_3 >= count_3)) {
        return;
    }
    uint row_1 = (1u + (lane_3 * 3u));
    cursor_1 = lane_3;
    uint _e29[2] = input_1;
    local_20 = ZeroValueuint();
    local_21 = ZeroValueuint();
    local_22 = ZeroValueint();
    rows_2 = _e29;
    uint _e38[2] = rows_2;
    uint _e39 = cursor_1;
    cursor_1 = (_e39 + uint(int(1)));
    local_20 = uint(_e39);
    local_21 = uint(int(2));
    local_26 = _e38;
    uint _e49 = local_20;
    uint _e51 = local_26[1];
    local_26[1] = (_e51 + _e49);
    uint _e55 = local_26[0];
    local_27 = uint(_e55);
    uint _e59 = local_26[1];
    uint _e63 = local_21;
    int _e65 = asint(input_3.Load(_e63*4+uint(_e59)*12));
    local_22 = _e65;
    int _e67 = local_22;
    uint _e71[2] = output_1;
    local_28 = _e71;
    uint _e76 = local_28[1];
    local_28[1] = (_e76 + row_1);
    uint _e80 = local_28[0];
    local_29 = uint(_e80);
    uint _e84 = local_28[1];
    output_3.Store(uint(int(0))*4+uint(_e84)*8, asuint(asint(asuint(_e67) + asuint(int(11)))));
    uint _e89[2] = input_1;
    lane_1 = ZeroValueuint();
    local_23 = ZeroValueuint();
    local_24 = ZeroValueuint();
    local_25 = ZeroValueint();
    rows_3 = _e89;
    lane_1 = lane_3;
    uint _e101[2] = rows_3;
    uint _e102 = lane_1;
    local_23 = _e102;
    local_24 = uint(int(1));
    local_30 = _e101;
    uint _e108 = local_23;
    uint _e110 = local_30[1];
    local_30[1] = (_e110 + _e108);
    uint _e114 = local_30[0];
    local_31 = uint(_e114);
    uint _e118 = local_30[1];
    uint _e121 = local_24;
    int _e123 = asint(input_3.Load(_e121*4+uint(_e118)*12));
    local_25 = _e123;
    int _e125 = local_25;
    uint _e128[2] = output_1;
    local_32 = _e128;
    uint _e133 = local_32[1];
    local_32[1] = (_e133 + row_1);
    uint _e137 = local_32[0];
    local_33 = uint(_e137);
    uint _e141 = local_32[1];
    output_3.Store(uint(int(1))*4+uint(_e141)*8, asuint(asint(asuint(_e125) + asuint(int(11)))));
    uint _e145[2] = input_1;
    local_34 = _e145;
    uint _e150 = local_34[1];
    local_34[1] = (_e150 + lane_3);
    uint _e154 = local_34[0];
    local_35 = uint(_e154);
    uint _e158 = local_34[1];
    int _e162 = asint(input_3.Load(uint(int(0))*4+uint(_e158)*12));
    uint _e163[2] = output_1;
    local_36 = _e163;
    uint _e171 = local_36[1];
    local_36[1] = (_e171 + uint((row_1 + 1u)));
    uint _e175 = local_36[0];
    local_37 = uint(_e175);
    uint _e179 = local_36[1];
    output_3.Store(uint(int(0))*4+uint(_e179)*8, asuint(_e162));
    uint _e183 = cursor_1;
    uint _e185[2] = output_1;
    local_38 = _e185;
    uint _e193 = local_38[1];
    local_38[1] = (_e193 + uint((row_1 + 1u)));
    uint _e197 = local_38[0];
    local_39 = uint(_e197);
    uint _e201 = local_38[1];
    output_3.Store(uint(int(1))*4+uint(_e201)*8, asuint(int(_e183)));
}
