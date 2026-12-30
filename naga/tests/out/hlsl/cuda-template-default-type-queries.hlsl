struct QueryRecord_cuda_record_0_ {
    int value;
    int pair[2];
};

static const int Item_2 = int(7);

RWByteAddressBuffer output_1 : register(u0);
ByteAddressBuffer input_1 : register(t1);

int scalar_query_int(int unused_6, int value_7, int bytes_9)
{
    return bytes_9;
}

int own_query_3_(int value_8)
{
    return asint(asuint(value_8) + asuint(int(3)));
}

int vector_query_int(int unused_7, float2 item_2, int bytes_10, int element_5)
{
    float2 item_3 = (float2)0;

    item_3 = item_2;
    return asint(asuint(asint(asuint(bytes_10) * asuint(int(10)))) + asuint(element_5));
}

int null_query_int(int unused_8, int bytes_11)
{
    return bytes_11;
}

int frozen_query_int(int renamed, float2 other, int width)
{
    float2 other_1 = (float2)0;

    other_1 = other;
    return width;
}

int shadow_query_int(int unused_9, float2 Item, int bytes_12)
{
    float2 Item_1 = (float2)0;

    Item_1 = Item;
    return bytes_12;
}

int alias_query_int(int unused_10, int Alias, int bytes_13)
{
    return bytes_13;
}

typedef uint ret_ZeroValuearray2_uint_[2];
ret_ZeroValuearray2_uint_ ZeroValuearray2_uint_() {
    return (uint[2])0;
}

int ZeroValueint() {
    return (int)0;
}

[numthreads(4, 1, 1)]
void template_default_type_queries(uint3 threadIdx : SV_GroupThreadID)
{
    uint output[2] = (uint[2])0;
    uint input[2] = (uint[2])0;
    int value = (int)0;
    int original = (int)0;
    QueryRecord_cuda_record_0_ item = (QueryRecord_cuda_record_0_)0;
    float2 pair = (float2)0;
    int row[3] = (int[3])0;
    int grid[2][3] = (int[2][3])0;
    int index = (int)0;
    uint local = (uint)0;
    int unused = (int)0;
    int bytes = (int)0;
    int unused_1 = (int)0;
    uint value_1[2] = (uint[2])0;
    int bytes_1 = (int)0;
    int element = (int)0;
    int unused_2 = (int)0;
    uint value_2[2] = (uint[2])0;
    int bytes_2 = (int)0;
    int element_1 = (int)0;
    int unused_3 = (int)0;
    int bytes_3 = (int)0;
    int pair_1 = (int)0;
    int element_2 = (int)0;
    int unused_4 = (int)0;
    uint item_1[2] = (uint[2])0;
    int bytes_4 = (int)0;
    int unused_5 = (int)0;
    uint value_3[2] = (uint[2])0;
    int bytes_5 = (int)0;
    int element_3 = (int)0;
    uint value_4[2] = (uint[2])0;
    int bytes_6 = (int)0;
    int element_4 = (int)0;
    uint value_5[2] = (uint[2])0;
    int bytes_7 = (int)0;
    int row_1 = (int)0;
    uint value_6[2] = (uint[2])0;
    int bytes_8 = (int)0;
    int row_2 = (int)0;
    uint local_1[2] = (uint[2])0;
    uint local_2 = (uint)0;
    uint local_3[2] = (uint[2])0;
    uint local_4 = (uint)0;
    uint local_5[2] = (uint[2])0;
    uint local_6 = (uint)0;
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
    uint local_17[2] = (uint[2])0;
    uint local_18 = (uint)0;
    uint local_19[2] = (uint[2])0;
    uint local_20 = (uint)0;
    uint local_21[2] = (uint[2])0;
    uint local_22 = (uint)0;
    uint local_23[2] = (uint[2])0;
    uint local_24 = (uint)0;
    uint local_25[2] = (uint[2])0;
    uint local_26 = (uint)0;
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

    output = ZeroValuearray2_uint_();
    output[0] = 2u;
    output[1] = 0u;
    input = ZeroValuearray2_uint_();
    input[0] = 3u;
    input[1] = 0u;
    uint lane = threadIdx.x;
    uint base = (4u + (lane * 19u));
    value = asint(asuint(int(lane)) + asuint(int(1)));
    original = int(99);
    item.value = int(1);
    item.pair[0] = int(2);
    item.pair[1] = int(3);
    pair = float2(1.0, 2.0);
    row[0] = int(1);
    row[1] = int(2);
    row[2] = int(3);
    grid[0][0] = int(4);
    grid[0][1] = int(5);
    grid[0][2] = int(6);
    grid[1][0] = int(7);
    grid[1][1] = int(8);
    grid[1][2] = int(9);
    int _e58 = value;
    value = asint(asuint(_e58) + asuint(int(1)));
    const int _e63 = scalar_query_int(int(1), _e58, int(4));
    uint _e66[2] = output;
    local_1 = _e66;
    uint _e69 = local_1[1];
    local_1[1] = (_e69 + base);
    uint _e73 = local_1[0];
    local_2 = uint(_e73);
    uint _e77 = local_1[1];
    output_1.Store(uint(_e77)*4, asuint(uint(_e63)));
    int _e81 = value;
    value = asint(asuint(_e81) + asuint(int(1)));
    const int _e86 = scalar_query_int(int(1), _e81, int(9));
    uint _e88[2] = output;
    local_3 = _e88;
    uint _e94 = local_3[1];
    local_3[1] = (_e94 + uint((base + 1u)));
    uint _e98 = local_3[0];
    local_4 = uint(_e98);
    uint _e102 = local_3[1];
    output_1.Store(uint(_e102)*4, asuint(uint(_e86)));
    int _e105 = value;
    uint _e107[2] = output;
    local_5 = _e107;
    uint _e113 = local_5[1];
    local_5[1] = (_e113 + uint((base + 2u)));
    uint _e117 = local_5[0];
    local_6 = uint(_e117);
    uint _e121 = local_5[1];
    output_1.Store(uint(_e121)*4, asuint(uint(_e105)));
    const int _e125 = own_query_3_(int(4));
    uint _e127[2] = output;
    local_7 = _e127;
    uint _e133 = local_7[1];
    local_7[1] = (_e133 + uint((base + 3u)));
    uint _e137 = local_7[0];
    local_8 = uint(_e137);
    uint _e141 = local_7[1];
    output_1.Store(uint(_e141)*4, asuint(uint(_e125)));
    unused = ZeroValueint();
    bytes = ZeroValueint();
    unused = int(1);
    bytes = int(4);
    int _e152 = bytes;
    uint _e154[2] = output;
    local_9 = _e154;
    uint _e160 = local_9[1];
    local_9[1] = (_e160 + uint((base + 4u)));
    uint _e164 = local_9[0];
    local_10 = uint(_e164);
    uint _e168 = local_9[1];
    output_1.Store(uint(_e168)*4, asuint(uint(_e152)));
    uint _e172[2] = input;
    unused_1 = ZeroValueint();
    bytes_1 = ZeroValueint();
    element = ZeroValueint();
    unused_1 = int(1);
    value_1 = _e172;
    bytes_1 = int(8);
    element = int(4);
    int _e186 = bytes_1;
    int _e189 = element;
    uint _e192[2] = output;
    local_11 = _e192;
    uint _e198 = local_11[1];
    local_11[1] = (_e198 + uint((base + 5u)));
    uint _e202 = local_11[0];
    local_12 = uint(_e202);
    uint _e206 = local_11[1];
    output_1.Store(uint(_e206)*4, asuint(uint(asint(asuint(asint(asuint(_e186) * asuint(int(100)))) + asuint(_e189)))));
    uint _e209[2] = input;
    unused_2 = ZeroValueint();
    bytes_2 = ZeroValueint();
    element_1 = ZeroValueint();
    unused_2 = int(1);
    value_2 = _e209;
    bytes_2 = int(8);
    element_1 = int(4);
    int _e223 = bytes_2;
    int _e226 = element_1;
    uint _e229[2] = output;
    local_13 = _e229;
    uint _e235 = local_13[1];
    local_13[1] = (_e235 + uint((base + 6u)));
    uint _e239 = local_13[0];
    local_14 = uint(_e239);
    uint _e243 = local_13[1];
    output_1.Store(uint(_e243)*4, asuint(uint(asint(asuint(asint(asuint(_e223) * asuint(int(100)))) + asuint(_e226)))));
    unused_3 = ZeroValueint();
    bytes_3 = ZeroValueint();
    pair_1 = ZeroValueint();
    element_2 = ZeroValueint();
    unused_3 = int(1);
    bytes_3 = int(12);
    pair_1 = int(8);
    element_2 = int(4);
    int _e262 = bytes_3;
    int _e265 = pair_1;
    int _e269 = element_2;
    uint _e272[2] = output;
    local_15 = _e272;
    uint _e278 = local_15[1];
    local_15[1] = (_e278 + uint((base + 7u)));
    uint _e282 = local_15[0];
    local_16 = uint(_e282);
    uint _e286 = local_15[1];
    output_1.Store(uint(_e286)*4, asuint(uint(asint(asuint(asint(asuint(asint(asuint(_e262) * asuint(int(100)))) + asuint(asint(asuint(_e265) * asuint(int(10)))))) + asuint(_e269)))));
    float2 _e289 = pair;
    const int _e293 = vector_query_int(int(1), _e289, int(8), int(4));
    uint _e295[2] = output;
    local_17 = _e295;
    uint _e301 = local_17[1];
    local_17[1] = (_e301 + uint((base + 8u)));
    uint _e305 = local_17[0];
    local_18 = uint(_e305);
    uint _e309 = local_17[1];
    output_1.Store(uint(_e309)*4, asuint(uint(_e293)));
    unused_4 = ZeroValueint();
    bytes_4 = ZeroValueint();
    unused_4 = int(1);
    item_1 = ZeroValuearray2_uint_();
    item_1[0] = 4u;
    item_1[1] = 0u;
    bytes_4 = int(8);
    int _e326 = bytes_4;
    uint _e328[2] = output;
    local_19 = _e328;
    uint _e334 = local_19[1];
    local_19[1] = (_e334 + uint((base + 9u)));
    uint _e338 = local_19[0];
    local_20 = uint(_e338);
    uint _e342 = local_19[1];
    output_1.Store(uint(_e342)*4, asuint(uint(_e326)));
    const int _e347 = null_query_int(int(1), int(8));
    uint _e349[2] = output;
    local_21 = _e349;
    uint _e355 = local_21[1];
    local_21[1] = (_e355 + uint((base + 10u)));
    uint _e359 = local_21[0];
    local_22 = uint(_e359);
    uint _e363 = local_21[1];
    output_1.Store(uint(_e363)*4, asuint(uint(_e347)));
    float2 _e366 = pair;
    const int _e369 = frozen_query_int(int(1), _e366, int(8));
    uint _e371[2] = output;
    local_23 = _e371;
    uint _e377 = local_23[1];
    local_23[1] = (_e377 + uint((base + 11u)));
    uint _e381 = local_23[0];
    local_24 = uint(_e381);
    uint _e385 = local_23[1];
    output_1.Store(uint(_e385)*4, asuint(uint(_e369)));
    float2 _e388 = pair;
    const int _e391 = shadow_query_int(int(1), _e388, int(8));
    uint _e393[2] = output;
    local_25 = _e393;
    uint _e399 = local_25[1];
    local_25[1] = (_e399 + uint((base + 12u)));
    uint _e403 = local_25[0];
    local_26 = uint(_e403);
    uint _e407 = local_25[1];
    output_1.Store(uint(_e407)*4, asuint(uint(_e391)));
    const int _e413 = alias_query_int(int(1), int(9), int(4));
    uint _e415[2] = output;
    local_27 = _e415;
    uint _e421 = local_27[1];
    local_27[1] = (_e421 + uint((base + 13u)));
    uint _e425 = local_27[0];
    local_28 = uint(_e425);
    uint _e429 = local_27[1];
    output_1.Store(uint(_e429)*4, asuint(uint(_e413)));
    index = int(0);
    uint _e434[2] = input;
    int _e435 = index;
    index = asint(asuint(_e435) + asuint(int(1)));
    unused_5 = ZeroValueint();
    bytes_5 = ZeroValueint();
    element_3 = ZeroValueint();
    unused_5 = int(1);
    value_3 = _e434;
    uint _e449 = value_3[1];
    value_3[1] = (_e449 + uint(_e435));
    bytes_5 = int(8);
    element_3 = int(4);
    int _e456 = bytes_5;
    int _e459 = element_3;
    uint _e462[2] = output;
    local_29 = _e462;
    uint _e468 = local_29[1];
    local_29[1] = (_e468 + uint((base + 14u)));
    uint _e472 = local_29[0];
    local_30 = uint(_e472);
    uint _e476 = local_29[1];
    output_1.Store(uint(_e476)*4, asuint(uint(asint(asuint(asint(asuint(_e456) * asuint(int(100)))) + asuint(_e459)))));
    uint _e479[2] = input;
    local = uint(int(0));
    int _e483 = index;
    local_31 = _e479;
    uint _e485 = local;
    uint _e487 = local_31[1];
    local_31[1] = (_e487 + _e485);
    uint _e491 = local_31[0];
    local_32 = uint(_e491);
    uint _e495 = local_31[1];
    int _e499 = asint(input_1.Load(uint(_e495)*4));
    uint _e502[2] = output;
    local_33 = _e502;
    uint _e508 = local_33[1];
    local_33[1] = (_e508 + uint((base + 15u)));
    uint _e512 = local_33[0];
    local_34 = uint(_e512);
    uint _e516 = local_33[1];
    output_1.Store(uint(_e516)*4, asuint(uint(asint(asuint(_e483) + asuint(_e499)))));
    bytes_6 = ZeroValueint();
    element_4 = ZeroValueint();
    value_4 = ZeroValuearray2_uint_();
    value_4[0] = 5u;
    value_4[1] = 0u;
    bytes_6 = int(8);
    element_4 = int(4);
    int _e533 = bytes_6;
    int _e534 = element_4;
    uint _e539[2] = output;
    local_35 = _e539;
    uint _e545 = local_35[1];
    local_35[1] = (_e545 + uint((base + 16u)));
    uint _e549 = local_35[0];
    local_36 = uint(_e549);
    uint _e553 = local_35[1];
    output_1.Store(uint(_e553)*4, asuint(uint(asint(asuint(asint(asuint(_e533) + asuint(_e534))) + asuint(int(0))))));
    bytes_7 = ZeroValueint();
    row_1 = ZeroValueint();
    value_5 = ZeroValuearray2_uint_();
    value_5[0] = 6u;
    value_5[1] = 0u;
    bytes_7 = int(8);
    row_1 = int(12);
    int _e570 = bytes_7;
    int _e571 = row_1;
    uint _e576[2] = output;
    local_37 = _e576;
    uint _e582 = local_37[1];
    local_37[1] = (_e582 + uint((base + 17u)));
    uint _e586 = local_37[0];
    local_38 = uint(_e586);
    uint _e590 = local_37[1];
    output_1.Store(uint(_e590)*4, asuint(uint(asint(asuint(asint(asuint(_e570) + asuint(_e571))) + asuint(int(0))))));
    bytes_8 = ZeroValueint();
    row_2 = ZeroValueint();
    value_6 = ZeroValuearray2_uint_();
    value_6[0] = 7u;
    value_6[1] = 0u;
    bytes_8 = int(8);
    row_2 = int(12);
    int _e607 = bytes_8;
    int _e608 = row_2;
    uint _e613[2] = output;
    local_39 = _e613;
    uint _e619 = local_39[1];
    local_39[1] = (_e619 + uint((base + 18u)));
    uint _e623 = local_39[0];
    local_40 = uint(_e623);
    uint _e627 = local_39[1];
    output_1.Store(uint(_e627)*4, asuint(uint(asint(asuint(asint(asuint(_e607) + asuint(_e608))) + asuint(int(0))))));
}
