ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);

uint _naga_fadd_rz(uint left_bits, uint right_bits)
{
    uint _e9 = (left_bits & 2147483647u);
    uint _e10 = (right_bits & 2147483647u);
    uint _e11 = (left_bits & 2147483648u);
    uint _e12 = (right_bits & 2147483648u);
    if (((_e9 > 2139095040u) || (_e10 > 2139095040u))) {
        return 2143289344u;
    }
    bool _e16 = (_e9 == 2139095040u);
    bool _e17 = (_e10 == 2139095040u);
    if (((_e16 && _e17) && (_e11 != _e12))) {
        return 2143289344u;
    }
    if (_e16) {
        return left_bits;
    }
    if (_e17) {
        return right_bits;
    }
    bool _e22 = (_e9 >= _e10);
    uint _e23 = (_e22 ? _e9 : _e10);
    uint _e24 = (_e22 ? _e10 : _e9);
    uint _e25 = (_e22 ? _e11 : _e12);
    uint _e29 = (_e23 >> 23u);
    uint _e30 = (_e24 >> 23u);
    bool _e31 = (_e29 != 0u);
    bool _e32 = (_e30 != 0u);
    uint _e39 = (((_e23 & 8388607u) | (_e31 ? 8388608u : 0u)) << 3u);
    uint _e40 = (((_e24 & 8388607u) | (_e32 ? 8388608u : 0u)) << 3u);
    uint _e41 = (_e31 ? _e29 : 1u);
    uint _e43 = (_e41 - (_e32 ? _e30 : 1u));
    uint _e48 = (_e43 & 31u);
    uint _e59 = ((_e43 < 32u) ? ((_e40 >> _e48) | uint(((_e40 & ((1u << _e48) - 1u)) != 0u))) : uint((_e40 != 0u)));
    uint _e62 = ((_e11 == _e12) ? (_e39 + _e59) : (_e39 - _e59));
    if ((_e62 == 0u)) {
        return (_e11 & _e12);
    }
    bool _e66 = (_e62 >= 134217728u);
    uint _e71 = (1u & 31u);
    uint _e83 = (_e66 ? ((1u < 32u) ? ((_e62 >> _e71) | uint(((_e62 & ((1u << _e71) - 1u)) != 0u))) : uint((_e62 != 0u))) : _e62);
    uint _e85 = (_e41 + uint(_e66));
    uint _e90 = min(((31u - firstbithigh(_e83)) - 5u), (_e85 - 1u));
    uint _e92 = (_e85 - _e90);
    uint _e93 = ((_e83 << _e90) >> 3u);
    if ((_e92 >= 255u)) {
        return (_e25 | 2139095039u);
    }
    return (_e25 | ((((_e93 >= 8388608u) ? _e92 : 0u) << 23u) | (_e93 & 8388607u)));
}

float truncate_value(float first, float second)
{
    const uint _e4 = _naga_fadd_rz(asuint(first), asuint(second));
    return asfloat(_e4);
}

int _fadd_rz(bool first_1, bool second_1)
{
    int local_3 = (int)0;

    if (first_1) {
        local_3 = int(7);
    } else {
        local_3 = int(9);
    }
    int _e6 = local_3;
    return _e6;
}

uint _naga_fabsf(uint input_bits)
{
    uint _e2 = (input_bits & 2147483647u);
    return ((_e2 > 2139095040u) ? 2143289344u : _e2);
}

uint _naga_fadd_rn(uint left_bits_1, uint right_bits_1)
{
    uint _e9 = (left_bits_1 & 2147483647u);
    uint _e10 = (right_bits_1 & 2147483647u);
    uint _e11 = (left_bits_1 & 2147483648u);
    uint _e12 = (right_bits_1 & 2147483648u);
    if (((_e9 > 2139095040u) || (_e10 > 2139095040u))) {
        return 2143289344u;
    }
    bool _e16 = (_e9 == 2139095040u);
    bool _e17 = (_e10 == 2139095040u);
    if (((_e16 && _e17) && (_e11 != _e12))) {
        return 2143289344u;
    }
    if (_e16) {
        return left_bits_1;
    }
    if (_e17) {
        return right_bits_1;
    }
    bool _e22 = (_e9 >= _e10);
    uint _e23 = (_e22 ? _e9 : _e10);
    uint _e24 = (_e22 ? _e10 : _e9);
    uint _e25 = (_e22 ? _e11 : _e12);
    uint _e29 = (_e23 >> 23u);
    uint _e30 = (_e24 >> 23u);
    bool _e31 = (_e29 != 0u);
    bool _e32 = (_e30 != 0u);
    uint _e39 = (((_e23 & 8388607u) | (_e31 ? 8388608u : 0u)) << 3u);
    uint _e40 = (((_e24 & 8388607u) | (_e32 ? 8388608u : 0u)) << 3u);
    uint _e41 = (_e31 ? _e29 : 1u);
    uint _e43 = (_e41 - (_e32 ? _e30 : 1u));
    uint _e48 = (_e43 & 31u);
    uint _e59 = ((_e43 < 32u) ? ((_e40 >> _e48) | uint(((_e40 & ((1u << _e48) - 1u)) != 0u))) : uint((_e40 != 0u)));
    uint _e62 = ((_e11 == _e12) ? (_e39 + _e59) : (_e39 - _e59));
    if ((_e62 == 0u)) {
        return (_e11 & _e12);
    }
    bool _e66 = (_e62 >= 134217728u);
    uint _e71 = (1u & 31u);
    uint _e83 = (_e66 ? ((1u < 32u) ? ((_e62 >> _e71) | uint(((_e62 & ((1u << _e71) - 1u)) != 0u))) : uint((_e62 != 0u))) : _e62);
    uint _e85 = (_e41 + uint(_e66));
    uint _e90 = min(((31u - firstbithigh(_e83)) - 5u), (_e85 - 1u));
    uint _e91 = (_e83 << _e90);
    uint _e95 = (_e91 & 7u);
    uint _e96 = (_e91 >> 3u);
    uint _e104 = (_e96 + uint(((_e95 > 4u) || ((_e95 == 4u) && ((_e96 & 1u) != 0u)))));
    bool _e106 = (_e104 >= 16777216u);
    uint _e108 = (_e106 ? (_e104 >> 1u) : _e104);
    uint _e110 = ((_e85 - _e90) + uint(_e106));
    if ((_e110 >= 255u)) {
        return (_e25 | 2139095040u);
    }
    return (_e25 | ((((_e108 >= 8388608u) ? _e110 : 0u) << 23u) | (_e108 & 8388607u)));
}

uint _naga_fadd_rd(uint left_bits_2, uint right_bits_2)
{
    uint _e9 = (left_bits_2 & 2147483647u);
    uint _e10 = (right_bits_2 & 2147483647u);
    uint _e11 = (left_bits_2 & 2147483648u);
    uint _e12 = (right_bits_2 & 2147483648u);
    if (((_e9 > 2139095040u) || (_e10 > 2139095040u))) {
        return 2143289344u;
    }
    bool _e16 = (_e9 == 2139095040u);
    bool _e17 = (_e10 == 2139095040u);
    if (((_e16 && _e17) && (_e11 != _e12))) {
        return 2143289344u;
    }
    if (_e16) {
        return left_bits_2;
    }
    if (_e17) {
        return right_bits_2;
    }
    bool _e22 = (_e9 >= _e10);
    uint _e23 = (_e22 ? _e9 : _e10);
    uint _e24 = (_e22 ? _e10 : _e9);
    uint _e25 = (_e22 ? _e11 : _e12);
    uint _e29 = (_e23 >> 23u);
    uint _e30 = (_e24 >> 23u);
    bool _e31 = (_e29 != 0u);
    bool _e32 = (_e30 != 0u);
    uint _e39 = (((_e23 & 8388607u) | (_e31 ? 8388608u : 0u)) << 3u);
    uint _e40 = (((_e24 & 8388607u) | (_e32 ? 8388608u : 0u)) << 3u);
    uint _e41 = (_e31 ? _e29 : 1u);
    uint _e43 = (_e41 - (_e32 ? _e30 : 1u));
    uint _e48 = (_e43 & 31u);
    uint _e59 = ((_e43 < 32u) ? ((_e40 >> _e48) | uint(((_e40 & ((1u << _e48) - 1u)) != 0u))) : uint((_e40 != 0u)));
    uint _e62 = ((_e11 == _e12) ? (_e39 + _e59) : (_e39 - _e59));
    if ((_e62 == 0u)) {
        return (_e11 | _e12);
    }
    bool _e66 = (_e62 >= 134217728u);
    uint _e71 = (1u & 31u);
    uint _e83 = (_e66 ? ((1u < 32u) ? ((_e62 >> _e71) | uint(((_e62 & ((1u << _e71) - 1u)) != 0u))) : uint((_e62 != 0u))) : _e62);
    uint _e85 = (_e41 + uint(_e66));
    uint _e90 = min(((31u - firstbithigh(_e83)) - 5u), (_e85 - 1u));
    uint _e91 = (_e83 << _e90);
    bool _e93 = (_e25 != 0u);
    uint _e100 = ((_e91 >> 3u) + uint((_e93 && ((_e91 & 7u) > 0u))));
    bool _e102 = (_e100 >= 16777216u);
    uint _e104 = (_e102 ? (_e100 >> 1u) : _e100);
    uint _e106 = ((_e85 - _e90) + uint(_e102));
    if ((_e106 >= 255u)) {
        return (_e25 | (_e93 ? 2139095040u : 2139095039u));
    }
    return (_e25 | ((((_e104 >= 8388608u) ? _e106 : 0u) << 23u) | (_e104 & 8388607u)));
}

uint _naga_fadd_ru(uint left_bits_3, uint right_bits_3)
{
    uint _e9 = (left_bits_3 & 2147483647u);
    uint _e10 = (right_bits_3 & 2147483647u);
    uint _e11 = (left_bits_3 & 2147483648u);
    uint _e12 = (right_bits_3 & 2147483648u);
    if (((_e9 > 2139095040u) || (_e10 > 2139095040u))) {
        return 2143289344u;
    }
    bool _e16 = (_e9 == 2139095040u);
    bool _e17 = (_e10 == 2139095040u);
    if (((_e16 && _e17) && (_e11 != _e12))) {
        return 2143289344u;
    }
    if (_e16) {
        return left_bits_3;
    }
    if (_e17) {
        return right_bits_3;
    }
    bool _e22 = (_e9 >= _e10);
    uint _e23 = (_e22 ? _e9 : _e10);
    uint _e24 = (_e22 ? _e10 : _e9);
    uint _e25 = (_e22 ? _e11 : _e12);
    uint _e29 = (_e23 >> 23u);
    uint _e30 = (_e24 >> 23u);
    bool _e31 = (_e29 != 0u);
    bool _e32 = (_e30 != 0u);
    uint _e39 = (((_e23 & 8388607u) | (_e31 ? 8388608u : 0u)) << 3u);
    uint _e40 = (((_e24 & 8388607u) | (_e32 ? 8388608u : 0u)) << 3u);
    uint _e41 = (_e31 ? _e29 : 1u);
    uint _e43 = (_e41 - (_e32 ? _e30 : 1u));
    uint _e48 = (_e43 & 31u);
    uint _e59 = ((_e43 < 32u) ? ((_e40 >> _e48) | uint(((_e40 & ((1u << _e48) - 1u)) != 0u))) : uint((_e40 != 0u)));
    uint _e62 = ((_e11 == _e12) ? (_e39 + _e59) : (_e39 - _e59));
    if ((_e62 == 0u)) {
        return (_e11 & _e12);
    }
    bool _e66 = (_e62 >= 134217728u);
    uint _e71 = (1u & 31u);
    uint _e83 = (_e66 ? ((1u < 32u) ? ((_e62 >> _e71) | uint(((_e62 & ((1u << _e71) - 1u)) != 0u))) : uint((_e62 != 0u))) : _e62);
    uint _e85 = (_e41 + uint(_e66));
    uint _e90 = min(((31u - firstbithigh(_e83)) - 5u), (_e85 - 1u));
    uint _e91 = (_e83 << _e90);
    bool _e93 = (_e25 == 0u);
    uint _e100 = ((_e91 >> 3u) + uint((_e93 && ((_e91 & 7u) > 0u))));
    bool _e102 = (_e100 >= 16777216u);
    uint _e104 = (_e102 ? (_e100 >> 1u) : _e100);
    uint _e106 = ((_e85 - _e90) + uint(_e102));
    if ((_e106 >= 255u)) {
        return (_e25 | (_e93 ? 2139095040u : 2139095039u));
    }
    return (_e25 | ((((_e104 >= 8388608u) ? _e106 : 0u) << 23u) | (_e104 & 8388607u)));
}

float2 ZeroValuefloat2() {
    return (float2)0;
}

[numthreads(32, 1, 1)]
void add_round_zero(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    int cursor = (int)0;
    bool local = (bool)0;
    bool local_1 = (bool)0;
    float local_2 = (float)0;
    int directed_cursor = (int)0;
    float2 pair_first = (float2)0;
    float2 pair_second = (float2)0;
    float2 pair_rn = (float2)0;
    float2 pair_rz = (float2)0;
    float2 pair_rd = (float2)0;
    float2 pair_ru = (float2)0;
    float2 value = (float2)0;
    float2 value_1 = (float2)0;
    float2 value_2 = (float2)0;
    float2 value_3 = (float2)0;
    float2 value_4 = (float2)0;
    float2 value_5 = (float2)0;
    float2 value_6 = (float2)0;
    float2 value_7 = (float2)0;

    uint index = (threadIdx.x + (blockIdx.x * 32u));
    if ((index >= 4096u)) {
        return;
    }
    uint base = (4u + (index * 30u));
    uint _e18 = asuint(input.Load(uint((index * 2u))*4));
    float first_2 = asfloat(_e18);
    uint _e26 = asuint(input.Load(uint(((index * 2u) + 1u))*4));
    float second_2 = asfloat(_e26);
    const uint _e30 = _naga_fadd_rz(asuint(first_2), asuint(second_2));
    output.Store(base*4, asuint(asuint(asfloat(_e30))));
    const float _e35 = truncate_value(first_2, second_2);
    output.Store(uint((base + 1u))*4, asuint(asuint(_e35)));
    cursor = int(0);
    int _e45 = cursor;
    cursor = asint(asuint(_e45) + asuint(int(1)));
    uint _e52 = asuint(input.Load(uint(((index * 2u) + uint(_e45)))*4));
    int _e56 = cursor;
    cursor = asint(asuint(_e56) + asuint(int(1)));
    uint _e63 = asuint(input.Load(uint(((index * 2u) + uint(_e56)))*4));
    const float _e65 = truncate_value(asfloat(_e52), asfloat(_e63));
    output.Store(uint((base + 2u))*4, asuint(asuint(_e65)));
    local = false;
    if (false) {
        int _e73 = cursor;
        cursor = asint(asuint(_e73) + asuint(int(1)));
        const uint _e79 = _naga_fadd_rz(asuint(float(_e73)), asuint(first_2));
        const uint _e82 = _naga_fabsf(asuint(asfloat(_e79)));
        local = (_e82 != 0u);
    }
    local_1 = true;
    if (true) {
    } else {
        int _e87 = cursor;
        cursor = asint(asuint(_e87) + asuint(int(1)));
        const uint _e93 = _naga_fadd_rz(asuint(first_2), asuint(float(_e87)));
        const uint _e96 = _naga_fabsf(asuint(asfloat(_e93)));
        local_1 = (_e96 != 0u);
    }
    int _e99 = cursor;
    output.Store(uint((base + 3u))*4, asuint(uint(_e99)));
    const uint _e111 = _naga_fadd_rz(asuint(-(0.0)), asuint(-(0.0)));
    output.Store(uint((base + 4u))*4, asuint(asuint(asfloat(_e111))));
    const uint _e123 = _naga_fadd_rz(asuint(-(0.0)), asuint(0.0));
    output.Store(uint((base + 5u))*4, asuint(asuint(asfloat(_e123))));
    const float _e134 = truncate_value(float(int(1)), float(2u));
    output.Store(uint((base + 6u))*4, asuint(asuint(_e134)));
    const int _e142 = _fadd_rz(true, false);
    output.Store(uint((base + 7u))*4, asuint(uint(_e142)));
    if (true) {
        const uint _e151 = _naga_fadd_rz(asuint(first_2), asuint(second_2));
        local_2 = asfloat(_e151);
    } else {
        int _e154 = cursor;
        cursor = asint(asuint(_e154) + asuint(int(1)));
        const uint _e160 = _naga_fadd_rz(asuint(float(_e154)), asuint(first_2));
        local_2 = asfloat(_e160);
    }
    float _e164 = local_2;
    output.Store(uint((base + 8u))*4, asuint(asuint(_e164)));
    const uint _e172 = _naga_fadd_rn(asuint(first_2), asuint(second_2));
    output.Store(uint((base + 9u))*4, asuint(asuint(asfloat(_e172))));
    directed_cursor = int(0);
    int _e183 = directed_cursor;
    directed_cursor = asint(asuint(_e183) + asuint(int(1)));
    uint _e190 = asuint(input.Load(uint(((index * 2u) + uint(_e183)))*4));
    int _e194 = directed_cursor;
    directed_cursor = asint(asuint(_e194) + asuint(int(1)));
    uint _e201 = asuint(input.Load(uint(((index * 2u) + uint(_e194)))*4));
    const uint _e205 = _naga_fadd_rd(asuint(asfloat(_e190)), asuint(asfloat(_e201)));
    output.Store(uint((base + 10u))*4, asuint(asuint(asfloat(_e205))));
    int _e212 = directed_cursor;
    output.Store(uint((base + 11u))*4, asuint(uint(_e212)));
    directed_cursor = int(0);
    int _e221 = directed_cursor;
    directed_cursor = asint(asuint(_e221) + asuint(int(1)));
    uint _e228 = asuint(input.Load(uint(((index * 2u) + uint(_e221)))*4));
    int _e232 = directed_cursor;
    directed_cursor = asint(asuint(_e232) + asuint(int(1)));
    uint _e239 = asuint(input.Load(uint(((index * 2u) + uint(_e232)))*4));
    const uint _e243 = _naga_fadd_ru(asuint(asfloat(_e228)), asuint(asfloat(_e239)));
    output.Store(uint((base + 12u))*4, asuint(asuint(asfloat(_e243))));
    int _e250 = directed_cursor;
    output.Store(uint((base + 13u))*4, asuint(uint(_e250)));
    directed_cursor = int(0);
    int _e259 = directed_cursor;
    directed_cursor = asint(asuint(_e259) + asuint(int(1)));
    uint _e266 = asuint(input.Load(uint(((index * 2u) + uint(_e259)))*4));
    int _e270 = directed_cursor;
    directed_cursor = asint(asuint(_e270) + asuint(int(1)));
    uint _e277 = asuint(input.Load(uint(((index * 2u) + uint(_e270)))*4));
    const uint _e283 = _naga_fadd_rd(asuint(asfloat(_e266)), (asuint(asfloat(_e277)) ^ 2147483648u));
    output.Store(uint((base + 14u))*4, asuint(asuint(asfloat(_e283))));
    int _e290 = directed_cursor;
    output.Store(uint((base + 15u))*4, asuint(uint(_e290)));
    directed_cursor = int(0);
    int _e299 = directed_cursor;
    directed_cursor = asint(asuint(_e299) + asuint(int(1)));
    uint _e306 = asuint(input.Load(uint(((index * 2u) + uint(_e299)))*4));
    int _e310 = directed_cursor;
    directed_cursor = asint(asuint(_e310) + asuint(int(1)));
    uint _e317 = asuint(input.Load(uint(((index * 2u) + uint(_e310)))*4));
    const uint _e323 = _naga_fadd_ru(asuint(asfloat(_e306)), (asuint(asfloat(_e317)) ^ 2147483648u));
    output.Store(uint((base + 16u))*4, asuint(asuint(asfloat(_e323))));
    int _e330 = directed_cursor;
    output.Store(uint((base + 17u))*4, asuint(uint(_e330)));
    uint other = (index ^ 1u);
    uint _e342 = asuint(input.Load(uint((other * 2u))*4));
    pair_first = float2(first_2, asfloat(_e342));
    uint _e352 = asuint(input.Load(uint(((other * 2u) + 1u))*4));
    pair_second = float2(second_2, asfloat(_e352));
    directed_cursor = int(0);
    float2 _e357 = pair_first;
    value = ZeroValuefloat2();
    value = _e357;
    int _e361 = directed_cursor;
    directed_cursor = asint(asuint(_e361) + asuint(int(1)));
    float2 _e364 = value;
    float2 _e365 = pair_second;
    value_1 = ZeroValuefloat2();
    value_1 = _e365;
    int _e369 = directed_cursor;
    directed_cursor = asint(asuint(_e369) + asuint(int(1)));
    float2 _e372 = value_1;
    const uint _e377 = _naga_fadd_rn(asuint(_e364.x), asuint(_e372.x));
    const uint _e383 = _naga_fadd_rn(asuint(_e364.y), asuint(_e372.y));
    pair_rn = float2(asfloat(_e377), asfloat(_e383));
    float _e388 = pair_rn.x;
    output.Store(uint((base + 18u))*4, asuint(asuint(_e388)));
    float _e395 = pair_rn.y;
    output.Store(uint((base + 19u))*4, asuint(asuint(_e395)));
    int _e401 = directed_cursor;
    output.Store(uint((base + 20u))*4, asuint(uint(_e401)));
    directed_cursor = int(0);
    float2 _e408 = pair_first;
    value_2 = ZeroValuefloat2();
    value_2 = _e408;
    int _e412 = directed_cursor;
    directed_cursor = asint(asuint(_e412) + asuint(int(1)));
    float2 _e415 = value_2;
    float2 _e416 = pair_second;
    value_3 = ZeroValuefloat2();
    value_3 = _e416;
    int _e420 = directed_cursor;
    directed_cursor = asint(asuint(_e420) + asuint(int(1)));
    float2 _e423 = value_3;
    const uint _e428 = _naga_fadd_rz(asuint(_e415.x), asuint(_e423.x));
    const uint _e434 = _naga_fadd_rz(asuint(_e415.y), asuint(_e423.y));
    pair_rz = float2(asfloat(_e428), asfloat(_e434));
    float _e439 = pair_rz.x;
    output.Store(uint((base + 21u))*4, asuint(asuint(_e439)));
    float _e446 = pair_rz.y;
    output.Store(uint((base + 22u))*4, asuint(asuint(_e446)));
    int _e452 = directed_cursor;
    output.Store(uint((base + 23u))*4, asuint(uint(_e452)));
    directed_cursor = int(0);
    float2 _e459 = pair_first;
    value_4 = ZeroValuefloat2();
    value_4 = _e459;
    int _e463 = directed_cursor;
    directed_cursor = asint(asuint(_e463) + asuint(int(1)));
    float2 _e466 = value_4;
    float2 _e467 = pair_second;
    value_5 = ZeroValuefloat2();
    value_5 = _e467;
    int _e471 = directed_cursor;
    directed_cursor = asint(asuint(_e471) + asuint(int(1)));
    float2 _e474 = value_5;
    const uint _e479 = _naga_fadd_rd(asuint(_e466.x), asuint(_e474.x));
    const uint _e485 = _naga_fadd_rd(asuint(_e466.y), asuint(_e474.y));
    pair_rd = float2(asfloat(_e479), asfloat(_e485));
    float _e490 = pair_rd.x;
    output.Store(uint((base + 24u))*4, asuint(asuint(_e490)));
    float _e497 = pair_rd.y;
    output.Store(uint((base + 25u))*4, asuint(asuint(_e497)));
    int _e503 = directed_cursor;
    output.Store(uint((base + 26u))*4, asuint(uint(_e503)));
    directed_cursor = int(0);
    float2 _e510 = pair_first;
    value_6 = ZeroValuefloat2();
    value_6 = _e510;
    int _e514 = directed_cursor;
    directed_cursor = asint(asuint(_e514) + asuint(int(1)));
    float2 _e517 = value_6;
    float2 _e518 = pair_second;
    value_7 = ZeroValuefloat2();
    value_7 = _e518;
    int _e522 = directed_cursor;
    directed_cursor = asint(asuint(_e522) + asuint(int(1)));
    float2 _e525 = value_7;
    const uint _e530 = _naga_fadd_ru(asuint(_e517.x), asuint(_e525.x));
    const uint _e536 = _naga_fadd_ru(asuint(_e517.y), asuint(_e525.y));
    pair_ru = float2(asfloat(_e530), asfloat(_e536));
    float _e541 = pair_ru.x;
    output.Store(uint((base + 27u))*4, asuint(asuint(_e541)));
    float _e548 = pair_ru.y;
    output.Store(uint((base + 28u))*4, asuint(asuint(_e548)));
    int _e554 = directed_cursor;
    output.Store(uint((base + 29u))*4, asuint(uint(_e554)));
}
