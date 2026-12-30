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

struct sizeof_conditionalsInput {
};
kernel void sizeof_conditionals(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1 const& input [[buffer(0)]]
, device type_3& output [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    int cursor = {};
    type_6 grid = {};
    uint local = {};
    uint local_1 = {};
    uint SameType = {};
    uint Boolean = {};
    uint Promoted = {};
    uint BoolInt = {};
    uint Real = {};
    uint NestedMiddle = {};
    uint NestedFinal = {};
    uint Grouped = {};
    uint Logical = {};
    uint Row = {};
    uint Element = {};
    uint InvalidDivide = {};
    uint InvalidShift = {};
    uint Reference = {};
    uint Storage = {};
    uint UnaryBinding = {};
    uint AddBinding = {};
    uint lane = threadIdx.x;
    uint base = 4u + (lane * 20u);
    int seed = input[lane];
    bool flag = seed != 0;
    cursor = 7;
    local = 0u;
    uint2 loop_bound = uint2(4294967295u);
    bool loop_init = true;
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        if (!loop_init) {
            uint _e30 = local;
            local = _e30 + 1u;
        }
        loop_init = false;
        uint _e15 = local;
        if (_e15 >= 2u) {
            break;
        }
        local_1 = 0u;
        uint2 loop_bound_1 = uint2(4294967295u);
        bool loop_init_1 = true;
        while(true) {
            if (metal::all(loop_bound_1 == uint2(0u))) { break; }
            loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
            if (!loop_init_1) {
                uint _e27 = local_1;
                local_1 = _e27 + 1u;
            }
            loop_init_1 = false;
            uint _e22 = local_1;
            if (_e22 >= 3u) {
                break;
            }
            grid.inner[_e15].inner[_e22] = int {};
        }
    }
    SameType = 4u;
    Boolean = 1u;
    Promoted = 4u;
    BoolInt = 4u;
    Real = 4u;
    NestedMiddle = 4u;
    NestedFinal = 4u;
    Grouped = 4u;
    Logical = 4u;
    Row = 12u;
    Element = 4u;
    InvalidDivide = 4u;
    InvalidShift = 4u;
    Reference = 4u;
    Storage = 4u;
    UnaryBinding = 7u;
    AddBinding = 5u;
    uint _e67 = SameType;
    output[base] = _e67;
    uint _e70 = Boolean;
    output[static_cast<uint>(base + 1u)] = _e70;
    uint _e75 = Promoted;
    output[static_cast<uint>(base + 2u)] = _e75;
    uint _e80 = BoolInt;
    output[static_cast<uint>(base + 3u)] = _e80;
    uint _e85 = Real;
    output[static_cast<uint>(base + 4u)] = _e85;
    uint _e90 = NestedMiddle;
    output[static_cast<uint>(base + 5u)] = _e90;
    uint _e95 = NestedFinal;
    output[static_cast<uint>(base + 6u)] = _e95;
    uint _e100 = Grouped;
    output[static_cast<uint>(base + 7u)] = _e100;
    uint _e105 = Logical;
    output[static_cast<uint>(base + 8u)] = _e105;
    uint _e110 = Row;
    output[static_cast<uint>(base + 9u)] = _e110;
    uint _e115 = Element;
    output[static_cast<uint>(base + 10u)] = _e115;
    uint _e120 = InvalidDivide;
    output[static_cast<uint>(base + 11u)] = _e120;
    uint _e125 = InvalidShift;
    output[static_cast<uint>(base + 12u)] = _e125;
    uint _e130 = Reference;
    output[static_cast<uint>(base + 13u)] = _e130;
    uint _e135 = Storage;
    output[static_cast<uint>(base + 14u)] = _e135;
    uint _e140 = UnaryBinding;
    output[static_cast<uint>(base + 15u)] = _e140;
    uint _e145 = AddBinding;
    output[static_cast<uint>(base + 16u)] = _e145;
    int _e150 = cursor;
    output[static_cast<uint>(base + 17u)] = static_cast<uint>(_e150);
    output[static_cast<uint>(base + 18u)] = static_cast<uint>(seed);
    output[static_cast<uint>(base + 19u)] = static_cast<uint>(flag);
}
