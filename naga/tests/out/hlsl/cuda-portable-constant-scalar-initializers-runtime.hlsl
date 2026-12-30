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
    int flag = (int)0;
    uint local = (uint)0;
    uint stamp = (uint)0;
    uint sequence = (uint)0;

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
    output.Store(uint(int(0))*4+uint((base + 1u))*8, asuint(asint(asuint(_e35) + asuint(int(5)))));
    flag = int(1);
    int _e47 = flag;
    if ((_e47 != int(0))) {
        uint _e50 = unsigned_value;
        int _e51 = flag;
        local = uint(int(1));
        uint _e62 = local;
        output.Store(_e62*4+uint((base + 1u))*8, asuint(int((_e50 + uint(_e51)))));
    }
    stamp = (lane + 1u);
    uint _e67 = stamp;
    stamp = (_e67 * 4u);
    sequence = 20u;
    uint _e72 = sequence;
    uint _e73 = stamp;
    output.Store(uint(int(0))*4+uint((base + 2u))*8, asuint(int((_e72 + _e73))));
    uint _e83 = stamp;
    output.Store(uint(int(1))*4+uint((base + 2u))*8, asuint(int(_e83)));
}

[numthreads(4, 1, 1)]
void portable_initializers_unsigned(uint3 blockIdx_1 : SV_GroupID, uint3 threadIdx_1 : SV_GroupThreadID)
{
    int size_1 = (int)0;
    uint direct_1 = (uint)0;
    int signed_value_1 = (int)0;
    uint unsigned_value_1 = (uint)0;
    int flag_1 = (int)0;
    uint local_1 = (uint)0;
    uint stamp_1 = (uint)0;
    uint sequence_1 = (uint)0;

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
    output_1.Store(uint(int(0))*4+uint((base_1 + 1u))*8, asuint(uint(asint(asuint(_e35) + asuint(int(5))))));
    flag_1 = int(1);
    int _e48 = flag_1;
    if ((_e48 != int(0))) {
        uint _e51 = unsigned_value_1;
        int _e52 = flag_1;
        local_1 = uint(int(1));
        uint _e62 = local_1;
        output_1.Store(_e62*4+uint((base_1 + 1u))*8, asuint((_e51 + uint(_e52))));
    }
    stamp_1 = (lane_1 + 1u);
    uint _e67 = stamp_1;
    stamp_1 = (_e67 * 4u);
    sequence_1 = 20u;
    uint _e72 = sequence_1;
    uint _e73 = stamp_1;
    output_1.Store(uint(int(0))*4+uint((base_1 + 2u))*8, asuint((_e72 + _e73)));
    uint _e82 = stamp_1;
    output_1.Store(uint(int(1))*4+uint((base_1 + 2u))*8, asuint(_e82));
}
