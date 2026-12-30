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


struct sadInput {
};
kernel void sad(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1& output [[buffer(0)]]
, device type_1 const& input [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    uint row = {};
    uint a = {};
    uint b = {};
    uint accumulator = {};
    uint value = {};
    uint local = {};
    bool local_1 = {};
    bool local_2 = {};
    uint index = {};
    uint scale = {};
    uint scale_1 = {};
    uint scale_2 = {};
    uint scale_3 = {};
    uint scale_4 = {};
    uint scale_5 = {};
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
                uint _e99 = row;
                row = _e99 + 4u;
            }
            loop_init = false;
            uint _e8 = row;
            if (_e8 < count) {
            } else {
                break;
            }
            uint _e10 = row;
            uint _e17 = input[static_cast<uint>(1u + (_e10 * 3u))];
            a = _e17;
            uint _e19 = row;
            uint _e26 = input[static_cast<uint>(2u + (_e19 * 3u))];
            b = _e26;
            uint _e28 = row;
            uint _e35 = input[static_cast<uint>(3u + (_e28 * 3u))];
            accumulator = _e35;
            uint _e37 = a;
            uint _e39 = b;
            uint _e41 = accumulator;
            uint _e44 = as_type<uint>(static_cast<int>(_e37)) ^ 2147483648u;
            uint _e46 = as_type<uint>(static_cast<int>(_e39)) ^ 2147483648u;
            uint _e49 = metal::max(_e44, _e46) - metal::min(_e44, _e46);
            uint _e53 = (_e49 & 65535u) + (_e41 & 65535u);
            uint _e64 = row;
            output[static_cast<uint>(4u + (_e64 * 2u))] = (((((_e49 >> 16u) + (_e41 >> 16u)) + (_e53 >> 16u)) & 65535u) << 16u) | (_e53 & 65535u);
            uint _e72 = a;
            uint _e73 = b;
            uint _e74 = accumulator;
            uint _e77 = metal::max(_e72, _e73) - metal::min(_e72, _e73);
            uint _e81 = (_e77 & 65535u) + (_e74 & 65535u);
            uint _e92 = row;
            output[static_cast<uint>(5u + (_e92 * 2u))] = (((((_e77 >> 16u) + (_e74 >> 16u)) + (_e81 >> 16u)) & 65535u) << 16u) | (_e81 & 65535u);
        }
    }
    uint base = (4u + (count * 2u)) + (lane * 10u);
    value = 1u;
    scale = uint {};
    scale = 3u;
    uint _e115 = value;
    value = _e115 + static_cast<uint>(1);
    uint _e119 = scale;
    scale_1 = uint {};
    scale_1 = 5u;
    uint _e126 = value;
    value = _e126 + static_cast<uint>(1);
    uint _e130 = scale_1;
    scale_2 = uint {};
    scale_2 = 7u;
    uint _e137 = value;
    value = _e137 + static_cast<uint>(1);
    uint _e141 = scale_2;
    uint _e145 = static_cast<uint>(naga_neg(static_cast<int>(_e137 * _e141)));
    uint _e148 = as_type<uint>(static_cast<int>(_e115 * _e119)) ^ 2147483648u;
    uint _e150 = as_type<uint>(static_cast<int>(_e126 * _e130)) ^ 2147483648u;
    uint _e153 = metal::max(_e148, _e150) - metal::min(_e148, _e150);
    uint _e157 = (_e153 & 65535u) + (_e145 & 65535u);
    output[base] = (((((_e153 >> 16u) + (_e145 >> 16u)) + (_e157 >> 16u)) & 65535u) << 16u) | (_e157 & 65535u);
    scale_3 = uint {};
    scale_3 = 3u;
    uint _e174 = value;
    value = _e174 + static_cast<uint>(1);
    uint _e178 = scale_3;
    uint _e179 = _e174 * _e178;
    scale_4 = uint {};
    scale_4 = 5u;
    uint _e184 = value;
    value = _e184 + static_cast<uint>(1);
    uint _e188 = scale_4;
    uint _e189 = _e184 * _e188;
    scale_5 = uint {};
    scale_5 = 7u;
    uint _e194 = value;
    value = _e194 + static_cast<uint>(1);
    uint _e198 = scale_5;
    uint _e202 = static_cast<uint>(naga_neg(static_cast<int>(_e194 * _e198)));
    uint _e205 = metal::max(_e179, _e189) - metal::min(_e179, _e189);
    uint _e209 = (_e205 & 65535u) + (_e202 & 65535u);
    output[static_cast<uint>(base + 1u)] = (((((_e205 >> 16u) + (_e202 >> 16u)) + (_e209 >> 16u)) & 65535u) << 16u) | (_e209 & 65535u);
    if ((lane & 1u) == 0u) {
        uint _e228 = value;
        value = _e228 + static_cast<uint>(1);
        uint _e233 = value;
        value = _e233 + static_cast<uint>(1);
        uint _e238 = value;
        value = _e238 + static_cast<uint>(1);
        uint _e244 = as_type<uint>(static_cast<int>(_e228)) ^ 2147483648u;
        uint _e246 = as_type<uint>(static_cast<int>(_e233)) ^ 2147483648u;
        uint _e249 = metal::max(_e244, _e246) - metal::min(_e244, _e246);
        uint _e253 = (_e249 & 65535u) + (_e238 & 65535u);
        local = (((((_e249 >> 16u) + (_e238 >> 16u)) + (_e253 >> 16u)) & 65535u) << 16u) | (_e253 & 65535u);
    } else {
        local = 0u;
    }
    uint _e267 = value;
    output[static_cast<uint>(base + 2u)] = _e267;
    local_1 = false;
    if (false) {
        uint _e274 = value;
        value = _e274 + static_cast<uint>(1);
        uint _e279 = value;
        value = _e279 + static_cast<uint>(1);
        uint _e284 = value;
        value = _e284 + static_cast<uint>(1);
        uint _e290 = as_type<uint>(static_cast<int>(_e274)) ^ 2147483648u;
        uint _e292 = as_type<uint>(static_cast<int>(_e279)) ^ 2147483648u;
        uint _e295 = metal::max(_e290, _e292) - metal::min(_e290, _e292);
        uint _e299 = (_e295 & 65535u) + (_e284 & 65535u);
        local_1 = ((((((_e295 >> 16u) + (_e284 >> 16u)) + (_e299 >> 16u)) & 65535u) << 16u) | (_e299 & 65535u)) != 0u;
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e314 = value;
        value = _e314 + static_cast<uint>(1);
        uint _e318 = value;
        value = _e318 + static_cast<uint>(1);
        uint _e322 = value;
        value = _e322 + static_cast<uint>(1);
        uint _e328 = metal::max(_e314, _e318) - metal::min(_e314, _e318);
        uint _e332 = (_e328 & 65535u) + (_e322 & 65535u);
        local_2 = ((((((_e328 >> 16u) + (_e322 >> 16u)) + (_e332 >> 16u)) & 65535u) << 16u) | (_e332 & 65535u)) != 0u;
    }
    uint _e345 = value;
    value = _e345 + static_cast<uint>(1);
    uint _e349 = value;
    value = _e349 + static_cast<uint>(1);
    uint _e353 = value;
    value = _e353 + static_cast<uint>(1);
    uint _e357 = value;
    output[static_cast<uint>(base + 3u)] = _e357;
    index = 1u;
    uint _e364 = index;
    index = _e364 + static_cast<uint>(1);
    uint _e369 = input[_e364];
    uint _e370 = index;
    index = _e370 + static_cast<uint>(1);
    uint _e375 = input[_e370];
    uint _e376 = index;
    index = _e376 + static_cast<uint>(1);
    uint _e381 = input[_e376];
    uint _e384 = metal::max(_e369, _e375) - metal::min(_e369, _e375);
    uint _e388 = (_e384 & 65535u) + (_e381 & 65535u);
    output[static_cast<uint>(base + 4u)] = (((((_e384 >> 16u) + (_e381 >> 16u)) + (_e388 >> 16u)) & 65535u) << 16u) | (_e388 & 65535u);
    uint _e403 = index;
    output[static_cast<uint>(base + 5u)] = _e403;
    uint _e414 = as_type<uint>(as_type<int>(as_type<uint>(naga_neg(2147483647)) - as_type<uint>(1))) ^ 2147483648u;
    uint _e417 = as_type<uint>(2147483647) ^ 2147483648u;
    uint _e420 = metal::max(_e414, _e417) - metal::min(_e414, _e417);
    uint _e425 = (_e420 & 65535u) + (1u & 65535u);
    output[static_cast<uint>(base + 6u)] = (((((_e420 >> 16u) + (1u >> 16u)) + (_e425 >> 16u)) & 65535u) << 16u) | (_e425 & 65535u);
    uint _e444 = as_type<uint>(naga_neg(1)) ^ 2147483648u;
    uint _e447 = as_type<uint>(0) ^ 2147483648u;
    uint _e450 = metal::max(_e444, _e447) - metal::min(_e444, _e447);
    uint _e455 = (_e450 & 65535u) + (4294967295u & 65535u);
    output[static_cast<uint>(base + 7u)] = (((((_e450 >> 16u) + (4294967295u >> 16u)) + (_e455 >> 16u)) & 65535u) << 16u) | (_e455 & 65535u);
    uint _e474 = metal::max(0u, 4294967295u) - metal::min(0u, 4294967295u);
    uint _e479 = (_e474 & 65535u) + (4294967295u & 65535u);
    output[static_cast<uint>(base + 8u)] = (((((_e474 >> 16u) + (4294967295u >> 16u)) + (_e479 >> 16u)) & 65535u) << 16u) | (_e479 & 65535u);
    uint _e500 = as_type<uint>(static_cast<int>(4294967295u)) ^ 2147483648u;
    uint _e502 = as_type<uint>(static_cast<int>(0u)) ^ 2147483648u;
    uint _e505 = metal::max(_e500, _e502) - metal::min(_e500, _e502);
    uint _e510 = (_e505 & 65535u) + (0u & 65535u);
    output[static_cast<uint>(base + 9u)] = (((((_e505 >> 16u) + (0u >> 16u)) + (_e510 >> 16u)) & 65535u) << 16u) | (_e510 & 65535u);
}
