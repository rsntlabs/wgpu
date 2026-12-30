struct type_13 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input_2 : register(t0);
RWByteAddressBuffer output_2 : register(u1);
cbuffer count : register(b2) { type_13 count; }
ByteAddressBuffer input_3 : register(t0);
RWByteAddressBuffer output_3 : register(u1);
cbuffer count_1 : register(b2) { type_13 count_1; }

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
void inner_axis_rows_int_3_(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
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
    int local_5 = (int)0;
    uint rows_1[2] = (uint[2])0;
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
    local_5 = ZeroValueint();
    rows = _e25;
    uint _e42 = rows[1];
    rows[1] = (_e42 + _e26);
    uint _e46[2] = rows;
    local_1 = uint(int(0));
    local_2 = uint(int(1));
    local_3 = uint(asint(asuint(int(3)) - asuint(int(1))));
    local_4 = uint(int(2));
    local_6 = _e46;
    uint _e62 = local_1;
    uint _e64 = local_6[1];
    local_6[1] = (_e64 + _e62);
    uint _e68 = local_6[0];
    local_7 = uint(_e68);
    uint _e72 = local_6[1];
    uint _e76 = local_2;
    uint _e78 = local_3;
    uint _e80 = local_4;
    int _e82 = asint(input_2.Load(_e80*4+_e78*12+_e76*36+uint(_e72)*72));
    local_5 = _e82;
    int sample_ = local_5;
    uint base = (1u + (lane * 3u));
    bytes = 72u;
    uint _e92[2] = output;
    local_8 = _e92;
    uint _e97 = local_8[1];
    local_8[1] = (_e97 + base);
    uint _e101 = local_8[0];
    local_9 = uint(_e101);
    uint _e105 = local_8[1];
    output_2.Store(uint(int(0))*4+uint(_e105)*8, asuint(sample_));
    uint _e110 = cursor;
    uint _e112[2] = output;
    local_10 = _e112;
    uint _e117 = local_10[1];
    local_10[1] = (_e117 + base);
    uint _e121 = local_10[0];
    local_11 = uint(_e121);
    uint _e125 = local_10[1];
    output_2.Store(uint(int(1))*4+uint(_e125)*8, asuint(int(_e110)));
    uint _e129[2] = input;
    rows_1 = _e129;
    local = int(3);
    int _e133 = local;
    uint _e134[2] = output;
    local_12 = _e134;
    uint _e142 = local_12[1];
    local_12[1] = (_e142 + uint((base + 1u)));
    uint _e146 = local_12[0];
    local_13 = uint(_e146);
    uint _e150 = local_12[1];
    output_2.Store(uint(int(0))*4+uint(_e150)*8, asuint(_e133));
    uint _e154 = bytes;
    uint _e156[2] = output;
    local_14 = _e156;
    uint _e164 = local_14[1];
    local_14[1] = (_e164 + uint((base + 1u)));
    uint _e168 = local_14[0];
    local_15 = uint(_e168);
    uint _e172 = local_14[1];
    output_2.Store(uint(int(1))*4+uint(_e172)*8, asuint(int(_e154)));
}

float ZeroValuefloat() {
    return (float)0;
}

[numthreads(4, 1, 1)]
void inner_axis_rows_float_4_(uint3 blockIdx_1 : SV_GroupID, uint3 threadIdx_1 : SV_GroupThreadID)
{
    uint input_1[2] = (uint[2])0;
    uint output_1[2] = (uint[2])0;
    uint cursor_1 = (uint)0;
    uint bytes_1 = (uint)0;
    int local_16 = (int)0;
    uint rows_2[2] = (uint[2])0;
    uint local_17 = (uint)0;
    uint local_18 = (uint)0;
    uint local_19 = (uint)0;
    uint local_20 = (uint)0;
    float local_21 = (float)0;
    uint rows_3[2] = (uint[2])0;
    uint local_22[2] = (uint[2])0;
    uint local_23 = (uint)0;
    uint local_24[2] = (uint[2])0;
    uint local_25 = (uint)0;
    uint local_26[2] = (uint[2])0;
    uint local_27 = (uint)0;
    uint local_28[2] = (uint[2])0;
    uint local_29 = (uint)0;
    uint local_30[2] = (uint[2])0;
    uint local_31 = (uint)0;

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
    local_17 = ZeroValueuint();
    local_18 = ZeroValueuint();
    local_19 = ZeroValueuint();
    local_20 = ZeroValueuint();
    local_21 = ZeroValuefloat();
    rows_2 = _e25;
    uint _e42 = rows_2[1];
    rows_2[1] = (_e42 + _e26);
    uint _e46[2] = rows_2;
    local_17 = uint(int(0));
    local_18 = uint(int(1));
    local_19 = uint(asint(asuint(int(4)) - asuint(int(1))));
    local_20 = uint(int(2));
    local_22 = _e46;
    uint _e62 = local_17;
    uint _e64 = local_22[1];
    local_22[1] = (_e64 + _e62);
    uint _e68 = local_22[0];
    local_23 = uint(_e68);
    uint _e72 = local_22[1];
    uint _e76 = local_18;
    uint _e78 = local_19;
    uint _e80 = local_20;
    float _e82 = asfloat(input_3.Load(_e80*4+_e78*12+_e76*48+uint(_e72)*96));
    local_21 = _e82;
    float sample_1 = local_21;
    uint base_1 = (1u + (lane_1 * 3u));
    bytes_1 = 96u;
    uint _e92[2] = output_1;
    local_24 = _e92;
    uint _e97 = local_24[1];
    local_24[1] = (_e97 + base_1);
    uint _e101 = local_24[0];
    local_25 = uint(_e101);
    uint _e105 = local_24[1];
    output_3.Store(uint(int(0))*4+uint(_e105)*8, asuint(sample_1));
    uint _e110 = cursor_1;
    uint _e112[2] = output_1;
    local_26 = _e112;
    uint _e117 = local_26[1];
    local_26[1] = (_e117 + base_1);
    uint _e121 = local_26[0];
    local_27 = uint(_e121);
    uint _e125 = local_26[1];
    output_3.Store(uint(int(1))*4+uint(_e125)*8, asuint(float(_e110)));
    uint _e129[2] = input_1;
    rows_3 = _e129;
    local_16 = int(4);
    int _e133 = local_16;
    uint _e135[2] = output_1;
    local_28 = _e135;
    uint _e143 = local_28[1];
    local_28[1] = (_e143 + uint((base_1 + 1u)));
    uint _e147 = local_28[0];
    local_29 = uint(_e147);
    uint _e151 = local_28[1];
    output_3.Store(uint(int(0))*4+uint(_e151)*8, asuint(float(_e133)));
    uint _e155 = bytes_1;
    uint _e157[2] = output_1;
    local_30 = _e157;
    uint _e165 = local_30[1];
    local_30[1] = (_e165 + uint((base_1 + 1u)));
    uint _e169 = local_30[0];
    local_31 = uint(_e169);
    uint _e173 = local_30[1];
    output_3.Store(uint(int(1))*4+uint(_e173)*8, asuint(float(_e155)));
}
