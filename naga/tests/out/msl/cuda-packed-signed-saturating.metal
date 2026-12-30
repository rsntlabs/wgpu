// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_1[1];

struct packed_signed_saturatingInput {
};
kernel void packed_signed_saturating(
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
                uint _e280 = row;
                row = _e280 + 64u;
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
            uint _e73 = base;
            output[_e73] = (static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e34 & 65535u) ^ 32768u)) - as_type<uint>(32768))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e35 & 65535u) ^ 32768u)) - as_type<uint>(32768)))), -32768, 32767)) + as_type<uint>(65536))) & 65535u) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e34 >> 16u) & 65535u) ^ 32768u)) - as_type<uint>(32768))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e35 >> 16u) & 65535u) ^ 32768u)) - as_type<uint>(32768)))), -32768, 32767)) + as_type<uint>(65536))) & 65535u) << 16u);
            uint _e76 = a;
            uint _e77 = b;
            uint _e151 = base;
            output[static_cast<uint>(_e151 + 1u)] = (((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e76 & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e77 & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e76 >> 8u) & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e77 >> 8u) & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) << 8u)) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e76 >> 16u) & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e77 >> 16u) & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) << 16u)) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e76 >> 24u) & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e77 >> 24u) & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) << 24u);
            uint _e156 = a;
            uint _e157 = b;
            uint _e195 = base;
            output[static_cast<uint>(_e195 + 2u)] = (static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e156 & 65535u) ^ 32768u)) - as_type<uint>(32768))) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e157 & 65535u) ^ 32768u)) - as_type<uint>(32768)))), -32768, 32767)) + as_type<uint>(65536))) & 65535u) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e156 >> 16u) & 65535u) ^ 32768u)) - as_type<uint>(32768))) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e157 >> 16u) & 65535u) ^ 32768u)) - as_type<uint>(32768)))), -32768, 32767)) + as_type<uint>(65536))) & 65535u) << 16u);
            uint _e200 = a;
            uint _e201 = b;
            uint _e275 = base;
            output[static_cast<uint>(_e275 + 3u)] = (((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e200 & 255u) ^ 128u)) - as_type<uint>(128))) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e201 & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e200 >> 8u) & 255u) ^ 128u)) - as_type<uint>(128))) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e201 >> 8u) & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) << 8u)) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e200 >> 16u) & 255u) ^ 128u)) - as_type<uint>(128))) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e201 >> 16u) & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) << 16u)) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e200 >> 24u) & 255u) ^ 128u)) - as_type<uint>(128))) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e201 >> 24u) & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) << 24u);
        }
    }
    uint base_1 = (4u + (count * 4u)) + (lane * 12u);
    value = 1u;
    scale = uint {};
    bias = uint {};
    scale = 16909060u;
    bias = 2164195711u;
    uint _e300 = value;
    value = _e300 + static_cast<uint>(1);
    uint _e304 = scale;
    uint _e306 = bias;
    uint _e307 = (_e300 * _e304) ^ _e306;
    scale_1 = uint {};
    bias_1 = uint {};
    scale_1 = 50661129u;
    bias_1 = 4261576960u;
    uint _e316 = value;
    value = _e316 + static_cast<uint>(1);
    uint _e320 = scale_1;
    uint _e322 = bias_1;
    uint _e323 = (_e316 * _e320) ^ _e322;
    output[base_1] = (static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e307 & 65535u) ^ 32768u)) - as_type<uint>(32768))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e323 & 65535u) ^ 32768u)) - as_type<uint>(32768)))), -32768, 32767)) + as_type<uint>(65536))) & 65535u) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e307 >> 16u) & 65535u) ^ 32768u)) - as_type<uint>(32768))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e323 >> 16u) & 65535u) ^ 32768u)) - as_type<uint>(32768)))), -32768, 32767)) + as_type<uint>(65536))) & 65535u) << 16u);
    scale_2 = uint {};
    bias_2 = uint {};
    scale_2 = 16909060u;
    bias_2 = 2164195711u;
    uint _e371 = value;
    value = _e371 + static_cast<uint>(1);
    uint _e375 = scale_2;
    uint _e377 = bias_2;
    uint _e378 = (_e371 * _e375) ^ _e377;
    scale_3 = uint {};
    bias_3 = uint {};
    scale_3 = 50661129u;
    bias_3 = 4261576960u;
    uint _e387 = value;
    value = _e387 + static_cast<uint>(1);
    uint _e391 = scale_3;
    uint _e393 = bias_3;
    uint _e394 = (_e387 * _e391) ^ _e393;
    output[static_cast<uint>(base_1 + 1u)] = (((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e378 & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e394 & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e378 >> 8u) & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e394 >> 8u) & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) << 8u)) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e378 >> 16u) & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e394 >> 16u) & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) << 16u)) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e378 >> 24u) & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e394 >> 24u) & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) << 24u);
    scale_4 = uint {};
    bias_4 = uint {};
    scale_4 = 16909060u;
    bias_4 = 2164195711u;
    uint _e480 = value;
    value = _e480 + static_cast<uint>(1);
    uint _e484 = scale_4;
    uint _e486 = bias_4;
    uint _e487 = (_e480 * _e484) ^ _e486;
    scale_5 = uint {};
    bias_5 = uint {};
    scale_5 = 50661129u;
    bias_5 = 4261576960u;
    uint _e496 = value;
    value = _e496 + static_cast<uint>(1);
    uint _e500 = scale_5;
    uint _e502 = bias_5;
    uint _e503 = (_e496 * _e500) ^ _e502;
    output[static_cast<uint>(base_1 + 2u)] = (static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e487 & 65535u) ^ 32768u)) - as_type<uint>(32768))) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e503 & 65535u) ^ 32768u)) - as_type<uint>(32768)))), -32768, 32767)) + as_type<uint>(65536))) & 65535u) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e487 >> 16u) & 65535u) ^ 32768u)) - as_type<uint>(32768))) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e503 >> 16u) & 65535u) ^ 32768u)) - as_type<uint>(32768)))), -32768, 32767)) + as_type<uint>(65536))) & 65535u) << 16u);
    scale_6 = uint {};
    bias_6 = uint {};
    scale_6 = 16909060u;
    bias_6 = 2164195711u;
    uint _e553 = value;
    value = _e553 + static_cast<uint>(1);
    uint _e557 = scale_6;
    uint _e559 = bias_6;
    uint _e560 = (_e553 * _e557) ^ _e559;
    scale_7 = uint {};
    bias_7 = uint {};
    scale_7 = 50661129u;
    bias_7 = 4261576960u;
    uint _e569 = value;
    value = _e569 + static_cast<uint>(1);
    uint _e573 = scale_7;
    uint _e575 = bias_7;
    uint _e576 = (_e569 * _e573) ^ _e575;
    output[static_cast<uint>(base_1 + 3u)] = (((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e560 & 255u) ^ 128u)) - as_type<uint>(128))) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e576 & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e560 >> 8u) & 255u) ^ 128u)) - as_type<uint>(128))) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e576 >> 8u) & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) << 8u)) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e560 >> 16u) & 255u) ^ 128u)) - as_type<uint>(128))) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e576 >> 16u) & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) << 16u)) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e560 >> 24u) & 255u) ^ 128u)) - as_type<uint>(128))) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e576 >> 24u) & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) << 24u);
    if ((lane & 1u) == 0u) {
        uint _e658 = value;
        value = _e658 + static_cast<uint>(1);
        uint _e662 = value;
        value = _e662 + static_cast<uint>(1);
        local = (static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e658 & 65535u) ^ 32768u)) - as_type<uint>(32768))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e662 & 65535u) ^ 32768u)) - as_type<uint>(32768)))), -32768, 32767)) + as_type<uint>(65536))) & 65535u) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e658 >> 16u) & 65535u) ^ 32768u)) - as_type<uint>(32768))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e662 >> 16u) & 65535u) ^ 32768u)) - as_type<uint>(32768)))), -32768, 32767)) + as_type<uint>(65536))) & 65535u) << 16u);
    } else {
        local = 0u;
    }
    uint _e706 = value;
    output[static_cast<uint>(base_1 + 4u)] = _e706;
    local_1 = false;
    if (false) {
        uint _e713 = value;
        value = _e713 + static_cast<uint>(1);
        uint _e717 = value;
        value = _e717 + static_cast<uint>(1);
        local_1 = ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e713 & 65535u) ^ 32768u)) - as_type<uint>(32768))) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e717 & 65535u) ^ 32768u)) - as_type<uint>(32768)))), -32768, 32767)) + as_type<uint>(65536))) & 65535u) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e713 >> 16u) & 65535u) ^ 32768u)) - as_type<uint>(32768))) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e717 >> 16u) & 65535u) ^ 32768u)) - as_type<uint>(32768)))), -32768, 32767)) + as_type<uint>(65536))) & 65535u) << 16u)) != 0u;
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e762 = value;
        value = _e762 + static_cast<uint>(1);
        uint _e766 = value;
        value = _e766 + static_cast<uint>(1);
        local_2 = ((((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e762 & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e766 & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e762 >> 8u) & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e766 >> 8u) & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) << 8u)) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e762 >> 16u) & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e766 >> 16u) & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) << 16u)) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e762 >> 24u) & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e766 >> 24u) & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) << 24u)) != 0u;
    }
    uint _e845 = value;
    value = _e845 + static_cast<uint>(1);
    uint _e849 = value;
    value = _e849 + static_cast<uint>(1);
    uint _e853 = value;
    output[static_cast<uint>(base_1 + 5u)] = _e853;
    index = 1u;
    uint _e860 = index;
    index = _e860 + static_cast<uint>(1);
    uint _e865 = input[_e860];
    uint _e866 = index;
    index = _e866 + static_cast<uint>(1);
    uint _e871 = input[_e866];
    output[static_cast<uint>(base_1 + 6u)] = (((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e865 & 255u) ^ 128u)) - as_type<uint>(128))) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e871 & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e865 >> 8u) & 255u) ^ 128u)) - as_type<uint>(128))) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e871 >> 8u) & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) << 8u)) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e865 >> 16u) & 255u) ^ 128u)) - as_type<uint>(128))) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e871 >> 16u) & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) << 16u)) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e865 >> 24u) & 255u) ^ 128u)) - as_type<uint>(128))) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((_e871 >> 24u) & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) << 24u);
    uint _e949 = index;
    output[static_cast<uint>(base_1 + 7u)] = _e949;
    output[static_cast<uint>(base_1 + 8u)] = (static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((2147450879u & 65535u) ^ 32768u)) - as_type<uint>(32768))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((65537u & 65535u) ^ 32768u)) - as_type<uint>(32768)))), -32768, 32767)) + as_type<uint>(65536))) & 65535u) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((2147450879u >> 16u) & 65535u) ^ 32768u)) - as_type<uint>(32768))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((65537u >> 16u) & 65535u) ^ 32768u)) - as_type<uint>(32768)))), -32768, 32767)) + as_type<uint>(65536))) & 65535u) << 16u);
    output[static_cast<uint>(base_1 + 9u)] = (((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((2139062143u & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((16843009u & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((2139062143u >> 8u) & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((16843009u >> 8u) & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) << 8u)) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((2139062143u >> 16u) & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((16843009u >> 16u) & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) << 16u)) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((2139062143u >> 24u) & 255u) ^ 128u)) - as_type<uint>(128))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((16843009u >> 24u) & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) << 24u);
    output[static_cast<uint>(base_1 + 10u)] = (static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((2147516416u & 65535u) ^ 32768u)) - as_type<uint>(32768))) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((65537u & 65535u) ^ 32768u)) - as_type<uint>(32768)))), -32768, 32767)) + as_type<uint>(65536))) & 65535u) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((2147516416u >> 16u) & 65535u) ^ 32768u)) - as_type<uint>(32768))) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((65537u >> 16u) & 65535u) ^ 32768u)) - as_type<uint>(32768)))), -32768, 32767)) + as_type<uint>(65536))) & 65535u) << 16u);
    output[static_cast<uint>(base_1 + 11u)] = (((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((2155905152u & 255u) ^ 128u)) - as_type<uint>(128))) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((16843009u & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((2155905152u >> 8u) & 255u) ^ 128u)) - as_type<uint>(128))) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((16843009u >> 8u) & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) << 8u)) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((2155905152u >> 16u) & 255u) ^ 128u)) - as_type<uint>(128))) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((16843009u >> 16u) & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) << 16u)) | ((static_cast<uint>(as_type<int>(as_type<uint>(metal::clamp(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((2155905152u >> 24u) & 255u) ^ 128u)) - as_type<uint>(128))) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(((16843009u >> 24u) & 255u) ^ 128u)) - as_type<uint>(128)))), -128, 127)) + as_type<uint>(256))) & 255u) << 24u);
}
