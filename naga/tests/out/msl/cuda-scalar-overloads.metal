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

bool classify(
    bool value_1
) {
    return !(value_1);
}

int classify_1(
    int value_2
) {
    return as_type<int>(as_type<uint>(value_2) + as_type<uint>(10));
}

uint classify_2(
    uint value_3
) {
    return value_3 + 20u;
}

float classify_3(
    float value_4
) {
    return (value_4 * 1.5) + 0.5;
}

int naga_f2i32(float value) {
    return static_cast<int>(metal::clamp(value, -2147483600.0, 2147483500.0));
}

int rank(
    int left,
    float right
) {
    return as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(left) * as_type<uint>(10))) + as_type<uint>(naga_f2i32(right)));
}

int rank_1(
    float left_1,
    int right_1
) {
    return as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(100) + as_type<uint>(as_type<int>(as_type<uint>(naga_f2i32(left_1)) * as_type<uint>(10))))) + as_type<uint>(right_1));
}

int pair(
    float left_2,
    int right_2
) {
    return as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(naga_f2i32(left_2)) * as_type<uint>(10))) + as_type<uint>(right_2));
}

int promote(
    uint left_3,
    float right_3
) {
    return as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(200) + as_type<uint>(static_cast<int>(left_3)))) + as_type<uint>(naga_f2i32(right_3)));
}

void touch(
    bool stop,
    int value_5
) {
    int value_6 = {};
    value_6 = value_5;
    if (stop) {
        return;
    }
    int _e3 = value_6;
    int _e4 = classify_1(_e3);
    value_6 = _e4;
    return;
}

int touch_1(
    int value_7
) {
    int _e1 = classify_1(value_7);
    return as_type<int>(as_type<uint>(_e1) + as_type<uint>(3));
}

int stage(
    int value_8
) {
    return as_type<int>(as_type<uint>(value_8) + as_type<uint>(2));
}

int frozen(
    float value_9
) {
    int _e2 = stage(naga_f2i32(value_9));
    return _e2;
}

int stage_1(
    float value_10
) {
    return as_type<int>(as_type<uint>(naga_f2i32(value_10)) + as_type<uint>(100));
}
uint naga_mod(uint lhs, uint rhs) {
    return lhs % metal::select(rhs, 1u, rhs == 0u);
}


struct scalar_overloadsInput {
};
kernel void scalar_overloads(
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
    int nested = {};
    int argument = {};
    int captured = {};
    uint n_1 = n.value;
    uint i = (blockIdx.x * 64u) + threadIdx.x;
    if (i < n_1) {
        base = i * 13u;
        int _e16 = input[i];
        value = _e16;
        choose = naga_mod(i, 2u) == 0u;
        bool _e23 = choose;
        bool _e24 = classify(_e23);
        uint _e25 = base;
        out[_e25] = static_cast<int>(_e24);
        int _e29 = value;
        int _e30 = classify_1(_e29);
        uint _e31 = base;
        out[static_cast<uint>(_e31 + 1u)] = _e30;
        int _e36 = value;
        uint _e40 = classify_2(static_cast<uint>(as_type<int>(as_type<uint>(_e36) + as_type<uint>(16))));
        uint _e41 = base;
        out[static_cast<uint>(_e41 + 2u)] = static_cast<int>(_e40);
        int _e47 = value;
        float _e49 = classify_3(static_cast<float>(_e47));
        uint _e50 = base;
        out[static_cast<uint>(_e50 + 3u)] = naga_f2i32(_e49);
        bool _e56 = choose;
        int _e57 = value;
        int _e62 = rank(static_cast<int>(_e56), static_cast<float>(_e57) + 0.5);
        uint _e63 = base;
        out[static_cast<uint>(_e63 + 4u)] = _e62;
        int _e68 = value;
        bool _e72 = choose;
        int _e74 = rank_1(static_cast<float>(_e68) + 0.5, static_cast<int>(_e72));
        uint _e75 = base;
        out[static_cast<uint>(_e75 + 5u)] = _e74;
        int _e80 = value;
        int _e84 = value;
        int _e86 = promote(static_cast<uint>(as_type<int>(as_type<uint>(_e80) + as_type<uint>(16))), static_cast<float>(_e84));
        uint _e87 = base;
        out[static_cast<uint>(_e87 + 6u)] = _e86;
        int _e92 = value;
        effect = _e92;
        bool _e94 = choose;
        int _e95 = effect;
        effect = as_type<int>(as_type<uint>(_e95) + as_type<uint>(1));
        touch(_e94, _e95);
        int _e98 = effect;
        uint _e99 = base;
        out[static_cast<uint>(_e99 + 7u)] = _e98;
        int _e104 = effect;
        int _e105 = touch_1(_e104);
        uint _e106 = base;
        out[static_cast<uint>(_e106 + 8u)] = _e105;
        int _e111 = value;
        int _e115 = frozen(static_cast<float>(_e111) + 0.75);
        uint _e116 = base;
        out[static_cast<uint>(_e116 + 9u)] = _e115;
        int _e121 = value;
        int _e125 = stage_1(static_cast<float>(_e121) + 0.75);
        uint _e126 = base;
        out[static_cast<uint>(_e126 + 10u)] = _e125;
        int _e131 = effect;
        effect = as_type<int>(as_type<uint>(_e131) + as_type<uint>(1));
        int _e134 = classify_1(_e131);
        int _e135 = touch_1(_e134);
        nested = _e135;
        int _e137 = nested;
        int _e140 = effect;
        uint _e142 = base;
        out[static_cast<uint>(_e142 + 11u)] = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e137) * as_type<uint>(10))) + as_type<uint>(_e140));
        int _e147 = value;
        argument = as_type<int>(as_type<uint>(_e147) + as_type<uint>(8));
        int _e151 = argument;
        int _e152 = argument;
        argument = as_type<int>(as_type<uint>(_e152) + as_type<uint>(1));
        int _e156 = pair(static_cast<float>(_e151), _e152);
        captured = _e156;
        int _e158 = captured;
        int _e161 = argument;
        uint _e163 = base;
        out[static_cast<uint>(_e163 + 12u)] = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e158) * as_type<uint>(100))) + as_type<uint>(_e161));
    }
}
