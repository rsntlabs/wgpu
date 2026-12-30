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
void sizeof_pointer_conditions(uint3 threadIdx : SV_GroupThreadID)
{
    uint input[2] = (uint[2])0;
    uint output[2] = (uint[2])0;
    int counter = (int)0;
    int values[3] = (int[3])0;
    int matrix_[2][3] = (int[2][3])0;
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint Pointer = (uint)0;
    uint StoragePointer = (uint)0;
    uint DereferencedCondition = (uint)0;
    uint NullLiteral = (uint)0;
    uint NullObject = (uint)0;
    uint Array = (uint)0;
    uint Matrix = (uint)0;
    uint Member = (uint)0;
    uint Nested = (uint)0;
    uint Row = (uint)0;
    uint Element = (uint)0;
    uint NoRead = (uint)0;
    uint Negated = (uint)0;
    uint ArrayGroup = (uint)0;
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
    uint local_30[2] = (uint[2])0;
    uint local_31 = (uint)0;
    uint local_32[2] = (uint[2])0;
    uint local_33 = (uint)0;
    uint local_34[2] = (uint[2])0;
    uint local_35 = (uint)0;

    input = ZeroValuearray2_uint_();
    input[0] = 2u;
    input[1] = 0u;
    output = ZeroValuearray2_uint_();
    output[0] = 3u;
    output[1] = 0u;
    uint lane = threadIdx.x;
    uint base = (4u + (lane * 16u));
    uint _e19[2] = input;
    local_2 = _e19;
    uint _e22 = local_2[1];
    local_2[1] = (_e22 + lane);
    uint _e26 = local_2[0];
    local_3 = uint(_e26);
    uint _e30 = local_2[1];
    int seed = asint(input_1.Load(uint(_e30)*4));
    counter = int(7);
    values = ZeroValuearray3_int_();
    local = 0u;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    bool loop_init = true;
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        if (!loop_init) {
            uint _e56 = local;
            local = (_e56 + 1u);
        }
        loop_init = false;
        uint _e41 = local;
        if ((_e41 >= 2u)) {
            break;
        }
        local_1 = 0u;
        uint2 loop_bound_1 = uint2(4294967295u, 4294967295u);
        bool loop_init_1 = true;
        while(true) {
            if (all(loop_bound_1 == uint2(0u, 0u))) { break; }
            loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
            if (!loop_init_1) {
                uint _e53 = local_1;
                local_1 = (_e53 + 1u);
            }
            loop_init_1 = false;
            uint _e48 = local_1;
            if ((_e48 >= 3u)) {
                break;
            }
            matrix_[min(uint(_e41), 1u)][min(uint(_e48), 2u)] = ZeroValueint();
        }
    }
    Pointer = 4u;
    StoragePointer = 4u;
    DereferencedCondition = 4u;
    NullLiteral = 1u;
    NullObject = 4u;
    Array = 4u;
    Matrix = 1u;
    Member = 4u;
    Nested = 4u;
    Row = 12u;
    Element = 4u;
    NoRead = 4u;
    Negated = 1u;
    ArrayGroup = 4u;
    uint _e87 = Pointer;
    uint _e89[2] = output;
    local_4 = _e89;
    uint _e92 = local_4[1];
    local_4[1] = (_e92 + base);
    uint _e96 = local_4[0];
    local_5 = uint(_e96);
    uint _e100 = local_4[1];
    output_1.Store(uint(_e100)*4, asuint(_e87));
    uint _e104 = StoragePointer;
    uint _e105[2] = output;
    local_6 = _e105;
    uint _e111 = local_6[1];
    local_6[1] = (_e111 + uint((base + 1u)));
    uint _e115 = local_6[0];
    local_7 = uint(_e115);
    uint _e119 = local_6[1];
    output_1.Store(uint(_e119)*4, asuint(_e104));
    uint _e122 = DereferencedCondition;
    uint _e123[2] = output;
    local_8 = _e123;
    uint _e129 = local_8[1];
    local_8[1] = (_e129 + uint((base + 2u)));
    uint _e133 = local_8[0];
    local_9 = uint(_e133);
    uint _e137 = local_8[1];
    output_1.Store(uint(_e137)*4, asuint(_e122));
    uint _e140 = NullLiteral;
    uint _e141[2] = output;
    local_10 = _e141;
    uint _e147 = local_10[1];
    local_10[1] = (_e147 + uint((base + 3u)));
    uint _e151 = local_10[0];
    local_11 = uint(_e151);
    uint _e155 = local_10[1];
    output_1.Store(uint(_e155)*4, asuint(_e140));
    uint _e158 = NullObject;
    uint _e159[2] = output;
    local_12 = _e159;
    uint _e165 = local_12[1];
    local_12[1] = (_e165 + uint((base + 4u)));
    uint _e169 = local_12[0];
    local_13 = uint(_e169);
    uint _e173 = local_12[1];
    output_1.Store(uint(_e173)*4, asuint(_e158));
    uint _e176 = Array;
    uint _e177[2] = output;
    local_14 = _e177;
    uint _e183 = local_14[1];
    local_14[1] = (_e183 + uint((base + 5u)));
    uint _e187 = local_14[0];
    local_15 = uint(_e187);
    uint _e191 = local_14[1];
    output_1.Store(uint(_e191)*4, asuint(_e176));
    uint _e194 = Matrix;
    uint _e195[2] = output;
    local_16 = _e195;
    uint _e201 = local_16[1];
    local_16[1] = (_e201 + uint((base + 6u)));
    uint _e205 = local_16[0];
    local_17 = uint(_e205);
    uint _e209 = local_16[1];
    output_1.Store(uint(_e209)*4, asuint(_e194));
    uint _e212 = Member;
    uint _e213[2] = output;
    local_18 = _e213;
    uint _e219 = local_18[1];
    local_18[1] = (_e219 + uint((base + 7u)));
    uint _e223 = local_18[0];
    local_19 = uint(_e223);
    uint _e227 = local_18[1];
    output_1.Store(uint(_e227)*4, asuint(_e212));
    uint _e230 = Nested;
    uint _e231[2] = output;
    local_20 = _e231;
    uint _e237 = local_20[1];
    local_20[1] = (_e237 + uint((base + 8u)));
    uint _e241 = local_20[0];
    local_21 = uint(_e241);
    uint _e245 = local_20[1];
    output_1.Store(uint(_e245)*4, asuint(_e230));
    uint _e248 = Row;
    uint _e249[2] = output;
    local_22 = _e249;
    uint _e255 = local_22[1];
    local_22[1] = (_e255 + uint((base + 9u)));
    uint _e259 = local_22[0];
    local_23 = uint(_e259);
    uint _e263 = local_22[1];
    output_1.Store(uint(_e263)*4, asuint(_e248));
    uint _e266 = Element;
    uint _e267[2] = output;
    local_24 = _e267;
    uint _e273 = local_24[1];
    local_24[1] = (_e273 + uint((base + 10u)));
    uint _e277 = local_24[0];
    local_25 = uint(_e277);
    uint _e281 = local_24[1];
    output_1.Store(uint(_e281)*4, asuint(_e266));
    uint _e284 = NoRead;
    uint _e285[2] = output;
    local_26 = _e285;
    uint _e291 = local_26[1];
    local_26[1] = (_e291 + uint((base + 11u)));
    uint _e295 = local_26[0];
    local_27 = uint(_e295);
    uint _e299 = local_26[1];
    output_1.Store(uint(_e299)*4, asuint(_e284));
    uint _e302 = Negated;
    uint _e303[2] = output;
    local_28 = _e303;
    uint _e309 = local_28[1];
    local_28[1] = (_e309 + uint((base + 12u)));
    uint _e313 = local_28[0];
    local_29 = uint(_e313);
    uint _e317 = local_28[1];
    output_1.Store(uint(_e317)*4, asuint(_e302));
    uint _e320 = ArrayGroup;
    uint _e321[2] = output;
    local_30 = _e321;
    uint _e327 = local_30[1];
    local_30[1] = (_e327 + uint((base + 13u)));
    uint _e331 = local_30[0];
    local_31 = uint(_e331);
    uint _e335 = local_30[1];
    output_1.Store(uint(_e335)*4, asuint(_e320));
    int _e338 = counter;
    uint _e340[2] = output;
    local_32 = _e340;
    uint _e346 = local_32[1];
    local_32[1] = (_e346 + uint((base + 14u)));
    uint _e350 = local_32[0];
    local_33 = uint(_e350);
    uint _e354 = local_32[1];
    output_1.Store(uint(_e354)*4, asuint(uint(_e338)));
    uint _e358[2] = output;
    local_34 = _e358;
    uint _e364 = local_34[1];
    local_34[1] = (_e364 + uint((base + 15u)));
    uint _e368 = local_34[0];
    local_35 = uint(_e368);
    uint _e372 = local_34[1];
    output_1.Store(uint(_e372)*4, asuint(uint(seed)));
}
