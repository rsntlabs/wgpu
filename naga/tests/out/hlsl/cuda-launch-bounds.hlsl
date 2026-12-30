struct type_3 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

static uint3 threadIdx_2 = (uint3)0;
static uint3 blockIdx_2 = (uint3)0;
RWByteAddressBuffer output_4 : register(u0);
ByteAddressBuffer input_4 : register(t1);
cbuffer count_2 : register(b2) { type_3 count_2; }
RWByteAddressBuffer output_5 : register(u0);
ByteAddressBuffer input_5 : register(t1);
cbuffer count_3 : register(b2) { type_3 count_3; }

uint shifted_7u(uint value)
{
    return ((value * 3u) + 7u);
}

typedef uint ret_ZeroValuearray2_uint_[2];
ret_ZeroValuearray2_uint_ ZeroValuearray2_uint_() {
    return (uint[2])0;
}

uint ZeroValueuint() {
    return (uint)0;
}

[numthreads(2, 3, 2)]
void bounded(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    uint output[2] = (uint[2])0;
    uint input[2] = (uint[2])0;
    uint output_1[2] = (uint[2])0;
    uint input_1[2] = (uint[2])0;
    uint count = (uint)0;
    uint block_size = (uint)0;
    uint local_index = (uint)0;
    uint index = (uint)0;
    uint offset = (uint)0;
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    uint local_5 = (uint)0;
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

    output = ZeroValuearray2_uint_();
    output[0] = 2u;
    output[1] = 0u;
    input = ZeroValuearray2_uint_();
    input[0] = 3u;
    input[1] = 0u;
    uint count_4 = count_2.value;
    threadIdx_2 = threadIdx;
    blockIdx_2 = blockIdx;
    uint _e20[2] = output;
    uint _e22[2] = input;
    count = ZeroValueuint();
    block_size = ZeroValueuint();
    local_index = ZeroValueuint();
    index = ZeroValueuint();
    offset = ZeroValueuint();
    local = ZeroValueuint();
    local_1 = ZeroValueuint();
    local_2 = ZeroValueuint();
    local_3 = ZeroValueuint();
    local_4 = ZeroValueuint();
    local_5 = ZeroValueuint();
    output_1 = _e20;
    input_1 = _e22;
    count = count_4;
    block_size = ((2u * 3u) * 2u);
    uint3 _e55 = threadIdx_2;
    uint3 _e58 = threadIdx_2;
    uint3 _e61 = threadIdx_2;
    local_index = (_e55.x + (2u * (_e58.y + (3u * _e61.z))));
    uint3 _e71 = blockIdx_2;
    uint _e73 = block_size;
    uint _e75 = local_index;
    index = ((_e71.x * _e73) + _e75);
    uint _e78 = index;
    uint _e79 = count;
    if ((_e78 < _e79)) {
        uint _e81 = index;
        offset = (_e81 * 4u);
        uint _e86[2] = input_1;
        uint _e87 = index;
        local_1 = _e87;
        local_6 = _e86;
        uint _e90 = local_1;
        uint _e92 = local_6[1];
        local_6[1] = (_e92 + _e90);
        uint _e96 = local_6[0];
        local_7 = uint(_e96);
        uint _e100 = local_6[1];
        uint _e104 = asuint(input_4.Load(uint(_e100)*4));
        local_5 = _e104;
        uint _e106 = local_5;
        const uint _e107 = shifted_7u(_e106);
        uint _e109[2] = output_1;
        uint _e110 = offset;
        local = _e110;
        local_8 = _e109;
        uint _e113 = local;
        uint _e115 = local_8[1];
        local_8[1] = (_e115 + _e113);
        uint _e119 = local_8[0];
        local_9 = uint(_e119);
        uint _e123 = local_8[1];
        output_4.Store(uint(_e123)*4, asuint(_e107));
        uint _e127 = block_size;
        uint _e128[2] = output_1;
        uint _e129 = offset;
        local_2 = uint((_e129 + 1u));
        local_10 = _e128;
        uint _e135 = local_2;
        uint _e137 = local_10[1];
        local_10[1] = (_e137 + _e135);
        uint _e141 = local_10[0];
        local_11 = uint(_e141);
        uint _e145 = local_10[1];
        output_4.Store(uint(_e145)*4, asuint(_e127));
        uint _e148 = local_index;
        uint _e149[2] = output_1;
        uint _e150 = offset;
        local_3 = uint((_e150 + 2u));
        local_12 = _e149;
        uint _e156 = local_3;
        uint _e158 = local_12[1];
        local_12[1] = (_e158 + _e156);
        uint _e162 = local_12[0];
        local_13 = uint(_e162);
        uint _e166 = local_12[1];
        output_4.Store(uint(_e166)*4, asuint(_e148));
        uint3 _e170 = blockIdx_2;
        uint _e172[2] = output_1;
        uint _e173 = offset;
        local_4 = uint((_e173 + 3u));
        local_14 = _e172;
        uint _e179 = local_4;
        uint _e181 = local_14[1];
        local_14[1] = (_e181 + _e179);
        uint _e185 = local_14[0];
        local_15 = uint(_e185);
        uint _e189 = local_14[1];
        output_4.Store(uint(_e189)*4, asuint(_e170.x));
    }
}

[numthreads(2, 3, 2)]
void bounded_template_12u(uint3 threadIdx_1 : SV_GroupThreadID, uint3 blockIdx_1 : SV_GroupID)
{
    uint output_2[2] = (uint[2])0;
    uint input_2[2] = (uint[2])0;
    uint output_3[2] = (uint[2])0;
    uint input_3[2] = (uint[2])0;
    uint count_1 = (uint)0;
    uint block_size_1 = (uint)0;
    uint local_index_1 = (uint)0;
    uint index_1 = (uint)0;
    uint offset_1 = (uint)0;
    uint local_16 = (uint)0;
    uint local_17 = (uint)0;
    uint local_18 = (uint)0;
    uint local_19 = (uint)0;
    uint local_20 = (uint)0;
    uint local_21 = (uint)0;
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

    output_2 = ZeroValuearray2_uint_();
    output_2[0] = 2u;
    output_2[1] = 0u;
    input_2 = ZeroValuearray2_uint_();
    input_2[0] = 3u;
    input_2[1] = 0u;
    uint count_5 = count_3.value;
    threadIdx_2 = threadIdx_1;
    blockIdx_2 = blockIdx_1;
    uint _e20[2] = output_2;
    uint _e22[2] = input_2;
    count_1 = ZeroValueuint();
    block_size_1 = ZeroValueuint();
    local_index_1 = ZeroValueuint();
    index_1 = ZeroValueuint();
    offset_1 = ZeroValueuint();
    local_16 = ZeroValueuint();
    local_17 = ZeroValueuint();
    local_18 = ZeroValueuint();
    local_19 = ZeroValueuint();
    local_20 = ZeroValueuint();
    local_21 = ZeroValueuint();
    output_3 = _e20;
    input_3 = _e22;
    count_1 = count_5;
    block_size_1 = ((2u * 3u) * 2u);
    uint3 _e55 = threadIdx_2;
    uint3 _e58 = threadIdx_2;
    uint3 _e61 = threadIdx_2;
    local_index_1 = (_e55.x + (2u * (_e58.y + (3u * _e61.z))));
    uint3 _e71 = blockIdx_2;
    uint _e73 = block_size_1;
    uint _e75 = local_index_1;
    index_1 = ((_e71.x * _e73) + _e75);
    uint _e78 = index_1;
    uint _e79 = count_1;
    if ((_e78 < _e79)) {
        uint _e81 = index_1;
        offset_1 = (_e81 * 4u);
        uint _e86[2] = input_3;
        uint _e87 = index_1;
        local_17 = _e87;
        local_22 = _e86;
        uint _e90 = local_17;
        uint _e92 = local_22[1];
        local_22[1] = (_e92 + _e90);
        uint _e96 = local_22[0];
        local_23 = uint(_e96);
        uint _e100 = local_22[1];
        uint _e104 = asuint(input_5.Load(uint(_e100)*4));
        local_21 = _e104;
        uint _e106 = local_21;
        const uint _e107 = shifted_7u(_e106);
        uint _e109[2] = output_3;
        uint _e110 = offset_1;
        local_16 = _e110;
        local_24 = _e109;
        uint _e113 = local_16;
        uint _e115 = local_24[1];
        local_24[1] = (_e115 + _e113);
        uint _e119 = local_24[0];
        local_25 = uint(_e119);
        uint _e123 = local_24[1];
        output_5.Store(uint(_e123)*4, asuint(_e107));
        uint _e127 = block_size_1;
        uint _e128[2] = output_3;
        uint _e129 = offset_1;
        local_18 = uint((_e129 + 1u));
        local_26 = _e128;
        uint _e135 = local_18;
        uint _e137 = local_26[1];
        local_26[1] = (_e137 + _e135);
        uint _e141 = local_26[0];
        local_27 = uint(_e141);
        uint _e145 = local_26[1];
        output_5.Store(uint(_e145)*4, asuint(_e127));
        uint _e148 = local_index_1;
        uint _e149[2] = output_3;
        uint _e150 = offset_1;
        local_19 = uint((_e150 + 2u));
        local_28 = _e149;
        uint _e156 = local_19;
        uint _e158 = local_28[1];
        local_28[1] = (_e158 + _e156);
        uint _e162 = local_28[0];
        local_29 = uint(_e162);
        uint _e166 = local_28[1];
        output_5.Store(uint(_e166)*4, asuint(_e148));
        uint3 _e170 = blockIdx_2;
        uint _e172[2] = output_3;
        uint _e173 = offset_1;
        local_20 = uint((_e173 + 3u));
        local_30 = _e172;
        uint _e179 = local_20;
        uint _e181 = local_30[1];
        local_30[1] = (_e181 + _e179);
        uint _e185 = local_30[0];
        local_31 = uint(_e185);
        uint _e189 = local_30[1];
        output_5.Store(uint(_e189)*4, asuint(_e170.x));
    }
}
