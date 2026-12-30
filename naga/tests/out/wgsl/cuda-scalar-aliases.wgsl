struct type_5 {
    value: u32,
}

@group(0) @binding(0)
var<storage, read_write> out: array<u32>;
@group(0) @binding(1)
var<storage> input: array<i32>;
@group(0) @binding(2)
var<uniform> n: type_5;
var<workgroup> shared_values: array<u32, 64>;

fn transform(value: f32, multiplier: f32, offset: i32) -> i32 {
    return i32(((value * multiplier) + f32(offset)));
}

@compute @workgroup_size(64, 1, 1)
fn scalar_aliases(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var base: u32;
    var lane: u32;
    var signed_count: i32;
    var fraction: f32;
    var after_block: i32;
    var coefficient: f32;
    var selected: bool;
    var total: i32;
    var current: i32;
    var after_loop: f32;

    let n_1 = n.value;
    let i = ((blockIdx.x * 64u) + threadIdx.x);
    if (i < n_1) {
        base = (i * 10u);
        lane = threadIdx.x;
        let _e18 = lane;
        shared_values[_e18] = (i + 10u);
        let _e21 = lane;
        let _e23 = shared_values[_e21];
        let _e24 = base;
        out[_e24] = _e23;
        let _e29 = input[i];
        let _e33 = transform(f32(_e29), 2f, 1i);
        let _e35 = base;
        out[u32((_e35 + 1u))] = u32(_e33);
        signed_count = -(3i);
        let _e43 = signed_count;
        let _e45 = base;
        out[u32((_e45 + 2u))] = u32(_e43);
        {
            fraction = 3.75f;
            let _e52 = fraction;
            let _e54 = base;
            out[u32((_e54 + 3u))] = u32(_e52);
        }
        after_block = -(5i);
        let _e62 = after_block;
        let _e64 = base;
        out[u32((_e64 + 4u))] = u32(_e62);
        coefficient = 1.25f;
        let _e71 = coefficient;
        let _e75 = base;
        out[u32((_e75 + 5u))] = u32((_e71 * 4f));
        selected = ((i % 2u) == 0u);
        let _e85 = selected;
        let _e87 = base;
        out[u32((_e87 + 6u))] = u32(_e85);
        total = 0i;
        {
            loop {
                let _e94 = total;
                if (_e94 < 3i) {
                } else {
                    break;
                }
                let _e97 = total;
                current = _e97;
                let _e99 = current;
                total = (_e99 + 1i);
            }
        }
        let _e102 = total;
        let _e104 = base;
        out[u32((_e104 + 7u))] = u32(_e102);
        after_loop = 1.5f;
        let _e111 = after_loop;
        let _e115 = base;
        out[u32((_e115 + 8u))] = u32((_e111 * 2f));
        let _e122 = base;
        out[u32((_e122 + 9u))] = u32(f32(n_1));
    }
}
