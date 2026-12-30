struct type_2 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_2;

fn maximum(a: u32, b: u32, c: u32) -> u32 {
    return (((max(max(max(((a & 65535u) ^ 32768u), ((b & 65535u) ^ 32768u)), ((c & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max(max((((a >> 16u) & 65535u) ^ 32768u), (((b >> 16u) & 65535u) ^ 32768u)), (((c >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
}

fn minimum(a_1: u32, b_1: u32, c_1: u32) -> u32 {
    return (((max(min(min(((a_1 & 65535u) ^ 32768u), ((b_1 & 65535u) ^ 32768u)), ((c_1 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min(min((((a_1 >> 16u) & 65535u) ^ 32768u), (((b_1 >> 16u) & 65535u) ^ 32768u)), (((c_1 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
}

@compute @workgroup_size(4, 1, 1)
fn select_relu(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var counter: u32;
    var cursor: u32;
    var local: bool;

    let count_1 = count.value;
    let index = (threadIdx.x + (blockIdx.x * 4u));
    if (index >= count_1) {
        return;
    }
    let base = (4u + (index * 12u));
    let a_2 = input[u32((index * 3u))];
    let b_2 = input[u32(((index * 3u) + 1u))];
    let c_2 = input[u32(((index * 3u) + 2u))];
    output[base] = (((max(max(max(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), ((c_2 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max(max((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), (((c_2 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    output[u32((base + 1u))] = (((max(min(min(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), ((c_2 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min(min((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), (((c_2 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    let _e101 = maximum(a_2, b_2, c_2);
    output[u32((base + 2u))] = _e101;
    let _e106 = minimum(a_2, b_2, c_2);
    output[u32((base + 3u))] = _e106;
    counter = 0u;
    let _e113 = counter;
    counter = (_e113 + u32(1i));
    let _e122 = (((_e113 * 3u) + 1u) * 65537u);
    let _e123 = counter;
    counter = (_e123 + u32(1i));
    let _e132 = ((10u - (_e123 * 2u)) * 65537u);
    let _e133 = counter;
    counter = (_e133 + u32(1i));
    let _e142 = (((_e133 * 5u) + 2u) * 65537u);
    output[u32((base + 4u))] = (((max(max(max(((_e122 & 65535u) ^ 32768u), ((_e132 & 65535u) ^ 32768u)), ((_e142 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max(max((((_e122 >> 16u) & 65535u) ^ 32768u), (((_e132 >> 16u) & 65535u) ^ 32768u)), (((_e142 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    let _e177 = counter;
    output[u32((base + 6u))] = _e177;
    counter = 0u;
    let _e183 = counter;
    counter = (_e183 + u32(1i));
    let _e192 = (((_e183 * 3u) + 1u) * 65537u);
    let _e193 = counter;
    counter = (_e193 + u32(1i));
    let _e202 = ((10u - (_e193 * 2u)) * 65537u);
    let _e203 = counter;
    counter = (_e203 + u32(1i));
    let _e212 = (((_e203 * 5u) + 2u) * 65537u);
    output[u32((base + 5u))] = (((max(min(min(((_e192 & 65535u) ^ 32768u), ((_e202 & 65535u) ^ 32768u)), ((_e212 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min(min((((_e192 >> 16u) & 65535u) ^ 32768u), (((_e202 >> 16u) & 65535u) ^ 32768u)), (((_e212 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    let _e247 = counter;
    output[u32((base + 7u))] = _e247;
    cursor = (index * 3u);
    let _e255 = cursor;
    cursor = (_e255 + u32(1i));
    let _e260 = input[_e255];
    let _e261 = cursor;
    cursor = (_e261 + u32(1i));
    let _e266 = input[_e261];
    let _e267 = cursor;
    cursor = (_e267 + u32(1i));
    let _e272 = input[_e267];
    output[u32((base + 8u))] = (((max(max(max(((_e260 & 65535u) ^ 32768u), ((_e266 & 65535u) ^ 32768u)), ((_e272 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max(max((((_e260 >> 16u) & 65535u) ^ 32768u), (((_e266 >> 16u) & 65535u) ^ 32768u)), (((_e272 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    cursor = (index * 3u);
    let _e309 = cursor;
    cursor = (_e309 + u32(1i));
    let _e314 = input[_e309];
    let _e315 = cursor;
    cursor = (_e315 + u32(1i));
    let _e320 = input[_e315];
    let _e321 = cursor;
    cursor = (_e321 + u32(1i));
    let _e326 = input[_e321];
    output[u32((base + 9u))] = (((max(min(min(((_e314 & 65535u) ^ 32768u), ((_e320 & 65535u) ^ 32768u)), ((_e326 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min(min((((_e314 >> 16u) & 65535u) ^ 32768u), (((_e320 >> 16u) & 65535u) ^ 32768u)), (((_e326 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    let _e361 = cursor;
    output[u32((base + 10u))] = _e361;
    let _e400 = ((((max(min(min(((4294967295u & 65535u) ^ 32768u), ((196611u & 65535u) ^ 32768u)), ((458759u & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min(min((((4294967295u >> 16u) & 65535u) ^ 32768u), (((196611u >> 16u) & 65535u) ^ 32768u)), (((458759u >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u)) == 0u);
    local = _e400;
    if _e400 {
        local = ((((max(max(max(((4294967295u & 65535u) ^ 32768u), ((196611u & 65535u) ^ 32768u)), ((458759u & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max(max((((4294967295u >> 16u) & 65535u) ^ 32768u), (((196611u >> 16u) & 65535u) ^ 32768u)), (((458759u >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u)) == 458759u);
    }
    let _e437 = local;
    output[u32((base + 11u))] = u32(_e437);
}
