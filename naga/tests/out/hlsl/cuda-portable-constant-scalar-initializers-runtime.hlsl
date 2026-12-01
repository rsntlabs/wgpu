struct type_5 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

RWByteAddressBuffer output : register(u0);
cbuffer count : register(b1) { type_5 count; }
RWByteAddressBuffer output_1 : register(u0);
cbuffer count_1 : register(b1) { type_5 count_1; }

[numthreads(4, 1, 1)]
void portable_initializers_int(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    int size = (int)0;
    uint direct = (uint)0;
    int signed_value = (int)0;
    uint unsigned_value = (uint)0;
    uint local = (uint)0;
    int flag = (int)0;
    uint local_1 = (uint)0;
    uint local_2 = (uint)0;
    uint stamp = (uint)0;
    uint sequence = (uint)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    uint local_5 = (uint)0;

    uint count_2 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_2)) {
        return;
    }
    uint base = (1u + (lane * 4u));
    size = int(3);
    direct = 7u;
    int _e19 = size;
    output.Store(uint(int(0))*4+base*8, asuint(_e19));
    uint _e25 = direct;
    output.Store(uint(int(1))*4+base*8, asuint(int(_e25)));
    signed_value = int(-3);
    unsigned_value = 11u;
    int _e35 = signed_value;
    local = uint((base + 1u));
    uint _e44 = local;
    output.Store(uint(int(0))*4+_e44*8, asuint(asint(asuint(_e35) + asuint(int(5)))));
    flag = int(1);
    int _e49 = flag;
    if ((_e49 != int(0))) {
        uint _e52 = unsigned_value;
        int _e53 = flag;
        local_1 = uint((base + 1u));
        local_2 = uint(int(1));
        uint _e64 = local_1;
        local_5 = _e64;
        uint _e66 = local_5;
        uint _e68 = local_2;
        output.Store(_e68*4+_e66*8, asuint(int((_e52 + uint(_e53)))));
    }
    stamp = (lane + 1u);
    uint _e73 = stamp;
    stamp = (_e73 * 4u);
    sequence = 20u;
    uint _e78 = sequence;
    uint _e79 = stamp;
    local_3 = uint((base + 2u));
    uint _e88 = local_3;
    output.Store(uint(int(0))*4+_e88*8, asuint(int((_e78 + _e79))));
    uint _e91 = stamp;
    local_4 = uint((base + 2u));
    uint _e99 = local_4;
    output.Store(uint(int(1))*4+_e99*8, asuint(int(_e91)));
}

[numthreads(4, 1, 1)]
void portable_initializers_unsigned(uint3 blockIdx_1 : SV_GroupID, uint3 threadIdx_1 : SV_GroupThreadID)
{
    int size_1 = (int)0;
    uint direct_1 = (uint)0;
    int signed_value_1 = (int)0;
    uint unsigned_value_1 = (uint)0;
    uint local_6 = (uint)0;
    int flag_1 = (int)0;
    uint local_7 = (uint)0;
    uint local_8 = (uint)0;
    uint stamp_1 = (uint)0;
    uint sequence_1 = (uint)0;
    uint local_9 = (uint)0;
    uint local_10 = (uint)0;
    uint local_11 = (uint)0;

    uint count_3 = count_1.value;
    uint lane_1 = ((blockIdx_1.x * 4u) + threadIdx_1.x);
    if ((lane_1 >= count_3)) {
        return;
    }
    uint base_1 = (1u + (lane_1 * 4u));
    size_1 = int(3);
    direct_1 = 7u;
    int _e19 = size_1;
    output_1.Store(uint(int(0))*4+base_1*8, asuint(uint(_e19)));
    uint _e26 = direct_1;
    output_1.Store(uint(int(1))*4+base_1*8, asuint(_e26));
    signed_value_1 = int(-3);
    unsigned_value_1 = 11u;
    int _e35 = signed_value_1;
    local_6 = uint((base_1 + 1u));
    uint _e45 = local_6;
    output_1.Store(uint(int(0))*4+_e45*8, asuint(uint(asint(asuint(_e35) + asuint(int(5))))));
    flag_1 = int(1);
    int _e50 = flag_1;
    if ((_e50 != int(0))) {
        uint _e53 = unsigned_value_1;
        int _e54 = flag_1;
        local_7 = uint((base_1 + 1u));
        local_8 = uint(int(1));
        uint _e64 = local_7;
        local_11 = _e64;
        uint _e66 = local_11;
        uint _e68 = local_8;
        output_1.Store(_e68*4+_e66*8, asuint((_e53 + uint(_e54))));
    }
    stamp_1 = (lane_1 + 1u);
    uint _e73 = stamp_1;
    stamp_1 = (_e73 * 4u);
    sequence_1 = 20u;
    uint _e78 = sequence_1;
    uint _e79 = stamp_1;
    local_9 = uint((base_1 + 2u));
    uint _e87 = local_9;
    output_1.Store(uint(int(0))*4+_e87*8, asuint((_e78 + _e79)));
    uint _e90 = stamp_1;
    local_10 = uint((base_1 + 2u));
    uint _e97 = local_10;
    output_1.Store(uint(int(1))*4+_e97*8, asuint(_e90));
}
