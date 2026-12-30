struct type_11 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input_2 : register(t0);
RWByteAddressBuffer output_2 : register(u1);
cbuffer count : register(b2) { type_11 count; }
ByteAddressBuffer input_3 : register(t0);
RWByteAddressBuffer output_3 : register(u1);
cbuffer count_1 : register(b2) { type_11 count_1; }

typedef uint ret_ZeroValuearray2_uint_[2];
ret_ZeroValuearray2_uint_ ZeroValuearray2_uint_() {
    return (uint[2])0;
}

[numthreads(4, 1, 1)]
void portable_indices_int(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint input[2] = (uint[2])0;
    uint output[2] = (uint[2])0;
    uint cursor = (uint)0;
    uint row[2] = (uint[2])0;
    int local[4] = (int[4])0;
    uint subscript = (uint)0;
    uint local_1 = (uint)0;
    uint local_2 = (uint)0;
    uint local_3[2] = (uint[2])0;
    uint local_4 = (uint)0;
    uint local_5[2] = (uint[2])0;
    uint local_6 = (uint)0;
    uint local_7[2] = (uint[2])0;
    uint local_8 = (uint)0;
    uint local_9[2] = (uint[2])0;
    uint local_10 = (uint)0;
    uint local_11[2] = (uint[2])0;
    uint local_12 = (uint)0;
    uint local_13[2] = (uint[2])0;
    uint local_14 = (uint)0;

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
    row = _e25;
    uint _e32 = row[1];
    row[1] = (_e32 + _e26);
    local[0] = int(5);
    local[1] = int(11);
    local[2] = int(23);
    local[3] = int(31);
    subscript = 1u;
    uint _e46 = subscript;
    subscript = (_e46 + uint(int(1)));
    int observed = local[min(uint(_e46), 3u)];
    uint base = (1u + (lane * 3u));
    uint _e57[2] = row;
    local_1 = uint(int(0));
    local_3 = _e57;
    uint _e68 = local_1;
    uint _e70 = local_3[1];
    local_3[1] = (_e70 + _e68);
    uint _e74 = local_3[0];
    local_4 = uint(_e74);
    uint _e78 = local_3[1];
    int _e84 = asint(input_2.Load(uint(3u)*4+uint(1u)*16+uint(_e78)*32));
    int _e85 = local[2u];
    uint _e88[2] = output;
    local_5 = _e88;
    uint _e93 = local_5[1];
    local_5[1] = (_e93 + base);
    uint _e97 = local_5[0];
    local_6 = uint(_e97);
    uint _e101 = local_5[1];
    output_2.Store(uint(int(0))*4+uint(_e101)*8, asuint(asint(asuint(_e84) + asuint(_e85))));
    uint _e106[2] = row;
    local_2 = uint(int(0));
    local_7 = _e106;
    uint _e117 = local_2;
    uint _e119 = local_7[1];
    local_7[1] = (_e119 + _e117);
    uint _e123 = local_7[0];
    local_8 = uint(_e123);
    uint _e127 = local_7[1];
    int _e132 = asint(input_2.Load(uint(3u)*4+uint(1u)*16+uint(_e127)*32));
    int _e133 = local[2u];
    uint _e135[2] = output;
    local_9 = _e135;
    uint _e140 = local_9[1];
    local_9[1] = (_e140 + base);
    uint _e144 = local_9[0];
    local_10 = uint(_e144);
    uint _e148 = local_9[1];
    output_2.Store(uint(int(1))*4+uint(_e148)*8, asuint(asint(asuint(_e132) + asuint(_e133))));
    uint _e152 = cursor;
    uint _e154[2] = output;
    local_11 = _e154;
    uint _e162 = local_11[1];
    local_11[1] = (_e162 + uint((base + 1u)));
    uint _e166 = local_11[0];
    local_12 = uint(_e166);
    uint _e170 = local_11[1];
    output_2.Store(uint(int(0))*4+uint(_e170)*8, asuint(int(_e152)));
    uint _e174 = subscript;
    uint _e177[2] = output;
    local_13 = _e177;
    uint _e185 = local_13[1];
    local_13[1] = (_e185 + uint((base + 1u)));
    uint _e189 = local_13[0];
    local_14 = uint(_e189);
    uint _e193 = local_13[1];
    output_2.Store(uint(int(1))*4+uint(_e193)*8, asuint(asint(asuint(observed) + asuint(int(_e174)))));
}

[numthreads(4, 1, 1)]
void portable_indices_float(uint3 blockIdx_1 : SV_GroupID, uint3 threadIdx_1 : SV_GroupThreadID)
{
    uint input_1[2] = (uint[2])0;
    uint output_1[2] = (uint[2])0;
    uint cursor_1 = (uint)0;
    uint row_1[2] = (uint[2])0;
    float local_15[4] = (float[4])0;
    uint subscript_1 = (uint)0;
    uint local_16 = (uint)0;
    uint local_17 = (uint)0;
    uint local_18[2] = (uint[2])0;
    uint local_19 = (uint)0;
    uint local_20[2] = (uint[2])0;
    uint local_21 = (uint)0;
    uint local_22[2] = (uint[2])0;
    uint local_23 = (uint)0;
    uint local_24[2] = (uint[2])0;
    uint local_25 = (uint)0;
    uint local_26[2] = (uint[2])0;
    uint local_27 = (uint)0;
    uint local_28[2] = (uint[2])0;
    uint local_29 = (uint)0;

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
    row_1 = _e25;
    uint _e32 = row_1[1];
    row_1[1] = (_e32 + _e26);
    local_15[0] = float(int(5));
    local_15[1] = float(int(11));
    local_15[2] = float(int(23));
    local_15[3] = float(int(31));
    subscript_1 = 1u;
    uint _e50 = subscript_1;
    subscript_1 = (_e50 + uint(int(1)));
    float observed_1 = local_15[min(uint(_e50), 3u)];
    uint base_1 = (1u + (lane_1 * 3u));
    uint _e61[2] = row_1;
    local_16 = uint(int(0));
    local_18 = _e61;
    uint _e72 = local_16;
    uint _e74 = local_18[1];
    local_18[1] = (_e74 + _e72);
    uint _e78 = local_18[0];
    local_19 = uint(_e78);
    uint _e82 = local_18[1];
    float _e88 = asfloat(input_3.Load(uint(3u)*4+uint(1u)*16+uint(_e82)*32));
    float _e89 = local_15[2u];
    uint _e92[2] = output_1;
    local_20 = _e92;
    uint _e97 = local_20[1];
    local_20[1] = (_e97 + base_1);
    uint _e101 = local_20[0];
    local_21 = uint(_e101);
    uint _e105 = local_20[1];
    output_3.Store(uint(int(0))*4+uint(_e105)*8, asuint((_e88 + _e89)));
    uint _e110[2] = row_1;
    local_17 = uint(int(0));
    local_22 = _e110;
    uint _e121 = local_17;
    uint _e123 = local_22[1];
    local_22[1] = (_e123 + _e121);
    uint _e127 = local_22[0];
    local_23 = uint(_e127);
    uint _e131 = local_22[1];
    float _e136 = asfloat(input_3.Load(uint(3u)*4+uint(1u)*16+uint(_e131)*32));
    float _e137 = local_15[2u];
    uint _e139[2] = output_1;
    local_24 = _e139;
    uint _e144 = local_24[1];
    local_24[1] = (_e144 + base_1);
    uint _e148 = local_24[0];
    local_25 = uint(_e148);
    uint _e152 = local_24[1];
    output_3.Store(uint(int(1))*4+uint(_e152)*8, asuint((_e136 + _e137)));
    uint _e156 = cursor_1;
    uint _e158[2] = output_1;
    local_26 = _e158;
    uint _e166 = local_26[1];
    local_26[1] = (_e166 + uint((base_1 + 1u)));
    uint _e170 = local_26[0];
    local_27 = uint(_e170);
    uint _e174 = local_26[1];
    output_3.Store(uint(int(0))*4+uint(_e174)*8, asuint(float(_e156)));
    uint _e178 = subscript_1;
    uint _e181[2] = output_1;
    local_28 = _e181;
    uint _e189 = local_28[1];
    local_28[1] = (_e189 + uint((base_1 + 1u)));
    uint _e193 = local_28[0];
    local_29 = uint(_e193);
    uint _e197 = local_28[1];
    output_3.Store(uint(int(1))*4+uint(_e197)*8, asuint((observed_1 + float(_e178))));
}
