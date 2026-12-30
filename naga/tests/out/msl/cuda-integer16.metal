// language: metal2.4
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
    uint size2;
};

struct Record_cuda_record_0_ {
    short signed_value;
    ushort unsigned_value;
    uint wide;
    short tail;
    ushort tag;
};
typedef Record_cuda_record_0_ type_4[1];
typedef uint type_5[1];
struct type_6 {
    ushort value;
    char _pad1[14];
};

int promoted(
    int value
) {
    return 31;
}

int exact(
    short value_1
) {
    return 41;
}

int exact_1(
    ushort value_2
) {
    return 43;
}

short identity_short(
    short value_3
) {
    return value_3;
}

ushort identity_unsigned_u0020_short(
    ushort value_4
) {
    return value_4;
}

int signed_type_u002d_1_(
) {
    int _e1 = exact(static_cast<short>(-1));
    return _e1;
}

int unsigned_type_65535u(
) {
    int _e1 = exact_1(static_cast<ushort>(65535));
    return _e1;
}
int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}

int naga_div(int lhs, int rhs) {
    return lhs / metal::select(rhs, 1, (lhs == (-2147483647 - 1) & rhs == -1) | (rhs == 0));
}

short naga_f2i16(float value) {
    return static_cast<short>(metal::clamp(value, -32768.0, 32767.0));
}

ushort naga_f2u16(float value) {
    return static_cast<ushort>(metal::clamp(value, 0.0, 65535.0));
}


struct integer16_Input {
};
[[max_total_threads_per_threadgroup(4)]] kernel void integer16_(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_4 const& input [[buffer(0)]]
, device type_4& output [[buffer(1)]]
, device type_5& observations [[buffer(2)]]
, constant type_6& count [[buffer(3)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(4)]]
) {
    Record_cuda_record_0_ original = {};
    Record_cuda_record_0_ result = {};
    short signed_value = {};
    ushort unsigned_value = {};
    uint local = {};
    short local_1 = {};
    ushort count_1 = count.value;
    uint index = (blockIdx.x * 4u) + threadIdx.x;
    if (index >= static_cast<uint>(count_1)) {
        return;
    }
    Record_cuda_record_0_ _e14 = input[index];
    original = _e14;
    Record_cuda_record_0_ _e16 = original;
    result = _e16;
    ushort _e20 = original.unsigned_value;
    ushort _e22 = original.unsigned_value;
    int promoted_sum = as_type<int>(as_type<uint>(static_cast<int>(_e20)) + as_type<uint>(static_cast<int>(_e22)));
    short _e26 = original.signed_value;
    short _e27 = identity_short(_e26);
    signed_value = _e27;
    ushort _e30 = original.unsigned_value;
    ushort _e31 = identity_unsigned_u0020_short(_e30);
    unsigned_value = _e31;
    short _e33 = signed_value;
    signed_value = static_cast<short>(as_type<int>(as_type<uint>(static_cast<int>(_e33)) + as_type<uint>(3)));
    short _e41 = signed_value;
    signed_value = static_cast<short>(naga_div(static_cast<int>(_e41), static_cast<int>(static_cast<short>(naga_neg(1)))));
    ushort _e48 = unsigned_value;
    unsigned_value = static_cast<ushort>(as_type<int>(as_type<uint>(static_cast<int>(_e48)) + as_type<uint>(static_cast<int>(static_cast<ushort>(1)))));
    ushort _e53 = unsigned_value;
    local = static_cast<uint>(1);
    uint _e58 = local;
    unsigned_value = static_cast<ushort>(static_cast<int>(_e53) << _e58);
    short _e61 = signed_value;
    result.signed_value = naga_f2i16(static_cast<float>(_e61));
    ushort _e65 = unsigned_value;
    result.unsigned_value = naga_f2u16(static_cast<float>(_e65));
    result.wide = static_cast<uint>(promoted_sum);
    short _e72 = original.tail;
    result.tail = static_cast<short>(~(static_cast<int>(_e72)));
    ushort _e78 = original.tag;
    result.tag = static_cast<ushort>(as_type<int>(as_type<uint>(static_cast<int>(_e78)) + as_type<uint>(1)));
    Record_cuda_record_0_ _e84 = result;
    output[index] = _e84;
    uint base = index * 16u;
    observations[base] = static_cast<uint>(promoted_sum);
    ushort _e93 = original.unsigned_value;
    int _e95 = promoted(static_cast<int>(_e93));
    observations[static_cast<uint>(base + 1u)] = static_cast<uint>(_e95);
    short _e102 = original.signed_value;
    int _e103 = exact(_e102);
    observations[static_cast<uint>(base + 2u)] = static_cast<uint>(_e103);
    ushort _e110 = original.unsigned_value;
    int _e111 = exact_1(_e110);
    observations[static_cast<uint>(base + 3u)] = static_cast<uint>(_e111);
    int _e117 = signed_type_u002d_1_();
    observations[static_cast<uint>(base + 4u)] = static_cast<uint>(_e117);
    int _e123 = unsigned_type_65535u();
    observations[static_cast<uint>(base + 5u)] = static_cast<uint>(_e123);
    ushort _e130 = original.unsigned_value;
    observations[static_cast<uint>(base + 6u)] = static_cast<uint>(static_cast<int>(_e130));
    ushort _e138 = original.unsigned_value;
    observations[static_cast<uint>(base + 7u)] = static_cast<uint>(naga_neg(static_cast<int>(_e138)));
    ushort _e147 = original.unsigned_value;
    observations[static_cast<uint>(base + 8u)] = static_cast<uint>(~(static_cast<int>(_e147)));
    observations[static_cast<uint>(base + 9u)] = static_cast<uint>(naga_div(static_cast<int>(static_cast<short>(naga_neg(32768))), static_cast<int>(static_cast<short>(naga_neg(1)))));
    short _e171 = original.signed_value;
    ushort _e173 = original.unsigned_value;
    observations[static_cast<uint>(base + 10u)] = static_cast<uint>(static_cast<int>(_e171) < static_cast<int>(_e173));
    short _e182 = original.signed_value;
    observations[static_cast<uint>(base + 11u)] = static_cast<uint>(static_cast<uint>(_e182) < 1u);
    short _e192 = result.signed_value;
    observations[static_cast<uint>(base + 12u)] = static_cast<uint>(_e192);
    ushort _e199 = result.unsigned_value;
    observations[static_cast<uint>(base + 13u)] = static_cast<uint>(_e199);
    short _e206 = original.tail;
    observations[static_cast<uint>(base + 14u)] = static_cast<uint>(_e206);
    if ((index & 1u) != 0u) {
        short _e217 = original.signed_value;
        local_1 = _e217;
    } else {
        short _e220 = result.tail;
        local_1 = _e220;
    }
    short _e223 = local_1;
    int _e224 = exact(_e223);
    observations[static_cast<uint>(base + 15u)] = static_cast<uint>(_e224);
}
