struct type_2 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_2;

@compute @workgroup_size(4, 1, 1)
fn conditional_array_runtime(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var flag: bool;
    var a: array<u32, 4>;
    var b: array<u32, 4>;
    var c: u32;
    var local: u32;
    var i: u32;
    var local_1: u32;
    var next: u32;
    var local_2: u32;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;
    var local_6: u32;
    var local_7: u32;
    var local_8: u32;
    var local_9: u32;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let _e13 = input[lane];
    let seed = ((_e13 & 1u) != 0u);
    flag = seed;
    a[0] = 10u;
    a[1] = 11u;
    a[2] = 12u;
    a[3] = 13u;
    b[0] = 20u;
    b[1] = 21u;
    b[2] = 22u;
    b[3] = 23u;
    c = 0u;
    let _e39 = flag;
    if _e39 {
        let _e40 = c;
        c = (_e40 + u32(1i));
        local = 4u;
    } else {
        let _e46 = c;
        c = (_e46 + 2u);
        local = 5u;
    }
    let _e51 = c;
    c = (_e51 + u32(1i));
    let _e56 = local;
    switch _e56 {
        case 4u: {
            local_4 = 4u;
        }
        default: {
            local_4 = 5u;
        }
    }
    let _e62 = local_4;
    switch _e62 {
        case 4u: {
            let _e64 = a[_e51];
            local_5 = _e64;
        }
        default: {
            let _e67 = b[_e51];
            local_5 = _e67;
        }
    }
    let got = local_5;
    let base = (4u + (lane * 20u));
    output[base] = got;
    let _e77 = c;
    output[u32((base + 1u))] = _e77;
    i = 0u;
    let _e84 = flag;
    if _e84 {
        local_1 = 4u;
    } else {
        local_1 = 5u;
    }
    let _e89 = i;
    i = (_e89 + u32(1i));
    let _e93 = i;
    output[u32((base + 17u))] = _e93;
    let _e98 = flag;
    flag = !(_e98);
    i = 3u;
    let _e102 = (70u + lane);
    let _e104 = local_1;
    switch _e104 {
        case 4u: {
            local_6 = 4u;
        }
        default: {
            local_6 = 5u;
        }
    }
    let _e110 = local_6;
    switch _e110 {
        case 4u: {
            a[_e89] = _e102;
        }
        default: {
            b[_e89] = _e102;
        }
    }
    let _e115 = a[0i];
    output[u32((base + 2u))] = _e115;
    let _e122 = b[0i];
    output[u32((base + 3u))] = _e122;
    let _e127 = i;
    output[u32((base + 4u))] = _e127;
    flag = seed;
    next = 1u;
    let _e134 = flag;
    if _e134 {
        local_2 = 4u;
    } else {
        local_2 = 5u;
    }
    let _e139 = flag;
    flag = !(_e139);
    let _e141 = next;
    next = (_e141 + u32(1i));
    let _e146 = local_2;
    switch _e146 {
        case 4u: {
            local_7 = 4u;
        }
        default: {
            local_7 = 5u;
        }
    }
    let _e152 = local_7;
    switch _e152 {
        case 4u: {
            let _e154 = a[_e141];
            local_8 = _e154;
        }
        default: {
            let _e157 = b[_e141];
            local_8 = _e157;
        }
    }
    let _e160 = local_8;
    let _e162 = (_e160 + 5u);
    let _e163 = local_7;
    switch _e163 {
        case 4u: {
            a[_e141] = _e162;
        }
        default: {
            b[_e141] = _e162;
        }
    }
    let _e166 = next;
    output[u32((base + 18u))] = _e166;
    let _e171 = flag;
    output[u32((base + 5u))] = u32(_e171);
    let _e179 = a[1i];
    output[u32((base + 6u))] = _e179;
    let _e186 = b[1i];
    output[u32((base + 7u))] = _e186;
    flag = seed;
    c = 0u;
    let _e193 = (90u + lane);
    let _e194 = flag;
    if _e194 {
        let _e195 = c;
        c = (_e195 + u32(1i));
        local_3 = 4u;
    } else {
        let _e201 = c;
        c = (_e201 + 2u);
        local_3 = 5u;
    }
    let _e206 = c;
    c = (_e206 + u32(1i));
    let _e211 = local_3;
    switch _e211 {
        case 4u: {
            local_9 = 4u;
        }
        default: {
            local_9 = 5u;
        }
    }
    let _e217 = local_9;
    switch _e217 {
        case 4u: {
            a[_e206] = _e193;
        }
        default: {
            b[_e206] = _e193;
        }
    }
    let _e220 = c;
    output[u32((base + 8u))] = _e220;
    let _e227 = a[0i];
    output[u32((base + 9u))] = _e227;
    let _e234 = a[1i];
    output[u32((base + 10u))] = _e234;
    let _e241 = a[2i];
    output[u32((base + 11u))] = _e241;
    let _e248 = a[3i];
    output[u32((base + 12u))] = _e248;
    let _e255 = b[0i];
    output[u32((base + 13u))] = _e255;
    let _e262 = b[1i];
    output[u32((base + 14u))] = _e262;
    let _e269 = b[2i];
    output[u32((base + 15u))] = _e269;
    let _e276 = b[3i];
    output[u32((base + 16u))] = _e276;
}
