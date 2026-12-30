RWByteAddressBuffer output_1 : register(u0);
groupshared uint values[4];

void synchronize()
{
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    return;
}

uint selected()
{
    return 7u;
}

uint selected_1(int value)
{
    return 13u;
}

void copied_decltype_u0028_nullptr_u0029_()
{
    return;
}

typedef uint ret_ZeroValuearray2_uint_[2];
ret_ZeroValuearray2_uint_ ZeroValuearray2_uint_() {
    return (uint[2])0;
}

[numthreads(4, 1, 1)]
void source_null(uint3 threadIdx : SV_GroupThreadID, uint local_invocation_index : SV_GroupIndex)
{
    [loop]
    for (uint zero_flat_index = local_invocation_index; zero_flat_index < 4u; zero_flat_index += 4u) {
        uint zero_index = zero_flat_index;
        values[zero_index] = (uint)0;
    }
    GroupMemoryBarrierWithGroupSync();
    uint output[2] = (uint[2])0;
    uint counter = (uint)0;
    uint pointer[2] = (uint[2])0;
    uint local[2] = (uint[2])0;
    uint local_1 = (uint)0;
    uint local_2[2] = (uint[2])0;
    uint local_3 = (uint)0;
    uint local_4[2] = (uint[2])0;
    uint local_5 = (uint)0;
    uint local_6[2] = (uint[2])0;
    uint local_7[2] = (uint[2])0;
    uint local_8 = (uint)0;
    uint local_9[2] = (uint[2])0;
    uint local_10 = (uint)0;
    uint local_11[2] = (uint[2])0;
    uint local_12 = (uint)0;
    uint local_13[2] = (uint[2])0;
    uint local_14 = (uint)0;
    uint local_15[2] = (uint[2])0;
    uint local_16 = (uint)0;

    output = ZeroValuearray2_uint_();
    output[0] = 2u;
    output[1] = 0u;
    uint lane = threadIdx.x;
    counter = 0u;
    copied_decltype_u0028_nullptr_u0029_();
    uint _e10 = counter;
    counter = (_e10 + uint(int(1)));
    pointer = ZeroValuearray2_uint_();
    pointer[0] = 1u;
    values[min(uint(lane), 3u)] = (lane + 3u);
    synchronize();
    uint base = (lane * 8u);
    uint _e27 = values[min(uint((3u - lane)), 3u)];
    uint _e29[2] = output;
    local = _e29;
    uint _e32 = local[1];
    local[1] = (_e32 + base);
    uint _e36 = local[0];
    local_1 = uint(_e36);
    uint _e40 = local[1];
    output_1.Store(uint(_e40)*4, asuint(_e27));
    const uint _e44 = selected();
    uint _e45[2] = output;
    local_2 = _e45;
    uint _e51 = local_2[1];
    local_2[1] = (_e51 + uint((base + 1u)));
    uint _e55 = local_2[0];
    local_3 = uint(_e55);
    uint _e59 = local_2[1];
    output_1.Store(uint(_e59)*4, asuint(_e44));
    const uint _e63 = selected_1(int(0));
    uint _e64[2] = output;
    local_4 = _e64;
    uint _e70 = local_4[1];
    local_4[1] = (_e70 + uint((base + 2u)));
    uint _e74 = local_4[0];
    local_5 = uint(_e74);
    uint _e78 = local_4[1];
    output_1.Store(uint(_e78)*4, asuint(_e63));
    uint _e82[2] = pointer;
    local_6 = _e82;
    uint _e85 = local_6[0];
    uint _e89[2] = output;
    local_7 = _e89;
    uint _e95 = local_7[1];
    local_7[1] = (_e95 + uint((base + 3u)));
    uint _e99 = local_7[0];
    local_8 = uint(_e99);
    uint _e103 = local_7[1];
    output_1.Store(uint(_e103)*4, asuint(uint((_e85 == 1u))));
    uint _e106 = counter;
    uint _e107[2] = output;
    local_9 = _e107;
    uint _e113 = local_9[1];
    local_9[1] = (_e113 + uint((base + 4u)));
    uint _e117 = local_9[0];
    local_10 = uint(_e117);
    uint _e121 = local_9[1];
    output_1.Store(uint(_e121)*4, asuint(_e106));
    copied_decltype_u0028_nullptr_u0029_();
    const uint _e124 = selected();
    uint _e125[2] = output;
    local_11 = _e125;
    uint _e131 = local_11[1];
    local_11[1] = (_e131 + uint((base + 5u)));
    uint _e135 = local_11[0];
    local_12 = uint(_e135);
    uint _e139 = local_11[1];
    output_1.Store(uint(_e139)*4, asuint(_e124));
    const uint _e142 = selected();
    uint _e143[2] = output;
    local_13 = _e143;
    uint _e149 = local_13[1];
    local_13[1] = (_e149 + uint((base + 6u)));
    uint _e153 = local_13[0];
    local_14 = uint(_e153);
    uint _e157 = local_13[1];
    output_1.Store(uint(_e157)*4, asuint(_e142));
    uint _e162[2] = output;
    local_15 = _e162;
    uint _e168 = local_15[1];
    local_15[1] = (_e168 + uint((base + 7u)));
    uint _e172 = local_15[0];
    local_16 = uint(_e172);
    uint _e176 = local_15[1];
    output_1.Store(uint(_e176)*4, asuint(uint(false)));
}
