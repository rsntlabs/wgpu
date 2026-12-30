// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

struct Record_cuda_record_0_ {
    int first;
    uint second;
    float third;
};
typedef int type_3[1];
typedef uint type_4[1];
struct type_6 {
    int inner[3];
};
struct type_7 {
    type_6 inner[2];
};

struct sizeof_commaInput {
};
kernel void sizeof_comma(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_3 const& input [[buffer(0)]]
, device type_4& output [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    int counter = {};
    type_7 matrix_ = {};
    uint local = {};
    uint local_1 = {};
    Record_cuda_record_0_ record = {};
    uint Scalar = {};
    uint Boolean = {};
    uint Array = {};
    uint Row = {};
    uint Element = {};
    uint Member = {};
    uint Pointer = {};
    uint Null = {};
    uint Middle = {};
    uint Outer = {};
    uint Nested = {};
    uint NoRead = {};
    uint InvalidMath = {};
    uint NullArm = {};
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
    record = Record_cuda_record_0_ {};
    Scalar = 4u;
    Boolean = 1u;
    Array = 24u;
    Row = 12u;
    Element = 4u;
    Member = 4u;
    Pointer = 8u;
    Null = 8u;
    Middle = 1u;
    Outer = 1u;
    Nested = 1u;
    NoRead = 4u;
    InvalidMath = 1u;
    NullArm = 8u;
    uint _e59 = Scalar;
    output[base] = _e59;
    uint _e62 = Boolean;
    output[static_cast<uint>(base + 1u)] = _e62;
    uint _e67 = Array;
    output[static_cast<uint>(base + 2u)] = _e67;
    uint _e72 = Row;
    output[static_cast<uint>(base + 3u)] = _e72;
    uint _e77 = Element;
    output[static_cast<uint>(base + 4u)] = _e77;
    uint _e82 = Member;
    output[static_cast<uint>(base + 5u)] = _e82;
    uint _e87 = Pointer;
    output[static_cast<uint>(base + 6u)] = _e87;
    uint _e92 = Null;
    output[static_cast<uint>(base + 7u)] = _e92;
    uint _e97 = Middle;
    output[static_cast<uint>(base + 8u)] = _e97;
    uint _e102 = Outer;
    output[static_cast<uint>(base + 9u)] = _e102;
    uint _e107 = Nested;
    output[static_cast<uint>(base + 10u)] = _e107;
    uint _e112 = NoRead;
    output[static_cast<uint>(base + 11u)] = _e112;
    uint _e117 = InvalidMath;
    output[static_cast<uint>(base + 12u)] = _e117;
    uint _e122 = NullArm;
    output[static_cast<uint>(base + 13u)] = _e122;
    int _e127 = counter;
    output[static_cast<uint>(base + 14u)] = static_cast<uint>(_e127);
    int _e134 = input[lane];
    output[static_cast<uint>(base + 15u)] = static_cast<uint>(_e134);
}
