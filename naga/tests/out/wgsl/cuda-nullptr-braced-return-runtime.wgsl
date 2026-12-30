struct type_3 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_3;

fn null_return_empty() {
    return;
}

fn null_return_copy() {
    return;
}

fn null_return_tag() -> u32 {
    return 17u;
}

fn null_return_template_decltype_u0028_nullptr_u0029_() {
    return;
}

@compute @workgroup_size(4, 1, 1)
fn nullptr_braced_return(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var counter: u32;
    var early: bool;
    var local: bool;
    var early_1: bool;
    var local_1: bool;
    var early_2: bool;
    var local_2: bool;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let base = (4u + (lane * 16u));
    null_return_empty();
    output[base] = u32(true);
    null_return_copy();
    output[u32((base + 1u))] = u32(true);
    null_return_template_decltype_u0028_nullptr_u0029_();
    output[u32((base + 2u))] = u32(true);
    counter = 0u;
    let _e35 = input[lane];
    early = bool();
    local = false;
    loop {
        early = ((_e35 & 1u) != 0u);
        let _e45 = early;
        if _e45 {
            let _e46 = counter;
            counter = (_e46 + u32(1i));
            local = true;
            break;
        }
        let _e51 = counter;
        counter = (_e51 + 3u);
        let _e54 = counter;
        counter = (_e54 + u32(1i));
        local = true;
        break;
        break;
    }
    output[u32((base + 3u))] = u32(true);
    let _e65 = counter;
    output[u32((base + 4u))] = _e65;
    early_1 = bool();
    local_1 = false;
    loop {
        early_1 = false;
        let _e76 = early_1;
        if _e76 {
            let _e77 = counter;
            counter = (_e77 + u32(1i));
            local_1 = true;
            break;
        }
        let _e82 = counter;
        counter = (_e82 + 3u);
        let _e85 = counter;
        counter = (_e85 + u32(1i));
        local_1 = true;
        break;
        break;
    }
    output[u32((base + 5u))] = u32(true);
    let _e96 = counter;
    output[u32((base + 6u))] = _e96;
    let _e101 = counter;
    counter = (_e101 + u32(1i));
    output[u32((base + 7u))] = u32(true);
    let _e111 = counter;
    output[u32((base + 8u))] = _e111;
    early_2 = bool();
    local_2 = false;
    loop {
        early_2 = true;
        let _e122 = early_2;
        if _e122 {
            let _e123 = counter;
            counter = (_e123 + u32(1i));
            local_2 = true;
            break;
        }
        let _e128 = counter;
        counter = (_e128 + 3u);
        let _e131 = counter;
        counter = (_e131 + u32(1i));
        local_2 = true;
        break;
        break;
    }
    let _e136 = null_return_tag();
    output[u32((base + 9u))] = _e136;
    let _e141 = counter;
    output[u32((base + 10u))] = _e141;
    null_return_copy();
    output[u32((base + 11u))] = u32(true);
}
