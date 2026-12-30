// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_2[1];
struct type_3 {
    uint value;
    char _pad1[12];
};
struct type_7 {
    int inner[4];
};
uint naga_f2u32(float value) {
    return static_cast<uint>(metal::clamp(value, 0.0, 4294967000.0));
}


struct scalar_braced_assignmentInput {
};
kernel void scalar_braced_assignment(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_2 const& input [[buffer(0)]]
, device type_2& output [[buffer(1)]]
, constant type_3& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    bool flag = {};
    int value = {};
    uint word = {};
    float real = {};
    type_7 values = {};
    uint cursor = {};
    int left = {};
    int right = {};
    uint counter = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    uint seed = input[lane];
    uint base = 4u + (lane * 24u);
    flag = true;
    flag = false;
    bool _e21 = flag;
    output[base] = static_cast<uint>(_e21);
    flag = 1 != 0;
    bool _e28 = flag;
    output[static_cast<uint>(base + 1u)] = static_cast<uint>(_e28);
    value = 9;
    value = 0;
    int _e37 = value;
    output[static_cast<uint>(base + 2u)] = static_cast<uint>(_e37);
    int _e43 = value;
    value = as_type<int>(as_type<uint>(_e43) + as_type<uint>(7));
    int _e46 = value;
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(_e46);
    word = 99u;
    word = 0u;
    uint _e55 = word;
    output[static_cast<uint>(base + 4u)] = _e55;
    word = seed + 3u;
    uint _e62 = word;
    output[static_cast<uint>(base + 5u)] = _e62;
    real = 9.0;
    real = 0.0;
    float _e70 = real;
    output[static_cast<uint>(base + 6u)] = naga_f2u32(_e70);
    real = static_cast<float>(3);
    float _e78 = real;
    output[static_cast<uint>(base + 7u)] = naga_f2u32(_e78);
    values.inner[0] = 91;
    values.inner[1] = 92;
    values.inner[2] = 93;
    values.inner[3] = 94;
    cursor = 0u;
    uint _e95 = cursor;
    cursor = _e95 + static_cast<uint>(1);
    uint _e99 = cursor;
    uint _e101 = cursor;
    cursor = _e101 + static_cast<uint>(1);
    values.inner[_e101] = static_cast<int>(_e99);
    uint _e106 = cursor;
    output[static_cast<uint>(base + 8u)] = _e106;
    int _e113 = values.inner[0];
    output[static_cast<uint>(base + 9u)] = static_cast<uint>(_e113);
    int _e121 = values.inner[1];
    output[static_cast<uint>(base + 10u)] = static_cast<uint>(_e121);
    int _e129 = values.inner[2];
    output[static_cast<uint>(base + 11u)] = static_cast<uint>(_e129);
    int _e137 = values.inner[3];
    output[static_cast<uint>(base + 12u)] = static_cast<uint>(_e137);
    left = 2;
    right = 3;
    right = 7;
    int _e148 = right;
    left = _e148;
    left = 11;
    int _e150 = left;
    output[static_cast<uint>(base + 13u)] = static_cast<uint>(_e150);
    int _e156 = right;
    output[static_cast<uint>(base + 14u)] = static_cast<uint>(_e156);
    flag = (seed & 1u) != 0u;
    bool _e166 = flag;
    if (_e166) {
        left = 19;
    } else {
        right = 19;
    }
    int _e169 = left;
    output[static_cast<uint>(base + 15u)] = static_cast<uint>(_e169);
    int _e175 = right;
    output[static_cast<uint>(base + 16u)] = static_cast<uint>(_e175);
    bool _e181 = flag;
    output[static_cast<uint>(base + 17u)] = static_cast<uint>(_e181);
    counter = 0u;
    uint _e189 = counter;
    counter = _e189 + static_cast<uint>(1);
    uint _e193 = counter;
    value = static_cast<int>(_e193);
    int _e195 = value;
    output[static_cast<uint>(base + 18u)] = static_cast<uint>(_e195);
    uint _e201 = counter;
    output[static_cast<uint>(base + 19u)] = _e201;
}
