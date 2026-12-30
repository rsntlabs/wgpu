struct type_2 {
    value: u32,
}

@group(0) @binding(0)
var<storage, read_write> out: array<u32>;
@group(0) @binding(1)
var<storage> input: array<u32>;
@group(0) @binding(2)
var<uniform> n: type_2;
var<workgroup> shared_values: array<u32, 64>;

@compute @workgroup_size(64, 1, 1)
fn integer_literals(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var value: u32;
    var shift: u32;
    var base: u32;

    let n_1 = n.value;
    let i = ((blockIdx.x * 64u) + threadIdx.x);
    if (i < n_1) {
        let _e13 = input[i];
        value = _e13;
        let _e15 = value;
        shift = (_e15 & 3u);
        base = (i * 18u);
        let _e22 = value;
        shared_values[threadIdx.x] = (_e22 ^ u32(255i));
        let _e31 = shared_values[threadIdx.x];
        let _e32 = base;
        out[_e32] = _e31;
        let _e35 = value;
        let _e39 = base;
        out[u32((_e39 + 1u))] = (_e35 & u32(255i));
        let _e44 = value;
        let _e47 = base;
        out[u32((_e47 + 2u))] = (_e44 & 240u);
        let _e52 = value;
        let _e55 = base;
        out[u32((_e55 + 3u))] = (_e52 + 1000u);
        let _e60 = shift;
        let _e63 = base;
        out[u32((_e63 + 4u))] = (2147483648u >> _e60);
        let _e70 = shift;
        let _e72 = base;
        out[u32((_e72 + 5u))] = u32((i32(2147483648u) >> _e70));
        let _e78 = value;
        let _e81 = base;
        out[u32((_e81 + 6u))] = (4294967295u ^ _e78);
        let _e86 = value;
        let _e89 = base;
        out[u32((_e89 + 7u))] = u32((_e86 < 2147483648u));
        let _e95 = value;
        let _e99 = base;
        out[u32((_e99 + 8u))] = u32((i32(_e95) < 2147483647i));
        let _e105 = shift;
        let _e108 = base;
        out[u32((_e108 + 9u))] = (2147483648u >> _e105);
        let _e113 = value;
        let _e116 = base;
        out[u32((_e116 + 10u))] = (255u + _e113);
        let _e121 = value;
        let _e128 = base;
        out[u32((_e128 + 11u))] = (((_e121 + 10u) + 8u) + 10u);
        let _e133 = value;
        let _e137 = base;
        out[u32((_e137 + 12u))] = (_e133 + u32(15i));
        let _e142 = value;
        let _e145 = base;
        out[u32((_e145 + 13u))] = (4294967295u - _e142);
        let _e150 = value;
        let _e153 = base;
        out[u32((_e153 + 14u))] = (3735928559u ^ _e150);
        let _e160 = value;
        let _e163 = base;
        out[u32((_e163 + 15u))] = u32((~(2147483647i) < i32(_e160)));
        let _e169 = value;
        let _e176 = base;
        out[u32((_e176 + 16u))] = ((_e169 + u32(30i)) + u32(2i));
        let _e181 = value;
        let _e188 = base;
        out[u32((_e188 + 17u))] = ((_e181 + u32(30i)) - u32(2i));
    }
}
