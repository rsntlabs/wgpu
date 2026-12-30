RWByteAddressBuffer out_ : register(u0);

typedef int ret_ZeroValuearray3_int_[3];
ret_ZeroValuearray3_int_ ZeroValuearray3_int_() {
    return (int[3])0;
}

int local_sum(int value)
{
    int values[3] = (int[3])0;

    values = ZeroValuearray3_int_();
    values[int(0)] = value;
    values[int(1)] = asint(asuint(value) + asuint(int(1)));
    int _e13 = values[int(0)];
    int _e14 = values[int(1)];
    values[int(2)] = asint(asuint(_e13) + asuint(_e14));
    int _e20 = values[int(2)];
    return _e20;
}

typedef int ret_ZeroValuearray2_int_[2];
ret_ZeroValuearray2_int_ ZeroValuearray2_int_() {
    return (int[2])0;
}

int reset_sum(int count)
{
    int result = (int)0;
    int i_1 = (int)0;
    int values_1[2] = (int[2])0;

    result = int(0);
    {
        i_1 = int(0);
        uint2 loop_bound = uint2(4294967295u, 4294967295u);
        bool loop_init = true;
        while(true) {
            if (all(loop_bound == uint2(0u, 0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                int _e24 = i_1;
                i_1 = asint(asuint(_e24) + asuint(int(1)));
            }
            loop_init = false;
            int _e5 = i_1;
            if ((_e5 < count)) {
            } else {
                break;
            }
            values_1 = ZeroValuearray2_int_();
            int _e9 = i_1;
            values_1[int(1)] = _e9;
            int _e16 = values_1[int(0)];
            int _e17 = values_1[int(1)];
            int _e19 = result;
            result = asint(asuint(_e19) + asuint(asint(asuint(_e16) + asuint(_e17))));
            values_1[int(0)] = int(99);
        }
    }
    int _e27 = result;
    return _e27;
}

int naga_neg(int val) {
    return asint(-asuint(val));
}

int naga_mod(int lhs, int rhs) {
    int divisor = ((lhs == int(-2147483647 - 1) & rhs == -1) | (rhs == 0)) ? 1 : rhs;
    return lhs - (lhs / divisor) * divisor;
}

typedef uint ret_ZeroValuearray2_uint_[2];
ret_ZeroValuearray2_uint_ ZeroValuearray2_uint_() {
    return (uint[2])0;
}

typedef float ret_ZeroValuearray2_float_[2];
ret_ZeroValuearray2_float_ ZeroValuearray2_float_() {
    return (float[2])0;
}

typedef bool ret_ZeroValuearray3_bool_[3];
ret_ZeroValuearray3_bool_ ZeroValuearray3_bool_() {
    return (bool[3])0;
}

typedef bool ret_ZeroValuearray2_bool_[2];
ret_ZeroValuearray2_bool_ ZeroValuearray2_bool_() {
    return (bool[2])0;
}

int naga_f2i32(float value) {
    return int(clamp(value, -2147483600.0, 2147483500.0));
}

[numthreads(1, 1, 1)]
void local_arrays()
{
    int seed = (int)0;
    int signed_values[3] = (int[3])0;
    uint words[2] = (uint[2])0;
    float samples[2] = (float[2])0;
    bool flags[3] = (bool[3])0;
    int zeros[2] = (int[2])0;
    bool zero_flags[2] = (bool[2])0;
    bool local = (bool)0;
    uint bank[2] = (uint[2])0;
    float bank_1[2] = (float[2])0;
    uint local_1 = (uint)0;
    int signed_values_1[2] = (int[2])0;
    uint local_2 = (uint)0;
    int mixed[2] = (int[2])0;
    int reset_total = (int)0;
    int i = (int)0;
    int reset[2] = (int[2])0;
    int total = (int)0;
    int scratch[2] = (int[2])0;
    int j = (int)0;
    float zero_samples[2] = (float[2])0;
    int left[2] = (int[2])0;
    int right[2] = (int[2])0;
    int temporary[2] = (int[2])0;
    int temporary_1[2] = (int[2])0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    int index = (int)0;
    int rhs = (int)0;
    int local_5 = (int)0;
    int local_6 = (int)0;

    int _e4 = asint(out_.Load(uint(int(0))*4));
    seed = _e4;
    int _e6 = seed;
    signed_values[int(0)] = _e6;
    signed_values[int(1)] = naga_neg(int(2));
    signed_values[int(2)] = int(4);
    int _e21 = signed_values[int(0)];
    int _e22 = signed_values[int(1)];
    int _e26 = signed_values[int(2)];
    out_.Store(uint(int(0))*4, asuint(asint(asuint(asint(asuint(_e21) + asuint(_e22))) + asuint(_e26))));
    words = ZeroValuearray2_uint_();
    words[int(0)] = 4294967295u;
    words[int(1)] = 1u;
    uint _e43 = words[int(0)];
    uint _e44 = words[int(1)];
    out_.Store(uint(int(1))*4, asuint(int(((_e43 + _e44) == 0u))));
    samples = ZeroValuearray2_float_();
    samples[int(0)] = 1.5;
    samples[int(1)] = 2.25;
    float _e64 = samples[int(0)];
    float _e65 = samples[int(1)];
    out_.Store(uint(int(2))*4, asuint(naga_f2i32(((_e64 + _e65) * 4.0))));
    flags = ZeroValuearray3_bool_();
    int _e75 = seed;
    flags[int(0)] = (_e75 != int(0));
    flags[int(2)] = true;
    bool _e85 = flags[int(0)];
    bool _e91 = flags[int(1)];
    bool _e98 = flags[int(2)];
    out_.Store(uint(int(3))*4, asuint(asint(asuint(asint(asuint(asint(asuint(int(_e85)) * asuint(int(100)))) + asuint(asint(asuint(int(_e91)) * asuint(int(10)))))) + asuint(int(_e98)))));
    zeros = ZeroValuearray2_int_();
    int _e110 = zeros[int(0)];
    int _e111 = zeros[int(1)];
    out_.Store(uint(int(4))*4, asuint(asint(asuint(_e110) + asuint(_e111))));
    int _e116 = seed;
    const int _e117 = local_sum(_e116);
    out_.Store(uint(int(5))*4, asuint(_e117));
    const int _e122 = reset_sum(int(3));
    out_.Store(uint(int(6))*4, asuint(_e122));
    zero_flags = ZeroValuearray2_bool_();
    bool _e130 = zero_flags[int(0)];
    local = _e130;
    if (_e130) {
    } else {
        bool _e134 = zero_flags[int(1)];
        local = _e134;
    }
    bool _e135 = local;
    out_.Store(uint(int(7))*4, asuint(int(_e135)));
    bank = ZeroValuearray2_uint_();
    bank[int(0)] = 3u;
    bank[int(1)] = 4u;
    {
        bank_1 = ZeroValuearray2_float_();
        bank_1[int(1)] = 6.5;
        float _e157 = bank_1[int(0)];
        float _e158 = bank_1[int(1)];
        local_1 = uint(int(8));
        uint _e164 = local_1;
        out_.Store(_e164*4, asuint(naga_f2i32((_e157 + _e158))));
    }
    uint _e170 = bank[int(0)];
    uint _e171 = bank[int(1)];
    out_.Store(uint(int(9))*4, asuint(int((_e170 + _e171))));
    {
        int _e177 = seed;
        signed_values_1[int(0)] = _e177;
        int _e181 = seed;
        signed_values_1[int(1)] = _e181;
        int _e188 = signed_values_1[int(0)];
        int _e189 = signed_values_1[int(1)];
        local_2 = uint(int(10));
        uint _e194 = local_2;
        out_.Store(_e194*4, asuint(asint(asuint(_e188) + asuint(_e189))));
    }
    int _e198 = signed_values[int(0)];
    out_.Store(uint(int(11))*4, asuint(_e198));
    mixed = ZeroValuearray2_int_();
    int _e204 = seed;
    seed = asint(asuint(_e204) + asuint(int(1)));
    int next = seed;
    mixed[int(0)] = next;
    int _e210 = seed;
    seed = asint(asuint(_e210) + asuint(int(1)));
    mixed[int(1)] = _e210;
    int _e217 = mixed[int(0)];
    int _e222 = mixed[int(1)];
    out_.Store(uint(int(12))*4, asuint(asint(asuint(asint(asuint(_e217) * asuint(int(10)))) + asuint(_e222))));
    int _e227 = seed;
    out_.Store(uint(int(13))*4, asuint(_e227));
    reset_total = int(0);
    {
        i = int(0);
        uint2 loop_bound_1 = uint2(4294967295u, 4294967295u);
        bool loop_init_1 = true;
        while(true) {
            if (all(loop_bound_1 == uint2(0u, 0u))) { break; }
            loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
            if (!loop_init_1) {
                int _e256 = i;
                i = asint(asuint(_e256) + asuint(int(1)));
            }
            loop_init_1 = false;
            int _e235 = i;
            if ((_e235 < int(3))) {
            } else {
                break;
            }
            reset = ZeroValuearray2_int_();
            int _e240 = i;
            if ((_e240 == int(1))) {
                reset[int(0)] = int(90);
                continue;
            }
            int _e248 = reset[int(0)];
            int _e249 = i;
            int _e251 = reset_total;
            reset_total = asint(asuint(_e251) + asuint(asint(asuint(_e248) + asuint(_e249))));
            reset[int(0)] = int(99);
        }
    }
    int _e259 = reset_total;
    out_.Store(uint(int(14))*4, asuint(_e259));
    total = int(0);
    {
        scratch = ZeroValuearray2_int_();
        j = int(0);
        uint2 loop_bound_2 = uint2(4294967295u, 4294967295u);
        bool loop_init_2 = true;
        while(true) {
            if (all(loop_bound_2 == uint2(0u, 0u))) { break; }
            loop_bound_2 -= uint2(loop_bound_2.y == 0u, 1u);
            if (!loop_init_2) {
                int _e293 = j;
                j = asint(asuint(_e293) + asuint(int(1)));
            }
            loop_init_2 = false;
            int _e269 = j;
            if ((_e269 < int(3))) {
            } else {
                break;
            }
            int _e272 = j;
            int _e276 = scratch[min(uint(naga_mod(_e272, int(2))), 1u)];
            scratch[min(uint(naga_mod(_e272, int(2))), 1u)] = asint(asuint(_e276) + asuint(int(1)));
            int _e279 = j;
            if ((_e279 == int(1))) {
                continue;
            }
            int _e284 = scratch[int(0)];
            int _e289 = scratch[int(1)];
            int _e291 = total;
            total = asint(asuint(_e291) + asuint(asint(asuint(asint(asuint(_e284) * asuint(int(10)))) + asuint(_e289))));
        }
    }
    int _e296 = total;
    out_.Store(uint(int(15))*4, asuint(_e296));
    zero_samples = ZeroValuearray2_float_();
    float _e306 = zero_samples[int(0)];
    float _e307 = zero_samples[int(1)];
    out_.Store(uint(int(16))*4, asuint(naga_f2i32((_e306 + _e307))));
    left = ZeroValuearray2_int_();
    right = ZeroValuearray2_int_();
    left[int(0)] = int(5);
    left[int(1)] = int(7);
    right[int(0)] = int(11);
    right[int(1)] = int(13);
    int _e333 = left[int(0)];
    int _e334 = right[int(0)];
    out_.Store(uint(int(17))*4, asuint(asint(asuint(_e333) + asuint(_e334))));
    {
        temporary = ZeroValuearray2_int_();
        int _e341 = seed;
        temporary[int(0)] = _e341;
        {
            temporary_1 = ZeroValuearray2_int_();
            temporary_1[int(1)] = int(3);
            int _e353 = temporary_1[int(0)];
            int _e354 = temporary_1[int(1)];
            local_3 = uint(int(18));
            uint _e359 = local_3;
            out_.Store(_e359*4, asuint(asint(asuint(_e353) + asuint(_e354))));
        }
        int _e363 = temporary[int(0)];
        local_4 = uint(int(19));
        uint _e367 = local_4;
        out_.Store(_e367*4, asuint(_e363));
    }
    int _e369 = seed;
    bool choose = ((_e369 & int(1)) == int(0));
    index = int(0);
    rhs = int(20);
    int _e378 = rhs;
    rhs = asint(asuint(_e378) + asuint(int(1)));
    int _e381 = rhs;
    if (choose) {
        int _e382 = index;
        index = asint(asuint(_e382) + asuint(int(1)));
        int _e386 = left[min(uint(_e382), 1u)];
        left[min(uint(_e382), 1u)] = asint(asuint(_e386) + asuint(_e381));
        int _e388 = left[min(uint(_e382), 1u)];
        local_5 = _e388;
    } else {
        int _e390 = index;
        index = asint(asuint(_e390) + asuint(int(1)));
        int _e394 = right[min(uint(_e390), 1u)];
        right[min(uint(_e390), 1u)] = asint(asuint(_e394) + asuint(_e381));
        int _e396 = right[min(uint(_e390), 1u)];
        local_5 = _e396;
    }
    int _e399 = local_5;
    out_.Store(uint(int(20))*4, asuint(_e399));
    int _e403 = index;
    out_.Store(uint(int(21))*4, asuint(_e403));
    int _e409 = left[int(0)];
    int _e414 = right[int(0)];
    out_.Store(uint(int(22))*4, asuint(asint(asuint(asint(asuint(_e409) * asuint(int(100)))) + asuint(_e414))));
    if (choose) {
        right[int(1)] = int(9);
        int _e422 = right[int(1)];
        right[int(1)] = asint(asuint(_e422) + asuint(int(1)));
        local_6 = _e422;
    } else {
        left[int(1)] = int(9);
        int _e429 = left[int(1)];
        left[int(1)] = asint(asuint(_e429) + asuint(int(1)));
        local_6 = _e429;
    }
    int _e434 = local_6;
    out_.Store(uint(int(23))*4, asuint(_e434));
    int _e440 = left[int(1)];
    int _e445 = right[int(1)];
    out_.Store(uint(int(24))*4, asuint(asint(asuint(asint(asuint(_e440) * asuint(int(100)))) + asuint(_e445))));
}
