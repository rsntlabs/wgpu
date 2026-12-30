// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

struct type_1 {
    int inner[2];
};
struct Record_cuda_record_0_ {
    int value;
    type_1 history;
};
typedef metal::int2 type_4[1];
typedef uint type_6[1];

metal::int2 operator_u002b(
    metal::int2 value
) {
    metal::int2 value_1 = {};
    value_1 = value;
    int _e3 = value_1.x;
    int _e5 = value_1.y;
    return metal::int2(_e3, _e5);
}

int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}

metal::int2 operator_u002d(
    metal::int2 value_2
) {
    metal::int2 value_3 = {};
    value_3 = value_2;
    int _e3 = value_3.x;
    int _e6 = value_3.y;
    return metal::int2(naga_neg(_e3), naga_neg(_e6));
}

metal::int2 operator_u007e(
    metal::int2 value_4
) {
    metal::int2 value_5 = {};
    value_5 = value_4;
    int _e3 = value_5.x;
    int _e6 = value_5.y;
    return metal::int2(~(_e3), ~(_e6));
}

bool operator_u0021_(
    metal::int2 value_6
) {
    metal::int2 value_7 = {};
    bool local_1 = {};
    value_7 = value_6;
    int _e4 = value_7.x;
    bool _e5 = _e4 == 0;
    local_1 = _e5;
    if (_e5) {
        int _e9 = value_7.y;
        local_1 = _e9 == 0;
    }
    bool _e11 = local_1;
    return _e11;
}

int operator_u002a(
    metal::int2 value_8
) {
    metal::int2 value_9 = {};
    value_9 = value_8;
    int _e4 = value_9.x;
    int _e7 = value_9.y;
    return as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e4) * as_type<uint>(10))) + as_type<uint>(_e7));
}

metal::int2 operator_u0026_(
    metal::int2 value_10
) {
    metal::int2 value_11 = {};
    value_11 = value_10;
    int _e3 = value_11.y;
    int _e5 = value_11.x;
    return metal::int2(_e3, _e5);
}

metal::int2 operator_u002b_1(
    metal::int2 left_1,
    metal::int2 right_1
) {
    metal::int2 left_2 = {};
    metal::int2 right_2 = {};
    left_2 = left_1;
    right_2 = right_1;
    int _e6 = left_2.x;
    int _e7 = right_2.x;
    int _e11 = left_2.y;
    int _e12 = right_2.y;
    return metal::int2(as_type<int>(as_type<uint>(_e6) + as_type<uint>(_e7)), as_type<int>(as_type<uint>(_e11) + as_type<uint>(_e12)));
}

metal::int2 operator_u002d_1(
    metal::int2 left_3,
    metal::int2 right_3
) {
    metal::int2 left_4 = {};
    metal::int2 right_4 = {};
    left_4 = left_3;
    right_4 = right_3;
    int _e6 = left_4.x;
    int _e7 = right_4.x;
    int _e11 = left_4.y;
    int _e12 = right_4.y;
    return metal::int2(as_type<int>(as_type<uint>(_e6) - as_type<uint>(_e7)), as_type<int>(as_type<uint>(_e11) - as_type<uint>(_e12)));
}

metal::int2 operator_u002a_1(
    metal::int2 left_5,
    metal::int2 right_5
) {
    metal::int2 left_6 = {};
    metal::int2 right_6 = {};
    left_6 = left_5;
    right_6 = right_5;
    int _e6 = left_6.x;
    int _e7 = right_6.x;
    int _e11 = left_6.y;
    int _e12 = right_6.y;
    return metal::int2(as_type<int>(as_type<uint>(_e6) * as_type<uint>(_e7)), as_type<int>(as_type<uint>(_e11) * as_type<uint>(_e12)));
}

int naga_div(int lhs, int rhs) {
    return lhs / metal::select(rhs, 1, (lhs == (-2147483647 - 1) & rhs == -1) | (rhs == 0));
}

metal::int2 operator_u002f(
    metal::int2 left_7,
    metal::int2 right_7
) {
    metal::int2 left_8 = {};
    metal::int2 right_8 = {};
    left_8 = left_7;
    right_8 = right_7;
    int _e6 = left_8.x;
    int _e7 = right_8.x;
    int _e11 = left_8.y;
    int _e12 = right_8.y;
    return metal::int2(naga_div(_e6, _e7), naga_div(_e11, _e12));
}

int naga_mod(int lhs, int rhs) {
    int divisor = metal::select(rhs, 1, (lhs == (-2147483647 - 1) & rhs == -1) | (rhs == 0));
    return lhs - (lhs / divisor) * divisor;
}

metal::int2 operator_u0025_(
    metal::int2 left_9,
    metal::int2 right_9
) {
    metal::int2 left_10 = {};
    metal::int2 right_10 = {};
    left_10 = left_9;
    right_10 = right_9;
    int _e6 = left_10.x;
    int _e7 = right_10.x;
    int _e11 = left_10.y;
    int _e12 = right_10.y;
    return metal::int2(naga_mod(_e6, _e7), naga_mod(_e11, _e12));
}

metal::int2 operator_u0026_1(
    metal::int2 left_11,
    metal::int2 right_11
) {
    metal::int2 left_12 = {};
    metal::int2 right_12 = {};
    left_12 = left_11;
    right_12 = right_11;
    int _e6 = left_12.x;
    int _e7 = right_12.x;
    int _e11 = left_12.y;
    int _e12 = right_12.y;
    return metal::int2(_e6 & _e7, _e11 & _e12);
}

metal::int2 operator_u007c(
    metal::int2 left_13,
    metal::int2 right_13
) {
    metal::int2 left_14 = {};
    metal::int2 right_14 = {};
    left_14 = left_13;
    right_14 = right_13;
    int _e6 = left_14.x;
    int _e7 = right_14.x;
    int _e11 = left_14.y;
    int _e12 = right_14.y;
    return metal::int2(_e6 | _e7, _e11 | _e12);
}

metal::int2 operator_u005e(
    metal::int2 left_15,
    metal::int2 right_15
) {
    metal::int2 left_16 = {};
    metal::int2 right_16 = {};
    left_16 = left_15;
    right_16 = right_15;
    int _e6 = left_16.x;
    int _e7 = right_16.x;
    int _e11 = left_16.y;
    int _e12 = right_16.y;
    return metal::int2(_e6 ^ _e7, _e11 ^ _e12);
}

metal::int2 operator_(
    metal::int2 left_17,
    metal::int2 right_17
) {
    metal::int2 left_18 = {};
    metal::int2 right_18 = {};
    left_18 = left_17;
    right_18 = right_17;
    int _e5 = left_18.x;
    int _e7 = right_18.x;
    int _e11 = left_18.y;
    int _e13 = right_18.y;
    return metal::int2(_e5 << static_cast<uint>(_e7), _e11 << static_cast<uint>(_e13));
}

metal::int2 operator_1(
    metal::int2 left_19,
    metal::int2 right_19
) {
    metal::int2 left_20 = {};
    metal::int2 right_20 = {};
    left_20 = left_19;
    right_20 = right_19;
    int _e5 = left_20.x;
    int _e7 = right_20.x;
    int _e11 = left_20.y;
    int _e13 = right_20.y;
    return metal::int2(_e5 >> static_cast<uint>(_e7), _e11 >> static_cast<uint>(_e13));
}

Record_cuda_record_0_ operator_u002a_2(
    Record_cuda_record_0_ value_12
) {
    Record_cuda_record_0_ value_13 = {};
    value_13 = value_12;
    int _e3 = value_13.value;
    value_13.value = as_type<int>(as_type<uint>(_e3) + as_type<uint>(1));
    Record_cuda_record_0_ _e6 = value_13;
    return _e6;
}

int operator_u0026_2(
    Record_cuda_record_0_ value_14
) {
    Record_cuda_record_0_ value_15 = {};
    value_15 = value_14;
    int _e3 = value_15.value;
    return _e3;
}

Record_cuda_record_0_ operator_u002d_2(
    Record_cuda_record_0_ value_16
) {
    Record_cuda_record_0_ value_17 = {};
    value_17 = value_16;
    int _e4 = value_17.value;
    value_17.value = naga_neg(_e4);
    Record_cuda_record_0_ _e6 = value_17;
    return _e6;
}

Record_cuda_record_0_ operator_u002a_3(
    Record_cuda_record_0_ value_18,
    int factor
) {
    Record_cuda_record_0_ value_19 = {};
    value_19 = value_18;
    int _e4 = value_19.value;
    value_19.value = as_type<int>(as_type<uint>(_e4) * as_type<uint>(factor));
    int _e9 = value_19.history.inner[1];
    value_19.history.inner[1] = as_type<int>(as_type<uint>(_e9) + as_type<uint>(factor));
    Record_cuda_record_0_ _e11 = value_19;
    return _e11;
}

struct operator_functionsInput {
};
kernel void operator_functions(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_4 const& input [[user(fake0)]]
, device type_6& out [[user(fake0)]]
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    metal::int2 left = {};
    metal::int2 right = {};
    Record_cuda_record_0_ original = {};
    Record_cuda_record_0_ scaled = {};
    Record_cuda_record_0_ local = {};
    uint base = threadIdx.x * 36u;
    metal::int2 _e8 = input[static_cast<uint>(threadIdx.x)];
    left = _e8;
    right = metal::int2(3, 2);
    metal::int2 _e14 = left;
    metal::int2 _e15 = operator_u002b(_e14);
    out[static_cast<uint>(base + 0u)] = static_cast<uint>(_e15.x);
    metal::int2 _e23 = left;
    metal::int2 _e24 = operator_u002d(_e23);
    out[static_cast<uint>(base + 1u)] = static_cast<uint>(_e24.y);
    metal::int2 _e31 = left;
    metal::int2 _e32 = operator_u007e(_e31);
    out[static_cast<uint>(base + 2u)] = static_cast<uint>(_e32.x);
    metal::int2 _e39 = left;
    bool _e40 = operator_u0021_(_e39);
    out[static_cast<uint>(base + 3u)] = static_cast<uint>(_e40);
    metal::int2 _e46 = left;
    int _e47 = operator_u002a(_e46);
    out[static_cast<uint>(base + 4u)] = static_cast<uint>(_e47);
    metal::int2 _e53 = left;
    metal::int2 _e54 = operator_u0026_(_e53);
    out[static_cast<uint>(base + 5u)] = static_cast<uint>(_e54.x);
    metal::int2 _e61 = left;
    metal::int2 _e62 = right;
    metal::int2 _e63 = operator_u002b_1(_e61, _e62);
    out[static_cast<uint>(base + 6u)] = static_cast<uint>(_e63.x);
    metal::int2 _e70 = left;
    metal::int2 _e71 = right;
    metal::int2 _e72 = operator_u002d_1(_e70, _e71);
    out[static_cast<uint>(base + 7u)] = static_cast<uint>(_e72.y);
    metal::int2 _e79 = left;
    metal::int2 _e80 = right;
    metal::int2 _e81 = operator_u002a_1(_e79, _e80);
    out[static_cast<uint>(base + 8u)] = static_cast<uint>(_e81.x);
    metal::int2 _e88 = left;
    metal::int2 _e89 = right;
    metal::int2 _e90 = operator_u002f(_e88, _e89);
    out[static_cast<uint>(base + 9u)] = static_cast<uint>(_e90.y);
    metal::int2 _e97 = left;
    metal::int2 _e98 = right;
    metal::int2 _e99 = operator_u0025_(_e97, _e98);
    out[static_cast<uint>(base + 10u)] = static_cast<uint>(_e99.y);
    metal::int2 _e106 = left;
    metal::int2 _e107 = right;
    metal::int2 _e108 = operator_u0026_1(_e106, _e107);
    out[static_cast<uint>(base + 11u)] = static_cast<uint>(_e108.x);
    metal::int2 _e115 = left;
    metal::int2 _e116 = right;
    metal::int2 _e117 = operator_u007c(_e115, _e116);
    out[static_cast<uint>(base + 12u)] = static_cast<uint>(_e117.y);
    metal::int2 _e124 = left;
    metal::int2 _e125 = right;
    metal::int2 _e126 = operator_u005e(_e124, _e125);
    out[static_cast<uint>(base + 13u)] = static_cast<uint>(_e126.x);
    metal::int2 _e133 = left;
    metal::int2 _e134 = right;
    metal::int2 _e135 = operator_(_e133, _e134);
    out[static_cast<uint>(base + 14u)] = static_cast<uint>(_e135.x);
    metal::int2 _e142 = left;
    metal::int2 _e143 = right;
    metal::int2 _e144 = operator_1(_e142, _e143);
    out[static_cast<uint>(base + 15u)] = static_cast<uint>(_e144.y);
    metal::int2 _e151 = left;
    metal::int2 _e152 = operator_u002b(_e151);
    out[static_cast<uint>(base + 16u)] = static_cast<uint>(_e152.y);
    metal::int2 _e159 = left;
    metal::int2 _e160 = right;
    metal::int2 _e161 = operator_u002d_1(_e159, _e160);
    out[static_cast<uint>(base + 17u)] = static_cast<uint>(_e161.x);
    metal::int2 _e168 = left;
    int _e169 = operator_u002a(_e168);
    out[static_cast<uint>(base + 18u)] = static_cast<uint>(_e169);
    metal::int2 _e175 = left;
    metal::int2 _e176 = right;
    metal::int2 _e177 = operator_u0026_1(_e175, _e176);
    out[static_cast<uint>(base + 19u)] = static_cast<uint>(_e177.y);
    metal::int2 _e184 = left;
    metal::int2 _e185 = operator_u0026_(_e184);
    int _e186 = operator_u002a(_e185);
    out[static_cast<uint>(base + 20u)] = static_cast<uint>(_e186);
    metal::int2 _e192 = left;
    metal::int2 _e193 = operator_u0026_(_e192);
    metal::int2 _e194 = operator_u0026_(_e193);
    out[static_cast<uint>(base + 21u)] = static_cast<uint>(_e194.x);
    metal::int2 _e201 = left;
    metal::int2 _e202 = right;
    metal::int2 _e203 = right;
    metal::int2 _e204 = operator_u002a_1(_e202, _e203);
    metal::int2 _e205 = operator_u002b_1(_e201, _e204);
    out[static_cast<uint>(base + 22u)] = static_cast<uint>(_e205.x);
    metal::int2 _e212 = left;
    metal::int2 _e213 = right;
    metal::int2 _e217 = operator_u002b_1(_e213, metal::int2(1, 1));
    metal::int2 _e218 = operator_(_e212, _e217);
    out[static_cast<uint>(base + 23u)] = static_cast<uint>(_e218.x);
    metal::int2 _e225 = left;
    metal::int2 _e226 = right;
    metal::int2 _e230 = operator_u0026_1(_e226, metal::int2(1, 1));
    metal::int2 _e231 = operator_u007c(_e225, _e230);
    out[static_cast<uint>(base + 24u)] = static_cast<uint>(_e231.y);
    metal::int2 _e238 = left;
    metal::int2 _e239 = right;
    metal::int2 _e240 = operator_u002d_1(_e238, _e239);
    metal::int2 _e241 = right;
    metal::int2 _e242 = operator_u002d_1(_e240, _e241);
    out[static_cast<uint>(base + 25u)] = static_cast<uint>(_e242.x);
    original.value = 9;
    original.history.inner[0] = 1;
    original.history.inner[1] = 2;
    Record_cuda_record_0_ _e257 = original;
    Record_cuda_record_0_ _e259 = operator_u002a_3(_e257, 3);
    scaled = _e259;
    local.value = 9;
    local.history.inner[0] = 1;
    local.history.inner[1] = 2;
    Record_cuda_record_0_ _e269 = local;
    int _e270 = operator_u0026_2(_e269);
    out[static_cast<uint>(base + 26u)] = static_cast<uint>(_e270);
    Record_cuda_record_0_ _e276 = original;
    Record_cuda_record_0_ _e277 = operator_u002a_2(_e276);
    int _e278 = operator_u0026_2(_e277);
    out[static_cast<uint>(base + 27u)] = static_cast<uint>(_e278);
    int _e285 = scaled.value;
    out[static_cast<uint>(base + 28u)] = static_cast<uint>(_e285);
    int _e294 = scaled.history.inner[1];
    out[static_cast<uint>(base + 29u)] = static_cast<uint>(_e294);
    int _e301 = original.value;
    out[static_cast<uint>(base + 30u)] = static_cast<uint>(_e301);
    int _e310 = original.history.inner[1];
    out[static_cast<uint>(base + 31u)] = static_cast<uint>(_e310);
    Record_cuda_record_0_ _e316 = original;
    Record_cuda_record_0_ _e317 = operator_u002d_2(_e316);
    out[static_cast<uint>(base + 32u)] = static_cast<uint>(_e317.value);
    Record_cuda_record_0_ _e324 = original;
    Record_cuda_record_0_ _e326 = operator_u002a_3(_e324, 2);
    out[static_cast<uint>(base + 33u)] = static_cast<uint>(_e326.value);
    Record_cuda_record_0_ _e333 = original;
    Record_cuda_record_0_ _e334 = operator_u002a_2(_e333);
    int _e335 = operator_u0026_2(_e334);
    out[static_cast<uint>(base + 34u)] = static_cast<uint>(_e335);
    bool _e344 = operator_u0021_(metal::int2(0, 0));
    out[static_cast<uint>(base + 35u)] = static_cast<uint>(_e344);
}
