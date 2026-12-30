struct type_3 {
    value: u32,
}

@group(0) @binding(0)
var<storage, read_write> out: array<i32>;
@group(0) @binding(1)
var<storage> input_a: array<i32>;
@group(0) @binding(2)
var<storage> input_b: array<i32>;
@group(0) @binding(3)
var<uniform> n: type_3;
var<workgroup> shared_values: array<i32, 64>;

fn shifted(value_1: i32) -> i32 {
    return (value_1 + 10i);
}

fn discard_(value_2: i32) {
    var value_3: i32;

    value_3 = value_2;
    let _e3 = value_3;
    value_3 = (_e3 + 1i);
    return;
}

fn pair(x: i32, y: i32) -> i32 {
    return ((x * 10i) + y);
}

@compute @workgroup_size(64, 1, 1)
fn conditionals(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var base: u32;
    var choose_a: bool;
    var local: i32;
    var a: i32;
    var b: i32;
    var local_1: i32;
    var index_a: i32;
    var index_b: i32;
    var local_2: u32;
    var local_3: u32;
    var local_4: i32;
    var local_5: i32;
    var c: i32;
    var local_6: i32;
    var condition: i32;
    var lane: u32;
    var local_value: i32;
    var local_7: f32;
    var local_8: u32;
    var local_9: bool;
    var local_10: i32;
    var local_11: u32;
    var shift_value: i32;
    var local_12: i32;
    var value: i32;
    var other: i32;
    var local_13: i32;
    var count: i32;
    var left: i32;
    var right: i32;

    let n_1 = n.value;
    let i = ((blockIdx.x * 64u) + threadIdx.x);
    if (i < n_1) {
        base = (i * 25u);
        choose_a = ((i % 2u) == 0u);
        let _e19 = choose_a;
        if _e19 {
            let _e22 = input_a[i];
            local = _e22;
        } else {
            let _e26 = input_b[i];
            local = _e26;
        }
        let _e29 = local;
        let _e30 = base;
        out[_e30] = _e29;
        a = 3i;
        b = 5i;
        let _e37 = choose_a;
        if _e37 {
            let _e38 = a;
            a = (_e38 + 1i);
            let _e41 = shifted(_e38);
            local_1 = _e41;
        } else {
            let _e43 = b;
            b = (_e43 + 1i);
            let _e46 = shifted(_e43);
            local_1 = _e46;
        }
        let _e49 = local_1;
        let _e50 = base;
        out[u32((_e50 + 1u))] = _e49;
        let _e55 = a;
        let _e58 = b;
        let _e60 = base;
        out[u32((_e60 + 2u))] = ((_e55 * 10i) + _e58);
        let _e65 = choose_a;
        if _e65 {
            let _e66 = a;
            a = (_e66 + 1i);
            discard_(_e66);
        } else {
            let _e69 = b;
            b = (_e69 + 1i);
            discard_(_e69);
        }
        let _e72 = a;
        let _e75 = b;
        let _e77 = base;
        out[u32((_e77 + 3u))] = ((_e72 * 10i) + _e75);
        index_a = 0i;
        index_b = 0i;
        let _e86 = choose_a;
        if _e86 {
            let _e87 = index_a;
            index_a = (_e87 + 1i);
            local_2 = u32(_e87);
        } else {
            let _e92 = index_b;
            index_b = (_e92 + 1i);
            local_3 = u32(_e92);
        }
        let _e97 = index_a;
        let _e100 = index_b;
        let _e102 = base;
        out[u32((_e102 + 4u))] = ((_e97 * 10i) + _e100);
        a = 3i;
        b = 5i;
        let _e109 = choose_a;
        if _e109 {
            a = 7i;
        } else {
            b = 7i;
        }
        let _e112 = a;
        let _e115 = b;
        let _e117 = base;
        out[u32((_e117 + 5u))] = ((_e112 * 10i) + _e115);
        let _e122 = choose_a;
        if _e122 {
            let _e123 = a;
            a = (_e123 + 2i);
        } else {
            let _e126 = b;
            b = (_e126 + 2i);
        }
        let _e129 = a;
        let _e132 = b;
        let _e134 = base;
        out[u32((_e134 + 6u))] = ((_e129 * 10i) + _e132);
        let _e139 = choose_a;
        if _e139 {
            let _e140 = a;
            a = (_e140 + 1i);
            let _e143 = a;
            local_4 = _e143;
        } else {
            let _e145 = b;
            b = (_e145 + 1i);
            let _e148 = b;
            local_4 = _e148;
        }
        let _e151 = local_4;
        let _e152 = base;
        out[u32((_e152 + 7u))] = _e151;
        let _e157 = choose_a;
        if _e157 {
            let _e158 = a;
            a = (_e158 + 1i);
            local_5 = _e158;
        } else {
            let _e162 = b;
            b = (_e162 + 1i);
            local_5 = _e162;
        }
        let _e167 = local_5;
        let _e168 = base;
        out[u32((_e168 + 8u))] = _e167;
        let _e173 = a;
        let _e176 = b;
        let _e178 = base;
        out[u32((_e178 + 9u))] = ((_e173 * 100i) + _e176);
        let _e183 = choose_a;
        c = i32(_e183);
        b = 7i;
        let _e187 = c;
        if (_e187 != 0i) {
            c = 0i;
            let _e191 = c;
            c = (_e191 + 1i);
            local_6 = _e191;
        } else {
            b = 0i;
            let _e196 = b;
            b = (_e196 + 1i);
            local_6 = _e196;
        }
        let _e201 = local_6;
        let _e202 = base;
        out[u32((_e202 + 10u))] = _e201;
        let _e207 = c;
        let _e210 = b;
        let _e212 = base;
        out[u32((_e212 + 11u))] = ((_e207 * 10i) + _e210);
        condition = 0i;
        a = 2i;
        b = 4i;
        condition = 1i;
        let _e222 = condition;
        let _e223 = condition;
        if (_e223 != 0i) {
            a = _e222;
        } else {
            b = _e222;
        }
        let _e226 = a;
        let _e229 = b;
        let _e231 = base;
        out[u32((_e231 + 12u))] = ((_e226 * 10i) + _e229);
        a = 2i;
        b = 4i;
        c = 6i;
        let _e239 = choose_a;
        if _e239 {
            if ((i % 4u) == 0u) {
                let _e244 = a;
                a = (_e244 + 3i);
            } else {
                let _e247 = b;
                b = (_e247 + 3i);
            }
        } else {
            let _e250 = c;
            c = (_e250 + 3i);
        }
        let _e253 = a;
        let _e256 = b;
        let _e260 = c;
        let _e262 = base;
        out[u32((_e262 + 13u))] = (((_e253 * 100i) + (_e256 * 10i)) + _e260);
        lane = threadIdx.x;
        let _e269 = lane;
        shared_values[_e269] = 20i;
        local_value = 10i;
        let _e275 = choose_a;
        if _e275 {
            let _e276 = local_value;
            local_value = (_e276 + 5i);
        } else {
            let _e279 = lane;
            let _e281 = shared_values[_e279];
            shared_values[_e279] = (_e281 + 5i);
        }
        let _e284 = local_value;
        let _e287 = lane;
        let _e289 = shared_values[_e287];
        let _e291 = base;
        out[u32((_e291 + 14u))] = ((_e284 * 100i) + _e289);
        let _e296 = choose_a;
        if _e296 {
            let _e297 = lane;
            shared_values[_e297] = 30i;
        } else {
            let _e300 = base;
            out[u32((_e300 + 15u))] = 30i;
        }
        let _e306 = lane;
        let _e308 = shared_values[_e306];
        let _e309 = base;
        out[u32((_e309 + 16u))] = _e308;
        let _e314 = choose_a;
        if _e314 {
            local_7 = 1.5f;
        } else {
            local_7 = f32(3i);
        }
        let _e321 = local_7;
        let _e322 = base;
        out[u32((_e322 + 17u))] = i32(_e321);
        let _e328 = choose_a;
        if _e328 {
            local_8 = u32(-(1i));
        } else {
            local_8 = 2u;
        }
        let _e336 = local_8;
        let _e337 = base;
        out[u32((_e337 + 18u))] = i32(_e336);
        let _e343 = choose_a;
        if _e343 {
            local_9 = true;
        } else {
            local_9 = false;
        }
        let _e349 = local_9;
        let _e350 = base;
        out[u32((_e350 + 19u))] = i32(_e349);
        let _e356 = choose_a;
        if _e356 {
            local_10 = i32(true);
        } else {
            local_10 = 2i;
        }
        let _e363 = local_10;
        let _e364 = base;
        out[u32((_e364 + 20u))] = _e363;
        let _e369 = choose_a;
        if _e369 {
            local_11 = 4u;
        } else {
            local_11 = 8u;
        }
        let _e375 = local_11;
        let _e376 = base;
        out[u32((_e376 + 21u))] = i32(_e375);
        a = 3i;
        shift_value = 2i;
        let _e385 = choose_a;
        if _e385 {
            let _e386 = shift_value;
            local_12 = _e386;
        } else {
            let _e388 = a;
            local_12 = _e388;
        }
        let _e391 = local_12;
        shift_value = 1i;
        let _e393 = shift_value;
        let _e396 = base;
        out[u32((_e396 + 22u))] = (_e391 << u32(_e393));
        value = 3i;
        other = 7i;
        let _e405 = choose_a;
        if _e405 {
            let _e406 = value;
            local_13 = _e406;
        } else {
            let _e408 = other;
            local_13 = _e408;
        }
        let _e411 = local_13;
        let _e412 = value;
        value = (_e412 + 1i);
        let _e415 = pair(_e411, _e412);
        let _e416 = base;
        out[u32((_e416 + 23u))] = _e415;
        count = 0i;
        left = 0i;
        right = 0i;
        {
            loop {
                let _e427 = count;
                if (_e427 < 3i) {
                } else {
                    break;
                }
                let _e430 = count;
                count = (_e430 + 1i);
                let _e433 = count;
                if (_e433 == 2i) {
                    continue;
                }
                continuing {
                    let _e436 = choose_a;
                    if _e436 {
                        let _e437 = left;
                        left = (_e437 + 1i);
                    } else {
                        let _e440 = right;
                        right = (_e440 + 1i);
                    }
                }
            }
        }
        let _e443 = left;
        let _e446 = right;
        let _e450 = count;
        let _e452 = base;
        out[u32((_e452 + 24u))] = (((_e443 * 100i) + (_e446 * 10i)) + _e450);
    }
}
