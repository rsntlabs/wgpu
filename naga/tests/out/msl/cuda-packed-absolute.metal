// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_1[1];

struct packed_absoluteInput {
};
kernel void packed_absolute(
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
                uint _e145 = row;
                row = _e145 + 64u;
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
            uint _e25 = _e23 & 65535u;
            uint _e33 = (_e23 >> 16u) & 65535u;
            uint _e39 = base;
            output[_e39] = ((_e25 >= 32768u) ? (65536u - _e25) : _e25) | (((_e33 >= 32768u) ? (65536u - _e33) : _e33) << 16u);
            uint _e42 = value;
            uint _e44 = _e42 & 255u;
            uint _e52 = (_e42 >> 8u) & 255u;
            uint _e60 = (_e42 >> 16u) & 255u;
            uint _e68 = (_e42 >> 24u) & 255u;
            uint _e74 = base;
            output[static_cast<uint>(_e74 + 1u)] = ((((_e44 >= 128u) ? (256u - _e44) : _e44) | (((_e52 >= 128u) ? (256u - _e52) : _e52) << 8u)) | (((_e60 >= 128u) ? (256u - _e60) : _e60) << 16u)) | (((_e68 >= 128u) ? (256u - _e68) : _e68) << 24u);
            uint _e79 = value;
            uint _e81 = _e79 & 65535u;
            uint _e91 = (_e79 >> 16u) & 65535u;
            uint _e98 = base;
            output[static_cast<uint>(_e98 + 2u)] = metal::min((_e81 >= 32768u) ? (65536u - _e81) : _e81, 32767u) | (metal::min((_e91 >= 32768u) ? (65536u - _e91) : _e91, 32767u) << 16u);
            uint _e103 = value;
            uint _e105 = _e103 & 255u;
            uint _e115 = (_e103 >> 8u) & 255u;
            uint _e124 = (_e103 >> 16u) & 255u;
            uint _e133 = (_e103 >> 24u) & 255u;
            uint _e140 = base;
            output[static_cast<uint>(_e140 + 3u)] = ((metal::min((_e105 >= 128u) ? (256u - _e105) : _e105, 127u) | (metal::min((_e115 >= 128u) ? (256u - _e115) : _e115, 127u) << 8u)) | (metal::min((_e124 >= 128u) ? (256u - _e124) : _e124, 127u) << 16u)) | (metal::min((_e133 >= 128u) ? (256u - _e133) : _e133, 127u) << 24u);
        }
    }
    uint base_1 = (4u + (count * 4u)) + (lane * 17u);
    value_1 = 1u;
    uint _e157 = value_1;
    value_1 = _e157 + static_cast<uint>(1);
    uint _e164 = (_e157 * 16909060u) ^ 2164195711u;
    uint _e166 = _e164 & 65535u;
    uint _e174 = (_e164 >> 16u) & 65535u;
    output[base_1] = ((_e166 >= 32768u) ? (65536u - _e166) : _e166) | (((_e174 >= 32768u) ? (65536u - _e174) : _e174) << 16u);
    uint _e182 = value_1;
    value_1 = _e182 + static_cast<uint>(1);
    uint _e189 = (_e182 * 16909060u) ^ 2164195711u;
    uint _e191 = _e189 & 255u;
    uint _e199 = (_e189 >> 8u) & 255u;
    uint _e207 = (_e189 >> 16u) & 255u;
    uint _e215 = (_e189 >> 24u) & 255u;
    output[static_cast<uint>(base_1 + 1u)] = ((((_e191 >= 128u) ? (256u - _e191) : _e191) | (((_e199 >= 128u) ? (256u - _e199) : _e199) << 8u)) | (((_e207 >= 128u) ? (256u - _e207) : _e207) << 16u)) | (((_e215 >= 128u) ? (256u - _e215) : _e215) << 24u);
    uint _e225 = value_1;
    value_1 = _e225 + static_cast<uint>(1);
    uint _e232 = (_e225 * 16909060u) ^ 2164195711u;
    uint _e234 = _e232 & 65535u;
    uint _e244 = (_e232 >> 16u) & 65535u;
    output[static_cast<uint>(base_1 + 2u)] = metal::min((_e234 >= 32768u) ? (65536u - _e234) : _e234, 32767u) | (metal::min((_e244 >= 32768u) ? (65536u - _e244) : _e244, 32767u) << 16u);
    uint _e255 = value_1;
    value_1 = _e255 + static_cast<uint>(1);
    uint _e262 = (_e255 * 16909060u) ^ 2164195711u;
    uint _e264 = _e262 & 255u;
    uint _e274 = (_e262 >> 8u) & 255u;
    uint _e283 = (_e262 >> 16u) & 255u;
    uint _e292 = (_e262 >> 24u) & 255u;
    output[static_cast<uint>(base_1 + 3u)] = ((metal::min((_e264 >= 128u) ? (256u - _e264) : _e264, 127u) | (metal::min((_e274 >= 128u) ? (256u - _e274) : _e274, 127u) << 8u)) | (metal::min((_e283 >= 128u) ? (256u - _e283) : _e283, 127u) << 16u)) | (metal::min((_e292 >= 128u) ? (256u - _e292) : _e292, 127u) << 24u);
    uint _e303 = value_1;
    value_1 = _e303 + static_cast<uint>(1);
    uint _e308 = _e303 & 255u;
    uint _e316 = (_e303 >> 8u) & 255u;
    uint _e324 = (_e303 >> 16u) & 255u;
    uint _e332 = (_e303 >> 24u) & 255u;
    uint _e337 = ((((_e308 >= 128u) ? (256u - _e308) : _e308) | (((_e316 >= 128u) ? (256u - _e316) : _e316) << 8u)) | (((_e324 >= 128u) ? (256u - _e324) : _e324) << 16u)) | (((_e332 >= 128u) ? (256u - _e332) : _e332) << 24u);
    uint _e339 = _e337 & 255u;
    uint _e347 = (_e337 >> 8u) & 255u;
    uint _e355 = (_e337 >> 16u) & 255u;
    uint _e363 = (_e337 >> 24u) & 255u;
    output[static_cast<uint>(base_1 + 4u)] = ((((_e339 >= 128u) ? (256u - _e339) : _e339) | (((_e347 >= 128u) ? (256u - _e347) : _e347) << 8u)) | (((_e355 >= 128u) ? (256u - _e355) : _e355) << 16u)) | (((_e363 >= 128u) ? (256u - _e363) : _e363) << 24u);
    if ((lane & 1u) == 0u) {
        uint _e377 = value_1;
        value_1 = _e377 + static_cast<uint>(1);
        uint _e382 = _e377 & 255u;
        uint _e392 = (_e377 >> 8u) & 255u;
        uint _e401 = (_e377 >> 16u) & 255u;
        uint _e410 = (_e377 >> 24u) & 255u;
        local = ((metal::min((_e382 >= 128u) ? (256u - _e382) : _e382, 127u) | (metal::min((_e392 >= 128u) ? (256u - _e392) : _e392, 127u) << 8u)) | (metal::min((_e401 >= 128u) ? (256u - _e401) : _e401, 127u) << 16u)) | (metal::min((_e410 >= 128u) ? (256u - _e410) : _e410, 127u) << 24u);
    } else {
        local = 0u;
    }
    uint _e420 = value_1;
    output[static_cast<uint>(base_1 + 5u)] = _e420;
    local_1 = false;
    if (false) {
        uint _e427 = value_1;
        value_1 = _e427 + static_cast<uint>(1);
        uint _e432 = _e427 & 65535u;
        uint _e440 = (_e427 >> 16u) & 65535u;
        local_1 = (((_e432 >= 32768u) ? (65536u - _e432) : _e432) | (((_e440 >= 32768u) ? (65536u - _e440) : _e440) << 16u)) != 0u;
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e450 = value_1;
        value_1 = _e450 + static_cast<uint>(1);
        uint _e455 = _e450 & 255u;
        uint _e463 = (_e450 >> 8u) & 255u;
        uint _e471 = (_e450 >> 16u) & 255u;
        uint _e479 = (_e450 >> 24u) & 255u;
        local_2 = (((((_e455 >= 128u) ? (256u - _e455) : _e455) | (((_e463 >= 128u) ? (256u - _e463) : _e463) << 8u)) | (((_e471 >= 128u) ? (256u - _e471) : _e471) << 16u)) | (((_e479 >= 128u) ? (256u - _e479) : _e479) << 24u)) != 0u;
    }
    uint _e487 = value_1;
    value_1 = _e487 + static_cast<uint>(1);
    uint _e491 = value_1;
    output[static_cast<uint>(base_1 + 6u)] = _e491;
    index = 1u;
    uint _e498 = index;
    index = _e498 + static_cast<uint>(1);
    uint _e503 = input[_e498];
    uint _e505 = _e503 & 65535u;
    uint _e515 = (_e503 >> 16u) & 65535u;
    output[static_cast<uint>(base_1 + 7u)] = metal::min((_e505 >= 32768u) ? (65536u - _e505) : _e505, 32767u) | (metal::min((_e515 >= 32768u) ? (65536u - _e515) : _e515, 32767u) << 16u);
    uint _e526 = index;
    output[static_cast<uint>(base_1 + 8u)] = _e526;
    uint _e533 = 2147516416u & 65535u;
    uint _e541 = (2147516416u >> 16u) & 65535u;
    output[static_cast<uint>(base_1 + 9u)] = ((_e533 >= 32768u) ? (65536u - _e533) : _e533) | (((_e541 >= 32768u) ? (65536u - _e541) : _e541) << 16u);
    uint _e553 = 2147516416u & 65535u;
    uint _e563 = (2147516416u >> 16u) & 65535u;
    output[static_cast<uint>(base_1 + 10u)] = metal::min((_e553 >= 32768u) ? (65536u - _e553) : _e553, 32767u) | (metal::min((_e563 >= 32768u) ? (65536u - _e563) : _e563, 32767u) << 16u);
    uint _e576 = 2155905152u & 255u;
    uint _e584 = (2155905152u >> 8u) & 255u;
    uint _e592 = (2155905152u >> 16u) & 255u;
    uint _e600 = (2155905152u >> 24u) & 255u;
    output[static_cast<uint>(base_1 + 11u)] = ((((_e576 >= 128u) ? (256u - _e576) : _e576) | (((_e584 >= 128u) ? (256u - _e584) : _e584) << 8u)) | (((_e592 >= 128u) ? (256u - _e592) : _e592) << 16u)) | (((_e600 >= 128u) ? (256u - _e600) : _e600) << 24u);
    uint _e612 = 2155905152u & 255u;
    uint _e622 = (2155905152u >> 8u) & 255u;
    uint _e631 = (2155905152u >> 16u) & 255u;
    uint _e640 = (2155905152u >> 24u) & 255u;
    output[static_cast<uint>(base_1 + 12u)] = ((metal::min((_e612 >= 128u) ? (256u - _e612) : _e612, 127u) | (metal::min((_e622 >= 128u) ? (256u - _e622) : _e622, 127u) << 8u)) | (metal::min((_e631 >= 128u) ? (256u - _e631) : _e631, 127u) << 16u)) | (metal::min((_e640 >= 128u) ? (256u - _e640) : _e640, 127u) << 24u);
    uint _e653 = 2147516416u & 65535u;
    uint _e661 = (2147516416u >> 16u) & 65535u;
    uint _e666 = ((_e653 >= 32768u) ? (65536u - _e653) : _e653) | (((_e661 >= 32768u) ? (65536u - _e661) : _e661) << 16u);
    uint _e668 = _e666 & 65535u;
    uint _e676 = (_e666 >> 16u) & 65535u;
    output[static_cast<uint>(base_1 + 13u)] = ((_e668 >= 32768u) ? (65536u - _e668) : _e668) | (((_e676 >= 32768u) ? (65536u - _e676) : _e676) << 16u);
    uint _e688 = 2155905152u & 255u;
    uint _e696 = (2155905152u >> 8u) & 255u;
    uint _e704 = (2155905152u >> 16u) & 255u;
    uint _e712 = (2155905152u >> 24u) & 255u;
    uint _e717 = ((((_e688 >= 128u) ? (256u - _e688) : _e688) | (((_e696 >= 128u) ? (256u - _e696) : _e696) << 8u)) | (((_e704 >= 128u) ? (256u - _e704) : _e704) << 16u)) | (((_e712 >= 128u) ? (256u - _e712) : _e712) << 24u);
    uint _e719 = _e717 & 255u;
    uint _e727 = (_e717 >> 8u) & 255u;
    uint _e735 = (_e717 >> 16u) & 255u;
    uint _e743 = (_e717 >> 24u) & 255u;
    output[static_cast<uint>(base_1 + 14u)] = ((((_e719 >= 128u) ? (256u - _e719) : _e719) | (((_e727 >= 128u) ? (256u - _e727) : _e727) << 8u)) | (((_e735 >= 128u) ? (256u - _e735) : _e735) << 16u)) | (((_e743 >= 128u) ? (256u - _e743) : _e743) << 24u);
    uint _e755 = 2147516416u & 65535u;
    uint _e765 = (2147516416u >> 16u) & 65535u;
    uint _e771 = metal::min((_e755 >= 32768u) ? (65536u - _e755) : _e755, 32767u) | (metal::min((_e765 >= 32768u) ? (65536u - _e765) : _e765, 32767u) << 16u);
    uint _e773 = _e771 & 65535u;
    uint _e783 = (_e771 >> 16u) & 65535u;
    output[static_cast<uint>(base_1 + 15u)] = metal::min((_e773 >= 32768u) ? (65536u - _e773) : _e773, 32767u) | (metal::min((_e783 >= 32768u) ? (65536u - _e783) : _e783, 32767u) << 16u);
    uint _e796 = 2155905152u & 255u;
    uint _e806 = (2155905152u >> 8u) & 255u;
    uint _e815 = (2155905152u >> 16u) & 255u;
    uint _e824 = (2155905152u >> 24u) & 255u;
    uint _e830 = ((metal::min((_e796 >= 128u) ? (256u - _e796) : _e796, 127u) | (metal::min((_e806 >= 128u) ? (256u - _e806) : _e806, 127u) << 8u)) | (metal::min((_e815 >= 128u) ? (256u - _e815) : _e815, 127u) << 16u)) | (metal::min((_e824 >= 128u) ? (256u - _e824) : _e824, 127u) << 24u);
    uint _e832 = _e830 & 255u;
    uint _e842 = (_e830 >> 8u) & 255u;
    uint _e851 = (_e830 >> 16u) & 255u;
    uint _e860 = (_e830 >> 24u) & 255u;
    output[static_cast<uint>(base_1 + 16u)] = ((metal::min((_e832 >= 128u) ? (256u - _e832) : _e832, 127u) | (metal::min((_e842 >= 128u) ? (256u - _e842) : _e842, 127u) << 8u)) | (metal::min((_e851 >= 128u) ? (256u - _e851) : _e851, 127u) << 16u)) | (metal::min((_e860 >= 128u) ? (256u - _e860) : _e860, 127u) << 24u);
}
