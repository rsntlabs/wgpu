// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
};

struct type_1 {
    int inner[3];
};
struct type_2 {
    int inner[2];
};
typedef int type_3[1];
struct type_5 {
    uint inner[2];
};
struct type_7 {
    float inner[2];
};
struct type_9 {
    bool inner[3];
};
struct type_10 {
    bool inner[2];
};

int local_sum(
    int value
) {
    type_1 values = {};
    values = type_1 {};
    values.inner[0] = value;
    values.inner[1] = as_type<int>(as_type<uint>(value) + as_type<uint>(1));
    int _e13 = values.inner[0];
    int _e14 = values.inner[1];
    values.inner[2] = as_type<int>(as_type<uint>(_e13) + as_type<uint>(_e14));
    int _e20 = values.inner[2];
    return _e20;
}

int reset_sum(
    int count
) {
    int result = {};
    int i_1 = {};
    type_2 values_1 = {};
    result = 0;
    {
        i_1 = 0;
        uint2 loop_bound = uint2(4294967295u);
        bool loop_init = true;
        while(true) {
            if (metal::all(loop_bound == uint2(0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                int _e24 = i_1;
                i_1 = as_type<int>(as_type<uint>(_e24) + as_type<uint>(1));
            }
            loop_init = false;
            int _e5 = i_1;
            if (_e5 < count) {
            } else {
                break;
            }
            values_1 = type_2 {};
            int _e9 = i_1;
            values_1.inner[1] = _e9;
            int _e16 = values_1.inner[0];
            int _e17 = values_1.inner[1];
            int _e19 = result;
            result = as_type<int>(as_type<uint>(_e19) + as_type<uint>(as_type<int>(as_type<uint>(_e16) + as_type<uint>(_e17))));
            values_1.inner[0] = 99;
        }
    }
    int _e27 = result;
    return _e27;
}
int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}

int naga_f2i32(float value) {
    return static_cast<int>(metal::clamp(value, -2147483600.0, 2147483500.0));
}

int naga_mod(int lhs, int rhs) {
    int divisor = metal::select(rhs, 1, (lhs == (-2147483647 - 1) & rhs == -1) | (rhs == 0));
    return lhs - (lhs / divisor) * divisor;
}


kernel void local_arrays(
  device type_3& out [[user(fake0)]]
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    int seed = {};
    type_1 signed_values = {};
    type_5 words = {};
    type_7 samples = {};
    type_9 flags = {};
    type_2 zeros = {};
    type_10 zero_flags = {};
    bool local = {};
    type_5 bank = {};
    type_7 bank_1 = {};
    uint local_1 = {};
    type_2 signed_values_1 = {};
    uint local_2 = {};
    type_2 mixed = {};
    int reset_total = {};
    int i = {};
    type_2 reset = {};
    int total = {};
    type_2 scratch = {};
    int j = {};
    type_7 zero_samples = {};
    type_2 left = {};
    type_2 right = {};
    type_2 temporary = {};
    type_2 temporary_1 = {};
    uint local_3 = {};
    uint local_4 = {};
    int index = {};
    int rhs = {};
    int local_5 = {};
    int local_6 = {};
    int _e4 = out[static_cast<uint>(0)];
    seed = _e4;
    int _e6 = seed;
    signed_values.inner[0] = _e6;
    signed_values.inner[1] = naga_neg(2);
    signed_values.inner[2] = 4;
    int _e21 = signed_values.inner[0];
    int _e22 = signed_values.inner[1];
    int _e26 = signed_values.inner[2];
    out[static_cast<uint>(0)] = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e21) + as_type<uint>(_e22))) + as_type<uint>(_e26));
    words = type_5 {};
    words.inner[0] = 4294967295u;
    words.inner[1] = 1u;
    uint _e43 = words.inner[0];
    uint _e44 = words.inner[1];
    out[static_cast<uint>(1)] = static_cast<int>((_e43 + _e44) == 0u);
    samples = type_7 {};
    samples.inner[0] = 1.5;
    samples.inner[1] = 2.25;
    float _e64 = samples.inner[0];
    float _e65 = samples.inner[1];
    out[static_cast<uint>(2)] = naga_f2i32((_e64 + _e65) * 4.0);
    flags = type_9 {};
    int _e75 = seed;
    flags.inner[0] = _e75 != 0;
    flags.inner[2] = true;
    bool _e85 = flags.inner[0];
    bool _e91 = flags.inner[1];
    bool _e98 = flags.inner[2];
    out[static_cast<uint>(3)] = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e85)) * as_type<uint>(100))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e91)) * as_type<uint>(10))))) + as_type<uint>(static_cast<int>(_e98)));
    zeros = type_2 {};
    int _e110 = zeros.inner[0];
    int _e111 = zeros.inner[1];
    out[static_cast<uint>(4)] = as_type<int>(as_type<uint>(_e110) + as_type<uint>(_e111));
    int _e116 = seed;
    int _e117 = local_sum(_e116);
    out[static_cast<uint>(5)] = _e117;
    int _e122 = reset_sum(3);
    out[static_cast<uint>(6)] = _e122;
    zero_flags = type_10 {};
    bool _e130 = zero_flags.inner[0];
    local = _e130;
    if (_e130) {
    } else {
        bool _e134 = zero_flags.inner[1];
        local = _e134;
    }
    bool _e135 = local;
    out[static_cast<uint>(7)] = static_cast<int>(_e135);
    bank = type_5 {};
    bank.inner[0] = 3u;
    bank.inner[1] = 4u;
    {
        bank_1 = type_7 {};
        bank_1.inner[1] = 6.5;
        float _e157 = bank_1.inner[0];
        float _e158 = bank_1.inner[1];
        local_1 = static_cast<uint>(8);
        uint _e164 = local_1;
        out[_e164] = naga_f2i32(_e157 + _e158);
    }
    uint _e170 = bank.inner[0];
    uint _e171 = bank.inner[1];
    out[static_cast<uint>(9)] = static_cast<int>(_e170 + _e171);
    {
        int _e177 = seed;
        signed_values_1.inner[0] = _e177;
        int _e181 = seed;
        signed_values_1.inner[1] = _e181;
        int _e188 = signed_values_1.inner[0];
        int _e189 = signed_values_1.inner[1];
        local_2 = static_cast<uint>(10);
        uint _e194 = local_2;
        out[_e194] = as_type<int>(as_type<uint>(_e188) + as_type<uint>(_e189));
    }
    int _e198 = signed_values.inner[0];
    out[static_cast<uint>(11)] = _e198;
    mixed = type_2 {};
    int _e204 = seed;
    seed = as_type<int>(as_type<uint>(_e204) + as_type<uint>(1));
    int next = seed;
    mixed.inner[0] = next;
    int _e210 = seed;
    seed = as_type<int>(as_type<uint>(_e210) + as_type<uint>(1));
    mixed.inner[1] = _e210;
    int _e217 = mixed.inner[0];
    int _e222 = mixed.inner[1];
    out[static_cast<uint>(12)] = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e217) * as_type<uint>(10))) + as_type<uint>(_e222));
    int _e227 = seed;
    out[static_cast<uint>(13)] = _e227;
    reset_total = 0;
    {
        i = 0;
        uint2 loop_bound_1 = uint2(4294967295u);
        bool loop_init_1 = true;
        while(true) {
            if (metal::all(loop_bound_1 == uint2(0u))) { break; }
            loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
            if (!loop_init_1) {
                int _e256 = i;
                i = as_type<int>(as_type<uint>(_e256) + as_type<uint>(1));
            }
            loop_init_1 = false;
            int _e235 = i;
            if (_e235 < 3) {
            } else {
                break;
            }
            reset = type_2 {};
            int _e240 = i;
            if (_e240 == 1) {
                reset.inner[0] = 90;
                continue;
            }
            int _e248 = reset.inner[0];
            int _e249 = i;
            int _e251 = reset_total;
            reset_total = as_type<int>(as_type<uint>(_e251) + as_type<uint>(as_type<int>(as_type<uint>(_e248) + as_type<uint>(_e249))));
            reset.inner[0] = 99;
        }
    }
    int _e259 = reset_total;
    out[static_cast<uint>(14)] = _e259;
    total = 0;
    {
        scratch = type_2 {};
        j = 0;
        uint2 loop_bound_2 = uint2(4294967295u);
        bool loop_init_2 = true;
        while(true) {
            if (metal::all(loop_bound_2 == uint2(0u))) { break; }
            loop_bound_2 -= uint2(loop_bound_2.y == 0u, 1u);
            if (!loop_init_2) {
                int _e293 = j;
                j = as_type<int>(as_type<uint>(_e293) + as_type<uint>(1));
            }
            loop_init_2 = false;
            int _e269 = j;
            if (_e269 < 3) {
            } else {
                break;
            }
            int _e272 = j;
            int _e276 = scratch.inner[naga_mod(_e272, 2)];
            scratch.inner[naga_mod(_e272, 2)] = as_type<int>(as_type<uint>(_e276) + as_type<uint>(1));
            int _e279 = j;
            if (_e279 == 1) {
                continue;
            }
            int _e284 = scratch.inner[0];
            int _e289 = scratch.inner[1];
            int _e291 = total;
            total = as_type<int>(as_type<uint>(_e291) + as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e284) * as_type<uint>(10))) + as_type<uint>(_e289))));
        }
    }
    int _e296 = total;
    out[static_cast<uint>(15)] = _e296;
    zero_samples = type_7 {};
    float _e306 = zero_samples.inner[0];
    float _e307 = zero_samples.inner[1];
    out[static_cast<uint>(16)] = naga_f2i32(_e306 + _e307);
    left = type_2 {};
    right = type_2 {};
    left.inner[0] = 5;
    left.inner[1] = 7;
    right.inner[0] = 11;
    right.inner[1] = 13;
    int _e333 = left.inner[0];
    int _e334 = right.inner[0];
    out[static_cast<uint>(17)] = as_type<int>(as_type<uint>(_e333) + as_type<uint>(_e334));
    {
        temporary = type_2 {};
        int _e341 = seed;
        temporary.inner[0] = _e341;
        {
            temporary_1 = type_2 {};
            temporary_1.inner[1] = 3;
            int _e353 = temporary_1.inner[0];
            int _e354 = temporary_1.inner[1];
            local_3 = static_cast<uint>(18);
            uint _e359 = local_3;
            out[_e359] = as_type<int>(as_type<uint>(_e353) + as_type<uint>(_e354));
        }
        int _e363 = temporary.inner[0];
        local_4 = static_cast<uint>(19);
        uint _e367 = local_4;
        out[_e367] = _e363;
    }
    int _e369 = seed;
    bool choose = (_e369 & 1) == 0;
    index = 0;
    rhs = 20;
    int _e378 = rhs;
    rhs = as_type<int>(as_type<uint>(_e378) + as_type<uint>(1));
    int _e381 = rhs;
    if (choose) {
        int _e382 = index;
        index = as_type<int>(as_type<uint>(_e382) + as_type<uint>(1));
        int _e386 = left.inner[_e382];
        left.inner[_e382] = as_type<int>(as_type<uint>(_e386) + as_type<uint>(_e381));
        int _e388 = left.inner[_e382];
        local_5 = _e388;
    } else {
        int _e390 = index;
        index = as_type<int>(as_type<uint>(_e390) + as_type<uint>(1));
        int _e394 = right.inner[_e390];
        right.inner[_e390] = as_type<int>(as_type<uint>(_e394) + as_type<uint>(_e381));
        int _e396 = right.inner[_e390];
        local_5 = _e396;
    }
    int _e399 = local_5;
    out[static_cast<uint>(20)] = _e399;
    int _e403 = index;
    out[static_cast<uint>(21)] = _e403;
    int _e409 = left.inner[0];
    int _e414 = right.inner[0];
    out[static_cast<uint>(22)] = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e409) * as_type<uint>(100))) + as_type<uint>(_e414));
    if (choose) {
        right.inner[1] = 9;
        int _e422 = right.inner[1];
        right.inner[1] = as_type<int>(as_type<uint>(_e422) + as_type<uint>(1));
        local_6 = _e422;
    } else {
        left.inner[1] = 9;
        int _e429 = left.inner[1];
        left.inner[1] = as_type<int>(as_type<uint>(_e429) + as_type<uint>(1));
        local_6 = _e429;
    }
    int _e434 = local_6;
    out[static_cast<uint>(23)] = _e434;
    int _e440 = left.inner[1];
    int _e445 = right.inner[1];
    out[static_cast<uint>(24)] = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e440) * as_type<uint>(100))) + as_type<uint>(_e445));
}
