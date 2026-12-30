struct int3_ {
    x: i32,
    y: i32,
    z: i32,
}

struct uint3_ {
    x: u32,
    y: u32,
    z: u32,
}

struct float3_ {
    x: f32,
    y: f32,
    z: f32,
}

@group(0) @binding(0)
var<storage, read_write> out: array<i32>;
var<workgroup> shared_values: array<array<i32, 3>, 2>;
var<workgroup> shared_points: array<array<float3_, 2>, 2>;

@compute @workgroup_size(1, 1, 1)
fn multidimensional_arrays() {
    var original: vec2<i32>;
    var points: array<array<vec2<i32>, 2>, 2>;
    var local: u32;
    var local_1: u32;
    var local_2: u32;
    var original_1: int3_;
    var points_1: array<array<int3_, 2>, 2>;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;
    var original_2: vec4<i32>;
    var points_2: array<array<vec4<i32>, 2>, 2>;
    var local_6: u32;
    var local_7: u32;
    var local_8: u32;
    var original_3: vec2<u32>;
    var points_3: array<array<vec2<u32>, 2>, 2>;
    var local_9: u32;
    var local_10: u32;
    var local_11: u32;
    var original_4: uint3_;
    var points_4: array<array<uint3_, 2>, 2>;
    var local_12: u32;
    var local_13: u32;
    var local_14: u32;
    var original_5: vec4<u32>;
    var points_5: array<array<vec4<u32>, 2>, 2>;
    var local_15: u32;
    var local_16: u32;
    var local_17: u32;
    var original_6: vec2<f32>;
    var points_6: array<array<vec2<f32>, 2>, 2>;
    var local_18: u32;
    var local_19: u32;
    var local_20: u32;
    var original_7: float3_;
    var points_7: array<array<float3_, 2>, 2>;
    var local_21: u32;
    var local_22: u32;
    var local_23: u32;
    var original_8: vec4<f32>;
    var points_8: array<array<vec4<f32>, 2>, 2>;
    var local_24: u32;
    var local_25: u32;
    var local_26: u32;
    var changed: array<array<i32, 2>, 2>;
    var local_27: u32;
    var nested_empty: array<array<i32, 3>, 2>;
    var local_28: u32;
    var local_29: u32;
    var partial: array<array<i32, 3>, 2>;
    var local_30: u32;
    var local_31: u32;
    var local_32: u32;
    var volume: array<array<array<i32, 3>, 2>, 2>;
    var local_33: u32;
    var local_34: u32;
    var local_35: u32;
    var local_36: u32;
    var local_37: u32;
    var local_38: u32;

    {
        original.x = 1i;
        original.y = 2i;
        let _e8 = original;
        points[0][0] = _e8;
        points[0][1] = vec2<i32>();
        let _e13 = original;
        points[1][0] = _e13;
        points[1][1].x = 5i;
        points[1][1].y = i32();
        let _e24 = points[0i][0i].y;
        local = u32(0i);
        let _e28 = local;
        out[_e28] = _e24;
        let _e36 = points[1i][1i].x;
        local_1 = u32(1i);
        let _e40 = local_1;
        out[_e40] = _e36;
        let _e47 = points[1i][1i].y;
        local_2 = u32(2i);
        let _e51 = local_2;
        out[_e51] = _e47;
    }
    {
        original_1.x = 1i;
        original_1.y = 2i;
        original_1.z = 3i;
        let _e63 = original_1;
        points_1[0][0] = _e63;
        points_1[0][1] = int3_();
        let _e68 = original_1;
        points_1[1][0] = _e68;
        points_1[1][1].x = 5i;
        points_1[1][1].y = i32();
        points_1[1][1].z = i32();
        let _e81 = points_1[0i][0i].z;
        local_3 = u32(3i);
        let _e85 = local_3;
        out[_e85] = _e81;
        let _e92 = points_1[1i][1i].x;
        local_4 = u32(4i);
        let _e96 = local_4;
        out[_e96] = _e92;
        let _e103 = points_1[1i][1i].z;
        local_5 = u32(5i);
        let _e107 = local_5;
        out[_e107] = _e103;
    }
    {
        original_2.x = 1i;
        original_2.y = 2i;
        original_2.z = 3i;
        original_2.w = 4i;
        let _e121 = original_2;
        points_2[0][0] = _e121;
        points_2[0][1] = vec4<i32>();
        let _e126 = original_2;
        points_2[1][0] = _e126;
        points_2[1][1].x = 5i;
        points_2[1][1].y = i32();
        points_2[1][1].z = i32();
        points_2[1][1].w = i32();
        let _e141 = points_2[0i][0i].w;
        local_6 = u32(6i);
        let _e145 = local_6;
        out[_e145] = _e141;
        let _e152 = points_2[1i][1i].x;
        local_7 = u32(7i);
        let _e156 = local_7;
        out[_e156] = _e152;
        let _e163 = points_2[1i][1i].w;
        local_8 = u32(8i);
        let _e167 = local_8;
        out[_e167] = _e163;
    }
    {
        original_3.x = u32(1i);
        original_3.y = u32(2i);
        let _e179 = original_3;
        points_3[0][0] = _e179;
        points_3[0][1] = vec2<u32>();
        let _e184 = original_3;
        points_3[1][0] = _e184;
        points_3[1][1].x = u32(5i);
        points_3[1][1].y = u32();
        let _e196 = points_3[0i][0i].y;
        local_9 = u32(9i);
        let _e201 = local_9;
        out[_e201] = i32(_e196);
        let _e208 = points_3[1i][1i].x;
        local_10 = u32(10i);
        let _e213 = local_10;
        out[_e213] = i32(_e208);
        let _e220 = points_3[1i][1i].y;
        local_11 = u32(11i);
        let _e225 = local_11;
        out[_e225] = i32(_e220);
    }
    {
        original_4.x = u32(1i);
        original_4.y = u32(2i);
        original_4.z = u32(3i);
        let _e240 = original_4;
        points_4[0][0] = _e240;
        points_4[0][1] = uint3_();
        let _e245 = original_4;
        points_4[1][0] = _e245;
        points_4[1][1].x = u32(5i);
        points_4[1][1].y = u32();
        points_4[1][1].z = u32();
        let _e259 = points_4[0i][0i].z;
        local_12 = u32(12i);
        let _e264 = local_12;
        out[_e264] = i32(_e259);
        let _e271 = points_4[1i][1i].x;
        local_13 = u32(13i);
        let _e276 = local_13;
        out[_e276] = i32(_e271);
        let _e283 = points_4[1i][1i].z;
        local_14 = u32(14i);
        let _e288 = local_14;
        out[_e288] = i32(_e283);
    }
    {
        original_5.x = u32(1i);
        original_5.y = u32(2i);
        original_5.z = u32(3i);
        original_5.w = u32(4i);
        let _e306 = original_5;
        points_5[0][0] = _e306;
        points_5[0][1] = vec4<u32>();
        let _e311 = original_5;
        points_5[1][0] = _e311;
        points_5[1][1].x = u32(5i);
        points_5[1][1].y = u32();
        points_5[1][1].z = u32();
        points_5[1][1].w = u32();
        let _e327 = points_5[0i][0i].w;
        local_15 = u32(15i);
        let _e332 = local_15;
        out[_e332] = i32(_e327);
        let _e339 = points_5[1i][1i].x;
        local_16 = u32(16i);
        let _e344 = local_16;
        out[_e344] = i32(_e339);
        let _e351 = points_5[1i][1i].w;
        local_17 = u32(17i);
        let _e356 = local_17;
        out[_e356] = i32(_e351);
    }
    {
        original_6.x = f32(1i);
        original_6.y = f32(2i);
        let _e368 = original_6;
        points_6[0][0] = _e368;
        points_6[0][1] = vec2<f32>();
        let _e373 = original_6;
        points_6[1][0] = _e373;
        points_6[1][1].x = f32(5i);
        points_6[1][1].y = f32();
        let _e385 = points_6[0i][0i].y;
        local_18 = u32(18i);
        let _e390 = local_18;
        out[_e390] = i32(_e385);
        let _e397 = points_6[1i][1i].x;
        local_19 = u32(19i);
        let _e402 = local_19;
        out[_e402] = i32(_e397);
        let _e409 = points_6[1i][1i].y;
        local_20 = u32(20i);
        let _e414 = local_20;
        out[_e414] = i32(_e409);
    }
    {
        original_7.x = f32(1i);
        original_7.y = f32(2i);
        original_7.z = f32(3i);
        let _e429 = original_7;
        points_7[0][0] = _e429;
        points_7[0][1] = float3_();
        let _e434 = original_7;
        points_7[1][0] = _e434;
        points_7[1][1].x = f32(5i);
        points_7[1][1].y = f32();
        points_7[1][1].z = f32();
        let _e448 = points_7[0i][0i].z;
        local_21 = u32(21i);
        let _e453 = local_21;
        out[_e453] = i32(_e448);
        let _e460 = points_7[1i][1i].x;
        local_22 = u32(22i);
        let _e465 = local_22;
        out[_e465] = i32(_e460);
        let _e472 = points_7[1i][1i].z;
        local_23 = u32(23i);
        let _e477 = local_23;
        out[_e477] = i32(_e472);
    }
    {
        original_8.x = f32(1i);
        original_8.y = f32(2i);
        original_8.z = f32(3i);
        original_8.w = f32(4i);
        let _e495 = original_8;
        points_8[0][0] = _e495;
        points_8[0][1] = vec4<f32>();
        let _e500 = original_8;
        points_8[1][0] = _e500;
        points_8[1][1].x = f32(5i);
        points_8[1][1].y = f32();
        points_8[1][1].z = f32();
        points_8[1][1].w = f32();
        let _e516 = points_8[0i][0i].w;
        local_24 = u32(24i);
        let _e521 = local_24;
        out[_e521] = i32(_e516);
        let _e528 = points_8[1i][1i].x;
        local_25 = u32(25i);
        let _e533 = local_25;
        out[_e533] = i32(_e528);
        let _e540 = points_8[1i][1i].w;
        local_26 = u32(26i);
        let _e545 = local_26;
        out[_e545] = i32(_e540);
    }
    changed[0][0] = 1i;
    local_27 = 1u;
    loop {
        let _e553 = local_27;
        if (_e553 >= 2u) {
            break;
        }
        changed[0][_e553] = i32();
        continuing {
            let _e558 = local_27;
            local_27 = (_e558 + 1u);
        }
    }
    changed[0i][1i] = 9i;
    changed[1][0] = 2i;
    changed[1][1] = 3i;
    local_28 = 0u;
    loop {
        let _e573 = local_28;
        if (_e573 >= 2u) {
            break;
        }
        local_29 = 0u;
        loop {
            let _e580 = local_29;
            if (_e580 >= 3u) {
                break;
            }
            nested_empty[_e573][_e580] = i32();
            continuing {
                let _e585 = local_29;
                local_29 = (_e585 + 1u);
            }
        }
        continuing {
            let _e588 = local_28;
            local_28 = (_e588 + 1u);
        }
    }
    partial[0][0] = 1i;
    local_30 = 1u;
    loop {
        let _e597 = local_30;
        if (_e597 >= 3u) {
            break;
        }
        partial[0][_e597] = i32();
        continuing {
            let _e602 = local_30;
            local_30 = (_e602 + 1u);
        }
    }
    local_31 = 1u;
    loop {
        let _e607 = local_31;
        if (_e607 >= 2u) {
            break;
        }
        local_32 = 0u;
        loop {
            let _e613 = local_32;
            if (_e613 >= 3u) {
                break;
            }
            partial[_e607][_e613] = i32();
            continuing {
                let _e618 = local_32;
                local_32 = (_e618 + 1u);
            }
        }
        continuing {
            let _e621 = local_31;
            local_31 = (_e621 + 1u);
        }
    }
    volume[0][0][0] = 1i;
    local_33 = 1u;
    loop {
        let _e631 = local_33;
        if (_e631 >= 3u) {
            break;
        }
        volume[0][0][_e631] = i32();
        continuing {
            let _e636 = local_33;
            local_33 = (_e636 + 1u);
        }
    }
    local_34 = 1u;
    loop {
        let _e641 = local_34;
        if (_e641 >= 2u) {
            break;
        }
        local_35 = 0u;
        loop {
            let _e647 = local_35;
            if (_e647 >= 3u) {
                break;
            }
            volume[0][_e641][_e647] = i32();
            continuing {
                let _e652 = local_35;
                local_35 = (_e652 + 1u);
            }
        }
        continuing {
            let _e655 = local_34;
            local_34 = (_e655 + 1u);
        }
    }
    local_36 = 1u;
    loop {
        let _e660 = local_36;
        if (_e660 >= 2u) {
            break;
        }
        local_37 = 0u;
        loop {
            let _e666 = local_37;
            if (_e666 >= 2u) {
                break;
            }
            local_38 = 0u;
            loop {
                let _e672 = local_38;
                if (_e672 >= 3u) {
                    break;
                }
                volume[_e660][_e666][_e672] = i32();
                continuing {
                    let _e677 = local_38;
                    local_38 = (_e677 + 1u);
                }
            }
            continuing {
                let _e680 = local_37;
                local_37 = (_e680 + 1u);
            }
        }
        continuing {
            let _e683 = local_36;
            local_36 = (_e683 + 1u);
        }
    }
    let _e690 = changed[0i][1i];
    shared_values[1i][2i] = _e690;
    let _e700 = changed[1i][0i];
    let _e705 = changed[1i][1i];
    shared_points[1i][0i] = float3_(f32(_e700), f32(_e705), f32(4i));
    storageBarrier();
    workgroupBarrier();
    let _e725 = shared_values[1i][2i];
    let _e726 = nested_empty[1i][2i];
    let _e732 = partial[1i][2i];
    let _e740 = volume[1i][1i][2i];
    out[u32(27i)] = (((_e725 + _e726) + _e732) + _e740);
    let _e750 = shared_points[1i][0i].x;
    out[u32(28i)] = i32(_e750);
    let _e760 = shared_points[1i][0i].y;
    out[u32(29i)] = i32(_e760);
}
