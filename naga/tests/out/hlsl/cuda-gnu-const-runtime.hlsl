struct type_4 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input_1 : register(t0);
RWByteAddressBuffer output_1 : register(u1);
cbuffer count : register(b2) { type_4 count; }

int gnu_const_copy_int(int value_3)
{
    return value_3;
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
void gnu_const_runtime(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint input[2] = (uint[2])0;
    uint output[2] = (uint[2])0;
    int value = (int)0;
    uint fixed[2] = (uint[2])0;
    uint alias[2] = (uint[2])0;
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint value_1[2] = (uint[2])0;
    uint local_2 = (uint)0;
    int local_3 = (int)0;
    uint value_2[2] = (uint[2])0;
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
    uint local_18 = (uint)0;
    uint local_19[2] = (uint[2])0;
    uint local_20 = (uint)0;
    uint local_21[2] = (uint[2])0;
    uint local_22 = (uint)0;
    uint local_23[2] = (uint[2])0;
    uint local_24 = (uint)0;
    uint local_25[2] = (uint[2])0;
    uint local_26 = (uint)0;

    input = ZeroValuearray2_uint_();
    input[0] = 2u;
    input[1] = 0u;
    output = ZeroValuearray2_uint_();
    output[0] = 3u;
    output[1] = 0u;
    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint _e24[2] = input;
    local_6 = _e24;
    uint _e27 = local_6[1];
    local_6[1] = (_e27 + lane);
    uint _e31 = local_6[0];
    local_7 = uint(_e31);
    uint _e35 = local_6[1];
    int frozen = asint(input_1.Load(uint(_e35)*4));
    value = frozen;
    fixed = ZeroValuearray2_uint_();
    fixed[0] = 4u;
    fixed[1] = 0u;
    uint _e47[2] = input;
    alias = _e47;
    uint _e50 = alias[1];
    alias[1] = (_e50 + lane);
    uint base = (4u + (lane * 12u));
    uint _e58[2] = alias;
    local_2 = ZeroValueuint();
    local_3 = ZeroValueint();
    value_1 = _e58;
    uint _e65[2] = value_1;
    local_2 = uint(int(0));
    local_8 = _e65;
    uint _e70 = local_2;
    uint _e72 = local_8[1];
    local_8[1] = (_e72 + _e70);
    uint _e76 = local_8[0];
    local_9 = uint(_e76);
    uint _e80 = local_8[1];
    int _e83 = asint(input_1.Load(uint(_e80)*4));
    local_3 = _e83;
    int _e85 = local_3;
    uint _e88[2] = output;
    local_10 = _e88;
    uint _e91 = local_10[1];
    local_10[1] = (_e91 + base);
    uint _e95 = local_10[0];
    local_11 = uint(_e95);
    uint _e99 = local_10[1];
    output_1.Store(uint(_e99)*4, asuint(uint(_e85)));
    local = 1u;
    uint _e105 = local;
    uint _e106[2] = output;
    local_12 = _e106;
    uint _e112 = local_12[1];
    local_12[1] = (_e112 + uint((base + 1u)));
    uint _e116 = local_12[0];
    local_13 = uint(_e116);
    uint _e120 = local_12[1];
    output_1.Store(uint(_e120)*4, asuint(_e105));
    local_1 = 2u;
    uint _e125 = local_1;
    uint _e126[2] = output;
    local_14 = _e126;
    uint _e132 = local_14[1];
    local_14[1] = (_e132 + uint((base + 2u)));
    uint _e136 = local_14[0];
    local_15 = uint(_e136);
    uint _e140 = local_14[1];
    output_1.Store(uint(_e140)*4, asuint(_e125));
    uint _e144[2] = fixed;
    local_16 = _e144;
    uint _e147 = local_16[0];
    local_17 = uint(_e147);
    uint _e151 = local_16[1];
    local_18 = uint(_e151);
    int _e154 = value;
    value = asint(asuint(_e154) + asuint(int(1)));
    int _e157 = value;
    uint _e159[2] = output;
    local_19 = _e159;
    uint _e165 = local_19[1];
    local_19[1] = (_e165 + uint((base + 3u)));
    uint _e169 = local_19[0];
    local_20 = uint(_e169);
    uint _e173 = local_19[1];
    output_1.Store(uint(_e173)*4, asuint(uint(_e157)));
    const int _e176 = gnu_const_copy_int(frozen);
    uint _e178[2] = output;
    local_21 = _e178;
    uint _e184 = local_21[1];
    local_21[1] = (_e184 + uint((base + 4u)));
    uint _e188 = local_21[0];
    local_22 = uint(_e188);
    uint _e192 = local_21[1];
    output_1.Store(uint(_e192)*4, asuint(uint(_e176)));
    uint _e195[2] = input;
    local_4 = ZeroValueuint();
    local_5 = ZeroValueint();
    value_2 = _e195;
    uint _e202 = value_2[1];
    value_2[1] = (_e202 + lane);
    uint _e206[2] = value_2;
    local_4 = uint(int(0));
    local_23 = _e206;
    uint _e211 = local_4;
    uint _e213 = local_23[1];
    local_23[1] = (_e213 + _e211);
    uint _e217 = local_23[0];
    local_24 = uint(_e217);
    uint _e221 = local_23[1];
    int _e224 = asint(input_1.Load(uint(_e221)*4));
    local_5 = _e224;
    int _e226 = local_5;
    uint _e228[2] = output;
    local_25 = _e228;
    uint _e234 = local_25[1];
    local_25[1] = (_e234 + uint((base + 5u)));
    uint _e238 = local_25[0];
    local_26 = uint(_e238);
    uint _e242 = local_25[1];
    output_1.Store(uint(_e242)*4, asuint(uint(_e226)));
}
