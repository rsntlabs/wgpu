struct dim3_ {
    uint x;
    uint y;
    uint z;
};

struct Packet_cuda_record_0_ {
    int values[3];
    int marker;
};

struct type_7 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input_1 : register(t0);
RWByteAddressBuffer output_1 : register(u1);
cbuffer count : register(b2) { type_7 count; }

dim3_ Constructdim3_(uint arg0, uint arg1, uint arg2) {
    dim3_ ret = (dim3_)0;
    ret.x = arg0;
    ret.y = arg1;
    ret.z = arg2;
    return ret;
}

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
void array_aliases(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint input[2] = (uint[2])0;
    uint output[2] = (uint[2])0;
    int row[3] = (int[3])0;
    uint local = (uint)0;
    int frozen[3] = (int[3])0;
    uint local_1 = (uint)0;
    int matrix_[2][3] = (int[2][3])0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    Packet_cuda_record_0_ packet = (Packet_cuda_record_0_)0;
    uint local_4 = (uint)0;
    dim3_ shapes[2] = (dim3_[2])0;
    dim3_ local_5[2] = (dim3_[2])0;
    uint local_6 = (uint)0;
    int inferred[2][3] = (int[2][3])0;
    uint local_7 = (uint)0;
    uint local_8 = (uint)0;
    uint local_9 = (uint)0;
    uint selected[2] = (uint[2])0;
    uint local_10 = (uint)0;
    uint values[2] = (uint[2])0;
    uint local_11 = (uint)0;
    uint local_12 = (uint)0;
    int local_13 = (int)0;
    int local_14 = (int)0;
    uint rows[2] = (uint[2])0;
    uint local_15 = (uint)0;
    uint local_16 = (uint)0;
    uint local_17 = (uint)0;
    uint local_18 = (uint)0;
    int local_19 = (int)0;
    int local_20 = (int)0;
    uint rows_1[2] = (uint[2])0;
    uint local_21 = (uint)0;
    uint local_22 = (uint)0;
    uint local_23 = (uint)0;
    uint local_24 = (uint)0;
    int local_25 = (int)0;
    int local_26 = (int)0;
    uint local_27[2] = (uint[2])0;
    uint local_28 = (uint)0;
    uint local_29[2] = (uint[2])0;
    uint local_30 = (uint)0;
    uint local_31[2] = (uint[2])0;
    uint local_32 = (uint)0;
    uint local_33[2] = (uint[2])0;
    uint local_34 = (uint)0;
    uint local_35[2] = (uint[2])0;
    uint local_36 = (uint)0;
    uint local_37[2] = (uint[2])0;
    uint local_38 = (uint)0;
    uint local_39[2] = (uint[2])0;
    uint local_40 = (uint)0;
    uint local_41[2] = (uint[2])0;
    uint local_42 = (uint)0;
    uint local_43[2] = (uint[2])0;
    uint local_44 = (uint)0;
    uint local_45[2] = (uint[2])0;
    uint local_46 = (uint)0;
    uint local_47[2] = (uint[2])0;
    uint local_48 = (uint)0;
    uint local_49[2] = (uint[2])0;
    uint local_50 = (uint)0;
    uint local_51[2] = (uint[2])0;
    uint local_52 = (uint)0;
    uint local_53[2] = (uint[2])0;
    uint local_54 = (uint)0;
    uint local_55[2] = (uint[2])0;
    uint local_56 = (uint)0;
    uint local_57[2] = (uint[2])0;
    uint local_58 = (uint)0;
    uint local_59[2] = (uint[2])0;
    uint local_60 = (uint)0;
    uint local_61[2] = (uint[2])0;
    uint local_62 = (uint)0;
    uint local_63[2] = (uint[2])0;
    uint local_64 = (uint)0;
    uint local_65[2] = (uint[2])0;
    uint local_66 = (uint)0;
    uint local_67[2] = (uint[2])0;
    uint local_68 = (uint)0;
    uint local_69[2] = (uint[2])0;
    uint local_70 = (uint)0;
    uint local_71[2] = (uint[2])0;
    uint local_72 = (uint)0;
    uint local_73[2] = (uint[2])0;
    uint local_74 = (uint)0;
    uint local_75[2] = (uint[2])0;
    uint local_76 = (uint)0;
    uint local_77[2] = (uint[2])0;
    uint local_78 = (uint)0;
    uint local_79[2] = (uint[2])0;
    uint local_80 = (uint)0;
    uint local_81[2] = (uint[2])0;
    uint local_82 = (uint)0;
    uint local_83[2] = (uint[2])0;
    uint local_84 = (uint)0;
    uint local_85[2] = (uint[2])0;
    uint local_86 = (uint)0;
    uint local_87[2] = (uint[2])0;
    uint local_88 = (uint)0;
    uint local_89[2] = (uint[2])0;
    uint local_90 = (uint)0;
    uint local_91[2] = (uint[2])0;
    uint local_92 = (uint)0;
    uint local_93[2] = (uint[2])0;
    uint local_94 = (uint)0;
    uint local_95[2] = (uint[2])0;
    uint local_96 = (uint)0;
    uint local_97[2] = (uint[2])0;
    uint local_98 = (uint)0;
    uint local_99[2] = (uint[2])0;
    uint local_100 = (uint)0;
    uint local_101[2] = (uint[2])0;
    uint local_102 = (uint)0;
    uint local_103[2] = (uint[2])0;
    uint local_104 = (uint)0;
    uint local_105[2] = (uint[2])0;
    uint local_106 = (uint)0;
    uint local_107[2] = (uint[2])0;
    uint local_108 = (uint)0;
    uint local_109[2] = (uint[2])0;
    uint local_110 = (uint)0;

    input = ZeroValuearray2_uint_();
    input[0] = 2u;
    input[1] = 0u;
    output = ZeroValuearray2_uint_();
    output[0] = 3u;
    output[1] = 0u;
    uint count_1 = count.value;
    uint index = ((blockIdx.x * 4u) + threadIdx.x);
    if ((index >= count_1)) {
        return;
    }
    uint _e24[2] = input;
    uint _e27[2] = input;
    local_27 = _e24;
    uint _e32 = local_27[1];
    local_27[1] = (_e32 + index);
    uint _e36 = local_27[0];
    local_28 = uint(_e36);
    uint _e40 = local_27[1];
    int _e45 = asint(input_1.Load(uint(int(0))*4+uint(_e40)*12));
    local_29 = _e27;
    uint _e48 = local_29[1];
    local_29[1] = (_e48 + index);
    uint _e52 = local_29[0];
    local_30 = uint(_e52);
    uint _e56 = local_29[1];
    int _e60 = asint(input_1.Load(uint(int(1))*4+uint(_e56)*12));
    uint _e62[2] = input;
    local_31 = _e62;
    uint _e67 = local_31[1];
    local_31[1] = (_e67 + index);
    uint _e71 = local_31[0];
    local_32 = uint(_e71);
    uint _e75 = local_31[1];
    int _e79 = asint(input_1.Load(uint(int(2))*4+uint(_e75)*12));
    int value = (((_e45 ^ _e60) ^ _e79) & int(255));
    row[0] = value;
    row[1] = asint(asuint(value) + asuint(int(1)));
    local = 2u;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    bool loop_init = true;
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        if (!loop_init) {
            uint _e95 = local;
            local = (_e95 + 1u);
        }
        loop_init = false;
        uint _e90 = local;
        if ((_e90 >= 3u)) {
            break;
        }
        row[min(uint(_e90), 2u)] = ZeroValueint();
    }
    frozen[0] = asint(asuint(value) + asuint(int(7)));
    frozen[1] = asint(asuint(value) + asuint(int(8)));
    local_1 = 2u;
    uint2 loop_bound_1 = uint2(4294967295u, 4294967295u);
    bool loop_init_1 = true;
    while(true) {
        if (all(loop_bound_1 == uint2(0u, 0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        if (!loop_init_1) {
            uint _e112 = local_1;
            local_1 = (_e112 + 1u);
        }
        loop_init_1 = false;
        uint _e107 = local_1;
        if ((_e107 >= 3u)) {
            break;
        }
        frozen[min(uint(_e107), 2u)] = ZeroValueint();
    }
    matrix_[0][0] = asint(asuint(value) + asuint(int(2)));
    local_2 = 1u;
    uint2 loop_bound_2 = uint2(4294967295u, 4294967295u);
    bool loop_init_2 = true;
    while(true) {
        if (all(loop_bound_2 == uint2(0u, 0u))) { break; }
        loop_bound_2 -= uint2(loop_bound_2.y == 0u, 1u);
        if (!loop_init_2) {
            uint _e127 = local_2;
            local_2 = (_e127 + 1u);
        }
        loop_init_2 = false;
        uint _e122 = local_2;
        if ((_e122 >= 3u)) {
            break;
        }
        matrix_[0][min(uint(_e122), 2u)] = ZeroValueint();
    }
    matrix_[1][0] = asint(asuint(value) + asuint(int(3)));
    matrix_[1][1] = asint(asuint(value) + asuint(int(4)));
    local_3 = 2u;
    uint2 loop_bound_3 = uint2(4294967295u, 4294967295u);
    bool loop_init_3 = true;
    while(true) {
        if (all(loop_bound_3 == uint2(0u, 0u))) { break; }
        loop_bound_3 -= uint2(loop_bound_3.y == 0u, 1u);
        if (!loop_init_3) {
            uint _e144 = local_3;
            local_3 = (_e144 + 1u);
        }
        loop_init_3 = false;
        uint _e139 = local_3;
        if ((_e139 >= 3u)) {
            break;
        }
        matrix_[1][min(uint(_e139), 2u)] = ZeroValueint();
    }
    packet.values[0] = asint(asuint(value) + asuint(int(5)));
    packet.values[1] = asint(asuint(value) + asuint(int(6)));
    local_4 = 2u;
    uint2 loop_bound_4 = uint2(4294967295u, 4294967295u);
    bool loop_init_4 = true;
    while(true) {
        if (all(loop_bound_4 == uint2(0u, 0u))) { break; }
        loop_bound_4 -= uint2(loop_bound_4.y == 0u, 1u);
        if (!loop_init_4) {
            uint _e162 = local_4;
            local_4 = (_e162 + 1u);
        }
        loop_init_4 = false;
        uint _e157 = local_4;
        if ((_e157 >= 3u)) {
            break;
        }
        packet.values[min(uint(_e157), 2u)] = ZeroValueint();
    }
    packet.marker = asint(asuint(value) + asuint(int(7)));
    local_6 = 0u;
    uint2 loop_bound_5 = uint2(4294967295u, 4294967295u);
    bool loop_init_5 = true;
    while(true) {
        if (all(loop_bound_5 == uint2(0u, 0u))) { break; }
        loop_bound_5 -= uint2(loop_bound_5.y == 0u, 1u);
        if (!loop_init_5) {
            uint _e179 = local_6;
            local_6 = (_e179 + 1u);
        }
        loop_init_5 = false;
        uint _e174 = local_6;
        if ((_e174 >= 2u)) {
            break;
        }
        local_5[min(uint(_e174), 1u)] = Constructdim3_(1u, 1u, 1u);
    }
    dim3_ _e183[2] = local_5;
    shapes = _e183;
    inferred[0][0] = asint(asuint(value) + asuint(int(10)));
    local_7 = 1u;
    uint2 loop_bound_6 = uint2(4294967295u, 4294967295u);
    bool loop_init_6 = true;
    while(true) {
        if (all(loop_bound_6 == uint2(0u, 0u))) { break; }
        loop_bound_6 -= uint2(loop_bound_6.y == 0u, 1u);
        if (!loop_init_6) {
            uint _e197 = local_7;
            local_7 = (_e197 + 1u);
        }
        loop_init_6 = false;
        uint _e192 = local_7;
        if ((_e192 >= 3u)) {
            break;
        }
        inferred[0][min(uint(_e192), 2u)] = ZeroValueint();
    }
    inferred[1][0] = asint(asuint(value) + asuint(int(11)));
    inferred[1][1] = asint(asuint(value) + asuint(int(12)));
    local_8 = 2u;
    uint2 loop_bound_7 = uint2(4294967295u, 4294967295u);
    bool loop_init_7 = true;
    while(true) {
        if (all(loop_bound_7 == uint2(0u, 0u))) { break; }
        loop_bound_7 -= uint2(loop_bound_7.y == 0u, 1u);
        if (!loop_init_7) {
            uint _e214 = local_8;
            local_8 = (_e214 + 1u);
        }
        loop_init_7 = false;
        uint _e209 = local_8;
        if ((_e209 >= 3u)) {
            break;
        }
        inferred[1][min(uint(_e209), 2u)] = ZeroValueint();
    }
    local_11 = ZeroValueuint();
    local_12 = ZeroValueuint();
    local_13 = ZeroValueint();
    local_14 = ZeroValueint();
    values = ZeroValuearray2_uint_();
    values[0] = 4u;
    values[1] = 0u;
    uint _e232[2] = values;
    local_11 = uint(int(1));
    local_33 = _e232;
    uint _e237 = local_11;
    uint _e239 = local_33[1];
    local_33[1] = (_e239 + _e237);
    uint _e243 = local_33[0];
    local_34 = uint(_e243);
    uint _e247 = local_33[1];
    uint _e248 = uint(_e247);
    int _e250 = row[min(uint(_e248), 2u)];
    local_13 = _e250;
    int _e252 = local_13;
    row[min(uint(_e248), 2u)] = asint(asuint(_e252) + asuint(int(4)));
    uint _e256[2] = values;
    local_12 = uint(int(1));
    local_35 = _e256;
    uint _e261 = local_12;
    uint _e263 = local_35[1];
    local_35[1] = (_e263 + _e261);
    uint _e267 = local_35[0];
    local_36 = uint(_e267);
    uint _e271 = local_35[1];
    int _e274 = row[min(uint(uint(_e271)), 2u)];
    local_14 = _e274;
    int changed = local_14;
    local_9 = uint(int(0));
    selected = ZeroValuearray2_uint_();
    selected[0] = 5u;
    selected[1] = 0u;
    uint _e286 = local_9;
    uint _e288 = selected[1];
    selected[1] = (_e288 + _e286);
    uint _e293 = selected[1];
    selected[1] = (_e293 + 1u);
    uint _e299[2] = selected;
    local_10 = uint(int(0));
    local_37 = _e299;
    uint _e306 = local_10;
    uint _e308 = local_37[1];
    local_37[1] = (_e308 + _e306);
    uint _e312 = local_37[0];
    local_38 = uint(_e312);
    uint _e316 = local_37[1];
    matrix_[min(uint(uint(_e316)), 1u)][min(uint(uint(int(2))), 2u)] = asint(asuint(value) + asuint(int(13)));
    local_15 = ZeroValueuint();
    local_16 = ZeroValueuint();
    local_17 = ZeroValueuint();
    local_18 = ZeroValueuint();
    local_19 = ZeroValueint();
    local_20 = ZeroValueint();
    rows = ZeroValuearray2_uint_();
    rows[0] = 5u;
    rows[1] = 0u;
    uint _e339[2] = rows;
    local_15 = uint(int(0));
    local_16 = uint(int(0));
    uint _e346[2] = rows;
    local_17 = uint(int(1));
    local_18 = uint(int(2));
    local_39 = _e339;
    uint _e354 = local_15;
    uint _e356 = local_39[1];
    local_39[1] = (_e356 + _e354);
    uint _e360 = local_39[0];
    local_40 = uint(_e360);
    uint _e364 = local_39[1];
    uint _e367 = local_16;
    int _e369 = matrix_[min(uint(uint(_e364)), 1u)][min(uint(_e367), 2u)];
    local_19 = _e369;
    int _e371 = local_19;
    local_41 = _e346;
    uint _e373 = local_17;
    uint _e375 = local_41[1];
    local_41[1] = (_e375 + _e373);
    uint _e379 = local_41[0];
    local_42 = uint(_e379);
    uint _e383 = local_41[1];
    uint _e386 = local_18;
    int _e388 = matrix_[min(uint(uint(_e383)), 1u)][min(uint(_e386), 2u)];
    local_20 = _e388;
    int _e390 = local_20;
    int total = asint(asuint(_e371) + asuint(_e390));
    local_21 = ZeroValueuint();
    local_22 = ZeroValueuint();
    local_23 = ZeroValueuint();
    local_24 = ZeroValueuint();
    local_25 = ZeroValueint();
    local_26 = ZeroValueint();
    rows_1 = ZeroValuearray2_uint_();
    rows_1[0] = 5u;
    rows_1[1] = 0u;
    uint _e411[2] = rows_1;
    local_21 = uint(int(1));
    local_22 = uint(int(0));
    uint _e418[2] = rows_1;
    local_23 = uint(int(1));
    local_24 = uint(int(1));
    local_43 = _e411;
    uint _e426 = local_21;
    uint _e428 = local_43[1];
    local_43[1] = (_e428 + _e426);
    uint _e432 = local_43[0];
    local_44 = uint(_e432);
    uint _e436 = local_43[1];
    uint _e439 = local_22;
    int _e441 = matrix_[min(uint(uint(_e436)), 1u)][min(uint(_e439), 2u)];
    local_25 = _e441;
    int _e443 = local_25;
    local_45 = _e418;
    uint _e445 = local_23;
    uint _e447 = local_45[1];
    local_45[1] = (_e447 + _e445);
    uint _e451 = local_45[0];
    local_46 = uint(_e451);
    uint _e455 = local_45[1];
    uint _e458 = local_24;
    int _e460 = matrix_[min(uint(uint(_e455)), 1u)][min(uint(_e458), 2u)];
    local_26 = _e460;
    int _e462 = local_26;
    int outer = asint(asuint(_e443) + asuint(_e462));
    int marker = asint(asuint(value) + asuint(int(9)));
    uint base = ((index + 1u) * 32u);
    int _e472 = row[int(0)];
    uint _e475[2] = output;
    local_47 = _e475;
    uint _e478 = local_47[1];
    local_47[1] = (_e478 + base);
    uint _e482 = local_47[0];
    local_48 = uint(_e482);
    uint _e486 = local_47[1];
    output_1.Store(uint(_e486)*4, asuint(uint(_e472)));
    int _e492 = row[int(1)];
    uint _e494[2] = output;
    local_49 = _e494;
    uint _e500 = local_49[1];
    local_49[1] = (_e500 + uint((base + 1u)));
    uint _e504 = local_49[0];
    local_50 = uint(_e504);
    uint _e508 = local_49[1];
    output_1.Store(uint(_e508)*4, asuint(uint(_e492)));
    int _e513 = row[int(2)];
    uint _e515[2] = output;
    local_51 = _e515;
    uint _e521 = local_51[1];
    local_51[1] = (_e521 + uint((base + 2u)));
    uint _e525 = local_51[0];
    local_52 = uint(_e525);
    uint _e529 = local_51[1];
    output_1.Store(uint(_e529)*4, asuint(uint(_e513)));
    uint _e533[2] = output;
    local_53 = _e533;
    uint _e539 = local_53[1];
    local_53[1] = (_e539 + uint((base + 3u)));
    uint _e543 = local_53[0];
    local_54 = uint(_e543);
    uint _e547 = local_53[1];
    output_1.Store(uint(_e547)*4, asuint(uint(changed)));
    int _e552 = frozen[int(0)];
    uint _e554[2] = output;
    local_55 = _e554;
    uint _e560 = local_55[1];
    local_55[1] = (_e560 + uint((base + 4u)));
    uint _e564 = local_55[0];
    local_56 = uint(_e564);
    uint _e568 = local_55[1];
    output_1.Store(uint(_e568)*4, asuint(uint(_e552)));
    int _e573 = frozen[int(1)];
    uint _e575[2] = output;
    local_57 = _e575;
    uint _e581 = local_57[1];
    local_57[1] = (_e581 + uint((base + 5u)));
    uint _e585 = local_57[0];
    local_58 = uint(_e585);
    uint _e589 = local_57[1];
    output_1.Store(uint(_e589)*4, asuint(uint(_e573)));
    int _e594 = frozen[int(2)];
    uint _e596[2] = output;
    local_59 = _e596;
    uint _e602 = local_59[1];
    local_59[1] = (_e602 + uint((base + 6u)));
    uint _e606 = local_59[0];
    local_60 = uint(_e606);
    uint _e610 = local_59[1];
    output_1.Store(uint(_e610)*4, asuint(uint(_e594)));
    int _e617 = matrix_[int(0)][int(0)];
    uint _e619[2] = output;
    local_61 = _e619;
    uint _e625 = local_61[1];
    local_61[1] = (_e625 + uint((base + 7u)));
    uint _e629 = local_61[0];
    local_62 = uint(_e629);
    uint _e633 = local_61[1];
    output_1.Store(uint(_e633)*4, asuint(uint(_e617)));
    int _e640 = matrix_[int(0)][int(1)];
    uint _e642[2] = output;
    local_63 = _e642;
    uint _e648 = local_63[1];
    local_63[1] = (_e648 + uint((base + 8u)));
    uint _e652 = local_63[0];
    local_64 = uint(_e652);
    uint _e656 = local_63[1];
    output_1.Store(uint(_e656)*4, asuint(uint(_e640)));
    int _e663 = matrix_[int(0)][int(2)];
    uint _e665[2] = output;
    local_65 = _e665;
    uint _e671 = local_65[1];
    local_65[1] = (_e671 + uint((base + 9u)));
    uint _e675 = local_65[0];
    local_66 = uint(_e675);
    uint _e679 = local_65[1];
    output_1.Store(uint(_e679)*4, asuint(uint(_e663)));
    int _e686 = matrix_[int(1)][int(0)];
    uint _e688[2] = output;
    local_67 = _e688;
    uint _e694 = local_67[1];
    local_67[1] = (_e694 + uint((base + 10u)));
    uint _e698 = local_67[0];
    local_68 = uint(_e698);
    uint _e702 = local_67[1];
    output_1.Store(uint(_e702)*4, asuint(uint(_e686)));
    int _e709 = matrix_[int(1)][int(1)];
    uint _e711[2] = output;
    local_69 = _e711;
    uint _e717 = local_69[1];
    local_69[1] = (_e717 + uint((base + 11u)));
    uint _e721 = local_69[0];
    local_70 = uint(_e721);
    uint _e725 = local_69[1];
    output_1.Store(uint(_e725)*4, asuint(uint(_e709)));
    int _e732 = matrix_[int(1)][int(2)];
    uint _e734[2] = output;
    local_71 = _e734;
    uint _e740 = local_71[1];
    local_71[1] = (_e740 + uint((base + 12u)));
    uint _e744 = local_71[0];
    local_72 = uint(_e744);
    uint _e748 = local_71[1];
    output_1.Store(uint(_e748)*4, asuint(uint(_e732)));
    uint _e752[2] = output;
    local_73 = _e752;
    uint _e758 = local_73[1];
    local_73[1] = (_e758 + uint((base + 13u)));
    uint _e762 = local_73[0];
    local_74 = uint(_e762);
    uint _e766 = local_73[1];
    output_1.Store(uint(_e766)*4, asuint(uint(total)));
    uint _e770[2] = output;
    local_75 = _e770;
    uint _e776 = local_75[1];
    local_75[1] = (_e776 + uint((base + 14u)));
    uint _e780 = local_75[0];
    local_76 = uint(_e780);
    uint _e784 = local_75[1];
    output_1.Store(uint(_e784)*4, asuint(uint(outer)));
    int _e790 = packet.values[int(0)];
    uint _e792[2] = output;
    local_77 = _e792;
    uint _e798 = local_77[1];
    local_77[1] = (_e798 + uint((base + 15u)));
    uint _e802 = local_77[0];
    local_78 = uint(_e802);
    uint _e806 = local_77[1];
    output_1.Store(uint(_e806)*4, asuint(uint(_e790)));
    int _e812 = packet.values[int(1)];
    uint _e814[2] = output;
    local_79 = _e814;
    uint _e820 = local_79[1];
    local_79[1] = (_e820 + uint((base + 16u)));
    uint _e824 = local_79[0];
    local_80 = uint(_e824);
    uint _e828 = local_79[1];
    output_1.Store(uint(_e828)*4, asuint(uint(_e812)));
    int _e834 = packet.values[int(2)];
    uint _e836[2] = output;
    local_81 = _e836;
    uint _e842 = local_81[1];
    local_81[1] = (_e842 + uint((base + 17u)));
    uint _e846 = local_81[0];
    local_82 = uint(_e846);
    uint _e850 = local_81[1];
    output_1.Store(uint(_e850)*4, asuint(uint(_e834)));
    int _e854 = packet.marker;
    uint _e856[2] = output;
    local_83 = _e856;
    uint _e862 = local_83[1];
    local_83[1] = (_e862 + uint((base + 18u)));
    uint _e866 = local_83[0];
    local_84 = uint(_e866);
    uint _e870 = local_83[1];
    output_1.Store(uint(_e870)*4, asuint(uint(_e854)));
    uint _e876 = shapes[int(0)].x;
    uint _e877[2] = output;
    local_85 = _e877;
    uint _e883 = local_85[1];
    local_85[1] = (_e883 + uint((base + 19u)));
    uint _e887 = local_85[0];
    local_86 = uint(_e887);
    uint _e891 = local_85[1];
    output_1.Store(uint(_e891)*4, asuint(_e876));
    uint _e897 = shapes[int(0)].y;
    uint _e898[2] = output;
    local_87 = _e898;
    uint _e904 = local_87[1];
    local_87[1] = (_e904 + uint((base + 20u)));
    uint _e908 = local_87[0];
    local_88 = uint(_e908);
    uint _e912 = local_87[1];
    output_1.Store(uint(_e912)*4, asuint(_e897));
    uint _e918 = shapes[int(0)].z;
    uint _e919[2] = output;
    local_89 = _e919;
    uint _e925 = local_89[1];
    local_89[1] = (_e925 + uint((base + 21u)));
    uint _e929 = local_89[0];
    local_90 = uint(_e929);
    uint _e933 = local_89[1];
    output_1.Store(uint(_e933)*4, asuint(_e918));
    uint _e939 = shapes[int(1)].x;
    uint _e940[2] = output;
    local_91 = _e940;
    uint _e946 = local_91[1];
    local_91[1] = (_e946 + uint((base + 22u)));
    uint _e950 = local_91[0];
    local_92 = uint(_e950);
    uint _e954 = local_91[1];
    output_1.Store(uint(_e954)*4, asuint(_e939));
    uint _e960 = shapes[int(1)].y;
    uint _e961[2] = output;
    local_93 = _e961;
    uint _e967 = local_93[1];
    local_93[1] = (_e967 + uint((base + 23u)));
    uint _e971 = local_93[0];
    local_94 = uint(_e971);
    uint _e975 = local_93[1];
    output_1.Store(uint(_e975)*4, asuint(_e960));
    uint _e981 = shapes[int(1)].z;
    uint _e982[2] = output;
    local_95 = _e982;
    uint _e988 = local_95[1];
    local_95[1] = (_e988 + uint((base + 24u)));
    uint _e992 = local_95[0];
    local_96 = uint(_e992);
    uint _e996 = local_95[1];
    output_1.Store(uint(_e996)*4, asuint(_e981));
    int _e1003 = inferred[int(0)][int(0)];
    uint _e1005[2] = output;
    local_97 = _e1005;
    uint _e1011 = local_97[1];
    local_97[1] = (_e1011 + uint((base + 25u)));
    uint _e1015 = local_97[0];
    local_98 = uint(_e1015);
    uint _e1019 = local_97[1];
    output_1.Store(uint(_e1019)*4, asuint(uint(_e1003)));
    int _e1026 = inferred[int(0)][int(1)];
    uint _e1028[2] = output;
    local_99 = _e1028;
    uint _e1034 = local_99[1];
    local_99[1] = (_e1034 + uint((base + 26u)));
    uint _e1038 = local_99[0];
    local_100 = uint(_e1038);
    uint _e1042 = local_99[1];
    output_1.Store(uint(_e1042)*4, asuint(uint(_e1026)));
    int _e1049 = inferred[int(0)][int(2)];
    uint _e1051[2] = output;
    local_101 = _e1051;
    uint _e1057 = local_101[1];
    local_101[1] = (_e1057 + uint((base + 27u)));
    uint _e1061 = local_101[0];
    local_102 = uint(_e1061);
    uint _e1065 = local_101[1];
    output_1.Store(uint(_e1065)*4, asuint(uint(_e1049)));
    int _e1072 = inferred[int(1)][int(0)];
    uint _e1074[2] = output;
    local_103 = _e1074;
    uint _e1080 = local_103[1];
    local_103[1] = (_e1080 + uint((base + 28u)));
    uint _e1084 = local_103[0];
    local_104 = uint(_e1084);
    uint _e1088 = local_103[1];
    output_1.Store(uint(_e1088)*4, asuint(uint(_e1072)));
    int _e1095 = inferred[int(1)][int(1)];
    uint _e1097[2] = output;
    local_105 = _e1097;
    uint _e1103 = local_105[1];
    local_105[1] = (_e1103 + uint((base + 29u)));
    uint _e1107 = local_105[0];
    local_106 = uint(_e1107);
    uint _e1111 = local_105[1];
    output_1.Store(uint(_e1111)*4, asuint(uint(_e1095)));
    int _e1118 = inferred[int(1)][int(2)];
    uint _e1120[2] = output;
    local_107 = _e1120;
    uint _e1126 = local_107[1];
    local_107[1] = (_e1126 + uint((base + 30u)));
    uint _e1130 = local_107[0];
    local_108 = uint(_e1130);
    uint _e1134 = local_107[1];
    output_1.Store(uint(_e1134)*4, asuint(uint(_e1118)));
    uint _e1138[2] = output;
    local_109 = _e1138;
    uint _e1144 = local_109[1];
    local_109[1] = (_e1144 + uint((base + 31u)));
    uint _e1148 = local_109[0];
    local_110 = uint(_e1148);
    uint _e1152 = local_109[1];
    output_1.Store(uint(_e1152)*4, asuint(uint(marker)));
}
