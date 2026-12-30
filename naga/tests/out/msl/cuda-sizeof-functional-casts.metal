// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef int type_1[1];
typedef uint type_3[1];
struct type_5 {
    int inner[3];
};
struct type_6 {
    type_5 inner[2];
};

struct sizeof_functional_castsInput {
};
kernel void sizeof_functional_casts(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1 const& input [[buffer(0)]]
, device type_3& output [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    int counter = {};
    type_6 matrix_ = {};
    uint local = {};
    uint local_1 = {};
    uint Integer = {};
    uint Short = {};
    uint WideAlias = {};
    uint Real = {};
    uint Pointer = {};
    uint Array = {};
    uint Null = {};
    uint Group = {};
    uint Nested = {};
    uint Middle = {};
    uint Row = {};
    uint Range = {};
    uint Binding = {};
    uint Shift = {};
    uint lane = threadIdx.x;
    uint base = 4u + (lane * 16u);
    counter = 7;
    local = 0u;
    uint2 loop_bound = uint2(4294967295u);
    bool loop_init = true;
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        if (!loop_init) {
            uint _e26 = local;
            local = _e26 + 1u;
        }
        loop_init = false;
        uint _e11 = local;
        if (_e11 >= 2u) {
            break;
        }
        local_1 = 0u;
        uint2 loop_bound_1 = uint2(4294967295u);
        bool loop_init_1 = true;
        while(true) {
            if (metal::all(loop_bound_1 == uint2(0u))) { break; }
            loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
            if (!loop_init_1) {
                uint _e23 = local_1;
                local_1 = _e23 + 1u;
            }
            loop_init_1 = false;
            uint _e18 = local_1;
            if (_e18 >= 3u) {
                break;
            }
            matrix_.inner[_e11].inner[_e18] = int {};
        }
    }
    Integer = 4u;
    Short = 2u;
    WideAlias = 8u;
    Real = 4u;
    Pointer = 1u;
    Array = 1u;
    Null = 1u;
    Group = 4u;
    Nested = 2u;
    Middle = 1u;
    Row = 12u;
    Range = 4u;
    Binding = 3u;
    Shift = 4u;
    uint _e57 = Integer;
    output[base] = _e57;
    uint _e60 = Short;
    output[static_cast<uint>(base + 1u)] = _e60;
    uint _e65 = WideAlias;
    output[static_cast<uint>(base + 2u)] = _e65;
    uint _e70 = Real;
    output[static_cast<uint>(base + 3u)] = _e70;
    uint _e75 = Pointer;
    output[static_cast<uint>(base + 4u)] = _e75;
    uint _e80 = Array;
    output[static_cast<uint>(base + 5u)] = _e80;
    uint _e85 = Null;
    output[static_cast<uint>(base + 6u)] = _e85;
    uint _e90 = Group;
    output[static_cast<uint>(base + 7u)] = _e90;
    uint _e95 = Nested;
    output[static_cast<uint>(base + 8u)] = _e95;
    uint _e100 = Middle;
    output[static_cast<uint>(base + 9u)] = _e100;
    uint _e105 = Row;
    output[static_cast<uint>(base + 10u)] = _e105;
    uint _e110 = Range;
    output[static_cast<uint>(base + 11u)] = _e110;
    uint _e115 = Binding;
    output[static_cast<uint>(base + 12u)] = _e115;
    uint _e120 = Shift;
    output[static_cast<uint>(base + 13u)] = _e120;
    int _e125 = counter;
    output[static_cast<uint>(base + 14u)] = static_cast<uint>(_e125);
    int _e132 = input[lane];
    output[static_cast<uint>(base + 15u)] = static_cast<uint>(_e132);
}
