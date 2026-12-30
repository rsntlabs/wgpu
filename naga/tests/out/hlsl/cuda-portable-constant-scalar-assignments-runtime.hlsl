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
void portable_assignments_int(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    int signed_value = (int)0;
    uint unsigned_value = (uint)0;
    uint stamp = (uint)0;

    uint count_2 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_2)) {
        return;
    }
    uint base = (1u + (lane * 4u));
    output.Store(uint(int(0))*4+base*8, asuint(int(3)));
    output.Store(uint(int(1))*4+base*8, asuint(int(7)));
    signed_value = int(0);
    unsigned_value = 0u;
    signed_value = int(-3);
    unsigned_value = 11u;
    int _e32 = signed_value;
    output.Store(uint(int(0))*4+uint((base + 1u))*8, asuint(asint(asuint(_e32) + asuint(int(5)))));
    uint _e42 = unsigned_value;
    output.Store(uint(int(1))*4+uint((base + 1u))*8, asuint(int(_e42)));
    stamp = (lane + 1u);
    uint _e54 = stamp;
    stamp = (_e54 * 4u);
    uint _e57 = stamp;
    uint _e61 = stamp;
    stamp = (_e61 + uint(int(1)));
    output.Store(uint((_e61 & 1u))*4+uint((base + 2u))*8, asuint(int(_e57)));
    uint _e71 = stamp;
    output.Store(uint(int(1))*4+uint((base + 2u))*8, asuint(int(_e71)));
}

[numthreads(4, 1, 1)]
void portable_assignments_unsigned(uint3 blockIdx_1 : SV_GroupID, uint3 threadIdx_1 : SV_GroupThreadID)
{
    int signed_value_1 = (int)0;
    uint unsigned_value_1 = (uint)0;
    uint stamp_1 = (uint)0;

    uint count_3 = count_1.value;
    uint lane_1 = ((blockIdx_1.x * 4u) + threadIdx_1.x);
    if ((lane_1 >= count_3)) {
        return;
    }
    uint base_1 = (1u + (lane_1 * 4u));
    output_1.Store(uint(int(0))*4+base_1*8, asuint(3u));
    output_1.Store(uint(int(1))*4+base_1*8, asuint(7u));
    signed_value_1 = int(0);
    unsigned_value_1 = 0u;
    signed_value_1 = int(-3);
    unsigned_value_1 = 11u;
    int _e32 = signed_value_1;
    output_1.Store(uint(int(0))*4+uint((base_1 + 1u))*8, asuint(uint(asint(asuint(_e32) + asuint(int(5))))));
    uint _e43 = unsigned_value_1;
    output_1.Store(uint(int(1))*4+uint((base_1 + 1u))*8, asuint(_e43));
    stamp_1 = (lane_1 + 1u);
    uint _e54 = stamp_1;
    stamp_1 = (_e54 * 4u);
    uint _e57 = stamp_1;
    uint _e61 = stamp_1;
    stamp_1 = (_e61 + uint(int(1)));
    output_1.Store(uint((_e61 & 1u))*4+uint((base_1 + 2u))*8, asuint(_e57));
    uint _e70 = stamp_1;
    output_1.Store(uint(int(1))*4+uint((base_1 + 2u))*8, asuint(_e70));
}
