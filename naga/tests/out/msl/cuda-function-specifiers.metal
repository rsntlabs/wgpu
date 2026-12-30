// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef int type_4[1];
struct type_5 {
    uint value;
    char _pad1[12];
};

int increment(
    int value_1
) {
    int value_2 = {};
    value_2 = value_1;
    int _e3 = value_2;
    value_2 = as_type<int>(as_type<uint>(_e3) + as_type<uint>(2));
    int _e5 = value_2;
    return _e5;
}

int twice(
    int value_3
) {
    int _e1 = increment(value_3);
    return as_type<int>(as_type<uint>(_e1) * as_type<uint>(2));
}

int advance(
    int value_4
) {
    int _e1 = twice(value_4);
    return as_type<int>(as_type<uint>(_e1) + as_type<uint>(1));
}

int retreat(
    int value_5
) {
    return as_type<int>(as_type<uint>(value_5) - as_type<uint>(3));
}

float scaled(
    float value_6
) {
    return (value_6 * 1.5) + 0.5;
}

bool differs(
    int value_7,
    int other
) {
    return value_7 != other;
}

void consume(
    bool stop,
    int value_8
) {
    int value_9 = {};
    value_9 = value_8;
    if (stop) {
        return;
    }
    int _e3 = value_9;
    int _e4 = advance(_e3);
    value_9 = _e4;
    return;
}

void forward(
    bool stop_1,
    int value_10
) {
    int _e2 = retreat(value_10);
    consume(stop_1, _e2);
    return;
}

uint plus_one(
    uint value_11
) {
    return value_11 + 1u;
}
uint naga_mod(uint lhs, uint rhs) {
    return lhs % metal::select(rhs, 1u, rhs == 0u);
}

int naga_f2i32(float value) {
    return static_cast<int>(metal::clamp(value, -2147483600.0, 2147483500.0));
}


struct function_specifiersInput {
};
kernel void function_specifiers(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_4& out [[user(fake0)]]
, device type_4 const& input [[user(fake0)]]
, constant type_5& n [[user(fake0)]]
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    uint base = {};
    int value = {};
    bool choose = {};
    int effect = {};
    uint n_1 = n.value;
    uint i = (blockIdx.x * 64u) + threadIdx.x;
    if (i < n_1) {
        base = i * 12u;
        int _e16 = input[i];
        value = _e16;
        choose = naga_mod(i, 2u) == 0u;
        int _e23 = value;
        int _e24 = increment(_e23);
        uint _e25 = base;
        out[_e25] = _e24;
        int _e28 = value;
        int _e29 = twice(_e28);
        uint _e30 = base;
        out[static_cast<uint>(_e30 + 1u)] = _e29;
        int _e35 = value;
        int _e36 = advance(_e35);
        uint _e37 = base;
        out[static_cast<uint>(_e37 + 2u)] = _e36;
        int _e42 = value;
        int _e43 = retreat(_e42);
        uint _e44 = base;
        out[static_cast<uint>(_e44 + 3u)] = _e43;
        int _e49 = value;
        float _e51 = scaled(static_cast<float>(_e49));
        uint _e52 = base;
        out[static_cast<uint>(_e52 + 4u)] = naga_f2i32(_e51);
        int _e58 = value;
        int _e60 = input[i];
        bool _e61 = differs(_e58, _e60);
        uint _e62 = base;
        out[static_cast<uint>(_e62 + 5u)] = static_cast<int>(_e61);
        int _e68 = value;
        effect = _e68;
        bool _e70 = choose;
        int _e71 = effect;
        effect = as_type<int>(as_type<uint>(_e71) + as_type<uint>(1));
        consume(_e70, _e71);
        int _e74 = effect;
        uint _e75 = base;
        out[static_cast<uint>(_e75 + 6u)] = _e74;
        bool _e80 = choose;
        int _e82 = effect;
        effect = as_type<int>(as_type<uint>(_e82) + as_type<uint>(1));
        forward(!(_e80), _e82);
        int _e85 = effect;
        uint _e86 = base;
        out[static_cast<uint>(_e86 + 7u)] = _e85;
        int _e91 = effect;
        int _e92 = advance(_e91);
        uint _e93 = base;
        out[static_cast<uint>(_e93 + 8u)] = _e92;
        int _e98 = effect;
        uint _e102 = plus_one(static_cast<uint>(as_type<int>(as_type<uint>(_e98) + as_type<uint>(16))));
        uint _e103 = base;
        out[static_cast<uint>(_e103 + 9u)] = static_cast<int>(_e102);
        int _e109 = effect;
        int _e111 = input[i];
        bool _e112 = differs(_e109, _e111);
        uint _e113 = base;
        out[static_cast<uint>(_e113 + 10u)] = static_cast<int>(_e112);
        int _e119 = effect;
        uint _e120 = base;
        out[static_cast<uint>(_e120 + 11u)] = _e119;
    }
}
