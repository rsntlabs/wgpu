RWByteAddressBuffer output : register(u0);

[numthreads(4, 1, 1)]
void record_offsets(uint3 threadIdx : SV_GroupThreadID)
{
    int counter = (int)0;
    uint First = (uint)0;
    uint Second = (uint)0;
    uint Third = (uint)0;
    uint Pair = (uint)0;
    uint Triple = (uint)0;
    uint Quad = (uint)0;
    uint Tail = (uint)0;
    uint Items = (uint)0;
    uint ArrayTail = (uint)0;
    uint LocalSecond = (uint)0;

    uint lane = threadIdx.x;
    uint base = (4u + (lane * 12u));
    counter = int(7);
    First = 0u;
    Second = 4u;
    Third = 8u;
    Pair = 8u;
    Triple = 16u;
    Quad = 32u;
    Tail = 48u;
    Items = 4u;
    ArrayTail = 16u;
    LocalSecond = 4u;
    uint _e28 = First;
    output.Store(base*4, asuint(_e28));
    uint _e31 = Second;
    output.Store(uint((base + 1u))*4, asuint(_e31));
    uint _e36 = Third;
    output.Store(uint((base + 2u))*4, asuint(_e36));
    uint _e41 = Pair;
    output.Store(uint((base + 3u))*4, asuint(_e41));
    uint _e46 = Triple;
    output.Store(uint((base + 4u))*4, asuint(_e46));
    uint _e51 = Quad;
    output.Store(uint((base + 5u))*4, asuint(_e51));
    uint _e56 = Tail;
    output.Store(uint((base + 6u))*4, asuint(_e56));
    uint _e61 = Items;
    output.Store(uint((base + 7u))*4, asuint(_e61));
    uint _e66 = ArrayTail;
    output.Store(uint((base + 8u))*4, asuint(_e66));
    uint _e71 = LocalSecond;
    output.Store(uint((base + 9u))*4, asuint(_e71));
    int _e76 = counter;
    output.Store(uint((base + 10u))*4, asuint(uint(_e76)));
    output.Store(uint((base + 11u))*4, asuint(lane));
}
