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

int step(
    int value_1
) {
    int value_2 = {};
    value_2 = value_1;
    int _e3 = value_2;
    value_2 = as_type<int>(as_type<uint>(_e3) + as_type<uint>(3));
    int _e5 = value_2;
    return _e5;
}

int doubled(
    int value_3
) {
    int _e1 = step(value_3);
    return as_type<int>(as_type<uint>(_e1) * as_type<uint>(2));
}

uint advance(
    uint value_4
) {
    return value_4 + 5u;
}

uint retreat(
    uint value_5
) {
    return value_5 - 2u;
}

float scale(
    float value_6,
    int bias
) {
    return (value_6 * 2.0) + static_cast<float>(bias);
}

bool same(
    int left,
    int right
) {
    return left == right;
}

void consume(
    bool stop,
    int value_7
) {
    int value_8 = {};
    value_8 = value_7;
    if (stop) {
        return;
    }
    int _e3 = value_8;
    int _e4 = doubled(_e3);
    value_8 = _e4;
    return;
}

void forward(
    bool stop_1,
    int value_9
) {
    int _e2 = step(value_9);
    consume(stop_1, _e2);
    return;
}

int device_only(
    int value_10
) {
    int _e1 = step(value_10);
    return as_type<int>(as_type<uint>(_e1) + as_type<uint>(1));
}
int naga_f2i32(float value) {
    return static_cast<int>(metal::clamp(value, -2147483600.0, 2147483500.0));
}

uint naga_mod(uint lhs, uint rhs) {
    return lhs % metal::select(rhs, 1u, rhs == 0u);
}


struct dual_executionInput {
};
kernel void dual_execution(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_4& out [[user(fake0)]]
, device type_4 const& input [[user(fake0)]]
, constant type_5& n [[user(fake0)]]
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    uint base = {};
    int value = {};
    uint n_1 = n.value;
    uint i = (blockIdx.x * 64u) + threadIdx.x;
    if (i < n_1) {
        base = i * 12u;
        int _e16 = input[i];
        value = _e16;
        int _e18 = value;
        int _e19 = step(_e18);
        uint _e20 = base;
        out[_e20] = _e19;
        int _e23 = value;
        uint _e24 = base;
        out[static_cast<uint>(_e24 + 1u)] = _e23;
        int _e29 = value;
        int _e30 = doubled(_e29);
        uint _e31 = base;
        out[static_cast<uint>(_e31 + 2u)] = _e30;
        int _e36 = value;
        uint _e38 = advance(static_cast<uint>(_e36));
        uint _e39 = base;
        out[static_cast<uint>(_e39 + 3u)] = static_cast<int>(_e38);
        int _e45 = value;
        uint _e47 = retreat(static_cast<uint>(_e45));
        uint _e48 = base;
        out[static_cast<uint>(_e48 + 4u)] = static_cast<int>(_e47);
        int _e54 = value;
        float _e57 = scale(static_cast<float>(_e54), 4);
        uint _e58 = base;
        out[static_cast<uint>(_e58 + 5u)] = naga_f2i32(_e57);
        int _e64 = value;
        int _e66 = input[i];
        bool _e67 = same(_e64, _e66);
        uint _e68 = base;
        out[static_cast<uint>(_e68 + 6u)] = static_cast<int>(_e67);
        int _e78 = value;
        value = as_type<int>(as_type<uint>(_e78) + as_type<uint>(1));
        consume(naga_mod(i, 2u) == 0u, _e78);
        int _e81 = value;
        uint _e82 = base;
        out[static_cast<uint>(_e82 + 7u)] = _e81;
        int _e91 = value;
        value = as_type<int>(as_type<uint>(_e91) + as_type<uint>(1));
        forward(naga_mod(i, 2u) != 0u, _e91);
        int _e94 = value;
        uint _e95 = base;
        out[static_cast<uint>(_e95 + 8u)] = _e94;
        int _e100 = value;
        int _e102 = input[i];
        bool _e103 = same(_e100, _e102);
        uint _e104 = base;
        out[static_cast<uint>(_e104 + 9u)] = static_cast<int>(_e103);
        int _e110 = value;
        int _e111 = step(_e110);
        int _e112 = device_only(_e111);
        uint _e113 = base;
        out[static_cast<uint>(_e113 + 10u)] = _e112;
        int _e118 = value;
        uint _e119 = base;
        out[static_cast<uint>(_e119 + 11u)] = _e118;
    }
}
