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

[numthreads(4, 1, 1)]
void grouped_row_pointers_runtime(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint input[2] = (uint[2])0;
    uint output[2] = (uint[2])0;
    uint readonly[2] = (uint[2])0;
    uint local = (uint)0;
    int a[2][3] = (int[2][3])0;
    int b[2][3] = (int[2][3])0;
    uint row[2] = (uint[2])0;
    uint saved[2] = (uint[2])0;
    uint local_1 = (uint)0;
    uint local_2 = (uint)0;
    uint cursor = (uint)0;
    uint local_3 = (uint)0;
    uint local_4[2] = (uint[2])0;
    uint local_5 = (uint)0;
    uint local_6 = (uint)0;
    uint chosen[2] = (uint[2])0;
    uint local_7 = (uint)0;
    uint local_8 = (uint)0;
    uint local_9 = (uint)0;
    uint local_10[2] = (uint[2])0;
    uint local_11 = (uint)0;
    uint local_12[2] = (uint[2])0;
    uint local_13[2] = (uint[2])0;
    int local_14 = (int)0;
    uint local_15[2] = (uint[2])0;
    uint local_16 = (uint)0;
    uint local_17[2] = (uint[2])0;
    int local_18 = (int)0;
    uint local_19[2] = (uint[2])0;
    uint local_20 = (uint)0;
    uint local_21[2] = (uint[2])0;
    uint local_22[2] = (uint[2])0;
    int local_23 = (int)0;
    uint local_24[2] = (uint[2])0;
    uint local_25 = (uint)0;
    uint local_26[2] = (uint[2])0;
    uint local_27 = (uint)0;
    uint local_28[2] = (uint[2])0;
    int local_29 = (int)0;
    uint local_30[2] = (uint[2])0;
    uint local_31 = (uint)0;
    uint local_32 = (uint)0;
    uint local_33[2] = (uint[2])0;
    uint local_34[2] = (uint[2])0;
    uint local_35 = (uint)0;
    uint local_36[2] = (uint[2])0;
    uint local_37 = (uint)0;
    uint local_38[2] = (uint[2])0;
    uint local_39 = (uint)0;
    uint local_40[2] = (uint[2])0;
    uint local_41 = (uint)0;
    uint local_42[2] = (uint[2])0;
    uint local_43[2] = (uint[2])0;
    uint local_44[2] = (uint[2])0;
    uint local_45 = (uint)0;
    uint local_46[2] = (uint[2])0;
    int local_47 = (int)0;
    uint local_48[2] = (uint[2])0;
    uint local_49 = (uint)0;

    input = ZeroValuearray2_uint_();
    input[0] = 2u;
    input[1] = 0u;
    output = ZeroValuearray2_uint_();
    output[0] = 3u;
    output[1] = 0u;
    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint _e24[2] = input;
    readonly = _e24;
    uint _e27 = readonly[1];
    readonly[1] = (_e27 + lane);
    uint _e31[2] = readonly;
    local = uint(int(0));
    local_10 = _e31;
    uint _e38 = local;
    uint _e40 = local_10[1];
    local_10[1] = (_e40 + _e38);
    uint _e44 = local_10[0];
    local_11 = uint(_e44);
    uint _e48 = local_10[1];
    int seed = asint(input_1.Load(uint(int(0))*4+uint(_e48)*12));
    a[0][0] = seed;
    a[0][1] = asint(asuint(seed) + asuint(int(1)));
    a[0][2] = asint(asuint(seed) + asuint(int(2)));
    a[1][0] = asint(asuint(seed) + asuint(int(3)));
    a[1][1] = asint(asuint(seed) + asuint(int(4)));
    a[1][2] = asint(asuint(seed) + asuint(int(5)));
    b[0][0] = asint(asuint(seed) + asuint(int(10)));
    b[0][1] = asint(asuint(seed) + asuint(int(11)));
    b[0][2] = asint(asuint(seed) + asuint(int(12)));
    b[1][0] = asint(asuint(seed) + asuint(int(13)));
    b[1][1] = asint(asuint(seed) + asuint(int(14)));
    b[1][2] = asint(asuint(seed) + asuint(int(15)));
    row = ZeroValuearray2_uint_();
    row[0] = 4u;
    row[1] = 0u;
    uint _e101[2] = row;
    saved = _e101;
    local_12 = ZeroValuearray2_uint_();
    local_12[0] = 5u;
    local_12[1] = 0u;
    uint _e109[2] = local_12;
    row = _e109;
    uint base = (4u + (lane * 16u));
    uint _e115[2] = saved;
    local_1 = uint(int(1));
    uint _e120 = uint(int(2));
    local_13 = _e115;
    uint _e122 = local_1;
    uint _e124 = local_13[1];
    local_13[1] = (_e124 + _e122);
    uint _e128 = local_13[0];
    uint _e131 = local_13[1];
    uint _e132 = uint(_e131);
    local_14 = ZeroValueint();
    switch(uint(_e128)) {
        case 4u: {
            int _e137 = a[min(uint(_e132), 1u)][min(uint(_e120), 2u)];
            local_14 = _e137;
            break;
        }
        case 5u: {
            int _e140 = b[min(uint(_e132), 1u)][min(uint(_e120), 2u)];
            local_14 = _e140;
            break;
        }
        default: {
            break;
        }
    }
    int _e141 = local_14;
    uint _e144[2] = output;
    local_15 = _e144;
    uint _e147 = local_15[1];
    local_15[1] = (_e147 + base);
    uint _e151 = local_15[0];
    local_16 = uint(_e151);
    uint _e155 = local_15[1];
    output_1.Store(uint(_e155)*4, asuint(uint(_e141)));
    uint _e159[2] = row;
    local_2 = uint(int(1));
    uint _e164 = uint(int(2));
    local_17 = _e159;
    uint _e166 = local_2;
    uint _e168 = local_17[1];
    local_17[1] = (_e168 + _e166);
    uint _e172 = local_17[0];
    uint _e175 = local_17[1];
    uint _e176 = uint(_e175);
    local_18 = ZeroValueint();
    switch(uint(_e172)) {
        case 4u: {
            int _e181 = a[min(uint(_e176), 1u)][min(uint(_e164), 2u)];
            local_18 = _e181;
            break;
        }
        case 5u: {
            int _e184 = b[min(uint(_e176), 1u)][min(uint(_e164), 2u)];
            local_18 = _e184;
            break;
        }
        default: {
            break;
        }
    }
    int _e185 = local_18;
    uint _e187[2] = output;
    local_19 = _e187;
    uint _e193 = local_19[1];
    local_19[1] = (_e193 + uint((base + 1u)));
    uint _e197 = local_19[0];
    local_20 = uint(_e197);
    uint _e201 = local_19[1];
    output_1.Store(uint(_e201)*4, asuint(uint(_e185)));
    cursor = 0u;
    uint _e206 = cursor;
    cursor = (_e206 + uint(int(1)));
    local_21 = ZeroValuearray2_uint_();
    local_21[0] = 4u;
    local_21[1] = 0u;
    uint _e217 = local_21[1];
    local_21[1] = (_e217 + _e206);
    uint _e220[2] = local_21;
    row = _e220;
    uint _e221[2] = row;
    local_3 = uint(int(0));
    uint _e226 = uint(int(2));
    local_22 = _e221;
    uint _e228 = local_3;
    uint _e230 = local_22[1];
    local_22[1] = (_e230 + _e228);
    uint _e234 = local_22[0];
    uint _e237 = local_22[1];
    uint _e238 = uint(_e237);
    local_23 = ZeroValueint();
    switch(uint(_e234)) {
        case 4u: {
            int _e243 = a[min(uint(_e238), 1u)][min(uint(_e226), 2u)];
            local_23 = _e243;
            break;
        }
        case 5u: {
            int _e246 = b[min(uint(_e238), 1u)][min(uint(_e226), 2u)];
            local_23 = _e246;
            break;
        }
        default: {
            break;
        }
    }
    int _e247 = local_23;
    uint _e249[2] = output;
    local_24 = _e249;
    uint _e255 = local_24[1];
    local_24[1] = (_e255 + uint((base + 2u)));
    uint _e259 = local_24[0];
    local_25 = uint(_e259);
    uint _e263 = local_24[1];
    output_1.Store(uint(_e263)*4, asuint(uint(_e247)));
    uint _e266 = cursor;
    uint _e267[2] = output;
    local_26 = _e267;
    uint _e273 = local_26[1];
    local_26[1] = (_e273 + uint((base + 3u)));
    uint _e277 = local_26[0];
    local_27 = uint(_e277);
    uint _e281 = local_26[1];
    output_1.Store(uint(_e281)*4, asuint(_e266));
    uint _e284[2] = row;
    local_4 = _e284;
    uint _e287 = row[1];
    row[1] = (_e287 + 1u);
    uint _e291[2] = row;
    local_5 = uint(int(0));
    uint _e296 = uint(int(0));
    local_28 = _e291;
    uint _e298 = local_5;
    uint _e300 = local_28[1];
    local_28[1] = (_e300 + _e298);
    uint _e304 = local_28[0];
    uint _e307 = local_28[1];
    uint _e308 = uint(_e307);
    local_29 = ZeroValueint();
    switch(uint(_e304)) {
        case 4u: {
            int _e313 = a[min(uint(_e308), 1u)][min(uint(_e296), 2u)];
            local_29 = _e313;
            break;
        }
        case 5u: {
            int _e316 = b[min(uint(_e308), 1u)][min(uint(_e296), 2u)];
            local_29 = _e316;
            break;
        }
        default: {
            break;
        }
    }
    int _e317 = local_29;
    uint _e319[2] = output;
    local_30 = _e319;
    uint _e325 = local_30[1];
    local_30[1] = (_e325 + uint((base + 4u)));
    uint _e329 = local_30[0];
    local_31 = uint(_e329);
    uint _e333 = local_30[1];
    output_1.Store(uint(_e333)*4, asuint(uint(_e317)));
    if (((lane & 1u) != 0u)) {
        local_6 = 5u;
    } else {
        local_6 = 8u;
    }
    uint _e345 = local_6;
    switch(_e345) {
        case 5u: {
            local_9 = 5u;
            break;
        }
        default: {
            local_9 = 7u;
            break;
        }
    }
    uint _e351 = local_9;
    switch(_e351) {
        case 5u: {
            local_32 = 5u;
            break;
        }
        default: {
            local_32 = 7u;
            break;
        }
    }
    uint _e357 = local_32;
    switch(_e357) {
        case 5u: {
            chosen = ZeroValuearray2_uint_();
            chosen[0] = 4u;
            chosen[1] = 0u;
            break;
        }
        default: {
            chosen = ZeroValuearray2_uint_();
            chosen[0] = 5u;
            chosen[1] = 0u;
            break;
        }
    }
    int _e372 = int((70u + lane));
    uint _e374[2] = chosen;
    uint _e376 = uint(int(1));
    local_33 = _e374;
    uint _e379 = local_33[0];
    uint _e382 = local_33[1];
    uint _e383 = uint(_e382);
    switch(uint(_e379)) {
        case 4u: {
            a[min(uint(_e383), 1u)][min(uint(_e376), 2u)] = _e372;
            break;
        }
        default: {
            b[min(uint(_e383), 1u)][min(uint(_e376), 2u)] = _e372;
            break;
        }
    }
    int _e392 = a[int(0)][int(1)];
    uint _e394[2] = output;
    local_34 = _e394;
    uint _e400 = local_34[1];
    local_34[1] = (_e400 + uint((base + 5u)));
    uint _e404 = local_34[0];
    local_35 = uint(_e404);
    uint _e408 = local_34[1];
    output_1.Store(uint(_e408)*4, asuint(uint(_e392)));
    int _e415 = b[int(0)][int(1)];
    uint _e417[2] = output;
    local_36 = _e417;
    uint _e423 = local_36[1];
    local_36[1] = (_e423 + uint((base + 6u)));
    uint _e427 = local_36[0];
    local_37 = uint(_e427);
    uint _e431 = local_36[1];
    output_1.Store(uint(_e431)*4, asuint(uint(_e415)));
    uint _e434[2] = readonly;
    local_7 = uint(int(0));
    local_38 = _e434;
    uint _e441 = local_7;
    uint _e443 = local_38[1];
    local_38[1] = (_e443 + _e441);
    uint _e447 = local_38[0];
    local_39 = uint(_e447);
    uint _e451 = local_38[1];
    int _e455 = asint(input_1.Load(uint(int(2))*4+uint(_e451)*12));
    uint _e457[2] = output;
    local_40 = _e457;
    uint _e463 = local_40[1];
    local_40[1] = (_e463 + uint((base + 7u)));
    uint _e467 = local_40[0];
    local_41 = uint(_e467);
    uint _e471 = local_40[1];
    output_1.Store(uint(_e471)*4, asuint(uint(_e455)));
    local_42 = ZeroValuearray2_uint_();
    local_42[0] = 1u;
    uint _e478[2] = local_42;
    row = _e478;
    uint _e479[2] = row;
    local_43 = _e479;
    uint _e482 = local_43[0];
    uint _e486[2] = output;
    local_44 = _e486;
    uint _e492 = local_44[1];
    local_44[1] = (_e492 + uint((base + 8u)));
    uint _e496 = local_44[0];
    local_45 = uint(_e496);
    uint _e500 = local_44[1];
    output_1.Store(uint(_e500)*4, asuint(uint((_e482 == 1u))));
    uint _e503[2] = saved;
    local_8 = uint(int(0));
    uint _e508 = uint(int(0));
    local_46 = _e503;
    uint _e510 = local_8;
    uint _e512 = local_46[1];
    local_46[1] = (_e512 + _e510);
    uint _e516 = local_46[0];
    uint _e519 = local_46[1];
    uint _e520 = uint(_e519);
    local_47 = ZeroValueint();
    switch(uint(_e516)) {
        case 4u: {
            int _e525 = a[min(uint(_e520), 1u)][min(uint(_e508), 2u)];
            local_47 = _e525;
            break;
        }
        case 5u: {
            int _e528 = b[min(uint(_e520), 1u)][min(uint(_e508), 2u)];
            local_47 = _e528;
            break;
        }
        default: {
            break;
        }
    }
    int _e529 = local_47;
    uint _e531[2] = output;
    local_48 = _e531;
    uint _e537 = local_48[1];
    local_48[1] = (_e537 + uint((base + 9u)));
    uint _e541 = local_48[0];
    local_49 = uint(_e541);
    uint _e545 = local_48[1];
    output_1.Store(uint(_e545)*4, asuint(uint(_e529)));
}
