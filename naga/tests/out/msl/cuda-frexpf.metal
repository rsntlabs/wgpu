// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
    uint size2;
};

typedef uint type_3[1];
typedef int type_4[1];
struct type_5 {
    uint value;
    char _pad1[12];
};
struct type_7 {
    uint inner[2];
};

struct split_valuesInput {
};
kernel void split_values(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_3 const& input_1 [[buffer(0)]]
, device type_3& output_1 [[buffer(1)]]
, device type_4& exponents_1 [[buffer(2)]]
, constant type_5& count [[buffer(3)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(4)]]
) {
    type_7 input = {};
    type_7 output = {};
    type_7 exponents = {};
    uint cursor = {};
    uint counter = {};
    float value = {};
    type_7 exponent = {};
    uint local = {};
    float value_1 = {};
    type_7 local_1 = {};
    uint local_2 = {};
    type_7 local_3 = {};
    uint local_4 = {};
    type_7 local_5 = {};
    uint local_6 = {};
    type_7 local_7 = {};
    uint local_8 = {};
    type_7 local_9 = {};
    uint local_10 = {};
    type_7 local_11 = {};
    uint local_12 = {};
    type_7 local_13 = {};
    uint local_14 = {};
    type_7 local_15 = {};
    uint local_16 = {};
    type_7 local_17 = {};
    uint local_18 = {};
    type_7 local_19 = {};
    uint local_20 = {};
    type_7 local_21 = {};
    uint local_22 = {};
    type_7 local_23 = {};
    uint local_24 = {};
    type_7 local_25 = {};
    uint local_26 = {};
    input = type_7 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    output = type_7 {};
    output.inner[0] = 3u;
    output.inner[1] = 0u;
    exponents = type_7 {};
    exponents.inner[0] = 4u;
    exponents.inner[1] = 0u;
    uint count_1 = count.value;
    uint index = threadIdx.x + (blockIdx.x * 4u);
    if (index >= count_1) {
        return;
    }
    uint base = 4u + (index * 8u);
    type_7 _e34 = input;
    local_1 = _e34;
    uint _e37 = local_1.inner[1];
    local_1.inner[1] = _e37 + index;
    uint _e41 = local_1.inner[0];
    local_2 = static_cast<uint>(_e41);
    uint _e45 = local_1.inner[1];
    uint _e49 = input_1[static_cast<uint>(_e45)];
    float value_2 = as_type<float>(_e49);
    uint _e51 = as_type<uint>(value_2);
    uint _e53 = _e51 & 2147483647u;
    uint _e57 = _e51 & 8388607u;
    uint _e59 = _e53 >> 23u;
    bool _e61 = _e59 == 0u;
    bool _e66 = (_e53 == 0u) || (_e53 >= 2139095040u);
    uint _e69 = metal::clz(_e57) - 8u;
    int exponent_1 = _e66 ? 0 : (_e61 ? as_type<int>(as_type<uint>(-125) - as_type<uint>(static_cast<int>(_e69))) : as_type<int>(as_type<uint>(static_cast<int>(_e59)) - as_type<uint>(126)));
    type_7 _e91 = output;
    local_3 = _e91;
    uint _e94 = local_3.inner[1];
    local_3.inner[1] = _e94 + base;
    uint _e98 = local_3.inner[0];
    local_4 = static_cast<uint>(_e98);
    uint _e102 = local_3.inner[1];
    output_1[static_cast<uint>(_e102)] = as_type<uint>(as_type<float>(_e66 ? ((_e53 > 2139095040u) ? 2143289344u : _e51) : (((_e61 ? ((_e57 << _e69) & 8388607u) : _e57) | 1056964608u) | (_e51 & 2147483648u))));
    type_7 _e107 = output;
    local_5 = _e107;
    uint _e113 = local_5.inner[1];
    local_5.inner[1] = _e113 + static_cast<uint>(base + 1u);
    uint _e117 = local_5.inner[0];
    local_6 = static_cast<uint>(_e117);
    uint _e121 = local_5.inner[1];
    output_1[static_cast<uint>(_e121)] = static_cast<uint>(exponent_1);
    type_7 _e125 = exponents;
    value = float {};
    local = uint {};
    value = value_2;
    exponent = _e125;
    uint _e133 = exponent.inner[1];
    exponent.inner[1] = _e133 + index;
    float _e136 = value;
    type_7 _e138 = exponent;
    uint _e139 = as_type<uint>(_e136);
    uint _e141 = _e139 & 2147483647u;
    uint _e145 = _e139 & 8388607u;
    uint _e147 = _e141 >> 23u;
    bool _e149 = _e147 == 0u;
    bool _e154 = (_e141 == 0u) || (_e141 >= 2139095040u);
    uint _e157 = metal::clz(_e145) - 8u;
    local = _e154 ? ((_e141 > 2139095040u) ? 2143289344u : _e139) : (((_e149 ? ((_e145 << _e157) & 8388607u) : _e145) | 1056964608u) | (_e139 & 2147483648u));
    uint _e177 = local;
    local_7 = _e138;
    uint _e181 = local_7.inner[0];
    local_8 = static_cast<uint>(_e181);
    uint _e185 = local_7.inner[1];
    exponents_1[static_cast<uint>(_e185)] = _e154 ? 0 : (_e149 ? as_type<int>(as_type<uint>(-125) - as_type<uint>(static_cast<int>(_e157))) : as_type<int>(as_type<uint>(static_cast<int>(_e147)) - as_type<uint>(126)));
    type_7 _e190 = output;
    local_9 = _e190;
    uint _e196 = local_9.inner[1];
    local_9.inner[1] = _e196 + static_cast<uint>(base + 2u);
    uint _e200 = local_9.inner[0];
    local_10 = static_cast<uint>(_e200);
    uint _e204 = local_9.inner[1];
    output_1[static_cast<uint>(_e204)] = as_type<uint>(as_type<float>(_e177));
    type_7 _e207 = exponents;
    local_11 = _e207;
    uint _e210 = local_11.inner[1];
    local_11.inner[1] = _e210 + index;
    uint _e214 = local_11.inner[0];
    local_12 = static_cast<uint>(_e214);
    uint _e218 = local_11.inner[1];
    int _e221 = exponents_1[static_cast<uint>(_e218)];
    type_7 _e223 = output;
    local_13 = _e223;
    uint _e229 = local_13.inner[1];
    local_13.inner[1] = _e229 + static_cast<uint>(base + 3u);
    uint _e233 = local_13.inner[0];
    local_14 = static_cast<uint>(_e233);
    uint _e237 = local_13.inner[1];
    output_1[static_cast<uint>(_e237)] = static_cast<uint>(_e221);
    cursor = index;
    counter = 0u;
    value_1 = float {};
    value_1 = value_2;
    uint _e246 = counter;
    counter = _e246 + static_cast<uint>(1);
    float _e250 = value_1;
    type_7 _e251 = exponents;
    uint _e252 = cursor;
    cursor = _e252 + static_cast<uint>(1);
    uint _e256 = as_type<uint>(_e250);
    uint _e258 = _e256 & 2147483647u;
    uint _e262 = _e256 & 8388607u;
    uint _e264 = _e258 >> 23u;
    bool _e266 = _e264 == 0u;
    bool _e271 = (_e258 == 0u) || (_e258 >= 2139095040u);
    uint _e274 = metal::clz(_e262) - 8u;
    local_15 = _e251;
    uint _e296 = local_15.inner[1];
    local_15.inner[1] = _e296 + _e252;
    uint _e300 = local_15.inner[0];
    local_16 = static_cast<uint>(_e300);
    uint _e304 = local_15.inner[1];
    exponents_1[static_cast<uint>(_e304)] = _e271 ? 0 : (_e266 ? as_type<int>(as_type<uint>(-125) - as_type<uint>(static_cast<int>(_e274))) : as_type<int>(as_type<uint>(static_cast<int>(_e264)) - as_type<uint>(126)));
    type_7 _e308 = output;
    local_17 = _e308;
    uint _e314 = local_17.inner[1];
    local_17.inner[1] = _e314 + static_cast<uint>(base + 4u);
    uint _e318 = local_17.inner[0];
    local_18 = static_cast<uint>(_e318);
    uint _e322 = local_17.inner[1];
    output_1[static_cast<uint>(_e322)] = as_type<uint>(as_type<float>(_e271 ? ((_e258 > 2139095040u) ? 2143289344u : _e256) : (((_e266 ? ((_e262 << _e274) & 8388607u) : _e262) | 1056964608u) | (_e256 & 2147483648u))));
    uint _e325 = cursor;
    type_7 _e326 = output;
    local_19 = _e326;
    uint _e332 = local_19.inner[1];
    local_19.inner[1] = _e332 + static_cast<uint>(base + 5u);
    uint _e336 = local_19.inner[0];
    local_20 = static_cast<uint>(_e336);
    uint _e340 = local_19.inner[1];
    output_1[static_cast<uint>(_e340)] = _e325;
    uint _e343 = counter;
    type_7 _e344 = output;
    local_21 = _e344;
    uint _e350 = local_21.inner[1];
    local_21.inner[1] = _e350 + static_cast<uint>(base + 6u);
    uint _e354 = local_21.inner[0];
    local_22 = static_cast<uint>(_e354);
    uint _e358 = local_21.inner[1];
    output_1[static_cast<uint>(_e358)] = _e343;
    type_7 _e361 = exponents;
    local_23 = _e361;
    uint _e364 = local_23.inner[1];
    local_23.inner[1] = _e364 + index;
    uint _e368 = local_23.inner[0];
    local_24 = static_cast<uint>(_e368);
    uint _e372 = local_23.inner[1];
    int _e375 = exponents_1[static_cast<uint>(_e372)];
    type_7 _e377 = output;
    local_25 = _e377;
    uint _e383 = local_25.inner[1];
    local_25.inner[1] = _e383 + static_cast<uint>(base + 7u);
    uint _e387 = local_25.inner[0];
    local_26 = static_cast<uint>(_e387);
    uint _e391 = local_25.inner[1];
    output_1[static_cast<uint>(_e391)] = static_cast<uint>(_e375);
}
