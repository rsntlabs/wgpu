static const uint RowIndex = 1u;
static const int ColumnIndex = int(2);

RWByteAddressBuffer output : register(u0);

uint selected_offset_0u()
{
    uint offset = (uint)0;

    offset = 16u;
    uint _e2 = offset;
    return _e2;
}

uint selected_offset_1u()
{
    uint offset_1 = (uint)0;

    offset_1 = 32u;
    uint _e2 = offset_1;
    return _e2;
}

[numthreads(4, 1, 1)]
void named_offsets(uint3 threadIdx : SV_GroupThreadID)
{
    int cursor = (int)0;
    uint LocalColumn = (uint)0;
    int LocalRow = (int)0;
    uint Zero = (uint)0;
    bool LastRow = (bool)0;
    uint Global = (uint)0;
    uint Local = (uint)0;
    uint Mixed = (uint)0;
    uint ZeroIndex = (uint)0;
    uint BoolIndex = (uint)0;
    uint Macro = (uint)0;

    uint lane = threadIdx.x;
    uint base = (4u + (lane * 10u));
    cursor = int(7);
    LocalColumn = 1u;
    LocalRow = int(1);
    Zero = 0u;
    LastRow = true;
    Global = 56u;
    Local = 52u;
    Mixed = 28u;
    ZeroIndex = 8u;
    BoolIndex = 48u;
    Macro = 56u;
    uint _e28 = Global;
    output.Store(base*4, asuint(_e28));
    uint _e31 = Local;
    output.Store(uint((base + 1u))*4, asuint(_e31));
    uint _e36 = Mixed;
    output.Store(uint((base + 2u))*4, asuint(_e36));
    uint _e41 = ZeroIndex;
    output.Store(uint((base + 3u))*4, asuint(_e41));
    uint _e46 = BoolIndex;
    output.Store(uint((base + 4u))*4, asuint(_e46));
    uint _e51 = Macro;
    output.Store(uint((base + 5u))*4, asuint(_e51));
    const uint _e56 = selected_offset_0u();
    output.Store(uint((base + 6u))*4, asuint(_e56));
    const uint _e61 = selected_offset_1u();
    output.Store(uint((base + 7u))*4, asuint(_e61));
    int _e66 = cursor;
    output.Store(uint((base + 8u))*4, asuint(uint(_e66)));
    output.Store(uint((base + 9u))*4, asuint(lane));
}
