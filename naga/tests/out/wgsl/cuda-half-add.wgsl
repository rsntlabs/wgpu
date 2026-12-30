@group(0) @binding(0)
var<storage, read_write> output: array<u32>;
@group(0) @binding(1)
var<storage> input: array<u32>;

@compute @workgroup_size(4, 1, 1)
fn half_add(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var row: u32;
    var a: u32;
    var b: u32;
    var base: u32;
    var value: u32;
    var local: u32;
    var local_1: bool;
    var local_2: bool;
    var index: u32;
    var scale: u32;
    var scale_1: u32;
    var scale_2: u32;
    var scale_3: u32;
    var scale_4: u32;
    var scale_5: u32;
    var scale_6: u32;
    var scale_7: u32;

    let lane = threadIdx.x;
    let count = input[u32(0i)];
    {
        row = lane;
        loop {
            let _e8 = row;
            if (_e8 < count) {
            } else {
                break;
            }
            let _e10 = row;
            let _e17 = input[u32((1u + (_e10 * 2u)))];
            a = _e17;
            let _e19 = row;
            let _e26 = input[u32((2u + (_e19 * 2u)))];
            b = _e26;
            let _e28 = row;
            base = (4u + (_e28 * 4u));
            let _e34 = a;
            let _e35 = i32(_e34);
            let _e36 = b;
            let _e37 = i32(_e36);
            let _e44 = base;
            output[_e44] = u32(((_e35 & _e37) + ((_e35 ^ _e37) >> 1u)));
            let _e47 = a;
            let _e48 = i32(_e47);
            let _e49 = b;
            let _e50 = i32(_e49);
            let _e57 = base;
            output[u32((_e57 + 1u))] = u32(((_e48 | _e50) - ((_e48 ^ _e50) >> 1u)));
            let _e62 = a;
            let _e63 = b;
            let _e69 = base;
            output[u32((_e69 + 2u))] = ((_e62 & _e63) + ((_e62 ^ _e63) >> 1u));
            let _e74 = a;
            let _e75 = b;
            let _e81 = base;
            output[u32((_e81 + 3u))] = ((_e74 | _e75) - ((_e74 ^ _e75) >> 1u));
            continuing {
                let _e86 = row;
                row = (_e86 + 4u);
            }
        }
    }
    let base_1 = ((4u + (count * 4u)) + (lane * 10u));
    value = 1u;
    scale = u32();
    scale = 3u;
    let _e102 = value;
    value = (_e102 + u32(1i));
    let _e106 = scale;
    let _e108 = i32((_e102 * _e106));
    scale_1 = u32();
    scale_1 = 5u;
    let _e113 = value;
    value = (_e113 + u32(1i));
    let _e117 = scale_1;
    let _e119 = i32((_e113 * _e117));
    output[base_1] = u32(((_e108 & _e119) + ((_e108 ^ _e119) >> 1u)));
    scale_2 = u32();
    scale_2 = 3u;
    let _e132 = value;
    value = (_e132 + u32(1i));
    let _e136 = scale_2;
    let _e138 = i32((_e132 * _e136));
    scale_3 = u32();
    scale_3 = 5u;
    let _e143 = value;
    value = (_e143 + u32(1i));
    let _e147 = scale_3;
    let _e149 = i32((_e143 * _e147));
    output[u32((base_1 + 1u))] = u32(((_e138 | _e149) - ((_e138 ^ _e149) >> 1u)));
    scale_4 = u32();
    scale_4 = 3u;
    let _e164 = value;
    value = (_e164 + u32(1i));
    let _e168 = scale_4;
    let _e169 = (_e164 * _e168);
    scale_5 = u32();
    scale_5 = 5u;
    let _e174 = value;
    value = (_e174 + u32(1i));
    let _e178 = scale_5;
    let _e179 = (_e174 * _e178);
    output[u32((base_1 + 2u))] = ((_e169 & _e179) + ((_e169 ^ _e179) >> 1u));
    scale_6 = u32();
    scale_6 = 3u;
    let _e193 = value;
    value = (_e193 + u32(1i));
    let _e197 = scale_6;
    let _e198 = (_e193 * _e197);
    scale_7 = u32();
    scale_7 = 5u;
    let _e203 = value;
    value = (_e203 + u32(1i));
    let _e207 = scale_7;
    let _e208 = (_e203 * _e207);
    output[u32((base_1 + 3u))] = ((_e198 | _e208) - ((_e198 ^ _e208) >> 1u));
    if ((lane & 1u) == 0u) {
        let _e222 = value;
        value = (_e222 + u32(1i));
        let _e226 = value;
        value = (_e226 + u32(1i));
        local = ((_e222 & _e226) + ((_e222 ^ _e226) >> 1u));
    } else {
        local = 0u;
    }
    let _e238 = value;
    output[u32((base_1 + 4u))] = _e238;
    local_1 = false;
    if false {
        let _e245 = value;
        value = (_e245 + u32(1i));
        let _e249 = i32(_e245);
        let _e250 = value;
        value = (_e250 + u32(1i));
        let _e254 = i32(_e250);
        local_1 = (((_e249 & _e254) + ((_e249 ^ _e254) >> 1u)) != 0i);
    }
    local_2 = true;
    if true {
    } else {
        let _e264 = value;
        value = (_e264 + u32(1i));
        let _e268 = value;
        value = (_e268 + u32(1i));
        local_2 = (((_e264 | _e268) - ((_e264 ^ _e268) >> 1u)) != 0u);
    }
    let _e279 = value;
    value = (_e279 + u32(1i));
    let _e283 = value;
    value = (_e283 + u32(1i));
    let _e287 = value;
    output[u32((base_1 + 5u))] = _e287;
    index = 1u;
    let _e294 = index;
    index = (_e294 + u32(1i));
    let _e299 = input[_e294];
    let _e300 = index;
    index = (_e300 + u32(1i));
    let _e305 = input[_e300];
    output[u32((base_1 + 6u))] = ((_e299 & _e305) + ((_e299 ^ _e305) >> 1u));
    let _e315 = index;
    output[u32((base_1 + 7u))] = _e315;
    let _e321 = -(1i);
    output[u32((base_1 + 8u))] = u32(((_e321 & 0i) + ((_e321 ^ 0i) >> 1u)));
    let _e334 = -(1i);
    output[u32((base_1 + 9u))] = u32(((_e334 | 0i) - ((_e334 ^ 0i) >> 1u)));
}
