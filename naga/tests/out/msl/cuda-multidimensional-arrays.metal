// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
};

typedef int type_1[1];
struct type_4 {
    metal::int2 inner[2];
};
struct type_5 {
    type_4 inner[2];
};
struct int3_ {
    int x;
    int y;
    int z;
};
struct type_6 {
    int3_ inner[2];
};
struct type_7 {
    type_6 inner[2];
};
struct type_9 {
    metal::int4 inner[2];
};
struct type_10 {
    type_9 inner[2];
};
struct type_12 {
    metal::uint2 inner[2];
};
struct type_13 {
    type_12 inner[2];
};
struct uint3_ {
    uint x;
    uint y;
    uint z;
};
struct type_14 {
    uint3_ inner[2];
};
struct type_15 {
    type_14 inner[2];
};
struct type_17 {
    metal::uint4 inner[2];
};
struct type_18 {
    type_17 inner[2];
};
struct type_21 {
    metal::float2 inner[2];
};
struct type_22 {
    type_21 inner[2];
};
struct float3_ {
    float x;
    float y;
    float z;
};
struct type_23 {
    float3_ inner[2];
};
struct type_24 {
    type_23 inner[2];
};
struct type_26 {
    metal::float4 inner[2];
};
struct type_27 {
    type_26 inner[2];
};
struct type_28 {
    int inner[2];
};
struct type_29 {
    type_28 inner[2];
};
struct type_30 {
    int inner[3];
};
struct type_31 {
    type_30 inner[2];
};
struct type_32 {
    type_31 inner[2];
};
int naga_f2i32(float value) {
    return static_cast<int>(metal::clamp(value, -2147483600.0, 2147483500.0));
}


kernel void multidimensional_arrays(
  uint __local_invocation_index [[thread_index_in_threadgroup]]
, device type_1& out [[user(fake0)]]
, threadgroup type_31& shared_values
, threadgroup type_24& shared_points
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    if (__local_invocation_index == 0u) {
        shared_values = {};
        shared_points = {};
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    metal::int2 original = {};
    type_5 points = {};
    uint local = {};
    uint local_1 = {};
    uint local_2 = {};
    int3_ original_1 = {};
    type_7 points_1 = {};
    uint local_3 = {};
    uint local_4 = {};
    uint local_5 = {};
    metal::int4 original_2 = {};
    type_10 points_2 = {};
    uint local_6 = {};
    uint local_7 = {};
    uint local_8 = {};
    metal::uint2 original_3 = {};
    type_13 points_3 = {};
    uint local_9 = {};
    uint local_10 = {};
    uint local_11 = {};
    uint3_ original_4 = {};
    type_15 points_4 = {};
    uint local_12 = {};
    uint local_13 = {};
    uint local_14 = {};
    metal::uint4 original_5 = {};
    type_18 points_5 = {};
    uint local_15 = {};
    uint local_16 = {};
    uint local_17 = {};
    metal::float2 original_6 = {};
    type_22 points_6 = {};
    uint local_18 = {};
    uint local_19 = {};
    uint local_20 = {};
    float3_ original_7 = {};
    type_24 points_7 = {};
    uint local_21 = {};
    uint local_22 = {};
    uint local_23 = {};
    metal::float4 original_8 = {};
    type_27 points_8 = {};
    uint local_24 = {};
    uint local_25 = {};
    uint local_26 = {};
    type_29 changed = {};
    uint local_27 = {};
    type_31 nested_empty = {};
    uint local_28 = {};
    uint local_29 = {};
    type_31 partial = {};
    uint local_30 = {};
    uint local_31 = {};
    uint local_32 = {};
    type_32 volume = {};
    uint local_33 = {};
    uint local_34 = {};
    uint local_35 = {};
    uint local_36 = {};
    uint local_37 = {};
    uint local_38 = {};
    {
        original.x = 1;
        original.y = 2;
        metal::int2 _e8 = original;
        points.inner[0].inner[0] = _e8;
        points.inner[0].inner[1] = metal::int2 {};
        metal::int2 _e13 = original;
        points.inner[1].inner[0] = _e13;
        points.inner[1].inner[1].x = 5;
        points.inner[1].inner[1].y = int {};
        int _e24 = points.inner[0].inner[0].y;
        local = static_cast<uint>(0);
        uint _e28 = local;
        out[_e28] = _e24;
        int _e36 = points.inner[1].inner[1].x;
        local_1 = static_cast<uint>(1);
        uint _e40 = local_1;
        out[_e40] = _e36;
        int _e47 = points.inner[1].inner[1].y;
        local_2 = static_cast<uint>(2);
        uint _e51 = local_2;
        out[_e51] = _e47;
    }
    {
        original_1.x = 1;
        original_1.y = 2;
        original_1.z = 3;
        int3_ _e63 = original_1;
        points_1.inner[0].inner[0] = _e63;
        points_1.inner[0].inner[1] = int3_ {};
        int3_ _e68 = original_1;
        points_1.inner[1].inner[0] = _e68;
        points_1.inner[1].inner[1].x = 5;
        points_1.inner[1].inner[1].y = int {};
        points_1.inner[1].inner[1].z = int {};
        int _e81 = points_1.inner[0].inner[0].z;
        local_3 = static_cast<uint>(3);
        uint _e85 = local_3;
        out[_e85] = _e81;
        int _e92 = points_1.inner[1].inner[1].x;
        local_4 = static_cast<uint>(4);
        uint _e96 = local_4;
        out[_e96] = _e92;
        int _e103 = points_1.inner[1].inner[1].z;
        local_5 = static_cast<uint>(5);
        uint _e107 = local_5;
        out[_e107] = _e103;
    }
    {
        original_2.x = 1;
        original_2.y = 2;
        original_2.z = 3;
        original_2.w = 4;
        metal::int4 _e121 = original_2;
        points_2.inner[0].inner[0] = _e121;
        points_2.inner[0].inner[1] = metal::int4 {};
        metal::int4 _e126 = original_2;
        points_2.inner[1].inner[0] = _e126;
        points_2.inner[1].inner[1].x = 5;
        points_2.inner[1].inner[1].y = int {};
        points_2.inner[1].inner[1].z = int {};
        points_2.inner[1].inner[1].w = int {};
        int _e141 = points_2.inner[0].inner[0].w;
        local_6 = static_cast<uint>(6);
        uint _e145 = local_6;
        out[_e145] = _e141;
        int _e152 = points_2.inner[1].inner[1].x;
        local_7 = static_cast<uint>(7);
        uint _e156 = local_7;
        out[_e156] = _e152;
        int _e163 = points_2.inner[1].inner[1].w;
        local_8 = static_cast<uint>(8);
        uint _e167 = local_8;
        out[_e167] = _e163;
    }
    {
        original_3.x = static_cast<uint>(1);
        original_3.y = static_cast<uint>(2);
        metal::uint2 _e179 = original_3;
        points_3.inner[0].inner[0] = _e179;
        points_3.inner[0].inner[1] = metal::uint2 {};
        metal::uint2 _e184 = original_3;
        points_3.inner[1].inner[0] = _e184;
        points_3.inner[1].inner[1].x = static_cast<uint>(5);
        points_3.inner[1].inner[1].y = uint {};
        uint _e196 = points_3.inner[0].inner[0].y;
        local_9 = static_cast<uint>(9);
        uint _e201 = local_9;
        out[_e201] = static_cast<int>(_e196);
        uint _e208 = points_3.inner[1].inner[1].x;
        local_10 = static_cast<uint>(10);
        uint _e213 = local_10;
        out[_e213] = static_cast<int>(_e208);
        uint _e220 = points_3.inner[1].inner[1].y;
        local_11 = static_cast<uint>(11);
        uint _e225 = local_11;
        out[_e225] = static_cast<int>(_e220);
    }
    {
        original_4.x = static_cast<uint>(1);
        original_4.y = static_cast<uint>(2);
        original_4.z = static_cast<uint>(3);
        uint3_ _e240 = original_4;
        points_4.inner[0].inner[0] = _e240;
        points_4.inner[0].inner[1] = uint3_ {};
        uint3_ _e245 = original_4;
        points_4.inner[1].inner[0] = _e245;
        points_4.inner[1].inner[1].x = static_cast<uint>(5);
        points_4.inner[1].inner[1].y = uint {};
        points_4.inner[1].inner[1].z = uint {};
        uint _e259 = points_4.inner[0].inner[0].z;
        local_12 = static_cast<uint>(12);
        uint _e264 = local_12;
        out[_e264] = static_cast<int>(_e259);
        uint _e271 = points_4.inner[1].inner[1].x;
        local_13 = static_cast<uint>(13);
        uint _e276 = local_13;
        out[_e276] = static_cast<int>(_e271);
        uint _e283 = points_4.inner[1].inner[1].z;
        local_14 = static_cast<uint>(14);
        uint _e288 = local_14;
        out[_e288] = static_cast<int>(_e283);
    }
    {
        original_5.x = static_cast<uint>(1);
        original_5.y = static_cast<uint>(2);
        original_5.z = static_cast<uint>(3);
        original_5.w = static_cast<uint>(4);
        metal::uint4 _e306 = original_5;
        points_5.inner[0].inner[0] = _e306;
        points_5.inner[0].inner[1] = metal::uint4 {};
        metal::uint4 _e311 = original_5;
        points_5.inner[1].inner[0] = _e311;
        points_5.inner[1].inner[1].x = static_cast<uint>(5);
        points_5.inner[1].inner[1].y = uint {};
        points_5.inner[1].inner[1].z = uint {};
        points_5.inner[1].inner[1].w = uint {};
        uint _e327 = points_5.inner[0].inner[0].w;
        local_15 = static_cast<uint>(15);
        uint _e332 = local_15;
        out[_e332] = static_cast<int>(_e327);
        uint _e339 = points_5.inner[1].inner[1].x;
        local_16 = static_cast<uint>(16);
        uint _e344 = local_16;
        out[_e344] = static_cast<int>(_e339);
        uint _e351 = points_5.inner[1].inner[1].w;
        local_17 = static_cast<uint>(17);
        uint _e356 = local_17;
        out[_e356] = static_cast<int>(_e351);
    }
    {
        original_6.x = static_cast<float>(1);
        original_6.y = static_cast<float>(2);
        metal::float2 _e368 = original_6;
        points_6.inner[0].inner[0] = _e368;
        points_6.inner[0].inner[1] = metal::float2 {};
        metal::float2 _e373 = original_6;
        points_6.inner[1].inner[0] = _e373;
        points_6.inner[1].inner[1].x = static_cast<float>(5);
        points_6.inner[1].inner[1].y = float {};
        float _e385 = points_6.inner[0].inner[0].y;
        local_18 = static_cast<uint>(18);
        uint _e390 = local_18;
        out[_e390] = naga_f2i32(_e385);
        float _e397 = points_6.inner[1].inner[1].x;
        local_19 = static_cast<uint>(19);
        uint _e402 = local_19;
        out[_e402] = naga_f2i32(_e397);
        float _e409 = points_6.inner[1].inner[1].y;
        local_20 = static_cast<uint>(20);
        uint _e414 = local_20;
        out[_e414] = naga_f2i32(_e409);
    }
    {
        original_7.x = static_cast<float>(1);
        original_7.y = static_cast<float>(2);
        original_7.z = static_cast<float>(3);
        float3_ _e429 = original_7;
        points_7.inner[0].inner[0] = _e429;
        points_7.inner[0].inner[1] = float3_ {};
        float3_ _e434 = original_7;
        points_7.inner[1].inner[0] = _e434;
        points_7.inner[1].inner[1].x = static_cast<float>(5);
        points_7.inner[1].inner[1].y = float {};
        points_7.inner[1].inner[1].z = float {};
        float _e448 = points_7.inner[0].inner[0].z;
        local_21 = static_cast<uint>(21);
        uint _e453 = local_21;
        out[_e453] = naga_f2i32(_e448);
        float _e460 = points_7.inner[1].inner[1].x;
        local_22 = static_cast<uint>(22);
        uint _e465 = local_22;
        out[_e465] = naga_f2i32(_e460);
        float _e472 = points_7.inner[1].inner[1].z;
        local_23 = static_cast<uint>(23);
        uint _e477 = local_23;
        out[_e477] = naga_f2i32(_e472);
    }
    {
        original_8.x = static_cast<float>(1);
        original_8.y = static_cast<float>(2);
        original_8.z = static_cast<float>(3);
        original_8.w = static_cast<float>(4);
        metal::float4 _e495 = original_8;
        points_8.inner[0].inner[0] = _e495;
        points_8.inner[0].inner[1] = metal::float4 {};
        metal::float4 _e500 = original_8;
        points_8.inner[1].inner[0] = _e500;
        points_8.inner[1].inner[1].x = static_cast<float>(5);
        points_8.inner[1].inner[1].y = float {};
        points_8.inner[1].inner[1].z = float {};
        points_8.inner[1].inner[1].w = float {};
        float _e516 = points_8.inner[0].inner[0].w;
        local_24 = static_cast<uint>(24);
        uint _e521 = local_24;
        out[_e521] = naga_f2i32(_e516);
        float _e528 = points_8.inner[1].inner[1].x;
        local_25 = static_cast<uint>(25);
        uint _e533 = local_25;
        out[_e533] = naga_f2i32(_e528);
        float _e540 = points_8.inner[1].inner[1].w;
        local_26 = static_cast<uint>(26);
        uint _e545 = local_26;
        out[_e545] = naga_f2i32(_e540);
    }
    changed.inner[0].inner[0] = 1;
    local_27 = 1u;
    uint2 loop_bound = uint2(4294967295u);
    bool loop_init = true;
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        if (!loop_init) {
            uint _e558 = local_27;
            local_27 = _e558 + 1u;
        }
        loop_init = false;
        uint _e553 = local_27;
        if (_e553 >= 2u) {
            break;
        }
        changed.inner[0].inner[_e553] = int {};
    }
    changed.inner[0].inner[1] = 9;
    changed.inner[1].inner[0] = 2;
    changed.inner[1].inner[1] = 3;
    local_28 = 0u;
    uint2 loop_bound_1 = uint2(4294967295u);
    bool loop_init_1 = true;
    while(true) {
        if (metal::all(loop_bound_1 == uint2(0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        if (!loop_init_1) {
            uint _e588 = local_28;
            local_28 = _e588 + 1u;
        }
        loop_init_1 = false;
        uint _e573 = local_28;
        if (_e573 >= 2u) {
            break;
        }
        local_29 = 0u;
        uint2 loop_bound_2 = uint2(4294967295u);
        bool loop_init_2 = true;
        while(true) {
            if (metal::all(loop_bound_2 == uint2(0u))) { break; }
            loop_bound_2 -= uint2(loop_bound_2.y == 0u, 1u);
            if (!loop_init_2) {
                uint _e585 = local_29;
                local_29 = _e585 + 1u;
            }
            loop_init_2 = false;
            uint _e580 = local_29;
            if (_e580 >= 3u) {
                break;
            }
            nested_empty.inner[_e573].inner[_e580] = int {};
        }
    }
    partial.inner[0].inner[0] = 1;
    local_30 = 1u;
    uint2 loop_bound_3 = uint2(4294967295u);
    bool loop_init_3 = true;
    while(true) {
        if (metal::all(loop_bound_3 == uint2(0u))) { break; }
        loop_bound_3 -= uint2(loop_bound_3.y == 0u, 1u);
        if (!loop_init_3) {
            uint _e602 = local_30;
            local_30 = _e602 + 1u;
        }
        loop_init_3 = false;
        uint _e597 = local_30;
        if (_e597 >= 3u) {
            break;
        }
        partial.inner[0].inner[_e597] = int {};
    }
    local_31 = 1u;
    uint2 loop_bound_4 = uint2(4294967295u);
    bool loop_init_4 = true;
    while(true) {
        if (metal::all(loop_bound_4 == uint2(0u))) { break; }
        loop_bound_4 -= uint2(loop_bound_4.y == 0u, 1u);
        if (!loop_init_4) {
            uint _e621 = local_31;
            local_31 = _e621 + 1u;
        }
        loop_init_4 = false;
        uint _e607 = local_31;
        if (_e607 >= 2u) {
            break;
        }
        local_32 = 0u;
        uint2 loop_bound_5 = uint2(4294967295u);
        bool loop_init_5 = true;
        while(true) {
            if (metal::all(loop_bound_5 == uint2(0u))) { break; }
            loop_bound_5 -= uint2(loop_bound_5.y == 0u, 1u);
            if (!loop_init_5) {
                uint _e618 = local_32;
                local_32 = _e618 + 1u;
            }
            loop_init_5 = false;
            uint _e613 = local_32;
            if (_e613 >= 3u) {
                break;
            }
            partial.inner[_e607].inner[_e613] = int {};
        }
    }
    volume.inner[0].inner[0].inner[0] = 1;
    local_33 = 1u;
    uint2 loop_bound_6 = uint2(4294967295u);
    bool loop_init_6 = true;
    while(true) {
        if (metal::all(loop_bound_6 == uint2(0u))) { break; }
        loop_bound_6 -= uint2(loop_bound_6.y == 0u, 1u);
        if (!loop_init_6) {
            uint _e636 = local_33;
            local_33 = _e636 + 1u;
        }
        loop_init_6 = false;
        uint _e631 = local_33;
        if (_e631 >= 3u) {
            break;
        }
        volume.inner[0].inner[0].inner[_e631] = int {};
    }
    local_34 = 1u;
    uint2 loop_bound_7 = uint2(4294967295u);
    bool loop_init_7 = true;
    while(true) {
        if (metal::all(loop_bound_7 == uint2(0u))) { break; }
        loop_bound_7 -= uint2(loop_bound_7.y == 0u, 1u);
        if (!loop_init_7) {
            uint _e655 = local_34;
            local_34 = _e655 + 1u;
        }
        loop_init_7 = false;
        uint _e641 = local_34;
        if (_e641 >= 2u) {
            break;
        }
        local_35 = 0u;
        uint2 loop_bound_8 = uint2(4294967295u);
        bool loop_init_8 = true;
        while(true) {
            if (metal::all(loop_bound_8 == uint2(0u))) { break; }
            loop_bound_8 -= uint2(loop_bound_8.y == 0u, 1u);
            if (!loop_init_8) {
                uint _e652 = local_35;
                local_35 = _e652 + 1u;
            }
            loop_init_8 = false;
            uint _e647 = local_35;
            if (_e647 >= 3u) {
                break;
            }
            volume.inner[0].inner[_e641].inner[_e647] = int {};
        }
    }
    local_36 = 1u;
    uint2 loop_bound_9 = uint2(4294967295u);
    bool loop_init_9 = true;
    while(true) {
        if (metal::all(loop_bound_9 == uint2(0u))) { break; }
        loop_bound_9 -= uint2(loop_bound_9.y == 0u, 1u);
        if (!loop_init_9) {
            uint _e683 = local_36;
            local_36 = _e683 + 1u;
        }
        loop_init_9 = false;
        uint _e660 = local_36;
        if (_e660 >= 2u) {
            break;
        }
        local_37 = 0u;
        uint2 loop_bound_10 = uint2(4294967295u);
        bool loop_init_10 = true;
        while(true) {
            if (metal::all(loop_bound_10 == uint2(0u))) { break; }
            loop_bound_10 -= uint2(loop_bound_10.y == 0u, 1u);
            if (!loop_init_10) {
                uint _e680 = local_37;
                local_37 = _e680 + 1u;
            }
            loop_init_10 = false;
            uint _e666 = local_37;
            if (_e666 >= 2u) {
                break;
            }
            local_38 = 0u;
            uint2 loop_bound_11 = uint2(4294967295u);
            bool loop_init_11 = true;
            while(true) {
                if (metal::all(loop_bound_11 == uint2(0u))) { break; }
                loop_bound_11 -= uint2(loop_bound_11.y == 0u, 1u);
                if (!loop_init_11) {
                    uint _e677 = local_38;
                    local_38 = _e677 + 1u;
                }
                loop_init_11 = false;
                uint _e672 = local_38;
                if (_e672 >= 3u) {
                    break;
                }
                volume.inner[_e660].inner[_e666].inner[_e672] = int {};
            }
        }
    }
    int _e690 = changed.inner[0].inner[1];
    shared_values.inner[1].inner[2] = _e690;
    int _e700 = changed.inner[1].inner[0];
    int _e705 = changed.inner[1].inner[1];
    shared_points.inner[1].inner[0] = float3_ {static_cast<float>(_e700), static_cast<float>(_e705), static_cast<float>(4)};
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    int _e725 = shared_values.inner[1].inner[2];
    int _e726 = nested_empty.inner[1].inner[2];
    int _e732 = partial.inner[1].inner[2];
    int _e740 = volume.inner[1].inner[1].inner[2];
    out[static_cast<uint>(27)] = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e725) + as_type<uint>(_e726))) + as_type<uint>(_e732))) + as_type<uint>(_e740));
    float _e750 = shared_points.inner[1].inner[0].x;
    out[static_cast<uint>(28)] = naga_f2i32(_e750);
    float _e760 = shared_points.inner[1].inner[0].y;
    out[static_cast<uint>(29)] = naga_f2i32(_e760);
}
