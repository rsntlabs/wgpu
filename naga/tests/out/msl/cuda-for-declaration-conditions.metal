// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef int type_2[1];
typedef uint type_3[1];
struct type_5 {
    uint inner[2];
};

struct for_conditionsInput {
};
kernel void for_conditions(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_2 const& input_4 [[buffer(0)]]
, device type_3& output_1 [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    type_5 input = {};
    type_5 output = {};
    int cursor = {};
    int total = {};
    uint iterations = {};
    uint observed = {};
    int value = {};
    int inferred_cursor = {};
    int inferred_total = {};
    int value_1 = {};
    int break_cursor = {};
    int first = {};
    uint continued = {};
    int value_2 = {};
    type_5 input_1 = {};
    uint offset = {};
    uint local = {};
    int local_1 = {};
    type_5 input_2 = {};
    uint offset_1 = {};
    uint local_2 = {};
    int local_3 = {};
    type_5 input_3 = {};
    uint offset_2 = {};
    uint local_4 = {};
    int local_5 = {};
    type_5 local_6 = {};
    uint local_7 = {};
    type_5 local_8 = {};
    uint local_9 = {};
    type_5 local_10 = {};
    uint local_11 = {};
    type_5 local_12 = {};
    uint local_13 = {};
    type_5 local_14 = {};
    uint local_15 = {};
    type_5 local_16 = {};
    uint local_17 = {};
    type_5 local_18 = {};
    uint local_19 = {};
    type_5 local_20 = {};
    uint local_21 = {};
    type_5 local_22 = {};
    uint local_23 = {};
    type_5 local_24 = {};
    uint local_25 = {};
    type_5 local_26 = {};
    uint local_27 = {};
    input = type_5 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    output = type_5 {};
    output.inner[0] = 3u;
    output.inner[1] = 0u;
    uint lane = threadIdx.x + (blockIdx.x * 4u);
    if (lane >= 4u) {
        return;
    }
    uint offset_3 = lane * 4u;
    uint base = 4u + (lane * 8u);
    cursor = 0;
    total = 0;
    iterations = 0u;
    observed = 0u;
    {
        uint2 loop_bound = uint2(4294967295u);
        bool loop_init = true;
        while(true) {
            if (metal::all(loop_bound == uint2(0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                int _e88 = value;
                uint _e90 = observed;
                observed = _e90 + static_cast<uint>(_e88);
                uint _e92 = iterations;
                iterations = _e92 + static_cast<uint>(1);
            }
            loop_init = false;
            type_5 _e36 = input;
            offset = uint {};
            local = uint {};
            local_1 = int {};
            input_1 = _e36;
            offset = offset_3;
            type_5 _e46 = input_1;
            int _e47 = cursor;
            cursor = as_type<int>(as_type<uint>(_e47) + as_type<uint>(1));
            uint _e51 = offset;
            local = static_cast<uint>(_e51 + static_cast<uint>(_e47));
            local_6 = _e46;
            uint _e56 = local;
            uint _e58 = local_6.inner[1];
            local_6.inner[1] = _e58 + _e56;
            uint _e62 = local_6.inner[0];
            local_7 = static_cast<uint>(_e62);
            uint _e66 = local_6.inner[1];
            int _e70 = input_4[static_cast<uint>(_e66)];
            local_1 = _e70;
            int _e72 = local_1;
            value = _e72;
            int _e74 = value;
            if (_e74 != 0) {
            } else {
                break;
            }
            int _e77 = value;
            int _e78 = total;
            total = as_type<int>(as_type<uint>(_e78) + as_type<uint>(_e77));
            uint _e80 = iterations;
            value = as_type<int>(as_type<uint>(10) + as_type<uint>(static_cast<int>(_e80)));
            uint _e84 = iterations;
            if (_e84 == 0u) {
                continue;
            }
        }
    }
    int _e96 = total;
    type_5 _e99 = output;
    local_8 = _e99;
    uint _e102 = local_8.inner[1];
    local_8.inner[1] = _e102 + base;
    uint _e106 = local_8.inner[0];
    local_9 = static_cast<uint>(_e106);
    uint _e110 = local_8.inner[1];
    output_1[static_cast<uint>(_e110)] = static_cast<uint>(_e96);
    int _e114 = cursor;
    type_5 _e116 = output;
    local_10 = _e116;
    uint _e122 = local_10.inner[1];
    local_10.inner[1] = _e122 + static_cast<uint>(base + 1u);
    uint _e126 = local_10.inner[0];
    local_11 = static_cast<uint>(_e126);
    uint _e130 = local_10.inner[1];
    output_1[static_cast<uint>(_e130)] = static_cast<uint>(_e114);
    uint _e133 = iterations;
    type_5 _e134 = output;
    local_12 = _e134;
    uint _e140 = local_12.inner[1];
    local_12.inner[1] = _e140 + static_cast<uint>(base + 2u);
    uint _e144 = local_12.inner[0];
    local_13 = static_cast<uint>(_e144);
    uint _e148 = local_12.inner[1];
    output_1[static_cast<uint>(_e148)] = _e133;
    uint _e151 = observed;
    type_5 _e152 = output;
    local_14 = _e152;
    uint _e158 = local_14.inner[1];
    local_14.inner[1] = _e158 + static_cast<uint>(base + 3u);
    uint _e162 = local_14.inner[0];
    local_15 = static_cast<uint>(_e162);
    uint _e166 = local_14.inner[1];
    output_1[static_cast<uint>(_e166)] = _e151;
    inferred_cursor = 0;
    inferred_total = 0;
    {
        uint2 loop_bound_1 = uint2(4294967295u);
        bool loop_init_1 = true;
        while(true) {
            if (metal::all(loop_bound_1 == uint2(0u))) { break; }
            loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
            if (!loop_init_1) {
                value_1 = 0;
            }
            loop_init_1 = false;
            type_5 _e174 = input;
            offset_1 = uint {};
            local_2 = uint {};
            local_3 = int {};
            input_2 = _e174;
            offset_1 = offset_3;
            type_5 _e184 = input_2;
            int _e185 = inferred_cursor;
            inferred_cursor = as_type<int>(as_type<uint>(_e185) + as_type<uint>(1));
            uint _e189 = offset_1;
            local_2 = static_cast<uint>(_e189 + static_cast<uint>(_e185));
            local_16 = _e184;
            uint _e194 = local_2;
            uint _e196 = local_16.inner[1];
            local_16.inner[1] = _e196 + _e194;
            uint _e200 = local_16.inner[0];
            local_17 = static_cast<uint>(_e200);
            uint _e204 = local_16.inner[1];
            int _e208 = input_4[static_cast<uint>(_e204)];
            local_3 = _e208;
            int _e210 = local_3;
            value_1 = _e210;
            int _e212 = value_1;
            if (_e212 != 0) {
            } else {
                break;
            }
            int _e215 = value_1;
            int _e216 = inferred_total;
            inferred_total = as_type<int>(as_type<uint>(_e216) + as_type<uint>(_e215));
            value_1 = 99;
        }
    }
    int _e221 = inferred_total;
    type_5 _e223 = output;
    local_18 = _e223;
    uint _e229 = local_18.inner[1];
    local_18.inner[1] = _e229 + static_cast<uint>(base + 4u);
    uint _e233 = local_18.inner[0];
    local_19 = static_cast<uint>(_e233);
    uint _e237 = local_18.inner[1];
    output_1[static_cast<uint>(_e237)] = static_cast<uint>(_e221);
    int _e240 = inferred_cursor;
    type_5 _e242 = output;
    local_20 = _e242;
    uint _e248 = local_20.inner[1];
    local_20.inner[1] = _e248 + static_cast<uint>(base + 5u);
    uint _e252 = local_20.inner[0];
    local_21 = static_cast<uint>(_e252);
    uint _e256 = local_20.inner[1];
    output_1[static_cast<uint>(_e256)] = static_cast<uint>(_e240);
    break_cursor = 0;
    first = 0;
    continued = 0u;
    {
        uint2 loop_bound_2 = uint2(4294967295u);
        bool loop_init_2 = true;
        while(true) {
            if (metal::all(loop_bound_2 == uint2(0u))) { break; }
            loop_bound_2 -= uint2(loop_bound_2.y == 0u, 1u);
            if (!loop_init_2) {
                uint _e308 = continued;
                continued = _e308 + static_cast<uint>(1);
            }
            loop_init_2 = false;
            type_5 _e266 = input;
            offset_2 = uint {};
            local_4 = uint {};
            local_5 = int {};
            input_3 = _e266;
            offset_2 = offset_3;
            type_5 _e276 = input_3;
            int _e277 = break_cursor;
            break_cursor = as_type<int>(as_type<uint>(_e277) + as_type<uint>(1));
            uint _e281 = offset_2;
            local_4 = static_cast<uint>(_e281 + static_cast<uint>(_e277));
            local_22 = _e276;
            uint _e286 = local_4;
            uint _e288 = local_22.inner[1];
            local_22.inner[1] = _e288 + _e286;
            uint _e292 = local_22.inner[0];
            local_23 = static_cast<uint>(_e292);
            uint _e296 = local_22.inner[1];
            int _e300 = input_4[static_cast<uint>(_e296)];
            local_5 = _e300;
            int _e302 = local_5;
            value_2 = _e302;
            int _e304 = value_2;
            if (_e304 != 0) {
            } else {
                break;
            }
            int _e307 = value_2;
            first = _e307;
            break;
        }
    }
    int _e312 = break_cursor;
    type_5 _e314 = output;
    local_24 = _e314;
    uint _e320 = local_24.inner[1];
    local_24.inner[1] = _e320 + static_cast<uint>(base + 6u);
    uint _e324 = local_24.inner[0];
    local_25 = static_cast<uint>(_e324);
    uint _e328 = local_24.inner[1];
    output_1[static_cast<uint>(_e328)] = static_cast<uint>(_e312);
    int _e331 = first;
    uint _e333 = continued;
    type_5 _e337 = output;
    local_26 = _e337;
    uint _e343 = local_26.inner[1];
    local_26.inner[1] = _e343 + static_cast<uint>(base + 7u);
    uint _e347 = local_26.inner[0];
    local_27 = static_cast<uint>(_e347);
    uint _e351 = local_26.inner[1];
    output_1[static_cast<uint>(_e351)] = static_cast<uint>(_e331) + (100u * _e333);
}
