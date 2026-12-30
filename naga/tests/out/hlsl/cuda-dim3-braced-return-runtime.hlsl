struct dim3_ {
    uint x;
    uint y;
    uint z;
};

struct uint3_ {
    uint x;
    uint y;
    uint z;
};

struct type_3 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input_1 : register(t0);
RWByteAddressBuffer output_1 : register(u1);
cbuffer count : register(b2) { type_3 count; }

dim3_ Constructdim3_(uint arg0, uint arg1, uint arg2) {
    dim3_ ret = (dim3_)0;
    ret.x = arg0;
    ret.y = arg1;
    ret.z = arg2;
    return ret;
}

dim3_ dim_return_empty()
{
    const dim3_ dim3_1 = Constructdim3_(1u, 1u, 1u);
    return dim3_1;
}

dim3_ dim_return_one()
{
    const dim3_ dim3_2 = Constructdim3_(7u, 1u, 1u);
    return dim3_2;
}

dim3_ dim_return_two()
{
    const dim3_ dim3_3 = Constructdim3_(11u, 13u, 1u);
    return dim3_3;
}

dim3_ dim_return_three()
{
    const dim3_ dim3_4 = Constructdim3_(17u, 19u, 23u);
    return dim3_4;
}

dim3_ dim_return_from_uint3_(uint3_ value_7)
{
    uint3_ value_8 = (uint3_)0;

    value_8 = value_7;
    uint3_ _e2 = value_8;
    const dim3_ dim3_5 = Constructdim3_(_e2.x, _e2.y, _e2.z);
    return dim3_5;
}

uint dim_return_kind(dim3_ value_9)
{
    dim3_ value_10 = (dim3_)0;

    value_10 = value_9;
    return 11u;
}

uint dim_return_kind_1(uint3_ value_11)
{
    uint3_ value_12 = (uint3_)0;

    value_12 = value_11;
    return 22u;
}

dim3_ dim_return_copy_dim3_(dim3_ value_13)
{
    dim3_ value_14 = (dim3_)0;

    value_14 = value_13;
    dim3_ _e2 = value_14;
    const dim3_ dim3_6 = _e2;
    return dim3_6;
}

uint3_ Constructuint3_(uint arg0, uint arg1, uint arg2) {
    uint3_ ret = (uint3_)0;
    ret.x = arg0;
    ret.y = arg1;
    ret.z = arg2;
    return ret;
}

typedef uint ret_ZeroValuearray2_uint_[2];
ret_ZeroValuearray2_uint_ ZeroValuearray2_uint_() {
    return (uint[2])0;
}

uint ZeroValueuint() {
    return (uint)0;
}

dim3_ ZeroValuedim3_() {
    return (dim3_)0;
}

bool ZeroValuebool() {
    return (bool)0;
}

[numthreads(4, 1, 1)]
void dim3_braced_return(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint input[2] = (uint[2])0;
    uint output[2] = (uint[2])0;
    dim3_ original = (dim3_)0;
    uint3_ packed = (uint3_)0;
    uint counter = (uint)0;
    dim3_ local = (dim3_)0;
    uint out_[2] = (uint[2])0;
    uint base = (uint)0;
    dim3_ value = (dim3_)0;
    uint local_1 = (uint)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    uint out_1[2] = (uint[2])0;
    uint base_1 = (uint)0;
    dim3_ value_1 = (dim3_)0;
    uint local_4 = (uint)0;
    uint local_5 = (uint)0;
    uint local_6 = (uint)0;
    uint out_2[2] = (uint[2])0;
    uint base_2 = (uint)0;
    dim3_ value_2 = (dim3_)0;
    uint local_7 = (uint)0;
    uint local_8 = (uint)0;
    uint local_9 = (uint)0;
    uint out_3[2] = (uint[2])0;
    uint base_3 = (uint)0;
    dim3_ value_3 = (dim3_)0;
    uint local_10 = (uint)0;
    uint local_11 = (uint)0;
    uint local_12 = (uint)0;
    uint out_4[2] = (uint[2])0;
    uint base_4 = (uint)0;
    dim3_ value_4 = (dim3_)0;
    uint local_13 = (uint)0;
    uint local_14 = (uint)0;
    uint local_15 = (uint)0;
    uint out_5[2] = (uint[2])0;
    uint base_5 = (uint)0;
    dim3_ value_5 = (dim3_)0;
    uint local_16 = (uint)0;
    uint local_17 = (uint)0;
    uint local_18 = (uint)0;
    bool early = (bool)0;
    uint local_19 = (uint)0;
    uint local_20 = (uint)0;
    uint local_21 = (uint)0;
    uint local_22 = (uint)0;
    uint local_23 = (uint)0;
    uint local_24 = (uint)0;
    uint local_25 = (uint)0;
    uint local_26 = (uint)0;
    uint local_27 = (uint)0;
    uint local_28 = (uint)0;
    uint local_29 = (uint)0;
    uint local_30 = (uint)0;
    uint local_31 = (uint)0;
    uint local_32 = (uint)0;
    uint local_33 = (uint)0;
    bool local_34 = (bool)0;
    uint out_6[2] = (uint[2])0;
    uint base_6 = (uint)0;
    dim3_ value_6 = (dim3_)0;
    uint local_35 = (uint)0;
    uint local_36 = (uint)0;
    uint local_37 = (uint)0;
    uint local_38[2] = (uint[2])0;
    uint local_39 = (uint)0;
    uint local_40[2] = (uint[2])0;
    uint local_41 = (uint)0;
    uint local_42[2] = (uint[2])0;
    uint local_43 = (uint)0;
    uint local_44[2] = (uint[2])0;
    uint local_45 = (uint)0;
    uint local_46[2] = (uint[2])0;
    uint local_47 = (uint)0;
    uint local_48[2] = (uint[2])0;
    uint local_49 = (uint)0;
    uint local_50[2] = (uint[2])0;
    uint local_51 = (uint)0;
    uint local_52[2] = (uint[2])0;
    uint local_53 = (uint)0;
    uint local_54[2] = (uint[2])0;
    uint local_55 = (uint)0;
    uint local_56[2] = (uint[2])0;
    uint local_57 = (uint)0;
    uint local_58[2] = (uint[2])0;
    uint local_59 = (uint)0;
    uint local_60[2] = (uint[2])0;
    uint local_61 = (uint)0;
    uint local_62[2] = (uint[2])0;
    uint local_63 = (uint)0;
    uint local_64[2] = (uint[2])0;
    uint local_65 = (uint)0;
    uint local_66[2] = (uint[2])0;
    uint local_67 = (uint)0;
    uint local_68[2] = (uint[2])0;
    uint local_69 = (uint)0;
    uint local_70[2] = (uint[2])0;
    uint local_71 = (uint)0;
    uint local_72[2] = (uint[2])0;
    uint local_73 = (uint)0;
    uint local_74[2] = (uint[2])0;
    uint local_75 = (uint)0;
    uint local_76[2] = (uint[2])0;
    uint local_77 = (uint)0;
    uint local_78[2] = (uint[2])0;
    uint local_79 = (uint)0;
    uint local_80[2] = (uint[2])0;
    uint local_81 = (uint)0;
    uint local_82[2] = (uint[2])0;
    uint local_83 = (uint)0;
    uint local_84[2] = (uint[2])0;
    uint local_85 = (uint)0;
    uint local_86[2] = (uint[2])0;
    uint local_87 = (uint)0;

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
    uint base_7 = (4u + (lane * 28u));
    uint _e28[2] = input;
    local_38 = _e28;
    uint _e31 = local_38[1];
    local_38[1] = (_e31 + lane);
    uint _e35 = local_38[0];
    local_39 = uint(_e35);
    uint _e39 = local_38[1];
    uint seed = asuint(input_1.Load(uint(_e39)*4));
    uint _e45[2] = output;
    const dim3_ _e46 = dim_return_empty();
    base = ZeroValueuint();
    value = ZeroValuedim3_();
    local_1 = ZeroValueuint();
    local_2 = ZeroValueuint();
    local_3 = ZeroValueuint();
    out_ = _e45;
    base = base_7;
    value = _e46;
    uint _e61 = value.x;
    uint _e63[2] = out_;
    uint _e64 = base;
    local_1 = _e64;
    local_40 = _e63;
    uint _e67 = local_1;
    uint _e69 = local_40[1];
    local_40[1] = (_e69 + _e67);
    uint _e73 = local_40[0];
    local_41 = uint(_e73);
    uint _e77 = local_40[1];
    output_1.Store(uint(_e77)*4, asuint(_e61));
    uint _e82 = value.y;
    uint _e83[2] = out_;
    uint _e84 = base;
    local_2 = uint((_e84 + 1u));
    local_42 = _e83;
    uint _e90 = local_2;
    uint _e92 = local_42[1];
    local_42[1] = (_e92 + _e90);
    uint _e96 = local_42[0];
    local_43 = uint(_e96);
    uint _e100 = local_42[1];
    output_1.Store(uint(_e100)*4, asuint(_e82));
    uint _e104 = value.z;
    uint _e105[2] = out_;
    uint _e106 = base;
    local_3 = uint((_e106 + 2u));
    local_44 = _e105;
    uint _e112 = local_3;
    uint _e114 = local_44[1];
    local_44[1] = (_e114 + _e112);
    uint _e118 = local_44[0];
    local_45 = uint(_e118);
    uint _e122 = local_44[1];
    output_1.Store(uint(_e122)*4, asuint(_e104));
    uint _e125[2] = output;
    const dim3_ _e128 = dim_return_one();
    base_1 = ZeroValueuint();
    value_1 = ZeroValuedim3_();
    local_4 = ZeroValueuint();
    local_5 = ZeroValueuint();
    local_6 = ZeroValueuint();
    out_1 = _e125;
    base_1 = (base_7 + 3u);
    value_1 = _e128;
    uint _e143 = value_1.x;
    uint _e145[2] = out_1;
    uint _e146 = base_1;
    local_4 = _e146;
    local_46 = _e145;
    uint _e149 = local_4;
    uint _e151 = local_46[1];
    local_46[1] = (_e151 + _e149);
    uint _e155 = local_46[0];
    local_47 = uint(_e155);
    uint _e159 = local_46[1];
    output_1.Store(uint(_e159)*4, asuint(_e143));
    uint _e163 = value_1.y;
    uint _e164[2] = out_1;
    uint _e165 = base_1;
    local_5 = uint((_e165 + 1u));
    local_48 = _e164;
    uint _e171 = local_5;
    uint _e173 = local_48[1];
    local_48[1] = (_e173 + _e171);
    uint _e177 = local_48[0];
    local_49 = uint(_e177);
    uint _e181 = local_48[1];
    output_1.Store(uint(_e181)*4, asuint(_e163));
    uint _e185 = value_1.z;
    uint _e186[2] = out_1;
    uint _e187 = base_1;
    local_6 = uint((_e187 + 2u));
    local_50 = _e186;
    uint _e193 = local_6;
    uint _e195 = local_50[1];
    local_50[1] = (_e195 + _e193);
    uint _e199 = local_50[0];
    local_51 = uint(_e199);
    uint _e203 = local_50[1];
    output_1.Store(uint(_e203)*4, asuint(_e185));
    uint _e206[2] = output;
    const dim3_ _e209 = dim_return_two();
    base_2 = ZeroValueuint();
    value_2 = ZeroValuedim3_();
    local_7 = ZeroValueuint();
    local_8 = ZeroValueuint();
    local_9 = ZeroValueuint();
    out_2 = _e206;
    base_2 = (base_7 + 6u);
    value_2 = _e209;
    uint _e224 = value_2.x;
    uint _e226[2] = out_2;
    uint _e227 = base_2;
    local_7 = _e227;
    local_52 = _e226;
    uint _e230 = local_7;
    uint _e232 = local_52[1];
    local_52[1] = (_e232 + _e230);
    uint _e236 = local_52[0];
    local_53 = uint(_e236);
    uint _e240 = local_52[1];
    output_1.Store(uint(_e240)*4, asuint(_e224));
    uint _e244 = value_2.y;
    uint _e245[2] = out_2;
    uint _e246 = base_2;
    local_8 = uint((_e246 + 1u));
    local_54 = _e245;
    uint _e252 = local_8;
    uint _e254 = local_54[1];
    local_54[1] = (_e254 + _e252);
    uint _e258 = local_54[0];
    local_55 = uint(_e258);
    uint _e262 = local_54[1];
    output_1.Store(uint(_e262)*4, asuint(_e244));
    uint _e266 = value_2.z;
    uint _e267[2] = out_2;
    uint _e268 = base_2;
    local_9 = uint((_e268 + 2u));
    local_56 = _e267;
    uint _e274 = local_9;
    uint _e276 = local_56[1];
    local_56[1] = (_e276 + _e274);
    uint _e280 = local_56[0];
    local_57 = uint(_e280);
    uint _e284 = local_56[1];
    output_1.Store(uint(_e284)*4, asuint(_e266));
    uint _e287[2] = output;
    const dim3_ _e290 = dim_return_three();
    base_3 = ZeroValueuint();
    value_3 = ZeroValuedim3_();
    local_10 = ZeroValueuint();
    local_11 = ZeroValueuint();
    local_12 = ZeroValueuint();
    out_3 = _e287;
    base_3 = (base_7 + 9u);
    value_3 = _e290;
    uint _e305 = value_3.x;
    uint _e307[2] = out_3;
    uint _e308 = base_3;
    local_10 = _e308;
    local_58 = _e307;
    uint _e311 = local_10;
    uint _e313 = local_58[1];
    local_58[1] = (_e313 + _e311);
    uint _e317 = local_58[0];
    local_59 = uint(_e317);
    uint _e321 = local_58[1];
    output_1.Store(uint(_e321)*4, asuint(_e305));
    uint _e325 = value_3.y;
    uint _e326[2] = out_3;
    uint _e327 = base_3;
    local_11 = uint((_e327 + 1u));
    local_60 = _e326;
    uint _e333 = local_11;
    uint _e335 = local_60[1];
    local_60[1] = (_e335 + _e333);
    uint _e339 = local_60[0];
    local_61 = uint(_e339);
    uint _e343 = local_60[1];
    output_1.Store(uint(_e343)*4, asuint(_e325));
    uint _e347 = value_3.z;
    uint _e348[2] = out_3;
    uint _e349 = base_3;
    local_12 = uint((_e349 + 2u));
    local_62 = _e348;
    uint _e355 = local_12;
    uint _e357 = local_62[1];
    local_62[1] = (_e357 + _e355);
    uint _e361 = local_62[0];
    local_63 = uint(_e361);
    uint _e365 = local_62[1];
    output_1.Store(uint(_e365)*4, asuint(_e347));
    original = Constructdim3_((seed + 1u), (seed + 2u), (seed + 3u));
    uint _e376[2] = output;
    dim3_ _e379 = original;
    const dim3_ _e380 = dim_return_copy_dim3_(_e379);
    base_4 = ZeroValueuint();
    value_4 = ZeroValuedim3_();
    local_13 = ZeroValueuint();
    local_14 = ZeroValueuint();
    local_15 = ZeroValueuint();
    out_4 = _e376;
    base_4 = (base_7 + 12u);
    value_4 = _e380;
    uint _e395 = value_4.x;
    uint _e397[2] = out_4;
    uint _e398 = base_4;
    local_13 = _e398;
    local_64 = _e397;
    uint _e401 = local_13;
    uint _e403 = local_64[1];
    local_64[1] = (_e403 + _e401);
    uint _e407 = local_64[0];
    local_65 = uint(_e407);
    uint _e411 = local_64[1];
    output_1.Store(uint(_e411)*4, asuint(_e395));
    uint _e415 = value_4.y;
    uint _e416[2] = out_4;
    uint _e417 = base_4;
    local_14 = uint((_e417 + 1u));
    local_66 = _e416;
    uint _e423 = local_14;
    uint _e425 = local_66[1];
    local_66[1] = (_e425 + _e423);
    uint _e429 = local_66[0];
    local_67 = uint(_e429);
    uint _e433 = local_66[1];
    output_1.Store(uint(_e433)*4, asuint(_e415));
    uint _e437 = value_4.z;
    uint _e438[2] = out_4;
    uint _e439 = base_4;
    local_15 = uint((_e439 + 2u));
    local_68 = _e438;
    uint _e445 = local_15;
    uint _e447 = local_68[1];
    local_68[1] = (_e447 + _e445);
    uint _e451 = local_68[0];
    local_69 = uint(_e451);
    uint _e455 = local_68[1];
    output_1.Store(uint(_e455)*4, asuint(_e437));
    packed = Constructuint3_(29u, 31u, 37u);
    uint _e463[2] = output;
    uint3_ _e466 = packed;
    const dim3_ _e467 = dim_return_from_uint3_(_e466);
    base_5 = ZeroValueuint();
    value_5 = ZeroValuedim3_();
    local_16 = ZeroValueuint();
    local_17 = ZeroValueuint();
    local_18 = ZeroValueuint();
    out_5 = _e463;
    base_5 = (base_7 + 15u);
    value_5 = _e467;
    uint _e482 = value_5.x;
    uint _e484[2] = out_5;
    uint _e485 = base_5;
    local_16 = _e485;
    local_70 = _e484;
    uint _e488 = local_16;
    uint _e490 = local_70[1];
    local_70[1] = (_e490 + _e488);
    uint _e494 = local_70[0];
    local_71 = uint(_e494);
    uint _e498 = local_70[1];
    output_1.Store(uint(_e498)*4, asuint(_e482));
    uint _e502 = value_5.y;
    uint _e503[2] = out_5;
    uint _e504 = base_5;
    local_17 = uint((_e504 + 1u));
    local_72 = _e503;
    uint _e510 = local_17;
    uint _e512 = local_72[1];
    local_72[1] = (_e512 + _e510);
    uint _e516 = local_72[0];
    local_73 = uint(_e516);
    uint _e520 = local_72[1];
    output_1.Store(uint(_e520)*4, asuint(_e502));
    uint _e524 = value_5.z;
    uint _e525[2] = out_5;
    uint _e526 = base_5;
    local_18 = uint((_e526 + 2u));
    local_74 = _e525;
    uint _e532 = local_18;
    uint _e534 = local_74[1];
    local_74[1] = (_e534 + _e532);
    uint _e538 = local_74[0];
    local_75 = uint(_e538);
    uint _e542 = local_74[1];
    output_1.Store(uint(_e542)*4, asuint(_e524));
    counter = 0u;
    uint _e547[2] = output;
    early = ZeroValuebool();
    local_19 = ZeroValueuint();
    local_20 = ZeroValueuint();
    local_21 = ZeroValueuint();
    local_22 = ZeroValueuint();
    local_23 = ZeroValueuint();
    local_24 = ZeroValueuint();
    local_25 = ZeroValueuint();
    local_26 = ZeroValueuint();
    local_27 = ZeroValueuint();
    local_28 = ZeroValueuint();
    local_29 = ZeroValueuint();
    local_30 = ZeroValueuint();
    local_31 = ZeroValueuint();
    local_32 = ZeroValueuint();
    local_33 = ZeroValueuint();
    local_34 = false;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        early = ((lane & 1u) != 0u);
        bool _e589 = early;
        if (_e589) {
            uint _e590 = counter;
            local_24 = _e590;
            uint _e592 = local_24;
            counter = (_e592 + uint(int(1)));
            uint _e596 = counter;
            local_25 = _e596;
            uint _e598 = local_25;
            local_19 = _e598;
            uint _e600 = local_19;
            uint _e601 = counter;
            local_26 = _e601;
            uint _e603 = local_26;
            counter = (_e603 + uint(int(1)));
            uint _e607 = counter;
            local_27 = _e607;
            uint _e609 = local_27;
            local_20 = _e609;
            uint _e611 = local_20;
            local = Constructdim3_(_e600, _e611, 1u);
            local_34 = true;
            break;
        }
        uint _e616 = counter;
        counter = (_e616 + 3u);
        uint _e619 = counter;
        local_28 = _e619;
        uint _e621 = local_28;
        counter = (_e621 + uint(int(1)));
        uint _e625 = counter;
        local_29 = _e625;
        uint _e627 = local_29;
        local_21 = _e627;
        uint _e629 = local_21;
        uint _e630 = counter;
        local_30 = _e630;
        uint _e632 = local_30;
        counter = (_e632 + uint(int(1)));
        uint _e636 = counter;
        local_31 = _e636;
        uint _e638 = local_31;
        local_22 = _e638;
        uint _e640 = local_22;
        uint _e641 = counter;
        local_32 = _e641;
        uint _e643 = local_32;
        counter = (_e643 + uint(int(1)));
        uint _e647 = counter;
        local_33 = _e647;
        uint _e649 = local_33;
        local_23 = _e649;
        uint _e651 = local_23;
        local = Constructdim3_(_e629, _e640, _e651);
        local_34 = true;
        break;
        break;
    }
    dim3_ _e656 = local;
    base_6 = ZeroValueuint();
    value_6 = ZeroValuedim3_();
    local_35 = ZeroValueuint();
    local_36 = ZeroValueuint();
    local_37 = ZeroValueuint();
    out_6 = _e547;
    base_6 = (base_7 + 18u);
    value_6 = _e656;
    uint _e671 = value_6.x;
    uint _e673[2] = out_6;
    uint _e674 = base_6;
    local_35 = _e674;
    local_76 = _e673;
    uint _e677 = local_35;
    uint _e679 = local_76[1];
    local_76[1] = (_e679 + _e677);
    uint _e683 = local_76[0];
    local_77 = uint(_e683);
    uint _e687 = local_76[1];
    output_1.Store(uint(_e687)*4, asuint(_e671));
    uint _e691 = value_6.y;
    uint _e692[2] = out_6;
    uint _e693 = base_6;
    local_36 = uint((_e693 + 1u));
    local_78 = _e692;
    uint _e699 = local_36;
    uint _e701 = local_78[1];
    local_78[1] = (_e701 + _e699);
    uint _e705 = local_78[0];
    local_79 = uint(_e705);
    uint _e709 = local_78[1];
    output_1.Store(uint(_e709)*4, asuint(_e691));
    uint _e713 = value_6.z;
    uint _e714[2] = out_6;
    uint _e715 = base_6;
    local_37 = uint((_e715 + 2u));
    local_80 = _e714;
    uint _e721 = local_37;
    uint _e723 = local_80[1];
    local_80[1] = (_e723 + _e721);
    uint _e727 = local_80[0];
    local_81 = uint(_e727);
    uint _e731 = local_80[1];
    output_1.Store(uint(_e731)*4, asuint(_e713));
    uint _e734 = counter;
    uint _e735[2] = output;
    local_82 = _e735;
    uint _e741 = local_82[1];
    local_82[1] = (_e741 + uint((base_7 + 21u)));
    uint _e745 = local_82[0];
    local_83 = uint(_e745);
    uint _e749 = local_82[1];
    output_1.Store(uint(_e749)*4, asuint(_e734));
    const dim3_ _e752 = dim_return_empty();
    const uint _e753 = dim_return_kind(_e752);
    uint _e754[2] = output;
    local_84 = _e754;
    uint _e760 = local_84[1];
    local_84[1] = (_e760 + uint((base_7 + 22u)));
    uint _e764 = local_84[0];
    local_85 = uint(_e764);
    uint _e768 = local_84[1];
    output_1.Store(uint(_e768)*4, asuint(_e753));
    uint3_ _e771 = packed;
    const uint _e772 = dim_return_kind_1(_e771);
    uint _e773[2] = output;
    local_86 = _e773;
    uint _e779 = local_86[1];
    local_86[1] = (_e779 + uint((base_7 + 23u)));
    uint _e783 = local_86[0];
    local_87 = uint(_e783);
    uint _e787 = local_86[1];
    output_1.Store(uint(_e787)*4, asuint(_e772));
}
