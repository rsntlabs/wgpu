// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_1[1];

struct packed_negationInput {
};
kernel void packed_negation(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1& output [[buffer(0)]]
, device type_1 const& input [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    uint row = {};
    uint value = {};
    uint base = {};
    uint value_1 = {};
    uint local = {};
    bool local_1 = {};
    bool local_2 = {};
    uint index = {};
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
                uint _e137 = row;
                row = _e137 + 64u;
            }
            loop_init = false;
            uint _e8 = row;
            if (_e8 < count) {
            } else {
                break;
            }
            uint _e10 = row;
            uint _e15 = input[static_cast<uint>(1u + _e10)];
            value = _e15;
            uint _e17 = row;
            base = 4u + (_e17 * 4u);
            uint _e23 = value;
            uint _e36 = base;
            output[_e36] = ((65536u - (_e23 & 65535u)) & 65535u) | (((65536u - ((_e23 >> 16u) & 65535u)) & 65535u) << 16u);
            uint _e39 = value;
            uint _e66 = base;
            output[static_cast<uint>(_e66 + 1u)] = ((((256u - (_e39 & 255u)) & 255u) | (((256u - ((_e39 >> 8u) & 255u)) & 255u) << 8u)) | (((256u - ((_e39 >> 16u) & 255u)) & 255u) << 16u)) | (((256u - ((_e39 >> 24u) & 255u)) & 255u) << 24u);
            uint _e71 = value;
            uint _e73 = _e71 & 65535u;
            uint _e83 = (_e71 >> 16u) & 65535u;
            uint _e90 = base;
            output[static_cast<uint>(_e90 + 2u)] = ((_e73 == 32768u) ? 32767u : ((65536u - _e73) & 65535u)) | (((_e83 == 32768u) ? 32767u : ((65536u - _e83) & 65535u)) << 16u);
            uint _e95 = value;
            uint _e97 = _e95 & 255u;
            uint _e107 = (_e95 >> 8u) & 255u;
            uint _e116 = (_e95 >> 16u) & 255u;
            uint _e125 = (_e95 >> 24u) & 255u;
            uint _e132 = base;
            output[static_cast<uint>(_e132 + 3u)] = ((((_e97 == 128u) ? 127u : ((256u - _e97) & 255u)) | (((_e107 == 128u) ? 127u : ((256u - _e107) & 255u)) << 8u)) | (((_e116 == 128u) ? 127u : ((256u - _e116) & 255u)) << 16u)) | (((_e125 == 128u) ? 127u : ((256u - _e125) & 255u)) << 24u);
        }
    }
    uint base_1 = (4u + (count * 4u)) + (lane * 17u);
    value_1 = 1u;
    uint _e149 = value_1;
    value_1 = _e149 + static_cast<uint>(1);
    uint _e156 = (_e149 * 16909060u) ^ 2164195711u;
    output[base_1] = ((65536u - (_e156 & 65535u)) & 65535u) | (((65536u - ((_e156 >> 16u) & 65535u)) & 65535u) << 16u);
    uint _e171 = value_1;
    value_1 = _e171 + static_cast<uint>(1);
    uint _e178 = (_e171 * 16909060u) ^ 2164195711u;
    output[static_cast<uint>(base_1 + 1u)] = ((((256u - (_e178 & 255u)) & 255u) | (((256u - ((_e178 >> 8u) & 255u)) & 255u) << 8u)) | (((256u - ((_e178 >> 16u) & 255u)) & 255u) << 16u)) | (((256u - ((_e178 >> 24u) & 255u)) & 255u) << 24u);
    uint _e209 = value_1;
    value_1 = _e209 + static_cast<uint>(1);
    uint _e216 = (_e209 * 16909060u) ^ 2164195711u;
    uint _e218 = _e216 & 65535u;
    uint _e228 = (_e216 >> 16u) & 65535u;
    output[static_cast<uint>(base_1 + 2u)] = ((_e218 == 32768u) ? 32767u : ((65536u - _e218) & 65535u)) | (((_e228 == 32768u) ? 32767u : ((65536u - _e228) & 65535u)) << 16u);
    uint _e239 = value_1;
    value_1 = _e239 + static_cast<uint>(1);
    uint _e246 = (_e239 * 16909060u) ^ 2164195711u;
    uint _e248 = _e246 & 255u;
    uint _e258 = (_e246 >> 8u) & 255u;
    uint _e267 = (_e246 >> 16u) & 255u;
    uint _e276 = (_e246 >> 24u) & 255u;
    output[static_cast<uint>(base_1 + 3u)] = ((((_e248 == 128u) ? 127u : ((256u - _e248) & 255u)) | (((_e258 == 128u) ? 127u : ((256u - _e258) & 255u)) << 8u)) | (((_e267 == 128u) ? 127u : ((256u - _e267) & 255u)) << 16u)) | (((_e276 == 128u) ? 127u : ((256u - _e276) & 255u)) << 24u);
    uint _e287 = value_1;
    value_1 = _e287 + static_cast<uint>(1);
    uint _e316 = ((((256u - (_e287 & 255u)) & 255u) | (((256u - ((_e287 >> 8u) & 255u)) & 255u) << 8u)) | (((256u - ((_e287 >> 16u) & 255u)) & 255u) << 16u)) | (((256u - ((_e287 >> 24u) & 255u)) & 255u) << 24u);
    output[static_cast<uint>(base_1 + 4u)] = ((((256u - (_e316 & 255u)) & 255u) | (((256u - ((_e316 >> 8u) & 255u)) & 255u) << 8u)) | (((256u - ((_e316 >> 16u) & 255u)) & 255u) << 16u)) | (((256u - ((_e316 >> 24u) & 255u)) & 255u) << 24u);
    if ((lane & 1u) == 0u) {
        uint _e351 = value_1;
        value_1 = _e351 + static_cast<uint>(1);
        uint _e356 = _e351 & 255u;
        uint _e366 = (_e351 >> 8u) & 255u;
        uint _e375 = (_e351 >> 16u) & 255u;
        uint _e384 = (_e351 >> 24u) & 255u;
        local = ((((_e356 == 128u) ? 127u : ((256u - _e356) & 255u)) | (((_e366 == 128u) ? 127u : ((256u - _e366) & 255u)) << 8u)) | (((_e375 == 128u) ? 127u : ((256u - _e375) & 255u)) << 16u)) | (((_e384 == 128u) ? 127u : ((256u - _e384) & 255u)) << 24u);
    } else {
        local = 0u;
    }
    uint _e394 = value_1;
    output[static_cast<uint>(base_1 + 5u)] = _e394;
    local_1 = false;
    if (false) {
        uint _e401 = value_1;
        value_1 = _e401 + static_cast<uint>(1);
        local_1 = (((65536u - (_e401 & 65535u)) & 65535u) | (((65536u - ((_e401 >> 16u) & 65535u)) & 65535u) << 16u)) != 0u;
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e421 = value_1;
        value_1 = _e421 + static_cast<uint>(1);
        local_2 = (((((256u - (_e421 & 255u)) & 255u) | (((256u - ((_e421 >> 8u) & 255u)) & 255u) << 8u)) | (((256u - ((_e421 >> 16u) & 255u)) & 255u) << 16u)) | (((256u - ((_e421 >> 24u) & 255u)) & 255u) << 24u)) != 0u;
    }
    uint _e453 = value_1;
    value_1 = _e453 + static_cast<uint>(1);
    uint _e457 = value_1;
    output[static_cast<uint>(base_1 + 6u)] = _e457;
    index = 1u;
    uint _e464 = index;
    index = _e464 + static_cast<uint>(1);
    uint _e469 = input[_e464];
    uint _e471 = _e469 & 65535u;
    uint _e481 = (_e469 >> 16u) & 65535u;
    output[static_cast<uint>(base_1 + 7u)] = ((_e471 == 32768u) ? 32767u : ((65536u - _e471) & 65535u)) | (((_e481 == 32768u) ? 32767u : ((65536u - _e481) & 65535u)) << 16u);
    uint _e492 = index;
    output[static_cast<uint>(base_1 + 8u)] = _e492;
    output[static_cast<uint>(base_1 + 9u)] = ((65536u - (2147516416u & 65535u)) & 65535u) | (((65536u - ((2147516416u >> 16u) & 65535u)) & 65535u) << 16u);
    uint _e516 = 2147516416u & 65535u;
    uint _e526 = (2147516416u >> 16u) & 65535u;
    output[static_cast<uint>(base_1 + 10u)] = ((_e516 == 32768u) ? 32767u : ((65536u - _e516) & 65535u)) | (((_e526 == 32768u) ? 32767u : ((65536u - _e526) & 65535u)) << 16u);
    output[static_cast<uint>(base_1 + 11u)] = ((((256u - (2155905152u & 255u)) & 255u) | (((256u - ((2155905152u >> 8u) & 255u)) & 255u) << 8u)) | (((256u - ((2155905152u >> 16u) & 255u)) & 255u) << 16u)) | (((256u - ((2155905152u >> 24u) & 255u)) & 255u) << 24u);
    uint _e570 = 2155905152u & 255u;
    uint _e580 = (2155905152u >> 8u) & 255u;
    uint _e589 = (2155905152u >> 16u) & 255u;
    uint _e598 = (2155905152u >> 24u) & 255u;
    output[static_cast<uint>(base_1 + 12u)] = ((((_e570 == 128u) ? 127u : ((256u - _e570) & 255u)) | (((_e580 == 128u) ? 127u : ((256u - _e580) & 255u)) << 8u)) | (((_e589 == 128u) ? 127u : ((256u - _e589) & 255u)) << 16u)) | (((_e598 == 128u) ? 127u : ((256u - _e598) & 255u)) << 24u);
    uint _e621 = ((65536u - (2147516416u & 65535u)) & 65535u) | (((65536u - ((2147516416u >> 16u) & 65535u)) & 65535u) << 16u);
    output[static_cast<uint>(base_1 + 13u)] = ((65536u - (_e621 & 65535u)) & 65535u) | (((65536u - ((_e621 >> 16u) & 65535u)) & 65535u) << 16u);
    uint _e664 = ((((256u - (2155905152u & 255u)) & 255u) | (((256u - ((2155905152u >> 8u) & 255u)) & 255u) << 8u)) | (((256u - ((2155905152u >> 16u) & 255u)) & 255u) << 16u)) | (((256u - ((2155905152u >> 24u) & 255u)) & 255u) << 24u);
    output[static_cast<uint>(base_1 + 14u)] = ((((256u - (_e664 & 255u)) & 255u) | (((256u - ((_e664 >> 8u) & 255u)) & 255u) << 8u)) | (((256u - ((_e664 >> 16u) & 255u)) & 255u) << 16u)) | (((256u - ((_e664 >> 24u) & 255u)) & 255u) << 24u);
    uint _e697 = 2147516416u & 65535u;
    uint _e707 = (2147516416u >> 16u) & 65535u;
    uint _e713 = ((_e697 == 32768u) ? 32767u : ((65536u - _e697) & 65535u)) | (((_e707 == 32768u) ? 32767u : ((65536u - _e707) & 65535u)) << 16u);
    uint _e715 = _e713 & 65535u;
    uint _e725 = (_e713 >> 16u) & 65535u;
    output[static_cast<uint>(base_1 + 15u)] = ((_e715 == 32768u) ? 32767u : ((65536u - _e715) & 65535u)) | (((_e725 == 32768u) ? 32767u : ((65536u - _e725) & 65535u)) << 16u);
    uint _e738 = 2155905152u & 255u;
    uint _e748 = (2155905152u >> 8u) & 255u;
    uint _e757 = (2155905152u >> 16u) & 255u;
    uint _e766 = (2155905152u >> 24u) & 255u;
    uint _e772 = ((((_e738 == 128u) ? 127u : ((256u - _e738) & 255u)) | (((_e748 == 128u) ? 127u : ((256u - _e748) & 255u)) << 8u)) | (((_e757 == 128u) ? 127u : ((256u - _e757) & 255u)) << 16u)) | (((_e766 == 128u) ? 127u : ((256u - _e766) & 255u)) << 24u);
    uint _e774 = _e772 & 255u;
    uint _e784 = (_e772 >> 8u) & 255u;
    uint _e793 = (_e772 >> 16u) & 255u;
    uint _e802 = (_e772 >> 24u) & 255u;
    output[static_cast<uint>(base_1 + 16u)] = ((((_e774 == 128u) ? 127u : ((256u - _e774) & 255u)) | (((_e784 == 128u) ? 127u : ((256u - _e784) & 255u)) << 8u)) | (((_e793 == 128u) ? 127u : ((256u - _e793) & 255u)) << 16u)) | (((_e802 == 128u) ? 127u : ((256u - _e802) & 255u)) << 24u);
}
