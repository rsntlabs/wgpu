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
struct type_7 {
    uint inner[2];
};

struct sizeof_pointer_conditionsInput {
};
kernel void sizeof_pointer_conditions(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1 const& input_1 [[buffer(0)]]
, device type_3& output_1 [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    type_7 input = {};
    type_7 output = {};
    int counter = {};
    type_5 values = {};
    type_6 matrix_ = {};
    uint local = {};
    uint local_1 = {};
    uint Pointer = {};
    uint StoragePointer = {};
    uint DereferencedCondition = {};
    uint NullLiteral = {};
    uint NullObject = {};
    uint Array = {};
    uint Matrix = {};
    uint Member = {};
    uint Nested = {};
    uint Row = {};
    uint Element = {};
    uint NoRead = {};
    uint Negated = {};
    uint ArrayGroup = {};
    type_7 local_2 = {};
    uint local_3 = {};
    type_7 local_4 = {};
    uint local_5 = {};
    type_7 local_6 = {};
    uint local_7 = {};
    type_7 local_8 = {};
    uint local_9 = {};
    type_7 local_10 = {};
    uint local_11 = {};
    type_7 local_12 = {};
    uint local_13 = {};
    type_7 local_14 = {};
    uint local_15 = {};
    type_7 local_16 = {};
    uint local_17 = {};
    type_7 local_18 = {};
    uint local_19 = {};
    type_7 local_20 = {};
    uint local_21 = {};
    type_7 local_22 = {};
    uint local_23 = {};
    type_7 local_24 = {};
    uint local_25 = {};
    type_7 local_26 = {};
    uint local_27 = {};
    type_7 local_28 = {};
    uint local_29 = {};
    type_7 local_30 = {};
    uint local_31 = {};
    type_7 local_32 = {};
    uint local_33 = {};
    type_7 local_34 = {};
    uint local_35 = {};
    input = type_7 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    output = type_7 {};
    output.inner[0] = 3u;
    output.inner[1] = 0u;
    uint lane = threadIdx.x;
    uint base = 4u + (lane * 16u);
    type_7 _e19 = input;
    local_2 = _e19;
    uint _e22 = local_2.inner[1];
    local_2.inner[1] = _e22 + lane;
    uint _e26 = local_2.inner[0];
    local_3 = static_cast<uint>(_e26);
    uint _e30 = local_2.inner[1];
    int seed = input_1[static_cast<uint>(_e30)];
    counter = 7;
    values = type_5 {};
    local = 0u;
    uint2 loop_bound = uint2(4294967295u);
    bool loop_init = true;
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        if (!loop_init) {
            uint _e56 = local;
            local = _e56 + 1u;
        }
        loop_init = false;
        uint _e41 = local;
        if (_e41 >= 2u) {
            break;
        }
        local_1 = 0u;
        uint2 loop_bound_1 = uint2(4294967295u);
        bool loop_init_1 = true;
        while(true) {
            if (metal::all(loop_bound_1 == uint2(0u))) { break; }
            loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
            if (!loop_init_1) {
                uint _e53 = local_1;
                local_1 = _e53 + 1u;
            }
            loop_init_1 = false;
            uint _e48 = local_1;
            if (_e48 >= 3u) {
                break;
            }
            matrix_.inner[_e41].inner[_e48] = int {};
        }
    }
    Pointer = 4u;
    StoragePointer = 4u;
    DereferencedCondition = 4u;
    NullLiteral = 1u;
    NullObject = 4u;
    Array = 4u;
    Matrix = 1u;
    Member = 4u;
    Nested = 4u;
    Row = 12u;
    Element = 4u;
    NoRead = 4u;
    Negated = 1u;
    ArrayGroup = 4u;
    uint _e87 = Pointer;
    type_7 _e89 = output;
    local_4 = _e89;
    uint _e92 = local_4.inner[1];
    local_4.inner[1] = _e92 + base;
    uint _e96 = local_4.inner[0];
    local_5 = static_cast<uint>(_e96);
    uint _e100 = local_4.inner[1];
    output_1[static_cast<uint>(_e100)] = _e87;
    uint _e104 = StoragePointer;
    type_7 _e105 = output;
    local_6 = _e105;
    uint _e111 = local_6.inner[1];
    local_6.inner[1] = _e111 + static_cast<uint>(base + 1u);
    uint _e115 = local_6.inner[0];
    local_7 = static_cast<uint>(_e115);
    uint _e119 = local_6.inner[1];
    output_1[static_cast<uint>(_e119)] = _e104;
    uint _e122 = DereferencedCondition;
    type_7 _e123 = output;
    local_8 = _e123;
    uint _e129 = local_8.inner[1];
    local_8.inner[1] = _e129 + static_cast<uint>(base + 2u);
    uint _e133 = local_8.inner[0];
    local_9 = static_cast<uint>(_e133);
    uint _e137 = local_8.inner[1];
    output_1[static_cast<uint>(_e137)] = _e122;
    uint _e140 = NullLiteral;
    type_7 _e141 = output;
    local_10 = _e141;
    uint _e147 = local_10.inner[1];
    local_10.inner[1] = _e147 + static_cast<uint>(base + 3u);
    uint _e151 = local_10.inner[0];
    local_11 = static_cast<uint>(_e151);
    uint _e155 = local_10.inner[1];
    output_1[static_cast<uint>(_e155)] = _e140;
    uint _e158 = NullObject;
    type_7 _e159 = output;
    local_12 = _e159;
    uint _e165 = local_12.inner[1];
    local_12.inner[1] = _e165 + static_cast<uint>(base + 4u);
    uint _e169 = local_12.inner[0];
    local_13 = static_cast<uint>(_e169);
    uint _e173 = local_12.inner[1];
    output_1[static_cast<uint>(_e173)] = _e158;
    uint _e176 = Array;
    type_7 _e177 = output;
    local_14 = _e177;
    uint _e183 = local_14.inner[1];
    local_14.inner[1] = _e183 + static_cast<uint>(base + 5u);
    uint _e187 = local_14.inner[0];
    local_15 = static_cast<uint>(_e187);
    uint _e191 = local_14.inner[1];
    output_1[static_cast<uint>(_e191)] = _e176;
    uint _e194 = Matrix;
    type_7 _e195 = output;
    local_16 = _e195;
    uint _e201 = local_16.inner[1];
    local_16.inner[1] = _e201 + static_cast<uint>(base + 6u);
    uint _e205 = local_16.inner[0];
    local_17 = static_cast<uint>(_e205);
    uint _e209 = local_16.inner[1];
    output_1[static_cast<uint>(_e209)] = _e194;
    uint _e212 = Member;
    type_7 _e213 = output;
    local_18 = _e213;
    uint _e219 = local_18.inner[1];
    local_18.inner[1] = _e219 + static_cast<uint>(base + 7u);
    uint _e223 = local_18.inner[0];
    local_19 = static_cast<uint>(_e223);
    uint _e227 = local_18.inner[1];
    output_1[static_cast<uint>(_e227)] = _e212;
    uint _e230 = Nested;
    type_7 _e231 = output;
    local_20 = _e231;
    uint _e237 = local_20.inner[1];
    local_20.inner[1] = _e237 + static_cast<uint>(base + 8u);
    uint _e241 = local_20.inner[0];
    local_21 = static_cast<uint>(_e241);
    uint _e245 = local_20.inner[1];
    output_1[static_cast<uint>(_e245)] = _e230;
    uint _e248 = Row;
    type_7 _e249 = output;
    local_22 = _e249;
    uint _e255 = local_22.inner[1];
    local_22.inner[1] = _e255 + static_cast<uint>(base + 9u);
    uint _e259 = local_22.inner[0];
    local_23 = static_cast<uint>(_e259);
    uint _e263 = local_22.inner[1];
    output_1[static_cast<uint>(_e263)] = _e248;
    uint _e266 = Element;
    type_7 _e267 = output;
    local_24 = _e267;
    uint _e273 = local_24.inner[1];
    local_24.inner[1] = _e273 + static_cast<uint>(base + 10u);
    uint _e277 = local_24.inner[0];
    local_25 = static_cast<uint>(_e277);
    uint _e281 = local_24.inner[1];
    output_1[static_cast<uint>(_e281)] = _e266;
    uint _e284 = NoRead;
    type_7 _e285 = output;
    local_26 = _e285;
    uint _e291 = local_26.inner[1];
    local_26.inner[1] = _e291 + static_cast<uint>(base + 11u);
    uint _e295 = local_26.inner[0];
    local_27 = static_cast<uint>(_e295);
    uint _e299 = local_26.inner[1];
    output_1[static_cast<uint>(_e299)] = _e284;
    uint _e302 = Negated;
    type_7 _e303 = output;
    local_28 = _e303;
    uint _e309 = local_28.inner[1];
    local_28.inner[1] = _e309 + static_cast<uint>(base + 12u);
    uint _e313 = local_28.inner[0];
    local_29 = static_cast<uint>(_e313);
    uint _e317 = local_28.inner[1];
    output_1[static_cast<uint>(_e317)] = _e302;
    uint _e320 = ArrayGroup;
    type_7 _e321 = output;
    local_30 = _e321;
    uint _e327 = local_30.inner[1];
    local_30.inner[1] = _e327 + static_cast<uint>(base + 13u);
    uint _e331 = local_30.inner[0];
    local_31 = static_cast<uint>(_e331);
    uint _e335 = local_30.inner[1];
    output_1[static_cast<uint>(_e335)] = _e320;
    int _e338 = counter;
    type_7 _e340 = output;
    local_32 = _e340;
    uint _e346 = local_32.inner[1];
    local_32.inner[1] = _e346 + static_cast<uint>(base + 14u);
    uint _e350 = local_32.inner[0];
    local_33 = static_cast<uint>(_e350);
    uint _e354 = local_32.inner[1];
    output_1[static_cast<uint>(_e354)] = static_cast<uint>(_e338);
    type_7 _e358 = output;
    local_34 = _e358;
    uint _e364 = local_34.inner[1];
    local_34.inner[1] = _e364 + static_cast<uint>(base + 15u);
    uint _e368 = local_34.inner[0];
    local_35 = static_cast<uint>(_e368);
    uint _e372 = local_34.inner[1];
    output_1[static_cast<uint>(_e372)] = static_cast<uint>(seed);
}
