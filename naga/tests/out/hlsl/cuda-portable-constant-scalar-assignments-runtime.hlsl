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
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint stamp = (uint)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;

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
    local = uint((base + 1u));
    uint _e41 = local;
    output.Store(uint(int(0))*4+_e41*8, asuint(asint(asuint(_e32) + asuint(int(5)))));
    uint _e44 = unsigned_value;
    local_1 = uint((base + 1u));
    uint _e52 = local_1;
    output.Store(uint(int(1))*4+_e52*8, asuint(int(_e44)));
    stamp = (lane + 1u);
    uint _e58 = stamp;
    stamp = (_e58 * 4u);
    uint _e61 = stamp;
    local_2 = uint((base + 2u));
    uint _e66 = stamp;
    stamp = (_e66 + uint(int(1)));
    local_3 = uint((_e66 & 1u));
    uint _e75 = local_2;
    uint _e77 = local_3;
    output.Store(_e77*4+_e75*8, asuint(int(_e61)));
    uint _e79 = stamp;
    local_4 = uint((base + 2u));
    uint _e87 = local_4;
    output.Store(uint(int(1))*4+_e87*8, asuint(int(_e79)));
}

[numthreads(4, 1, 1)]
void portable_assignments_unsigned(uint3 blockIdx_1 : SV_GroupID, uint3 threadIdx_1 : SV_GroupThreadID)
{
    int signed_value_1 = (int)0;
    uint unsigned_value_1 = (uint)0;
    uint local_5 = (uint)0;
    uint local_6 = (uint)0;
    uint stamp_1 = (uint)0;
    uint local_7 = (uint)0;
    uint local_8 = (uint)0;
    uint local_9 = (uint)0;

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
    local_5 = uint((base_1 + 1u));
    uint _e42 = local_5;
    output_1.Store(uint(int(0))*4+_e42*8, asuint(uint(asint(asuint(_e32) + asuint(int(5))))));
    uint _e45 = unsigned_value_1;
    local_6 = uint((base_1 + 1u));
    uint _e52 = local_6;
    output_1.Store(uint(int(1))*4+_e52*8, asuint(_e45));
    stamp_1 = (lane_1 + 1u);
    uint _e58 = stamp_1;
    stamp_1 = (_e58 * 4u);
    uint _e61 = stamp_1;
    local_7 = uint((base_1 + 2u));
    uint _e66 = stamp_1;
    stamp_1 = (_e66 + uint(int(1)));
    local_8 = uint((_e66 & 1u));
    uint _e74 = local_7;
    uint _e76 = local_8;
    output_1.Store(_e76*4+_e74*8, asuint(_e61));
    uint _e78 = stamp_1;
    local_9 = uint((base_1 + 2u));
    uint _e85 = local_9;
    output_1.Store(uint(int(1))*4+_e85*8, asuint(_e78));
}
