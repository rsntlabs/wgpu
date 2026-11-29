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
    uint local = {};
    int value = {};
    uint local_1 = {};
    uint local_2 = {};
    uint word = {};
    uint local_3 = {};
    uint local_4 = {};
    float real = {};
    uint local_5 = {};
    uint local_6 = {};
    type_7 values = {};
    uint cursor = {};
    uint local_7 = {};
    uint local_8 = {};
    uint local_9 = {};
    uint local_10 = {};
    uint local_11 = {};
    int left = {};
    int right = {};
    uint local_12 = {};
    uint local_13 = {};
    uint local_14 = {};
    uint local_15 = {};
    uint local_16 = {};
    uint counter = {};
    int local_17 = {};
    uint local_18 = {};
    uint local_19 = {};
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
    local = static_cast<uint>(base + 1u);
    uint _e34 = local;
    output[_e34] = static_cast<uint>(_e28);
    value = 9;
    value = 0;
    int _e39 = value;
    local_1 = static_cast<uint>(base + 2u);
    uint _e45 = local_1;
    output[_e45] = static_cast<uint>(_e39);
    int _e47 = value;
    value = as_type<int>(as_type<uint>(_e47) + as_type<uint>(7));
    int _e50 = value;
    local_2 = static_cast<uint>(base + 3u);
    uint _e56 = local_2;
    output[_e56] = static_cast<uint>(_e50);
    word = 99u;
    word = 0u;
    uint _e61 = word;
    local_3 = static_cast<uint>(base + 4u);
    uint _e66 = local_3;
    output[_e66] = _e61;
    word = seed + 3u;
    uint _e70 = word;
    local_4 = static_cast<uint>(base + 5u);
    uint _e75 = local_4;
    output[_e75] = _e70;
    real = 9.0;
    real = 0.0;
    float _e80 = real;
    local_5 = static_cast<uint>(base + 6u);
    uint _e86 = local_5;
    output[_e86] = naga_f2u32(_e80);
    real = static_cast<float>(3);
    float _e90 = real;
    local_6 = static_cast<uint>(base + 7u);
    uint _e96 = local_6;
    output[_e96] = naga_f2u32(_e90);
    values.inner[0] = 91;
    values.inner[1] = 92;
    values.inner[2] = 93;
    values.inner[3] = 94;
    cursor = 0u;
    uint _e109 = cursor;
    cursor = _e109 + static_cast<uint>(1);
    uint _e113 = cursor;
    uint _e115 = cursor;
    cursor = _e115 + static_cast<uint>(1);
    values.inner[_e115] = static_cast<int>(_e113);
    uint _e120 = cursor;
    local_7 = static_cast<uint>(base + 8u);
    uint _e125 = local_7;
    output[_e125] = _e120;
    int _e129 = values.inner[0];
    local_8 = static_cast<uint>(base + 9u);
    uint _e135 = local_8;
    output[_e135] = static_cast<uint>(_e129);
    int _e139 = values.inner[1];
    local_9 = static_cast<uint>(base + 10u);
    uint _e145 = local_9;
    output[_e145] = static_cast<uint>(_e139);
    int _e149 = values.inner[2];
    local_10 = static_cast<uint>(base + 11u);
    uint _e155 = local_10;
    output[_e155] = static_cast<uint>(_e149);
    int _e159 = values.inner[3];
    local_11 = static_cast<uint>(base + 12u);
    uint _e165 = local_11;
    output[_e165] = static_cast<uint>(_e159);
    left = 2;
    right = 3;
    right = 7;
    int _e172 = right;
    left = _e172;
    left = 11;
    int _e174 = left;
    local_12 = static_cast<uint>(base + 13u);
    uint _e180 = local_12;
    output[_e180] = static_cast<uint>(_e174);
    int _e182 = right;
    local_13 = static_cast<uint>(base + 14u);
    uint _e188 = local_13;
    output[_e188] = static_cast<uint>(_e182);
    flag = (seed & 1u) != 0u;
    bool _e194 = flag;
    if (_e194) {
        left = 19;
    } else {
        right = 19;
    }
    int _e197 = left;
    local_14 = static_cast<uint>(base + 15u);
    uint _e203 = local_14;
    output[_e203] = static_cast<uint>(_e197);
    int _e205 = right;
    local_15 = static_cast<uint>(base + 16u);
    uint _e211 = local_15;
    output[_e211] = static_cast<uint>(_e205);
    bool _e213 = flag;
    local_16 = static_cast<uint>(base + 17u);
    uint _e219 = local_16;
    output[_e219] = static_cast<uint>(_e213);
    counter = 0u;
    uint _e223 = counter;
    counter = _e223 + static_cast<uint>(1);
    uint _e227 = counter;
    local_17 = static_cast<int>(_e227);
    int _e230 = local_17;
    value = _e230;
    int _e231 = value;
    local_18 = static_cast<uint>(base + 18u);
    uint _e237 = local_18;
    output[_e237] = static_cast<uint>(_e231);
    uint _e239 = counter;
    local_19 = static_cast<uint>(base + 19u);
    uint _e244 = local_19;
    output[_e244] = _e239;
}
