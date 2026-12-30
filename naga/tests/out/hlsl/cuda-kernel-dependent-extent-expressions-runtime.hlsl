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

[numthreads(4, 1, 1)]
void extent_expr_rows_int_3_2_(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint input[2] = (uint[2])0;
    uint output[2] = (uint[2])0;
    uint cursor = (uint)0;
    uint row[2] = (uint[2])0;
    uint bytes = (uint)0;
    uint slice_bytes = (uint)0;
    uint local = (uint)0;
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
    uint base = (1u + (lane * 3u));
    bytes = 96u;
    slice_bytes = 12u;
    uint _e44[2] = row;
    local = uint(int(0));
    local_1 = uint(asint(asuint(asint(asuint(asint(asuint(int(3)) + asuint(int(1)))) * asuint(int(2)))) - asuint(int(1))));
    local_2 = uint(asint(asuint(asint(asuint(int(3)) - asuint(int(2)))) - asuint(int(1))));
    local_3 = _e44;
    uint _e67 = local;
    uint _e69 = local_3[1];
    local_3[1] = (_e69 + _e67);
    uint _e73 = local_3[0];
    local_4 = uint(_e73);
    uint _e77 = local_3[1];
    uint _e81 = local_1;
    uint _e83 = local_2;
    int _e86 = asint(input_2.Load(uint(int(2))*4+_e83*12+_e81*12+uint(_e77)*96));
    uint _e88[2] = output;
    local_5 = _e88;
    uint _e93 = local_5[1];
    local_5[1] = (_e93 + base);
    uint _e97 = local_5[0];
    local_6 = uint(_e97);
    uint _e101 = local_5[1];
    output_2.Store(uint(int(0))*4+uint(_e101)*8, asuint(_e86));
    uint _e106 = cursor;
    uint _e108[2] = output;
    local_7 = _e108;
    uint _e113 = local_7[1];
    local_7[1] = (_e113 + base);
    uint _e117 = local_7[0];
    local_8 = uint(_e117);
    uint _e121 = local_7[1];
    output_2.Store(uint(int(1))*4+uint(_e121)*8, asuint(int(_e106)));
    uint _e125 = bytes;
    uint _e127[2] = output;
    local_9 = _e127;
    uint _e135 = local_9[1];
    local_9[1] = (_e135 + uint((base + 1u)));
    uint _e139 = local_9[0];
    local_10 = uint(_e139);
    uint _e143 = local_9[1];
    output_2.Store(uint(int(0))*4+uint(_e143)*8, asuint(int(_e125)));
    uint _e147 = slice_bytes;
    uint _e149[2] = output;
    local_11 = _e149;
    uint _e157 = local_11[1];
    local_11[1] = (_e157 + uint((base + 1u)));
    uint _e161 = local_11[0];
    local_12 = uint(_e161);
    uint _e165 = local_11[1];
    output_2.Store(uint(int(1))*4+uint(_e165)*8, asuint(int(_e147)));
}

[numthreads(4, 1, 1)]
void extent_expr_rows_float_4_1_(uint3 blockIdx_1 : SV_GroupID, uint3 threadIdx_1 : SV_GroupThreadID)
{
    uint input_1[2] = (uint[2])0;
    uint output_1[2] = (uint[2])0;
    uint cursor_1 = (uint)0;
    uint row_1[2] = (uint[2])0;
    uint bytes_1 = (uint)0;
    uint slice_bytes_1 = (uint)0;
    uint local_13 = (uint)0;
    uint local_14 = (uint)0;
    uint local_15 = (uint)0;
    uint local_16[2] = (uint[2])0;
    uint local_17 = (uint)0;
    uint local_18[2] = (uint[2])0;
    uint local_19 = (uint)0;
    uint local_20[2] = (uint[2])0;
    uint local_21 = (uint)0;
    uint local_22[2] = (uint[2])0;
    uint local_23 = (uint)0;
    uint local_24[2] = (uint[2])0;
    uint local_25 = (uint)0;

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
    uint base_1 = (1u + (lane_1 * 3u));
    bytes_1 = 180u;
    slice_bytes_1 = 36u;
    uint _e44[2] = row_1;
    local_13 = uint(int(0));
    local_14 = uint(asint(asuint(asint(asuint(asint(asuint(int(4)) + asuint(int(1)))) * asuint(int(1)))) - asuint(int(1))));
    local_15 = uint(asint(asuint(asint(asuint(int(4)) - asuint(int(1)))) - asuint(int(1))));
    local_16 = _e44;
    uint _e67 = local_13;
    uint _e69 = local_16[1];
    local_16[1] = (_e69 + _e67);
    uint _e73 = local_16[0];
    local_17 = uint(_e73);
    uint _e77 = local_16[1];
    uint _e81 = local_14;
    uint _e83 = local_15;
    float _e86 = asfloat(input_3.Load(uint(int(2))*4+_e83*12+_e81*36+uint(_e77)*180));
    uint _e88[2] = output_1;
    local_18 = _e88;
    uint _e93 = local_18[1];
    local_18[1] = (_e93 + base_1);
    uint _e97 = local_18[0];
    local_19 = uint(_e97);
    uint _e101 = local_18[1];
    output_3.Store(uint(int(0))*4+uint(_e101)*8, asuint(_e86));
    uint _e106 = cursor_1;
    uint _e108[2] = output_1;
    local_20 = _e108;
    uint _e113 = local_20[1];
    local_20[1] = (_e113 + base_1);
    uint _e117 = local_20[0];
    local_21 = uint(_e117);
    uint _e121 = local_20[1];
    output_3.Store(uint(int(1))*4+uint(_e121)*8, asuint(float(_e106)));
    uint _e125 = bytes_1;
    uint _e127[2] = output_1;
    local_22 = _e127;
    uint _e135 = local_22[1];
    local_22[1] = (_e135 + uint((base_1 + 1u)));
    uint _e139 = local_22[0];
    local_23 = uint(_e139);
    uint _e143 = local_22[1];
    output_3.Store(uint(int(0))*4+uint(_e143)*8, asuint(float(_e125)));
    uint _e147 = slice_bytes_1;
    uint _e149[2] = output_1;
    local_24 = _e149;
    uint _e157 = local_24[1];
    local_24[1] = (_e157 + uint((base_1 + 1u)));
    uint _e161 = local_24[0];
    local_25 = uint(_e161);
    uint _e165 = local_24[1];
    output_3.Store(uint(int(1))*4+uint(_e165)*8, asuint(float(_e147)));
}
