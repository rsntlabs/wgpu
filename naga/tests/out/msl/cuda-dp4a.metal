// language: metal1.0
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


struct dp4aInput {
};
kernel void dp4a(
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
                uint _e94 = row;
                row = _e94 + 4u;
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
            uint _e34 = a;
            uint _e36 = b;
            uint _e38 = accumulator;
            uint _e40 = as_type<uint>(static_cast<int>(_e34));
            uint _e41 = as_type<uint>(static_cast<int>(_e36));
            uint _e43 = as_type<uint>(( + (int(_e40) << 24 >> 24) * (int(_e41) << 24 >> 24) + (int(_e40) << 16 >> 24) * (int(_e41) << 16 >> 24) + (int(_e40) << 8 >> 24) * (int(_e41) << 8 >> 24) + (int(_e40) >> 24) * (int(_e41) >> 24)));
            uint _e44 = as_type<uint>(static_cast<int>(_e38));
            uint _e48 = (_e43 & 65535u) + (_e44 & 65535u);
            uint _e61 = row;
            output[static_cast<uint>(4u + (_e61 * 2u))] = static_cast<uint>(as_type<int>((((((_e43 >> 16u) + (_e44 >> 16u)) + (_e48 >> 16u)) & 65535u) << 16u) | (_e48 & 65535u)));
            uint _e69 = a;
            uint _e70 = b;
            uint _e71 = accumulator;
            uint _e72 = ( + ((_e69) << 24 >> 24) * ((_e70) << 24 >> 24) + ((_e69) << 16 >> 24) * ((_e70) << 16 >> 24) + ((_e69) << 8 >> 24) * ((_e70) << 8 >> 24) + ((_e69) >> 24) * ((_e70) >> 24));
            uint _e76 = (_e72 & 65535u) + (_e71 & 65535u);
            uint _e87 = row;
            output[static_cast<uint>(5u + (_e87 * 2u))] = (((((_e72 >> 16u) + (_e71 >> 16u)) + (_e76 >> 16u)) & 65535u) << 16u) | (_e76 & 65535u);
        }
    }
    uint base = (4u + (count * 2u)) + (lane * 10u);
    value = 1u;
    scale = uint {};
    bias = uint {};
    scale = 16909060u;
    bias = 2164195711u;
    uint _e114 = value;
    value = _e114 + static_cast<uint>(1);
    uint _e118 = scale;
    uint _e120 = bias;
    uint _e121 = (_e114 * _e118) ^ _e120;
    scale_1 = uint {};
    bias_1 = uint {};
    scale_1 = 50661129u;
    bias_1 = 4261576960u;
    uint _e130 = value;
    value = _e130 + static_cast<uint>(1);
    uint _e134 = scale_1;
    uint _e136 = bias_1;
    uint _e137 = (_e130 * _e134) ^ _e136;
    scale_2 = uint {};
    bias_2 = uint {};
    scale_2 = 17u;
    bias_2 = 0u;
    uint _e146 = value;
    value = _e146 + static_cast<uint>(1);
    uint _e150 = scale_2;
    uint _e152 = bias_2;
    uint _e156 = static_cast<uint>(naga_neg(static_cast<int>((_e146 * _e150) ^ _e152)));
    uint _e157 = ( + ((_e121) << 24 >> 24) * ((_e137) << 24 >> 24) + ((_e121) << 16 >> 24) * ((_e137) << 16 >> 24) + ((_e121) << 8 >> 24) * ((_e137) << 8 >> 24) + ((_e121) >> 24) * ((_e137) >> 24));
    uint _e161 = (_e157 & 65535u) + (_e156 & 65535u);
    output[base] = (((((_e157 >> 16u) + (_e156 >> 16u)) + (_e161 >> 16u)) & 65535u) << 16u) | (_e161 & 65535u);
    scale_3 = uint {};
    bias_3 = uint {};
    scale_3 = 16909060u;
    bias_3 = 2164195711u;
    uint _e182 = value;
    value = _e182 + static_cast<uint>(1);
    uint _e186 = scale_3;
    uint _e188 = bias_3;
    scale_4 = uint {};
    bias_4 = uint {};
    scale_4 = 50661129u;
    bias_4 = 4261576960u;
    uint _e199 = value;
    value = _e199 + static_cast<uint>(1);
    uint _e203 = scale_4;
    uint _e205 = bias_4;
    scale_5 = uint {};
    bias_5 = uint {};
    scale_5 = 17u;
    bias_5 = 0u;
    uint _e216 = value;
    value = _e216 + static_cast<uint>(1);
    uint _e220 = scale_5;
    uint _e222 = bias_5;
    uint _e226 = as_type<uint>(static_cast<int>((_e182 * _e186) ^ _e188));
    uint _e227 = as_type<uint>(static_cast<int>((_e199 * _e203) ^ _e205));
    uint _e229 = as_type<uint>(( + (int(_e226) << 24 >> 24) * (int(_e227) << 24 >> 24) + (int(_e226) << 16 >> 24) * (int(_e227) << 16 >> 24) + (int(_e226) << 8 >> 24) * (int(_e227) << 8 >> 24) + (int(_e226) >> 24) * (int(_e227) >> 24)));
    uint _e230 = as_type<uint>(naga_neg(static_cast<int>((_e216 * _e220) ^ _e222)));
    uint _e234 = (_e229 & 65535u) + (_e230 & 65535u);
    output[static_cast<uint>(base + 1u)] = static_cast<uint>(as_type<int>((((((_e229 >> 16u) + (_e230 >> 16u)) + (_e234 >> 16u)) & 65535u) << 16u) | (_e234 & 65535u)));
    if ((lane & 1u) == 0u) {
        uint _e255 = value;
        value = _e255 + static_cast<uint>(1);
        uint _e259 = value;
        value = _e259 + static_cast<uint>(1);
        uint _e263 = value;
        value = _e263 + static_cast<uint>(1);
        uint _e267 = ( + ((_e255) << 24 >> 24) * ((_e259) << 24 >> 24) + ((_e255) << 16 >> 24) * ((_e259) << 16 >> 24) + ((_e255) << 8 >> 24) * ((_e259) << 8 >> 24) + ((_e255) >> 24) * ((_e259) >> 24));
        uint _e271 = (_e267 & 65535u) + (_e263 & 65535u);
        local = (((((_e267 >> 16u) + (_e263 >> 16u)) + (_e271 >> 16u)) & 65535u) << 16u) | (_e271 & 65535u);
    } else {
        local = 0u;
    }
    uint _e285 = value;
    output[static_cast<uint>(base + 2u)] = _e285;
    local_1 = false;
    if (false) {
        uint _e292 = value;
        value = _e292 + static_cast<uint>(1);
        uint _e296 = value;
        value = _e296 + static_cast<uint>(1);
        uint _e300 = value;
        value = _e300 + static_cast<uint>(1);
        uint _e304 = ( + ((_e292) << 24 >> 24) * ((_e296) << 24 >> 24) + ((_e292) << 16 >> 24) * ((_e296) << 16 >> 24) + ((_e292) << 8 >> 24) * ((_e296) << 8 >> 24) + ((_e292) >> 24) * ((_e296) >> 24));
        uint _e308 = (_e304 & 65535u) + (_e300 & 65535u);
        local_1 = ((((((_e304 >> 16u) + (_e300 >> 16u)) + (_e308 >> 16u)) & 65535u) << 16u) | (_e308 & 65535u)) != 0u;
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e323 = value;
        value = _e323 + static_cast<uint>(1);
        uint _e327 = value;
        value = _e327 + static_cast<uint>(1);
        uint _e331 = value;
        value = _e331 + static_cast<uint>(1);
        uint _e335 = ( + ((_e323) << 24 >> 24) * ((_e327) << 24 >> 24) + ((_e323) << 16 >> 24) * ((_e327) << 16 >> 24) + ((_e323) << 8 >> 24) * ((_e327) << 8 >> 24) + ((_e323) >> 24) * ((_e327) >> 24));
        uint _e339 = (_e335 & 65535u) + (_e331 & 65535u);
        local_2 = ((((((_e335 >> 16u) + (_e331 >> 16u)) + (_e339 >> 16u)) & 65535u) << 16u) | (_e339 & 65535u)) != 0u;
    }
    uint _e352 = value;
    value = _e352 + static_cast<uint>(1);
    uint _e356 = value;
    value = _e356 + static_cast<uint>(1);
    uint _e360 = value;
    value = _e360 + static_cast<uint>(1);
    uint _e364 = value;
    output[static_cast<uint>(base + 3u)] = _e364;
    index = 1u;
    uint _e371 = index;
    index = _e371 + static_cast<uint>(1);
    uint _e376 = input[_e371];
    uint _e377 = index;
    index = _e377 + static_cast<uint>(1);
    uint _e382 = input[_e377];
    uint _e383 = index;
    index = _e383 + static_cast<uint>(1);
    uint _e388 = input[_e383];
    uint _e389 = ( + ((_e376) << 24 >> 24) * ((_e382) << 24 >> 24) + ((_e376) << 16 >> 24) * ((_e382) << 16 >> 24) + ((_e376) << 8 >> 24) * ((_e382) << 8 >> 24) + ((_e376) >> 24) * ((_e382) >> 24));
    uint _e393 = (_e389 & 65535u) + (_e388 & 65535u);
    output[static_cast<uint>(base + 4u)] = (((((_e389 >> 16u) + (_e388 >> 16u)) + (_e393 >> 16u)) & 65535u) << 16u) | (_e393 & 65535u);
    uint _e408 = index;
    output[static_cast<uint>(base + 5u)] = _e408;
    uint _e415 = ( + ((4294967295u) << 24 >> 24) * ((4294967295u) << 24 >> 24) + ((4294967295u) << 16 >> 24) * ((4294967295u) << 16 >> 24) + ((4294967295u) << 8 >> 24) * ((4294967295u) << 8 >> 24) + ((4294967295u) >> 24) * ((4294967295u) >> 24));
    uint _e420 = (_e415 & 65535u) + (4294967295u & 65535u);
    output[static_cast<uint>(base + 6u)] = (((((_e415 >> 16u) + (4294967295u >> 16u)) + (_e420 >> 16u)) & 65535u) << 16u) | (_e420 & 65535u);
    uint _e439 = as_type<uint>(static_cast<int>(2155905152u));
    uint _e440 = as_type<uint>(static_cast<int>(2155905152u));
    uint _e442 = as_type<uint>(( + (int(_e439) << 24 >> 24) * (int(_e440) << 24 >> 24) + (int(_e439) << 16 >> 24) * (int(_e440) << 16 >> 24) + (int(_e439) << 8 >> 24) * (int(_e440) << 8 >> 24) + (int(_e439) >> 24) * (int(_e440) >> 24)));
    uint _e444 = as_type<uint>(2147483647);
    uint _e448 = (_e442 & 65535u) + (_e444 & 65535u);
    output[static_cast<uint>(base + 7u)] = static_cast<uint>(as_type<int>((((((_e442 >> 16u) + (_e444 >> 16u)) + (_e448 >> 16u)) & 65535u) << 16u) | (_e448 & 65535u)));
    uint _e473 = as_type<uint>(static_cast<int>(2155905152u));
    uint _e474 = as_type<uint>(static_cast<int>(2139062143u));
    uint _e476 = as_type<uint>(( + (int(_e473) << 24 >> 24) * (int(_e474) << 24 >> 24) + (int(_e473) << 16 >> 24) * (int(_e474) << 16 >> 24) + (int(_e473) << 8 >> 24) * (int(_e474) << 8 >> 24) + (int(_e473) >> 24) * (int(_e474) >> 24)));
    uint _e477 = as_type<uint>(as_type<int>(as_type<uint>(naga_neg(2147483647)) - as_type<uint>(1)));
    uint _e481 = (_e476 & 65535u) + (_e477 & 65535u);
    output[static_cast<uint>(base + 8u)] = static_cast<uint>(as_type<int>((((((_e476 >> 16u) + (_e477 >> 16u)) + (_e481 >> 16u)) & 65535u) << 16u) | (_e481 & 65535u)));
    uint _e500 = ( + ((16843009u) << 24 >> 24) * ((16843009u) << 24 >> 24) + ((16843009u) << 16 >> 24) * ((16843009u) << 16 >> 24) + ((16843009u) << 8 >> 24) * ((16843009u) << 8 >> 24) + ((16843009u) >> 24) * ((16843009u) >> 24));
    uint _e505 = (_e500 & 65535u) + (65535u & 65535u);
    output[static_cast<uint>(base + 9u)] = (((((_e500 >> 16u) + (65535u >> 16u)) + (_e505 >> 16u)) & 65535u) << 16u) | (_e505 & 65535u);
}
