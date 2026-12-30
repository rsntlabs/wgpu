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

struct sizeof_bool_castsInput {
};
kernel void sizeof_bool_casts(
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
    type_7 row = {};
    uint Pointer = {};
    uint RowPointer = {};
    uint Array = {};
    uint Matrix = {};
    uint Literal = {};
    uint Named = {};
    uint Comma = {};
    uint Nested = {};
    uint Conditional = {};
    uint RowSize = {};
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
    input = type_7 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    output = type_7 {};
    output.inner[0] = 3u;
    output.inner[1] = 0u;
    uint lane = threadIdx.x;
    uint base = 4u + (lane * 12u);
    type_7 _e19 = input;
    local_2 = _e19;
    uint _e22 = local_2.inner[1];
    local_2.inner[1] = _e22 + lane;
    uint _e26 = local_2.inner[0];
    local_3 = static_cast<uint>(_e26);
    counter = 7;
    values = type_5 {};
    local = 0u;
    uint2 loop_bound = uint2(4294967295u);
    bool loop_init = true;
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        if (!loop_init) {
            uint _e51 = local;
            local = _e51 + 1u;
        }
        loop_init = false;
        uint _e36 = local;
        if (_e36 >= 2u) {
            break;
        }
        local_1 = 0u;
        uint2 loop_bound_1 = uint2(4294967295u);
        bool loop_init_1 = true;
        while(true) {
            if (metal::all(loop_bound_1 == uint2(0u))) { break; }
            loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
            if (!loop_init_1) {
                uint _e48 = local_1;
                local_1 = _e48 + 1u;
            }
            loop_init_1 = false;
            uint _e43 = local_1;
            if (_e43 >= 3u) {
                break;
            }
            matrix_.inner[_e36].inner[_e43] = int {};
        }
    }
    row = type_7 {};
    row.inner[0] = 1u;
    Pointer = 1u;
    RowPointer = 1u;
    Array = 1u;
    Matrix = 1u;
    Literal = 1u;
    Named = 1u;
    Comma = 1u;
    Nested = 1u;
    Conditional = 1u;
    RowSize = 12u;
    uint _e78 = Pointer;
    type_7 _e80 = output;
    local_4 = _e80;
    uint _e83 = local_4.inner[1];
    local_4.inner[1] = _e83 + base;
    uint _e87 = local_4.inner[0];
    local_5 = static_cast<uint>(_e87);
    uint _e91 = local_4.inner[1];
    output_1[static_cast<uint>(_e91)] = _e78;
    uint _e95 = RowPointer;
    type_7 _e96 = output;
    local_6 = _e96;
    uint _e102 = local_6.inner[1];
    local_6.inner[1] = _e102 + static_cast<uint>(base + 1u);
    uint _e106 = local_6.inner[0];
    local_7 = static_cast<uint>(_e106);
    uint _e110 = local_6.inner[1];
    output_1[static_cast<uint>(_e110)] = _e95;
    uint _e113 = Array;
    type_7 _e114 = output;
    local_8 = _e114;
    uint _e120 = local_8.inner[1];
    local_8.inner[1] = _e120 + static_cast<uint>(base + 2u);
    uint _e124 = local_8.inner[0];
    local_9 = static_cast<uint>(_e124);
    uint _e128 = local_8.inner[1];
    output_1[static_cast<uint>(_e128)] = _e113;
    uint _e131 = Matrix;
    type_7 _e132 = output;
    local_10 = _e132;
    uint _e138 = local_10.inner[1];
    local_10.inner[1] = _e138 + static_cast<uint>(base + 3u);
    uint _e142 = local_10.inner[0];
    local_11 = static_cast<uint>(_e142);
    uint _e146 = local_10.inner[1];
    output_1[static_cast<uint>(_e146)] = _e131;
    uint _e149 = Literal;
    type_7 _e150 = output;
    local_12 = _e150;
    uint _e156 = local_12.inner[1];
    local_12.inner[1] = _e156 + static_cast<uint>(base + 4u);
    uint _e160 = local_12.inner[0];
    local_13 = static_cast<uint>(_e160);
    uint _e164 = local_12.inner[1];
    output_1[static_cast<uint>(_e164)] = _e149;
    uint _e167 = Named;
    type_7 _e168 = output;
    local_14 = _e168;
    uint _e174 = local_14.inner[1];
    local_14.inner[1] = _e174 + static_cast<uint>(base + 5u);
    uint _e178 = local_14.inner[0];
    local_15 = static_cast<uint>(_e178);
    uint _e182 = local_14.inner[1];
    output_1[static_cast<uint>(_e182)] = _e167;
    uint _e185 = Comma;
    type_7 _e186 = output;
    local_16 = _e186;
    uint _e192 = local_16.inner[1];
    local_16.inner[1] = _e192 + static_cast<uint>(base + 6u);
    uint _e196 = local_16.inner[0];
    local_17 = static_cast<uint>(_e196);
    uint _e200 = local_16.inner[1];
    output_1[static_cast<uint>(_e200)] = _e185;
    uint _e203 = Nested;
    type_7 _e204 = output;
    local_18 = _e204;
    uint _e210 = local_18.inner[1];
    local_18.inner[1] = _e210 + static_cast<uint>(base + 7u);
    uint _e214 = local_18.inner[0];
    local_19 = static_cast<uint>(_e214);
    uint _e218 = local_18.inner[1];
    output_1[static_cast<uint>(_e218)] = _e203;
    uint _e221 = Conditional;
    type_7 _e222 = output;
    local_20 = _e222;
    uint _e228 = local_20.inner[1];
    local_20.inner[1] = _e228 + static_cast<uint>(base + 8u);
    uint _e232 = local_20.inner[0];
    local_21 = static_cast<uint>(_e232);
    uint _e236 = local_20.inner[1];
    output_1[static_cast<uint>(_e236)] = _e221;
    uint _e239 = RowSize;
    type_7 _e240 = output;
    local_22 = _e240;
    uint _e246 = local_22.inner[1];
    local_22.inner[1] = _e246 + static_cast<uint>(base + 9u);
    uint _e250 = local_22.inner[0];
    local_23 = static_cast<uint>(_e250);
    uint _e254 = local_22.inner[1];
    output_1[static_cast<uint>(_e254)] = _e239;
    int _e257 = counter;
    type_7 _e259 = output;
    local_24 = _e259;
    uint _e265 = local_24.inner[1];
    local_24.inner[1] = _e265 + static_cast<uint>(base + 10u);
    uint _e269 = local_24.inner[0];
    local_25 = static_cast<uint>(_e269);
    uint _e273 = local_24.inner[1];
    output_1[static_cast<uint>(_e273)] = static_cast<uint>(_e257);
    type_7 _e276 = input;
    local_26 = _e276;
    uint _e279 = local_26.inner[1];
    local_26.inner[1] = _e279 + lane;
    uint _e283 = local_26.inner[0];
    local_27 = static_cast<uint>(_e283);
    uint _e287 = local_26.inner[1];
    int _e290 = input_1[static_cast<uint>(_e287)];
    type_7 _e292 = output;
    local_28 = _e292;
    uint _e298 = local_28.inner[1];
    local_28.inner[1] = _e298 + static_cast<uint>(base + 11u);
    uint _e302 = local_28.inner[0];
    local_29 = static_cast<uint>(_e302);
    uint _e306 = local_28.inner[1];
    output_1[static_cast<uint>(_e306)] = static_cast<uint>(_e290);
}
