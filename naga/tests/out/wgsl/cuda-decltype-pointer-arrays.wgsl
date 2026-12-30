struct Record_cuda_record_0_ {
    x: i32,
    y: i32,
}

struct int1_ {
    x: i32,
}

struct float3_ {
    x: f32,
    y: f32,
    z: f32,
}

@group(0) @binding(0)
var<storage> input_1: array<i32>;
@group(0) @binding(1)
var<storage, read_write> output_1: array<u32>;

@compute @workgroup_size(4, 1, 1)
fn decltype_pointer_arrays(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var input: array<u32, 2>;
    var output: array<u32, 2>;
    var local: i32;
    var pointer: array<u32, 2>;
    var copy: array<u32, 2>;
    var fixed: array<u32, 2>;
    var fixed_copy: array<u32, 2>;
    var readonly_: array<u32, 2>;
    var local_1: u32;
    var cursor: i32;
    var values: array<i32, 2>;
    var selected: array<u32, 2>;
    var alias_: array<u32, 2>;
    var row: array<i32, 3>;
    var fresh_row: array<i32, 3>;
    var RowBytes: u32;
    var grid: array<array<i32, 3>, 2>;
    var local_2: u32;
    var local_3: u32;
    var fresh_grid: array<array<i32, 3>, 2>;
    var local_4: u32;
    var local_5: u32;
    var GridBytes: u32;
    var ones: array<int1_, 2>;
    var fresh_ones: array<int1_, 2>;
    var local_6: int1_;
    var OneBytes: u32;
    var triples: array<float3_, 2>;
    var fresh_triples: array<float3_, 2>;
    var local_7: float3_;
    var TripleBytes: u32;
    var records: array<Record_cuda_record_0_, 2>;
    var fresh_records: array<Record_cuda_record_0_, 2>;
    var local_8: Record_cuda_record_0_;
    var RecordBytes: u32;
    var constants: array<i32, 2>;
    var fresh_constants: array<i32, 2>;
    var grid_1: array<u32, 2>;
    var copy_1: array<u32, 2>;
    var Shape: u32;
    var local_9: array<u32, 2>;
    var local_10: u32;
    var local_11: array<u32, 2>;
    var local_12: u32;
    var local_13: u32;
    var local_14: array<u32, 2>;
    var local_15: u32;
    var local_16: u32;
    var local_17: array<u32, 2>;
    var local_18: u32;
    var local_19: array<u32, 2>;
    var local_20: array<u32, 2>;
    var local_21: u32;
    var local_22: array<u32, 2>;
    var local_23: u32;
    var local_24: array<u32, 2>;
    var local_25: u32;
    var local_26: array<u32, 2>;
    var local_27: u32;
    var local_28: array<u32, 2>;
    var local_29: u32;
    var local_30: array<u32, 2>;
    var local_31: u32;
    var local_32: array<u32, 2>;
    var local_33: u32;
    var local_34: array<u32, 2>;
    var local_35: u32;
    var local_36: array<u32, 2>;
    var local_37: u32;
    var local_38: array<u32, 2>;
    var local_39: u32;
    var local_40: array<u32, 2>;
    var local_41: u32;
    var local_42: array<u32, 2>;
    var local_43: u32;
    var local_44: array<u32, 2>;
    var local_45: u32;
    var local_46: array<u32, 2>;
    var local_47: u32;
    var local_48: array<u32, 2>;
    var local_49: u32;
    var local_50: array<u32, 2>;
    var local_51: u32;
    var local_52: array<u32, 2>;
    var local_53: u32;
    var local_54: array<u32, 2>;
    var local_55: u32;

    input = array<u32, 2>();
    input[0] = 2u;
    input[1] = 0u;
    output = array<u32, 2>();
    output[0] = 3u;
    output[1] = 0u;
    let lane = threadIdx.x;
    let base = (4u + (lane * 16u));
    let _e19 = input;
    local_9 = _e19;
    let _e22 = local_9[1];
    local_9[1] = (_e22 + lane);
    let _e26 = local_9[0];
    local_10 = u32(_e26);
    let _e30 = local_9[1];
    let _e34 = input_1[u32(_e30)];
    local = _e34;
    pointer = array<u32, 2>();
    pointer[0] = 4u;
    pointer[1] = 0u;
    let _e43 = pointer;
    copy = _e43;
    let _e46 = copy;
    local_11 = _e46;
    let _e49 = local_11[0];
    local_12 = u32(_e49);
    let _e53 = local_11[1];
    local_13 = u32(_e53);
    let _e56 = local;
    local = (_e56 + 2i);
    fixed = array<u32, 2>();
    fixed[0] = 4u;
    fixed[1] = 0u;
    fixed_copy = array<u32, 2>();
    fixed_copy[0] = 4u;
    fixed_copy[1] = 0u;
    let _e72 = fixed_copy;
    local_14 = _e72;
    let _e75 = local_14[0];
    local_15 = u32(_e75);
    let _e79 = local_14[1];
    local_16 = u32(_e79);
    let _e82 = local;
    local = (_e82 + 3i);
    let _e85 = local;
    let _e88 = output;
    local_17 = _e88;
    let _e91 = local_17[1];
    local_17[1] = (_e91 + base);
    let _e95 = local_17[0];
    local_18 = u32(_e95);
    let _e99 = local_17[1];
    output_1[u32(_e99)] = u32(_e85);
    let _e103 = input;
    readonly_ = _e103;
    let _e106 = readonly_[1];
    readonly_[1] = (_e106 + lane);
    let _e109 = input;
    local_1 = u32(1u);
    let _e115 = local_19[1];
    local_19[1] = (_e115 + lane);
    let _e118 = local_1;
    let _e120 = local_19[1];
    local_19[1] = (_e120 + _e118);
    readonly_ = _e109;
    let _e124 = readonly_;
    local_20 = _e124;
    let _e127 = local_20[0];
    local_21 = u32(_e127);
    let _e131 = local_20[1];
    let _e134 = input_1[u32(_e131)];
    let _e136 = output;
    local_22 = _e136;
    let _e142 = local_22[1];
    local_22[1] = (_e142 + u32((base + 1u)));
    let _e146 = local_22[0];
    local_23 = u32(_e146);
    let _e150 = local_22[1];
    output_1[u32(_e150)] = u32(_e134);
    cursor = 0i;
    let _e157 = input;
    local_24 = _e157;
    let _e160 = local_24[1];
    local_24[1] = (_e160 + lane);
    let _e164 = local_24[0];
    local_25 = u32(_e164);
    let _e168 = local_24[1];
    let _e171 = input_1[u32(_e168)];
    values[0] = _e171;
    values[1] = 10i;
    let _e174 = cursor;
    cursor = (_e174 + 1i);
    selected = array<u32, 2>();
    selected[0] = 5u;
    selected[1] = 0u;
    let _e185 = selected[1];
    selected[1] = (_e185 + u32(_e174));
    let _e189 = selected;
    alias_ = _e189;
    let _e192 = alias_;
    local_26 = _e192;
    let _e195 = local_26[0];
    local_27 = u32(_e195);
    let _e199 = local_26[1];
    let _e200 = u32(_e199);
    let _e202 = values[_e200];
    values[_e200] = (_e202 + 7i);
    let _e206 = cursor;
    let _e208 = output;
    local_28 = _e208;
    let _e214 = local_28[1];
    local_28[1] = (_e214 + u32((base + 2u)));
    let _e218 = local_28[0];
    local_29 = u32(_e218);
    let _e222 = local_28[1];
    output_1[u32(_e222)] = u32(_e206);
    let _e227 = values[0i];
    let _e229 = output;
    local_30 = _e229;
    let _e235 = local_30[1];
    local_30[1] = (_e235 + u32((base + 3u)));
    let _e239 = local_30[0];
    local_31 = u32(_e239);
    let _e243 = local_30[1];
    output_1[u32(_e243)] = u32(_e227);
    row[0] = 1i;
    row[1] = 2i;
    row[2] = 3i;
    fresh_row[0] = 4i;
    fresh_row[1] = 5i;
    fresh_row[2] = 6i;
    let _e262 = fresh_row[1i];
    let _e264 = output;
    local_32 = _e264;
    let _e270 = local_32[1];
    local_32[1] = (_e270 + u32((base + 4u)));
    let _e274 = local_32[0];
    local_33 = u32(_e274);
    let _e278 = local_32[1];
    output_1[u32(_e278)] = u32(_e262);
    RowBytes = 12u;
    let _e283 = RowBytes;
    let _e284 = output;
    local_34 = _e284;
    let _e290 = local_34[1];
    local_34[1] = (_e290 + u32((base + 5u)));
    let _e294 = local_34[0];
    local_35 = u32(_e294);
    let _e298 = local_34[1];
    output_1[u32(_e298)] = _e283;
    local_2 = 0u;
    loop {
        let _e303 = local_2;
        if (_e303 >= 2u) {
            break;
        }
        local_3 = 0u;
        loop {
            let _e310 = local_3;
            if (_e310 >= 3u) {
                break;
            }
            grid[_e303][_e310] = i32();
            continuing {
                let _e315 = local_3;
                local_3 = (_e315 + 1u);
            }
        }
        continuing {
            let _e318 = local_2;
            local_2 = (_e318 + 1u);
        }
    }
    local_4 = 0u;
    loop {
        let _e323 = local_4;
        if (_e323 >= 2u) {
            break;
        }
        local_5 = 0u;
        loop {
            let _e330 = local_5;
            if (_e330 >= 3u) {
                break;
            }
            fresh_grid[_e323][_e330] = i32();
            continuing {
                let _e335 = local_5;
                local_5 = (_e335 + 1u);
            }
        }
        continuing {
            let _e338 = local_4;
            local_4 = (_e338 + 1u);
        }
    }
    let _e341 = local;
    fresh_grid[1i][2i] = _e341;
    let _e351 = fresh_grid[1i][2i];
    let _e353 = output;
    local_36 = _e353;
    let _e359 = local_36[1];
    local_36[1] = (_e359 + u32((base + 6u)));
    let _e363 = local_36[0];
    local_37 = u32(_e363);
    let _e367 = local_36[1];
    output_1[u32(_e367)] = u32(_e351);
    Shape = u32();
    grid_1 = array<u32, 2>();
    grid_1[0] = 6u;
    grid_1[1] = 0u;
    let _e379 = grid_1;
    copy_1 = _e379;
    Shape = 20u;
    let _e383 = Shape;
    let _e384 = output;
    local_38 = _e384;
    let _e390 = local_38[1];
    local_38[1] = (_e390 + u32((base + 7u)));
    let _e394 = local_38[0];
    local_39 = u32(_e394);
    let _e398 = local_38[1];
    output_1[u32(_e398)] = _e383;
    GridBytes = 24u;
    let _e403 = GridBytes;
    let _e404 = output;
    local_40 = _e404;
    let _e410 = local_40[1];
    local_40[1] = (_e410 + u32((base + 8u)));
    let _e414 = local_40[0];
    local_41 = u32(_e414);
    let _e418 = local_40[1];
    output_1[u32(_e418)] = _e403;
    ones = array<int1_, 2>();
    fresh_ones = array<int1_, 2>();
    local_6.x = 9i;
    let _e428 = local_6;
    fresh_ones[1i] = _e428;
    let _e434 = fresh_ones[1i].x;
    let _e436 = output;
    local_42 = _e436;
    let _e442 = local_42[1];
    local_42[1] = (_e442 + u32((base + 9u)));
    let _e446 = local_42[0];
    local_43 = u32(_e446);
    let _e450 = local_42[1];
    output_1[u32(_e450)] = u32(_e434);
    OneBytes = 8u;
    let _e455 = OneBytes;
    let _e456 = output;
    local_44 = _e456;
    let _e462 = local_44[1];
    local_44[1] = (_e462 + u32((base + 10u)));
    let _e466 = local_44[0];
    local_45 = u32(_e466);
    let _e470 = local_44[1];
    output_1[u32(_e470)] = _e455;
    triples = array<float3_, 2>();
    fresh_triples = array<float3_, 2>();
    local_7.x = 1f;
    local_7.y = 2f;
    local_7.z = 3f;
    let _e484 = local_7;
    fresh_triples[1i] = _e484;
    let _e490 = fresh_triples[1i].z;
    let _e492 = output;
    local_46 = _e492;
    let _e498 = local_46[1];
    local_46[1] = (_e498 + u32((base + 11u)));
    let _e502 = local_46[0];
    local_47 = u32(_e502);
    let _e506 = local_46[1];
    output_1[u32(_e506)] = u32(_e490);
    TripleBytes = 24u;
    let _e511 = TripleBytes;
    let _e512 = output;
    local_48 = _e512;
    let _e518 = local_48[1];
    local_48[1] = (_e518 + u32((base + 12u)));
    let _e522 = local_48[0];
    local_49 = u32(_e522);
    let _e526 = local_48[1];
    output_1[u32(_e526)] = _e511;
    records = array<Record_cuda_record_0_, 2>();
    fresh_records = array<Record_cuda_record_0_, 2>();
    local_8.x = 4i;
    local_8.y = 5i;
    let _e538 = local_8;
    fresh_records[1i] = _e538;
    let _e547 = fresh_records[1i].x;
    let _e548 = fresh_records[1i].y;
    let _e551 = output;
    local_50 = _e551;
    let _e557 = local_50[1];
    local_50[1] = (_e557 + u32((base + 13u)));
    let _e561 = local_50[0];
    local_51 = u32(_e561);
    let _e565 = local_50[1];
    output_1[u32(_e565)] = u32((_e547 + _e548));
    RecordBytes = 16u;
    let _e570 = RecordBytes;
    let _e571 = output;
    local_52 = _e571;
    let _e577 = local_52[1];
    local_52[1] = (_e577 + u32((base + 14u)));
    let _e581 = local_52[0];
    local_53 = u32(_e581);
    let _e585 = local_52[1];
    output_1[u32(_e585)] = _e570;
    constants[0] = 3i;
    constants[1] = 4i;
    fresh_constants[0] = 5i;
    fresh_constants[1] = 6i;
    let _e600 = fresh_constants[1i];
    let _e602 = output;
    local_54 = _e602;
    let _e608 = local_54[1];
    local_54[1] = (_e608 + u32((base + 15u)));
    let _e612 = local_54[0];
    local_55 = u32(_e612);
    let _e616 = local_54[1];
    output_1[u32(_e616)] = u32(_e600);
}
