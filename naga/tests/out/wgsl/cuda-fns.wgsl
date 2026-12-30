@group(0) @binding(0)
var<storage, read_write> output: array<u32>;
@group(0) @binding(1)
var<storage> input: array<u32>;
var<workgroup> shared_values: array<u32, 4>;

fn gen__naga_fns(mask: u32, base: u32, offset: i32) -> u32 {
    var position: i32;
    var remaining: i32;

    if (base > 31u) {
        return 4294967295u;
    }
    let _e8 = (base & 31u);
    if (offset == 0i) {
        return select(4294967295u, base, (((mask >> _e8) & 1u) != 0u));
    }
    let _e18 = select(-1i, 1i, (offset > 0i));
    position = i32(_e8);
    remaining = offset;
    loop {
        let _e23 = position;
        if ((_e23 < 0i) || (_e23 > 31i)) {
            break;
        }
        let _e27 = u32(_e23);
        if (((mask >> (_e27 & 31u)) & 1u) != 0u) {
            let _e32 = remaining;
            if (_e32 == _e18) {
                return _e27;
            }
            remaining = (_e32 - _e18);
        }
        position = (_e23 + _e18);
    }
    return 4294967295u;
}

@compute @workgroup_size(4, 1, 1)
fn fns(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var row: u32;
    var at: u32;
    var value: u32;
    var local: u32;
    var local_1: bool;
    var local_2: bool;
    var index: u32;

    let lane = threadIdx.x;
    let count = input[u32(0i)];
    shared_values[lane] = (lane + 1u);
    let _e14 = gen__naga_fns(1u, 0u, 1i);
    if (_e14 == 0u) {
        storageBarrier();
        workgroupBarrier();
    }
    {
        row = lane;
        loop {
            let _e18 = row;
            if (_e18 < count) {
            } else {
                break;
            }
            let _e20 = row;
            at = (1u + (_e20 * 3u));
            let _e26 = at;
            let _e28 = input[_e26];
            let _e29 = at;
            let _e34 = input[u32((_e29 + 1u))];
            let _e35 = at;
            let _e40 = input[u32((_e35 + 2u))];
            let _e42 = gen__naga_fns(_e28, _e34, i32(_e40));
            let _e43 = row;
            output[u32((4u + _e43))] = _e42;
            continuing {
                let _e49 = row;
                row = (_e49 + 4u);
            }
        }
    }
    let base_1 = ((4u + count) + (lane * 11u));
    value = 1u;
    let _e59 = value;
    value = (_e59 + u32(1i));
    let _e67 = value;
    value = (_e67 + u32(1i));
    let _e75 = value;
    value = (_e75 + u32(1i));
    let _e82 = gen__naga_fns(((_e59 * 16909060u) ^ 2164195711u), ((_e67 * 5u) & 31u), (2i - i32(_e75)));
    output[base_1] = _e82;
    let _e85 = value;
    output[u32((base_1 + 1u))] = _e85;
    if ((lane & 1u) == 0u) {
        let _e94 = value;
        value = (_e94 + u32(1i));
        let _e100 = gen__naga_fns(_e94, 0u, 1i);
        local = _e100;
    } else {
        local = 0u;
    }
    let _e104 = value;
    output[u32((base_1 + 2u))] = _e104;
    local_1 = false;
    if false {
        let _e111 = value;
        value = (_e111 + u32(1i));
        let _e117 = gen__naga_fns(_e111, 0u, 1i);
        local_1 = (_e117 != 0u);
    }
    local_2 = true;
    if true {
    } else {
        let _e122 = value;
        value = (_e122 + u32(1i));
        let _e128 = gen__naga_fns(_e122, 0u, 1i);
        local_2 = (_e128 != 0u);
    }
    let _e131 = value;
    value = (_e131 + u32(1i));
    let _e137 = gen__naga_fns(_e131, 0u, 1i);
    let _e138 = value;
    output[u32((base_1 + 3u))] = _e138;
    index = 1u;
    let _e145 = index;
    index = (_e145 + u32(1i));
    let _e150 = input[_e145];
    let _e151 = index;
    index = (_e151 + u32(1i));
    let _e156 = input[_e151];
    let _e157 = index;
    index = (_e157 + u32(1i));
    let _e162 = input[_e157];
    let _e164 = gen__naga_fns(_e150, _e156, i32(_e162));
    output[u32((base_1 + 4u))] = _e164;
    let _e169 = index;
    output[u32((base_1 + 5u))] = _e169;
    let _e177 = gen__naga_fns(2863311530u, 2u, 0i);
    output[u32((base_1 + 6u))] = _e177;
    let _e185 = gen__naga_fns(2863311530u, 2u, 1i);
    output[u32((base_1 + 7u))] = _e185;
    let _e194 = gen__naga_fns(2863311530u, 2u, -(1i));
    output[u32((base_1 + 8u))] = _e194;
    let _e205 = gen__naga_fns(4294967295u, 31u, (-(2147483647i) - 1i));
    output[u32((base_1 + 9u))] = _e205;
    let _e215 = shared_values[((lane + 1u) & 3u)];
    output[u32((base_1 + 10u))] = _e215;
}
