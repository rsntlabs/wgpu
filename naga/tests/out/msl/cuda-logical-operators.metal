// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
};

struct type_1 {
    int inner[2];
};
struct Sample_cuda_record_0_ {
    int value;
    type_1 payload;
};
typedef uint type_4[1];

Sample_cuda_record_0_ operator_u0026_u0026_(
    Sample_cuda_record_0_ left_1,
    Sample_cuda_record_0_ right_1
) {
    Sample_cuda_record_0_ left_2 = {};
    Sample_cuda_record_0_ right_2 = {};
    left_2 = left_1;
    right_2 = right_1;
    int _e7 = left_2.value;
    int _e10 = right_2.value;
    left_2.value = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e7) * as_type<uint>(10))) + as_type<uint>(_e10));
    int _e18 = right_2.payload.inner[0];
    int _e19 = left_2.payload.inner[1];
    left_2.payload.inner[1] = as_type<int>(as_type<uint>(_e19) + as_type<uint>(_e18));
    Sample_cuda_record_0_ _e21 = left_2;
    return _e21;
}

Sample_cuda_record_0_ operator_u007c_u007c(
    Sample_cuda_record_0_ left_3,
    Sample_cuda_record_0_ right_3
) {
    Sample_cuda_record_0_ left_4 = {};
    Sample_cuda_record_0_ right_4 = {};
    left_4 = left_3;
    right_4 = right_3;
    int _e7 = left_4.value;
    int _e10 = right_4.value;
    left_4.value = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e7) * as_type<uint>(100))) + as_type<uint>(_e10));
    int _e18 = right_4.payload.inner[1];
    int _e19 = left_4.payload.inner[0];
    left_4.payload.inner[0] = as_type<int>(as_type<uint>(_e19) + as_type<uint>(_e18));
    Sample_cuda_record_0_ _e21 = left_4;
    return _e21;
}

int operator_u0026_u0026_1(
    Sample_cuda_record_0_ left_5,
    int right_5
) {
    Sample_cuda_record_0_ left_6 = {};
    left_6 = left_5;
    int _e4 = left_6.value;
    return as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e4) * as_type<uint>(10))) + as_type<uint>(right_5));
}

int operator_u007c_u007c_1(
    int left_7,
    Sample_cuda_record_0_ right_6
) {
    Sample_cuda_record_0_ right_7 = {};
    right_7 = right_6;
    int _e6 = right_7.value;
    return as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(left_7) * as_type<uint>(100))) + as_type<uint>(_e6));
}

metal::int2 operator_u0026_u0026_2(
    metal::int2 left_8,
    metal::int2 right_8
) {
    metal::int2 left_9 = {};
    metal::int2 right_9 = {};
    left_9 = left_8;
    right_9 = right_8;
    int _e6 = left_9.x;
    int _e9 = right_9.x;
    int _e13 = left_9.y;
    int _e16 = right_9.y;
    return metal::int2(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e6) * as_type<uint>(10))) + as_type<uint>(_e9)), as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e13) * as_type<uint>(10))) + as_type<uint>(_e16)));
}

metal::int2 operator_u007c_u007c_2(
    metal::int2 left_10,
    metal::int2 right_10
) {
    metal::int2 left_11 = {};
    metal::int2 right_11 = {};
    left_11 = left_10;
    right_11 = right_10;
    int _e6 = left_11.x;
    int _e9 = right_11.x;
    int _e13 = left_11.y;
    int _e16 = right_11.y;
    return metal::int2(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e6) * as_type<uint>(100))) + as_type<uint>(_e9)), as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e13) * as_type<uint>(100))) + as_type<uint>(_e16)));
}

struct logical_operatorsInput {
};
kernel void logical_operators(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_4& out [[user(fake0)]]
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    Sample_cuda_record_0_ left = {};
    Sample_cuda_record_0_ right = {};
    Sample_cuda_record_0_ both = {};
    Sample_cuda_record_0_ either = {};
    metal::int2 first = {};
    metal::int2 second = {};
    Sample_cuda_record_0_ local = {};
    Sample_cuda_record_0_ local_1 = {};
    int counter = {};
    Sample_cuda_record_0_ evaluated = {};
    Sample_cuda_record_0_ local_2 = {};
    Sample_cuda_record_0_ local_3 = {};
    bool local_4 = {};
    bool local_5 = {};
    bool local_6 = {};
    bool local_7 = {};
    uint base = threadIdx.x * 24u;
    left.value = 2;
    left.payload.inner[0] = 3;
    left.payload.inner[1] = 4;
    right.value = 5;
    right.payload.inner[0] = 6;
    right.payload.inner[1] = 7;
    Sample_cuda_record_0_ _e20 = left;
    Sample_cuda_record_0_ _e21 = right;
    Sample_cuda_record_0_ _e22 = operator_u0026_u0026_(_e20, _e21);
    both = _e22;
    Sample_cuda_record_0_ _e24 = left;
    Sample_cuda_record_0_ _e25 = right;
    Sample_cuda_record_0_ _e26 = operator_u007c_u007c(_e24, _e25);
    either = _e26;
    int _e29 = both.value;
    out[static_cast<uint>(base + 0u)] = static_cast<uint>(_e29);
    int _e39 = both.payload.inner[1];
    out[static_cast<uint>(base + 1u)] = static_cast<uint>(_e39);
    int _e46 = either.value;
    out[static_cast<uint>(base + 2u)] = static_cast<uint>(_e46);
    int _e55 = either.payload.inner[0];
    out[static_cast<uint>(base + 3u)] = static_cast<uint>(_e55);
    int _e62 = left.value;
    out[static_cast<uint>(base + 4u)] = static_cast<uint>(_e62);
    int _e71 = left.payload.inner[1];
    out[static_cast<uint>(base + 5u)] = static_cast<uint>(_e71);
    Sample_cuda_record_0_ _e77 = left;
    int _e79 = operator_u0026_u0026_1(_e77, 9);
    out[static_cast<uint>(base + 6u)] = static_cast<uint>(_e79);
    Sample_cuda_record_0_ _e85 = right;
    int _e87 = operator_u007c_u007c_1(0, _e85);
    out[static_cast<uint>(base + 7u)] = static_cast<uint>(_e87);
    Sample_cuda_record_0_ _e93 = left;
    Sample_cuda_record_0_ _e94 = right;
    Sample_cuda_record_0_ _e95 = operator_u0026_u0026_(_e93, _e94);
    out[static_cast<uint>(base + 8u)] = static_cast<uint>(_e95.value);
    Sample_cuda_record_0_ _e102 = left;
    Sample_cuda_record_0_ _e103 = right;
    Sample_cuda_record_0_ _e104 = operator_u007c_u007c(_e102, _e103);
    out[static_cast<uint>(base + 9u)] = static_cast<uint>(_e104.payload.inner[0]);
    first = metal::int2(2, 3);
    second = metal::int2(4, 5);
    metal::int2 _e121 = first;
    metal::int2 _e122 = second;
    metal::int2 _e123 = operator_u0026_u0026_2(_e121, _e122);
    out[static_cast<uint>(base + 10u)] = static_cast<uint>(_e123.x);
    metal::int2 _e130 = first;
    metal::int2 _e131 = second;
    metal::int2 _e132 = operator_u007c_u007c_2(_e130, _e131);
    out[static_cast<uint>(base + 11u)] = static_cast<uint>(_e132.y);
    metal::int2 _e139 = first;
    metal::int2 _e140 = second;
    metal::int2 _e141 = operator_u0026_u0026_2(_e139, _e140);
    metal::int2 _e142 = first;
    metal::int2 _e143 = operator_u0026_u0026_2(_e141, _e142);
    out[static_cast<uint>(base + 12u)] = static_cast<uint>(_e143.x);
    metal::int2 _e150 = first;
    metal::int2 _e151 = second;
    metal::int2 _e152 = first;
    metal::int2 _e153 = operator_u0026_u0026_2(_e151, _e152);
    metal::int2 _e154 = operator_u007c_u007c_2(_e150, _e153);
    out[static_cast<uint>(base + 13u)] = static_cast<uint>(_e154.y);
    metal::int2 _e161 = first;
    metal::int2 _e162 = second;
    metal::int2 _e163 = operator_u007c_u007c_2(_e161, _e162);
    metal::int2 _e164 = first;
    metal::int2 _e165 = operator_u0026_u0026_2(_e163, _e164);
    out[static_cast<uint>(base + 14u)] = static_cast<uint>(_e165.x);
    if (true) {
        Sample_cuda_record_0_ _e173 = left;
        local = _e173;
    } else {
        Sample_cuda_record_0_ _e175 = right;
        local = _e175;
    }
    Sample_cuda_record_0_ _e178 = local;
    int _e180 = operator_u0026_u0026_1(_e178, 1);
    out[static_cast<uint>(base + 15u)] = static_cast<uint>(_e180);
    if (true) {
        Sample_cuda_record_0_ _e187 = left;
        Sample_cuda_record_0_ _e188 = right;
        Sample_cuda_record_0_ _e189 = operator_u0026_u0026_(_e187, _e188);
        local_1 = _e189;
    } else {
        Sample_cuda_record_0_ _e191 = right;
        Sample_cuda_record_0_ _e192 = left;
        Sample_cuda_record_0_ _e193 = operator_u007c_u007c(_e191, _e192);
        local_1 = _e193;
    }
    Sample_cuda_record_0_ _e196 = local_1;
    out[static_cast<uint>(base + 16u)] = static_cast<uint>(_e196.value);
    counter = 0;
    if (false) {
        int _e206 = counter;
        counter = as_type<int>(as_type<uint>(_e206) + as_type<uint>(1));
        local_2.value = _e206;
        local_2.payload.inner[0] = 1;
        local_2.payload.inner[1] = 2;
        Sample_cuda_record_0_ _e216 = local_2;
        Sample_cuda_record_0_ _e217 = right;
        Sample_cuda_record_0_ _e218 = operator_u0026_u0026_(_e216, _e217);
        evaluated = _e218;
    } else {
        Sample_cuda_record_0_ _e220 = left;
        int _e221 = counter;
        counter = as_type<int>(as_type<uint>(_e221) + as_type<uint>(1));
        local_3.value = _e221;
        local_3.payload.inner[0] = 1;
        local_3.payload.inner[1] = 2;
        Sample_cuda_record_0_ _e231 = local_3;
        Sample_cuda_record_0_ _e232 = operator_u007c_u007c(_e220, _e231);
        evaluated = _e232;
    }
    int _e236 = evaluated.value;
    out[static_cast<uint>(base + 17u)] = static_cast<uint>(_e236);
    int _e242 = counter;
    out[static_cast<uint>(base + 18u)] = static_cast<uint>(_e242);
    local_4 = false;
    if (false) {
        Sample_cuda_record_0_ _e250 = left;
        Sample_cuda_record_0_ _e251 = right;
        Sample_cuda_record_0_ _e252 = operator_u0026_u0026_(_e250, _e251);
        local_4 = _e252.value != 0;
    }
    bool _e256 = local_4;
    out[static_cast<uint>(base + 19u)] = static_cast<uint>(_e256);
    local_5 = true;
    if (true) {
    } else {
        Sample_cuda_record_0_ _e264 = left;
        Sample_cuda_record_0_ _e265 = right;
        Sample_cuda_record_0_ _e266 = operator_u007c_u007c(_e264, _e265);
        local_5 = _e266.value != 0;
    }
    bool _e270 = local_5;
    out[static_cast<uint>(base + 20u)] = static_cast<uint>(_e270);
    bool _e278 = 2 != 0;
    local_6 = _e278;
    if (_e278) {
        local_6 = 3 != 0;
    }
    bool _e283 = local_6;
    out[static_cast<uint>(base + 21u)] = static_cast<uint>(_e283);
    bool _e291 = 0 != 0;
    local_7 = _e291;
    if (_e291) {
    } else {
        local_7 = 4 != 0;
    }
    bool _e296 = local_7;
    out[static_cast<uint>(base + 22u)] = static_cast<uint>(_e296);
    out[static_cast<uint>(base + 23u)] = threadIdx.x;
}
