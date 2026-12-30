struct type_8 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input_2 : register(t0);
RWByteAddressBuffer output_2 : register(u1);
cbuffer count : register(b2) { type_8 count; }
ByteAddressBuffer input_3 : register(t0);
RWByteAddressBuffer output_3 : register(u1);
cbuffer count_1 : register(b2) { type_8 count_1; }

int dependent_kind(int value_2)
{
    return int(1);
}

int dependent_kind_1(float value_3)
{
    return int(2);
}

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
void dependent_rows_int(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint input[2] = (uint[2])0;
    uint output[2] = (uint[2])0;
    uint cursor = (uint)0;
    uint rows[2] = (uint[2])0;
    uint local = (uint)0;
    int value = (int)0;
    uint local_1 = (uint)0;
    uint local_2 = (uint)0;
    int local_3 = (int)0;
    uint rows_1[2] = (uint[2])0;
    uint lane = (uint)0;
    uint local_4 = (uint)0;
    uint local_5 = (uint)0;
    int local_6 = (int)0;
    uint rows_2[2] = (uint[2])0;
    uint lane_1 = (uint)0;
    uint local_7 = (uint)0;
    uint local_8 = (uint)0;
    int local_9 = (int)0;
    uint local_10[2] = (uint[2])0;
    uint local_11[2] = (uint[2])0;
    uint local_12 = (uint)0;
    uint local_13[2] = (uint[2])0;
    uint local_14 = (uint)0;
    uint local_15[2] = (uint[2])0;
    uint local_16 = (uint)0;
    uint local_17[2] = (uint[2])0;
    uint local_18 = (uint)0;
    uint local_19[2] = (uint[2])0;
    uint local_20 = (uint)0;
    uint local_21[2] = (uint[2])0;
    uint local_22 = (uint)0;
    uint local_23[2] = (uint[2])0;
    uint local_24 = (uint)0;
    uint local_25[2] = (uint[2])0;
    uint local_26 = (uint)0;
    uint local_27[2] = (uint[2])0;
    uint local_28 = (uint)0;
    uint local_29[2] = (uint[2])0;
    uint local_30 = (uint)0;

    input = ZeroValuearray2_uint_();
    input[0] = 2u;
    input[1] = 0u;
    output = ZeroValuearray2_uint_();
    output[0] = 3u;
    output[1] = 0u;
    uint count_2 = count.value;
    uint lane_4 = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane_4 >= count_2)) {
        return;
    }
    uint row = (1u + (lane_4 * 4u));
    cursor = lane_4;
    uint _e29[2] = input;
    local = ZeroValueuint();
    value = ZeroValueint();
    local_1 = ZeroValueuint();
    local_2 = ZeroValueuint();
    local_3 = ZeroValueint();
    rows = _e29;
    uint _e42[2] = rows;
    uint _e43 = cursor;
    cursor = (_e43 + uint(int(1)));
    local = uint(_e43);
    uint _e50 = local;
    uint _e52 = local_10[1];
    local_10[1] = (_e52 + _e50);
    rows = _e42;
    uint _e55[2] = rows;
    local_1 = uint(int(0));
    local_2 = uint(int(2));
    local_11 = _e55;
    uint _e63 = local_1;
    uint _e65 = local_11[1];
    local_11[1] = (_e65 + _e63);
    uint _e69 = local_11[0];
    local_12 = uint(_e69);
    uint _e73 = local_11[1];
    uint _e77 = local_2;
    int _e79 = asint(input_2.Load(_e77*4+uint(_e73)*12));
    local_3 = _e79;
    int _e81 = local_3;
    value = _e81;
    int sampled = value;
    uint _e85[2] = output;
    local_13 = _e85;
    uint _e90 = local_13[1];
    local_13[1] = (_e90 + row);
    uint _e94 = local_13[0];
    local_14 = uint(_e94);
    uint _e98 = local_13[1];
    output_2.Store(uint(int(0))*4+uint(_e98)*8, asuint(sampled));
    uint _e103[2] = input;
    lane = ZeroValueuint();
    local_4 = ZeroValueuint();
    local_5 = ZeroValueuint();
    local_6 = ZeroValueint();
    rows_1 = _e103;
    lane = lane_4;
    uint _e115[2] = rows_1;
    uint _e116 = lane;
    local_4 = _e116;
    local_5 = uint(int(1));
    local_15 = _e115;
    uint _e122 = local_4;
    uint _e124 = local_15[1];
    local_15[1] = (_e124 + _e122);
    uint _e128 = local_15[0];
    local_16 = uint(_e128);
    uint _e132 = local_15[1];
    uint _e135 = local_5;
    int _e137 = asint(input_2.Load(_e135*4+uint(_e132)*12));
    local_6 = _e137;
    int _e139 = local_6;
    uint _e140[2] = output;
    local_17 = _e140;
    uint _e145 = local_17[1];
    local_17[1] = (_e145 + row);
    uint _e149 = local_17[0];
    local_18 = uint(_e149);
    uint _e153 = local_17[1];
    output_2.Store(uint(int(1))*4+uint(_e153)*8, asuint(_e139));
    uint _e157 = cursor;
    uint _e159[2] = output;
    local_19 = _e159;
    uint _e167 = local_19[1];
    local_19[1] = (_e167 + uint((row + 1u)));
    uint _e171 = local_19[0];
    local_20 = uint(_e171);
    uint _e175 = local_19[1];
    output_2.Store(uint(int(0))*4+uint(_e175)*8, asuint(int(_e157)));
    const int _e179 = dependent_kind(sampled);
    uint _e180[2] = output;
    local_21 = _e180;
    uint _e188 = local_21[1];
    local_21[1] = (_e188 + uint((row + 1u)));
    uint _e192 = local_21[0];
    local_22 = uint(_e192);
    uint _e196 = local_21[1];
    output_2.Store(uint(int(1))*4+uint(_e196)*8, asuint(_e179));
    uint _e200[2] = input;
    local_23 = _e200;
    uint _e205 = local_23[1];
    local_23[1] = (_e205 + lane_4);
    uint _e209 = local_23[0];
    local_24 = uint(_e209);
    uint _e213 = local_23[1];
    int _e217 = asint(input_2.Load(uint(int(0))*4+uint(_e213)*12));
    uint _e218[2] = output;
    local_25 = _e218;
    uint _e226 = local_25[1];
    local_25[1] = (_e226 + uint((row + 2u)));
    uint _e230 = local_25[0];
    local_26 = uint(_e230);
    uint _e234 = local_25[1];
    output_2.Store(uint(int(0))*4+uint(_e234)*8, asuint(_e217));
    uint _e238[2] = input;
    lane_1 = ZeroValueuint();
    local_7 = ZeroValueuint();
    local_8 = ZeroValueuint();
    local_9 = ZeroValueint();
    rows_2 = _e238;
    lane_1 = lane_4;
    uint _e250[2] = rows_2;
    uint _e251 = lane_1;
    local_7 = _e251;
    local_8 = uint(int(1));
    local_27 = _e250;
    uint _e257 = local_7;
    uint _e259 = local_27[1];
    local_27[1] = (_e259 + _e257);
    uint _e263 = local_27[0];
    local_28 = uint(_e263);
    uint _e267 = local_27[1];
    uint _e270 = local_8;
    int _e272 = asint(input_2.Load(_e270*4+uint(_e267)*12));
    local_9 = _e272;
    int _e274 = local_9;
    const int _e275 = dependent_kind(_e274);
    uint _e276[2] = output;
    local_29 = _e276;
    uint _e284 = local_29[1];
    local_29[1] = (_e284 + uint((row + 2u)));
    uint _e288 = local_29[0];
    local_30 = uint(_e288);
    uint _e292 = local_29[1];
    output_2.Store(uint(int(1))*4+uint(_e292)*8, asuint(_e275));
}

float ZeroValuefloat() {
    return (float)0;
}

int naga_f2i32(float value) {
    return int(clamp(value, -2147483600.0, 2147483500.0));
}

[numthreads(4, 1, 1)]
void dependent_rows_float(uint3 blockIdx_1 : SV_GroupID, uint3 threadIdx_1 : SV_GroupThreadID)
{
    uint input_1[2] = (uint[2])0;
    uint output_1[2] = (uint[2])0;
    uint cursor_1 = (uint)0;
    uint rows_3[2] = (uint[2])0;
    uint local_31 = (uint)0;
    float value_1 = (float)0;
    uint local_32 = (uint)0;
    uint local_33 = (uint)0;
    float local_34 = (float)0;
    uint rows_4[2] = (uint[2])0;
    uint lane_2 = (uint)0;
    uint local_35 = (uint)0;
    uint local_36 = (uint)0;
    float local_37 = (float)0;
    uint rows_5[2] = (uint[2])0;
    uint lane_3 = (uint)0;
    uint local_38 = (uint)0;
    uint local_39 = (uint)0;
    float local_40 = (float)0;
    uint local_41[2] = (uint[2])0;
    uint local_42[2] = (uint[2])0;
    uint local_43 = (uint)0;
    uint local_44[2] = (uint[2])0;
    uint local_45 = (uint)0;
    uint local_46[2] = (uint[2])0;
    uint local_47 = (uint)0;
    uint local_48[2] = (uint[2])0;
    uint local_49 = (uint)0;
    uint local_50[2] = (uint[2])0;
    uint local_51 = (uint)0;
    uint local_52[2] = (uint[2])0;
    uint local_53 = (uint)0;
    uint local_54[2] = (uint[2])0;
    uint local_55 = (uint)0;
    uint local_56[2] = (uint[2])0;
    uint local_57 = (uint)0;
    uint local_58[2] = (uint[2])0;
    uint local_59 = (uint)0;
    uint local_60[2] = (uint[2])0;
    uint local_61 = (uint)0;

    input_1 = ZeroValuearray2_uint_();
    input_1[0] = 2u;
    input_1[1] = 0u;
    output_1 = ZeroValuearray2_uint_();
    output_1[0] = 3u;
    output_1[1] = 0u;
    uint count_3 = count_1.value;
    uint lane_5 = ((blockIdx_1.x * 4u) + threadIdx_1.x);
    if ((lane_5 >= count_3)) {
        return;
    }
    uint row_1 = (1u + (lane_5 * 4u));
    cursor_1 = lane_5;
    uint _e29[2] = input_1;
    local_31 = ZeroValueuint();
    value_1 = ZeroValuefloat();
    local_32 = ZeroValueuint();
    local_33 = ZeroValueuint();
    local_34 = ZeroValuefloat();
    rows_3 = _e29;
    uint _e42[2] = rows_3;
    uint _e43 = cursor_1;
    cursor_1 = (_e43 + uint(int(1)));
    local_31 = uint(_e43);
    uint _e50 = local_31;
    uint _e52 = local_41[1];
    local_41[1] = (_e52 + _e50);
    rows_3 = _e42;
    uint _e55[2] = rows_3;
    local_32 = uint(int(0));
    local_33 = uint(int(2));
    local_42 = _e55;
    uint _e63 = local_32;
    uint _e65 = local_42[1];
    local_42[1] = (_e65 + _e63);
    uint _e69 = local_42[0];
    local_43 = uint(_e69);
    uint _e73 = local_42[1];
    uint _e77 = local_33;
    float _e79 = asfloat(input_3.Load(_e77*4+uint(_e73)*12));
    local_34 = _e79;
    float _e81 = local_34;
    value_1 = _e81;
    float sampled_1 = value_1;
    uint _e86[2] = output_1;
    local_44 = _e86;
    uint _e91 = local_44[1];
    local_44[1] = (_e91 + row_1);
    uint _e95 = local_44[0];
    local_45 = uint(_e95);
    uint _e99 = local_44[1];
    output_3.Store(uint(int(0))*4+uint(_e99)*8, asuint(naga_f2i32(sampled_1)));
    uint _e104[2] = input_1;
    lane_2 = ZeroValueuint();
    local_35 = ZeroValueuint();
    local_36 = ZeroValueuint();
    local_37 = ZeroValuefloat();
    rows_4 = _e104;
    lane_2 = lane_5;
    uint _e116[2] = rows_4;
    uint _e117 = lane_2;
    local_35 = _e117;
    local_36 = uint(int(1));
    local_46 = _e116;
    uint _e123 = local_35;
    uint _e125 = local_46[1];
    local_46[1] = (_e125 + _e123);
    uint _e129 = local_46[0];
    local_47 = uint(_e129);
    uint _e133 = local_46[1];
    uint _e136 = local_36;
    float _e138 = asfloat(input_3.Load(_e136*4+uint(_e133)*12));
    local_37 = _e138;
    float _e140 = local_37;
    uint _e142[2] = output_1;
    local_48 = _e142;
    uint _e147 = local_48[1];
    local_48[1] = (_e147 + row_1);
    uint _e151 = local_48[0];
    local_49 = uint(_e151);
    uint _e155 = local_48[1];
    output_3.Store(uint(int(1))*4+uint(_e155)*8, asuint(naga_f2i32(_e140)));
    uint _e159 = cursor_1;
    uint _e161[2] = output_1;
    local_50 = _e161;
    uint _e169 = local_50[1];
    local_50[1] = (_e169 + uint((row_1 + 1u)));
    uint _e173 = local_50[0];
    local_51 = uint(_e173);
    uint _e177 = local_50[1];
    output_3.Store(uint(int(0))*4+uint(_e177)*8, asuint(int(_e159)));
    const int _e181 = dependent_kind_1(sampled_1);
    uint _e182[2] = output_1;
    local_52 = _e182;
    uint _e190 = local_52[1];
    local_52[1] = (_e190 + uint((row_1 + 1u)));
    uint _e194 = local_52[0];
    local_53 = uint(_e194);
    uint _e198 = local_52[1];
    output_3.Store(uint(int(1))*4+uint(_e198)*8, asuint(_e181));
    uint _e202[2] = input_1;
    local_54 = _e202;
    uint _e207 = local_54[1];
    local_54[1] = (_e207 + lane_5);
    uint _e211 = local_54[0];
    local_55 = uint(_e211);
    uint _e215 = local_54[1];
    float _e219 = asfloat(input_3.Load(uint(int(0))*4+uint(_e215)*12));
    uint _e221[2] = output_1;
    local_56 = _e221;
    uint _e229 = local_56[1];
    local_56[1] = (_e229 + uint((row_1 + 2u)));
    uint _e233 = local_56[0];
    local_57 = uint(_e233);
    uint _e237 = local_56[1];
    output_3.Store(uint(int(0))*4+uint(_e237)*8, asuint(naga_f2i32(_e219)));
    uint _e241[2] = input_1;
    lane_3 = ZeroValueuint();
    local_38 = ZeroValueuint();
    local_39 = ZeroValueuint();
    local_40 = ZeroValuefloat();
    rows_5 = _e241;
    lane_3 = lane_5;
    uint _e253[2] = rows_5;
    uint _e254 = lane_3;
    local_38 = _e254;
    local_39 = uint(int(1));
    local_58 = _e253;
    uint _e260 = local_38;
    uint _e262 = local_58[1];
    local_58[1] = (_e262 + _e260);
    uint _e266 = local_58[0];
    local_59 = uint(_e266);
    uint _e270 = local_58[1];
    uint _e273 = local_39;
    float _e275 = asfloat(input_3.Load(_e273*4+uint(_e270)*12));
    local_40 = _e275;
    float _e277 = local_40;
    const int _e278 = dependent_kind_1(_e277);
    uint _e279[2] = output_1;
    local_60 = _e279;
    uint _e287 = local_60[1];
    local_60[1] = (_e287 + uint((row_1 + 2u)));
    uint _e291 = local_60[0];
    local_61 = uint(_e291);
    uint _e295 = local_60[1];
    output_3.Store(uint(int(1))*4+uint(_e295)*8, asuint(_e278));
}
