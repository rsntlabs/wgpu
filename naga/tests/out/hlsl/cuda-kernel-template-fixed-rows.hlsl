struct type_6 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_6 count; }
ByteAddressBuffer input_1 : register(t0);
RWByteAddressBuffer output_1 : register(u1);
cbuffer count_1 : register(b2) { type_6 count_1; }

[numthreads(4, 1, 1)]
void tile_rows_7_(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint count_2 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_2)) {
        return;
    }
    uint row = (1u + (lane * 2u));
    int _e20 = asint(input.Load(uint(int(2))*4+lane*12));
    output.Store(uint(int(0))*4+row*8, asuint(asint(asuint(_e20) + asuint(int(7)))));
    int _e32 = asint(input.Load(uint(int(0))*4+lane*12));
    output.Store(uint(int(1))*4+row*8, asuint(_e32));
}

[numthreads(4, 1, 1)]
void tile_rows_11_(uint3 blockIdx_1 : SV_GroupID, uint3 threadIdx_1 : SV_GroupThreadID)
{
    uint count_3 = count_1.value;
    uint lane_1 = ((blockIdx_1.x * 4u) + threadIdx_1.x);
    if ((lane_1 >= count_3)) {
        return;
    }
    uint row_1 = (1u + (lane_1 * 2u));
    int _e20 = asint(input_1.Load(uint(int(2))*4+lane_1*12));
    output_1.Store(uint(int(0))*4+row_1*8, asuint(asint(asuint(_e20) + asuint(int(11)))));
    int _e32 = asint(input_1.Load(uint(int(0))*4+lane_1*12));
    output_1.Store(uint(int(1))*4+row_1*8, asuint(_e32));
}
