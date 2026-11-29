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
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint counter = (uint)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    uint local_5 = (uint)0;
    uint local_6 = (uint)0;
    uint local_7 = (uint)0;
    uint local_8 = (uint)0;
    uint local_9 = (uint)0;
    uint local_10 = (uint)0;
    bool early = (bool)0;
    bool local_11 = (bool)0;
    uint local_12 = (uint)0;
    uint local_13 = (uint)0;
    uint local_14 = (uint)0;
    bool early_1 = (bool)0;
    bool local_15 = (bool)0;
    uint local_16 = (uint)0;
    uint local_17 = (uint)0;
    uint local_18 = (uint)0;
    bool early_2 = (bool)0;
    bool local_19 = (bool)0;
    uint local_20 = (uint)0;
    uint local_21 = (uint)0;
    uint local_22 = (uint)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (4u + (lane * 16u));
    null_return_empty();
    output.Store(base*4, asuint(uint(true)));
    null_return_copy();
    local = uint((base + 1u));
    uint _e25 = local;
    output.Store(_e25*4, asuint(uint(true)));
    null_return_template_decltype_u0028_nullptr_u0029_();
    local_1 = uint((base + 2u));
    uint _e33 = local_1;
    output.Store(_e33*4, asuint(uint(true)));
    counter = 0u;
    uint _e39 = asuint(input.Load(lane*4));
    early = ZeroValuebool();
    local_11 = false;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        early = ((_e39 & 1u) != 0u);
        bool _e49 = early;
        if (_e49) {
            uint _e50 = counter;
            local_12 = _e50;
            uint _e52 = local_12;
            counter = (_e52 + uint(int(1)));
            local_11 = true;
            break;
        }
        uint _e57 = counter;
        local_13 = _e57;
        uint _e59 = local_13;
        counter = (_e59 + 3u);
        uint _e62 = counter;
        local_14 = _e62;
        uint _e64 = local_14;
        counter = (_e64 + uint(int(1)));
        local_11 = true;
        break;
        break;
    }
    local_2 = uint((base + 3u));
    uint _e75 = local_2;
    output.Store(_e75*4, asuint(uint(true)));
    uint _e77 = counter;
    local_3 = uint((base + 4u));
    uint _e82 = local_3;
    output.Store(_e82*4, asuint(_e77));
    early_1 = ZeroValuebool();
    local_15 = false;
    uint2 loop_bound_1 = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound_1 == uint2(0u, 0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        early_1 = false;
        bool _e90 = early_1;
        if (_e90) {
            uint _e91 = counter;
            local_16 = _e91;
            uint _e93 = local_16;
            counter = (_e93 + uint(int(1)));
            local_15 = true;
            break;
        }
        uint _e98 = counter;
        local_17 = _e98;
        uint _e100 = local_17;
        counter = (_e100 + 3u);
        uint _e103 = counter;
        local_18 = _e103;
        uint _e105 = local_18;
        counter = (_e105 + uint(int(1)));
        local_15 = true;
        break;
        break;
    }
    local_4 = uint((base + 5u));
    uint _e116 = local_4;
    output.Store(_e116*4, asuint(uint(true)));
    uint _e118 = counter;
    local_5 = uint((base + 6u));
    uint _e123 = local_5;
    output.Store(_e123*4, asuint(_e118));
    uint _e125 = counter;
    counter = (_e125 + uint(int(1)));
    local_6 = uint((base + 7u));
    uint _e135 = local_6;
    output.Store(_e135*4, asuint(uint(true)));
    uint _e137 = counter;
    local_7 = uint((base + 8u));
    uint _e142 = local_7;
    output.Store(_e142*4, asuint(_e137));
    early_2 = ZeroValuebool();
    local_19 = false;
    uint2 loop_bound_2 = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound_2 == uint2(0u, 0u))) { break; }
        loop_bound_2 -= uint2(loop_bound_2.y == 0u, 1u);
        early_2 = true;
        bool _e150 = early_2;
        if (_e150) {
            uint _e151 = counter;
            local_20 = _e151;
            uint _e153 = local_20;
            counter = (_e153 + uint(int(1)));
            local_19 = true;
            break;
        }
        uint _e158 = counter;
        local_21 = _e158;
        uint _e160 = local_21;
        counter = (_e160 + 3u);
        uint _e163 = counter;
        local_22 = _e163;
        uint _e165 = local_22;
        counter = (_e165 + uint(int(1)));
        local_19 = true;
        break;
        break;
    }
    const uint _e170 = null_return_tag();
    local_8 = uint((base + 9u));
    uint _e175 = local_8;
    output.Store(_e175*4, asuint(_e170));
    uint _e177 = counter;
    local_9 = uint((base + 10u));
    uint _e182 = local_9;
    output.Store(_e182*4, asuint(_e177));
    null_return_copy();
    local_10 = uint((base + 11u));
    uint _e190 = local_10;
    output.Store(_e190*4, asuint(uint(true)));
}
