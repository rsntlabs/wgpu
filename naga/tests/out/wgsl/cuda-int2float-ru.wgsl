struct type_4 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<i32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_4;

fn forward(value: i32) -> i32 {
    return value;
}

@compute @workgroup_size(4, 1, 1)
fn convert_values(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var counter: u32;
    var local: u32;

    let count_1 = count.value;
    let index = (threadIdx.x + (blockIdx.x * 4u));
    if (index >= count_1) {
        return;
    }
    let base = (4u + (index * 10u));
    let value_1 = input[index];
    counter = 0u;
    let _e20 = bitcast<u32>(value_1);
    let _e22 = (_e20 >> 31u);
    let _e28 = ((_e20 ^ select(0u, 4294967295u, (_e22 != 0u))) + _e22);
    let _e32 = (31u - countLeadingZeros((_e28 | 1u)));
    let _e34 = min(_e32, 23u);
    let _e36 = (_e32 - _e34);
    output[base] = bitcast<u32>(bitcast<f32>(select(0u, ((_e22 << 31u) | ((((_e32 + 127u) << 23u) | (((_e28 << (23u - _e34)) >> _e36) & 8388607u)) + select(0u, (1u - _e22), ((_e28 & ((1u << _e36) - 1u)) != 0u)))), (_e28 != 0u))));
    let _e60 = forward(value_1);
    let _e61 = bitcast<u32>(_e60);
    let _e63 = (_e61 >> 31u);
    let _e69 = ((_e61 ^ select(0u, 4294967295u, (_e63 != 0u))) + _e63);
    let _e73 = (31u - countLeadingZeros((_e69 | 1u)));
    let _e75 = min(_e73, 23u);
    let _e77 = (_e73 - _e75);
    output[u32((base + 1u))] = bitcast<u32>(bitcast<f32>(select(0u, ((_e63 << 31u) | ((((_e73 + 127u) << 23u) | (((_e69 << (23u - _e75)) >> _e77) & 8388607u)) + select(0u, (1u - _e63), ((_e69 & ((1u << _e77) - 1u)) != 0u)))), (_e69 != 0u))));
    let _e103 = counter;
    counter = (_e103 + u32(1i));
    let _e107 = bitcast<u32>(value_1);
    let _e109 = (_e107 >> 31u);
    let _e115 = ((_e107 ^ select(0u, 4294967295u, (_e109 != 0u))) + _e109);
    let _e119 = (31u - countLeadingZeros((_e115 | 1u)));
    let _e121 = min(_e119, 23u);
    let _e123 = (_e119 - _e121);
    output[u32((base + 2u))] = bitcast<u32>(bitcast<f32>(select(0u, ((_e109 << 31u) | ((((_e119 + 127u) << 23u) | (((_e115 << (23u - _e121)) >> _e123) & 8388607u)) + select(0u, (1u - _e109), ((_e115 & ((1u << _e123) - 1u)) != 0u)))), (_e115 != 0u))));
    let _e149 = counter;
    output[u32((base + 3u))] = _e149;
    if ((index & 1u) != 0u) {
        let _e158 = counter;
        counter = (_e158 + u32(1i));
        let _e162 = bitcast<u32>(value_1);
        let _e164 = (_e162 >> 31u);
        let _e170 = ((_e162 ^ select(0u, 4294967295u, (_e164 != 0u))) + _e164);
        let _e174 = (31u - countLeadingZeros((_e170 | 1u)));
        let _e176 = min(_e174, 23u);
        let _e178 = (_e174 - _e176);
        local = bitcast<u32>(bitcast<f32>(select(0u, ((_e164 << 31u) | ((((_e174 + 127u) << 23u) | (((_e170 << (23u - _e176)) >> _e178) & 8388607u)) + select(0u, (1u - _e164), ((_e170 & ((1u << _e178) - 1u)) != 0u)))), (_e170 != 0u))));
    } else {
        let _e201 = counter;
        counter = (_e201 + u32(1i));
        let _e205 = bitcast<u32>(value_1);
        let _e207 = (_e205 >> 31u);
        let _e213 = ((_e205 ^ select(0u, 4294967295u, (_e207 != 0u))) + _e207);
        let _e217 = (31u - countLeadingZeros((_e213 | 1u)));
        let _e219 = min(_e217, 23u);
        let _e221 = (_e217 - _e219);
        local = bitcast<u32>(bitcast<f32>(select(0u, ((_e207 << 31u) | ((((_e217 + 127u) << 23u) | (((_e213 << (23u - _e219)) >> _e221) & 8388607u)) + select(0u, (1u - _e207), ((_e213 & ((1u << _e221) - 1u)) != 0u)))), (_e213 != 0u))));
    }
    let _e245 = local;
    output[u32((base + 4u))] = _e245;
    let _e250 = counter;
    output[u32((base + 5u))] = _e250;
    let _e257 = bitcast<u32>(i32(4294967295u));
    let _e259 = (_e257 >> 31u);
    let _e265 = ((_e257 ^ select(0u, 4294967295u, (_e259 != 0u))) + _e259);
    let _e269 = (31u - countLeadingZeros((_e265 | 1u)));
    let _e271 = min(_e269, 23u);
    let _e273 = (_e269 - _e271);
    output[u32((base + 6u))] = bitcast<u32>(bitcast<f32>(select(0u, ((_e259 << 31u) | ((((_e269 + 127u) << 23u) | (((_e265 << (23u - _e271)) >> _e273) & 8388607u)) + select(0u, (1u - _e259), ((_e265 & ((1u << _e273) - 1u)) != 0u)))), (_e265 != 0u))));
    let _e302 = bitcast<u32>(i32(-(3.5f)));
    let _e304 = (_e302 >> 31u);
    let _e310 = ((_e302 ^ select(0u, 4294967295u, (_e304 != 0u))) + _e304);
    let _e314 = (31u - countLeadingZeros((_e310 | 1u)));
    let _e316 = min(_e314, 23u);
    let _e318 = (_e314 - _e316);
    output[u32((base + 7u))] = bitcast<u32>(bitcast<f32>(select(0u, ((_e304 << 31u) | ((((_e314 + 127u) << 23u) | (((_e310 << (23u - _e316)) >> _e318) & 8388607u)) + select(0u, (1u - _e304), ((_e310 & ((1u << _e318) - 1u)) != 0u)))), (_e310 != 0u))));
    let _e344 = bitcast<u32>(value_1);
    let _e346 = (_e344 >> 31u);
    let _e352 = ((_e344 ^ select(0u, 4294967295u, (_e346 != 0u))) + _e346);
    let _e356 = (31u - countLeadingZeros((_e352 | 1u)));
    let _e358 = min(_e356, 23u);
    output[u32((base + 8u))] = bitcast<u32>(bitcast<f32>(select(0u, ((_e346 << 31u) | (((_e356 + 127u) << 23u) | (((_e352 << (23u - _e358)) >> (_e356 - _e358)) & 8388607u))), (_e352 != 0u))));
    let _e379 = bitcast<u32>(value_1);
    let _e381 = (_e379 >> 31u);
    let _e387 = ((_e379 ^ select(0u, 4294967295u, (_e381 != 0u))) + _e381);
    let _e391 = (31u - countLeadingZeros((_e387 | 1u)));
    let _e393 = min(_e391, 23u);
    let _e395 = (_e391 - _e393);
    let _e397 = ((_e387 << (23u - _e393)) >> _e395);
    let _e405 = (1u << _e395);
    output[u32((base + 9u))] = bitcast<u32>(bitcast<f32>(select(0u, ((_e381 << 31u) | ((((_e391 + 127u) << 23u) | (_e397 & 8388607u)) + select(0u, 1u, ((((_e387 & (_e405 - 1u)) << 1u) | (_e397 & 1u)) > _e405)))), (_e387 != 0u))));
}
