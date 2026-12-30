struct Record_cuda_record_0_ {
    value: i32,
    samples: array<i32, 2>,
}

@group(0) @binding(0)
var<storage, read_write> out: array<u32>;

fn adjust(value_1: i32) -> i32 {
    var value_2: i32;

    value_2 = value_1;
    let _e2 = value_2;
    value_2 = (_e2 + 2i);
    let _e5 = value_2;
    return _e5;
}

@compute @workgroup_size(1, 1, 1)
fn reference_bindings() {
    var value: i32;
    var left: i32;
    var right: i32;
    var source: i32;
    var uninitialized: i32;
    var original: i32;
    var replacement: i32;
    var local: i32;
    var local_1: f32;
    var local_2: i32;
    var updated: i32;
    var comma_left: i32;
    var comma_right: i32;
    var counter: i32;
    var enabled: bool;
    var bits: u32;
    var floating: f32;
    var record: Record_cuda_record_0_;

    value = 1i;
    value = 5i;
    let _e3 = value;
    value = (_e3 + 2i);
    let _e6 = value;
    let _e7 = value;
    value = (_e7 + _e6);
    let _e9 = value;
    out[u32(0i)] = u32(_e9);
    let _e15 = value;
    out[u32(1i)] = u32(_e15);
    let _e20 = value;
    out[u32(2i)] = u32(_e20);
    left = 1i;
    right = 2i;
    left = 5i;
    let _e30 = right;
    right = (_e30 + 2i);
    let _e33 = right;
    let _e34 = left;
    left = (_e34 + _e33);
    let _e36 = left;
    out[u32(3i)] = u32(_e36);
    let _e41 = right;
    out[u32(4i)] = u32(_e41);
    source = 3i;
    let _e48 = source;
    source = 9i;
    out[u32(5i)] = u32(f32(_e48));
    let _e55 = source;
    out[u32(6i)] = u32(_e55);
    let _e60 = source;
    out[u32(7i)] = u32(_e60);
    uninitialized = 7i;
    let _e69 = uninitialized;
    out[u32(8i)] = u32(_e69);
    original = 2i;
    replacement = 8i;
    let _e76 = replacement;
    original = _e76;
    replacement = 10i;
    let _e78 = original;
    out[u32(9i)] = u32(_e78);
    let _e83 = original;
    out[u32(10i)] = u32(_e83);
    let _e88 = replacement;
    out[u32(11i)] = u32(_e88);
    local = i32();
    local_1 = 1.5f;
    local_2 = i32(3.75f);
    let _e100 = local;
    out[u32(12i)] = u32(_e100);
    let _e105 = local_1;
    out[u32(13i)] = bitcast<u32>(_e105);
    let _e110 = local_2;
    out[u32(14i)] = u32(_e110);
    updated = 1i;
    let _e117 = updated;
    updated = (_e117 + 1i);
    let _e120 = updated;
    updated = (_e120 + 3i);
    let _e123 = updated;
    out[u32(15i)] = u32(_e123);
    updated = 9i;
    let _e129 = updated;
    updated = (_e129 + 2i);
    let _e132 = updated;
    out[u32(16i)] = u32(_e132);
    comma_left = 3i;
    comma_right = 4i;
    counter = 0i;
    let _e143 = counter;
    counter = (_e143 + 1i);
    let _e146 = comma_right;
    comma_right = (_e146 + 5i);
    let _e149 = comma_left;
    out[u32(17i)] = u32(_e149);
    let _e154 = comma_right;
    out[u32(18i)] = u32(_e154);
    let _e159 = counter;
    out[u32(19i)] = u32(_e159);
    enabled = false;
    enabled = true;
    let _e167 = enabled;
    out[u32(20i)] = u32(_e167);
    bits = 4294901760u;
    let _e174 = bits;
    bits = (_e174 + 3u);
    let _e177 = bits;
    out[u32(21i)] = _e177;
    floating = 2f;
    let _e183 = floating;
    floating = (_e183 * 0.5f);
    let _e186 = floating;
    out[u32(22i)] = bitcast<u32>(_e186);
    record.value = 10i;
    record.samples[0] = 2i;
    record.samples[1] = 3i;
    let _e200 = record.value;
    let _e201 = adjust(_e200);
    record.value = _e201;
    let _e204 = record.value;
    out[u32(23i)] = u32(_e204);
}
