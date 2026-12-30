RWByteAddressBuffer output : register(u0);

[numthreads(4, 1, 1)]
void indexed_offsets(uint3 threadIdx : SV_GroupThreadID)
{
    int cursor = (int)0;
    uint LeafValue = (uint)0;
    uint GridFirst = (uint)0;
    uint GridLast = (uint)0;
    uint Row = (uint)0;
    uint LeafObject = (uint)0;
    uint Hex = (uint)0;
    uint Octal = (uint)0;
    uint WideZero = (uint)0;
    uint Pair = (uint)0;
    uint Quad = (uint)0;
    uint Triple = (uint)0;

    uint lane = threadIdx.x;
    uint base = (4u + (lane * 12u));
    cursor = int(7);
    LeafValue = 32u;
    GridFirst = 40u;
    GridLast = 56u;
    Row = 48u;
    LeafObject = 20u;
    Hex = 32u;
    Octal = 56u;
    WideZero = 8u;
    Pair = 16u;
    Quad = 48u;
    Triple = 76u;
    uint _e30 = LeafValue;
    output.Store(base*4, asuint(_e30));
    uint _e33 = GridFirst;
    output.Store(uint((base + 1u))*4, asuint(_e33));
    uint _e38 = GridLast;
    output.Store(uint((base + 2u))*4, asuint(_e38));
    uint _e43 = Row;
    output.Store(uint((base + 3u))*4, asuint(_e43));
    uint _e48 = LeafObject;
    output.Store(uint((base + 4u))*4, asuint(_e48));
    uint _e53 = Hex;
    output.Store(uint((base + 5u))*4, asuint(_e53));
    uint _e58 = Octal;
    output.Store(uint((base + 6u))*4, asuint(_e58));
    uint _e63 = WideZero;
    output.Store(uint((base + 7u))*4, asuint(_e63));
    uint _e68 = Pair;
    output.Store(uint((base + 8u))*4, asuint(_e68));
    uint _e73 = Quad;
    output.Store(uint((base + 9u))*4, asuint(_e73));
    uint _e78 = Triple;
    output.Store(uint((base + 10u))*4, asuint(_e78));
    int _e83 = cursor;
    output.Store(uint((base + 11u))*4, asuint((uint(_e83) + lane)));
}
