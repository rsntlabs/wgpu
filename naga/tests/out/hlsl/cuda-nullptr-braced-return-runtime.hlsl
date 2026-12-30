struct type_3 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_3 count; }

void null_return_empty()
{
    return;
}

void null_return_copy()
{
    return;
}

uint null_return_tag()
{
    return 17u;
}

void null_return_template_decltype_u0028_nullptr_u0029_()
{
    return;
}

bool ZeroValuebool() {
    return (bool)0;
}

[numthreads(4, 1, 1)]
void nullptr_braced_return(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint counter = (uint)0;
    bool early = (bool)0;
    bool local = (bool)0;
    bool early_1 = (bool)0;
    bool local_1 = (bool)0;
    bool early_2 = (bool)0;
    bool local_2 = (bool)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (4u + (lane * 16u));
    null_return_empty();
    output.Store(base*4, asuint(uint(true)));
    null_return_copy();
    output.Store(uint((base + 1u))*4, asuint(uint(true)));
    null_return_template_decltype_u0028_nullptr_u0029_();
    output.Store(uint((base + 2u))*4, asuint(uint(true)));
    counter = 0u;
    uint _e35 = asuint(input.Load(lane*4));
    early = ZeroValuebool();
    local = false;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        early = ((_e35 & 1u) != 0u);
        bool _e45 = early;
        if (_e45) {
            uint _e46 = counter;
            counter = (_e46 + uint(int(1)));
            local = true;
            break;
        }
        uint _e51 = counter;
        counter = (_e51 + 3u);
        uint _e54 = counter;
        counter = (_e54 + uint(int(1)));
        local = true;
        break;
        break;
    }
    output.Store(uint((base + 3u))*4, asuint(uint(true)));
    uint _e65 = counter;
    output.Store(uint((base + 4u))*4, asuint(_e65));
    early_1 = ZeroValuebool();
    local_1 = false;
    uint2 loop_bound_1 = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound_1 == uint2(0u, 0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        early_1 = false;
        bool _e76 = early_1;
        if (_e76) {
            uint _e77 = counter;
            counter = (_e77 + uint(int(1)));
            local_1 = true;
            break;
        }
        uint _e82 = counter;
        counter = (_e82 + 3u);
        uint _e85 = counter;
        counter = (_e85 + uint(int(1)));
        local_1 = true;
        break;
        break;
    }
    output.Store(uint((base + 5u))*4, asuint(uint(true)));
    uint _e96 = counter;
    output.Store(uint((base + 6u))*4, asuint(_e96));
    uint _e101 = counter;
    counter = (_e101 + uint(int(1)));
    output.Store(uint((base + 7u))*4, asuint(uint(true)));
    uint _e111 = counter;
    output.Store(uint((base + 8u))*4, asuint(_e111));
    early_2 = ZeroValuebool();
    local_2 = false;
    uint2 loop_bound_2 = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound_2 == uint2(0u, 0u))) { break; }
        loop_bound_2 -= uint2(loop_bound_2.y == 0u, 1u);
        early_2 = true;
        bool _e122 = early_2;
        if (_e122) {
            uint _e123 = counter;
            counter = (_e123 + uint(int(1)));
            local_2 = true;
            break;
        }
        uint _e128 = counter;
        counter = (_e128 + 3u);
        uint _e131 = counter;
        counter = (_e131 + uint(int(1)));
        local_2 = true;
        break;
        break;
    }
    const uint _e136 = null_return_tag();
    output.Store(uint((base + 9u))*4, asuint(_e136));
    uint _e141 = counter;
    output.Store(uint((base + 10u))*4, asuint(_e141));
    null_return_copy();
    output.Store(uint((base + 11u))*4, asuint(uint(true)));
}
