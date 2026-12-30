// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_1[1];
int naga_div(int lhs, int rhs) {
    return lhs / metal::select(rhs, 1, (lhs == (-2147483647 - 1) & rhs == -1) | (rhs == 0));
}


struct packed_averagesInput {
};
kernel void packed_averages(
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
                uint _e252 = row;
                row = _e252 + 64u;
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
            int _e47 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e34 & 65535u) ^ 32768u)) - as_type<uint>(32768))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e35 & 65535u) ^ 32768u)) - as_type<uint>(32768))));
            int _e71 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e34 >> 16u) & 65535u) ^ 32768u)) - as_type<uint>(32768))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e35 >> 16u) & 65535u) ^ 32768u)) - as_type<uint>(32768))));
            uint _e81 = base;
            output[_e81] = (static_cast<uint>(as_type<int>(as_type<uint>(naga_div(as_type<int>(as_type<uint>(_e47) + as_type<uint>((_e47 < 0) ? -1 : 1)), 2)) + as_type<uint>(65536))) & 65535u) | ((static_cast<uint>(as_type<int>(as_type<uint>(naga_div(as_type<int>(as_type<uint>(_e71) + as_type<uint>((_e71 < 0) ? -1 : 1)), 2)) + as_type<uint>(65536))) & 65535u) << 16u);
            uint _e84 = a;
            uint _e85 = b;
            int _e97 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e84 & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e85 & 255u) ^ 128u)) - as_type<uint>(128))));
            int _e121 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e84 >> 8u) & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e85 >> 8u) & 255u) ^ 128u)) - as_type<uint>(128))));
            int _e142 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e84 >> 16u) & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e85 >> 16u) & 255u) ^ 128u)) - as_type<uint>(128))));
            int _e163 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e84 >> 24u) & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e85 >> 24u) & 255u) ^ 128u)) - as_type<uint>(128))));
            uint _e173 = base;
            output[static_cast<uint>(_e173 + 1u)] = (((static_cast<uint>(as_type<int>(as_type<uint>(naga_div(as_type<int>(as_type<uint>(_e97) + as_type<uint>((_e97 < 0) ? -1 : 1)), 2)) + as_type<uint>(256))) & 255u) | ((static_cast<uint>(as_type<int>(as_type<uint>(naga_div(as_type<int>(as_type<uint>(_e121) + as_type<uint>((_e121 < 0) ? -1 : 1)), 2)) + as_type<uint>(256))) & 255u) << 8u)) | ((static_cast<uint>(as_type<int>(as_type<uint>(naga_div(as_type<int>(as_type<uint>(_e142) + as_type<uint>((_e142 < 0) ? -1 : 1)), 2)) + as_type<uint>(256))) & 255u) << 16u)) | ((static_cast<uint>(as_type<int>(as_type<uint>(naga_div(as_type<int>(as_type<uint>(_e163) + as_type<uint>((_e163 < 0) ? -1 : 1)), 2)) + as_type<uint>(256))) & 255u) << 24u);
            uint _e178 = a;
            uint _e179 = b;
            uint _e199 = base;
            output[static_cast<uint>(_e199 + 2u)] = (((((_e178 & 65535u) + (_e179 & 65535u)) + 1u) >> 1u) & 65535u) | (((((((_e178 >> 16u) & 65535u) + ((_e179 >> 16u) & 65535u)) + 1u) >> 1u) & 65535u) << 16u);
            uint _e204 = a;
            uint _e205 = b;
            uint _e247 = base;
            output[static_cast<uint>(_e247 + 3u)] = (((((((_e204 & 255u) + (_e205 & 255u)) + 1u) >> 1u) & 255u) | (((((((_e204 >> 8u) & 255u) + ((_e205 >> 8u) & 255u)) + 1u) >> 1u) & 255u) << 8u)) | (((((((_e204 >> 16u) & 255u) + ((_e205 >> 16u) & 255u)) + 1u) >> 1u) & 255u) << 16u)) | (((((((_e204 >> 24u) & 255u) + ((_e205 >> 24u) & 255u)) + 1u) >> 1u) & 255u) << 24u);
        }
    }
    uint base_1 = (4u + (count * 4u)) + (lane * 12u);
    value = 1u;
    scale = uint {};
    bias = uint {};
    scale = 16909060u;
    bias = 2164195711u;
    uint _e272 = value;
    value = _e272 + static_cast<uint>(1);
    uint _e276 = scale;
    uint _e278 = bias;
    uint _e279 = (_e272 * _e276) ^ _e278;
    scale_1 = uint {};
    bias_1 = uint {};
    scale_1 = 50661129u;
    bias_1 = 4261576960u;
    uint _e288 = value;
    value = _e288 + static_cast<uint>(1);
    uint _e292 = scale_1;
    uint _e294 = bias_1;
    uint _e295 = (_e288 * _e292) ^ _e294;
    int _e307 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e279 & 65535u) ^ 32768u)) - as_type<uint>(32768))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e295 & 65535u) ^ 32768u)) - as_type<uint>(32768))));
    int _e331 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e279 >> 16u) & 65535u) ^ 32768u)) - as_type<uint>(32768))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e295 >> 16u) & 65535u) ^ 32768u)) - as_type<uint>(32768))));
    output[base_1] = (static_cast<uint>(as_type<int>(as_type<uint>(naga_div(as_type<int>(as_type<uint>(_e307) + as_type<uint>((_e307 < 0) ? -1 : 1)), 2)) + as_type<uint>(65536))) & 65535u) | ((static_cast<uint>(as_type<int>(as_type<uint>(naga_div(as_type<int>(as_type<uint>(_e331) + as_type<uint>((_e331 < 0) ? -1 : 1)), 2)) + as_type<uint>(65536))) & 65535u) << 16u);
    scale_2 = uint {};
    bias_2 = uint {};
    scale_2 = 16909060u;
    bias_2 = 2164195711u;
    uint _e351 = value;
    value = _e351 + static_cast<uint>(1);
    uint _e355 = scale_2;
    uint _e357 = bias_2;
    uint _e358 = (_e351 * _e355) ^ _e357;
    scale_3 = uint {};
    bias_3 = uint {};
    scale_3 = 50661129u;
    bias_3 = 4261576960u;
    uint _e367 = value;
    value = _e367 + static_cast<uint>(1);
    uint _e371 = scale_3;
    uint _e373 = bias_3;
    uint _e374 = (_e367 * _e371) ^ _e373;
    int _e386 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e358 & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e374 & 255u) ^ 128u)) - as_type<uint>(128))));
    int _e410 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e358 >> 8u) & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e374 >> 8u) & 255u) ^ 128u)) - as_type<uint>(128))));
    int _e431 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e358 >> 16u) & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e374 >> 16u) & 255u) ^ 128u)) - as_type<uint>(128))));
    int _e452 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e358 >> 24u) & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e374 >> 24u) & 255u) ^ 128u)) - as_type<uint>(128))));
    output[static_cast<uint>(base_1 + 1u)] = (((static_cast<uint>(as_type<int>(as_type<uint>(naga_div(as_type<int>(as_type<uint>(_e386) + as_type<uint>((_e386 < 0) ? -1 : 1)), 2)) + as_type<uint>(256))) & 255u) | ((static_cast<uint>(as_type<int>(as_type<uint>(naga_div(as_type<int>(as_type<uint>(_e410) + as_type<uint>((_e410 < 0) ? -1 : 1)), 2)) + as_type<uint>(256))) & 255u) << 8u)) | ((static_cast<uint>(as_type<int>(as_type<uint>(naga_div(as_type<int>(as_type<uint>(_e431) + as_type<uint>((_e431 < 0) ? -1 : 1)), 2)) + as_type<uint>(256))) & 255u) << 16u)) | ((static_cast<uint>(as_type<int>(as_type<uint>(naga_div(as_type<int>(as_type<uint>(_e452) + as_type<uint>((_e452 < 0) ? -1 : 1)), 2)) + as_type<uint>(256))) & 255u) << 24u);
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
    output[static_cast<uint>(base_1 + 2u)] = (((((_e481 & 65535u) + (_e497 & 65535u)) + 1u) >> 1u) & 65535u) | (((((((_e481 >> 16u) & 65535u) + ((_e497 >> 16u) & 65535u)) + 1u) >> 1u) & 65535u) << 16u);
    scale_6 = uint {};
    bias_6 = uint {};
    scale_6 = 16909060u;
    bias_6 = 2164195711u;
    uint _e529 = value;
    value = _e529 + static_cast<uint>(1);
    uint _e533 = scale_6;
    uint _e535 = bias_6;
    uint _e536 = (_e529 * _e533) ^ _e535;
    scale_7 = uint {};
    bias_7 = uint {};
    scale_7 = 50661129u;
    bias_7 = 4261576960u;
    uint _e545 = value;
    value = _e545 + static_cast<uint>(1);
    uint _e549 = scale_7;
    uint _e551 = bias_7;
    uint _e552 = (_e545 * _e549) ^ _e551;
    output[static_cast<uint>(base_1 + 3u)] = (((((((_e536 & 255u) + (_e552 & 255u)) + 1u) >> 1u) & 255u) | (((((((_e536 >> 8u) & 255u) + ((_e552 >> 8u) & 255u)) + 1u) >> 1u) & 255u) << 8u)) | (((((((_e536 >> 16u) & 255u) + ((_e552 >> 16u) & 255u)) + 1u) >> 1u) & 255u) << 16u)) | (((((((_e536 >> 24u) & 255u) + ((_e552 >> 24u) & 255u)) + 1u) >> 1u) & 255u) << 24u);
    if ((lane & 1u) == 0u) {
        uint _e602 = value;
        value = _e602 + static_cast<uint>(1);
        uint _e606 = value;
        value = _e606 + static_cast<uint>(1);
        int _e621 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e602 & 65535u) ^ 32768u)) - as_type<uint>(32768))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e606 & 65535u) ^ 32768u)) - as_type<uint>(32768))));
        int _e645 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e602 >> 16u) & 65535u) ^ 32768u)) - as_type<uint>(32768))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e606 >> 16u) & 65535u) ^ 32768u)) - as_type<uint>(32768))));
        local = (static_cast<uint>(as_type<int>(as_type<uint>(naga_div(as_type<int>(as_type<uint>(_e621) + as_type<uint>((_e621 < 0) ? -1 : 1)), 2)) + as_type<uint>(65536))) & 65535u) | ((static_cast<uint>(as_type<int>(as_type<uint>(naga_div(as_type<int>(as_type<uint>(_e645) + as_type<uint>((_e645 < 0) ? -1 : 1)), 2)) + as_type<uint>(65536))) & 65535u) << 16u);
    } else {
        local = 0u;
    }
    uint _e658 = value;
    output[static_cast<uint>(base_1 + 4u)] = _e658;
    local_1 = false;
    if (false) {
        uint _e665 = value;
        value = _e665 + static_cast<uint>(1);
        uint _e669 = value;
        value = _e669 + static_cast<uint>(1);
        local_1 = ((((((_e665 & 65535u) + (_e669 & 65535u)) + 1u) >> 1u) & 65535u) | (((((((_e665 >> 16u) & 65535u) + ((_e669 >> 16u) & 65535u)) + 1u) >> 1u) & 65535u) << 16u)) != 0u;
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e696 = value;
        value = _e696 + static_cast<uint>(1);
        uint _e700 = value;
        value = _e700 + static_cast<uint>(1);
        int _e715 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e696 & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e700 & 255u) ^ 128u)) - as_type<uint>(128))));
        int _e739 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e696 >> 8u) & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e700 >> 8u) & 255u) ^ 128u)) - as_type<uint>(128))));
        int _e760 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e696 >> 16u) & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e700 >> 16u) & 255u) ^ 128u)) - as_type<uint>(128))));
        int _e781 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e696 >> 24u) & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e700 >> 24u) & 255u) ^ 128u)) - as_type<uint>(128))));
        local_2 = ((((static_cast<uint>(as_type<int>(as_type<uint>(naga_div(as_type<int>(as_type<uint>(_e715) + as_type<uint>((_e715 < 0) ? -1 : 1)), 2)) + as_type<uint>(256))) & 255u) | ((static_cast<uint>(as_type<int>(as_type<uint>(naga_div(as_type<int>(as_type<uint>(_e739) + as_type<uint>((_e739 < 0) ? -1 : 1)), 2)) + as_type<uint>(256))) & 255u) << 8u)) | ((static_cast<uint>(as_type<int>(as_type<uint>(naga_div(as_type<int>(as_type<uint>(_e760) + as_type<uint>((_e760 < 0) ? -1 : 1)), 2)) + as_type<uint>(256))) & 255u) << 16u)) | ((static_cast<uint>(as_type<int>(as_type<uint>(naga_div(as_type<int>(as_type<uint>(_e781) + as_type<uint>((_e781 < 0) ? -1 : 1)), 2)) + as_type<uint>(256))) & 255u) << 24u)) != 0u;
    }
    uint _e793 = value;
    value = _e793 + static_cast<uint>(1);
    uint _e797 = value;
    value = _e797 + static_cast<uint>(1);
    uint _e801 = value;
    output[static_cast<uint>(base_1 + 5u)] = _e801;
    index = 1u;
    uint _e808 = index;
    index = _e808 + static_cast<uint>(1);
    uint _e813 = input[_e808];
    uint _e814 = index;
    index = _e814 + static_cast<uint>(1);
    uint _e819 = input[_e814];
    output[static_cast<uint>(base_1 + 6u)] = (((((((_e813 & 255u) + (_e819 & 255u)) + 1u) >> 1u) & 255u) | (((((((_e813 >> 8u) & 255u) + ((_e819 >> 8u) & 255u)) + 1u) >> 1u) & 255u) << 8u)) | (((((((_e813 >> 16u) & 255u) + ((_e819 >> 16u) & 255u)) + 1u) >> 1u) & 255u) << 16u)) | (((((((_e813 >> 24u) & 255u) + ((_e819 >> 24u) & 255u)) + 1u) >> 1u) & 255u) << 24u);
    uint _e865 = index;
    output[static_cast<uint>(base_1 + 7u)] = _e865;
    int _e883 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((4294967295u & 65535u) ^ 32768u)) - as_type<uint>(32768))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((0u & 65535u) ^ 32768u)) - as_type<uint>(32768))));
    int _e907 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((4294967295u >> 16u) & 65535u) ^ 32768u)) - as_type<uint>(32768))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((0u >> 16u) & 65535u) ^ 32768u)) - as_type<uint>(32768))));
    output[static_cast<uint>(base_1 + 8u)] = (static_cast<uint>(as_type<int>(as_type<uint>(naga_div(as_type<int>(as_type<uint>(_e883) + as_type<uint>((_e883 < 0) ? -1 : 1)), 2)) + as_type<uint>(65536))) & 65535u) | ((static_cast<uint>(as_type<int>(as_type<uint>(naga_div(as_type<int>(as_type<uint>(_e907) + as_type<uint>((_e907 < 0) ? -1 : 1)), 2)) + as_type<uint>(65536))) & 65535u) << 16u);
    int _e934 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((4261281277u & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((0u & 255u) ^ 128u)) - as_type<uint>(128))));
    int _e958 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((4261281277u >> 8u) & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((0u >> 8u) & 255u) ^ 128u)) - as_type<uint>(128))));
    int _e979 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((4261281277u >> 16u) & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((0u >> 16u) & 255u) ^ 128u)) - as_type<uint>(128))));
    int _e1000 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((4261281277u >> 24u) & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((0u >> 24u) & 255u) ^ 128u)) - as_type<uint>(128))));
    output[static_cast<uint>(base_1 + 9u)] = (((static_cast<uint>(as_type<int>(as_type<uint>(naga_div(as_type<int>(as_type<uint>(_e934) + as_type<uint>((_e934 < 0) ? -1 : 1)), 2)) + as_type<uint>(256))) & 255u) | ((static_cast<uint>(as_type<int>(as_type<uint>(naga_div(as_type<int>(as_type<uint>(_e958) + as_type<uint>((_e958 < 0) ? -1 : 1)), 2)) + as_type<uint>(256))) & 255u) << 8u)) | ((static_cast<uint>(as_type<int>(as_type<uint>(naga_div(as_type<int>(as_type<uint>(_e979) + as_type<uint>((_e979 < 0) ? -1 : 1)), 2)) + as_type<uint>(256))) & 255u) << 16u)) | ((static_cast<uint>(as_type<int>(as_type<uint>(naga_div(as_type<int>(as_type<uint>(_e1000) + as_type<uint>((_e1000 < 0) ? -1 : 1)), 2)) + as_type<uint>(256))) & 255u) << 24u);
    output[static_cast<uint>(base_1 + 10u)] = (((((4294967295u & 65535u) + (0u & 65535u)) + 1u) >> 1u) & 65535u) | (((((((4294967295u >> 16u) & 65535u) + ((0u >> 16u) & 65535u)) + 1u) >> 1u) & 65535u) << 16u);
    output[static_cast<uint>(base_1 + 11u)] = (((((((4294967295u & 255u) + (4294967295u & 255u)) + 1u) >> 1u) & 255u) | (((((((4294967295u >> 8u) & 255u) + ((4294967295u >> 8u) & 255u)) + 1u) >> 1u) & 255u) << 8u)) | (((((((4294967295u >> 16u) & 255u) + ((4294967295u >> 16u) & 255u)) + 1u) >> 1u) & 255u) << 16u)) | (((((((4294967295u >> 24u) & 255u) + ((4294967295u >> 24u) & 255u)) + 1u) >> 1u) & 255u) << 24u);
}
