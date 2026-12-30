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
    let base = (4u + (index * 9u));
    let value_1 = input[index];
    counter = 0u;
    let _e20 = bitcast<u32>(value_1);
    let _e22 = (_e20 >> 31u);
    let _e28 = ((_e20 ^ select(0u, 4294967295u, (_e22 != 0u))) + _e22);
    let _e32 = (31u - countLeadingZeros((_e28 | 1u)));
    let _e34 = min(_e32, 23u);
    let _e36 = (_e32 - _e34);
    let _e38 = ((_e28 << (23u - _e34)) >> _e36);
    let _e46 = (1u << _e36);
    output[base] = bitcast<u32>(bitcast<f32>(select(0u, ((_e22 << 31u) | ((((_e32 + 127u) << 23u) | (_e38 & 8388607u)) + select(0u, 1u, ((((_e28 & (_e46 - 1u)) << 1u) | (_e38 & 1u)) > _e46)))), (_e28 != 0u))));
    let _e62 = forward(value_1);
    let _e63 = bitcast<u32>(_e62);
    let _e65 = (_e63 >> 31u);
    let _e71 = ((_e63 ^ select(0u, 4294967295u, (_e65 != 0u))) + _e65);
    let _e75 = (31u - countLeadingZeros((_e71 | 1u)));
    let _e77 = min(_e75, 23u);
    let _e79 = (_e75 - _e77);
    let _e81 = ((_e71 << (23u - _e77)) >> _e79);
    let _e89 = (1u << _e79);
    output[u32((base + 1u))] = bitcast<u32>(bitcast<f32>(select(0u, ((_e65 << 31u) | ((((_e75 + 127u) << 23u) | (_e81 & 8388607u)) + select(0u, 1u, ((((_e71 & (_e89 - 1u)) << 1u) | (_e81 & 1u)) > _e89)))), (_e71 != 0u))));
    let _e107 = counter;
    counter = (_e107 + u32(1i));
    let _e111 = bitcast<u32>(value_1);
    let _e113 = (_e111 >> 31u);
    let _e119 = ((_e111 ^ select(0u, 4294967295u, (_e113 != 0u))) + _e113);
    let _e123 = (31u - countLeadingZeros((_e119 | 1u)));
    let _e125 = min(_e123, 23u);
    let _e127 = (_e123 - _e125);
    let _e129 = ((_e119 << (23u - _e125)) >> _e127);
    let _e137 = (1u << _e127);
    output[u32((base + 2u))] = bitcast<u32>(bitcast<f32>(select(0u, ((_e113 << 31u) | ((((_e123 + 127u) << 23u) | (_e129 & 8388607u)) + select(0u, 1u, ((((_e119 & (_e137 - 1u)) << 1u) | (_e129 & 1u)) > _e137)))), (_e119 != 0u))));
    let _e155 = counter;
    output[u32((base + 3u))] = _e155;
    if ((index & 1u) != 0u) {
        let _e164 = counter;
        counter = (_e164 + u32(1i));
        let _e168 = bitcast<u32>(value_1);
        let _e170 = (_e168 >> 31u);
        let _e176 = ((_e168 ^ select(0u, 4294967295u, (_e170 != 0u))) + _e170);
        let _e180 = (31u - countLeadingZeros((_e176 | 1u)));
        let _e182 = min(_e180, 23u);
        let _e184 = (_e180 - _e182);
        let _e186 = ((_e176 << (23u - _e182)) >> _e184);
        let _e194 = (1u << _e184);
        local = bitcast<u32>(bitcast<f32>(select(0u, ((_e170 << 31u) | ((((_e180 + 127u) << 23u) | (_e186 & 8388607u)) + select(0u, 1u, ((((_e176 & (_e194 - 1u)) << 1u) | (_e186 & 1u)) > _e194)))), (_e176 != 0u))));
    } else {
        let _e209 = counter;
        counter = (_e209 + u32(1i));
        let _e213 = bitcast<u32>(value_1);
        let _e215 = (_e213 >> 31u);
        let _e221 = ((_e213 ^ select(0u, 4294967295u, (_e215 != 0u))) + _e215);
        let _e225 = (31u - countLeadingZeros((_e221 | 1u)));
        let _e227 = min(_e225, 23u);
        let _e229 = (_e225 - _e227);
        let _e231 = ((_e221 << (23u - _e227)) >> _e229);
        let _e239 = (1u << _e229);
        local = bitcast<u32>(bitcast<f32>(select(0u, ((_e215 << 31u) | ((((_e225 + 127u) << 23u) | (_e231 & 8388607u)) + select(0u, 1u, ((((_e221 & (_e239 - 1u)) << 1u) | (_e231 & 1u)) > _e239)))), (_e221 != 0u))));
    }
    let _e255 = local;
    output[u32((base + 4u))] = _e255;
    let _e260 = counter;
    output[u32((base + 5u))] = _e260;
    let _e267 = bitcast<u32>(i32(4294967295u));
    let _e269 = (_e267 >> 31u);
    let _e275 = ((_e267 ^ select(0u, 4294967295u, (_e269 != 0u))) + _e269);
    let _e279 = (31u - countLeadingZeros((_e275 | 1u)));
    let _e281 = min(_e279, 23u);
    let _e283 = (_e279 - _e281);
    let _e285 = ((_e275 << (23u - _e281)) >> _e283);
    let _e293 = (1u << _e283);
    output[u32((base + 6u))] = bitcast<u32>(bitcast<f32>(select(0u, ((_e269 << 31u) | ((((_e279 + 127u) << 23u) | (_e285 & 8388607u)) + select(0u, 1u, ((((_e275 & (_e293 - 1u)) << 1u) | (_e285 & 1u)) > _e293)))), (_e275 != 0u))));
    let _e314 = bitcast<u32>(i32(-(3.5f)));
    let _e316 = (_e314 >> 31u);
    let _e322 = ((_e314 ^ select(0u, 4294967295u, (_e316 != 0u))) + _e316);
    let _e326 = (31u - countLeadingZeros((_e322 | 1u)));
    let _e328 = min(_e326, 23u);
    let _e330 = (_e326 - _e328);
    let _e332 = ((_e322 << (23u - _e328)) >> _e330);
    let _e340 = (1u << _e330);
    output[u32((base + 7u))] = bitcast<u32>(bitcast<f32>(select(0u, ((_e316 << 31u) | ((((_e326 + 127u) << 23u) | (_e332 & 8388607u)) + select(0u, 1u, ((((_e322 & (_e340 - 1u)) << 1u) | (_e332 & 1u)) > _e340)))), (_e322 != 0u))));
    let _e358 = bitcast<u32>(value_1);
    let _e360 = (_e358 >> 31u);
    let _e366 = ((_e358 ^ select(0u, 4294967295u, (_e360 != 0u))) + _e360);
    let _e370 = (31u - countLeadingZeros((_e366 | 1u)));
    let _e372 = min(_e370, 23u);
    output[u32((base + 8u))] = bitcast<u32>(bitcast<f32>(select(0u, ((_e360 << 31u) | (((_e370 + 127u) << 23u) | (((_e366 << (23u - _e372)) >> (_e370 - _e372)) & 8388607u))), (_e366 != 0u))));
}
