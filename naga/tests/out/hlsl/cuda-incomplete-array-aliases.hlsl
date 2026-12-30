struct type_5 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input_1 : register(t0);
RWByteAddressBuffer output_1 : register(u1);
cbuffer count : register(b2) { type_5 count; }

typedef uint ret_ZeroValuearray2_uint_[2];
ret_ZeroValuearray2_uint_ ZeroValuearray2_uint_() {
    return (uint[2])0;
}

int ZeroValueint() {
    return (int)0;
}

uint ZeroValueuint() {
    return (uint)0;
}

[numthreads(4, 1, 1)]
void incomplete_array_aliases(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint input[2] = (uint[2])0;
    uint output[2] = (uint[2])0;
    int value = (int)0;
    int first[1] = (int[1])0;
    int second[2] = (int[2])0;
    int third[3] = (int[3])0;
    int frozen[2] = (int[2])0;
    int rows[2][3] = (int[2][3])0;
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint values[2] = (uint[2])0;
    uint index = (uint)0;
    uint local_2 = (uint)0;
    int local_3 = (int)0;
    uint values_1[2] = (uint[2])0;
    uint index_1 = (uint)0;
    uint local_4 = (uint)0;
    int local_5 = (int)0;
    uint local_6[2] = (uint[2])0;
    uint local_7 = (uint)0;
    uint local_8[2] = (uint[2])0;
    uint local_9 = (uint)0;
    uint local_10[2] = (uint[2])0;
    uint local_11 = (uint)0;
    uint local_12[2] = (uint[2])0;
    uint local_13 = (uint)0;
    uint local_14[2] = (uint[2])0;
    uint local_15 = (uint)0;
    uint local_16[2] = (uint[2])0;
    uint local_17 = (uint)0;
    uint local_18[2] = (uint[2])0;
    uint local_19 = (uint)0;
    uint local_20[2] = (uint[2])0;
    uint local_21 = (uint)0;
    uint local_22[2] = (uint[2])0;
    uint local_23 = (uint)0;
    uint local_24[2] = (uint[2])0;
    uint local_25 = (uint)0;
    uint local_26[2] = (uint[2])0;
    uint local_27 = (uint)0;
    uint local_28[2] = (uint[2])0;
    uint local_29 = (uint)0;
    uint local_30[2] = (uint[2])0;
    uint local_31 = (uint)0;
    uint local_32[2] = (uint[2])0;
    uint local_33 = (uint)0;
    uint local_34[2] = (uint[2])0;
    uint local_35 = (uint)0;
    uint local_36[2] = (uint[2])0;
    uint local_37 = (uint)0;
    uint local_38[2] = (uint[2])0;
    uint local_39 = (uint)0;
    uint local_40[2] = (uint[2])0;
    uint local_41 = (uint)0;
    uint local_42[2] = (uint[2])0;
    uint local_43 = (uint)0;

    input = ZeroValuearray2_uint_();
    input[0] = 2u;
    input[1] = 0u;
    output = ZeroValuearray2_uint_();
    output[0] = 3u;
    output[1] = 0u;
    uint count_1 = count.value;
    uint index_2 = ((blockIdx.x * 4u) + threadIdx.x);
    if ((index_2 >= count_1)) {
        return;
    }
    uint _e24[2] = input;
    local_6 = _e24;
    uint _e29 = local_6[1];
    local_6[1] = (_e29 + index_2);
    uint _e33 = local_6[0];
    local_7 = uint(_e33);
    uint _e37 = local_6[1];
    int _e42 = asint(input_1.Load(uint(int(0))*4+uint(_e37)*12));
    value = (_e42 & int(255));
    int _e48 = value;
    first[0] = _e48;
    int _e51 = value;
    second[0] = _e51;
    int _e53 = value;
    second[1] = asint(asuint(_e53) + asuint(int(1)));
    int _e58 = value;
    third[0] = _e58;
    int _e60 = value;
    third[1] = asint(asuint(_e60) + asuint(int(1)));
    int _e64 = value;
    third[2] = asint(asuint(_e64) + asuint(int(2)));
    int _e69 = value;
    frozen[0] = asint(asuint(_e69) + asuint(int(3)));
    int _e73 = value;
    frozen[1] = asint(asuint(_e73) + asuint(int(4)));
    int _e79 = value;
    rows[0][0] = asint(asuint(_e79) + asuint(int(5)));
    local = 1u;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    bool loop_init = true;
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        if (!loop_init) {
            uint _e89 = local;
            local = (_e89 + 1u);
        }
        loop_init = false;
        uint _e84 = local;
        if ((_e84 >= 3u)) {
            break;
        }
        rows[0][min(uint(_e84), 2u)] = ZeroValueint();
    }
    int _e94 = value;
    rows[1][0] = asint(asuint(_e94) + asuint(int(6)));
    int _e98 = value;
    rows[1][1] = asint(asuint(_e98) + asuint(int(7)));
    local_1 = 2u;
    uint2 loop_bound_1 = uint2(4294967295u, 4294967295u);
    bool loop_init_1 = true;
    while(true) {
        if (all(loop_bound_1 == uint2(0u, 0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        if (!loop_init_1) {
            uint _e108 = local_1;
            local_1 = (_e108 + 1u);
        }
        loop_init_1 = false;
        uint _e103 = local_1;
        if ((_e103 >= 3u)) {
            break;
        }
        rows[1][min(uint(_e103), 2u)] = ZeroValueint();
    }
    value = int(0);
    uint base = ((index_2 + 1u) * 16u);
    int _e118 = first[int(0)];
    uint _e121[2] = output;
    local_8 = _e121;
    uint _e124 = local_8[1];
    local_8[1] = (_e124 + base);
    uint _e128 = local_8[0];
    local_9 = uint(_e128);
    uint _e132 = local_8[1];
    output_1.Store(uint(_e132)*4, asuint(uint(_e118)));
    int _e138 = second[int(0)];
    uint _e140[2] = output;
    local_10 = _e140;
    uint _e146 = local_10[1];
    local_10[1] = (_e146 + uint((base + 1u)));
    uint _e150 = local_10[0];
    local_11 = uint(_e150);
    uint _e154 = local_10[1];
    output_1.Store(uint(_e154)*4, asuint(uint(_e138)));
    int _e159 = second[int(1)];
    uint _e161[2] = output;
    local_12 = _e161;
    uint _e167 = local_12[1];
    local_12[1] = (_e167 + uint((base + 2u)));
    uint _e171 = local_12[0];
    local_13 = uint(_e171);
    uint _e175 = local_12[1];
    output_1.Store(uint(_e175)*4, asuint(uint(_e159)));
    int _e180 = third[int(0)];
    uint _e182[2] = output;
    local_14 = _e182;
    uint _e188 = local_14[1];
    local_14[1] = (_e188 + uint((base + 3u)));
    uint _e192 = local_14[0];
    local_15 = uint(_e192);
    uint _e196 = local_14[1];
    output_1.Store(uint(_e196)*4, asuint(uint(_e180)));
    int _e201 = third[int(1)];
    uint _e203[2] = output;
    local_16 = _e203;
    uint _e209 = local_16[1];
    local_16[1] = (_e209 + uint((base + 4u)));
    uint _e213 = local_16[0];
    local_17 = uint(_e213);
    uint _e217 = local_16[1];
    output_1.Store(uint(_e217)*4, asuint(uint(_e201)));
    int _e222 = third[int(2)];
    uint _e224[2] = output;
    local_18 = _e224;
    uint _e230 = local_18[1];
    local_18[1] = (_e230 + uint((base + 5u)));
    uint _e234 = local_18[0];
    local_19 = uint(_e234);
    uint _e238 = local_18[1];
    output_1.Store(uint(_e238)*4, asuint(uint(_e222)));
    int _e243 = frozen[int(0)];
    uint _e245[2] = output;
    local_20 = _e245;
    uint _e251 = local_20[1];
    local_20[1] = (_e251 + uint((base + 6u)));
    uint _e255 = local_20[0];
    local_21 = uint(_e255);
    uint _e259 = local_20[1];
    output_1.Store(uint(_e259)*4, asuint(uint(_e243)));
    int _e264 = frozen[int(1)];
    uint _e266[2] = output;
    local_22 = _e266;
    uint _e272 = local_22[1];
    local_22[1] = (_e272 + uint((base + 7u)));
    uint _e276 = local_22[0];
    local_23 = uint(_e276);
    uint _e280 = local_22[1];
    output_1.Store(uint(_e280)*4, asuint(uint(_e264)));
    int _e287 = rows[int(0)][int(0)];
    uint _e289[2] = output;
    local_24 = _e289;
    uint _e295 = local_24[1];
    local_24[1] = (_e295 + uint((base + 8u)));
    uint _e299 = local_24[0];
    local_25 = uint(_e299);
    uint _e303 = local_24[1];
    output_1.Store(uint(_e303)*4, asuint(uint(_e287)));
    int _e310 = rows[int(0)][int(1)];
    uint _e312[2] = output;
    local_26 = _e312;
    uint _e318 = local_26[1];
    local_26[1] = (_e318 + uint((base + 9u)));
    uint _e322 = local_26[0];
    local_27 = uint(_e322);
    uint _e326 = local_26[1];
    output_1.Store(uint(_e326)*4, asuint(uint(_e310)));
    int _e333 = rows[int(0)][int(2)];
    uint _e335[2] = output;
    local_28 = _e335;
    uint _e341 = local_28[1];
    local_28[1] = (_e341 + uint((base + 10u)));
    uint _e345 = local_28[0];
    local_29 = uint(_e345);
    uint _e349 = local_28[1];
    output_1.Store(uint(_e349)*4, asuint(uint(_e333)));
    int _e356 = rows[int(1)][int(0)];
    uint _e358[2] = output;
    local_30 = _e358;
    uint _e364 = local_30[1];
    local_30[1] = (_e364 + uint((base + 11u)));
    uint _e368 = local_30[0];
    local_31 = uint(_e368);
    uint _e372 = local_30[1];
    output_1.Store(uint(_e372)*4, asuint(uint(_e356)));
    int _e379 = rows[int(1)][int(1)];
    uint _e381[2] = output;
    local_32 = _e381;
    uint _e387 = local_32[1];
    local_32[1] = (_e387 + uint((base + 12u)));
    uint _e391 = local_32[0];
    local_33 = uint(_e391);
    uint _e395 = local_32[1];
    output_1.Store(uint(_e395)*4, asuint(uint(_e379)));
    int _e402 = rows[int(1)][int(2)];
    uint _e404[2] = output;
    local_34 = _e404;
    uint _e410 = local_34[1];
    local_34[1] = (_e410 + uint((base + 13u)));
    uint _e414 = local_34[0];
    local_35 = uint(_e414);
    uint _e418 = local_34[1];
    output_1.Store(uint(_e418)*4, asuint(uint(_e402)));
    index = ZeroValueuint();
    local_2 = ZeroValueuint();
    local_3 = ZeroValueint();
    values = ZeroValuearray2_uint_();
    values[0] = 4u;
    values[1] = 0u;
    index = uint(int(0));
    uint _e437[2] = values;
    uint _e438 = index;
    local_2 = _e438;
    local_36 = _e437;
    uint _e441 = local_2;
    uint _e443 = local_36[1];
    local_36[1] = (_e443 + _e441);
    uint _e447 = local_36[0];
    local_37 = uint(_e447);
    uint _e451 = local_36[1];
    int _e454 = first[min(uint(uint(_e451)), 0u)];
    local_3 = _e454;
    int _e456 = local_3;
    uint _e458[2] = output;
    local_38 = _e458;
    uint _e464 = local_38[1];
    local_38[1] = (_e464 + uint((base + 14u)));
    uint _e468 = local_38[0];
    local_39 = uint(_e468);
    uint _e472 = local_38[1];
    output_1.Store(uint(_e472)*4, asuint(uint(_e456)));
    index_1 = ZeroValueuint();
    local_4 = ZeroValueuint();
    local_5 = ZeroValueint();
    values_1 = ZeroValuearray2_uint_();
    values_1[0] = 5u;
    values_1[1] = 0u;
    index_1 = uint(int(2));
    uint _e491[2] = values_1;
    uint _e492 = index_1;
    local_4 = _e492;
    local_40 = _e491;
    uint _e495 = local_4;
    uint _e497 = local_40[1];
    local_40[1] = (_e497 + _e495);
    uint _e501 = local_40[0];
    local_41 = uint(_e501);
    uint _e505 = local_40[1];
    int _e508 = third[min(uint(uint(_e505)), 2u)];
    local_5 = _e508;
    int _e510 = local_5;
    uint _e512[2] = output;
    local_42 = _e512;
    uint _e518 = local_42[1];
    local_42[1] = (_e518 + uint((base + 15u)));
    uint _e522 = local_42[0];
    local_43 = uint(_e522);
    uint _e526 = local_42[1];
    output_1.Store(uint(_e526)*4, asuint(uint(_e510)));
}
