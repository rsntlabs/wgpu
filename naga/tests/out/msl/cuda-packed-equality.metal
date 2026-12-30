// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_1[1];

struct packed_equalityInput {
};
kernel void packed_equality(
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
                uint _e311 = row;
                row = _e311 + 64u;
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
            uint _e53 = base;
            output[static_cast<uint>(_e53 + 0u)] = ((((_e34 & 65535u) == (_e35 & 65535u)) ? 65535u : 0u) & 65535u) | ((((((_e34 >> 16u) & 65535u) == ((_e35 >> 16u) & 65535u)) ? 65535u : 0u) & 65535u) << 16u);
            uint _e59 = a;
            uint _e60 = b;
            uint _e98 = base;
            output[static_cast<uint>(_e98 + 1u)] = ((((((_e59 & 255u) == (_e60 & 255u)) ? 255u : 0u) & 255u) | ((((((_e59 >> 8u) & 255u) == ((_e60 >> 8u) & 255u)) ? 255u : 0u) & 255u) << 8u)) | ((((((_e59 >> 16u) & 255u) == ((_e60 >> 16u) & 255u)) ? 255u : 0u) & 255u) << 16u)) | ((((((_e59 >> 24u) & 255u) == ((_e60 >> 24u) & 255u)) ? 255u : 0u) & 255u) << 24u);
            uint _e103 = a;
            uint _e104 = b;
            uint _e122 = base;
            output[static_cast<uint>(_e122 + 2u)] = ((((_e103 & 65535u) != (_e104 & 65535u)) ? 65535u : 0u) & 65535u) | ((((((_e103 >> 16u) & 65535u) != ((_e104 >> 16u) & 65535u)) ? 65535u : 0u) & 65535u) << 16u);
            uint _e127 = a;
            uint _e128 = b;
            uint _e166 = base;
            output[static_cast<uint>(_e166 + 3u)] = ((((((_e127 & 255u) != (_e128 & 255u)) ? 255u : 0u) & 255u) | ((((((_e127 >> 8u) & 255u) != ((_e128 >> 8u) & 255u)) ? 255u : 0u) & 255u) << 8u)) | ((((((_e127 >> 16u) & 255u) != ((_e128 >> 16u) & 255u)) ? 255u : 0u) & 255u) << 16u)) | ((((((_e127 >> 24u) & 255u) != ((_e128 >> 24u) & 255u)) ? 255u : 0u) & 255u) << 24u);
            uint _e171 = a;
            uint _e172 = b;
            uint _e191 = base;
            output[static_cast<uint>(_e191 + 4u)] = ((((_e171 & 65535u) == (_e172 & 65535u)) ? 1u : 0u) & 65535u) | ((((((_e171 >> 16u) & 65535u) == ((_e172 >> 16u) & 65535u)) ? 1u : 0u) & 65535u) << 16u);
            uint _e196 = a;
            uint _e197 = b;
            uint _e236 = base;
            output[static_cast<uint>(_e236 + 5u)] = ((((((_e196 & 255u) == (_e197 & 255u)) ? 1u : 0u) & 255u) | ((((((_e196 >> 8u) & 255u) == ((_e197 >> 8u) & 255u)) ? 1u : 0u) & 255u) << 8u)) | ((((((_e196 >> 16u) & 255u) == ((_e197 >> 16u) & 255u)) ? 1u : 0u) & 255u) << 16u)) | ((((((_e196 >> 24u) & 255u) == ((_e197 >> 24u) & 255u)) ? 1u : 0u) & 255u) << 24u);
            uint _e241 = a;
            uint _e242 = b;
            uint _e261 = base;
            output[static_cast<uint>(_e261 + 6u)] = ((((_e241 & 65535u) != (_e242 & 65535u)) ? 1u : 0u) & 65535u) | ((((((_e241 >> 16u) & 65535u) != ((_e242 >> 16u) & 65535u)) ? 1u : 0u) & 65535u) << 16u);
            uint _e266 = a;
            uint _e267 = b;
            uint _e306 = base;
            output[static_cast<uint>(_e306 + 7u)] = ((((((_e266 & 255u) != (_e267 & 255u)) ? 1u : 0u) & 255u) | ((((((_e266 >> 8u) & 255u) != ((_e267 >> 8u) & 255u)) ? 1u : 0u) & 255u) << 8u)) | ((((((_e266 >> 16u) & 255u) != ((_e267 >> 16u) & 255u)) ? 1u : 0u) & 255u) << 16u)) | ((((((_e266 >> 24u) & 255u) != ((_e267 >> 24u) & 255u)) ? 1u : 0u) & 255u) << 24u);
        }
    }
    uint base_1 = (4u + (count * 8u)) + (lane * 27u);
    value = 1u;
    scale = uint {};
    bias = uint {};
    scale = 16843009u;
    bias = 0u;
    uint _e331 = value;
    value = _e331 + static_cast<uint>(1);
    uint _e335 = scale;
    uint _e337 = bias;
    uint _e338 = (_e331 * _e335) ^ _e337;
    scale_1 = uint {};
    bias_1 = uint {};
    scale_1 = 33686018u;
    bias_1 = 84215045u;
    uint _e347 = value;
    value = _e347 + static_cast<uint>(1);
    uint _e351 = scale_1;
    uint _e353 = bias_1;
    uint _e354 = (_e347 * _e351) ^ _e353;
    output[static_cast<uint>(base_1 + 0u)] = ((((_e338 & 65535u) == (_e354 & 65535u)) ? 65535u : 0u) & 65535u) | ((((((_e338 >> 16u) & 65535u) == ((_e354 >> 16u) & 65535u)) ? 65535u : 0u) & 65535u) << 16u);
    scale_2 = uint {};
    bias_2 = uint {};
    scale_2 = 16843009u;
    bias_2 = 0u;
    uint _e385 = value;
    value = _e385 + static_cast<uint>(1);
    uint _e389 = scale_2;
    uint _e391 = bias_2;
    uint _e392 = (_e385 * _e389) ^ _e391;
    scale_3 = uint {};
    bias_3 = uint {};
    scale_3 = 33686018u;
    bias_3 = 185273099u;
    uint _e401 = value;
    value = _e401 + static_cast<uint>(1);
    uint _e405 = scale_3;
    uint _e407 = bias_3;
    uint _e408 = (_e401 * _e405) ^ _e407;
    output[static_cast<uint>(base_1 + 1u)] = ((((((_e392 & 255u) == (_e408 & 255u)) ? 255u : 0u) & 255u) | ((((((_e392 >> 8u) & 255u) == ((_e408 >> 8u) & 255u)) ? 255u : 0u) & 255u) << 8u)) | ((((((_e392 >> 16u) & 255u) == ((_e408 >> 16u) & 255u)) ? 255u : 0u) & 255u) << 16u)) | ((((((_e392 >> 24u) & 255u) == ((_e408 >> 24u) & 255u)) ? 255u : 0u) & 255u) << 24u);
    scale_4 = uint {};
    bias_4 = uint {};
    scale_4 = 16843009u;
    bias_4 = 0u;
    uint _e458 = value;
    value = _e458 + static_cast<uint>(1);
    uint _e462 = scale_4;
    uint _e464 = bias_4;
    uint _e465 = (_e458 * _e462) ^ _e464;
    scale_5 = uint {};
    bias_5 = uint {};
    scale_5 = 33686018u;
    bias_5 = 151587081u;
    uint _e474 = value;
    value = _e474 + static_cast<uint>(1);
    uint _e478 = scale_5;
    uint _e480 = bias_5;
    uint _e481 = (_e474 * _e478) ^ _e480;
    output[static_cast<uint>(base_1 + 2u)] = ((((_e465 & 65535u) != (_e481 & 65535u)) ? 65535u : 0u) & 65535u) | ((((((_e465 >> 16u) & 65535u) != ((_e481 >> 16u) & 65535u)) ? 65535u : 0u) & 65535u) << 16u);
    scale_6 = uint {};
    bias_6 = uint {};
    scale_6 = 16843009u;
    bias_6 = 0u;
    uint _e511 = value;
    value = _e511 + static_cast<uint>(1);
    uint _e515 = scale_6;
    uint _e517 = bias_6;
    uint _e518 = (_e511 * _e515) ^ _e517;
    scale_7 = uint {};
    bias_7 = uint {};
    scale_7 = 33686018u;
    bias_7 = 387389207u;
    uint _e527 = value;
    value = _e527 + static_cast<uint>(1);
    uint _e531 = scale_7;
    uint _e533 = bias_7;
    uint _e534 = (_e527 * _e531) ^ _e533;
    output[static_cast<uint>(base_1 + 3u)] = ((((((_e518 & 255u) != (_e534 & 255u)) ? 255u : 0u) & 255u) | ((((((_e518 >> 8u) & 255u) != ((_e534 >> 8u) & 255u)) ? 255u : 0u) & 255u) << 8u)) | ((((((_e518 >> 16u) & 255u) != ((_e534 >> 16u) & 255u)) ? 255u : 0u) & 255u) << 16u)) | ((((((_e518 >> 24u) & 255u) != ((_e534 >> 24u) & 255u)) ? 255u : 0u) & 255u) << 24u);
    scale_8 = uint {};
    bias_8 = uint {};
    scale_8 = 16843009u;
    bias_8 = 0u;
    uint _e584 = value;
    value = _e584 + static_cast<uint>(1);
    uint _e588 = scale_8;
    uint _e590 = bias_8;
    uint _e591 = (_e584 * _e588) ^ _e590;
    scale_9 = uint {};
    bias_9 = uint {};
    scale_9 = 33686018u;
    bias_9 = 488447261u;
    uint _e600 = value;
    value = _e600 + static_cast<uint>(1);
    uint _e604 = scale_9;
    uint _e606 = bias_9;
    uint _e607 = (_e600 * _e604) ^ _e606;
    output[static_cast<uint>(base_1 + 4u)] = ((((_e591 & 65535u) == (_e607 & 65535u)) ? 1u : 0u) & 65535u) | ((((((_e591 >> 16u) & 65535u) == ((_e607 >> 16u) & 65535u)) ? 1u : 0u) & 65535u) << 16u);
    scale_10 = uint {};
    bias_10 = uint {};
    scale_10 = 16843009u;
    bias_10 = 0u;
    uint _e638 = value;
    value = _e638 + static_cast<uint>(1);
    uint _e642 = scale_10;
    uint _e644 = bias_10;
    uint _e645 = (_e638 * _e642) ^ _e644;
    scale_11 = uint {};
    bias_11 = uint {};
    scale_11 = 33686018u;
    bias_11 = 320017171u;
    uint _e654 = value;
    value = _e654 + static_cast<uint>(1);
    uint _e658 = scale_11;
    uint _e660 = bias_11;
    uint _e661 = (_e654 * _e658) ^ _e660;
    output[static_cast<uint>(base_1 + 5u)] = ((((((_e645 & 255u) == (_e661 & 255u)) ? 1u : 0u) & 255u) | ((((((_e645 >> 8u) & 255u) == ((_e661 >> 8u) & 255u)) ? 1u : 0u) & 255u) << 8u)) | ((((((_e645 >> 16u) & 255u) == ((_e661 >> 16u) & 255u)) ? 1u : 0u) & 255u) << 16u)) | ((((((_e645 >> 24u) & 255u) == ((_e661 >> 24u) & 255u)) ? 1u : 0u) & 255u) << 24u);
    scale_12 = uint {};
    bias_12 = uint {};
    scale_12 = 16843009u;
    bias_12 = 0u;
    uint _e712 = value;
    value = _e712 + static_cast<uint>(1);
    uint _e716 = scale_12;
    uint _e718 = bias_12;
    uint _e719 = (_e712 * _e716) ^ _e718;
    scale_13 = uint {};
    bias_13 = uint {};
    scale_13 = 33686018u;
    bias_13 = 286331153u;
    uint _e728 = value;
    value = _e728 + static_cast<uint>(1);
    uint _e732 = scale_13;
    uint _e734 = bias_13;
    uint _e735 = (_e728 * _e732) ^ _e734;
    output[static_cast<uint>(base_1 + 6u)] = ((((_e719 & 65535u) != (_e735 & 65535u)) ? 1u : 0u) & 65535u) | ((((((_e719 >> 16u) & 65535u) != ((_e735 >> 16u) & 65535u)) ? 1u : 0u) & 65535u) << 16u);
    scale_14 = uint {};
    bias_14 = uint {};
    scale_14 = 16843009u;
    bias_14 = 0u;
    uint _e766 = value;
    value = _e766 + static_cast<uint>(1);
    uint _e770 = scale_14;
    uint _e772 = bias_14;
    uint _e773 = (_e766 * _e770) ^ _e772;
    scale_15 = uint {};
    bias_15 = uint {};
    scale_15 = 33686018u;
    bias_15 = 791621423u;
    uint _e782 = value;
    value = _e782 + static_cast<uint>(1);
    uint _e786 = scale_15;
    uint _e788 = bias_15;
    uint _e789 = (_e782 * _e786) ^ _e788;
    output[static_cast<uint>(base_1 + 7u)] = ((((((_e773 & 255u) != (_e789 & 255u)) ? 1u : 0u) & 255u) | ((((((_e773 >> 8u) & 255u) != ((_e789 >> 8u) & 255u)) ? 1u : 0u) & 255u) << 8u)) | ((((((_e773 >> 16u) & 255u) != ((_e789 >> 16u) & 255u)) ? 1u : 0u) & 255u) << 16u)) | ((((((_e773 >> 24u) & 255u) != ((_e789 >> 24u) & 255u)) ? 1u : 0u) & 255u) << 24u);
    uint _e832 = value;
    value = _e832 + static_cast<uint>(1);
    uint _e853 = ((((_e832 & 65535u) == (4294967295u & 65535u)) ? 65535u : 0u) & 65535u) | ((((((_e832 >> 16u) & 65535u) == ((4294967295u >> 16u) & 65535u)) ? 65535u : 0u) & 65535u) << 16u);
    output[static_cast<uint>(base_1 + 8u)] = ((((_e853 & 65535u) == (4294967295u & 65535u)) ? 65535u : 0u) & 65535u) | ((((((_e853 >> 16u) & 65535u) == ((4294967295u >> 16u) & 65535u)) ? 65535u : 0u) & 65535u) << 16u);
    if ((lane & 1u) == 0u) {
        uint _e880 = value;
        value = _e880 + static_cast<uint>(1);
        uint _e884 = value;
        value = _e884 + static_cast<uint>(1);
        local = ((((_e880 & 65535u) != (_e884 & 65535u)) ? 1u : 0u) & 65535u) | ((((((_e880 >> 16u) & 65535u) != ((_e884 >> 16u) & 65535u)) ? 1u : 0u) & 65535u) << 16u);
    } else {
        local = 0u;
    }
    uint _e909 = value;
    output[static_cast<uint>(base_1 + 9u)] = _e909;
    local_1 = false;
    if (false) {
        uint _e916 = value;
        value = _e916 + static_cast<uint>(1);
        uint _e920 = value;
        value = _e920 + static_cast<uint>(1);
        local_1 = (((((((_e916 & 255u) == (_e920 & 255u)) ? 255u : 0u) & 255u) | ((((((_e916 >> 8u) & 255u) == ((_e920 >> 8u) & 255u)) ? 255u : 0u) & 255u) << 8u)) | ((((((_e916 >> 16u) & 255u) == ((_e920 >> 16u) & 255u)) ? 255u : 0u) & 255u) << 16u)) | ((((((_e916 >> 24u) & 255u) == ((_e920 >> 24u) & 255u)) ? 255u : 0u) & 255u) << 24u)) != 0u;
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e965 = value;
        value = _e965 + static_cast<uint>(1);
        uint _e969 = value;
        value = _e969 + static_cast<uint>(1);
        local_2 = (((((((_e965 & 255u) == (_e969 & 255u)) ? 1u : 0u) & 255u) | ((((((_e965 >> 8u) & 255u) == ((_e969 >> 8u) & 255u)) ? 1u : 0u) & 255u) << 8u)) | ((((((_e965 >> 16u) & 255u) == ((_e969 >> 16u) & 255u)) ? 1u : 0u) & 255u) << 16u)) | ((((((_e965 >> 24u) & 255u) == ((_e969 >> 24u) & 255u)) ? 1u : 0u) & 255u) << 24u)) != 0u;
    }
    uint _e1013 = value;
    value = _e1013 + static_cast<uint>(1);
    uint _e1017 = value;
    value = _e1017 + static_cast<uint>(1);
    uint _e1021 = value;
    output[static_cast<uint>(base_1 + 10u)] = _e1021;
    index = 1u;
    uint _e1028 = index;
    index = _e1028 + static_cast<uint>(1);
    uint _e1033 = input[_e1028];
    uint _e1034 = index;
    index = _e1034 + static_cast<uint>(1);
    uint _e1039 = input[_e1034];
    output[static_cast<uint>(base_1 + 11u)] = ((((((_e1033 & 255u) == (_e1039 & 255u)) ? 1u : 0u) & 255u) | ((((((_e1033 >> 8u) & 255u) == ((_e1039 >> 8u) & 255u)) ? 1u : 0u) & 255u) << 8u)) | ((((((_e1033 >> 16u) & 255u) == ((_e1039 >> 16u) & 255u)) ? 1u : 0u) & 255u) << 16u)) | ((((((_e1033 >> 24u) & 255u) == ((_e1039 >> 24u) & 255u)) ? 1u : 0u) & 255u) << 24u);
    uint _e1082 = index;
    output[static_cast<uint>(base_1 + 12u)] = _e1082;
    output[static_cast<uint>(base_1 + 13u)] = ((((2164195711u & 65535u) == (2164195711u & 65535u)) ? 65535u : 0u) & 65535u) | ((((((2164195711u >> 16u) & 65535u) == ((2164195711u >> 16u) & 65535u)) ? 65535u : 0u) & 65535u) << 16u);
    output[static_cast<uint>(base_1 + 14u)] = ((((((2164195711u & 255u) == (2164195711u & 255u)) ? 255u : 0u) & 255u) | ((((((2164195711u >> 8u) & 255u) == ((2164195711u >> 8u) & 255u)) ? 255u : 0u) & 255u) << 8u)) | ((((((2164195711u >> 16u) & 255u) == ((2164195711u >> 16u) & 255u)) ? 255u : 0u) & 255u) << 16u)) | ((((((2164195711u >> 24u) & 255u) == ((2164195711u >> 24u) & 255u)) ? 255u : 0u) & 255u) << 24u);
    output[static_cast<uint>(base_1 + 15u)] = ((((2164195711u & 65535u) != (2164195711u & 65535u)) ? 65535u : 0u) & 65535u) | ((((((2164195711u >> 16u) & 65535u) != ((2164195711u >> 16u) & 65535u)) ? 65535u : 0u) & 65535u) << 16u);
    output[static_cast<uint>(base_1 + 16u)] = ((((((2164195711u & 255u) != (2164195711u & 255u)) ? 255u : 0u) & 255u) | ((((((2164195711u >> 8u) & 255u) != ((2164195711u >> 8u) & 255u)) ? 255u : 0u) & 255u) << 8u)) | ((((((2164195711u >> 16u) & 255u) != ((2164195711u >> 16u) & 255u)) ? 255u : 0u) & 255u) << 16u)) | ((((((2164195711u >> 24u) & 255u) != ((2164195711u >> 24u) & 255u)) ? 255u : 0u) & 255u) << 24u);
    output[static_cast<uint>(base_1 + 17u)] = ((((2164195711u & 65535u) == (2164195711u & 65535u)) ? 1u : 0u) & 65535u) | ((((((2164195711u >> 16u) & 65535u) == ((2164195711u >> 16u) & 65535u)) ? 1u : 0u) & 65535u) << 16u);
    output[static_cast<uint>(base_1 + 18u)] = ((((((2164195711u & 255u) == (2164195711u & 255u)) ? 1u : 0u) & 255u) | ((((((2164195711u >> 8u) & 255u) == ((2164195711u >> 8u) & 255u)) ? 1u : 0u) & 255u) << 8u)) | ((((((2164195711u >> 16u) & 255u) == ((2164195711u >> 16u) & 255u)) ? 1u : 0u) & 255u) << 16u)) | ((((((2164195711u >> 24u) & 255u) == ((2164195711u >> 24u) & 255u)) ? 1u : 0u) & 255u) << 24u);
    output[static_cast<uint>(base_1 + 19u)] = ((((2164195711u & 65535u) != (2164195711u & 65535u)) ? 1u : 0u) & 65535u) | ((((((2164195711u >> 16u) & 65535u) != ((2164195711u >> 16u) & 65535u)) ? 1u : 0u) & 65535u) << 16u);
    output[static_cast<uint>(base_1 + 20u)] = ((((((2164195711u & 255u) != (2164195711u & 255u)) ? 1u : 0u) & 255u) | ((((((2164195711u >> 8u) & 255u) != ((2164195711u >> 8u) & 255u)) ? 1u : 0u) & 255u) << 8u)) | ((((((2164195711u >> 16u) & 255u) != ((2164195711u >> 16u) & 255u)) ? 1u : 0u) & 255u) << 16u)) | ((((((2164195711u >> 24u) & 255u) != ((2164195711u >> 24u) & 255u)) ? 1u : 0u) & 255u) << 24u);
    output[static_cast<uint>(base_1 + 21u)] = ((((305419896u & 65535u) == (305441741u & 65535u)) ? 65535u : 0u) & 65535u) | ((((((305419896u >> 16u) & 65535u) == ((305441741u >> 16u) & 65535u)) ? 65535u : 0u) & 65535u) << 16u);
    output[static_cast<uint>(base_1 + 22u)] = ((((305419896u & 65535u) != (305441741u & 65535u)) ? 65535u : 0u) & 65535u) | ((((((305419896u >> 16u) & 65535u) != ((305441741u >> 16u) & 65535u)) ? 65535u : 0u) & 65535u) << 16u);
    output[static_cast<uint>(base_1 + 23u)] = ((((305419896u & 65535u) == (305441741u & 65535u)) ? 1u : 0u) & 65535u) | ((((((305419896u >> 16u) & 65535u) == ((305441741u >> 16u) & 65535u)) ? 1u : 0u) & 65535u) << 16u);
    output[static_cast<uint>(base_1 + 24u)] = ((((305419896u & 65535u) != (305441741u & 65535u)) ? 1u : 0u) & 65535u) | ((((((305419896u >> 16u) & 65535u) != ((305441741u >> 16u) & 65535u)) ? 1u : 0u) & 65535u) << 16u);
    output[static_cast<uint>(base_1 + 25u)] = ((((((2155819778u & 255u) == (2139108097u & 255u)) ? 1u : 0u) & 255u) | ((((((2155819778u >> 8u) & 255u) == ((2139108097u >> 8u) & 255u)) ? 1u : 0u) & 255u) << 8u)) | ((((((2155819778u >> 16u) & 255u) == ((2139108097u >> 16u) & 255u)) ? 1u : 0u) & 255u) << 16u)) | ((((((2155819778u >> 24u) & 255u) == ((2139108097u >> 24u) & 255u)) ? 1u : 0u) & 255u) << 24u);
    output[static_cast<uint>(base_1 + 26u)] = ((((((2155819778u & 255u) != (2139108097u & 255u)) ? 1u : 0u) & 255u) | ((((((2155819778u >> 8u) & 255u) != ((2139108097u >> 8u) & 255u)) ? 1u : 0u) & 255u) << 8u)) | ((((((2155819778u >> 16u) & 255u) != ((2139108097u >> 16u) & 255u)) ? 1u : 0u) & 255u) << 16u)) | ((((((2155819778u >> 24u) & 255u) != ((2139108097u >> 24u) & 255u)) ? 1u : 0u) & 255u) << 24u);
}
