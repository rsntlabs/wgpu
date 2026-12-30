// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size2;
};

struct type_3 {
    uint value;
    char _pad1[12];
};
typedef uint type_4[1];

int flag_overload(
    bool value
) {
    int local_1 = {};
    if (value) {
        local_1 = 31;
    } else {
        local_1 = 17;
    }
    int _e6 = local_1;
    return _e6;
}

struct boolean_parametersInput {
};
kernel void boolean_parameters(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, constant type_3& enabled_1 [[buffer(0)]]
, constant type_3& frozen [[buffer(1)]]
, device type_4& output [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    bool enabled = {};
    int local = {};
    uint _e3 = enabled_1.value;
    enabled = (_e3 & 255u) != 0u;
    uint _e11 = frozen.value;
    bool frozen_1 = (_e11 & 255u) != 0u;
    uint index = 4u + (threadIdx.x * 8u);
    bool original = enabled;
    bool _e22 = enabled;
    output[index] = static_cast<uint>(_e22);
    bool _e26 = enabled;
    int _e27 = flag_overload(_e26);
    output[static_cast<uint>(index + 1u)] = static_cast<uint>(_e27);
    bool _e33 = enabled;
    enabled = !(_e33);
    bool _e35 = enabled;
    output[static_cast<uint>(index + 2u)] = static_cast<uint>(_e35);
    bool _e41 = enabled;
    int _e42 = flag_overload(_e41);
    output[static_cast<uint>(index + 3u)] = static_cast<uint>(_e42);
    output[static_cast<uint>(index + 4u)] = static_cast<uint>(frozen_1);
    local = int {};
    if (frozen_1) {
        local = 7;
    } else {
        local = 9;
    }
    int _e60 = local;
    output[static_cast<uint>(index + 5u)] = static_cast<uint>(_e60);
    int _e66 = flag_overload(original);
    output[static_cast<uint>(index + 6u)] = static_cast<uint>(_e66);
    bool _e72 = enabled;
    output[static_cast<uint>(index + 7u)] = static_cast<uint>(static_cast<int>(_e72) != static_cast<int>(frozen_1));
}
