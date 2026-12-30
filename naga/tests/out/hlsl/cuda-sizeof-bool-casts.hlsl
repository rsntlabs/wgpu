ByteAddressBuffer input_1 : register(t0);
RWByteAddressBuffer output_1 : register(u1);

typedef uint ret_ZeroValuearray2_uint_[2];
ret_ZeroValuearray2_uint_ ZeroValuearray2_uint_() {
    return (uint[2])0;
}

typedef int ret_ZeroValuearray3_int_[3];
ret_ZeroValuearray3_int_ ZeroValuearray3_int_() {
    return (int[3])0;
}

int ZeroValueint() {
    return (int)0;
}

[numthreads(4, 1, 1)]
void sizeof_bool_casts(uint3 threadIdx : SV_GroupThreadID)
{
    uint input[2] = (uint[2])0;
    uint output[2] = (uint[2])0;
    int counter = (int)0;
    int values[3] = (int[3])0;
    int matrix_[2][3] = (int[2][3])0;
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint row[2] = (uint[2])0;
    uint Pointer = (uint)0;
    uint RowPointer = (uint)0;
    uint Array = (uint)0;
    uint Matrix = (uint)0;
    uint Literal = (uint)0;
    uint Named = (uint)0;
    uint Comma = (uint)0;
    uint Nested = (uint)0;
    uint Conditional = (uint)0;
    uint RowSize = (uint)0;
    uint local_2[2] = (uint[2])0;
    uint local_3 = (uint)0;
    uint local_4[2] = (uint[2])0;
    uint local_5 = (uint)0;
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

    input = ZeroValuearray2_uint_();
    input[0] = 2u;
    input[1] = 0u;
    output = ZeroValuearray2_uint_();
    output[0] = 3u;
    output[1] = 0u;
    uint lane = threadIdx.x;
    uint base = (4u + (lane * 12u));
    uint _e19[2] = input;
    local_2 = _e19;
    uint _e22 = local_2[1];
    local_2[1] = (_e22 + lane);
    uint _e26 = local_2[0];
    local_3 = uint(_e26);
    counter = int(7);
    values = ZeroValuearray3_int_();
    local = 0u;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    bool loop_init = true;
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        if (!loop_init) {
            uint _e51 = local;
            local = (_e51 + 1u);
        }
        loop_init = false;
        uint _e36 = local;
        if ((_e36 >= 2u)) {
            break;
        }
        local_1 = 0u;
        uint2 loop_bound_1 = uint2(4294967295u, 4294967295u);
        bool loop_init_1 = true;
        while(true) {
            if (all(loop_bound_1 == uint2(0u, 0u))) { break; }
            loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
            if (!loop_init_1) {
                uint _e48 = local_1;
                local_1 = (_e48 + 1u);
            }
            loop_init_1 = false;
            uint _e43 = local_1;
            if ((_e43 >= 3u)) {
                break;
            }
            matrix_[min(uint(_e36), 1u)][min(uint(_e43), 2u)] = ZeroValueint();
        }
    }
    row = ZeroValuearray2_uint_();
    row[0] = 1u;
    Pointer = 1u;
    RowPointer = 1u;
    Array = 1u;
    Matrix = 1u;
    Literal = 1u;
    Named = 1u;
    Comma = 1u;
    Nested = 1u;
    Conditional = 1u;
    RowSize = 12u;
    uint _e78 = Pointer;
    uint _e80[2] = output;
    local_4 = _e80;
    uint _e83 = local_4[1];
    local_4[1] = (_e83 + base);
    uint _e87 = local_4[0];
    local_5 = uint(_e87);
    uint _e91 = local_4[1];
    output_1.Store(uint(_e91)*4, asuint(_e78));
    uint _e95 = RowPointer;
    uint _e96[2] = output;
    local_6 = _e96;
    uint _e102 = local_6[1];
    local_6[1] = (_e102 + uint((base + 1u)));
    uint _e106 = local_6[0];
    local_7 = uint(_e106);
    uint _e110 = local_6[1];
    output_1.Store(uint(_e110)*4, asuint(_e95));
    uint _e113 = Array;
    uint _e114[2] = output;
    local_8 = _e114;
    uint _e120 = local_8[1];
    local_8[1] = (_e120 + uint((base + 2u)));
    uint _e124 = local_8[0];
    local_9 = uint(_e124);
    uint _e128 = local_8[1];
    output_1.Store(uint(_e128)*4, asuint(_e113));
    uint _e131 = Matrix;
    uint _e132[2] = output;
    local_10 = _e132;
    uint _e138 = local_10[1];
    local_10[1] = (_e138 + uint((base + 3u)));
    uint _e142 = local_10[0];
    local_11 = uint(_e142);
    uint _e146 = local_10[1];
    output_1.Store(uint(_e146)*4, asuint(_e131));
    uint _e149 = Literal;
    uint _e150[2] = output;
    local_12 = _e150;
    uint _e156 = local_12[1];
    local_12[1] = (_e156 + uint((base + 4u)));
    uint _e160 = local_12[0];
    local_13 = uint(_e160);
    uint _e164 = local_12[1];
    output_1.Store(uint(_e164)*4, asuint(_e149));
    uint _e167 = Named;
    uint _e168[2] = output;
    local_14 = _e168;
    uint _e174 = local_14[1];
    local_14[1] = (_e174 + uint((base + 5u)));
    uint _e178 = local_14[0];
    local_15 = uint(_e178);
    uint _e182 = local_14[1];
    output_1.Store(uint(_e182)*4, asuint(_e167));
    uint _e185 = Comma;
    uint _e186[2] = output;
    local_16 = _e186;
    uint _e192 = local_16[1];
    local_16[1] = (_e192 + uint((base + 6u)));
    uint _e196 = local_16[0];
    local_17 = uint(_e196);
    uint _e200 = local_16[1];
    output_1.Store(uint(_e200)*4, asuint(_e185));
    uint _e203 = Nested;
    uint _e204[2] = output;
    local_18 = _e204;
    uint _e210 = local_18[1];
    local_18[1] = (_e210 + uint((base + 7u)));
    uint _e214 = local_18[0];
    local_19 = uint(_e214);
    uint _e218 = local_18[1];
    output_1.Store(uint(_e218)*4, asuint(_e203));
    uint _e221 = Conditional;
    uint _e222[2] = output;
    local_20 = _e222;
    uint _e228 = local_20[1];
    local_20[1] = (_e228 + uint((base + 8u)));
    uint _e232 = local_20[0];
    local_21 = uint(_e232);
    uint _e236 = local_20[1];
    output_1.Store(uint(_e236)*4, asuint(_e221));
    uint _e239 = RowSize;
    uint _e240[2] = output;
    local_22 = _e240;
    uint _e246 = local_22[1];
    local_22[1] = (_e246 + uint((base + 9u)));
    uint _e250 = local_22[0];
    local_23 = uint(_e250);
    uint _e254 = local_22[1];
    output_1.Store(uint(_e254)*4, asuint(_e239));
    int _e257 = counter;
    uint _e259[2] = output;
    local_24 = _e259;
    uint _e265 = local_24[1];
    local_24[1] = (_e265 + uint((base + 10u)));
    uint _e269 = local_24[0];
    local_25 = uint(_e269);
    uint _e273 = local_24[1];
    output_1.Store(uint(_e273)*4, asuint(uint(_e257)));
    uint _e276[2] = input;
    local_26 = _e276;
    uint _e279 = local_26[1];
    local_26[1] = (_e279 + lane);
    uint _e283 = local_26[0];
    local_27 = uint(_e283);
    uint _e287 = local_26[1];
    int _e290 = asint(input_1.Load(uint(_e287)*4));
    uint _e292[2] = output;
    local_28 = _e292;
    uint _e298 = local_28[1];
    local_28[1] = (_e298 + uint((base + 11u)));
    uint _e302 = local_28[0];
    local_29 = uint(_e302);
    uint _e306 = local_28[1];
    output_1.Store(uint(_e306)*4, asuint(uint(_e290)));
}
