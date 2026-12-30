// language: metal1.2
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
};

struct type_1 {
    int inner[2];
};
struct Record_cuda_record_0_ {
    int value;
    type_1 samples;
};
typedef uint type_3[1];

int adjust(
    int value_1
) {
    int value_2 = {};
    value_2 = value_1;
    int _e2 = value_2;
    value_2 = as_type<int>(as_type<uint>(_e2) + as_type<uint>(2));
    int _e5 = value_2;
    return _e5;
}
uint naga_f2u32(float value) {
    return static_cast<uint>(metal::clamp(value, 0.0, 4294967000.0));
}

int naga_f2i32(float value) {
    return static_cast<int>(metal::clamp(value, -2147483600.0, 2147483500.0));
}


kernel void reference_bindings(
  device type_3& out [[user(fake0)]]
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    int value = {};
    int left = {};
    int right = {};
    int source = {};
    int uninitialized = {};
    int original = {};
    int replacement = {};
    int local = {};
    float local_1 = {};
    int local_2 = {};
    int updated = {};
    int comma_left = {};
    int comma_right = {};
    int counter = {};
    bool enabled = {};
    uint bits = {};
    float floating = {};
    Record_cuda_record_0_ record = {};
    value = 1;
    value = 5;
    int _e3 = value;
    value = as_type<int>(as_type<uint>(_e3) + as_type<uint>(2));
    int _e6 = value;
    int _e7 = value;
    value = as_type<int>(as_type<uint>(_e7) + as_type<uint>(_e6));
    int _e9 = value;
    out[static_cast<uint>(0)] = static_cast<uint>(_e9);
    int _e15 = value;
    out[static_cast<uint>(1)] = static_cast<uint>(_e15);
    int _e20 = value;
    out[static_cast<uint>(2)] = static_cast<uint>(_e20);
    left = 1;
    right = 2;
    left = 5;
    int _e30 = right;
    right = as_type<int>(as_type<uint>(_e30) + as_type<uint>(2));
    int _e33 = right;
    int _e34 = left;
    left = as_type<int>(as_type<uint>(_e34) + as_type<uint>(_e33));
    int _e36 = left;
    out[static_cast<uint>(3)] = static_cast<uint>(_e36);
    int _e41 = right;
    out[static_cast<uint>(4)] = static_cast<uint>(_e41);
    source = 3;
    int _e48 = source;
    source = 9;
    out[static_cast<uint>(5)] = naga_f2u32(static_cast<float>(_e48));
    int _e55 = source;
    out[static_cast<uint>(6)] = static_cast<uint>(_e55);
    int _e60 = source;
    out[static_cast<uint>(7)] = static_cast<uint>(_e60);
    uninitialized = 7;
    int _e69 = uninitialized;
    out[static_cast<uint>(8)] = static_cast<uint>(_e69);
    original = 2;
    replacement = 8;
    int _e76 = replacement;
    original = _e76;
    replacement = 10;
    int _e78 = original;
    out[static_cast<uint>(9)] = static_cast<uint>(_e78);
    int _e83 = original;
    out[static_cast<uint>(10)] = static_cast<uint>(_e83);
    int _e88 = replacement;
    out[static_cast<uint>(11)] = static_cast<uint>(_e88);
    local = int {};
    local_1 = 1.5;
    local_2 = naga_f2i32(3.75);
    int _e100 = local;
    out[static_cast<uint>(12)] = static_cast<uint>(_e100);
    float _e105 = local_1;
    out[static_cast<uint>(13)] = as_type<uint>(_e105);
    int _e110 = local_2;
    out[static_cast<uint>(14)] = static_cast<uint>(_e110);
    updated = 1;
    int _e117 = updated;
    updated = as_type<int>(as_type<uint>(_e117) + as_type<uint>(1));
    int _e120 = updated;
    updated = as_type<int>(as_type<uint>(_e120) + as_type<uint>(3));
    int _e123 = updated;
    out[static_cast<uint>(15)] = static_cast<uint>(_e123);
    updated = 9;
    int _e129 = updated;
    updated = as_type<int>(as_type<uint>(_e129) + as_type<uint>(2));
    int _e132 = updated;
    out[static_cast<uint>(16)] = static_cast<uint>(_e132);
    comma_left = 3;
    comma_right = 4;
    counter = 0;
    int _e143 = counter;
    counter = as_type<int>(as_type<uint>(_e143) + as_type<uint>(1));
    int _e146 = comma_right;
    comma_right = as_type<int>(as_type<uint>(_e146) + as_type<uint>(5));
    int _e149 = comma_left;
    out[static_cast<uint>(17)] = static_cast<uint>(_e149);
    int _e154 = comma_right;
    out[static_cast<uint>(18)] = static_cast<uint>(_e154);
    int _e159 = counter;
    out[static_cast<uint>(19)] = static_cast<uint>(_e159);
    enabled = false;
    enabled = true;
    bool _e167 = enabled;
    out[static_cast<uint>(20)] = static_cast<uint>(_e167);
    bits = 4294901760u;
    uint _e174 = bits;
    bits = _e174 + 3u;
    uint _e177 = bits;
    out[static_cast<uint>(21)] = _e177;
    floating = 2.0;
    float _e183 = floating;
    floating = _e183 * 0.5;
    float _e186 = floating;
    out[static_cast<uint>(22)] = as_type<uint>(_e186);
    record.value = 10;
    record.samples.inner[0] = 2;
    record.samples.inner[1] = 3;
    int _e200 = record.value;
    int _e201 = adjust(_e200);
    record.value = _e201;
    int _e204 = record.value;
    out[static_cast<uint>(23)] = static_cast<uint>(_e204);
}
