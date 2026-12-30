// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

struct type_1 {
    int inner[3];
};
typedef type_1 type_2[1];
typedef uint type_4[1];
struct type_5 {
    uint value;
    char _pad1[12];
};
struct type_7 {
    type_1 inner[2];
};
struct type_8 {
    uint inner[2];
};

struct grouped_row_pointers_runtimeInput {
};
kernel void grouped_row_pointers_runtime(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_2 const& input_1 [[buffer(0)]]
, device type_4& output_1 [[buffer(1)]]
, constant type_5& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_8 input = {};
    type_8 output = {};
    type_8 readonly = {};
    uint local = {};
    type_7 a = {};
    type_7 b = {};
    type_8 row = {};
    type_8 saved = {};
    uint local_1 = {};
    uint local_2 = {};
    uint cursor = {};
    uint local_3 = {};
    type_8 local_4 = {};
    uint local_5 = {};
    uint local_6 = {};
    type_8 chosen = {};
    uint local_7 = {};
    uint local_8 = {};
    uint local_9 = {};
    type_8 local_10 = {};
    uint local_11 = {};
    type_8 local_12 = {};
    type_8 local_13 = {};
    int local_14 = {};
    type_8 local_15 = {};
    uint local_16 = {};
    type_8 local_17 = {};
    int local_18 = {};
    type_8 local_19 = {};
    uint local_20 = {};
    type_8 local_21 = {};
    type_8 local_22 = {};
    int local_23 = {};
    type_8 local_24 = {};
    uint local_25 = {};
    type_8 local_26 = {};
    uint local_27 = {};
    type_8 local_28 = {};
    int local_29 = {};
    type_8 local_30 = {};
    uint local_31 = {};
    uint local_32 = {};
    type_8 local_33 = {};
    type_8 local_34 = {};
    uint local_35 = {};
    type_8 local_36 = {};
    uint local_37 = {};
    type_8 local_38 = {};
    uint local_39 = {};
    type_8 local_40 = {};
    uint local_41 = {};
    type_8 local_42 = {};
    type_8 local_43 = {};
    type_8 local_44 = {};
    uint local_45 = {};
    type_8 local_46 = {};
    int local_47 = {};
    type_8 local_48 = {};
    uint local_49 = {};
    input = type_8 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    output = type_8 {};
    output.inner[0] = 3u;
    output.inner[1] = 0u;
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    type_8 _e24 = input;
    readonly = _e24;
    uint _e27 = readonly.inner[1];
    readonly.inner[1] = _e27 + lane;
    type_8 _e31 = readonly;
    local = static_cast<uint>(0);
    local_10 = _e31;
    uint _e38 = local;
    uint _e40 = local_10.inner[1];
    local_10.inner[1] = _e40 + _e38;
    uint _e44 = local_10.inner[0];
    local_11 = static_cast<uint>(_e44);
    uint _e48 = local_10.inner[1];
    int seed = input_1[static_cast<uint>(_e48)].inner[static_cast<uint>(0)];
    a.inner[0].inner[0] = seed;
    a.inner[0].inner[1] = as_type<int>(as_type<uint>(seed) + as_type<uint>(1));
    a.inner[0].inner[2] = as_type<int>(as_type<uint>(seed) + as_type<uint>(2));
    a.inner[1].inner[0] = as_type<int>(as_type<uint>(seed) + as_type<uint>(3));
    a.inner[1].inner[1] = as_type<int>(as_type<uint>(seed) + as_type<uint>(4));
    a.inner[1].inner[2] = as_type<int>(as_type<uint>(seed) + as_type<uint>(5));
    b.inner[0].inner[0] = as_type<int>(as_type<uint>(seed) + as_type<uint>(10));
    b.inner[0].inner[1] = as_type<int>(as_type<uint>(seed) + as_type<uint>(11));
    b.inner[0].inner[2] = as_type<int>(as_type<uint>(seed) + as_type<uint>(12));
    b.inner[1].inner[0] = as_type<int>(as_type<uint>(seed) + as_type<uint>(13));
    b.inner[1].inner[1] = as_type<int>(as_type<uint>(seed) + as_type<uint>(14));
    b.inner[1].inner[2] = as_type<int>(as_type<uint>(seed) + as_type<uint>(15));
    row = type_8 {};
    row.inner[0] = 4u;
    row.inner[1] = 0u;
    type_8 _e101 = row;
    saved = _e101;
    local_12 = type_8 {};
    local_12.inner[0] = 5u;
    local_12.inner[1] = 0u;
    type_8 _e109 = local_12;
    row = _e109;
    uint base = 4u + (lane * 16u);
    type_8 _e115 = saved;
    local_1 = static_cast<uint>(1);
    uint _e120 = static_cast<uint>(2);
    local_13 = _e115;
    uint _e122 = local_1;
    uint _e124 = local_13.inner[1];
    local_13.inner[1] = _e124 + _e122;
    uint _e128 = local_13.inner[0];
    uint _e131 = local_13.inner[1];
    uint _e132 = static_cast<uint>(_e131);
    local_14 = int {};
    switch(static_cast<uint>(_e128)) {
        case 4u: {
            int _e137 = a.inner[_e132].inner[_e120];
            local_14 = _e137;
            break;
        }
        case 5u: {
            int _e140 = b.inner[_e132].inner[_e120];
            local_14 = _e140;
            break;
        }
        default: {
            break;
        }
    }
    int _e141 = local_14;
    type_8 _e144 = output;
    local_15 = _e144;
    uint _e147 = local_15.inner[1];
    local_15.inner[1] = _e147 + base;
    uint _e151 = local_15.inner[0];
    local_16 = static_cast<uint>(_e151);
    uint _e155 = local_15.inner[1];
    output_1[static_cast<uint>(_e155)] = static_cast<uint>(_e141);
    type_8 _e159 = row;
    local_2 = static_cast<uint>(1);
    uint _e164 = static_cast<uint>(2);
    local_17 = _e159;
    uint _e166 = local_2;
    uint _e168 = local_17.inner[1];
    local_17.inner[1] = _e168 + _e166;
    uint _e172 = local_17.inner[0];
    uint _e175 = local_17.inner[1];
    uint _e176 = static_cast<uint>(_e175);
    local_18 = int {};
    switch(static_cast<uint>(_e172)) {
        case 4u: {
            int _e181 = a.inner[_e176].inner[_e164];
            local_18 = _e181;
            break;
        }
        case 5u: {
            int _e184 = b.inner[_e176].inner[_e164];
            local_18 = _e184;
            break;
        }
        default: {
            break;
        }
    }
    int _e185 = local_18;
    type_8 _e187 = output;
    local_19 = _e187;
    uint _e193 = local_19.inner[1];
    local_19.inner[1] = _e193 + static_cast<uint>(base + 1u);
    uint _e197 = local_19.inner[0];
    local_20 = static_cast<uint>(_e197);
    uint _e201 = local_19.inner[1];
    output_1[static_cast<uint>(_e201)] = static_cast<uint>(_e185);
    cursor = 0u;
    uint _e206 = cursor;
    cursor = _e206 + static_cast<uint>(1);
    local_21 = type_8 {};
    local_21.inner[0] = 4u;
    local_21.inner[1] = 0u;
    uint _e217 = local_21.inner[1];
    local_21.inner[1] = _e217 + _e206;
    type_8 _e220 = local_21;
    row = _e220;
    type_8 _e221 = row;
    local_3 = static_cast<uint>(0);
    uint _e226 = static_cast<uint>(2);
    local_22 = _e221;
    uint _e228 = local_3;
    uint _e230 = local_22.inner[1];
    local_22.inner[1] = _e230 + _e228;
    uint _e234 = local_22.inner[0];
    uint _e237 = local_22.inner[1];
    uint _e238 = static_cast<uint>(_e237);
    local_23 = int {};
    switch(static_cast<uint>(_e234)) {
        case 4u: {
            int _e243 = a.inner[_e238].inner[_e226];
            local_23 = _e243;
            break;
        }
        case 5u: {
            int _e246 = b.inner[_e238].inner[_e226];
            local_23 = _e246;
            break;
        }
        default: {
            break;
        }
    }
    int _e247 = local_23;
    type_8 _e249 = output;
    local_24 = _e249;
    uint _e255 = local_24.inner[1];
    local_24.inner[1] = _e255 + static_cast<uint>(base + 2u);
    uint _e259 = local_24.inner[0];
    local_25 = static_cast<uint>(_e259);
    uint _e263 = local_24.inner[1];
    output_1[static_cast<uint>(_e263)] = static_cast<uint>(_e247);
    uint _e266 = cursor;
    type_8 _e267 = output;
    local_26 = _e267;
    uint _e273 = local_26.inner[1];
    local_26.inner[1] = _e273 + static_cast<uint>(base + 3u);
    uint _e277 = local_26.inner[0];
    local_27 = static_cast<uint>(_e277);
    uint _e281 = local_26.inner[1];
    output_1[static_cast<uint>(_e281)] = _e266;
    type_8 _e284 = row;
    local_4 = _e284;
    uint _e287 = row.inner[1];
    row.inner[1] = _e287 + 1u;
    type_8 _e291 = row;
    local_5 = static_cast<uint>(0);
    uint _e296 = static_cast<uint>(0);
    local_28 = _e291;
    uint _e298 = local_5;
    uint _e300 = local_28.inner[1];
    local_28.inner[1] = _e300 + _e298;
    uint _e304 = local_28.inner[0];
    uint _e307 = local_28.inner[1];
    uint _e308 = static_cast<uint>(_e307);
    local_29 = int {};
    switch(static_cast<uint>(_e304)) {
        case 4u: {
            int _e313 = a.inner[_e308].inner[_e296];
            local_29 = _e313;
            break;
        }
        case 5u: {
            int _e316 = b.inner[_e308].inner[_e296];
            local_29 = _e316;
            break;
        }
        default: {
            break;
        }
    }
    int _e317 = local_29;
    type_8 _e319 = output;
    local_30 = _e319;
    uint _e325 = local_30.inner[1];
    local_30.inner[1] = _e325 + static_cast<uint>(base + 4u);
    uint _e329 = local_30.inner[0];
    local_31 = static_cast<uint>(_e329);
    uint _e333 = local_30.inner[1];
    output_1[static_cast<uint>(_e333)] = static_cast<uint>(_e317);
    if ((lane & 1u) != 0u) {
        local_6 = 5u;
    } else {
        local_6 = 8u;
    }
    uint _e345 = local_6;
    switch(_e345) {
        case 5u: {
            local_9 = 5u;
            break;
        }
        default: {
            local_9 = 7u;
            break;
        }
    }
    uint _e351 = local_9;
    switch(_e351) {
        case 5u: {
            local_32 = 5u;
            break;
        }
        default: {
            local_32 = 7u;
            break;
        }
    }
    uint _e357 = local_32;
    switch(_e357) {
        case 5u: {
            chosen = type_8 {};
            chosen.inner[0] = 4u;
            chosen.inner[1] = 0u;
            break;
        }
        default: {
            chosen = type_8 {};
            chosen.inner[0] = 5u;
            chosen.inner[1] = 0u;
            break;
        }
    }
    int _e372 = static_cast<int>(70u + lane);
    type_8 _e374 = chosen;
    uint _e376 = static_cast<uint>(1);
    local_33 = _e374;
    uint _e379 = local_33.inner[0];
    uint _e382 = local_33.inner[1];
    uint _e383 = static_cast<uint>(_e382);
    switch(static_cast<uint>(_e379)) {
        case 4u: {
            a.inner[_e383].inner[_e376] = _e372;
            break;
        }
        default: {
            b.inner[_e383].inner[_e376] = _e372;
            break;
        }
    }
    int _e392 = a.inner[0].inner[1];
    type_8 _e394 = output;
    local_34 = _e394;
    uint _e400 = local_34.inner[1];
    local_34.inner[1] = _e400 + static_cast<uint>(base + 5u);
    uint _e404 = local_34.inner[0];
    local_35 = static_cast<uint>(_e404);
    uint _e408 = local_34.inner[1];
    output_1[static_cast<uint>(_e408)] = static_cast<uint>(_e392);
    int _e415 = b.inner[0].inner[1];
    type_8 _e417 = output;
    local_36 = _e417;
    uint _e423 = local_36.inner[1];
    local_36.inner[1] = _e423 + static_cast<uint>(base + 6u);
    uint _e427 = local_36.inner[0];
    local_37 = static_cast<uint>(_e427);
    uint _e431 = local_36.inner[1];
    output_1[static_cast<uint>(_e431)] = static_cast<uint>(_e415);
    type_8 _e434 = readonly;
    local_7 = static_cast<uint>(0);
    local_38 = _e434;
    uint _e441 = local_7;
    uint _e443 = local_38.inner[1];
    local_38.inner[1] = _e443 + _e441;
    uint _e447 = local_38.inner[0];
    local_39 = static_cast<uint>(_e447);
    uint _e451 = local_38.inner[1];
    int _e455 = input_1[static_cast<uint>(_e451)].inner[static_cast<uint>(2)];
    type_8 _e457 = output;
    local_40 = _e457;
    uint _e463 = local_40.inner[1];
    local_40.inner[1] = _e463 + static_cast<uint>(base + 7u);
    uint _e467 = local_40.inner[0];
    local_41 = static_cast<uint>(_e467);
    uint _e471 = local_40.inner[1];
    output_1[static_cast<uint>(_e471)] = static_cast<uint>(_e455);
    local_42 = type_8 {};
    local_42.inner[0] = 1u;
    type_8 _e478 = local_42;
    row = _e478;
    type_8 _e479 = row;
    local_43 = _e479;
    uint _e482 = local_43.inner[0];
    type_8 _e486 = output;
    local_44 = _e486;
    uint _e492 = local_44.inner[1];
    local_44.inner[1] = _e492 + static_cast<uint>(base + 8u);
    uint _e496 = local_44.inner[0];
    local_45 = static_cast<uint>(_e496);
    uint _e500 = local_44.inner[1];
    output_1[static_cast<uint>(_e500)] = static_cast<uint>(_e482 == 1u);
    type_8 _e503 = saved;
    local_8 = static_cast<uint>(0);
    uint _e508 = static_cast<uint>(0);
    local_46 = _e503;
    uint _e510 = local_8;
    uint _e512 = local_46.inner[1];
    local_46.inner[1] = _e512 + _e510;
    uint _e516 = local_46.inner[0];
    uint _e519 = local_46.inner[1];
    uint _e520 = static_cast<uint>(_e519);
    local_47 = int {};
    switch(static_cast<uint>(_e516)) {
        case 4u: {
            int _e525 = a.inner[_e520].inner[_e508];
            local_47 = _e525;
            break;
        }
        case 5u: {
            int _e528 = b.inner[_e520].inner[_e508];
            local_47 = _e528;
            break;
        }
        default: {
            break;
        }
    }
    int _e529 = local_47;
    type_8 _e531 = output;
    local_48 = _e531;
    uint _e537 = local_48.inner[1];
    local_48.inner[1] = _e537 + static_cast<uint>(base + 9u);
    uint _e541 = local_48.inner[0];
    local_49 = static_cast<uint>(_e541);
    uint _e545 = local_48.inner[1];
    output_1[static_cast<uint>(_e545)] = static_cast<uint>(_e529);
}
