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
struct type_6 {
    uint inner[2];
};

uint _naga_fabsf(
    uint input_bits
) {
    uint _e2 = input_bits & 2147483647u;
    return (_e2 > 2139095040u) ? 2143289344u : _e2;
}

struct while_conditionsInput {
};
kernel void while_conditions(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_2 const& input_4 [[buffer(0)]]
, device type_3& output_1 [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    type_6 input = {};
    type_6 output = {};
    int cursor = {};
    int total = {};
    int entry = {};
    int inferred_cursor = {};
    int inferred_total = {};
    int entry_1 = {};
    int early_cursor = {};
    int first = {};
    int entry_2 = {};
    int repeat = {};
    int fixed = {};
    int entry_3 = {};
    int nested = {};
    int entry_4 = {};
    int entry_5 = {};
    int false_count = {};
    int stopped = {};
    float fraction = {};
    type_6 input_1 = {};
    uint offset = {};
    uint local = {};
    int local_1 = {};
    type_6 input_2 = {};
    uint offset_1 = {};
    uint local_2 = {};
    int local_3 = {};
    type_6 input_3 = {};
    uint offset_2 = {};
    uint local_4 = {};
    int local_5 = {};
    type_6 local_6 = {};
    uint local_7 = {};
    type_6 local_8 = {};
    uint local_9 = {};
    type_6 local_10 = {};
    uint local_11 = {};
    type_6 local_12 = {};
    uint local_13 = {};
    type_6 local_14 = {};
    uint local_15 = {};
    type_6 local_16 = {};
    uint local_17 = {};
    type_6 local_18 = {};
    uint local_19 = {};
    type_6 local_20 = {};
    uint local_21 = {};
    type_6 local_22 = {};
    uint local_23 = {};
    type_6 local_24 = {};
    uint local_25 = {};
    type_6 local_26 = {};
    uint local_27 = {};
    type_6 local_28 = {};
    uint local_29 = {};
    type_6 local_30 = {};
    uint local_31 = {};
    type_6 local_32 = {};
    uint local_33 = {};
    type_6 local_34 = {};
    uint local_35 = {};
    type_6 local_36 = {};
    uint local_37 = {};
    input = type_6 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    output = type_6 {};
    output.inner[0] = 3u;
    output.inner[1] = 0u;
    uint lane = threadIdx.x + (blockIdx.x * 4u);
    if (lane >= 4u) {
        return;
    }
    uint offset_3 = lane * 4u;
    uint base = 4u + (lane * 12u);
    cursor = 0;
    total = 0;
    uint2 loop_bound = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        type_6 _e32 = input;
        offset = uint {};
        local = uint {};
        local_1 = int {};
        input_1 = _e32;
        offset = offset_3;
        type_6 _e42 = input_1;
        int _e43 = cursor;
        cursor = as_type<int>(as_type<uint>(_e43) + as_type<uint>(1));
        uint _e47 = offset;
        local = static_cast<uint>(_e47 + static_cast<uint>(_e43));
        local_6 = _e42;
        uint _e52 = local;
        uint _e54 = local_6.inner[1];
        local_6.inner[1] = _e54 + _e52;
        uint _e58 = local_6.inner[0];
        local_7 = static_cast<uint>(_e58);
        uint _e62 = local_6.inner[1];
        int _e66 = input_4[static_cast<uint>(_e62)];
        local_1 = _e66;
        int _e68 = local_1;
        entry = _e68;
        int _e70 = entry;
        if (_e70 != 0) {
        } else {
            break;
        }
        {
            int _e73 = entry;
            if (_e73 == 1) {
                entry = 99;
                continue;
            }
            int _e77 = entry;
            int _e78 = total;
            total = as_type<int>(as_type<uint>(_e78) + as_type<uint>(_e77));
        }
    }
    int _e80 = total;
    type_6 _e83 = output;
    local_8 = _e83;
    uint _e86 = local_8.inner[1];
    local_8.inner[1] = _e86 + base;
    uint _e90 = local_8.inner[0];
    local_9 = static_cast<uint>(_e90);
    uint _e94 = local_8.inner[1];
    output_1[static_cast<uint>(_e94)] = static_cast<uint>(_e80);
    int _e98 = cursor;
    type_6 _e100 = output;
    local_10 = _e100;
    uint _e106 = local_10.inner[1];
    local_10.inner[1] = _e106 + static_cast<uint>(base + 1u);
    uint _e110 = local_10.inner[0];
    local_11 = static_cast<uint>(_e110);
    uint _e114 = local_10.inner[1];
    output_1[static_cast<uint>(_e114)] = static_cast<uint>(_e98);
    inferred_cursor = 0;
    inferred_total = 0;
    uint2 loop_bound_1 = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound_1 == uint2(0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        type_6 _e122 = input;
        offset_1 = uint {};
        local_2 = uint {};
        local_3 = int {};
        input_2 = _e122;
        offset_1 = offset_3;
        type_6 _e132 = input_2;
        int _e133 = inferred_cursor;
        inferred_cursor = as_type<int>(as_type<uint>(_e133) + as_type<uint>(1));
        uint _e137 = offset_1;
        local_2 = static_cast<uint>(_e137 + static_cast<uint>(_e133));
        local_12 = _e132;
        uint _e142 = local_2;
        uint _e144 = local_12.inner[1];
        local_12.inner[1] = _e144 + _e142;
        uint _e148 = local_12.inner[0];
        local_13 = static_cast<uint>(_e148);
        uint _e152 = local_12.inner[1];
        int _e156 = input_4[static_cast<uint>(_e152)];
        local_3 = _e156;
        int _e158 = local_3;
        entry_1 = _e158;
        int _e160 = entry_1;
        if (_e160 != 0) {
        } else {
            break;
        }
        {
            int _e163 = entry_1;
            switch(_e163) {
                case 1: {
                    entry_1 = 77;
                    continue;
                }
                default: {
                    int _e165 = entry_1;
                    int _e166 = inferred_total;
                    inferred_total = as_type<int>(as_type<uint>(_e166) + as_type<uint>(_e165));
                    break;
                }
            }
        }
    }
    int _e168 = inferred_total;
    type_6 _e170 = output;
    local_14 = _e170;
    uint _e176 = local_14.inner[1];
    local_14.inner[1] = _e176 + static_cast<uint>(base + 2u);
    uint _e180 = local_14.inner[0];
    local_15 = static_cast<uint>(_e180);
    uint _e184 = local_14.inner[1];
    output_1[static_cast<uint>(_e184)] = static_cast<uint>(_e168);
    int _e187 = inferred_cursor;
    type_6 _e189 = output;
    local_16 = _e189;
    uint _e195 = local_16.inner[1];
    local_16.inner[1] = _e195 + static_cast<uint>(base + 3u);
    uint _e199 = local_16.inner[0];
    local_17 = static_cast<uint>(_e199);
    uint _e203 = local_16.inner[1];
    output_1[static_cast<uint>(_e203)] = static_cast<uint>(_e187);
    early_cursor = 0;
    first = 0;
    uint2 loop_bound_2 = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound_2 == uint2(0u))) { break; }
        loop_bound_2 -= uint2(loop_bound_2.y == 0u, 1u);
        type_6 _e211 = input;
        offset_2 = uint {};
        local_4 = uint {};
        local_5 = int {};
        input_3 = _e211;
        offset_2 = offset_3;
        type_6 _e221 = input_3;
        int _e222 = early_cursor;
        early_cursor = as_type<int>(as_type<uint>(_e222) + as_type<uint>(1));
        uint _e226 = offset_2;
        local_4 = static_cast<uint>(_e226 + static_cast<uint>(_e222));
        local_18 = _e221;
        uint _e231 = local_4;
        uint _e233 = local_18.inner[1];
        local_18.inner[1] = _e233 + _e231;
        uint _e237 = local_18.inner[0];
        local_19 = static_cast<uint>(_e237);
        uint _e241 = local_18.inner[1];
        int _e245 = input_4[static_cast<uint>(_e241)];
        local_5 = _e245;
        int _e247 = local_5;
        entry_2 = _e247;
        int _e249 = entry_2;
        if (_e249 != 0) {
        } else {
            break;
        }
        {
            int _e252 = entry_2;
            first = _e252;
            break;
        }
    }
    int _e253 = first;
    type_6 _e255 = output;
    local_20 = _e255;
    uint _e261 = local_20.inner[1];
    local_20.inner[1] = _e261 + static_cast<uint>(base + 4u);
    uint _e265 = local_20.inner[0];
    local_21 = static_cast<uint>(_e265);
    uint _e269 = local_20.inner[1];
    output_1[static_cast<uint>(_e269)] = static_cast<uint>(_e253);
    int _e272 = early_cursor;
    type_6 _e274 = output;
    local_22 = _e274;
    uint _e280 = local_22.inner[1];
    local_22.inner[1] = _e280 + static_cast<uint>(base + 5u);
    uint _e284 = local_22.inner[0];
    local_23 = static_cast<uint>(_e284);
    uint _e288 = local_22.inner[1];
    output_1[static_cast<uint>(_e288)] = static_cast<uint>(_e272);
    repeat = 0;
    uint2 loop_bound_3 = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound_3 == uint2(0u))) { break; }
        loop_bound_3 -= uint2(loop_bound_3.y == 0u, 1u);
        fixed = 1;
        int _e295 = fixed;
        if (_e295 != 0) {
        } else {
            break;
        }
        {
            int _e298 = fixed;
            int _e299 = repeat;
            repeat = as_type<int>(as_type<uint>(_e299) + as_type<uint>(_e298));
            int _e301 = repeat;
            if (_e301 == 2) {
                break;
            }
        }
    }
    int _e304 = repeat;
    type_6 _e306 = output;
    local_24 = _e306;
    uint _e312 = local_24.inner[1];
    local_24.inner[1] = _e312 + static_cast<uint>(base + 6u);
    uint _e316 = local_24.inner[0];
    local_25 = static_cast<uint>(_e316);
    uint _e320 = local_24.inner[1];
    output_1[static_cast<uint>(_e320)] = static_cast<uint>(_e304);
    entry_3 = 50;
    nested = 0;
    uint2 loop_bound_4 = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound_4 == uint2(0u))) { break; }
        loop_bound_4 -= uint2(loop_bound_4.y == 0u, 1u);
        type_6 _e328 = input;
        local_26 = _e328;
        uint _e331 = local_26.inner[1];
        local_26.inner[1] = _e331 + offset_3;
        uint _e335 = local_26.inner[0];
        local_27 = static_cast<uint>(_e335);
        uint _e339 = local_26.inner[1];
        int _e343 = input_4[static_cast<uint>(_e339)];
        entry_4 = _e343;
        int _e345 = entry_4;
        if (_e345 != 0) {
        } else {
            break;
        }
        {
            {
                entry_5 = 9;
                int _e350 = entry_5;
                int _e351 = nested;
                nested = as_type<int>(as_type<uint>(_e351) + as_type<uint>(_e350));
            }
            int _e353 = entry_4;
            int _e354 = nested;
            nested = as_type<int>(as_type<uint>(_e354) + as_type<uint>(_e353));
            break;
        }
    }
    int _e356 = nested;
    type_6 _e358 = output;
    local_28 = _e358;
    uint _e364 = local_28.inner[1];
    local_28.inner[1] = _e364 + static_cast<uint>(base + 7u);
    uint _e368 = local_28.inner[0];
    local_29 = static_cast<uint>(_e368);
    uint _e372 = local_28.inner[1];
    output_1[static_cast<uint>(_e372)] = static_cast<uint>(_e356);
    int _e375 = entry_3;
    type_6 _e377 = output;
    local_30 = _e377;
    uint _e383 = local_30.inner[1];
    local_30.inner[1] = _e383 + static_cast<uint>(base + 8u);
    uint _e387 = local_30.inner[0];
    local_31 = static_cast<uint>(_e387);
    uint _e391 = local_30.inner[1];
    output_1[static_cast<uint>(_e391)] = static_cast<uint>(_e375);
    false_count = 0;
    uint2 loop_bound_5 = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound_5 == uint2(0u))) { break; }
        loop_bound_5 -= uint2(loop_bound_5.y == 0u, 1u);
        int _e396 = false_count;
        false_count = as_type<int>(as_type<uint>(_e396) + as_type<uint>(1));
        stopped = 0;
        int _e401 = stopped;
        if (_e401 != 0) {
        } else {
            break;
        }
        {
            int _e404 = total;
            total = as_type<int>(as_type<uint>(_e404) + as_type<uint>(1));
        }
    }
    int _e407 = false_count;
    type_6 _e409 = output;
    local_32 = _e409;
    uint _e415 = local_32.inner[1];
    local_32.inner[1] = _e415 + static_cast<uint>(base + 9u);
    uint _e419 = local_32.inner[0];
    local_33 = static_cast<uint>(_e419);
    uint _e423 = local_32.inner[1];
    output_1[static_cast<uint>(_e423)] = static_cast<uint>(_e407);
    uint2 loop_bound_6 = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound_6 == uint2(0u))) { break; }
        loop_bound_6 -= uint2(loop_bound_6.y == 0u, 1u);
        fraction = 0.5;
        float _e428 = fraction;
        uint _e430 = _naga_fabsf(as_type<uint>(_e428));
        if (_e430 != 0u) {
        } else {
            break;
        }
        {
            int _e433 = total;
            total = as_type<int>(as_type<uint>(_e433) + as_type<uint>(1));
            break;
        }
    }
    int _e436 = total;
    type_6 _e438 = output;
    local_34 = _e438;
    uint _e444 = local_34.inner[1];
    local_34.inner[1] = _e444 + static_cast<uint>(base + 10u);
    uint _e448 = local_34.inner[0];
    local_35 = static_cast<uint>(_e448);
    uint _e452 = local_34.inner[1];
    output_1[static_cast<uint>(_e452)] = static_cast<uint>(_e436);
    int _e455 = cursor;
    int _e456 = inferred_cursor;
    int _e458 = early_cursor;
    int _e460 = false_count;
    type_6 _e463 = output;
    local_36 = _e463;
    uint _e469 = local_36.inner[1];
    local_36.inner[1] = _e469 + static_cast<uint>(base + 11u);
    uint _e473 = local_36.inner[0];
    local_37 = static_cast<uint>(_e473);
    uint _e477 = local_36.inner[1];
    output_1[static_cast<uint>(_e477)] = static_cast<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e455) + as_type<uint>(_e456))) + as_type<uint>(_e458))) + as_type<uint>(_e460)));
}
