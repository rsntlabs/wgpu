struct type_3 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

RWByteAddressBuffer out_ : register(u0);
ByteAddressBuffer input_a : register(t1);
ByteAddressBuffer input_b : register(t2);
cbuffer n : register(b3) { type_3 n; }
groupshared int shared_values[64];

int shifted(int value_1)
{
    return asint(asuint(value_1) + asuint(int(10)));
}

void discard_(int value_2)
{
    int value_3 = (int)0;

    value_3 = value_2;
    int _e3 = value_3;
    value_3 = asint(asuint(_e3) + asuint(int(1)));
    return;
}

int pair(int x, int y)
{
    return asint(asuint(asint(asuint(x) * asuint(int(10)))) + asuint(y));
}

int naga_neg(int val) {
    return asint(-asuint(val));
}

uint naga_mod(uint lhs, uint rhs) {
    return lhs % (rhs == 0u ? 1u : rhs);
}

int naga_f2i32(float value) {
    return int(clamp(value, -2147483600.0, 2147483500.0));
}

[numthreads(64, 1, 1)]
void conditionals(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID, uint local_invocation_index : SV_GroupIndex)
{
    [loop]
    for (uint zero_flat_index = local_invocation_index; zero_flat_index < 64u; zero_flat_index += 64u) {
        uint zero_index = zero_flat_index;
        shared_values[zero_index] = (int)0;
    }
    GroupMemoryBarrierWithGroupSync();
    uint base = (uint)0;
    bool choose_a = (bool)0;
    int local = (int)0;
    int a = (int)0;
    int b = (int)0;
    int local_1 = (int)0;
    int index_a = (int)0;
    int index_b = (int)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    int local_4 = (int)0;
    int local_5 = (int)0;
    int c = (int)0;
    int local_6 = (int)0;
    int condition = (int)0;
    uint lane = (uint)0;
    int local_value = (int)0;
    float local_7 = (float)0;
    uint local_8 = (uint)0;
    bool local_9 = (bool)0;
    int local_10 = (int)0;
    uint local_11 = (uint)0;
    int shift_value = (int)0;
    int local_12 = (int)0;
    int value = (int)0;
    int other = (int)0;
    int local_13 = (int)0;
    int count = (int)0;
    int left = (int)0;
    int right = (int)0;

    uint n_1 = n.value;
    uint i = ((blockIdx.x * 64u) + threadIdx.x);
    if ((i < n_1)) {
        base = (i * 25u);
        choose_a = (naga_mod(i, 2u) == 0u);
        bool _e19 = choose_a;
        if (_e19) {
            int _e22 = asint(input_a.Load(i*4));
            local = _e22;
        } else {
            int _e26 = asint(input_b.Load(i*4));
            local = _e26;
        }
        int _e29 = local;
        uint _e30 = base;
        out_.Store(_e30*4, asuint(_e29));
        a = int(3);
        b = int(5);
        bool _e37 = choose_a;
        if (_e37) {
            int _e38 = a;
            a = asint(asuint(_e38) + asuint(int(1)));
            const int _e41 = shifted(_e38);
            local_1 = _e41;
        } else {
            int _e43 = b;
            b = asint(asuint(_e43) + asuint(int(1)));
            const int _e46 = shifted(_e43);
            local_1 = _e46;
        }
        int _e49 = local_1;
        uint _e50 = base;
        out_.Store(uint((_e50 + 1u))*4, asuint(_e49));
        int _e55 = a;
        int _e58 = b;
        uint _e60 = base;
        out_.Store(uint((_e60 + 2u))*4, asuint(asint(asuint(asint(asuint(_e55) * asuint(int(10)))) + asuint(_e58))));
        bool _e65 = choose_a;
        if (_e65) {
            int _e66 = a;
            a = asint(asuint(_e66) + asuint(int(1)));
            discard_(_e66);
        } else {
            int _e69 = b;
            b = asint(asuint(_e69) + asuint(int(1)));
            discard_(_e69);
        }
        int _e72 = a;
        int _e75 = b;
        uint _e77 = base;
        out_.Store(uint((_e77 + 3u))*4, asuint(asint(asuint(asint(asuint(_e72) * asuint(int(10)))) + asuint(_e75))));
        index_a = int(0);
        index_b = int(0);
        bool _e86 = choose_a;
        if (_e86) {
            int _e87 = index_a;
            index_a = asint(asuint(_e87) + asuint(int(1)));
            local_2 = uint(_e87);
        } else {
            int _e92 = index_b;
            index_b = asint(asuint(_e92) + asuint(int(1)));
            local_3 = uint(_e92);
        }
        int _e97 = index_a;
        int _e100 = index_b;
        uint _e102 = base;
        out_.Store(uint((_e102 + 4u))*4, asuint(asint(asuint(asint(asuint(_e97) * asuint(int(10)))) + asuint(_e100))));
        a = int(3);
        b = int(5);
        bool _e109 = choose_a;
        if (_e109) {
            a = int(7);
        } else {
            b = int(7);
        }
        int _e112 = a;
        int _e115 = b;
        uint _e117 = base;
        out_.Store(uint((_e117 + 5u))*4, asuint(asint(asuint(asint(asuint(_e112) * asuint(int(10)))) + asuint(_e115))));
        bool _e122 = choose_a;
        if (_e122) {
            int _e123 = a;
            a = asint(asuint(_e123) + asuint(int(2)));
        } else {
            int _e126 = b;
            b = asint(asuint(_e126) + asuint(int(2)));
        }
        int _e129 = a;
        int _e132 = b;
        uint _e134 = base;
        out_.Store(uint((_e134 + 6u))*4, asuint(asint(asuint(asint(asuint(_e129) * asuint(int(10)))) + asuint(_e132))));
        bool _e139 = choose_a;
        if (_e139) {
            int _e140 = a;
            a = asint(asuint(_e140) + asuint(int(1)));
            int _e143 = a;
            local_4 = _e143;
        } else {
            int _e145 = b;
            b = asint(asuint(_e145) + asuint(int(1)));
            int _e148 = b;
            local_4 = _e148;
        }
        int _e151 = local_4;
        uint _e152 = base;
        out_.Store(uint((_e152 + 7u))*4, asuint(_e151));
        bool _e157 = choose_a;
        if (_e157) {
            int _e158 = a;
            a = asint(asuint(_e158) + asuint(int(1)));
            local_5 = _e158;
        } else {
            int _e162 = b;
            b = asint(asuint(_e162) + asuint(int(1)));
            local_5 = _e162;
        }
        int _e167 = local_5;
        uint _e168 = base;
        out_.Store(uint((_e168 + 8u))*4, asuint(_e167));
        int _e173 = a;
        int _e176 = b;
        uint _e178 = base;
        out_.Store(uint((_e178 + 9u))*4, asuint(asint(asuint(asint(asuint(_e173) * asuint(int(100)))) + asuint(_e176))));
        bool _e183 = choose_a;
        c = int(_e183);
        b = int(7);
        int _e187 = c;
        if ((_e187 != int(0))) {
            c = int(0);
            int _e191 = c;
            c = asint(asuint(_e191) + asuint(int(1)));
            local_6 = _e191;
        } else {
            b = int(0);
            int _e196 = b;
            b = asint(asuint(_e196) + asuint(int(1)));
            local_6 = _e196;
        }
        int _e201 = local_6;
        uint _e202 = base;
        out_.Store(uint((_e202 + 10u))*4, asuint(_e201));
        int _e207 = c;
        int _e210 = b;
        uint _e212 = base;
        out_.Store(uint((_e212 + 11u))*4, asuint(asint(asuint(asint(asuint(_e207) * asuint(int(10)))) + asuint(_e210))));
        condition = int(0);
        a = int(2);
        b = int(4);
        condition = int(1);
        int _e222 = condition;
        int _e223 = condition;
        if ((_e223 != int(0))) {
            a = _e222;
        } else {
            b = _e222;
        }
        int _e226 = a;
        int _e229 = b;
        uint _e231 = base;
        out_.Store(uint((_e231 + 12u))*4, asuint(asint(asuint(asint(asuint(_e226) * asuint(int(10)))) + asuint(_e229))));
        a = int(2);
        b = int(4);
        c = int(6);
        bool _e239 = choose_a;
        if (_e239) {
            if ((naga_mod(i, 4u) == 0u)) {
                int _e244 = a;
                a = asint(asuint(_e244) + asuint(int(3)));
            } else {
                int _e247 = b;
                b = asint(asuint(_e247) + asuint(int(3)));
            }
        } else {
            int _e250 = c;
            c = asint(asuint(_e250) + asuint(int(3)));
        }
        int _e253 = a;
        int _e256 = b;
        int _e260 = c;
        uint _e262 = base;
        out_.Store(uint((_e262 + 13u))*4, asuint(asint(asuint(asint(asuint(asint(asuint(_e253) * asuint(int(100)))) + asuint(asint(asuint(_e256) * asuint(int(10)))))) + asuint(_e260))));
        lane = threadIdx.x;
        uint _e269 = lane;
        shared_values[min(uint(_e269), 63u)] = int(20);
        local_value = int(10);
        bool _e275 = choose_a;
        if (_e275) {
            int _e276 = local_value;
            local_value = asint(asuint(_e276) + asuint(int(5)));
        } else {
            uint _e279 = lane;
            int _e281 = shared_values[min(uint(_e279), 63u)];
            shared_values[min(uint(_e279), 63u)] = asint(asuint(_e281) + asuint(int(5)));
        }
        int _e284 = local_value;
        uint _e287 = lane;
        int _e289 = shared_values[min(uint(_e287), 63u)];
        uint _e291 = base;
        out_.Store(uint((_e291 + 14u))*4, asuint(asint(asuint(asint(asuint(_e284) * asuint(int(100)))) + asuint(_e289))));
        bool _e296 = choose_a;
        if (_e296) {
            uint _e297 = lane;
            shared_values[min(uint(_e297), 63u)] = int(30);
        } else {
            uint _e300 = base;
            out_.Store(uint((_e300 + 15u))*4, asuint(int(30)));
        }
        uint _e306 = lane;
        int _e308 = shared_values[min(uint(_e306), 63u)];
        uint _e309 = base;
        out_.Store(uint((_e309 + 16u))*4, asuint(_e308));
        bool _e314 = choose_a;
        if (_e314) {
            local_7 = 1.5;
        } else {
            local_7 = float(int(3));
        }
        float _e321 = local_7;
        uint _e322 = base;
        out_.Store(uint((_e322 + 17u))*4, asuint(naga_f2i32(_e321)));
        bool _e328 = choose_a;
        if (_e328) {
            local_8 = uint(naga_neg(int(1)));
        } else {
            local_8 = 2u;
        }
        uint _e336 = local_8;
        uint _e337 = base;
        out_.Store(uint((_e337 + 18u))*4, asuint(int(_e336)));
        bool _e343 = choose_a;
        if (_e343) {
            local_9 = true;
        } else {
            local_9 = false;
        }
        bool _e349 = local_9;
        uint _e350 = base;
        out_.Store(uint((_e350 + 19u))*4, asuint(int(_e349)));
        bool _e356 = choose_a;
        if (_e356) {
            local_10 = int(true);
        } else {
            local_10 = int(2);
        }
        int _e363 = local_10;
        uint _e364 = base;
        out_.Store(uint((_e364 + 20u))*4, asuint(_e363));
        bool _e369 = choose_a;
        if (_e369) {
            local_11 = 4u;
        } else {
            local_11 = 8u;
        }
        uint _e375 = local_11;
        uint _e376 = base;
        out_.Store(uint((_e376 + 21u))*4, asuint(int(_e375)));
        a = int(3);
        shift_value = int(2);
        bool _e385 = choose_a;
        if (_e385) {
            int _e386 = shift_value;
            local_12 = _e386;
        } else {
            int _e388 = a;
            local_12 = _e388;
        }
        int _e391 = local_12;
        shift_value = int(1);
        int _e393 = shift_value;
        uint _e396 = base;
        out_.Store(uint((_e396 + 22u))*4, asuint((_e391 << uint(_e393))));
        value = int(3);
        other = int(7);
        bool _e405 = choose_a;
        if (_e405) {
            int _e406 = value;
            local_13 = _e406;
        } else {
            int _e408 = other;
            local_13 = _e408;
        }
        int _e411 = local_13;
        int _e412 = value;
        value = asint(asuint(_e412) + asuint(int(1)));
        const int _e415 = pair(_e411, _e412);
        uint _e416 = base;
        out_.Store(uint((_e416 + 23u))*4, asuint(_e415));
        count = int(0);
        left = int(0);
        right = int(0);
        {
            uint2 loop_bound = uint2(4294967295u, 4294967295u);
            bool loop_init = true;
            while(true) {
                if (all(loop_bound == uint2(0u, 0u))) { break; }
                loop_bound -= uint2(loop_bound.y == 0u, 1u);
                if (!loop_init) {
                    bool _e436 = choose_a;
                    if (_e436) {
                        int _e437 = left;
                        left = asint(asuint(_e437) + asuint(int(1)));
                    } else {
                        int _e440 = right;
                        right = asint(asuint(_e440) + asuint(int(1)));
                    }
                }
                loop_init = false;
                int _e427 = count;
                if ((_e427 < int(3))) {
                } else {
                    break;
                }
                int _e430 = count;
                count = asint(asuint(_e430) + asuint(int(1)));
                int _e433 = count;
                if ((_e433 == int(2))) {
                    continue;
                }
            }
        }
        int _e443 = left;
        int _e446 = right;
        int _e450 = count;
        uint _e452 = base;
        out_.Store(uint((_e452 + 24u))*4, asuint(asint(asuint(asint(asuint(asint(asuint(_e443) * asuint(int(100)))) + asuint(asint(asuint(_e446) * asuint(int(10)))))) + asuint(_e450))));
    }
}
