struct type_17 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input_2 : register(t0);
RWByteAddressBuffer output_2 : register(u1);
cbuffer count : register(b2) { type_17 count; }
ByteAddressBuffer input_3 : register(t0);
RWByteAddressBuffer output_3 : register(u1);
cbuffer count_1 : register(b2) { type_17 count_1; }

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
void multi_axis_rows_int_2_3_(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint input[2] = (uint[2])0;
    uint output[2] = (uint[2])0;
    uint cursor = (uint)0;
    uint bytes = (uint)0;
    int local = (int)0;
    uint rows[2] = (uint[2])0;
    uint local_1 = (uint)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    uint local_5 = (uint)0;
    uint local_6 = (uint)0;
    int local_7 = (int)0;
    uint rows_1[2] = (uint[2])0;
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
    uint _e26 = cursor;
    cursor = (_e26 + uint(int(1)));
    local_1 = ZeroValueuint();
    local_2 = ZeroValueuint();
    local_3 = ZeroValueuint();
    local_4 = ZeroValueuint();
    local_5 = ZeroValueuint();
    local_6 = ZeroValueuint();
    local_7 = ZeroValueint();
    rows = _e25;
    uint _e46 = rows[1];
    rows[1] = (_e46 + _e26);
    uint _e50[2] = rows;
    local_1 = uint(int(0));
    local_2 = uint(int(1));
    local_3 = uint(asint(asuint(int(2)) - asuint(int(1))));
    local_4 = uint(asint(asuint(int(3)) - asuint(int(1))));
    local_5 = uint(asint(asuint(int(2)) - asuint(int(1))));
    local_6 = uint(int(2));
    local_8 = _e50;
    uint _e76 = local_1;
    uint _e78 = local_8[1];
    local_8[1] = (_e78 + _e76);
    uint _e82 = local_8[0];
    local_9 = uint(_e82);
    uint _e86 = local_8[1];
    uint _e90 = local_2;
    uint _e92 = local_3;
    uint _e94 = local_4;
    uint _e96 = local_5;
    uint _e98 = local_6;
    int _e100 = asint(input_2.Load(_e98*4+_e96*12+_e94*24+_e92*72+_e90*144+uint(_e86)*288));
    local_7 = _e100;
    int sample_ = local_7;
    uint base = (1u + (lane * 3u));
    bytes = 288u;
    uint _e110[2] = output;
    local_10 = _e110;
    uint _e115 = local_10[1];
    local_10[1] = (_e115 + base);
    uint _e119 = local_10[0];
    local_11 = uint(_e119);
    uint _e123 = local_10[1];
    output_2.Store(uint(int(0))*4+uint(_e123)*8, asuint(sample_));
    uint _e128 = cursor;
    uint _e130[2] = output;
    local_12 = _e130;
    uint _e135 = local_12[1];
    local_12[1] = (_e135 + base);
    uint _e139 = local_12[0];
    local_13 = uint(_e139);
    uint _e143 = local_12[1];
    output_2.Store(uint(int(1))*4+uint(_e143)*8, asuint(int(_e128)));
    uint _e147[2] = input;
    rows_1 = _e147;
    local = asint(asuint(asint(asuint(int(10)) * asuint(int(2)))) + asuint(int(3)));
    int _e155 = local;
    uint _e156[2] = output;
    local_14 = _e156;
    uint _e164 = local_14[1];
    local_14[1] = (_e164 + uint((base + 1u)));
    uint _e168 = local_14[0];
    local_15 = uint(_e168);
    uint _e172 = local_14[1];
    output_2.Store(uint(int(0))*4+uint(_e172)*8, asuint(_e155));
    uint _e176 = bytes;
    uint _e178[2] = output;
    local_16 = _e178;
    uint _e186 = local_16[1];
    local_16[1] = (_e186 + uint((base + 1u)));
    uint _e190 = local_16[0];
    local_17 = uint(_e190);
    uint _e194 = local_16[1];
    output_2.Store(uint(int(1))*4+uint(_e194)*8, asuint(int(_e176)));
}

float ZeroValuefloat() {
    return (float)0;
}

[numthreads(4, 1, 1)]
void multi_axis_rows_float_3_2_(uint3 blockIdx_1 : SV_GroupID, uint3 threadIdx_1 : SV_GroupThreadID)
{
    uint input_1[2] = (uint[2])0;
    uint output_1[2] = (uint[2])0;
    uint cursor_1 = (uint)0;
    uint bytes_1 = (uint)0;
    int local_18 = (int)0;
    uint rows_2[2] = (uint[2])0;
    uint local_19 = (uint)0;
    uint local_20 = (uint)0;
    uint local_21 = (uint)0;
    uint local_22 = (uint)0;
    uint local_23 = (uint)0;
    uint local_24 = (uint)0;
    float local_25 = (float)0;
    uint rows_3[2] = (uint[2])0;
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
    uint _e26 = cursor_1;
    cursor_1 = (_e26 + uint(int(1)));
    local_19 = ZeroValueuint();
    local_20 = ZeroValueuint();
    local_21 = ZeroValueuint();
    local_22 = ZeroValueuint();
    local_23 = ZeroValueuint();
    local_24 = ZeroValueuint();
    local_25 = ZeroValuefloat();
    rows_2 = _e25;
    uint _e46 = rows_2[1];
    rows_2[1] = (_e46 + _e26);
    uint _e50[2] = rows_2;
    local_19 = uint(int(0));
    local_20 = uint(int(1));
    local_21 = uint(asint(asuint(int(3)) - asuint(int(1))));
    local_22 = uint(asint(asuint(int(2)) - asuint(int(1))));
    local_23 = uint(asint(asuint(int(3)) - asuint(int(1))));
    local_24 = uint(int(2));
    local_26 = _e50;
    uint _e76 = local_19;
    uint _e78 = local_26[1];
    local_26[1] = (_e78 + _e76);
    uint _e82 = local_26[0];
    local_27 = uint(_e82);
    uint _e86 = local_26[1];
    uint _e90 = local_20;
    uint _e92 = local_21;
    uint _e94 = local_22;
    uint _e96 = local_23;
    uint _e98 = local_24;
    float _e100 = asfloat(input_3.Load(_e98*4+_e96*12+_e94*36+_e92*72+_e90*216+uint(_e86)*432));
    local_25 = _e100;
    float sample_1 = local_25;
    uint base_1 = (1u + (lane_1 * 3u));
    bytes_1 = 432u;
    uint _e110[2] = output_1;
    local_28 = _e110;
    uint _e115 = local_28[1];
    local_28[1] = (_e115 + base_1);
    uint _e119 = local_28[0];
    local_29 = uint(_e119);
    uint _e123 = local_28[1];
    output_3.Store(uint(int(0))*4+uint(_e123)*8, asuint(sample_1));
    uint _e128 = cursor_1;
    uint _e130[2] = output_1;
    local_30 = _e130;
    uint _e135 = local_30[1];
    local_30[1] = (_e135 + base_1);
    uint _e139 = local_30[0];
    local_31 = uint(_e139);
    uint _e143 = local_30[1];
    output_3.Store(uint(int(1))*4+uint(_e143)*8, asuint(float(_e128)));
    uint _e147[2] = input_1;
    rows_3 = _e147;
    local_18 = asint(asuint(asint(asuint(int(10)) * asuint(int(3)))) + asuint(int(2)));
    int _e155 = local_18;
    uint _e157[2] = output_1;
    local_32 = _e157;
    uint _e165 = local_32[1];
    local_32[1] = (_e165 + uint((base_1 + 1u)));
    uint _e169 = local_32[0];
    local_33 = uint(_e169);
    uint _e173 = local_32[1];
    output_3.Store(uint(int(0))*4+uint(_e173)*8, asuint(float(_e155)));
    uint _e177 = bytes_1;
    uint _e179[2] = output_1;
    local_34 = _e179;
    uint _e187 = local_34[1];
    local_34[1] = (_e187 + uint((base_1 + 1u)));
    uint _e191 = local_34[0];
    local_35 = uint(_e191);
    uint _e195 = local_34[1];
    output_3.Store(uint(int(1))*4+uint(_e195)*8, asuint(float(_e177)));
}
