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


struct multiply_highInput {
};
kernel void multiply_high(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1& output [[buffer(0)]]
, device type_1 const& input [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    uint row = {};
    uint a = {};
    uint b = {};
    uint value = {};
    uint local = {};
    bool local_1 = {};
    bool local_2 = {};
    uint index = {};
    uint scale = {};
    uint scale_1 = {};
    uint scale_2 = {};
    uint scale_3 = {};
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
                uint _e89 = row;
                row = _e89 + 4u;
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
            uint _e28 = a;
            uint _e29 = b;
            uint _e31 = _e28 & 65535u;
            uint _e32 = _e29 & 65535u;
            uint _e34 = _e28 >> 16u;
            uint _e35 = _e29 >> 16u;
            uint _e39 = (_e34 * _e32) + ((_e31 * _e32) >> 16u);
            uint _e48 = row;
            output[static_cast<uint>(4u + (_e48 * 2u))] = ((_e34 * _e35) + (_e39 >> 16u)) + (((_e31 * _e35) + (_e39 & 65535u)) >> 16u);
            uint _e56 = a;
            int _e57 = static_cast<int>(_e56);
            uint _e58 = b;
            int _e59 = static_cast<int>(_e58);
            int _e61 = _e57 & 65535;
            int _e62 = _e59 & 65535;
            int _e64 = _e57 >> 16u;
            int _e65 = _e59 >> 16u;
            int _e72 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e64) * as_type<uint>(_e62))) + as_type<uint>(static_cast<int>((static_cast<uint>(_e61) * static_cast<uint>(_e62)) >> 16u)));
            uint _e82 = row;
            output[static_cast<uint>(5u + (_e82 * 2u))] = static_cast<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e64) * as_type<uint>(_e65))) + as_type<uint>(_e72 >> 16u))) + as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e61) * as_type<uint>(_e65))) + as_type<uint>(_e72 & 65535)) >> 16u)));
        }
    }
    uint base = (4u + (count * 2u)) + (lane * 10u);
    value = 1u;
    scale = uint {};
    scale = 1073741825u;
    uint _e105 = value;
    value = _e105 + static_cast<uint>(1);
    uint _e109 = scale;
    uint _e110 = _e105 * _e109;
    scale_1 = uint {};
    scale_1 = 536870915u;
    uint _e115 = value;
    value = _e115 + static_cast<uint>(1);
    uint _e119 = scale_1;
    uint _e120 = _e115 * _e119;
    uint _e122 = _e110 & 65535u;
    uint _e123 = _e120 & 65535u;
    uint _e125 = _e110 >> 16u;
    uint _e126 = _e120 >> 16u;
    uint _e130 = (_e125 * _e123) + ((_e122 * _e123) >> 16u);
    output[base] = ((_e125 * _e126) + (_e130 >> 16u)) + (((_e122 * _e126) + (_e130 & 65535u)) >> 16u);
    scale_2 = uint {};
    scale_2 = 1073741825u;
    uint _e145 = value;
    value = _e145 + static_cast<uint>(1);
    uint _e149 = scale_2;
    int _e151 = static_cast<int>(_e145 * _e149);
    scale_3 = uint {};
    scale_3 = 536870915u;
    uint _e156 = value;
    value = _e156 + static_cast<uint>(1);
    uint _e160 = scale_3;
    int _e162 = static_cast<int>(_e156 * _e160);
    int _e164 = _e151 & 65535;
    int _e165 = _e162 & 65535;
    int _e167 = _e151 >> 16u;
    int _e168 = _e162 >> 16u;
    int _e175 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e167) * as_type<uint>(_e165))) + as_type<uint>(static_cast<int>((static_cast<uint>(_e164) * static_cast<uint>(_e165)) >> 16u)));
    output[static_cast<uint>(base + 1u)] = static_cast<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e167) * as_type<uint>(_e168))) + as_type<uint>(_e175 >> 16u))) + as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e164) * as_type<uint>(_e168))) + as_type<uint>(_e175 & 65535)) >> 16u)));
    if ((lane & 1u) == 0u) {
        uint _e193 = value;
        value = _e193 + static_cast<uint>(1);
        uint _e197 = value;
        value = _e197 + static_cast<uint>(1);
        uint _e202 = _e193 & 65535u;
        uint _e203 = _e197 & 65535u;
        uint _e205 = _e193 >> 16u;
        uint _e206 = _e197 >> 16u;
        uint _e210 = (_e205 * _e203) + ((_e202 * _e203) >> 16u);
        local = ((_e205 * _e206) + (_e210 >> 16u)) + (((_e202 * _e206) + (_e210 & 65535u)) >> 16u);
    } else {
        local = 0u;
    }
    uint _e222 = value;
    output[static_cast<uint>(base + 2u)] = _e222;
    local_1 = false;
    if (false) {
        uint _e229 = value;
        value = _e229 + static_cast<uint>(1);
        int _e233 = static_cast<int>(_e229);
        uint _e234 = value;
        value = _e234 + static_cast<uint>(1);
        int _e238 = static_cast<int>(_e234);
        int _e240 = _e233 & 65535;
        int _e241 = _e238 & 65535;
        int _e243 = _e233 >> 16u;
        int _e244 = _e238 >> 16u;
        int _e251 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e243) * as_type<uint>(_e241))) + as_type<uint>(static_cast<int>((static_cast<uint>(_e240) * static_cast<uint>(_e241)) >> 16u)));
        local_1 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e243) * as_type<uint>(_e244))) + as_type<uint>(_e251 >> 16u))) + as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e240) * as_type<uint>(_e244))) + as_type<uint>(_e251 & 65535)) >> 16u)) != 0;
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e264 = value;
        value = _e264 + static_cast<uint>(1);
        uint _e268 = value;
        value = _e268 + static_cast<uint>(1);
        uint _e273 = _e264 & 65535u;
        uint _e274 = _e268 & 65535u;
        uint _e276 = _e264 >> 16u;
        uint _e277 = _e268 >> 16u;
        uint _e281 = (_e276 * _e274) + ((_e273 * _e274) >> 16u);
        local_2 = (((_e276 * _e277) + (_e281 >> 16u)) + (((_e273 * _e277) + (_e281 & 65535u)) >> 16u)) != 0u;
    }
    uint _e292 = value;
    value = _e292 + static_cast<uint>(1);
    uint _e296 = value;
    value = _e296 + static_cast<uint>(1);
    uint _e300 = value;
    output[static_cast<uint>(base + 3u)] = _e300;
    index = 1u;
    uint _e307 = index;
    index = _e307 + static_cast<uint>(1);
    uint _e312 = input[_e307];
    uint _e313 = index;
    index = _e313 + static_cast<uint>(1);
    uint _e318 = input[_e313];
    uint _e320 = _e312 & 65535u;
    uint _e321 = _e318 & 65535u;
    uint _e323 = _e312 >> 16u;
    uint _e324 = _e318 >> 16u;
    uint _e328 = (_e323 * _e321) + ((_e320 * _e321) >> 16u);
    output[static_cast<uint>(base + 4u)] = ((_e323 * _e324) + (_e328 >> 16u)) + (((_e320 * _e324) + (_e328 & 65535u)) >> 16u);
    uint _e341 = index;
    output[static_cast<uint>(base + 5u)] = _e341;
    int _e347 = naga_neg(1);
    int _e349 = _e347 & 65535;
    int _e351 = 1 & 65535;
    int _e353 = _e347 >> 16u;
    int _e354 = 1 >> 16u;
    int _e361 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e353) * as_type<uint>(_e351))) + as_type<uint>(static_cast<int>((static_cast<uint>(_e349) * static_cast<uint>(_e351)) >> 16u)));
    output[static_cast<uint>(base + 6u)] = static_cast<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e353) * as_type<uint>(_e354))) + as_type<uint>(_e361 >> 16u))) + as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e349) * as_type<uint>(_e354))) + as_type<uint>(_e361 & 65535)) >> 16u)));
    int _e378 = as_type<int>(as_type<uint>(naga_neg(2147483647)) - as_type<uint>(1));
    int _e382 = as_type<int>(as_type<uint>(naga_neg(2147483647)) - as_type<uint>(1));
    int _e384 = _e378 & 65535;
    int _e385 = _e382 & 65535;
    int _e387 = _e378 >> 16u;
    int _e388 = _e382 >> 16u;
    int _e395 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e387) * as_type<uint>(_e385))) + as_type<uint>(static_cast<int>((static_cast<uint>(_e384) * static_cast<uint>(_e385)) >> 16u)));
    output[static_cast<uint>(base + 7u)] = static_cast<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e387) * as_type<uint>(_e388))) + as_type<uint>(_e395 >> 16u))) + as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e384) * as_type<uint>(_e388))) + as_type<uint>(_e395 & 65535)) >> 16u)));
    uint _e411 = 4294967295u & 65535u;
    uint _e413 = 4294967295u & 65535u;
    uint _e415 = 4294967295u >> 16u;
    uint _e416 = 4294967295u >> 16u;
    uint _e420 = (_e415 * _e413) + ((_e411 * _e413) >> 16u);
    output[static_cast<uint>(base + 8u)] = ((_e415 * _e416) + (_e420 >> 16u)) + (((_e411 * _e416) + (_e420 & 65535u)) >> 16u);
    uint _e435 = static_cast<uint>(naga_neg(1));
    uint _e437 = _e435 & 65535u;
    uint _e439 = 2u & 65535u;
    uint _e441 = _e435 >> 16u;
    uint _e442 = 2u >> 16u;
    uint _e446 = (_e441 * _e439) + ((_e437 * _e439) >> 16u);
    output[static_cast<uint>(base + 9u)] = ((_e441 * _e442) + (_e446 >> 16u)) + (((_e437 * _e442) + (_e446 & 65535u)) >> 16u);
}
