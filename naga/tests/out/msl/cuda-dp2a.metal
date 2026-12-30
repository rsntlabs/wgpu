// language: metal1.2
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_1[1];
int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}


struct dp2aInput {
};
kernel void dp2a(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1& output [[buffer(0)]]
, device type_1 const& input [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    uint row = {};
    uint at = {};
    uint a = {};
    uint b = {};
    uint accumulator = {};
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
                uint _e200 = row;
                row = _e200 + 4u;
            }
            loop_init = false;
            uint _e8 = row;
            if (_e8 < count) {
            } else {
                break;
            }
            uint _e10 = row;
            at = 1u + (_e10 * 3u);
            uint _e16 = at;
            uint _e18 = input[_e16];
            a = _e18;
            uint _e20 = at;
            uint _e25 = input[static_cast<uint>(_e20 + 1u)];
            b = _e25;
            uint _e27 = at;
            uint _e32 = input[static_cast<uint>(_e27 + 2u)];
            accumulator = _e32;
            uint _e34 = row;
            base = 4u + (_e34 * 4u);
            uint _e40 = a;
            int _e41 = static_cast<int>(_e40);
            uint _e42 = b;
            int _e43 = static_cast<int>(_e42);
            uint _e44 = accumulator;
            uint _e61 = as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(0) + as_type<uint>(as_type<int>(as_type<uint>(metal::extract_bits(_e41, metal::min(0u, 32u), metal::min(16u, 32u - metal::min(0u, 32u)))) * as_type<uint>(metal::extract_bits(_e43, metal::min(0u, 32u), metal::min(8u, 32u - metal::min(0u, 32u)))))))) + as_type<uint>(as_type<int>(as_type<uint>(metal::extract_bits(_e41, metal::min(16u, 32u), metal::min(16u, 32u - metal::min(16u, 32u)))) * as_type<uint>(metal::extract_bits(_e43, metal::min(8u, 32u), metal::min(8u, 32u - metal::min(8u, 32u))))))));
            uint _e62 = as_type<uint>(static_cast<int>(_e44));
            uint _e66 = (_e61 & 65535u) + (_e62 & 65535u);
            uint _e79 = base;
            output[_e79] = static_cast<uint>(as_type<int>((((((_e61 >> 16u) + (_e62 >> 16u)) + (_e66 >> 16u)) & 65535u) << 16u) | (_e66 & 65535u)));
            uint _e82 = a;
            int _e83 = static_cast<int>(_e82);
            uint _e84 = b;
            int _e85 = static_cast<int>(_e84);
            uint _e86 = accumulator;
            uint _e103 = as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(0) + as_type<uint>(as_type<int>(as_type<uint>(metal::extract_bits(_e83, metal::min(0u, 32u), metal::min(16u, 32u - metal::min(0u, 32u)))) * as_type<uint>(metal::extract_bits(_e85, metal::min(16u, 32u), metal::min(8u, 32u - metal::min(16u, 32u)))))))) + as_type<uint>(as_type<int>(as_type<uint>(metal::extract_bits(_e83, metal::min(16u, 32u), metal::min(16u, 32u - metal::min(16u, 32u)))) * as_type<uint>(metal::extract_bits(_e85, metal::min(24u, 32u), metal::min(8u, 32u - metal::min(24u, 32u))))))));
            uint _e104 = as_type<uint>(static_cast<int>(_e86));
            uint _e108 = (_e103 & 65535u) + (_e104 & 65535u);
            uint _e121 = base;
            output[static_cast<uint>(_e121 + 1u)] = static_cast<uint>(as_type<int>((((((_e103 >> 16u) + (_e104 >> 16u)) + (_e108 >> 16u)) & 65535u) << 16u) | (_e108 & 65535u)));
            uint _e126 = a;
            uint _e127 = b;
            uint _e128 = accumulator;
            uint _e143 = (0u + (metal::extract_bits(_e126, metal::min(0u, 32u), metal::min(16u, 32u - metal::min(0u, 32u))) * metal::extract_bits(_e127, metal::min(0u, 32u), metal::min(8u, 32u - metal::min(0u, 32u))))) + (metal::extract_bits(_e126, metal::min(16u, 32u), metal::min(16u, 32u - metal::min(16u, 32u))) * metal::extract_bits(_e127, metal::min(8u, 32u), metal::min(8u, 32u - metal::min(8u, 32u))));
            uint _e147 = (_e143 & 65535u) + (_e128 & 65535u);
            uint _e158 = base;
            output[static_cast<uint>(_e158 + 2u)] = (((((_e143 >> 16u) + (_e128 >> 16u)) + (_e147 >> 16u)) & 65535u) << 16u) | (_e147 & 65535u);
            uint _e163 = a;
            uint _e164 = b;
            uint _e165 = accumulator;
            uint _e180 = (0u + (metal::extract_bits(_e163, metal::min(0u, 32u), metal::min(16u, 32u - metal::min(0u, 32u))) * metal::extract_bits(_e164, metal::min(16u, 32u), metal::min(8u, 32u - metal::min(16u, 32u))))) + (metal::extract_bits(_e163, metal::min(16u, 32u), metal::min(16u, 32u - metal::min(16u, 32u))) * metal::extract_bits(_e164, metal::min(24u, 32u), metal::min(8u, 32u - metal::min(24u, 32u))));
            uint _e184 = (_e180 & 65535u) + (_e165 & 65535u);
            uint _e195 = base;
            output[static_cast<uint>(_e195 + 3u)] = (((((_e180 >> 16u) + (_e165 >> 16u)) + (_e184 >> 16u)) & 65535u) << 16u) | (_e184 & 65535u);
        }
    }
    uint base_1 = (4u + (count * 4u)) + (lane * 12u);
    value = 1u;
    scale = uint {};
    bias = uint {};
    scale = 16909060u;
    bias = 2164195711u;
    uint _e220 = value;
    value = _e220 + static_cast<uint>(1);
    uint _e224 = scale;
    uint _e226 = bias;
    uint _e227 = (_e220 * _e224) ^ _e226;
    scale_1 = uint {};
    bias_1 = uint {};
    scale_1 = 50661129u;
    bias_1 = 4261576960u;
    uint _e236 = value;
    value = _e236 + static_cast<uint>(1);
    uint _e240 = scale_1;
    uint _e242 = bias_1;
    uint _e243 = (_e236 * _e240) ^ _e242;
    scale_2 = uint {};
    bias_2 = uint {};
    scale_2 = 17u;
    bias_2 = 0u;
    uint _e252 = value;
    value = _e252 + static_cast<uint>(1);
    uint _e256 = scale_2;
    uint _e258 = bias_2;
    uint _e262 = static_cast<uint>(naga_neg(static_cast<int>((_e252 * _e256) ^ _e258)));
    uint _e277 = (0u + (metal::extract_bits(_e227, metal::min(0u, 32u), metal::min(16u, 32u - metal::min(0u, 32u))) * metal::extract_bits(_e243, metal::min(0u, 32u), metal::min(8u, 32u - metal::min(0u, 32u))))) + (metal::extract_bits(_e227, metal::min(16u, 32u), metal::min(16u, 32u - metal::min(16u, 32u))) * metal::extract_bits(_e243, metal::min(8u, 32u), metal::min(8u, 32u - metal::min(8u, 32u))));
    uint _e281 = (_e277 & 65535u) + (_e262 & 65535u);
    output[base_1] = (((((_e277 >> 16u) + (_e262 >> 16u)) + (_e281 >> 16u)) & 65535u) << 16u) | (_e281 & 65535u);
    scale_3 = uint {};
    bias_3 = uint {};
    scale_3 = 16909060u;
    bias_3 = 2164195711u;
    uint _e302 = value;
    value = _e302 + static_cast<uint>(1);
    uint _e306 = scale_3;
    uint _e308 = bias_3;
    uint _e309 = (_e302 * _e306) ^ _e308;
    scale_4 = uint {};
    bias_4 = uint {};
    scale_4 = 50661129u;
    bias_4 = 4261576960u;
    uint _e318 = value;
    value = _e318 + static_cast<uint>(1);
    uint _e322 = scale_4;
    uint _e324 = bias_4;
    uint _e325 = (_e318 * _e322) ^ _e324;
    scale_5 = uint {};
    bias_5 = uint {};
    scale_5 = 17u;
    bias_5 = 0u;
    uint _e334 = value;
    value = _e334 + static_cast<uint>(1);
    uint _e338 = scale_5;
    uint _e340 = bias_5;
    uint _e344 = static_cast<uint>(naga_neg(static_cast<int>((_e334 * _e338) ^ _e340)));
    uint _e359 = (0u + (metal::extract_bits(_e309, metal::min(0u, 32u), metal::min(16u, 32u - metal::min(0u, 32u))) * metal::extract_bits(_e325, metal::min(16u, 32u), metal::min(8u, 32u - metal::min(16u, 32u))))) + (metal::extract_bits(_e309, metal::min(16u, 32u), metal::min(16u, 32u - metal::min(16u, 32u))) * metal::extract_bits(_e325, metal::min(24u, 32u), metal::min(8u, 32u - metal::min(24u, 32u))));
    uint _e363 = (_e359 & 65535u) + (_e344 & 65535u);
    output[static_cast<uint>(base_1 + 1u)] = (((((_e359 >> 16u) + (_e344 >> 16u)) + (_e363 >> 16u)) & 65535u) << 16u) | (_e363 & 65535u);
    scale_6 = uint {};
    bias_6 = uint {};
    scale_6 = 16909060u;
    bias_6 = 2164195711u;
    uint _e386 = value;
    value = _e386 + static_cast<uint>(1);
    uint _e390 = scale_6;
    uint _e392 = bias_6;
    int _e394 = static_cast<int>((_e386 * _e390) ^ _e392);
    scale_7 = uint {};
    bias_7 = uint {};
    scale_7 = 50661129u;
    bias_7 = 4261576960u;
    uint _e403 = value;
    value = _e403 + static_cast<uint>(1);
    uint _e407 = scale_7;
    uint _e409 = bias_7;
    int _e411 = static_cast<int>((_e403 * _e407) ^ _e409);
    scale_8 = uint {};
    bias_8 = uint {};
    scale_8 = 17u;
    bias_8 = 0u;
    uint _e420 = value;
    value = _e420 + static_cast<uint>(1);
    uint _e424 = scale_8;
    uint _e426 = bias_8;
    uint _e445 = as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(0) + as_type<uint>(as_type<int>(as_type<uint>(metal::extract_bits(_e394, metal::min(0u, 32u), metal::min(16u, 32u - metal::min(0u, 32u)))) * as_type<uint>(metal::extract_bits(_e411, metal::min(0u, 32u), metal::min(8u, 32u - metal::min(0u, 32u)))))))) + as_type<uint>(as_type<int>(as_type<uint>(metal::extract_bits(_e394, metal::min(16u, 32u), metal::min(16u, 32u - metal::min(16u, 32u)))) * as_type<uint>(metal::extract_bits(_e411, metal::min(8u, 32u), metal::min(8u, 32u - metal::min(8u, 32u))))))));
    uint _e446 = as_type<uint>(naga_neg(static_cast<int>((_e420 * _e424) ^ _e426)));
    uint _e450 = (_e445 & 65535u) + (_e446 & 65535u);
    output[static_cast<uint>(base_1 + 2u)] = static_cast<uint>(as_type<int>((((((_e445 >> 16u) + (_e446 >> 16u)) + (_e450 >> 16u)) & 65535u) << 16u) | (_e450 & 65535u)));
    scale_9 = uint {};
    bias_9 = uint {};
    scale_9 = 16909060u;
    bias_9 = 2164195711u;
    uint _e475 = value;
    value = _e475 + static_cast<uint>(1);
    uint _e479 = scale_9;
    uint _e481 = bias_9;
    int _e483 = static_cast<int>((_e475 * _e479) ^ _e481);
    scale_10 = uint {};
    bias_10 = uint {};
    scale_10 = 50661129u;
    bias_10 = 4261576960u;
    uint _e492 = value;
    value = _e492 + static_cast<uint>(1);
    uint _e496 = scale_10;
    uint _e498 = bias_10;
    int _e500 = static_cast<int>((_e492 * _e496) ^ _e498);
    scale_11 = uint {};
    bias_11 = uint {};
    scale_11 = 17u;
    bias_11 = 0u;
    uint _e509 = value;
    value = _e509 + static_cast<uint>(1);
    uint _e513 = scale_11;
    uint _e515 = bias_11;
    uint _e534 = as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(0) + as_type<uint>(as_type<int>(as_type<uint>(metal::extract_bits(_e483, metal::min(0u, 32u), metal::min(16u, 32u - metal::min(0u, 32u)))) * as_type<uint>(metal::extract_bits(_e500, metal::min(16u, 32u), metal::min(8u, 32u - metal::min(16u, 32u)))))))) + as_type<uint>(as_type<int>(as_type<uint>(metal::extract_bits(_e483, metal::min(16u, 32u), metal::min(16u, 32u - metal::min(16u, 32u)))) * as_type<uint>(metal::extract_bits(_e500, metal::min(24u, 32u), metal::min(8u, 32u - metal::min(24u, 32u))))))));
    uint _e535 = as_type<uint>(naga_neg(static_cast<int>((_e509 * _e513) ^ _e515)));
    uint _e539 = (_e534 & 65535u) + (_e535 & 65535u);
    output[static_cast<uint>(base_1 + 3u)] = static_cast<uint>(as_type<int>((((((_e534 >> 16u) + (_e535 >> 16u)) + (_e539 >> 16u)) & 65535u) << 16u) | (_e539 & 65535u)));
    if ((lane & 1u) == 0u) {
        uint _e560 = value;
        value = _e560 + static_cast<uint>(1);
        uint _e564 = value;
        value = _e564 + static_cast<uint>(1);
        uint _e568 = value;
        value = _e568 + static_cast<uint>(1);
        uint _e586 = (0u + (metal::extract_bits(_e560, metal::min(0u, 32u), metal::min(16u, 32u - metal::min(0u, 32u))) * metal::extract_bits(_e564, metal::min(0u, 32u), metal::min(8u, 32u - metal::min(0u, 32u))))) + (metal::extract_bits(_e560, metal::min(16u, 32u), metal::min(16u, 32u - metal::min(16u, 32u))) * metal::extract_bits(_e564, metal::min(8u, 32u), metal::min(8u, 32u - metal::min(8u, 32u))));
        uint _e590 = (_e586 & 65535u) + (_e568 & 65535u);
        local = (((((_e586 >> 16u) + (_e568 >> 16u)) + (_e590 >> 16u)) & 65535u) << 16u) | (_e590 & 65535u);
    } else {
        local = 0u;
    }
    uint _e604 = value;
    output[static_cast<uint>(base_1 + 4u)] = _e604;
    local_1 = false;
    if (false) {
        uint _e611 = value;
        value = _e611 + static_cast<uint>(1);
        uint _e615 = value;
        value = _e615 + static_cast<uint>(1);
        uint _e619 = value;
        value = _e619 + static_cast<uint>(1);
        uint _e637 = (0u + (metal::extract_bits(_e611, metal::min(0u, 32u), metal::min(16u, 32u - metal::min(0u, 32u))) * metal::extract_bits(_e615, metal::min(16u, 32u), metal::min(8u, 32u - metal::min(16u, 32u))))) + (metal::extract_bits(_e611, metal::min(16u, 32u), metal::min(16u, 32u - metal::min(16u, 32u))) * metal::extract_bits(_e615, metal::min(24u, 32u), metal::min(8u, 32u - metal::min(24u, 32u))));
        uint _e641 = (_e637 & 65535u) + (_e619 & 65535u);
        local_1 = ((((((_e637 >> 16u) + (_e619 >> 16u)) + (_e641 >> 16u)) & 65535u) << 16u) | (_e641 & 65535u)) != 0u;
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e656 = value;
        value = _e656 + static_cast<uint>(1);
        uint _e660 = value;
        value = _e660 + static_cast<uint>(1);
        uint _e664 = value;
        value = _e664 + static_cast<uint>(1);
        uint _e682 = (0u + (metal::extract_bits(_e656, metal::min(0u, 32u), metal::min(16u, 32u - metal::min(0u, 32u))) * metal::extract_bits(_e660, metal::min(0u, 32u), metal::min(8u, 32u - metal::min(0u, 32u))))) + (metal::extract_bits(_e656, metal::min(16u, 32u), metal::min(16u, 32u - metal::min(16u, 32u))) * metal::extract_bits(_e660, metal::min(8u, 32u), metal::min(8u, 32u - metal::min(8u, 32u))));
        uint _e686 = (_e682 & 65535u) + (_e664 & 65535u);
        local_2 = ((((((_e682 >> 16u) + (_e664 >> 16u)) + (_e686 >> 16u)) & 65535u) << 16u) | (_e686 & 65535u)) != 0u;
    }
    uint _e699 = value;
    value = _e699 + static_cast<uint>(1);
    uint _e703 = value;
    value = _e703 + static_cast<uint>(1);
    uint _e707 = value;
    value = _e707 + static_cast<uint>(1);
    uint _e711 = value;
    output[static_cast<uint>(base_1 + 5u)] = _e711;
    index = 1u;
    uint _e718 = index;
    index = _e718 + static_cast<uint>(1);
    uint _e723 = input[_e718];
    uint _e724 = index;
    index = _e724 + static_cast<uint>(1);
    uint _e729 = input[_e724];
    uint _e730 = index;
    index = _e730 + static_cast<uint>(1);
    uint _e735 = input[_e730];
    uint _e750 = (0u + (metal::extract_bits(_e723, metal::min(0u, 32u), metal::min(16u, 32u - metal::min(0u, 32u))) * metal::extract_bits(_e729, metal::min(0u, 32u), metal::min(8u, 32u - metal::min(0u, 32u))))) + (metal::extract_bits(_e723, metal::min(16u, 32u), metal::min(16u, 32u - metal::min(16u, 32u))) * metal::extract_bits(_e729, metal::min(8u, 32u), metal::min(8u, 32u - metal::min(8u, 32u))));
    uint _e754 = (_e750 & 65535u) + (_e735 & 65535u);
    output[static_cast<uint>(base_1 + 6u)] = (((((_e750 >> 16u) + (_e735 >> 16u)) + (_e754 >> 16u)) & 65535u) << 16u) | (_e754 & 65535u);
    uint _e769 = index;
    output[static_cast<uint>(base_1 + 7u)] = _e769;
    uint _e790 = (0u + (metal::extract_bits(4294967295u, metal::min(0u, 32u), metal::min(16u, 32u - metal::min(0u, 32u))) * metal::extract_bits(4294967295u, metal::min(0u, 32u), metal::min(8u, 32u - metal::min(0u, 32u))))) + (metal::extract_bits(4294967295u, metal::min(16u, 32u), metal::min(16u, 32u - metal::min(16u, 32u))) * metal::extract_bits(4294967295u, metal::min(8u, 32u), metal::min(8u, 32u - metal::min(8u, 32u))));
    uint _e795 = (_e790 & 65535u) + (4294967295u & 65535u);
    output[static_cast<uint>(base_1 + 8u)] = (((((_e790 >> 16u) + (4294967295u >> 16u)) + (_e795 >> 16u)) & 65535u) << 16u) | (_e795 & 65535u);
    uint _e826 = (0u + (metal::extract_bits(4294967295u, metal::min(0u, 32u), metal::min(16u, 32u - metal::min(0u, 32u))) * metal::extract_bits(4294967295u, metal::min(16u, 32u), metal::min(8u, 32u - metal::min(16u, 32u))))) + (metal::extract_bits(4294967295u, metal::min(16u, 32u), metal::min(16u, 32u - metal::min(16u, 32u))) * metal::extract_bits(4294967295u, metal::min(24u, 32u), metal::min(8u, 32u - metal::min(24u, 32u))));
    uint _e831 = (_e826 & 65535u) + (4294967295u & 65535u);
    output[static_cast<uint>(base_1 + 9u)] = (((((_e826 >> 16u) + (4294967295u >> 16u)) + (_e831 >> 16u)) & 65535u) << 16u) | (_e831 & 65535u);
    int _e847 = static_cast<int>(2147516416u);
    int _e849 = static_cast<int>(2155905152u);
    uint _e865 = as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(0) + as_type<uint>(as_type<int>(as_type<uint>(metal::extract_bits(_e847, metal::min(0u, 32u), metal::min(16u, 32u - metal::min(0u, 32u)))) * as_type<uint>(metal::extract_bits(_e849, metal::min(0u, 32u), metal::min(8u, 32u - metal::min(0u, 32u)))))))) + as_type<uint>(as_type<int>(as_type<uint>(metal::extract_bits(_e847, metal::min(16u, 32u), metal::min(16u, 32u - metal::min(16u, 32u)))) * as_type<uint>(metal::extract_bits(_e849, metal::min(8u, 32u), metal::min(8u, 32u - metal::min(8u, 32u))))))));
    uint _e867 = as_type<uint>(2147483647);
    uint _e871 = (_e865 & 65535u) + (_e867 & 65535u);
    output[static_cast<uint>(base_1 + 10u)] = static_cast<uint>(as_type<int>((((((_e865 >> 16u) + (_e867 >> 16u)) + (_e871 >> 16u)) & 65535u) << 16u) | (_e871 & 65535u)));
    int _e889 = static_cast<int>(2147516416u);
    int _e891 = static_cast<int>(2139062143u);
    uint _e911 = as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(0) + as_type<uint>(as_type<int>(as_type<uint>(metal::extract_bits(_e889, metal::min(0u, 32u), metal::min(16u, 32u - metal::min(0u, 32u)))) * as_type<uint>(metal::extract_bits(_e891, metal::min(16u, 32u), metal::min(8u, 32u - metal::min(16u, 32u)))))))) + as_type<uint>(as_type<int>(as_type<uint>(metal::extract_bits(_e889, metal::min(16u, 32u), metal::min(16u, 32u - metal::min(16u, 32u)))) * as_type<uint>(metal::extract_bits(_e891, metal::min(24u, 32u), metal::min(8u, 32u - metal::min(24u, 32u))))))));
    uint _e912 = as_type<uint>(as_type<int>(as_type<uint>(naga_neg(2147483647)) - as_type<uint>(1)));
    uint _e916 = (_e911 & 65535u) + (_e912 & 65535u);
    output[static_cast<uint>(base_1 + 11u)] = static_cast<uint>(as_type<int>((((((_e911 >> 16u) + (_e912 >> 16u)) + (_e916 >> 16u)) & 65535u) << 16u) | (_e916 & 65535u)));
}
