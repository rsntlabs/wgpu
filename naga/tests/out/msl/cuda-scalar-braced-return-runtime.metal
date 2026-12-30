// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_4[1];
struct type_5 {
    uint value;
    char _pad1[12];
};

int return_zero_int(
) {
    return 0;
}

bool return_zero_bool(
) {
    return false;
}

uint return_zero_word(
) {
    return 0u;
}

float return_zero_float(
) {
    return 0.0;
}

int return_seven(
) {
    return 7;
}

bool return_true(
) {
    return 1 != 0;
}

int return_copy_int(
    int value
) {
    return value;
}

uint return_copy_unsigned(
    uint value_1
) {
    return value_1;
}

float return_copy_float(
    float value_2
) {
    return value_2;
}

bool return_copy_bool(
    bool value_3
) {
    return value_3;
}
uint naga_f2u32(float value) {
    return static_cast<uint>(metal::clamp(value, 0.0, 4294967000.0));
}


struct scalar_braced_returnInput {
};
kernel void scalar_braced_return(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_4 const& input [[buffer(0)]]
, device type_4& output [[buffer(1)]]
, constant type_5& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    uint counter = {};
    int local = {};
    int local_1 = {};
    uint local_2 = {};
    uint local_3 = {};
    bool take = {};
    int local_4 = {};
    uint local_5 = {};
    uint local_6 = {};
    bool local_7 = {};
    int local_8 = {};
    uint local_9 = {};
    uint local_10 = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    uint seed = input[lane];
    bool take_1 = (seed & 1u) != 0u;
    uint base = 4u + (lane * 20u);
    int _e22 = return_zero_int();
    output[base] = static_cast<uint>(_e22);
    bool _e26 = return_zero_bool();
    output[static_cast<uint>(base + 1u)] = static_cast<uint>(_e26);
    uint _e32 = return_zero_word();
    output[static_cast<uint>(base + 2u)] = _e32;
    float _e37 = return_zero_float();
    output[static_cast<uint>(base + 3u)] = naga_f2u32(_e37);
    counter = 0u;
    local_1 = int {};
    local_2 = uint {};
    local_3 = uint {};
    uint _e51 = counter;
    local_2 = _e51;
    uint _e53 = local_2;
    counter = _e53 + static_cast<uint>(1);
    uint _e57 = counter;
    local_3 = _e57;
    uint _e59 = local_3;
    local_1 = static_cast<int>(_e59);
    int _e62 = local_1;
    output[static_cast<uint>(base + 4u)] = static_cast<uint>(_e62);
    uint _e68 = counter;
    output[static_cast<uint>(base + 5u)] = _e68;
    take = bool {};
    local_4 = int {};
    local_5 = uint {};
    local_6 = uint {};
    local_7 = false;
    uint2 loop_bound = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        take = take_1;
        bool _e84 = take;
        if (_e84) {
            uint _e85 = counter;
            local_5 = _e85;
            uint _e87 = local_5;
            counter = _e87 + static_cast<uint>(1);
            uint _e91 = counter;
            local_6 = _e91;
            uint _e93 = local_6;
            local_4 = static_cast<int>(_e93);
            int _e96 = local_4;
            local = _e96;
            local_7 = true;
            break;
        }
        local = 0;
        local_7 = true;
        break;
        break;
    }
    int _e103 = local;
    output[static_cast<uint>(base + 6u)] = static_cast<uint>(_e103);
    uint _e109 = counter;
    output[static_cast<uint>(base + 7u)] = _e109;
    int _e115 = return_copy_int(static_cast<int>(seed));
    output[static_cast<uint>(base + 8u)] = static_cast<uint>(_e115);
    uint _e121 = return_copy_unsigned(seed);
    output[static_cast<uint>(base + 9u)] = _e121;
    float _e127 = return_copy_float(3.0);
    output[static_cast<uint>(base + 10u)] = naga_f2u32(_e127);
    bool _e133 = return_copy_bool(take_1);
    output[static_cast<uint>(base + 11u)] = static_cast<uint>(_e133);
    local_8 = int {};
    local_9 = uint {};
    local_10 = uint {};
    uint _e145 = counter;
    local_9 = _e145;
    uint _e147 = local_9;
    counter = _e147 + static_cast<uint>(1);
    uint _e151 = counter;
    local_10 = _e151;
    uint _e153 = local_10;
    local_8 = static_cast<int>(_e153);
    int _e156 = local_8;
    output[static_cast<uint>(base + 12u)] = static_cast<uint>(_e156);
    uint _e162 = counter;
    output[static_cast<uint>(base + 13u)] = _e162;
    int _e167 = return_seven();
    output[static_cast<uint>(base + 14u)] = static_cast<uint>(_e167);
    bool _e173 = return_true();
    output[static_cast<uint>(base + 15u)] = static_cast<uint>(_e173);
}
