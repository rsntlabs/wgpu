#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 1, local_size_y = 1, local_size_z = 1) in;

struct int3_ {
    int x;
    int y;
    int z;
};
struct uint3_ {
    uint x;
    uint y;
    uint z;
};
struct float3_ {
    float x;
    float y;
    float z;
};
layout(std430) buffer type_1_block_0Compute { int _group_0_binding_0_cs[]; };

shared int shared_values[2][3];

shared float3_ shared_points[2][2];


void main() {
    if (gl_LocalInvocationID == uvec3(0u)) {
        shared_values = int[2][3](int[3](0, 0, 0), int[3](0, 0, 0));
        shared_points = float3_[2][2](float3_[2](float3_(0.0, 0.0, 0.0), float3_(0.0, 0.0, 0.0)), float3_[2](float3_(0.0, 0.0, 0.0), float3_(0.0, 0.0, 0.0)));
    }
    memoryBarrierShared();
    barrier();
    ivec2 original = ivec2(0);
    ivec2 points[2][2] = ivec2[2][2](ivec2[2](ivec2(0), ivec2(0)), ivec2[2](ivec2(0), ivec2(0)));
    uint local = 0u;
    uint local_1 = 0u;
    uint local_2 = 0u;
    int3_ original_1 = int3_(0, 0, 0);
    int3_ points_1[2][2] = int3_[2][2](int3_[2](int3_(0, 0, 0), int3_(0, 0, 0)), int3_[2](int3_(0, 0, 0), int3_(0, 0, 0)));
    uint local_3 = 0u;
    uint local_4 = 0u;
    uint local_5 = 0u;
    ivec4 original_2 = ivec4(0);
    ivec4 points_2[2][2] = ivec4[2][2](ivec4[2](ivec4(0), ivec4(0)), ivec4[2](ivec4(0), ivec4(0)));
    uint local_6 = 0u;
    uint local_7 = 0u;
    uint local_8 = 0u;
    uvec2 original_3 = uvec2(0u);
    uvec2 points_3[2][2] = uvec2[2][2](uvec2[2](uvec2(0u), uvec2(0u)), uvec2[2](uvec2(0u), uvec2(0u)));
    uint local_9 = 0u;
    uint local_10 = 0u;
    uint local_11 = 0u;
    uint3_ original_4 = uint3_(0u, 0u, 0u);
    uint3_ points_4[2][2] = uint3_[2][2](uint3_[2](uint3_(0u, 0u, 0u), uint3_(0u, 0u, 0u)), uint3_[2](uint3_(0u, 0u, 0u), uint3_(0u, 0u, 0u)));
    uint local_12 = 0u;
    uint local_13 = 0u;
    uint local_14 = 0u;
    uvec4 original_5 = uvec4(0u);
    uvec4 points_5[2][2] = uvec4[2][2](uvec4[2](uvec4(0u), uvec4(0u)), uvec4[2](uvec4(0u), uvec4(0u)));
    uint local_15 = 0u;
    uint local_16 = 0u;
    uint local_17 = 0u;
    vec2 original_6 = vec2(0.0);
    vec2 points_6[2][2] = vec2[2][2](vec2[2](vec2(0.0), vec2(0.0)), vec2[2](vec2(0.0), vec2(0.0)));
    uint local_18 = 0u;
    uint local_19 = 0u;
    uint local_20 = 0u;
    float3_ original_7 = float3_(0.0, 0.0, 0.0);
    float3_ points_7[2][2] = float3_[2][2](float3_[2](float3_(0.0, 0.0, 0.0), float3_(0.0, 0.0, 0.0)), float3_[2](float3_(0.0, 0.0, 0.0), float3_(0.0, 0.0, 0.0)));
    uint local_21 = 0u;
    uint local_22 = 0u;
    uint local_23 = 0u;
    vec4 original_8 = vec4(0.0);
    vec4 points_8[2][2] = vec4[2][2](vec4[2](vec4(0.0), vec4(0.0)), vec4[2](vec4(0.0), vec4(0.0)));
    uint local_24 = 0u;
    uint local_25 = 0u;
    uint local_26 = 0u;
    int changed[2][2] = int[2][2](int[2](0, 0), int[2](0, 0));
    uint local_27 = 0u;
    int nested_empty[2][3] = int[2][3](int[3](0, 0, 0), int[3](0, 0, 0));
    uint local_28 = 0u;
    uint local_29 = 0u;
    int partial[2][3] = int[2][3](int[3](0, 0, 0), int[3](0, 0, 0));
    uint local_30 = 0u;
    uint local_31 = 0u;
    uint local_32 = 0u;
    int volume[2][2][3] = int[2][2][3](int[2][3](int[3](0, 0, 0), int[3](0, 0, 0)), int[2][3](int[3](0, 0, 0), int[3](0, 0, 0)));
    uint local_33 = 0u;
    uint local_34 = 0u;
    uint local_35 = 0u;
    uint local_36 = 0u;
    uint local_37 = 0u;
    uint local_38 = 0u;
    {
        original.x = 1;
        original.y = 2;
        ivec2 _e8 = original;
        points[0][0] = _e8;
        points[0][1] = ivec2(0);
        ivec2 _e13 = original;
        points[1][0] = _e13;
        points[1][1].x = 5;
        points[1][1].y = 0;
        int _e24 = points[0][0].y;
        local = uint(0);
        uint _e28 = local;
        _group_0_binding_0_cs[_e28] = _e24;
        int _e36 = points[1][1].x;
        local_1 = uint(1);
        uint _e40 = local_1;
        _group_0_binding_0_cs[_e40] = _e36;
        int _e47 = points[1][1].y;
        local_2 = uint(2);
        uint _e51 = local_2;
        _group_0_binding_0_cs[_e51] = _e47;
    }
    {
        original_1.x = 1;
        original_1.y = 2;
        original_1.z = 3;
        int3_ _e63 = original_1;
        points_1[0][0] = _e63;
        points_1[0][1] = int3_(0, 0, 0);
        int3_ _e68 = original_1;
        points_1[1][0] = _e68;
        points_1[1][1].x = 5;
        points_1[1][1].y = 0;
        points_1[1][1].z = 0;
        int _e81 = points_1[0][0].z;
        local_3 = uint(3);
        uint _e85 = local_3;
        _group_0_binding_0_cs[_e85] = _e81;
        int _e92 = points_1[1][1].x;
        local_4 = uint(4);
        uint _e96 = local_4;
        _group_0_binding_0_cs[_e96] = _e92;
        int _e103 = points_1[1][1].z;
        local_5 = uint(5);
        uint _e107 = local_5;
        _group_0_binding_0_cs[_e107] = _e103;
    }
    {
        original_2.x = 1;
        original_2.y = 2;
        original_2.z = 3;
        original_2.w = 4;
        ivec4 _e121 = original_2;
        points_2[0][0] = _e121;
        points_2[0][1] = ivec4(0);
        ivec4 _e126 = original_2;
        points_2[1][0] = _e126;
        points_2[1][1].x = 5;
        points_2[1][1].y = 0;
        points_2[1][1].z = 0;
        points_2[1][1].w = 0;
        int _e141 = points_2[0][0].w;
        local_6 = uint(6);
        uint _e145 = local_6;
        _group_0_binding_0_cs[_e145] = _e141;
        int _e152 = points_2[1][1].x;
        local_7 = uint(7);
        uint _e156 = local_7;
        _group_0_binding_0_cs[_e156] = _e152;
        int _e163 = points_2[1][1].w;
        local_8 = uint(8);
        uint _e167 = local_8;
        _group_0_binding_0_cs[_e167] = _e163;
    }
    {
        original_3.x = uint(1);
        original_3.y = uint(2);
        uvec2 _e179 = original_3;
        points_3[0][0] = _e179;
        points_3[0][1] = uvec2(0u);
        uvec2 _e184 = original_3;
        points_3[1][0] = _e184;
        points_3[1][1].x = uint(5);
        points_3[1][1].y = 0u;
        uint _e196 = points_3[0][0].y;
        local_9 = uint(9);
        uint _e201 = local_9;
        _group_0_binding_0_cs[_e201] = int(_e196);
        uint _e208 = points_3[1][1].x;
        local_10 = uint(10);
        uint _e213 = local_10;
        _group_0_binding_0_cs[_e213] = int(_e208);
        uint _e220 = points_3[1][1].y;
        local_11 = uint(11);
        uint _e225 = local_11;
        _group_0_binding_0_cs[_e225] = int(_e220);
    }
    {
        original_4.x = uint(1);
        original_4.y = uint(2);
        original_4.z = uint(3);
        uint3_ _e240 = original_4;
        points_4[0][0] = _e240;
        points_4[0][1] = uint3_(0u, 0u, 0u);
        uint3_ _e245 = original_4;
        points_4[1][0] = _e245;
        points_4[1][1].x = uint(5);
        points_4[1][1].y = 0u;
        points_4[1][1].z = 0u;
        uint _e259 = points_4[0][0].z;
        local_12 = uint(12);
        uint _e264 = local_12;
        _group_0_binding_0_cs[_e264] = int(_e259);
        uint _e271 = points_4[1][1].x;
        local_13 = uint(13);
        uint _e276 = local_13;
        _group_0_binding_0_cs[_e276] = int(_e271);
        uint _e283 = points_4[1][1].z;
        local_14 = uint(14);
        uint _e288 = local_14;
        _group_0_binding_0_cs[_e288] = int(_e283);
    }
    {
        original_5.x = uint(1);
        original_5.y = uint(2);
        original_5.z = uint(3);
        original_5.w = uint(4);
        uvec4 _e306 = original_5;
        points_5[0][0] = _e306;
        points_5[0][1] = uvec4(0u);
        uvec4 _e311 = original_5;
        points_5[1][0] = _e311;
        points_5[1][1].x = uint(5);
        points_5[1][1].y = 0u;
        points_5[1][1].z = 0u;
        points_5[1][1].w = 0u;
        uint _e327 = points_5[0][0].w;
        local_15 = uint(15);
        uint _e332 = local_15;
        _group_0_binding_0_cs[_e332] = int(_e327);
        uint _e339 = points_5[1][1].x;
        local_16 = uint(16);
        uint _e344 = local_16;
        _group_0_binding_0_cs[_e344] = int(_e339);
        uint _e351 = points_5[1][1].w;
        local_17 = uint(17);
        uint _e356 = local_17;
        _group_0_binding_0_cs[_e356] = int(_e351);
    }
    {
        original_6.x = float(1);
        original_6.y = float(2);
        vec2 _e368 = original_6;
        points_6[0][0] = _e368;
        points_6[0][1] = vec2(0.0);
        vec2 _e373 = original_6;
        points_6[1][0] = _e373;
        points_6[1][1].x = float(5);
        points_6[1][1].y = 0.0;
        float _e385 = points_6[0][0].y;
        local_18 = uint(18);
        uint _e390 = local_18;
        _group_0_binding_0_cs[_e390] = int(_e385);
        float _e397 = points_6[1][1].x;
        local_19 = uint(19);
        uint _e402 = local_19;
        _group_0_binding_0_cs[_e402] = int(_e397);
        float _e409 = points_6[1][1].y;
        local_20 = uint(20);
        uint _e414 = local_20;
        _group_0_binding_0_cs[_e414] = int(_e409);
    }
    {
        original_7.x = float(1);
        original_7.y = float(2);
        original_7.z = float(3);
        float3_ _e429 = original_7;
        points_7[0][0] = _e429;
        points_7[0][1] = float3_(0.0, 0.0, 0.0);
        float3_ _e434 = original_7;
        points_7[1][0] = _e434;
        points_7[1][1].x = float(5);
        points_7[1][1].y = 0.0;
        points_7[1][1].z = 0.0;
        float _e448 = points_7[0][0].z;
        local_21 = uint(21);
        uint _e453 = local_21;
        _group_0_binding_0_cs[_e453] = int(_e448);
        float _e460 = points_7[1][1].x;
        local_22 = uint(22);
        uint _e465 = local_22;
        _group_0_binding_0_cs[_e465] = int(_e460);
        float _e472 = points_7[1][1].z;
        local_23 = uint(23);
        uint _e477 = local_23;
        _group_0_binding_0_cs[_e477] = int(_e472);
    }
    {
        original_8.x = float(1);
        original_8.y = float(2);
        original_8.z = float(3);
        original_8.w = float(4);
        vec4 _e495 = original_8;
        points_8[0][0] = _e495;
        points_8[0][1] = vec4(0.0);
        vec4 _e500 = original_8;
        points_8[1][0] = _e500;
        points_8[1][1].x = float(5);
        points_8[1][1].y = 0.0;
        points_8[1][1].z = 0.0;
        points_8[1][1].w = 0.0;
        float _e516 = points_8[0][0].w;
        local_24 = uint(24);
        uint _e521 = local_24;
        _group_0_binding_0_cs[_e521] = int(_e516);
        float _e528 = points_8[1][1].x;
        local_25 = uint(25);
        uint _e533 = local_25;
        _group_0_binding_0_cs[_e533] = int(_e528);
        float _e540 = points_8[1][1].w;
        local_26 = uint(26);
        uint _e545 = local_26;
        _group_0_binding_0_cs[_e545] = int(_e540);
    }
    changed[0][0] = 1;
    local_27 = 1u;
    bool loop_init = true;
    while(true) {
        if (!loop_init) {
            uint _e558 = local_27;
            local_27 = (_e558 + 1u);
        }
        loop_init = false;
        uint _e553 = local_27;
        if ((_e553 >= 2u)) {
            break;
        }
        changed[0][_e553] = 0;
    }
    changed[0][1] = 9;
    changed[1][0] = 2;
    changed[1][1] = 3;
    local_28 = 0u;
    bool loop_init_1 = true;
    while(true) {
        if (!loop_init_1) {
            uint _e588 = local_28;
            local_28 = (_e588 + 1u);
        }
        loop_init_1 = false;
        uint _e573 = local_28;
        if ((_e573 >= 2u)) {
            break;
        }
        local_29 = 0u;
        bool loop_init_2 = true;
        while(true) {
            if (!loop_init_2) {
                uint _e585 = local_29;
                local_29 = (_e585 + 1u);
            }
            loop_init_2 = false;
            uint _e580 = local_29;
            if ((_e580 >= 3u)) {
                break;
            }
            nested_empty[_e573][_e580] = 0;
        }
    }
    partial[0][0] = 1;
    local_30 = 1u;
    bool loop_init_3 = true;
    while(true) {
        if (!loop_init_3) {
            uint _e602 = local_30;
            local_30 = (_e602 + 1u);
        }
        loop_init_3 = false;
        uint _e597 = local_30;
        if ((_e597 >= 3u)) {
            break;
        }
        partial[0][_e597] = 0;
    }
    local_31 = 1u;
    bool loop_init_4 = true;
    while(true) {
        if (!loop_init_4) {
            uint _e621 = local_31;
            local_31 = (_e621 + 1u);
        }
        loop_init_4 = false;
        uint _e607 = local_31;
        if ((_e607 >= 2u)) {
            break;
        }
        local_32 = 0u;
        bool loop_init_5 = true;
        while(true) {
            if (!loop_init_5) {
                uint _e618 = local_32;
                local_32 = (_e618 + 1u);
            }
            loop_init_5 = false;
            uint _e613 = local_32;
            if ((_e613 >= 3u)) {
                break;
            }
            partial[_e607][_e613] = 0;
        }
    }
    volume[0][0][0] = 1;
    local_33 = 1u;
    bool loop_init_6 = true;
    while(true) {
        if (!loop_init_6) {
            uint _e636 = local_33;
            local_33 = (_e636 + 1u);
        }
        loop_init_6 = false;
        uint _e631 = local_33;
        if ((_e631 >= 3u)) {
            break;
        }
        volume[0][0][_e631] = 0;
    }
    local_34 = 1u;
    bool loop_init_7 = true;
    while(true) {
        if (!loop_init_7) {
            uint _e655 = local_34;
            local_34 = (_e655 + 1u);
        }
        loop_init_7 = false;
        uint _e641 = local_34;
        if ((_e641 >= 2u)) {
            break;
        }
        local_35 = 0u;
        bool loop_init_8 = true;
        while(true) {
            if (!loop_init_8) {
                uint _e652 = local_35;
                local_35 = (_e652 + 1u);
            }
            loop_init_8 = false;
            uint _e647 = local_35;
            if ((_e647 >= 3u)) {
                break;
            }
            volume[0][_e641][_e647] = 0;
        }
    }
    local_36 = 1u;
    bool loop_init_9 = true;
    while(true) {
        if (!loop_init_9) {
            uint _e683 = local_36;
            local_36 = (_e683 + 1u);
        }
        loop_init_9 = false;
        uint _e660 = local_36;
        if ((_e660 >= 2u)) {
            break;
        }
        local_37 = 0u;
        bool loop_init_10 = true;
        while(true) {
            if (!loop_init_10) {
                uint _e680 = local_37;
                local_37 = (_e680 + 1u);
            }
            loop_init_10 = false;
            uint _e666 = local_37;
            if ((_e666 >= 2u)) {
                break;
            }
            local_38 = 0u;
            bool loop_init_11 = true;
            while(true) {
                if (!loop_init_11) {
                    uint _e677 = local_38;
                    local_38 = (_e677 + 1u);
                }
                loop_init_11 = false;
                uint _e672 = local_38;
                if ((_e672 >= 3u)) {
                    break;
                }
                volume[_e660][_e666][_e672] = 0;
            }
        }
    }
    int _e690 = changed[0][1];
    shared_values[1][2] = _e690;
    int _e700 = changed[1][0];
    int _e705 = changed[1][1];
    shared_points[1][0] = float3_(float(_e700), float(_e705), float(4));
    memoryBarrierBuffer();
    memoryBarrierShared();
    barrier();
    int _e725 = shared_values[1][2];
    int _e726 = nested_empty[1][2];
    int _e732 = partial[1][2];
    int _e740 = volume[1][1][2];
    _group_0_binding_0_cs[uint(27)] = (((_e725 + _e726) + _e732) + _e740);
    float _e750 = shared_points[1][0].x;
    _group_0_binding_0_cs[uint(28)] = int(_e750);
    float _e760 = shared_points[1][0].y;
    _group_0_binding_0_cs[uint(29)] = int(_e760);
}

