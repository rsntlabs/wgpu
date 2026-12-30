RWByteAddressBuffer output : register(u0);

[numthreads(4, 1, 1)]
void nested_offsets(uint3 threadIdx : SV_GroupThreadID)
{
    int pair = (int)0;
    uint MiddleStart = (uint)0;
    uint LeafStart = (uint)0;
    uint First = (uint)0;
    uint Pair = (uint)0;
    uint Tail = (uint)0;
    uint Last = (uint)0;
    uint End = (uint)0;
    uint LocalPair = (uint)0;
    uint LeafPair = (uint)0;
    uint Sum = (uint)0;

    uint lane = threadIdx.x;
    uint base = (4u + (lane * 12u));
    pair = int(7);
    MiddleStart = 16u;
    LeafStart = 32u;
    First = 32u;
    Pair = 40u;
    Tail = 48u;
    Last = 64u;
    End = 80u;
    LocalPair = 56u;
    LeafPair = 8u;
    Sum = 40u;
    uint _e28 = MiddleStart;
    output.Store(base*4, asuint(_e28));
    uint _e31 = LeafStart;
    output.Store(uint((base + 1u))*4, asuint(_e31));
    uint _e36 = First;
    output.Store(uint((base + 2u))*4, asuint(_e36));
    uint _e41 = Pair;
    output.Store(uint((base + 3u))*4, asuint(_e41));
    uint _e46 = Tail;
    output.Store(uint((base + 4u))*4, asuint(_e46));
    uint _e51 = Last;
    output.Store(uint((base + 5u))*4, asuint(_e51));
    uint _e56 = End;
    output.Store(uint((base + 6u))*4, asuint(_e56));
    uint _e61 = LocalPair;
    output.Store(uint((base + 7u))*4, asuint(_e61));
    uint _e66 = LeafPair;
    output.Store(uint((base + 8u))*4, asuint(_e66));
    uint _e71 = Sum;
    output.Store(uint((base + 9u))*4, asuint(_e71));
    int _e76 = pair;
    output.Store(uint((base + 10u))*4, asuint(uint(_e76)));
    output.Store(uint((base + 11u))*4, asuint(lane));
}
