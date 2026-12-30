struct Record_cuda_record_0_ {
    int x;
    int y;
};

struct int1_ {
    int x;
};

struct float3_ {
    float x;
    float y;
    float z;
};

ByteAddressBuffer input_1 : register(t0);
RWByteAddressBuffer output_1 : register(u1);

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

typedef int1_ ret_ZeroValuearray2_int1__[2];
ret_ZeroValuearray2_int1__ ZeroValuearray2_int1__() {
    return (int1_[2])0;
}

typedef float3_ ret_ZeroValuearray2_float3__[2];
ret_ZeroValuearray2_float3__ ZeroValuearray2_float3__() {
    return (float3_[2])0;
}

typedef Record_cuda_record_0_ ret_ZeroValuearray2_Record_cuda_record_0__[2];
ret_ZeroValuearray2_Record_cuda_record_0__ ZeroValuearray2_Record_cuda_record_0__() {
    return (Record_cuda_record_0_[2])0;
}

uint naga_f2u32(float value) {
    return uint(clamp(value, 0.0, 4294967000.0));
}

[numthreads(4, 1, 1)]
void decltype_pointer_arrays(uint3 threadIdx : SV_GroupThreadID)
{
    uint input[2] = (uint[2])0;
    uint output[2] = (uint[2])0;
    int local = (int)0;
    uint pointer[2] = (uint[2])0;
    uint copy[2] = (uint[2])0;
    uint fixed[2] = (uint[2])0;
    uint fixed_copy[2] = (uint[2])0;
    uint readonly[2] = (uint[2])0;
    uint local_1 = (uint)0;
    int cursor = (int)0;
    int values[2] = (int[2])0;
    uint selected[2] = (uint[2])0;
    uint alias[2] = (uint[2])0;
    int row[3] = (int[3])0;
    int fresh_row[3] = (int[3])0;
    uint RowBytes = (uint)0;
    int grid[2][3] = (int[2][3])0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    int fresh_grid[2][3] = (int[2][3])0;
    uint local_4 = (uint)0;
    uint local_5 = (uint)0;
    uint GridBytes = (uint)0;
    int1_ ones[2] = (int1_[2])0;
    int1_ fresh_ones[2] = (int1_[2])0;
    int1_ local_6 = (int1_)0;
    uint OneBytes = (uint)0;
    float3_ triples[2] = (float3_[2])0;
    float3_ fresh_triples[2] = (float3_[2])0;
    float3_ local_7 = (float3_)0;
    uint TripleBytes = (uint)0;
    Record_cuda_record_0_ records[2] = (Record_cuda_record_0_[2])0;
    Record_cuda_record_0_ fresh_records[2] = (Record_cuda_record_0_[2])0;
    Record_cuda_record_0_ local_8 = (Record_cuda_record_0_)0;
    uint RecordBytes = (uint)0;
    int constants[2] = (int[2])0;
    int fresh_constants[2] = (int[2])0;
    uint grid_1[2] = (uint[2])0;
    uint copy_1[2] = (uint[2])0;
    uint Shape = (uint)0;
    uint local_9[2] = (uint[2])0;
    uint local_10 = (uint)0;
    uint local_11[2] = (uint[2])0;
    uint local_12 = (uint)0;
    uint local_13 = (uint)0;
    uint local_14[2] = (uint[2])0;
    uint local_15 = (uint)0;
    uint local_16 = (uint)0;
    uint local_17[2] = (uint[2])0;
    uint local_18 = (uint)0;
    uint local_19[2] = (uint[2])0;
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

    input = ZeroValuearray2_uint_();
    input[0] = 2u;
    input[1] = 0u;
    output = ZeroValuearray2_uint_();
    output[0] = 3u;
    output[1] = 0u;
    uint lane = threadIdx.x;
    uint base = (4u + (lane * 16u));
    uint _e19[2] = input;
    local_9 = _e19;
    uint _e22 = local_9[1];
    local_9[1] = (_e22 + lane);
    uint _e26 = local_9[0];
    local_10 = uint(_e26);
    uint _e30 = local_9[1];
    int _e34 = asint(input_1.Load(uint(_e30)*4));
    local = _e34;
    pointer = ZeroValuearray2_uint_();
    pointer[0] = 4u;
    pointer[1] = 0u;
    uint _e43[2] = pointer;
    copy = _e43;
    uint _e46[2] = copy;
    local_11 = _e46;
    uint _e49 = local_11[0];
    local_12 = uint(_e49);
    uint _e53 = local_11[1];
    local_13 = uint(_e53);
    int _e56 = local;
    local = asint(asuint(_e56) + asuint(int(2)));
    fixed = ZeroValuearray2_uint_();
    fixed[0] = 4u;
    fixed[1] = 0u;
    fixed_copy = ZeroValuearray2_uint_();
    fixed_copy[0] = 4u;
    fixed_copy[1] = 0u;
    uint _e72[2] = fixed_copy;
    local_14 = _e72;
    uint _e75 = local_14[0];
    local_15 = uint(_e75);
    uint _e79 = local_14[1];
    local_16 = uint(_e79);
    int _e82 = local;
    local = asint(asuint(_e82) + asuint(int(3)));
    int _e85 = local;
    uint _e88[2] = output;
    local_17 = _e88;
    uint _e91 = local_17[1];
    local_17[1] = (_e91 + base);
    uint _e95 = local_17[0];
    local_18 = uint(_e95);
    uint _e99 = local_17[1];
    output_1.Store(uint(_e99)*4, asuint(uint(_e85)));
    uint _e103[2] = input;
    readonly = _e103;
    uint _e106 = readonly[1];
    readonly[1] = (_e106 + lane);
    uint _e109[2] = input;
    local_1 = uint(1u);
    uint _e115 = local_19[1];
    local_19[1] = (_e115 + lane);
    uint _e118 = local_1;
    uint _e120 = local_19[1];
    local_19[1] = (_e120 + _e118);
    readonly = _e109;
    uint _e124[2] = readonly;
    local_20 = _e124;
    uint _e127 = local_20[0];
    local_21 = uint(_e127);
    uint _e131 = local_20[1];
    int _e134 = asint(input_1.Load(uint(_e131)*4));
    uint _e136[2] = output;
    local_22 = _e136;
    uint _e142 = local_22[1];
    local_22[1] = (_e142 + uint((base + 1u)));
    uint _e146 = local_22[0];
    local_23 = uint(_e146);
    uint _e150 = local_22[1];
    output_1.Store(uint(_e150)*4, asuint(uint(_e134)));
    cursor = int(0);
    uint _e157[2] = input;
    local_24 = _e157;
    uint _e160 = local_24[1];
    local_24[1] = (_e160 + lane);
    uint _e164 = local_24[0];
    local_25 = uint(_e164);
    uint _e168 = local_24[1];
    int _e171 = asint(input_1.Load(uint(_e168)*4));
    values[0] = _e171;
    values[1] = int(10);
    int _e174 = cursor;
    cursor = asint(asuint(_e174) + asuint(int(1)));
    selected = ZeroValuearray2_uint_();
    selected[0] = 5u;
    selected[1] = 0u;
    uint _e185 = selected[1];
    selected[1] = (_e185 + uint(_e174));
    uint _e189[2] = selected;
    alias = _e189;
    uint _e192[2] = alias;
    local_26 = _e192;
    uint _e195 = local_26[0];
    local_27 = uint(_e195);
    uint _e199 = local_26[1];
    uint _e200 = uint(_e199);
    int _e202 = values[min(uint(_e200), 1u)];
    values[min(uint(_e200), 1u)] = asint(asuint(_e202) + asuint(int(7)));
    int _e206 = cursor;
    uint _e208[2] = output;
    local_28 = _e208;
    uint _e214 = local_28[1];
    local_28[1] = (_e214 + uint((base + 2u)));
    uint _e218 = local_28[0];
    local_29 = uint(_e218);
    uint _e222 = local_28[1];
    output_1.Store(uint(_e222)*4, asuint(uint(_e206)));
    int _e227 = values[int(0)];
    uint _e229[2] = output;
    local_30 = _e229;
    uint _e235 = local_30[1];
    local_30[1] = (_e235 + uint((base + 3u)));
    uint _e239 = local_30[0];
    local_31 = uint(_e239);
    uint _e243 = local_30[1];
    output_1.Store(uint(_e243)*4, asuint(uint(_e227)));
    row[0] = int(1);
    row[1] = int(2);
    row[2] = int(3);
    fresh_row[0] = int(4);
    fresh_row[1] = int(5);
    fresh_row[2] = int(6);
    int _e262 = fresh_row[int(1)];
    uint _e264[2] = output;
    local_32 = _e264;
    uint _e270 = local_32[1];
    local_32[1] = (_e270 + uint((base + 4u)));
    uint _e274 = local_32[0];
    local_33 = uint(_e274);
    uint _e278 = local_32[1];
    output_1.Store(uint(_e278)*4, asuint(uint(_e262)));
    RowBytes = 12u;
    uint _e283 = RowBytes;
    uint _e284[2] = output;
    local_34 = _e284;
    uint _e290 = local_34[1];
    local_34[1] = (_e290 + uint((base + 5u)));
    uint _e294 = local_34[0];
    local_35 = uint(_e294);
    uint _e298 = local_34[1];
    output_1.Store(uint(_e298)*4, asuint(_e283));
    local_2 = 0u;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    bool loop_init = true;
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        if (!loop_init) {
            uint _e318 = local_2;
            local_2 = (_e318 + 1u);
        }
        loop_init = false;
        uint _e303 = local_2;
        if ((_e303 >= 2u)) {
            break;
        }
        local_3 = 0u;
        uint2 loop_bound_1 = uint2(4294967295u, 4294967295u);
        bool loop_init_1 = true;
        while(true) {
            if (all(loop_bound_1 == uint2(0u, 0u))) { break; }
            loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
            if (!loop_init_1) {
                uint _e315 = local_3;
                local_3 = (_e315 + 1u);
            }
            loop_init_1 = false;
            uint _e310 = local_3;
            if ((_e310 >= 3u)) {
                break;
            }
            grid[min(uint(_e303), 1u)][min(uint(_e310), 2u)] = ZeroValueint();
        }
    }
    local_4 = 0u;
    uint2 loop_bound_2 = uint2(4294967295u, 4294967295u);
    bool loop_init_2 = true;
    while(true) {
        if (all(loop_bound_2 == uint2(0u, 0u))) { break; }
        loop_bound_2 -= uint2(loop_bound_2.y == 0u, 1u);
        if (!loop_init_2) {
            uint _e338 = local_4;
            local_4 = (_e338 + 1u);
        }
        loop_init_2 = false;
        uint _e323 = local_4;
        if ((_e323 >= 2u)) {
            break;
        }
        local_5 = 0u;
        uint2 loop_bound_3 = uint2(4294967295u, 4294967295u);
        bool loop_init_3 = true;
        while(true) {
            if (all(loop_bound_3 == uint2(0u, 0u))) { break; }
            loop_bound_3 -= uint2(loop_bound_3.y == 0u, 1u);
            if (!loop_init_3) {
                uint _e335 = local_5;
                local_5 = (_e335 + 1u);
            }
            loop_init_3 = false;
            uint _e330 = local_5;
            if ((_e330 >= 3u)) {
                break;
            }
            fresh_grid[min(uint(_e323), 1u)][min(uint(_e330), 2u)] = ZeroValueint();
        }
    }
    int _e341 = local;
    fresh_grid[int(1)][int(2)] = _e341;
    int _e351 = fresh_grid[int(1)][int(2)];
    uint _e353[2] = output;
    local_36 = _e353;
    uint _e359 = local_36[1];
    local_36[1] = (_e359 + uint((base + 6u)));
    uint _e363 = local_36[0];
    local_37 = uint(_e363);
    uint _e367 = local_36[1];
    output_1.Store(uint(_e367)*4, asuint(uint(_e351)));
    Shape = ZeroValueuint();
    grid_1 = ZeroValuearray2_uint_();
    grid_1[0] = 6u;
    grid_1[1] = 0u;
    uint _e379[2] = grid_1;
    copy_1 = _e379;
    Shape = 20u;
    uint _e383 = Shape;
    uint _e384[2] = output;
    local_38 = _e384;
    uint _e390 = local_38[1];
    local_38[1] = (_e390 + uint((base + 7u)));
    uint _e394 = local_38[0];
    local_39 = uint(_e394);
    uint _e398 = local_38[1];
    output_1.Store(uint(_e398)*4, asuint(_e383));
    GridBytes = 24u;
    uint _e403 = GridBytes;
    uint _e404[2] = output;
    local_40 = _e404;
    uint _e410 = local_40[1];
    local_40[1] = (_e410 + uint((base + 8u)));
    uint _e414 = local_40[0];
    local_41 = uint(_e414);
    uint _e418 = local_40[1];
    output_1.Store(uint(_e418)*4, asuint(_e403));
    ones = ZeroValuearray2_int1__();
    fresh_ones = ZeroValuearray2_int1__();
    local_6.x = int(9);
    int1_ _e428 = local_6;
    fresh_ones[int(1)] = _e428;
    int _e434 = fresh_ones[int(1)].x;
    uint _e436[2] = output;
    local_42 = _e436;
    uint _e442 = local_42[1];
    local_42[1] = (_e442 + uint((base + 9u)));
    uint _e446 = local_42[0];
    local_43 = uint(_e446);
    uint _e450 = local_42[1];
    output_1.Store(uint(_e450)*4, asuint(uint(_e434)));
    OneBytes = 8u;
    uint _e455 = OneBytes;
    uint _e456[2] = output;
    local_44 = _e456;
    uint _e462 = local_44[1];
    local_44[1] = (_e462 + uint((base + 10u)));
    uint _e466 = local_44[0];
    local_45 = uint(_e466);
    uint _e470 = local_44[1];
    output_1.Store(uint(_e470)*4, asuint(_e455));
    triples = ZeroValuearray2_float3__();
    fresh_triples = ZeroValuearray2_float3__();
    local_7.x = 1.0;
    local_7.y = 2.0;
    local_7.z = 3.0;
    float3_ _e484 = local_7;
    fresh_triples[int(1)] = _e484;
    float _e490 = fresh_triples[int(1)].z;
    uint _e492[2] = output;
    local_46 = _e492;
    uint _e498 = local_46[1];
    local_46[1] = (_e498 + uint((base + 11u)));
    uint _e502 = local_46[0];
    local_47 = uint(_e502);
    uint _e506 = local_46[1];
    output_1.Store(uint(_e506)*4, asuint(naga_f2u32(_e490)));
    TripleBytes = 24u;
    uint _e511 = TripleBytes;
    uint _e512[2] = output;
    local_48 = _e512;
    uint _e518 = local_48[1];
    local_48[1] = (_e518 + uint((base + 12u)));
    uint _e522 = local_48[0];
    local_49 = uint(_e522);
    uint _e526 = local_48[1];
    output_1.Store(uint(_e526)*4, asuint(_e511));
    records = ZeroValuearray2_Record_cuda_record_0__();
    fresh_records = ZeroValuearray2_Record_cuda_record_0__();
    local_8.x = int(4);
    local_8.y = int(5);
    Record_cuda_record_0_ _e538 = local_8;
    fresh_records[int(1)] = _e538;
    int _e547 = fresh_records[int(1)].x;
    int _e548 = fresh_records[int(1)].y;
    uint _e551[2] = output;
    local_50 = _e551;
    uint _e557 = local_50[1];
    local_50[1] = (_e557 + uint((base + 13u)));
    uint _e561 = local_50[0];
    local_51 = uint(_e561);
    uint _e565 = local_50[1];
    output_1.Store(uint(_e565)*4, asuint(uint(asint(asuint(_e547) + asuint(_e548)))));
    RecordBytes = 16u;
    uint _e570 = RecordBytes;
    uint _e571[2] = output;
    local_52 = _e571;
    uint _e577 = local_52[1];
    local_52[1] = (_e577 + uint((base + 14u)));
    uint _e581 = local_52[0];
    local_53 = uint(_e581);
    uint _e585 = local_52[1];
    output_1.Store(uint(_e585)*4, asuint(_e570));
    constants[0] = int(3);
    constants[1] = int(4);
    fresh_constants[0] = int(5);
    fresh_constants[1] = int(6);
    int _e600 = fresh_constants[int(1)];
    uint _e602[2] = output;
    local_54 = _e602;
    uint _e608 = local_54[1];
    local_54[1] = (_e608 + uint((base + 15u)));
    uint _e612 = local_54[0];
    local_55 = uint(_e612);
    uint _e616 = local_54[1];
    output_1.Store(uint(_e616)*4, asuint(uint(_e600)));
}
