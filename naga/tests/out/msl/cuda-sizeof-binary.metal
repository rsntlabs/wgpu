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
struct type_6 {
    int inner[3];
};
struct type_7 {
    type_6 inner[2];
};

struct sizeof_binaryInput {
};
kernel void sizeof_binary(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1 const& input [[buffer(0)]]
, device type_3& output [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    uint other = {};
    float real = {};
    int counter = {};
    type_7 grid = {};
    uint local = {};
    uint local_1 = {};
    uint Add = {};
    uint Subtract = {};
    uint Multiply = {};
    uint Divide = {};
    uint Modulo = {};
    uint Left = {};
    uint Right = {};
    uint And = {};
    uint Or = {};
    uint Xor = {};
    uint Less = {};
    uint Equal = {};
    uint LogicalAnd = {};
    uint LogicalOr = {};
    uint Nested = {};
    uint Row = {};
    uint Element = {};
    uint Reference = {};
    uint BinaryIndex = {};
    uint InvalidShift = {};
    uint ReferenceDivide = {};
    uint GroupedComparison = {};
    uint lane = threadIdx.x;
    uint base = 4u + (lane * 24u);
    int seed = input[lane];
    other = 33u;
    real = 2.0;
    counter = 7;
    local = 0u;
    uint2 loop_bound = uint2(4294967295u);
    bool loop_init = true;
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        if (!loop_init) {
            uint _e32 = local;
            local = _e32 + 1u;
        }
        loop_init = false;
        uint _e17 = local;
        if (_e17 >= 2u) {
            break;
        }
        local_1 = 0u;
        uint2 loop_bound_1 = uint2(4294967295u);
        bool loop_init_1 = true;
        while(true) {
            if (metal::all(loop_bound_1 == uint2(0u))) { break; }
            loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
            if (!loop_init_1) {
                uint _e29 = local_1;
                local_1 = _e29 + 1u;
            }
            loop_init_1 = false;
            uint _e24 = local_1;
            if (_e24 >= 3u) {
                break;
            }
            grid.inner[_e17].inner[_e24] = int {};
        }
    }
    Add = 4u;
    Subtract = 4u;
    Multiply = 4u;
    Divide = 4u;
    Modulo = 4u;
    Left = 4u;
    Right = 4u;
    And = 4u;
    Or = 4u;
    Xor = 4u;
    Less = 1u;
    Equal = 1u;
    LogicalAnd = 1u;
    LogicalOr = 1u;
    Nested = 4u;
    Row = 12u;
    Element = 4u;
    Reference = 4u;
    BinaryIndex = 12u;
    InvalidShift = 4u;
    ReferenceDivide = 4u;
    GroupedComparison = 1u;
    uint _e79 = Add;
    output[base] = _e79;
    uint _e82 = Subtract;
    output[static_cast<uint>(base + 1u)] = _e82;
    uint _e87 = Multiply;
    output[static_cast<uint>(base + 2u)] = _e87;
    uint _e92 = Divide;
    output[static_cast<uint>(base + 3u)] = _e92;
    uint _e97 = Modulo;
    output[static_cast<uint>(base + 4u)] = _e97;
    uint _e102 = Left;
    output[static_cast<uint>(base + 5u)] = _e102;
    uint _e107 = Right;
    output[static_cast<uint>(base + 6u)] = _e107;
    uint _e112 = And;
    output[static_cast<uint>(base + 7u)] = _e112;
    uint _e117 = Or;
    output[static_cast<uint>(base + 8u)] = _e117;
    uint _e122 = Xor;
    output[static_cast<uint>(base + 9u)] = _e122;
    uint _e127 = Less;
    output[static_cast<uint>(base + 10u)] = _e127;
    uint _e132 = Equal;
    output[static_cast<uint>(base + 11u)] = _e132;
    uint _e137 = LogicalAnd;
    output[static_cast<uint>(base + 12u)] = _e137;
    uint _e142 = LogicalOr;
    output[static_cast<uint>(base + 13u)] = _e142;
    uint _e147 = Nested;
    output[static_cast<uint>(base + 14u)] = _e147;
    uint _e152 = Row;
    output[static_cast<uint>(base + 15u)] = _e152;
    uint _e157 = Element;
    output[static_cast<uint>(base + 16u)] = _e157;
    uint _e162 = Reference;
    output[static_cast<uint>(base + 17u)] = _e162;
    uint _e167 = BinaryIndex;
    output[static_cast<uint>(base + 18u)] = _e167;
    uint _e172 = InvalidShift;
    output[static_cast<uint>(base + 19u)] = _e172;
    int _e177 = counter;
    output[static_cast<uint>(base + 20u)] = static_cast<uint>(_e177);
    output[static_cast<uint>(base + 21u)] = static_cast<uint>(seed);
    uint _e188 = ReferenceDivide;
    output[static_cast<uint>(base + 22u)] = _e188;
    uint _e193 = GroupedComparison;
    output[static_cast<uint>(base + 23u)] = _e193;
}
