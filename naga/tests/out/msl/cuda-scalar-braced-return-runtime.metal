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
    uint local = {};
    uint local_1 = {};
    uint local_2 = {};
    uint counter = {};
    uint local_3 = {};
    uint local_4 = {};
    uint local_5 = {};
    int local_6 = {};
    uint local_7 = {};
    uint local_8 = {};
    uint local_9 = {};
    uint local_10 = {};
    uint local_11 = {};
    uint local_12 = {};
    uint local_13 = {};
    uint local_14 = {};
    uint local_15 = {};
    int local_16 = {};
    uint local_17 = {};
    uint local_18 = {};
    bool take = {};
    int local_19 = {};
    uint local_20 = {};
    uint local_21 = {};
    bool local_22 = {};
    uint local_23 = {};
    uint local_24 = {};
    int local_25 = {};
    uint local_26 = {};
    uint local_27 = {};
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
    local = static_cast<uint>(base + 1u);
    uint _e32 = local;
    output[_e32] = static_cast<uint>(_e26);
    uint _e34 = return_zero_word();
    local_1 = static_cast<uint>(base + 2u);
    uint _e39 = local_1;
    output[_e39] = _e34;
    float _e41 = return_zero_float();
    local_2 = static_cast<uint>(base + 3u);
    uint _e47 = local_2;
    output[_e47] = naga_f2u32(_e41);
    counter = 0u;
    local_16 = int {};
    local_17 = uint {};
    local_18 = uint {};
    uint _e57 = counter;
    local_17 = _e57;
    uint _e59 = local_17;
    counter = _e59 + static_cast<uint>(1);
    uint _e63 = counter;
    local_18 = _e63;
    uint _e65 = local_18;
    local_16 = static_cast<int>(_e65);
    int _e68 = local_16;
    local_3 = static_cast<uint>(base + 4u);
    uint _e74 = local_3;
    output[_e74] = static_cast<uint>(_e68);
    uint _e76 = counter;
    local_4 = static_cast<uint>(base + 5u);
    uint _e81 = local_4;
    output[_e81] = _e76;
    take = bool {};
    local_19 = int {};
    local_20 = uint {};
    local_21 = uint {};
    local_22 = false;
    uint2 loop_bound = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        take = take_1;
        bool _e94 = take;
        if (_e94) {
            uint _e95 = counter;
            local_23 = _e95;
            uint _e97 = local_23;
            local_20 = _e97;
            uint _e99 = local_20;
            counter = _e99 + static_cast<uint>(1);
            uint _e103 = counter;
            local_24 = _e103;
            uint _e105 = local_24;
            local_21 = _e105;
            uint _e107 = local_21;
            local_19 = static_cast<int>(_e107);
            int _e110 = local_19;
            local_6 = _e110;
            local_22 = true;
            break;
        }
        local_6 = 0;
        local_22 = true;
        break;
        break;
    }
    int _e117 = local_6;
    local_5 = static_cast<uint>(base + 6u);
    uint _e123 = local_5;
    output[_e123] = static_cast<uint>(_e117);
    uint _e125 = counter;
    local_7 = static_cast<uint>(base + 7u);
    uint _e130 = local_7;
    output[_e130] = _e125;
    int _e133 = return_copy_int(static_cast<int>(seed));
    local_8 = static_cast<uint>(base + 8u);
    uint _e139 = local_8;
    output[_e139] = static_cast<uint>(_e133);
    uint _e141 = return_copy_unsigned(seed);
    local_9 = static_cast<uint>(base + 9u);
    uint _e146 = local_9;
    output[_e146] = _e141;
    float _e149 = return_copy_float(3.0);
    local_10 = static_cast<uint>(base + 10u);
    uint _e155 = local_10;
    output[_e155] = naga_f2u32(_e149);
    bool _e157 = return_copy_bool(take_1);
    local_11 = static_cast<uint>(base + 11u);
    uint _e163 = local_11;
    output[_e163] = static_cast<uint>(_e157);
    local_25 = int {};
    local_26 = uint {};
    local_27 = uint {};
    uint _e171 = counter;
    local_26 = _e171;
    uint _e173 = local_26;
    counter = _e173 + static_cast<uint>(1);
    uint _e177 = counter;
    local_27 = _e177;
    uint _e179 = local_27;
    local_25 = static_cast<int>(_e179);
    int _e182 = local_25;
    local_12 = static_cast<uint>(base + 12u);
    uint _e188 = local_12;
    output[_e188] = static_cast<uint>(_e182);
    uint _e190 = counter;
    local_13 = static_cast<uint>(base + 13u);
    uint _e195 = local_13;
    output[_e195] = _e190;
    int _e197 = return_seven();
    local_14 = static_cast<uint>(base + 14u);
    uint _e203 = local_14;
    output[_e203] = static_cast<uint>(_e197);
    bool _e205 = return_true();
    local_15 = static_cast<uint>(base + 15u);
    uint _e211 = local_15;
    output[_e211] = static_cast<uint>(_e205);
}
