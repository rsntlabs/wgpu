// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_1[1];

struct packed_min_maxInput {
};
kernel void packed_min_max(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1& output [[buffer(0)]]
, device type_1 const& input [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    uint row = {};
    uint a = {};
    uint b = {};
    uint base = {};
    uint value = {};
    uint local = {};
    bool local_1 = {};
    bool local_2 = {};
    uint index = {};
    uint scale = {};
    uint bias = {};
    uint scale_1 = {};
    uint bias_1 = {};
    uint scale_2 = {};
    uint bias_2 = {};
    uint scale_3 = {};
    uint bias_3 = {};
    uint scale_4 = {};
    uint bias_4 = {};
    uint scale_5 = {};
    uint bias_5 = {};
    uint scale_6 = {};
    uint bias_6 = {};
    uint scale_7 = {};
    uint bias_7 = {};
    uint scale_8 = {};
    uint bias_8 = {};
    uint scale_9 = {};
    uint bias_9 = {};
    uint scale_10 = {};
    uint bias_10 = {};
    uint scale_11 = {};
    uint bias_11 = {};
    uint scale_12 = {};
    uint bias_12 = {};
    uint scale_13 = {};
    uint bias_13 = {};
    uint scale_14 = {};
    uint bias_14 = {};
    uint scale_15 = {};
    uint bias_15 = {};
    uint lane = threadIdx.x;
    uint count = input[static_cast<uint>(0)];
    {
        row = lane;
        uint2 loop_bound = uint2(4294967295u);
        bool loop_init = true;
        while(true) {
            if (metal::all(loop_bound == uint2(0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                uint _e315 = row;
                row = _e315 + 64u;
            }
            loop_init = false;
            uint _e8 = row;
            if (_e8 < count) {
            } else {
                break;
            }
            uint _e10 = row;
            uint _e17 = input[static_cast<uint>(1u + (_e10 * 2u))];
            a = _e17;
            uint _e19 = row;
            uint _e26 = input[static_cast<uint>(2u + (_e19 * 2u))];
            b = _e26;
            uint _e28 = row;
            base = 4u + (_e28 * 8u);
            uint _e34 = a;
            uint _e35 = b;
            uint _e57 = base;
            output[static_cast<uint>(_e57 + 0u)] = ((metal::min((_e34 & 65535u) ^ 32768u, (_e35 & 65535u) ^ 32768u) ^ 32768u) & 65535u) | (((metal::min(((_e34 >> 16u) & 65535u) ^ 32768u, ((_e35 >> 16u) & 65535u) ^ 32768u) ^ 32768u) & 65535u) << 16u);
            uint _e63 = a;
            uint _e64 = b;
            uint _e110 = base;
            output[static_cast<uint>(_e110 + 1u)] = ((((metal::min((_e63 & 255u) ^ 128u, (_e64 & 255u) ^ 128u) ^ 128u) & 255u) | (((metal::min(((_e63 >> 8u) & 255u) ^ 128u, ((_e64 >> 8u) & 255u) ^ 128u) ^ 128u) & 255u) << 8u)) | (((metal::min(((_e63 >> 16u) & 255u) ^ 128u, ((_e64 >> 16u) & 255u) ^ 128u) ^ 128u) & 255u) << 16u)) | (((metal::min(((_e63 >> 24u) & 255u) ^ 128u, ((_e64 >> 24u) & 255u) ^ 128u) ^ 128u) & 255u) << 24u);
            uint _e115 = a;
            uint _e116 = b;
            uint _e131 = base;
            output[static_cast<uint>(_e131 + 2u)] = (metal::min(_e115 & 65535u, _e116 & 65535u) & 65535u) | ((metal::min((_e115 >> 16u) & 65535u, (_e116 >> 16u) & 65535u) & 65535u) << 16u);
            uint _e136 = a;
            uint _e137 = b;
            uint _e170 = base;
            output[static_cast<uint>(_e170 + 3u)] = (((metal::min(_e136 & 255u, _e137 & 255u) & 255u) | ((metal::min((_e136 >> 8u) & 255u, (_e137 >> 8u) & 255u) & 255u) << 8u)) | ((metal::min((_e136 >> 16u) & 255u, (_e137 >> 16u) & 255u) & 255u) << 16u)) | ((metal::min((_e136 >> 24u) & 255u, (_e137 >> 24u) & 255u) & 255u) << 24u);
            uint _e175 = a;
            uint _e176 = b;
            uint _e198 = base;
            output[static_cast<uint>(_e198 + 4u)] = ((metal::max((_e175 & 65535u) ^ 32768u, (_e176 & 65535u) ^ 32768u) ^ 32768u) & 65535u) | (((metal::max(((_e175 >> 16u) & 65535u) ^ 32768u, ((_e176 >> 16u) & 65535u) ^ 32768u) ^ 32768u) & 65535u) << 16u);
            uint _e203 = a;
            uint _e204 = b;
            uint _e250 = base;
            output[static_cast<uint>(_e250 + 5u)] = ((((metal::max((_e203 & 255u) ^ 128u, (_e204 & 255u) ^ 128u) ^ 128u) & 255u) | (((metal::max(((_e203 >> 8u) & 255u) ^ 128u, ((_e204 >> 8u) & 255u) ^ 128u) ^ 128u) & 255u) << 8u)) | (((metal::max(((_e203 >> 16u) & 255u) ^ 128u, ((_e204 >> 16u) & 255u) ^ 128u) ^ 128u) & 255u) << 16u)) | (((metal::max(((_e203 >> 24u) & 255u) ^ 128u, ((_e204 >> 24u) & 255u) ^ 128u) ^ 128u) & 255u) << 24u);
            uint _e255 = a;
            uint _e256 = b;
            uint _e271 = base;
            output[static_cast<uint>(_e271 + 6u)] = (metal::max(_e255 & 65535u, _e256 & 65535u) & 65535u) | ((metal::max((_e255 >> 16u) & 65535u, (_e256 >> 16u) & 65535u) & 65535u) << 16u);
            uint _e276 = a;
            uint _e277 = b;
            uint _e310 = base;
            output[static_cast<uint>(_e310 + 7u)] = (((metal::max(_e276 & 255u, _e277 & 255u) & 255u) | ((metal::max((_e276 >> 8u) & 255u, (_e277 >> 8u) & 255u) & 255u) << 8u)) | ((metal::max((_e276 >> 16u) & 255u, (_e277 >> 16u) & 255u) & 255u) << 16u)) | ((metal::max((_e276 >> 24u) & 255u, (_e277 >> 24u) & 255u) & 255u) << 24u);
        }
    }
    uint base_1 = (4u + (count * 8u)) + (lane * 27u);
    value = 1u;
    scale = uint {};
    bias = uint {};
    scale = 16909060u;
    bias = 2164195711u;
    uint _e335 = value;
    value = _e335 + static_cast<uint>(1);
    uint _e339 = scale;
    uint _e341 = bias;
    uint _e342 = (_e335 * _e339) ^ _e341;
    scale_1 = uint {};
    bias_1 = uint {};
    scale_1 = 50661129u;
    bias_1 = 4261576960u;
    uint _e351 = value;
    value = _e351 + static_cast<uint>(1);
    uint _e355 = scale_1;
    uint _e357 = bias_1;
    uint _e358 = (_e351 * _e355) ^ _e357;
    output[static_cast<uint>(base_1 + 0u)] = ((metal::min((_e342 & 65535u) ^ 32768u, (_e358 & 65535u) ^ 32768u) ^ 32768u) & 65535u) | (((metal::min(((_e342 >> 16u) & 65535u) ^ 32768u, ((_e358 >> 16u) & 65535u) ^ 32768u) ^ 32768u) & 65535u) << 16u);
    scale_2 = uint {};
    bias_2 = uint {};
    scale_2 = 16909060u;
    bias_2 = 2164195711u;
    uint _e393 = value;
    value = _e393 + static_cast<uint>(1);
    uint _e397 = scale_2;
    uint _e399 = bias_2;
    uint _e400 = (_e393 * _e397) ^ _e399;
    scale_3 = uint {};
    bias_3 = uint {};
    scale_3 = 50661129u;
    bias_3 = 4261576960u;
    uint _e409 = value;
    value = _e409 + static_cast<uint>(1);
    uint _e413 = scale_3;
    uint _e415 = bias_3;
    uint _e416 = (_e409 * _e413) ^ _e415;
    output[static_cast<uint>(base_1 + 1u)] = ((((metal::min((_e400 & 255u) ^ 128u, (_e416 & 255u) ^ 128u) ^ 128u) & 255u) | (((metal::min(((_e400 >> 8u) & 255u) ^ 128u, ((_e416 >> 8u) & 255u) ^ 128u) ^ 128u) & 255u) << 8u)) | (((metal::min(((_e400 >> 16u) & 255u) ^ 128u, ((_e416 >> 16u) & 255u) ^ 128u) ^ 128u) & 255u) << 16u)) | (((metal::min(((_e400 >> 24u) & 255u) ^ 128u, ((_e416 >> 24u) & 255u) ^ 128u) ^ 128u) & 255u) << 24u);
    scale_4 = uint {};
    bias_4 = uint {};
    scale_4 = 16909060u;
    bias_4 = 2164195711u;
    uint _e474 = value;
    value = _e474 + static_cast<uint>(1);
    uint _e478 = scale_4;
    uint _e480 = bias_4;
    uint _e481 = (_e474 * _e478) ^ _e480;
    scale_5 = uint {};
    bias_5 = uint {};
    scale_5 = 50661129u;
    bias_5 = 4261576960u;
    uint _e490 = value;
    value = _e490 + static_cast<uint>(1);
    uint _e494 = scale_5;
    uint _e496 = bias_5;
    uint _e497 = (_e490 * _e494) ^ _e496;
    output[static_cast<uint>(base_1 + 2u)] = (metal::min(_e481 & 65535u, _e497 & 65535u) & 65535u) | ((metal::min((_e481 >> 16u) & 65535u, (_e497 >> 16u) & 65535u) & 65535u) << 16u);
    scale_6 = uint {};
    bias_6 = uint {};
    scale_6 = 16909060u;
    bias_6 = 2164195711u;
    uint _e524 = value;
    value = _e524 + static_cast<uint>(1);
    uint _e528 = scale_6;
    uint _e530 = bias_6;
    uint _e531 = (_e524 * _e528) ^ _e530;
    scale_7 = uint {};
    bias_7 = uint {};
    scale_7 = 50661129u;
    bias_7 = 4261576960u;
    uint _e540 = value;
    value = _e540 + static_cast<uint>(1);
    uint _e544 = scale_7;
    uint _e546 = bias_7;
    uint _e547 = (_e540 * _e544) ^ _e546;
    output[static_cast<uint>(base_1 + 3u)] = (((metal::min(_e531 & 255u, _e547 & 255u) & 255u) | ((metal::min((_e531 >> 8u) & 255u, (_e547 >> 8u) & 255u) & 255u) << 8u)) | ((metal::min((_e531 >> 16u) & 255u, (_e547 >> 16u) & 255u) & 255u) << 16u)) | ((metal::min((_e531 >> 24u) & 255u, (_e547 >> 24u) & 255u) & 255u) << 24u);
    scale_8 = uint {};
    bias_8 = uint {};
    scale_8 = 16909060u;
    bias_8 = 2164195711u;
    uint _e592 = value;
    value = _e592 + static_cast<uint>(1);
    uint _e596 = scale_8;
    uint _e598 = bias_8;
    uint _e599 = (_e592 * _e596) ^ _e598;
    scale_9 = uint {};
    bias_9 = uint {};
    scale_9 = 50661129u;
    bias_9 = 4261576960u;
    uint _e608 = value;
    value = _e608 + static_cast<uint>(1);
    uint _e612 = scale_9;
    uint _e614 = bias_9;
    uint _e615 = (_e608 * _e612) ^ _e614;
    output[static_cast<uint>(base_1 + 4u)] = ((metal::max((_e599 & 65535u) ^ 32768u, (_e615 & 65535u) ^ 32768u) ^ 32768u) & 65535u) | (((metal::max(((_e599 >> 16u) & 65535u) ^ 32768u, ((_e615 >> 16u) & 65535u) ^ 32768u) ^ 32768u) & 65535u) << 16u);
    scale_10 = uint {};
    bias_10 = uint {};
    scale_10 = 16909060u;
    bias_10 = 2164195711u;
    uint _e649 = value;
    value = _e649 + static_cast<uint>(1);
    uint _e653 = scale_10;
    uint _e655 = bias_10;
    uint _e656 = (_e649 * _e653) ^ _e655;
    scale_11 = uint {};
    bias_11 = uint {};
    scale_11 = 50661129u;
    bias_11 = 4261576960u;
    uint _e665 = value;
    value = _e665 + static_cast<uint>(1);
    uint _e669 = scale_11;
    uint _e671 = bias_11;
    uint _e672 = (_e665 * _e669) ^ _e671;
    output[static_cast<uint>(base_1 + 5u)] = ((((metal::max((_e656 & 255u) ^ 128u, (_e672 & 255u) ^ 128u) ^ 128u) & 255u) | (((metal::max(((_e656 >> 8u) & 255u) ^ 128u, ((_e672 >> 8u) & 255u) ^ 128u) ^ 128u) & 255u) << 8u)) | (((metal::max(((_e656 >> 16u) & 255u) ^ 128u, ((_e672 >> 16u) & 255u) ^ 128u) ^ 128u) & 255u) << 16u)) | (((metal::max(((_e656 >> 24u) & 255u) ^ 128u, ((_e672 >> 24u) & 255u) ^ 128u) ^ 128u) & 255u) << 24u);
    scale_12 = uint {};
    bias_12 = uint {};
    scale_12 = 16909060u;
    bias_12 = 2164195711u;
    uint _e730 = value;
    value = _e730 + static_cast<uint>(1);
    uint _e734 = scale_12;
    uint _e736 = bias_12;
    uint _e737 = (_e730 * _e734) ^ _e736;
    scale_13 = uint {};
    bias_13 = uint {};
    scale_13 = 50661129u;
    bias_13 = 4261576960u;
    uint _e746 = value;
    value = _e746 + static_cast<uint>(1);
    uint _e750 = scale_13;
    uint _e752 = bias_13;
    uint _e753 = (_e746 * _e750) ^ _e752;
    output[static_cast<uint>(base_1 + 6u)] = (metal::max(_e737 & 65535u, _e753 & 65535u) & 65535u) | ((metal::max((_e737 >> 16u) & 65535u, (_e753 >> 16u) & 65535u) & 65535u) << 16u);
    scale_14 = uint {};
    bias_14 = uint {};
    scale_14 = 16909060u;
    bias_14 = 2164195711u;
    uint _e780 = value;
    value = _e780 + static_cast<uint>(1);
    uint _e784 = scale_14;
    uint _e786 = bias_14;
    uint _e787 = (_e780 * _e784) ^ _e786;
    scale_15 = uint {};
    bias_15 = uint {};
    scale_15 = 50661129u;
    bias_15 = 4261576960u;
    uint _e796 = value;
    value = _e796 + static_cast<uint>(1);
    uint _e800 = scale_15;
    uint _e802 = bias_15;
    uint _e803 = (_e796 * _e800) ^ _e802;
    output[static_cast<uint>(base_1 + 7u)] = (((metal::max(_e787 & 255u, _e803 & 255u) & 255u) | ((metal::max((_e787 >> 8u) & 255u, (_e803 >> 8u) & 255u) & 255u) << 8u)) | ((metal::max((_e787 >> 16u) & 255u, (_e803 >> 16u) & 255u) & 255u) << 16u)) | ((metal::max((_e787 >> 24u) & 255u, (_e803 >> 24u) & 255u) & 255u) << 24u);
    uint _e840 = value;
    value = _e840 + static_cast<uint>(1);
    uint _e865 = ((metal::min((_e840 & 65535u) ^ 32768u, (4294967295u & 65535u) ^ 32768u) ^ 32768u) & 65535u) | (((metal::min(((_e840 >> 16u) & 65535u) ^ 32768u, ((4294967295u >> 16u) & 65535u) ^ 32768u) ^ 32768u) & 65535u) << 16u);
    output[static_cast<uint>(base_1 + 8u)] = ((metal::min((_e865 & 65535u) ^ 32768u, (4294967295u & 65535u) ^ 32768u) ^ 32768u) & 65535u) | (((metal::min(((_e865 >> 16u) & 65535u) ^ 32768u, ((4294967295u >> 16u) & 65535u) ^ 32768u) ^ 32768u) & 65535u) << 16u);
    if ((lane & 1u) == 0u) {
        uint _e896 = value;
        value = _e896 + static_cast<uint>(1);
        uint _e900 = value;
        value = _e900 + static_cast<uint>(1);
        local = (metal::max(_e896 & 65535u, _e900 & 65535u) & 65535u) | ((metal::max((_e896 >> 16u) & 65535u, (_e900 >> 16u) & 65535u) & 65535u) << 16u);
    } else {
        local = 0u;
    }
    uint _e921 = value;
    output[static_cast<uint>(base_1 + 9u)] = _e921;
    local_1 = false;
    if (false) {
        uint _e928 = value;
        value = _e928 + static_cast<uint>(1);
        uint _e932 = value;
        value = _e932 + static_cast<uint>(1);
        local_1 = (((((metal::min((_e928 & 255u) ^ 128u, (_e932 & 255u) ^ 128u) ^ 128u) & 255u) | (((metal::min(((_e928 >> 8u) & 255u) ^ 128u, ((_e932 >> 8u) & 255u) ^ 128u) ^ 128u) & 255u) << 8u)) | (((metal::min(((_e928 >> 16u) & 255u) ^ 128u, ((_e932 >> 16u) & 255u) ^ 128u) ^ 128u) & 255u) << 16u)) | (((metal::min(((_e928 >> 24u) & 255u) ^ 128u, ((_e932 >> 24u) & 255u) ^ 128u) ^ 128u) & 255u) << 24u)) != 0u;
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e985 = value;
        value = _e985 + static_cast<uint>(1);
        uint _e989 = value;
        value = _e989 + static_cast<uint>(1);
        local_2 = (((((metal::max((_e985 & 255u) ^ 128u, (_e989 & 255u) ^ 128u) ^ 128u) & 255u) | (((metal::max(((_e985 >> 8u) & 255u) ^ 128u, ((_e989 >> 8u) & 255u) ^ 128u) ^ 128u) & 255u) << 8u)) | (((metal::max(((_e985 >> 16u) & 255u) ^ 128u, ((_e989 >> 16u) & 255u) ^ 128u) ^ 128u) & 255u) << 16u)) | (((metal::max(((_e985 >> 24u) & 255u) ^ 128u, ((_e989 >> 24u) & 255u) ^ 128u) ^ 128u) & 255u) << 24u)) != 0u;
    }
    uint _e1040 = value;
    value = _e1040 + static_cast<uint>(1);
    uint _e1044 = value;
    value = _e1044 + static_cast<uint>(1);
    uint _e1048 = value;
    output[static_cast<uint>(base_1 + 10u)] = _e1048;
    index = 1u;
    uint _e1055 = index;
    index = _e1055 + static_cast<uint>(1);
    uint _e1060 = input[_e1055];
    uint _e1061 = index;
    index = _e1061 + static_cast<uint>(1);
    uint _e1066 = input[_e1061];
    output[static_cast<uint>(base_1 + 11u)] = ((((metal::max((_e1060 & 255u) ^ 128u, (_e1066 & 255u) ^ 128u) ^ 128u) & 255u) | (((metal::max(((_e1060 >> 8u) & 255u) ^ 128u, ((_e1066 >> 8u) & 255u) ^ 128u) ^ 128u) & 255u) << 8u)) | (((metal::max(((_e1060 >> 16u) & 255u) ^ 128u, ((_e1066 >> 16u) & 255u) ^ 128u) ^ 128u) & 255u) << 16u)) | (((metal::max(((_e1060 >> 24u) & 255u) ^ 128u, ((_e1066 >> 24u) & 255u) ^ 128u) ^ 128u) & 255u) << 24u);
    uint _e1116 = index;
    output[static_cast<uint>(base_1 + 12u)] = _e1116;
    output[static_cast<uint>(base_1 + 13u)] = ((metal::min((2147516416u & 65535u) ^ 32768u, (2147450879u & 65535u) ^ 32768u) ^ 32768u) & 65535u) | (((metal::min(((2147516416u >> 16u) & 65535u) ^ 32768u, ((2147450879u >> 16u) & 65535u) ^ 32768u) ^ 32768u) & 65535u) << 16u);
    output[static_cast<uint>(base_1 + 14u)] = ((((metal::min((2155905152u & 255u) ^ 128u, (2139062143u & 255u) ^ 128u) ^ 128u) & 255u) | (((metal::min(((2155905152u >> 8u) & 255u) ^ 128u, ((2139062143u >> 8u) & 255u) ^ 128u) ^ 128u) & 255u) << 8u)) | (((metal::min(((2155905152u >> 16u) & 255u) ^ 128u, ((2139062143u >> 16u) & 255u) ^ 128u) ^ 128u) & 255u) << 16u)) | (((metal::min(((2155905152u >> 24u) & 255u) ^ 128u, ((2139062143u >> 24u) & 255u) ^ 128u) ^ 128u) & 255u) << 24u);
    output[static_cast<uint>(base_1 + 15u)] = (metal::min(2147516416u & 65535u, 2147450879u & 65535u) & 65535u) | ((metal::min((2147516416u >> 16u) & 65535u, (2147450879u >> 16u) & 65535u) & 65535u) << 16u);
    output[static_cast<uint>(base_1 + 16u)] = (((metal::min(2155905152u & 255u, 2139062143u & 255u) & 255u) | ((metal::min((2155905152u >> 8u) & 255u, (2139062143u >> 8u) & 255u) & 255u) << 8u)) | ((metal::min((2155905152u >> 16u) & 255u, (2139062143u >> 16u) & 255u) & 255u) << 16u)) | ((metal::min((2155905152u >> 24u) & 255u, (2139062143u >> 24u) & 255u) & 255u) << 24u);
    output[static_cast<uint>(base_1 + 17u)] = ((metal::max((2147516416u & 65535u) ^ 32768u, (2147450879u & 65535u) ^ 32768u) ^ 32768u) & 65535u) | (((metal::max(((2147516416u >> 16u) & 65535u) ^ 32768u, ((2147450879u >> 16u) & 65535u) ^ 32768u) ^ 32768u) & 65535u) << 16u);
    output[static_cast<uint>(base_1 + 18u)] = ((((metal::max((2155905152u & 255u) ^ 128u, (2139062143u & 255u) ^ 128u) ^ 128u) & 255u) | (((metal::max(((2155905152u >> 8u) & 255u) ^ 128u, ((2139062143u >> 8u) & 255u) ^ 128u) ^ 128u) & 255u) << 8u)) | (((metal::max(((2155905152u >> 16u) & 255u) ^ 128u, ((2139062143u >> 16u) & 255u) ^ 128u) ^ 128u) & 255u) << 16u)) | (((metal::max(((2155905152u >> 24u) & 255u) ^ 128u, ((2139062143u >> 24u) & 255u) ^ 128u) ^ 128u) & 255u) << 24u);
    output[static_cast<uint>(base_1 + 19u)] = (metal::max(2147516416u & 65535u, 2147450879u & 65535u) & 65535u) | ((metal::max((2147516416u >> 16u) & 65535u, (2147450879u >> 16u) & 65535u) & 65535u) << 16u);
    output[static_cast<uint>(base_1 + 20u)] = (((metal::max(2155905152u & 255u, 2139062143u & 255u) & 255u) | ((metal::max((2155905152u >> 8u) & 255u, (2139062143u >> 8u) & 255u) & 255u) << 8u)) | ((metal::max((2155905152u >> 16u) & 255u, (2139062143u >> 16u) & 255u) & 255u) << 16u)) | ((metal::max((2155905152u >> 24u) & 255u, (2139062143u >> 24u) & 255u) & 255u) << 24u);
    output[static_cast<uint>(base_1 + 21u)] = ((metal::min((4294967295u & 65535u) ^ 32768u, (0u & 65535u) ^ 32768u) ^ 32768u) & 65535u) | (((metal::min(((4294967295u >> 16u) & 65535u) ^ 32768u, ((0u >> 16u) & 65535u) ^ 32768u) ^ 32768u) & 65535u) << 16u);
    output[static_cast<uint>(base_1 + 22u)] = ((((metal::max((4294967295u & 255u) ^ 128u, (16843009u & 255u) ^ 128u) ^ 128u) & 255u) | (((metal::max(((4294967295u >> 8u) & 255u) ^ 128u, ((16843009u >> 8u) & 255u) ^ 128u) ^ 128u) & 255u) << 8u)) | (((metal::max(((4294967295u >> 16u) & 255u) ^ 128u, ((16843009u >> 16u) & 255u) ^ 128u) ^ 128u) & 255u) << 16u)) | (((metal::max(((4294967295u >> 24u) & 255u) ^ 128u, ((16843009u >> 24u) & 255u) ^ 128u) ^ 128u) & 255u) << 24u);
    output[static_cast<uint>(base_1 + 23u)] = (metal::min(4294967295u & 65535u, 65537u & 65535u) & 65535u) | ((metal::min((4294967295u >> 16u) & 65535u, (65537u >> 16u) & 65535u) & 65535u) << 16u);
    output[static_cast<uint>(base_1 + 24u)] = (((metal::max(4294967295u & 255u, 0u & 255u) & 255u) | ((metal::max((4294967295u >> 8u) & 255u, (0u >> 8u) & 255u) & 255u) << 8u)) | ((metal::max((4294967295u >> 16u) & 255u, (0u >> 16u) & 255u) & 255u) << 16u)) | ((metal::max((4294967295u >> 24u) & 255u, (0u >> 24u) & 255u) & 255u) << 24u);
    output[static_cast<uint>(base_1 + 25u)] = ((metal::min((2164195711u & 65535u) ^ 32768u, (2164195711u & 65535u) ^ 32768u) ^ 32768u) & 65535u) | (((metal::min(((2164195711u >> 16u) & 65535u) ^ 32768u, ((2164195711u >> 16u) & 65535u) ^ 32768u) ^ 32768u) & 65535u) << 16u);
    output[static_cast<uint>(base_1 + 26u)] = (((metal::max(2164195711u & 255u, 2164195711u & 255u) & 255u) | ((metal::max((2164195711u >> 8u) & 255u, (2164195711u >> 8u) & 255u) & 255u) << 8u)) | ((metal::max((2164195711u >> 16u) & 255u, (2164195711u >> 16u) & 255u) & 255u) << 16u)) | ((metal::max((2164195711u >> 24u) & 255u, (2164195711u >> 24u) & 255u) & 255u) << 24u);
}
