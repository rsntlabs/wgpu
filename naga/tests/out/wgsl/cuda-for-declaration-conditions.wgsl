@group(0) @binding(0)
var<storage> input_4: array<i32>;
@group(0) @binding(1)
var<storage, read_write> output_1: array<u32>;

@compute @workgroup_size(4, 1, 1)
fn for_conditions(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var input: array<u32, 2>;
    var output: array<u32, 2>;
    var cursor: i32;
    var total: i32;
    var iterations: u32;
    var observed: u32;
    var value: i32;
    var inferred_cursor: i32;
    var inferred_total: i32;
    var value_1: i32;
    var break_cursor: i32;
    var first: i32;
    var continued: u32;
    var value_2: i32;
    var input_1: array<u32, 2>;
    var offset: u32;
    var local: u32;
    var local_1: i32;
    var input_2: array<u32, 2>;
    var offset_1: u32;
    var local_2: u32;
    var local_3: i32;
    var input_3: array<u32, 2>;
    var offset_2: u32;
    var local_4: u32;
    var local_5: i32;
    var local_6: array<u32, 2>;
    var local_7: u32;
    var local_8: array<u32, 2>;
    var local_9: u32;
    var local_10: array<u32, 2>;
    var local_11: u32;
    var local_12: array<u32, 2>;
    var local_13: u32;
    var local_14: array<u32, 2>;
    var local_15: u32;
    var local_16: array<u32, 2>;
    var local_17: u32;
    var local_18: array<u32, 2>;
    var local_19: u32;
    var local_20: array<u32, 2>;
    var local_21: u32;
    var local_22: array<u32, 2>;
    var local_23: u32;
    var local_24: array<u32, 2>;
    var local_25: u32;
    var local_26: array<u32, 2>;
    var local_27: u32;

    input = array<u32, 2>();
    input[0] = 2u;
    input[1] = 0u;
    output = array<u32, 2>();
    output[0] = 3u;
    output[1] = 0u;
    let lane = (threadIdx.x + (blockIdx.x * 4u));
    if (lane >= 4u) {
        return;
    }
    let offset_3 = (lane * 4u);
    let base = (4u + (lane * 8u));
    cursor = 0i;
    total = 0i;
    iterations = 0u;
    observed = 0u;
    {
        loop {
            let _e36 = input;
            offset = u32();
            local = u32();
            local_1 = i32();
            input_1 = _e36;
            offset = offset_3;
            let _e46 = input_1;
            let _e47 = cursor;
            cursor = (_e47 + 1i);
            let _e51 = offset;
            local = u32((_e51 + u32(_e47)));
            local_6 = _e46;
            let _e56 = local;
            let _e58 = local_6[1];
            local_6[1] = (_e58 + _e56);
            let _e62 = local_6[0];
            local_7 = u32(_e62);
            let _e66 = local_6[1];
            let _e70 = input_4[u32(_e66)];
            local_1 = _e70;
            let _e72 = local_1;
            value = _e72;
            let _e74 = value;
            if (_e74 != 0i) {
            } else {
                break;
            }
            let _e77 = value;
            let _e78 = total;
            total = (_e78 + _e77);
            let _e80 = iterations;
            value = (10i + i32(_e80));
            let _e84 = iterations;
            if (_e84 == 0u) {
                continue;
            }
            continuing {
                let _e88 = value;
                let _e90 = observed;
                observed = (_e90 + u32(_e88));
                let _e92 = iterations;
                iterations = (_e92 + u32(1i));
            }
        }
    }
    let _e96 = total;
    let _e99 = output;
    local_8 = _e99;
    let _e102 = local_8[1];
    local_8[1] = (_e102 + base);
    let _e106 = local_8[0];
    local_9 = u32(_e106);
    let _e110 = local_8[1];
    output_1[u32(_e110)] = u32(_e96);
    let _e114 = cursor;
    let _e116 = output;
    local_10 = _e116;
    let _e122 = local_10[1];
    local_10[1] = (_e122 + u32((base + 1u)));
    let _e126 = local_10[0];
    local_11 = u32(_e126);
    let _e130 = local_10[1];
    output_1[u32(_e130)] = u32(_e114);
    let _e133 = iterations;
    let _e134 = output;
    local_12 = _e134;
    let _e140 = local_12[1];
    local_12[1] = (_e140 + u32((base + 2u)));
    let _e144 = local_12[0];
    local_13 = u32(_e144);
    let _e148 = local_12[1];
    output_1[u32(_e148)] = _e133;
    let _e151 = observed;
    let _e152 = output;
    local_14 = _e152;
    let _e158 = local_14[1];
    local_14[1] = (_e158 + u32((base + 3u)));
    let _e162 = local_14[0];
    local_15 = u32(_e162);
    let _e166 = local_14[1];
    output_1[u32(_e166)] = _e151;
    inferred_cursor = 0i;
    inferred_total = 0i;
    {
        loop {
            let _e174 = input;
            offset_1 = u32();
            local_2 = u32();
            local_3 = i32();
            input_2 = _e174;
            offset_1 = offset_3;
            let _e184 = input_2;
            let _e185 = inferred_cursor;
            inferred_cursor = (_e185 + 1i);
            let _e189 = offset_1;
            local_2 = u32((_e189 + u32(_e185)));
            local_16 = _e184;
            let _e194 = local_2;
            let _e196 = local_16[1];
            local_16[1] = (_e196 + _e194);
            let _e200 = local_16[0];
            local_17 = u32(_e200);
            let _e204 = local_16[1];
            let _e208 = input_4[u32(_e204)];
            local_3 = _e208;
            let _e210 = local_3;
            value_1 = _e210;
            let _e212 = value_1;
            if (_e212 != 0i) {
            } else {
                break;
            }
            let _e215 = value_1;
            let _e216 = inferred_total;
            inferred_total = (_e216 + _e215);
            value_1 = 99i;
            continuing {
                value_1 = 0i;
            }
        }
    }
    let _e221 = inferred_total;
    let _e223 = output;
    local_18 = _e223;
    let _e229 = local_18[1];
    local_18[1] = (_e229 + u32((base + 4u)));
    let _e233 = local_18[0];
    local_19 = u32(_e233);
    let _e237 = local_18[1];
    output_1[u32(_e237)] = u32(_e221);
    let _e240 = inferred_cursor;
    let _e242 = output;
    local_20 = _e242;
    let _e248 = local_20[1];
    local_20[1] = (_e248 + u32((base + 5u)));
    let _e252 = local_20[0];
    local_21 = u32(_e252);
    let _e256 = local_20[1];
    output_1[u32(_e256)] = u32(_e240);
    break_cursor = 0i;
    first = 0i;
    continued = 0u;
    {
        loop {
            let _e266 = input;
            offset_2 = u32();
            local_4 = u32();
            local_5 = i32();
            input_3 = _e266;
            offset_2 = offset_3;
            let _e276 = input_3;
            let _e277 = break_cursor;
            break_cursor = (_e277 + 1i);
            let _e281 = offset_2;
            local_4 = u32((_e281 + u32(_e277)));
            local_22 = _e276;
            let _e286 = local_4;
            let _e288 = local_22[1];
            local_22[1] = (_e288 + _e286);
            let _e292 = local_22[0];
            local_23 = u32(_e292);
            let _e296 = local_22[1];
            let _e300 = input_4[u32(_e296)];
            local_5 = _e300;
            let _e302 = local_5;
            value_2 = _e302;
            let _e304 = value_2;
            if (_e304 != 0i) {
            } else {
                break;
            }
            let _e307 = value_2;
            first = _e307;
            break;
            continuing {
                let _e308 = continued;
                continued = (_e308 + u32(1i));
            }
        }
    }
    let _e312 = break_cursor;
    let _e314 = output;
    local_24 = _e314;
    let _e320 = local_24[1];
    local_24[1] = (_e320 + u32((base + 6u)));
    let _e324 = local_24[0];
    local_25 = u32(_e324);
    let _e328 = local_24[1];
    output_1[u32(_e328)] = u32(_e312);
    let _e331 = first;
    let _e333 = continued;
    let _e337 = output;
    local_26 = _e337;
    let _e343 = local_26[1];
    local_26[1] = (_e343 + u32((base + 7u)));
    let _e347 = local_26[0];
    local_27 = u32(_e347);
    let _e351 = local_26[1];
    output_1[u32(_e351)] = (u32(_e331) + (100u * _e333));
}
