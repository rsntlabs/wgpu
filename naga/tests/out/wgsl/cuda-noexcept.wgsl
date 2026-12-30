const Safe: bool = true;

@group(0) @binding(0)
var<storage, read_write> output: array<u32>;

fn choose_noexcept(value_1: i32) -> i32 {
    return (10i + value_1);
}

fn choose_noexcept_1(value_2: u32) -> i32 {
    return (20i + i32(value_2));
}

fn combined_noexcept(a: u32, b: u32) -> u32 {
    return ((((a & 65535u) + (b & 65535u)) & 65535u) | (((((a >> 16u) & 65535u) + ((b >> 16u) & 65535u)) & 65535u) << 16u));
}

fn skipped_noexcept() -> i32 {
    var local_3: bool;

    return 7i;
}

fn converted_noexcept() -> i32 {
    return 9i;
}

fn false_noexcept() -> i32 {
    return 13i;
}

fn reverse_noexcept() -> i32 {
    return 14i;
}

fn default_noexcept(value_3: i32) -> i32 {
    return (value_3 + 4i);
}

fn float_bool_noexcept() -> i32 {
    return 15i;
}

@compute @workgroup_size(4, 1, 1)
fn noexcept_helpers(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var value: i32;
    var local: bool;
    var local_1: bool;
    var local_2: i32;
    var amount: i32;
    var old: i32;
    var amount_1: i32;
    var old_1: i32;
    var scale: u32;
    var scale_1: u32;
    var amount_2: i32;
    var old_2: i32;
    var amount_3: i32;
    var old_3: i32;
    var amount_4: i32;
    var old_4: i32;
    var amount_5: i32;
    var old_5: i32;
    var amount_6: i32;
    var old_6: i32;

    let lane = threadIdx.x;
    let base = (4u + (lane * 18u));
    value = (i32(lane) + 1i);
    amount = i32();
    old = i32();
    amount = 2i;
    let _e16 = value;
    old = _e16;
    let _e18 = amount;
    let _e19 = value;
    value = (_e19 + _e18);
    let _e21 = old;
    output[base] = u32(_e21);
    amount_1 = i32();
    old_1 = i32();
    amount_1 = 5i;
    let _e31 = value;
    old_1 = _e31;
    let _e33 = amount_1;
    let _e34 = value;
    value = (_e34 + _e33);
    let _e36 = old_1;
    output[u32((base + 1u))] = u32(_e36);
    let _e42 = value;
    output[u32((base + 2u))] = u32(_e42);
    let _e49 = choose_noexcept(1i);
    output[u32((base + 3u))] = u32(_e49);
    let _e56 = choose_noexcept_1(1u);
    output[u32((base + 4u))] = u32(_e56);
    scale = u32();
    scale = 3u;
    let _e66 = value;
    value = (_e66 + 1i);
    let _e70 = scale;
    scale_1 = u32();
    scale_1 = 5u;
    let _e76 = value;
    value = (_e76 + 1i);
    let _e80 = scale_1;
    let _e82 = combined_noexcept((u32(_e66) * _e70), (u32(_e76) * _e80));
    output[u32((base + 5u))] = _e82;
    let _e87 = value;
    output[u32((base + 6u))] = u32(_e87);
    local = false;
    if false {
        amount_2 = i32();
        old_2 = i32();
        amount_2 = 2i;
        let _e101 = value;
        old_2 = _e101;
        let _e103 = amount_2;
        let _e104 = value;
        value = (_e104 + _e103);
        let _e106 = old_2;
        local = (_e106 != 0i);
    }
    local_1 = true;
    if true {
    } else {
        amount_3 = i32();
        old_3 = i32();
        amount_3 = 2i;
        let _e117 = value;
        old_3 = _e117;
        let _e119 = amount_3;
        let _e120 = value;
        value = (_e120 + _e119);
        let _e122 = old_3;
        local_1 = (_e122 != 0i);
    }
    if ((lane & 1u) == 0u) {
        amount_4 = i32();
        old_4 = i32();
        amount_4 = 2i;
        let _e135 = value;
        old_4 = _e135;
        let _e137 = amount_4;
        let _e138 = value;
        value = (_e138 + _e137);
        let _e140 = old_4;
        local_2 = _e140;
    } else {
        amount_5 = i32();
        old_5 = i32();
        amount_5 = 3i;
        let _e148 = value;
        old_5 = _e148;
        let _e150 = amount_5;
        let _e151 = value;
        value = (_e151 + _e150);
        let _e153 = old_5;
        local_2 = _e153;
    }
    let _e155 = value;
    output[u32((base + 7u))] = u32(_e155);
    amount_6 = i32();
    old_6 = i32();
    amount_6 = 2i;
    let _e167 = value;
    old_6 = _e167;
    let _e169 = amount_6;
    let _e170 = value;
    value = (_e170 + _e169);
    let _e172 = value;
    output[u32((base + 8u))] = u32(_e172);
    let _e178 = value;
    output[u32((base + 9u))] = u32((_e178 + 1i));
    let _e186 = value;
    output[u32((base + 10u))] = u32((_e186 + 2i));
    let _e194 = value;
    output[u32((base + 11u))] = u32((_e194 + 3i));
    let _e202 = skipped_noexcept();
    output[u32((base + 12u))] = u32(_e202);
    let _e208 = converted_noexcept();
    output[u32((base + 13u))] = u32(_e208);
    let _e214 = false_noexcept();
    output[u32((base + 14u))] = u32(_e214);
    let _e220 = reverse_noexcept();
    output[u32((base + 15u))] = u32(_e220);
    let _e227 = default_noexcept(3i);
    output[u32((base + 16u))] = u32(_e227);
    let _e233 = float_bool_noexcept();
    output[u32((base + 17u))] = u32(_e233);
}
