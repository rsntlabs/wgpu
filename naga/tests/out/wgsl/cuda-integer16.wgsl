enable wgpu_int16;

struct Record_cuda_record_0_ {
    signed_value: i16,
    unsigned_value: u16,
    wide: u32,
    tail: i16,
    tag: u16,
}

struct type_6 {
    value: u16,
}

@group(0) @binding(0)
var<storage> input: array<Record_cuda_record_0_>;
@group(0) @binding(1)
var<storage, read_write> output: array<Record_cuda_record_0_>;
@group(0) @binding(2)
var<storage, read_write> observations: array<u32>;
@group(0) @binding(3)
var<uniform> count: type_6;

fn promoted(value: i32) -> i32 {
    return 31i;
}

fn exact(value_1: i16) -> i32 {
    return 41i;
}

fn exact_1(value_2: u16) -> i32 {
    return 43i;
}

fn identity_short(value_3: i16) -> i16 {
    return value_3;
}

fn identity_unsigned_u0020_short(value_4: u16) -> u16 {
    return value_4;
}

fn signed_type_u002d_1_() -> i32 {
    let _e1 = exact(i16(-1));
    return _e1;
}

fn unsigned_type_65535u() -> i32 {
    let _e1 = exact_1(u16(65535));
    return _e1;
}

@compute @workgroup_size(4, 1, 1)
fn integer16_(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var original: Record_cuda_record_0_;
    var result: Record_cuda_record_0_;
    var signed_value: i16;
    var unsigned_value: u16;
    var local: u32;
    var local_1: i16;

    let count_1 = count.value;
    let index = ((blockIdx.x * 4u) + threadIdx.x);
    if (index >= u32(count_1)) {
        return;
    }
    let _e14 = input[index];
    original = _e14;
    let _e16 = original;
    result = _e16;
    let _e20 = original.unsigned_value;
    let _e22 = original.unsigned_value;
    let promoted_sum = (i32(_e20) + i32(_e22));
    let _e26 = original.signed_value;
    let _e27 = identity_short(_e26);
    signed_value = _e27;
    let _e30 = original.unsigned_value;
    let _e31 = identity_unsigned_u0020_short(_e30);
    unsigned_value = _e31;
    let _e33 = signed_value;
    signed_value = i16((i32(_e33) + 3i));
    let _e41 = signed_value;
    signed_value = i16((i32(_e41) / i32(i16(-(1i)))));
    let _e48 = unsigned_value;
    unsigned_value = u16((i32(_e48) + i32(u16(1i))));
    let _e53 = unsigned_value;
    local = u32(1i);
    let _e58 = local;
    unsigned_value = u16((i32(_e53) << _e58));
    let _e61 = signed_value;
    result.signed_value = i16(f32(_e61));
    let _e65 = unsigned_value;
    result.unsigned_value = u16(f32(_e65));
    result.wide = u32(promoted_sum);
    let _e72 = original.tail;
    result.tail = i16(~(i32(_e72)));
    let _e78 = original.tag;
    result.tag = u16((i32(_e78) + 1i));
    let _e84 = result;
    output[index] = _e84;
    let base = (index * 16u);
    observations[base] = u32(promoted_sum);
    let _e93 = original.unsigned_value;
    let _e95 = promoted(i32(_e93));
    observations[u32((base + 1u))] = u32(_e95);
    let _e102 = original.signed_value;
    let _e103 = exact(_e102);
    observations[u32((base + 2u))] = u32(_e103);
    let _e110 = original.unsigned_value;
    let _e111 = exact_1(_e110);
    observations[u32((base + 3u))] = u32(_e111);
    let _e117 = signed_type_u002d_1_();
    observations[u32((base + 4u))] = u32(_e117);
    let _e123 = unsigned_type_65535u();
    observations[u32((base + 5u))] = u32(_e123);
    let _e130 = original.unsigned_value;
    observations[u32((base + 6u))] = u32(i32(_e130));
    let _e138 = original.unsigned_value;
    observations[u32((base + 7u))] = u32(-(i32(_e138)));
    let _e147 = original.unsigned_value;
    observations[u32((base + 8u))] = u32(~(i32(_e147)));
    observations[u32((base + 9u))] = u32((i32(i16(-(32768i))) / i32(i16(-(1i)))));
    let _e171 = original.signed_value;
    let _e173 = original.unsigned_value;
    observations[u32((base + 10u))] = u32((i32(_e171) < i32(_e173)));
    let _e182 = original.signed_value;
    observations[u32((base + 11u))] = u32((u32(_e182) < 1u));
    let _e192 = result.signed_value;
    observations[u32((base + 12u))] = u32(_e192);
    let _e199 = result.unsigned_value;
    observations[u32((base + 13u))] = u32(_e199);
    let _e206 = original.tail;
    observations[u32((base + 14u))] = u32(_e206);
    if ((index & 1u) != 0u) {
        let _e217 = original.signed_value;
        local_1 = _e217;
    } else {
        let _e220 = result.tail;
        local_1 = _e220;
    }
    let _e223 = local_1;
    let _e224 = exact(_e223);
    observations[u32((base + 15u))] = u32(_e224);
}
