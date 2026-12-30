#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 1, local_size_y = 1, local_size_z = 1) in;

layout(std430) buffer type_3_block_0Compute { int _group_0_binding_0_cs[]; };


int local_sum(int value) {
    int values[3] = int[3](0, 0, 0);
    values = int[3](0, 0, 0);
    values[0] = value;
    values[1] = (value + 1);
    int _e13 = values[0];
    int _e14 = values[1];
    values[2] = (_e13 + _e14);
    int _e20 = values[2];
    return _e20;
}

int reset_sum(int count) {
    int result = 0;
    int i_1 = 0;
    int values_1[2] = int[2](0, 0);
    result = 0;
    {
        i_1 = 0;
        bool loop_init = true;
        while(true) {
            if (!loop_init) {
                int _e24 = i_1;
                i_1 = (_e24 + 1);
            }
            loop_init = false;
            int _e5 = i_1;
            if ((_e5 < count)) {
            } else {
                break;
            }
            values_1 = int[2](0, 0);
            int _e9 = i_1;
            values_1[1] = _e9;
            int _e16 = values_1[0];
            int _e17 = values_1[1];
            int _e19 = result;
            result = (_e19 + (_e16 + _e17));
            values_1[0] = 99;
        }
    }
    int _e27 = result;
    return _e27;
}

void main() {
    int seed = 0;
    int signed_values[3] = int[3](0, 0, 0);
    uint words[2] = uint[2](0u, 0u);
    float samples[2] = float[2](0.0, 0.0);
    bool flags[3] = bool[3](false, false, false);
    int zeros[2] = int[2](0, 0);
    bool zero_flags[2] = bool[2](false, false);
    bool local = false;
    uint bank[2] = uint[2](0u, 0u);
    float bank_1[2] = float[2](0.0, 0.0);
    uint local_1 = 0u;
    int signed_values_1[2] = int[2](0, 0);
    uint local_2 = 0u;
    int mixed[2] = int[2](0, 0);
    int reset_total = 0;
    int i = 0;
    int reset[2] = int[2](0, 0);
    int total = 0;
    int scratch[2] = int[2](0, 0);
    int j = 0;
    float zero_samples[2] = float[2](0.0, 0.0);
    int left[2] = int[2](0, 0);
    int right[2] = int[2](0, 0);
    int temporary[2] = int[2](0, 0);
    int temporary_1[2] = int[2](0, 0);
    uint local_3 = 0u;
    uint local_4 = 0u;
    int index = 0;
    int rhs = 0;
    int local_5 = 0;
    int local_6 = 0;
    int _e4 = _group_0_binding_0_cs[uint(0)];
    seed = _e4;
    int _e6 = seed;
    signed_values[0] = _e6;
    signed_values[1] = -(2);
    signed_values[2] = 4;
    int _e21 = signed_values[0];
    int _e22 = signed_values[1];
    int _e26 = signed_values[2];
    _group_0_binding_0_cs[uint(0)] = ((_e21 + _e22) + _e26);
    words = uint[2](0u, 0u);
    words[0] = 4294967295u;
    words[1] = 1u;
    uint _e43 = words[0];
    uint _e44 = words[1];
    _group_0_binding_0_cs[uint(1)] = int(((_e43 + _e44) == 0u));
    samples = float[2](0.0, 0.0);
    samples[0] = 1.5;
    samples[1] = 2.25;
    float _e64 = samples[0];
    float _e65 = samples[1];
    _group_0_binding_0_cs[uint(2)] = int(((_e64 + _e65) * 4.0));
    flags = bool[3](false, false, false);
    int _e75 = seed;
    flags[0] = (_e75 != 0);
    flags[2] = true;
    bool _e85 = flags[0];
    bool _e91 = flags[1];
    bool _e98 = flags[2];
    _group_0_binding_0_cs[uint(3)] = (((int(_e85) * 100) + (int(_e91) * 10)) + int(_e98));
    zeros = int[2](0, 0);
    int _e110 = zeros[0];
    int _e111 = zeros[1];
    _group_0_binding_0_cs[uint(4)] = (_e110 + _e111);
    int _e116 = seed;
    int _e117 = local_sum(_e116);
    _group_0_binding_0_cs[uint(5)] = _e117;
    int _e122 = reset_sum(3);
    _group_0_binding_0_cs[uint(6)] = _e122;
    zero_flags = bool[2](false, false);
    bool _e130 = zero_flags[0];
    local = _e130;
    if (_e130) {
    } else {
        bool _e134 = zero_flags[1];
        local = _e134;
    }
    bool _e135 = local;
    _group_0_binding_0_cs[uint(7)] = int(_e135);
    bank = uint[2](0u, 0u);
    bank[0] = 3u;
    bank[1] = 4u;
    {
        bank_1 = float[2](0.0, 0.0);
        bank_1[1] = 6.5;
        float _e157 = bank_1[0];
        float _e158 = bank_1[1];
        local_1 = uint(8);
        uint _e164 = local_1;
        _group_0_binding_0_cs[_e164] = int((_e157 + _e158));
    }
    uint _e170 = bank[0];
    uint _e171 = bank[1];
    _group_0_binding_0_cs[uint(9)] = int((_e170 + _e171));
    {
        int _e177 = seed;
        signed_values_1[0] = _e177;
        int _e181 = seed;
        signed_values_1[1] = _e181;
        int _e188 = signed_values_1[0];
        int _e189 = signed_values_1[1];
        local_2 = uint(10);
        uint _e194 = local_2;
        _group_0_binding_0_cs[_e194] = (_e188 + _e189);
    }
    int _e198 = signed_values[0];
    _group_0_binding_0_cs[uint(11)] = _e198;
    mixed = int[2](0, 0);
    int _e204 = seed;
    seed = (_e204 + 1);
    int next = seed;
    mixed[0] = next;
    int _e210 = seed;
    seed = (_e210 + 1);
    mixed[1] = _e210;
    int _e217 = mixed[0];
    int _e222 = mixed[1];
    _group_0_binding_0_cs[uint(12)] = ((_e217 * 10) + _e222);
    int _e227 = seed;
    _group_0_binding_0_cs[uint(13)] = _e227;
    reset_total = 0;
    {
        i = 0;
        bool loop_init_1 = true;
        while(true) {
            if (!loop_init_1) {
                int _e256 = i;
                i = (_e256 + 1);
            }
            loop_init_1 = false;
            int _e235 = i;
            if ((_e235 < 3)) {
            } else {
                break;
            }
            reset = int[2](0, 0);
            int _e240 = i;
            if ((_e240 == 1)) {
                reset[0] = 90;
                continue;
            }
            int _e248 = reset[0];
            int _e249 = i;
            int _e251 = reset_total;
            reset_total = (_e251 + (_e248 + _e249));
            reset[0] = 99;
        }
    }
    int _e259 = reset_total;
    _group_0_binding_0_cs[uint(14)] = _e259;
    total = 0;
    {
        scratch = int[2](0, 0);
        j = 0;
        bool loop_init_2 = true;
        while(true) {
            if (!loop_init_2) {
                int _e293 = j;
                j = (_e293 + 1);
            }
            loop_init_2 = false;
            int _e269 = j;
            if ((_e269 < 3)) {
            } else {
                break;
            }
            int _e272 = j;
            int _e276 = scratch[(_e272 - 2 * (_e272 / 2))];
            scratch[(_e272 - 2 * (_e272 / 2))] = (_e276 + 1);
            int _e279 = j;
            if ((_e279 == 1)) {
                continue;
            }
            int _e284 = scratch[0];
            int _e289 = scratch[1];
            int _e291 = total;
            total = (_e291 + ((_e284 * 10) + _e289));
        }
    }
    int _e296 = total;
    _group_0_binding_0_cs[uint(15)] = _e296;
    zero_samples = float[2](0.0, 0.0);
    float _e306 = zero_samples[0];
    float _e307 = zero_samples[1];
    _group_0_binding_0_cs[uint(16)] = int((_e306 + _e307));
    left = int[2](0, 0);
    right = int[2](0, 0);
    left[0] = 5;
    left[1] = 7;
    right[0] = 11;
    right[1] = 13;
    int _e333 = left[0];
    int _e334 = right[0];
    _group_0_binding_0_cs[uint(17)] = (_e333 + _e334);
    {
        temporary = int[2](0, 0);
        int _e341 = seed;
        temporary[0] = _e341;
        {
            temporary_1 = int[2](0, 0);
            temporary_1[1] = 3;
            int _e353 = temporary_1[0];
            int _e354 = temporary_1[1];
            local_3 = uint(18);
            uint _e359 = local_3;
            _group_0_binding_0_cs[_e359] = (_e353 + _e354);
        }
        int _e363 = temporary[0];
        local_4 = uint(19);
        uint _e367 = local_4;
        _group_0_binding_0_cs[_e367] = _e363;
    }
    int _e369 = seed;
    bool choose = ((_e369 & 1) == 0);
    index = 0;
    rhs = 20;
    int _e378 = rhs;
    rhs = (_e378 + 1);
    int _e381 = rhs;
    if (choose) {
        int _e382 = index;
        index = (_e382 + 1);
        int _e386 = left[_e382];
        left[_e382] = (_e386 + _e381);
        int _e388 = left[_e382];
        local_5 = _e388;
    } else {
        int _e390 = index;
        index = (_e390 + 1);
        int _e394 = right[_e390];
        right[_e390] = (_e394 + _e381);
        int _e396 = right[_e390];
        local_5 = _e396;
    }
    int _e399 = local_5;
    _group_0_binding_0_cs[uint(20)] = _e399;
    int _e403 = index;
    _group_0_binding_0_cs[uint(21)] = _e403;
    int _e409 = left[0];
    int _e414 = right[0];
    _group_0_binding_0_cs[uint(22)] = ((_e409 * 100) + _e414);
    if (choose) {
        right[1] = 9;
        int _e422 = right[1];
        right[1] = (_e422 + 1);
        local_6 = _e422;
    } else {
        left[1] = 9;
        int _e429 = left[1];
        left[1] = (_e429 + 1);
        local_6 = _e429;
    }
    int _e434 = local_6;
    _group_0_binding_0_cs[uint(23)] = _e434;
    int _e440 = left[1];
    int _e445 = right[1];
    _group_0_binding_0_cs[uint(24)] = ((_e440 * 100) + _e445);
}

