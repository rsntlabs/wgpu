struct Settings_cuda_record_0_ {
    uint scale;
    uint bias;
};

struct type_3 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer addend : register(t0, space1);
ByteAddressBuffer weights : register(t1, space1);
ByteAddressBuffer settings : register(t2, space1);
RWByteAddressBuffer output_2 : register(u0);
ByteAddressBuffer input_3 : register(t1);
cbuffer count : register(b2) { type_3 count; }
RWByteAddressBuffer output_3 : register(u0);
ByteAddressBuffer input_4 : register(t1);
cbuffer count_1 : register(b2) { type_3 count_1; }

uint ZeroValueuint() {
    return (uint)0;
}

uint weighted_unsigned(uint input_2, uint index_1)
{
    uint index_2 = (uint)0;
    uint local_16 = (uint)0;
    uint local_17 = (uint)0;

    uint _e4 = asuint(settings.Load(0));
    index_2 = ZeroValueuint();
    local_16 = ZeroValueuint();
    local_17 = ZeroValueuint();
    index_2 = index_1;
    uint _e13 = index_2;
    local_16 = _e13;
    uint _e15 = local_16;
    uint _e18 = asuint(weights.Load(_e15*4));
    local_17 = _e18;
    uint _e20 = local_17;
    uint _e23 = asuint(addend.Load(0));
    return (((input_2 * _e4) + _e20) + _e23);
}

uint naga_mod(uint lhs, uint rhs) {
    return lhs % (rhs == 0u ? 1u : rhs);
}

typedef uint ret_ZeroValuearray2_uint_[2];
ret_ZeroValuearray2_uint_ ZeroValuearray2_uint_() {
    return (uint[2])0;
}

[numthreads(4, 1, 1)]
void constant_memory(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint output[2] = (uint[2])0;
    uint input[2] = (uint[2])0;
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint value[2] = (uint[2])0;
    uint local_2[2] = (uint[2])0;
    uint local_3 = (uint)0;
    uint local_4[2] = (uint[2])0;
    uint local_5 = (uint)0;

    output = ZeroValuearray2_uint_();
    output[0] = 2u;
    output[1] = 0u;
    input = ZeroValuearray2_uint_();
    input[0] = 3u;
    input[1] = 0u;
    uint count_2 = count.value;
    uint index_3 = ((blockIdx.x * 4u) + threadIdx.x);
    if ((index_3 < count_2)) {
        uint _e24[2] = input;
        local_2 = _e24;
        uint _e27 = local_2[1];
        local_2[1] = (_e27 + index_3);
        uint _e31 = local_2[0];
        local_3 = uint(_e31);
        uint _e35 = local_2[1];
        uint _e39 = asuint(input_3.Load(uint(_e35)*4));
        const uint _e42 = weighted_unsigned(_e39, naga_mod(index_3, 4u));
        uint _e45 = asuint(settings.Load(4));
        value = ZeroValuearray2_uint_();
        value[0] = 4u;
        value[1] = 0u;
        local = 31u;
        uint _e55 = local;
        local_1 = 41u;
        uint _e59 = local_1;
        uint _e62[2] = output;
        local_4 = _e62;
        uint _e65 = local_4[1];
        local_4[1] = (_e65 + index_3);
        uint _e69 = local_4[0];
        local_5 = uint(_e69);
        uint _e73 = local_4[1];
        output_2.Store(uint(_e73)*4, asuint((((_e42 + _e45) + _e55) + _e59)));
    }
}

Settings_cuda_record_0_ ConstructSettings_cuda_record_0_(uint arg0, uint arg1) {
    Settings_cuda_record_0_ ret = (Settings_cuda_record_0_)0;
    ret.scale = arg0;
    ret.bias = arg1;
    return ret;
}

[numthreads(4, 1, 1)]
void constant_references(uint3 blockIdx_1 : SV_GroupID, uint3 threadIdx_1 : SV_GroupThreadID)
{
    uint output_1[2] = (uint[2])0;
    uint input_1[2] = (uint[2])0;
    Settings_cuda_record_0_ current = (Settings_cuda_record_0_)0;
    uint view[2] = (uint[2])0;
    uint local_6 = (uint)0;
    uint local_7 = (uint)0;
    uint values[2] = (uint[2])0;
    uint index = (uint)0;
    uint local_8 = (uint)0;
    uint local_9 = (uint)0;
    uint value_1[2] = (uint[2])0;
    uint local_10[2] = (uint[2])0;
    uint local_11 = (uint)0;
    uint local_12[2] = (uint[2])0;
    uint local_13 = (uint)0;
    uint local_14[2] = (uint[2])0;
    uint local_15 = (uint)0;

    output_1 = ZeroValuearray2_uint_();
    output_1[0] = 2u;
    output_1[1] = 0u;
    input_1 = ZeroValuearray2_uint_();
    input_1[0] = 3u;
    input_1[1] = 0u;
    uint count_3 = count_1.value;
    uint index_4 = ((blockIdx_1.x * 4u) + threadIdx_1.x);
    if ((index_4 >= count_3)) {
        return;
    }
    Settings_cuda_record_0_ _e24 = ConstructSettings_cuda_record_0_(asuint(settings.Load(0)), asuint(settings.Load(4)));
    current = _e24;
    view = ZeroValuearray2_uint_();
    view[0] = 4u;
    view[1] = 0u;
    uint _e33[2] = input_1;
    index = ZeroValueuint();
    local_8 = ZeroValueuint();
    local_9 = ZeroValueuint();
    values = ZeroValuearray2_uint_();
    values[0] = 4u;
    values[1] = 0u;
    index = naga_mod((index_4 + 1u), 4u);
    uint _e52[2] = values;
    uint _e53 = index;
    local_8 = _e53;
    local_10 = _e52;
    uint _e56 = local_8;
    uint _e58 = local_10[1];
    local_10[1] = (_e58 + _e56);
    uint _e62 = local_10[0];
    local_11 = uint(_e62);
    uint _e66 = local_10[1];
    uint _e70 = asuint(weights.Load(uint(_e66)*4));
    local_9 = _e70;
    uint _e72 = local_9;
    local_12 = _e33;
    uint _e75 = local_12[1];
    local_12[1] = (_e75 + index_4);
    uint _e79 = local_12[0];
    local_13 = uint(_e79);
    uint _e83 = local_12[1];
    uint _e87 = asuint(input_4.Load(uint(_e83)*4));
    uint _e90 = asuint(addend.Load(0));
    uint _e93 = current.scale;
    uint _e96 = current.bias;
    uint _e99[2] = view;
    value_1 = _e99;
    local_6 = 37u;
    uint _e103 = local_6;
    local_7 = 43u;
    uint _e107 = local_7;
    uint _e110[2] = output_1;
    local_14 = _e110;
    uint _e113 = local_14[1];
    local_14[1] = (_e113 + index_4);
    uint _e117 = local_14[0];
    local_15 = uint(_e117);
    uint _e121 = local_14[1];
    output_3.Store(uint(_e121)*4, asuint(((((((_e87 + _e72) + _e90) + _e93) + _e96) + _e103) + _e107)));
}
