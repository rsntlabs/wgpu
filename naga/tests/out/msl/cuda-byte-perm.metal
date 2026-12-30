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


struct byte_permInput {
};
kernel void byte_perm(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1& output [[buffer(0)]]
, device type_1 const& input [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    uint row = {};
    uint at = {};
    uint value = {};
    uint local = {};
    bool local_1 = {};
    bool local_2 = {};
    uint index = {};
    uint scale = {};
    uint bias = {};
    uint scale_1 = {};
    uint bias_1 = {};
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
                uint _e91 = row;
                row = _e91 + 64u;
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
            uint _e19 = at;
            uint _e24 = input[static_cast<uint>(_e19 + 1u)];
            uint _e25 = at;
            uint _e30 = input[static_cast<uint>(_e25 + 2u)];
            uint _e34 = (_e30 >> 0u) & 7u;
            uint _e51 = (_e30 >> 4u) & 7u;
            uint _e63 = (_e30 >> 8u) & 7u;
            uint _e75 = (_e30 >> 12u) & 7u;
            uint _e85 = row;
            output[static_cast<uint>(4u + _e85)] = (((0u | (((((_e34 < 4u) ? _e18 : _e24) >> ((_e34 & 3u) * 8u)) & 255u) << 0u)) | (((((_e51 < 4u) ? _e18 : _e24) >> ((_e51 & 3u) * 8u)) & 255u) << 8u)) | (((((_e63 < 4u) ? _e18 : _e24) >> ((_e63 & 3u) * 8u)) & 255u) << 16u)) | (((((_e75 < 4u) ? _e18 : _e24) >> ((_e75 & 3u) * 8u)) & 255u) << 24u);
        }
    }
    uint base = (4u + count) + (lane * 10u);
    value = 1u;
    scale = uint {};
    bias = uint {};
    scale = 16909060u;
    bias = 2164195711u;
    uint _e109 = value;
    value = _e109 + static_cast<uint>(1);
    uint _e113 = scale;
    uint _e115 = bias;
    uint _e116 = (_e109 * _e113) ^ _e115;
    scale_1 = uint {};
    bias_1 = uint {};
    scale_1 = 50661129u;
    bias_1 = 4261576960u;
    uint _e125 = value;
    value = _e125 + static_cast<uint>(1);
    uint _e129 = scale_1;
    uint _e131 = bias_1;
    uint _e132 = (_e125 * _e129) ^ _e131;
    uint _e133 = value;
    value = _e133 + static_cast<uint>(1);
    uint _e140 = (_e133 * 258u) ^ 30006u;
    uint _e144 = (_e140 >> 0u) & 7u;
    uint _e161 = (_e140 >> 4u) & 7u;
    uint _e173 = (_e140 >> 8u) & 7u;
    uint _e185 = (_e140 >> 12u) & 7u;
    output[base] = (((0u | (((((_e144 < 4u) ? _e116 : _e132) >> ((_e144 & 3u) * 8u)) & 255u) << 0u)) | (((((_e161 < 4u) ? _e116 : _e132) >> ((_e161 & 3u) * 8u)) & 255u) << 8u)) | (((((_e173 < 4u) ? _e116 : _e132) >> ((_e173 & 3u) * 8u)) & 255u) << 16u)) | (((((_e185 < 4u) ? _e116 : _e132) >> ((_e185 & 3u) * 8u)) & 255u) << 24u);
    if ((lane & 1u) == 0u) {
        uint _e201 = value;
        value = _e201 + static_cast<uint>(1);
        uint _e205 = value;
        value = _e205 + static_cast<uint>(1);
        uint _e209 = value;
        value = _e209 + static_cast<uint>(1);
        uint _e216 = (_e209 >> 0u) & 7u;
        uint _e233 = (_e209 >> 4u) & 7u;
        uint _e245 = (_e209 >> 8u) & 7u;
        uint _e257 = (_e209 >> 12u) & 7u;
        local = (((0u | (((((_e216 < 4u) ? _e201 : _e205) >> ((_e216 & 3u) * 8u)) & 255u) << 0u)) | (((((_e233 < 4u) ? _e201 : _e205) >> ((_e233 & 3u) * 8u)) & 255u) << 8u)) | (((((_e245 < 4u) ? _e201 : _e205) >> ((_e245 & 3u) * 8u)) & 255u) << 16u)) | (((((_e257 < 4u) ? _e201 : _e205) >> ((_e257 & 3u) * 8u)) & 255u) << 24u);
    } else {
        local = 0u;
    }
    uint _e270 = value;
    output[static_cast<uint>(base + 1u)] = _e270;
    local_1 = false;
    if (false) {
        uint _e277 = value;
        value = _e277 + static_cast<uint>(1);
        uint _e281 = value;
        value = _e281 + static_cast<uint>(1);
        uint _e285 = value;
        value = _e285 + static_cast<uint>(1);
        uint _e292 = (_e285 >> 0u) & 7u;
        uint _e309 = (_e285 >> 4u) & 7u;
        uint _e321 = (_e285 >> 8u) & 7u;
        uint _e333 = (_e285 >> 12u) & 7u;
        local_1 = ((((0u | (((((_e292 < 4u) ? _e277 : _e281) >> ((_e292 & 3u) * 8u)) & 255u) << 0u)) | (((((_e309 < 4u) ? _e277 : _e281) >> ((_e309 & 3u) * 8u)) & 255u) << 8u)) | (((((_e321 < 4u) ? _e277 : _e281) >> ((_e321 & 3u) * 8u)) & 255u) << 16u)) | (((((_e333 < 4u) ? _e277 : _e281) >> ((_e333 & 3u) * 8u)) & 255u) << 24u)) != 0u;
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e347 = value;
        value = _e347 + static_cast<uint>(1);
        uint _e351 = value;
        value = _e351 + static_cast<uint>(1);
        uint _e355 = value;
        value = _e355 + static_cast<uint>(1);
        uint _e362 = (_e355 >> 0u) & 7u;
        uint _e379 = (_e355 >> 4u) & 7u;
        uint _e391 = (_e355 >> 8u) & 7u;
        uint _e403 = (_e355 >> 12u) & 7u;
        local_2 = ((((0u | (((((_e362 < 4u) ? _e347 : _e351) >> ((_e362 & 3u) * 8u)) & 255u) << 0u)) | (((((_e379 < 4u) ? _e347 : _e351) >> ((_e379 & 3u) * 8u)) & 255u) << 8u)) | (((((_e391 < 4u) ? _e347 : _e351) >> ((_e391 & 3u) * 8u)) & 255u) << 16u)) | (((((_e403 < 4u) ? _e347 : _e351) >> ((_e403 & 3u) * 8u)) & 255u) << 24u)) != 0u;
    }
    uint _e415 = value;
    value = _e415 + static_cast<uint>(1);
    uint _e419 = value;
    value = _e419 + static_cast<uint>(1);
    uint _e423 = value;
    value = _e423 + static_cast<uint>(1);
    uint _e427 = value;
    output[static_cast<uint>(base + 2u)] = _e427;
    index = 1u;
    uint _e434 = index;
    index = _e434 + static_cast<uint>(1);
    uint _e439 = input[_e434];
    uint _e440 = index;
    index = _e440 + static_cast<uint>(1);
    uint _e445 = input[_e440];
    uint _e446 = index;
    index = _e446 + static_cast<uint>(1);
    uint _e451 = input[_e446];
    uint _e455 = (_e451 >> 0u) & 7u;
    uint _e472 = (_e451 >> 4u) & 7u;
    uint _e484 = (_e451 >> 8u) & 7u;
    uint _e496 = (_e451 >> 12u) & 7u;
    output[static_cast<uint>(base + 3u)] = (((0u | (((((_e455 < 4u) ? _e439 : _e445) >> ((_e455 & 3u) * 8u)) & 255u) << 0u)) | (((((_e472 < 4u) ? _e439 : _e445) >> ((_e472 & 3u) * 8u)) & 255u) << 8u)) | (((((_e484 < 4u) ? _e439 : _e445) >> ((_e484 & 3u) * 8u)) & 255u) << 16u)) | (((((_e496 < 4u) ? _e439 : _e445) >> ((_e496 & 3u) * 8u)) & 255u) << 24u);
    uint _e510 = index;
    output[static_cast<uint>(base + 4u)] = _e510;
    uint _e519 = (65535u >> 0u) & 7u;
    uint _e538 = (65535u >> 4u) & 7u;
    uint _e550 = (65535u >> 8u) & 7u;
    uint _e562 = (65535u >> 12u) & 7u;
    output[static_cast<uint>(base + 5u)] = (((0u | (((((_e519 < 4u) ? 2164195711u : 4261576960u) >> ((_e519 & 3u) * 8u)) & 255u) << 0u)) | (((((_e538 < 4u) ? 2164195711u : 4261576960u) >> ((_e538 & 3u) * 8u)) & 255u) << 8u)) | (((((_e550 < 4u) ? 2164195711u : 4261576960u) >> ((_e550 & 3u) * 8u)) & 255u) << 16u)) | (((((_e562 < 4u) ? 2164195711u : 4261576960u) >> ((_e562 & 3u) * 8u)) & 255u) << 24u);
    uint _e580 = (65535u >> 0u) & 7u;
    uint _e599 = (65535u >> 4u) & 7u;
    uint _e611 = (65535u >> 8u) & 7u;
    uint _e623 = (65535u >> 12u) & 7u;
    output[static_cast<uint>(base + 6u)] = (((0u | (((((_e580 < 4u) ? 4294967295u : 0u) >> ((_e580 & 3u) * 8u)) & 255u) << 0u)) | (((((_e599 < 4u) ? 4294967295u : 0u) >> ((_e599 & 3u) * 8u)) & 255u) << 8u)) | (((((_e611 < 4u) ? 4294967295u : 0u) >> ((_e611 & 3u) * 8u)) & 255u) << 16u)) | (((((_e623 < 4u) ? 4294967295u : 0u) >> ((_e623 & 3u) * 8u)) & 255u) << 24u);
    uint _e641 = (4294932052u >> 0u) & 7u;
    uint _e660 = (4294932052u >> 4u) & 7u;
    uint _e672 = (4294932052u >> 8u) & 7u;
    uint _e684 = (4294932052u >> 12u) & 7u;
    output[static_cast<uint>(base + 7u)] = (((0u | (((((_e641 < 4u) ? 2164195711u : 4261576960u) >> ((_e641 & 3u) * 8u)) & 255u) << 0u)) | (((((_e660 < 4u) ? 2164195711u : 4261576960u) >> ((_e660 & 3u) * 8u)) & 255u) << 8u)) | (((((_e672 < 4u) ? 2164195711u : 4261576960u) >> ((_e672 & 3u) * 8u)) & 255u) << 16u)) | (((((_e684 < 4u) ? 2164195711u : 4261576960u) >> ((_e684 & 3u) * 8u)) & 255u) << 24u);
    uint _e700 = static_cast<uint>(naga_neg(1));
    uint _e704 = (_e700 >> 0u) & 7u;
    uint _e723 = (_e700 >> 4u) & 7u;
    uint _e735 = (_e700 >> 8u) & 7u;
    uint _e747 = (_e700 >> 12u) & 7u;
    output[static_cast<uint>(base + 8u)] = (((0u | (((((_e704 < 4u) ? 2164195711u : 4261576960u) >> ((_e704 & 3u) * 8u)) & 255u) << 0u)) | (((((_e723 < 4u) ? 2164195711u : 4261576960u) >> ((_e723 & 3u) * 8u)) & 255u) << 8u)) | (((((_e735 < 4u) ? 2164195711u : 4261576960u) >> ((_e735 & 3u) * 8u)) & 255u) << 16u)) | (((((_e747 < 4u) ? 2164195711u : 4261576960u) >> ((_e747 & 3u) * 8u)) & 255u) << 24u);
    uint _e763 = static_cast<uint>(naga_neg(1));
    uint _e768 = (12816u >> 0u) & 7u;
    uint _e786 = (12816u >> 4u) & 7u;
    uint _e798 = (12816u >> 8u) & 7u;
    uint _e810 = (12816u >> 12u) & 7u;
    output[static_cast<uint>(base + 9u)] = (((0u | (((((_e768 < 4u) ? _e763 : 0u) >> ((_e768 & 3u) * 8u)) & 255u) << 0u)) | (((((_e786 < 4u) ? _e763 : 0u) >> ((_e786 & 3u) * 8u)) & 255u) << 8u)) | (((((_e798 < 4u) ? _e763 : 0u) >> ((_e798 & 3u) * 8u)) & 255u) << 16u)) | (((((_e810 < 4u) ? _e763 : 0u) >> ((_e810 & 3u) * 8u)) & 255u) << 24u);
}
