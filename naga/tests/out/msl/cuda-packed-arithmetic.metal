// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_1[1];

struct packed_arithmeticInput {
};
kernel void packed_arithmetic(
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
                uint _e160 = row;
                row = _e160 + 64u;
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
            base = 4u + (_e28 * 4u);
            uint _e34 = a;
            uint _e35 = b;
            uint _e50 = base;
            output[_e50] = (((_e34 & 65535u) + (_e35 & 65535u)) & 65535u) | (((((_e34 >> 16u) & 65535u) + ((_e35 >> 16u) & 65535u)) & 65535u) << 16u);
            uint _e53 = a;
            uint _e54 = b;
            uint _e87 = base;
            output[static_cast<uint>(_e87 + 1u)] = (((((_e53 & 255u) + (_e54 & 255u)) & 255u) | (((((_e53 >> 8u) & 255u) + ((_e54 >> 8u) & 255u)) & 255u) << 8u)) | (((((_e53 >> 16u) & 255u) + ((_e54 >> 16u) & 255u)) & 255u) << 16u)) | (((((_e53 >> 24u) & 255u) + ((_e54 >> 24u) & 255u)) & 255u) << 24u);
            uint _e92 = a;
            uint _e93 = b;
            uint _e111 = base;
            output[static_cast<uint>(_e111 + 2u)] = ((((_e92 & 65535u) + 65536u) - (_e93 & 65535u)) & 65535u) | ((((((_e92 >> 16u) & 65535u) + 65536u) - ((_e93 >> 16u) & 65535u)) & 65535u) << 16u);
            uint _e116 = a;
            uint _e117 = b;
            uint _e155 = base;
            output[static_cast<uint>(_e155 + 3u)] = ((((((_e116 & 255u) + 256u) - (_e117 & 255u)) & 255u) | ((((((_e116 >> 8u) & 255u) + 256u) - ((_e117 >> 8u) & 255u)) & 255u) << 8u)) | ((((((_e116 >> 16u) & 255u) + 256u) - ((_e117 >> 16u) & 255u)) & 255u) << 16u)) | ((((((_e116 >> 24u) & 255u) + 256u) - ((_e117 >> 24u) & 255u)) & 255u) << 24u);
        }
    }
    uint base_1 = (4u + (count * 4u)) + (lane * 12u);
    value = 1u;
    scale = uint {};
    bias = uint {};
    scale = 16909060u;
    bias = 2164195711u;
    uint _e180 = value;
    value = _e180 + static_cast<uint>(1);
    uint _e184 = scale;
    uint _e186 = bias;
    uint _e187 = (_e180 * _e184) ^ _e186;
    scale_1 = uint {};
    bias_1 = uint {};
    scale_1 = 50661129u;
    bias_1 = 4261576960u;
    uint _e196 = value;
    value = _e196 + static_cast<uint>(1);
    uint _e200 = scale_1;
    uint _e202 = bias_1;
    uint _e203 = (_e196 * _e200) ^ _e202;
    output[base_1] = (((_e187 & 65535u) + (_e203 & 65535u)) & 65535u) | (((((_e187 >> 16u) & 65535u) + ((_e203 >> 16u) & 65535u)) & 65535u) << 16u);
    scale_2 = uint {};
    bias_2 = uint {};
    scale_2 = 16909060u;
    bias_2 = 2164195711u;
    uint _e228 = value;
    value = _e228 + static_cast<uint>(1);
    uint _e232 = scale_2;
    uint _e234 = bias_2;
    uint _e235 = (_e228 * _e232) ^ _e234;
    scale_3 = uint {};
    bias_3 = uint {};
    scale_3 = 50661129u;
    bias_3 = 4261576960u;
    uint _e244 = value;
    value = _e244 + static_cast<uint>(1);
    uint _e248 = scale_3;
    uint _e250 = bias_3;
    uint _e251 = (_e244 * _e248) ^ _e250;
    output[static_cast<uint>(base_1 + 1u)] = (((((_e235 & 255u) + (_e251 & 255u)) & 255u) | (((((_e235 >> 8u) & 255u) + ((_e251 >> 8u) & 255u)) & 255u) << 8u)) | (((((_e235 >> 16u) & 255u) + ((_e251 >> 16u) & 255u)) & 255u) << 16u)) | (((((_e235 >> 24u) & 255u) + ((_e251 >> 24u) & 255u)) & 255u) << 24u);
    scale_4 = uint {};
    bias_4 = uint {};
    scale_4 = 16909060u;
    bias_4 = 2164195711u;
    uint _e296 = value;
    value = _e296 + static_cast<uint>(1);
    uint _e300 = scale_4;
    uint _e302 = bias_4;
    uint _e303 = (_e296 * _e300) ^ _e302;
    scale_5 = uint {};
    bias_5 = uint {};
    scale_5 = 50661129u;
    bias_5 = 4261576960u;
    uint _e312 = value;
    value = _e312 + static_cast<uint>(1);
    uint _e316 = scale_5;
    uint _e318 = bias_5;
    uint _e319 = (_e312 * _e316) ^ _e318;
    output[static_cast<uint>(base_1 + 2u)] = ((((_e303 & 65535u) + 65536u) - (_e319 & 65535u)) & 65535u) | ((((((_e303 >> 16u) & 65535u) + 65536u) - ((_e319 >> 16u) & 65535u)) & 65535u) << 16u);
    scale_6 = uint {};
    bias_6 = uint {};
    scale_6 = 16909060u;
    bias_6 = 2164195711u;
    uint _e349 = value;
    value = _e349 + static_cast<uint>(1);
    uint _e353 = scale_6;
    uint _e355 = bias_6;
    uint _e356 = (_e349 * _e353) ^ _e355;
    scale_7 = uint {};
    bias_7 = uint {};
    scale_7 = 50661129u;
    bias_7 = 4261576960u;
    uint _e365 = value;
    value = _e365 + static_cast<uint>(1);
    uint _e369 = scale_7;
    uint _e371 = bias_7;
    uint _e372 = (_e365 * _e369) ^ _e371;
    output[static_cast<uint>(base_1 + 3u)] = ((((((_e356 & 255u) + 256u) - (_e372 & 255u)) & 255u) | ((((((_e356 >> 8u) & 255u) + 256u) - ((_e372 >> 8u) & 255u)) & 255u) << 8u)) | ((((((_e356 >> 16u) & 255u) + 256u) - ((_e372 >> 16u) & 255u)) & 255u) << 16u)) | ((((((_e356 >> 24u) & 255u) + 256u) - ((_e372 >> 24u) & 255u)) & 255u) << 24u);
    if ((lane & 1u) == 0u) {
        uint _e418 = value;
        value = _e418 + static_cast<uint>(1);
        uint _e422 = value;
        value = _e422 + static_cast<uint>(1);
        local = (((_e418 & 65535u) + (_e422 & 65535u)) & 65535u) | (((((_e418 >> 16u) & 65535u) + ((_e422 >> 16u) & 65535u)) & 65535u) << 16u);
    } else {
        local = 0u;
    }
    uint _e443 = value;
    output[static_cast<uint>(base_1 + 4u)] = _e443;
    local_1 = false;
    if (false) {
        uint _e450 = value;
        value = _e450 + static_cast<uint>(1);
        uint _e454 = value;
        value = _e454 + static_cast<uint>(1);
        local_1 = (((((_e450 & 65535u) + 65536u) - (_e454 & 65535u)) & 65535u) | ((((((_e450 >> 16u) & 65535u) + 65536u) - ((_e454 >> 16u) & 65535u)) & 65535u) << 16u)) != 0u;
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e479 = value;
        value = _e479 + static_cast<uint>(1);
        uint _e483 = value;
        value = _e483 + static_cast<uint>(1);
        local_2 = ((((((_e479 & 255u) + (_e483 & 255u)) & 255u) | (((((_e479 >> 8u) & 255u) + ((_e483 >> 8u) & 255u)) & 255u) << 8u)) | (((((_e479 >> 16u) & 255u) + ((_e483 >> 16u) & 255u)) & 255u) << 16u)) | (((((_e479 >> 24u) & 255u) + ((_e483 >> 24u) & 255u)) & 255u) << 24u)) != 0u;
    }
    uint _e521 = value;
    value = _e521 + static_cast<uint>(1);
    uint _e525 = value;
    value = _e525 + static_cast<uint>(1);
    uint _e529 = value;
    output[static_cast<uint>(base_1 + 5u)] = _e529;
    index = 1u;
    uint _e536 = index;
    index = _e536 + static_cast<uint>(1);
    uint _e541 = input[_e536];
    uint _e542 = index;
    index = _e542 + static_cast<uint>(1);
    uint _e547 = input[_e542];
    output[static_cast<uint>(base_1 + 6u)] = ((((((_e541 & 255u) + 256u) - (_e547 & 255u)) & 255u) | ((((((_e541 >> 8u) & 255u) + 256u) - ((_e547 >> 8u) & 255u)) & 255u) << 8u)) | ((((((_e541 >> 16u) & 255u) + 256u) - ((_e547 >> 16u) & 255u)) & 255u) << 16u)) | ((((((_e541 >> 24u) & 255u) + 256u) - ((_e547 >> 24u) & 255u)) & 255u) << 24u);
    uint _e589 = index;
    output[static_cast<uint>(base_1 + 7u)] = _e589;
    output[static_cast<uint>(base_1 + 8u)] = (((4294967295u & 65535u) + (65537u & 65535u)) & 65535u) | (((((4294967295u >> 16u) & 65535u) + ((65537u >> 16u) & 65535u)) & 65535u) << 16u);
    output[static_cast<uint>(base_1 + 9u)] = (((((4294967295u & 255u) + (16843009u & 255u)) & 255u) | (((((4294967295u >> 8u) & 255u) + ((16843009u >> 8u) & 255u)) & 255u) << 8u)) | (((((4294967295u >> 16u) & 255u) + ((16843009u >> 16u) & 255u)) & 255u) << 16u)) | (((((4294967295u >> 24u) & 255u) + ((16843009u >> 24u) & 255u)) & 255u) << 24u);
    output[static_cast<uint>(base_1 + 10u)] = ((((0u & 65535u) + 65536u) - (65537u & 65535u)) & 65535u) | ((((((0u >> 16u) & 65535u) + 65536u) - ((65537u >> 16u) & 65535u)) & 65535u) << 16u);
    output[static_cast<uint>(base_1 + 11u)] = ((((((0u & 255u) + 256u) - (16843009u & 255u)) & 255u) | ((((((0u >> 8u) & 255u) + 256u) - ((16843009u >> 8u) & 255u)) & 255u) << 8u)) | ((((((0u >> 16u) & 255u) + 256u) - ((16843009u >> 16u) & 255u)) & 255u) << 16u)) | ((((((0u >> 24u) & 255u) + 256u) - ((16843009u >> 24u) & 255u)) & 255u) << 24u);
}
