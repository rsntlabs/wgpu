struct float3_ {
    x: f32,
    y: f32,
    z: f32,
}

@group(0) @binding(0)
var<storage> input: array<float3_>;
@group(0) @binding(1)
var<storage, read_write> output: array<float3_>;

fn shift(value: float3_) -> float3_ {
    var value_1: float3_;

    value_1 = value;
    let _e4 = value_1.x;
    value_1.x = (_e4 + 1f);
    let _e9 = value_1.y;
    let _e10 = value_1.z;
    value_1.z = (_e9 + _e10);
    let _e12 = value_1;
    return _e12;
}

fn pair(value_2: float3_, digit: i32) -> f32 {
    var value_3: float3_;

    value_3 = value_2;
    let _e4 = value_3.x;
    return ((_e4 * 10f) + f32(digit));
}

@compute @workgroup_size(1, 1, 1)
fn vector_resources() {
    var i: i32;
    var copied: float3_;
    var index: i32;
    var choose_first: bool;
    var local: u32;
    var local_1: u32;
    var local_2: u32;
    var local_3: u32;
    var local_4: f32;
    var local_5: u32;
    var local_6: u32;
    var local_7: f32;
    var local_8: float3_;
    var pick_local: bool;
    var local_9: u32;
    var snapshot: float3_;

    {
        i = 0i;
        loop {
            let _e2 = i;
            if (_e2 < 3i) {
            } else {
                break;
            }
            let _e5 = i;
            let _e9 = input[u32(_e5)];
            copied = _e9;
            let _e11 = copied;
            let _e12 = shift(_e11);
            let _e13 = i;
            output[u32(_e13)] = _e12;
            continuing {
                let _e17 = i;
                i = (_e17 + 1i);
            }
        }
    }
    let _e24 = input[u32(0i)];
    output[u32(3i)] = _e24;
    let _e32 = input[u32(1i)];
    let _e33 = shift(_e32);
    output[u32(3i)].y = _e33.x;
    index = 0i;
    index = 1i;
    let _e46 = input[u32(2i)].x;
    let _e47 = index;
    index = (_e47 + 1i);
    output[u32(_e47)].x = _e46;
    let _e53 = index;
    let _e58 = input[u32(0i)].x;
    let _e63 = input[u32(1i)].x;
    output[u32(4i)] = float3_(f32(_e53), _e58, _e63);
    choose_first = true;
    let _e71 = choose_first;
    if _e71 {
        local = u32(0i);
        let _e75 = local;
        let _e78 = output[_e75].y;
        output[_e75].y = (_e78 + 2f);
    } else {
        local_1 = u32(2i);
        let _e86 = local_1;
        let _e89 = output[_e86].y;
        output[_e86].y = (_e89 + 2f);
    }
    let _e94 = choose_first;
    if _e94 {
        local_2 = u32(0i);
        let _e98 = local_2;
        let _e101 = output[_e98].z;
        output[_e98].z = (_e101 + f32(1i));
        local_4 = _e101;
    } else {
        local_3 = u32(2i);
        let _e111 = local_3;
        let _e114 = output[_e111].z;
        output[_e111].z = (_e114 + f32(1i));
        local_4 = _e114;
    }
    let _e122 = local_4;
    output[u32(4i)].x = _e122;
    let _e127 = index;
    output[u32(4i)].z = f32(_e127);
    let _e136 = input[u32(1i)];
    let _e137 = choose_first;
    if _e137 {
        local_5 = u32(0i);
        let _e141 = local_5;
        output[_e141] = _e136;
        let _e143 = local_5;
        let _e146 = output[_e143].x;
        output[_e143].x = (_e146 + f32(1i));
        local_7 = _e146;
    } else {
        local_6 = u32(2i);
        let _e156 = local_6;
        output[_e156] = _e136;
        let _e158 = local_6;
        let _e161 = output[_e158].x;
        output[_e158].x = (_e161 + f32(1i));
        local_7 = _e161;
    }
    let _e171 = output[u32(0i)];
    output[u32(5i)] = _e171;
    local_8 = float3_(f32(20i), f32(30i), f32(40i));
    pick_local = false;
    pick_local = true;
    let _e186 = pick_local;
    if _e186 {
        local_8.z = 7f;
    } else {
        local_9 = u32(1i);
        let _e192 = local_9;
        output[_e192].z = 7f;
    }
    let _e196 = local_8;
    output[u32(6i)] = _e196;
    let _e204 = output[u32(1i)].z;
    output[u32(6i)].x = _e204;
    let _e213 = output[u32(0i)].x;
    let _e218 = output[u32(1i)].x;
    let _e223 = output[u32(2i)].x;
    output[u32(7i)] = float3_(_e213, _e218, _e223);
    let _e231 = input[u32(0i)];
    snapshot = _e231;
    let _e233 = snapshot;
    snapshot.x = 9f;
    let _e237 = pair(_e233, 4i);
    let _e239 = snapshot.x;
    let _e244 = input[u32(2i)].z;
    output[u32(8i)] = float3_(_e237, _e239, _e244);
}
