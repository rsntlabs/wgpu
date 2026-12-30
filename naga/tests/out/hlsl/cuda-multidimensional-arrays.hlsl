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

RWByteAddressBuffer out_ : register(u0);
groupshared int shared_values[2][3];
groupshared float3_ shared_points[2][2];

float3_ Constructfloat3_(float arg0, float arg1, float arg2) {
    float3_ ret = (float3_)0;
    ret.x = arg0;
    ret.y = arg1;
    ret.z = arg2;
    return ret;
}

int2 ZeroValueint2() {
    return (int2)0;
}

int ZeroValueint() {
    return (int)0;
}

int3_ ZeroValueint3_() {
    return (int3_)0;
}

int4 ZeroValueint4() {
    return (int4)0;
}

uint2 ZeroValueuint2() {
    return (uint2)0;
}

uint ZeroValueuint() {
    return (uint)0;
}

uint3_ ZeroValueuint3_() {
    return (uint3_)0;
}

uint4 ZeroValueuint4() {
    return (uint4)0;
}

float2 ZeroValuefloat2() {
    return (float2)0;
}

float ZeroValuefloat() {
    return (float)0;
}

float3_ ZeroValuefloat3_() {
    return (float3_)0;
}

float4 ZeroValuefloat4() {
    return (float4)0;
}

int naga_f2i32(float value) {
    return int(clamp(value, -2147483600.0, 2147483500.0));
}

[numthreads(1, 1, 1)]
void multidimensional_arrays(uint local_invocation_index : SV_GroupIndex)
{
    [loop]
    for (uint zero_flat_index = local_invocation_index; zero_flat_index < 6u; zero_flat_index += 1u) {
        uint zero_index = zero_flat_index / 3u;
        uint zero_index_1 = zero_flat_index % 3u;
        shared_values[zero_index][zero_index_1] = (int)0;
    }
    [loop]
    for (uint zero_flat_index_1 = local_invocation_index; zero_flat_index_1 < 4u; zero_flat_index_1 += 1u) {
        uint zero_index_2 = zero_flat_index_1 / 2u;
        uint zero_index_3 = zero_flat_index_1 % 2u;
        shared_points[zero_index_2][zero_index_3].x = (float)0;
    }
    [loop]
    for (uint zero_flat_index_2 = local_invocation_index; zero_flat_index_2 < 4u; zero_flat_index_2 += 1u) {
        uint zero_index_2 = zero_flat_index_2 / 2u;
        uint zero_index_3 = zero_flat_index_2 % 2u;
        shared_points[zero_index_2][zero_index_3].y = (float)0;
    }
    [loop]
    for (uint zero_flat_index_3 = local_invocation_index; zero_flat_index_3 < 4u; zero_flat_index_3 += 1u) {
        uint zero_index_2 = zero_flat_index_3 / 2u;
        uint zero_index_3 = zero_flat_index_3 % 2u;
        shared_points[zero_index_2][zero_index_3].z = (float)0;
    }
    GroupMemoryBarrierWithGroupSync();
    int2 original = (int2)0;
    int2 points[2][2] = (int2[2][2])0;
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint local_2 = (uint)0;
    int3_ original_1 = (int3_)0;
    int3_ points_1[2][2] = (int3_[2][2])0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    uint local_5 = (uint)0;
    int4 original_2 = (int4)0;
    int4 points_2[2][2] = (int4[2][2])0;
    uint local_6 = (uint)0;
    uint local_7 = (uint)0;
    uint local_8 = (uint)0;
    uint2 original_3 = (uint2)0;
    uint2 points_3[2][2] = (uint2[2][2])0;
    uint local_9 = (uint)0;
    uint local_10 = (uint)0;
    uint local_11 = (uint)0;
    uint3_ original_4 = (uint3_)0;
    uint3_ points_4[2][2] = (uint3_[2][2])0;
    uint local_12 = (uint)0;
    uint local_13 = (uint)0;
    uint local_14 = (uint)0;
    uint4 original_5 = (uint4)0;
    uint4 points_5[2][2] = (uint4[2][2])0;
    uint local_15 = (uint)0;
    uint local_16 = (uint)0;
    uint local_17 = (uint)0;
    float2 original_6 = (float2)0;
    float2 points_6[2][2] = (float2[2][2])0;
    uint local_18 = (uint)0;
    uint local_19 = (uint)0;
    uint local_20 = (uint)0;
    float3_ original_7 = (float3_)0;
    float3_ points_7[2][2] = (float3_[2][2])0;
    uint local_21 = (uint)0;
    uint local_22 = (uint)0;
    uint local_23 = (uint)0;
    float4 original_8 = (float4)0;
    float4 points_8[2][2] = (float4[2][2])0;
    uint local_24 = (uint)0;
    uint local_25 = (uint)0;
    uint local_26 = (uint)0;
    int changed[2][2] = (int[2][2])0;
    uint local_27 = (uint)0;
    int nested_empty[2][3] = (int[2][3])0;
    uint local_28 = (uint)0;
    uint local_29 = (uint)0;
    int partial[2][3] = (int[2][3])0;
    uint local_30 = (uint)0;
    uint local_31 = (uint)0;
    uint local_32 = (uint)0;
    int volume[2][2][3] = (int[2][2][3])0;
    uint local_33 = (uint)0;
    uint local_34 = (uint)0;
    uint local_35 = (uint)0;
    uint local_36 = (uint)0;
    uint local_37 = (uint)0;
    uint local_38 = (uint)0;

    {
        original.x = int(1);
        original.y = int(2);
        int2 _e8 = original;
        points[0][0] = _e8;
        points[0][1] = ZeroValueint2();
        int2 _e13 = original;
        points[1][0] = _e13;
        points[1][1].x = int(5);
        points[1][1].y = ZeroValueint();
        int _e24 = points[int(0)][int(0)].y;
        local = uint(int(0));
        uint _e28 = local;
        out_.Store(_e28*4, asuint(_e24));
        int _e36 = points[int(1)][int(1)].x;
        local_1 = uint(int(1));
        uint _e40 = local_1;
        out_.Store(_e40*4, asuint(_e36));
        int _e47 = points[int(1)][int(1)].y;
        local_2 = uint(int(2));
        uint _e51 = local_2;
        out_.Store(_e51*4, asuint(_e47));
    }
    {
        original_1.x = int(1);
        original_1.y = int(2);
        original_1.z = int(3);
        int3_ _e63 = original_1;
        points_1[0][0] = _e63;
        points_1[0][1] = ZeroValueint3_();
        int3_ _e68 = original_1;
        points_1[1][0] = _e68;
        points_1[1][1].x = int(5);
        points_1[1][1].y = ZeroValueint();
        points_1[1][1].z = ZeroValueint();
        int _e81 = points_1[int(0)][int(0)].z;
        local_3 = uint(int(3));
        uint _e85 = local_3;
        out_.Store(_e85*4, asuint(_e81));
        int _e92 = points_1[int(1)][int(1)].x;
        local_4 = uint(int(4));
        uint _e96 = local_4;
        out_.Store(_e96*4, asuint(_e92));
        int _e103 = points_1[int(1)][int(1)].z;
        local_5 = uint(int(5));
        uint _e107 = local_5;
        out_.Store(_e107*4, asuint(_e103));
    }
    {
        original_2.x = int(1);
        original_2.y = int(2);
        original_2.z = int(3);
        original_2.w = int(4);
        int4 _e121 = original_2;
        points_2[0][0] = _e121;
        points_2[0][1] = ZeroValueint4();
        int4 _e126 = original_2;
        points_2[1][0] = _e126;
        points_2[1][1].x = int(5);
        points_2[1][1].y = ZeroValueint();
        points_2[1][1].z = ZeroValueint();
        points_2[1][1].w = ZeroValueint();
        int _e141 = points_2[int(0)][int(0)].w;
        local_6 = uint(int(6));
        uint _e145 = local_6;
        out_.Store(_e145*4, asuint(_e141));
        int _e152 = points_2[int(1)][int(1)].x;
        local_7 = uint(int(7));
        uint _e156 = local_7;
        out_.Store(_e156*4, asuint(_e152));
        int _e163 = points_2[int(1)][int(1)].w;
        local_8 = uint(int(8));
        uint _e167 = local_8;
        out_.Store(_e167*4, asuint(_e163));
    }
    {
        original_3.x = uint(int(1));
        original_3.y = uint(int(2));
        uint2 _e179 = original_3;
        points_3[0][0] = _e179;
        points_3[0][1] = ZeroValueuint2();
        uint2 _e184 = original_3;
        points_3[1][0] = _e184;
        points_3[1][1].x = uint(int(5));
        points_3[1][1].y = ZeroValueuint();
        uint _e196 = points_3[int(0)][int(0)].y;
        local_9 = uint(int(9));
        uint _e201 = local_9;
        out_.Store(_e201*4, asuint(int(_e196)));
        uint _e208 = points_3[int(1)][int(1)].x;
        local_10 = uint(int(10));
        uint _e213 = local_10;
        out_.Store(_e213*4, asuint(int(_e208)));
        uint _e220 = points_3[int(1)][int(1)].y;
        local_11 = uint(int(11));
        uint _e225 = local_11;
        out_.Store(_e225*4, asuint(int(_e220)));
    }
    {
        original_4.x = uint(int(1));
        original_4.y = uint(int(2));
        original_4.z = uint(int(3));
        uint3_ _e240 = original_4;
        points_4[0][0] = _e240;
        points_4[0][1] = ZeroValueuint3_();
        uint3_ _e245 = original_4;
        points_4[1][0] = _e245;
        points_4[1][1].x = uint(int(5));
        points_4[1][1].y = ZeroValueuint();
        points_4[1][1].z = ZeroValueuint();
        uint _e259 = points_4[int(0)][int(0)].z;
        local_12 = uint(int(12));
        uint _e264 = local_12;
        out_.Store(_e264*4, asuint(int(_e259)));
        uint _e271 = points_4[int(1)][int(1)].x;
        local_13 = uint(int(13));
        uint _e276 = local_13;
        out_.Store(_e276*4, asuint(int(_e271)));
        uint _e283 = points_4[int(1)][int(1)].z;
        local_14 = uint(int(14));
        uint _e288 = local_14;
        out_.Store(_e288*4, asuint(int(_e283)));
    }
    {
        original_5.x = uint(int(1));
        original_5.y = uint(int(2));
        original_5.z = uint(int(3));
        original_5.w = uint(int(4));
        uint4 _e306 = original_5;
        points_5[0][0] = _e306;
        points_5[0][1] = ZeroValueuint4();
        uint4 _e311 = original_5;
        points_5[1][0] = _e311;
        points_5[1][1].x = uint(int(5));
        points_5[1][1].y = ZeroValueuint();
        points_5[1][1].z = ZeroValueuint();
        points_5[1][1].w = ZeroValueuint();
        uint _e327 = points_5[int(0)][int(0)].w;
        local_15 = uint(int(15));
        uint _e332 = local_15;
        out_.Store(_e332*4, asuint(int(_e327)));
        uint _e339 = points_5[int(1)][int(1)].x;
        local_16 = uint(int(16));
        uint _e344 = local_16;
        out_.Store(_e344*4, asuint(int(_e339)));
        uint _e351 = points_5[int(1)][int(1)].w;
        local_17 = uint(int(17));
        uint _e356 = local_17;
        out_.Store(_e356*4, asuint(int(_e351)));
    }
    {
        original_6.x = float(int(1));
        original_6.y = float(int(2));
        float2 _e368 = original_6;
        points_6[0][0] = _e368;
        points_6[0][1] = ZeroValuefloat2();
        float2 _e373 = original_6;
        points_6[1][0] = _e373;
        points_6[1][1].x = float(int(5));
        points_6[1][1].y = ZeroValuefloat();
        float _e385 = points_6[int(0)][int(0)].y;
        local_18 = uint(int(18));
        uint _e390 = local_18;
        out_.Store(_e390*4, asuint(naga_f2i32(_e385)));
        float _e397 = points_6[int(1)][int(1)].x;
        local_19 = uint(int(19));
        uint _e402 = local_19;
        out_.Store(_e402*4, asuint(naga_f2i32(_e397)));
        float _e409 = points_6[int(1)][int(1)].y;
        local_20 = uint(int(20));
        uint _e414 = local_20;
        out_.Store(_e414*4, asuint(naga_f2i32(_e409)));
    }
    {
        original_7.x = float(int(1));
        original_7.y = float(int(2));
        original_7.z = float(int(3));
        float3_ _e429 = original_7;
        points_7[0][0] = _e429;
        points_7[0][1] = ZeroValuefloat3_();
        float3_ _e434 = original_7;
        points_7[1][0] = _e434;
        points_7[1][1].x = float(int(5));
        points_7[1][1].y = ZeroValuefloat();
        points_7[1][1].z = ZeroValuefloat();
        float _e448 = points_7[int(0)][int(0)].z;
        local_21 = uint(int(21));
        uint _e453 = local_21;
        out_.Store(_e453*4, asuint(naga_f2i32(_e448)));
        float _e460 = points_7[int(1)][int(1)].x;
        local_22 = uint(int(22));
        uint _e465 = local_22;
        out_.Store(_e465*4, asuint(naga_f2i32(_e460)));
        float _e472 = points_7[int(1)][int(1)].z;
        local_23 = uint(int(23));
        uint _e477 = local_23;
        out_.Store(_e477*4, asuint(naga_f2i32(_e472)));
    }
    {
        original_8.x = float(int(1));
        original_8.y = float(int(2));
        original_8.z = float(int(3));
        original_8.w = float(int(4));
        float4 _e495 = original_8;
        points_8[0][0] = _e495;
        points_8[0][1] = ZeroValuefloat4();
        float4 _e500 = original_8;
        points_8[1][0] = _e500;
        points_8[1][1].x = float(int(5));
        points_8[1][1].y = ZeroValuefloat();
        points_8[1][1].z = ZeroValuefloat();
        points_8[1][1].w = ZeroValuefloat();
        float _e516 = points_8[int(0)][int(0)].w;
        local_24 = uint(int(24));
        uint _e521 = local_24;
        out_.Store(_e521*4, asuint(naga_f2i32(_e516)));
        float _e528 = points_8[int(1)][int(1)].x;
        local_25 = uint(int(25));
        uint _e533 = local_25;
        out_.Store(_e533*4, asuint(naga_f2i32(_e528)));
        float _e540 = points_8[int(1)][int(1)].w;
        local_26 = uint(int(26));
        uint _e545 = local_26;
        out_.Store(_e545*4, asuint(naga_f2i32(_e540)));
    }
    changed[0][0] = int(1);
    local_27 = 1u;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    bool loop_init = true;
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        if (!loop_init) {
            uint _e558 = local_27;
            local_27 = (_e558 + 1u);
        }
        loop_init = false;
        uint _e553 = local_27;
        if ((_e553 >= 2u)) {
            break;
        }
        changed[0][min(uint(_e553), 1u)] = ZeroValueint();
    }
    changed[int(0)][int(1)] = int(9);
    changed[1][0] = int(2);
    changed[1][1] = int(3);
    local_28 = 0u;
    uint2 loop_bound_1 = uint2(4294967295u, 4294967295u);
    bool loop_init_1 = true;
    while(true) {
        if (all(loop_bound_1 == uint2(0u, 0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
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
        uint2 loop_bound_2 = uint2(4294967295u, 4294967295u);
        bool loop_init_2 = true;
        while(true) {
            if (all(loop_bound_2 == uint2(0u, 0u))) { break; }
            loop_bound_2 -= uint2(loop_bound_2.y == 0u, 1u);
            if (!loop_init_2) {
                uint _e585 = local_29;
                local_29 = (_e585 + 1u);
            }
            loop_init_2 = false;
            uint _e580 = local_29;
            if ((_e580 >= 3u)) {
                break;
            }
            nested_empty[min(uint(_e573), 1u)][min(uint(_e580), 2u)] = ZeroValueint();
        }
    }
    partial[0][0] = int(1);
    local_30 = 1u;
    uint2 loop_bound_3 = uint2(4294967295u, 4294967295u);
    bool loop_init_3 = true;
    while(true) {
        if (all(loop_bound_3 == uint2(0u, 0u))) { break; }
        loop_bound_3 -= uint2(loop_bound_3.y == 0u, 1u);
        if (!loop_init_3) {
            uint _e602 = local_30;
            local_30 = (_e602 + 1u);
        }
        loop_init_3 = false;
        uint _e597 = local_30;
        if ((_e597 >= 3u)) {
            break;
        }
        partial[0][min(uint(_e597), 2u)] = ZeroValueint();
    }
    local_31 = 1u;
    uint2 loop_bound_4 = uint2(4294967295u, 4294967295u);
    bool loop_init_4 = true;
    while(true) {
        if (all(loop_bound_4 == uint2(0u, 0u))) { break; }
        loop_bound_4 -= uint2(loop_bound_4.y == 0u, 1u);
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
        uint2 loop_bound_5 = uint2(4294967295u, 4294967295u);
        bool loop_init_5 = true;
        while(true) {
            if (all(loop_bound_5 == uint2(0u, 0u))) { break; }
            loop_bound_5 -= uint2(loop_bound_5.y == 0u, 1u);
            if (!loop_init_5) {
                uint _e618 = local_32;
                local_32 = (_e618 + 1u);
            }
            loop_init_5 = false;
            uint _e613 = local_32;
            if ((_e613 >= 3u)) {
                break;
            }
            partial[min(uint(_e607), 1u)][min(uint(_e613), 2u)] = ZeroValueint();
        }
    }
    volume[0][0][0] = int(1);
    local_33 = 1u;
    uint2 loop_bound_6 = uint2(4294967295u, 4294967295u);
    bool loop_init_6 = true;
    while(true) {
        if (all(loop_bound_6 == uint2(0u, 0u))) { break; }
        loop_bound_6 -= uint2(loop_bound_6.y == 0u, 1u);
        if (!loop_init_6) {
            uint _e636 = local_33;
            local_33 = (_e636 + 1u);
        }
        loop_init_6 = false;
        uint _e631 = local_33;
        if ((_e631 >= 3u)) {
            break;
        }
        volume[0][0][min(uint(_e631), 2u)] = ZeroValueint();
    }
    local_34 = 1u;
    uint2 loop_bound_7 = uint2(4294967295u, 4294967295u);
    bool loop_init_7 = true;
    while(true) {
        if (all(loop_bound_7 == uint2(0u, 0u))) { break; }
        loop_bound_7 -= uint2(loop_bound_7.y == 0u, 1u);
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
        uint2 loop_bound_8 = uint2(4294967295u, 4294967295u);
        bool loop_init_8 = true;
        while(true) {
            if (all(loop_bound_8 == uint2(0u, 0u))) { break; }
            loop_bound_8 -= uint2(loop_bound_8.y == 0u, 1u);
            if (!loop_init_8) {
                uint _e652 = local_35;
                local_35 = (_e652 + 1u);
            }
            loop_init_8 = false;
            uint _e647 = local_35;
            if ((_e647 >= 3u)) {
                break;
            }
            volume[0][min(uint(_e641), 1u)][min(uint(_e647), 2u)] = ZeroValueint();
        }
    }
    local_36 = 1u;
    uint2 loop_bound_9 = uint2(4294967295u, 4294967295u);
    bool loop_init_9 = true;
    while(true) {
        if (all(loop_bound_9 == uint2(0u, 0u))) { break; }
        loop_bound_9 -= uint2(loop_bound_9.y == 0u, 1u);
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
        uint2 loop_bound_10 = uint2(4294967295u, 4294967295u);
        bool loop_init_10 = true;
        while(true) {
            if (all(loop_bound_10 == uint2(0u, 0u))) { break; }
            loop_bound_10 -= uint2(loop_bound_10.y == 0u, 1u);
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
            uint2 loop_bound_11 = uint2(4294967295u, 4294967295u);
            bool loop_init_11 = true;
            while(true) {
                if (all(loop_bound_11 == uint2(0u, 0u))) { break; }
                loop_bound_11 -= uint2(loop_bound_11.y == 0u, 1u);
                if (!loop_init_11) {
                    uint _e677 = local_38;
                    local_38 = (_e677 + 1u);
                }
                loop_init_11 = false;
                uint _e672 = local_38;
                if ((_e672 >= 3u)) {
                    break;
                }
                volume[min(uint(_e660), 1u)][min(uint(_e666), 1u)][min(uint(_e672), 2u)] = ZeroValueint();
            }
        }
    }
    int _e690 = changed[int(0)][int(1)];
    shared_values[int(1)][int(2)] = _e690;
    int _e700 = changed[int(1)][int(0)];
    int _e705 = changed[int(1)][int(1)];
    shared_points[int(1)][int(0)] = Constructfloat3_(float(_e700), float(_e705), float(int(4)));
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    int _e725 = shared_values[int(1)][int(2)];
    int _e726 = nested_empty[int(1)][int(2)];
    int _e732 = partial[int(1)][int(2)];
    int _e740 = volume[int(1)][int(1)][int(2)];
    out_.Store(uint(int(27))*4, asuint(asint(asuint(asint(asuint(asint(asuint(_e725) + asuint(_e726))) + asuint(_e732))) + asuint(_e740))));
    float _e750 = shared_points[int(1)][int(0)].x;
    out_.Store(uint(int(28))*4, asuint(naga_f2i32(_e750)));
    float _e760 = shared_points[int(1)][int(0)].y;
    out_.Store(uint(int(29))*4, asuint(naga_f2i32(_e760)));
}
