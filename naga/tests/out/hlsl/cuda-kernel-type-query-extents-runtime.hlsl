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
    uint row[2] = (uint[2])0;
    uint bytes = (uint)0;
    uint slice_bytes = (uint)0;
    uint outer = (uint)0;
    uint inner = (uint)0;
    uint local = (uint)0;
    uint local_1[2] = (uint[2])0;
    uint local_2 = (uint)0;
    uint local_3[2] = (uint[2])0;
    uint local_4 = (uint)0;
    uint local_5[2] = (uint[2])0;
    uint local_6 = (uint)0;
    uint local_7[2] = (uint[2])0;
    uint local_8 = (uint)0;
    uint local_9[2] = (uint[2])0;
    uint local_10 = (uint)0;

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
    bytes = 12u;
    slice_bytes = 12u;
    outer = 1u;
    inner = 1u;
    uint base = (1u + (lane * 3u));
    uint _e48[2] = row;
    local = uint(int(0));
    uint _e52 = outer;
    uint _e56 = inner;
    local_1 = _e48;
    uint _e63 = local;
    uint _e65 = local_1[1];
    local_1[1] = (_e65 + _e63);
    uint _e69 = local_1[0];
    local_2 = uint(_e69);
    uint _e73 = local_1[1];
    int _e80 = asint(input_2.Load(uint(int(2))*4+uint((_e56 - 1u))*12+uint((_e52 - 1u))*12+uint(_e73)*12));
    const int _e81 = sample_value(_e80);
    uint _e83[2] = output;
    local_3 = _e83;
    uint _e88 = local_3[1];
    local_3[1] = (_e88 + base);
    uint _e92 = local_3[0];
    local_4 = uint(_e92);
    uint _e96 = local_3[1];
    output_2.Store(uint(int(0))*4+uint(_e96)*8, asuint(_e81));
    uint _e101 = cursor;
    uint _e103[2] = output;
    local_5 = _e103;
    uint _e108 = local_5[1];
    local_5[1] = (_e108 + base);
    uint _e112 = local_5[0];
    local_6 = uint(_e112);
    uint _e116 = local_5[1];
    output_2.Store(uint(int(1))*4+uint(_e116)*8, asuint(int(_e101)));
    uint _e120 = bytes;
    uint _e122[2] = output;
    local_7 = _e122;
    uint _e130 = local_7[1];
    local_7[1] = (_e130 + uint((base + 1u)));
    uint _e134 = local_7[0];
    local_8 = uint(_e134);
    uint _e138 = local_7[1];
    output_2.Store(uint(int(0))*4+uint(_e138)*8, asuint(int(_e120)));
    uint _e142 = slice_bytes;
    uint _e144[2] = output;
    local_9 = _e144;
    uint _e152 = local_9[1];
    local_9[1] = (_e152 + uint((base + 1u)));
    uint _e156 = local_9[0];
    local_10 = uint(_e156);
    uint _e160 = local_9[1];
    output_2.Store(uint(int(1))*4+uint(_e160)*8, asuint(int(_e142)));
}

[numthreads(4, 1, 1)]
void query_extent_rows_float2_(uint3 blockIdx_1 : SV_GroupID, uint3 threadIdx_1 : SV_GroupThreadID)
{
    uint input_1[2] = (uint[2])0;
    uint output_1[2] = (uint[2])0;
    uint cursor_1 = (uint)0;
    uint row_1[2] = (uint[2])0;
    uint bytes_1 = (uint)0;
    uint slice_bytes_1 = (uint)0;
    uint outer_1 = (uint)0;
    uint inner_1 = (uint)0;
    uint local_11 = (uint)0;
    uint local_12[2] = (uint[2])0;
    uint local_13 = (uint)0;
    uint local_14[2] = (uint[2])0;
    uint local_15 = (uint)0;
    uint local_16[2] = (uint[2])0;
    uint local_17 = (uint)0;
    uint local_18[2] = (uint[2])0;
    uint local_19 = (uint)0;
    uint local_20[2] = (uint[2])0;
    uint local_21 = (uint)0;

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
    bytes_1 = 96u;
    slice_bytes_1 = 48u;
    outer_1 = 2u;
    inner_1 = 2u;
    uint base_1 = (1u + (lane_1 * 3u));
    uint _e48[2] = row_1;
    local_11 = uint(int(0));
    uint _e52 = outer_1;
    uint _e56 = inner_1;
    local_12 = _e48;
    uint _e63 = local_11;
    uint _e65 = local_12[1];
    local_12[1] = (_e65 + _e63);
    uint _e69 = local_12[0];
    local_13 = uint(_e69);
    uint _e73 = local_12[1];
    float2 _e80 = asfloat(input_3.Load2(uint(int(2))*8+uint((_e56 - 1u))*24+uint((_e52 - 1u))*48+uint(_e73)*96));
    const int _e81 = sample_value_1(_e80);
    uint _e83[2] = output_1;
    local_14 = _e83;
    uint _e88 = local_14[1];
    local_14[1] = (_e88 + base_1);
    uint _e92 = local_14[0];
    local_15 = uint(_e92);
    uint _e96 = local_14[1];
    output_3.Store(uint(int(0))*4+uint(_e96)*8, asuint(_e81));
    uint _e101 = cursor_1;
    uint _e103[2] = output_1;
    local_16 = _e103;
    uint _e108 = local_16[1];
    local_16[1] = (_e108 + base_1);
    uint _e112 = local_16[0];
    local_17 = uint(_e112);
    uint _e116 = local_16[1];
    output_3.Store(uint(int(1))*4+uint(_e116)*8, asuint(int(_e101)));
    uint _e120 = bytes_1;
    uint _e122[2] = output_1;
    local_18 = _e122;
    uint _e130 = local_18[1];
    local_18[1] = (_e130 + uint((base_1 + 1u)));
    uint _e134 = local_18[0];
    local_19 = uint(_e134);
    uint _e138 = local_18[1];
    output_3.Store(uint(int(0))*4+uint(_e138)*8, asuint(int(_e120)));
    uint _e142 = slice_bytes_1;
    uint _e144[2] = output_1;
    local_20 = _e144;
    uint _e152 = local_20[1];
    local_20[1] = (_e152 + uint((base_1 + 1u)));
    uint _e156 = local_20[0];
    local_21 = uint(_e156);
    uint _e160 = local_20[1];
    output_3.Store(uint(int(1))*4+uint(_e160)*8, asuint(int(_e142)));
}
