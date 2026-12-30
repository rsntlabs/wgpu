struct float3_ {
    x: f32,
    y: f32,
    z: f32,
}

struct DecltypeRecord_cuda_record_0_ {
    tag: i32,
    vector: float3_,
}

struct float1_ {
    x: f32,
}

struct dim3_ {
    x: u32,
    y: u32,
    z: u32,
}

const GlobalWord: u32 = 7u;

@group(0) @binding(0)
var<storage, read_write> output: array<u32>;

fn global_decltype_value() -> u32 {
    return GlobalWord;
}

fn old_nullptr_value() {
    return;
}

fn vector_decltype_kind(value: float1_) -> i32 {
    var value_1: float1_;

    value_1 = value;
    return 2i;
}

fn copied_decltype_value_int(value_2: i32) -> i32 {
    return value_2;
}

fn copied_decltype_value_unsigned(value_3: u32) -> i32 {
    return i32(value_3);
}

@compute @workgroup_size(4, 1, 1)
fn decltype_objects(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var source: i32;
    var counter: i32;
    var mutable_value: i32;
    var frozen_value: i32;
    var Constant: i32;
    var mutable_copy: i32;
    var frozen_copy: i32;
    var constant_copy: i32;
    var local: i32;
    var local_1: i32;
    var local_2: i32;
    var one: float1_;
    var one_copy: float1_;
    var two: vec2<f32>;
    var two_copy: vec2<f32>;
    var three: float3_;
    var three_copy: float3_;
    var four: vec4<f32>;
    var four_copy: vec4<f32>;
    var record: DecltypeRecord_cuda_record_0_;
    var record_copy: DecltypeRecord_cuda_record_0_;
    var records: array<DecltypeRecord_cuda_record_0_, 2>;
    var shape: dim3_;
    var default_shape: dim3_;
    var explicit_shape: dim3_;
    var braced_shape: dim3_;
    var Hidden: i32;
    var outer_copy: i32;
    var Hidden_1: f32;
    var inner_copy: f32;
    var after_copy: i32;
    var singles: array<float1_, 2>;
    var triples: array<float3_, 2>;
    var expression: DecltypeRecord_cuda_record_0_;

    let lane = threadIdx.x;
    let base = (4u + (lane * 25u));
    source = 1i;
    counter = (i32(lane) + 1i);
    let first = counter;
    counter = (first + 1i);
    let second = counter;
    counter = (second + 1i);
    let third = counter;
    counter = (third + 1i);
    let fourth = counter;
    counter = (fourth + 1i);
    let fifth = counter;
    counter = (fifth + 1i);
    let sixth = counter;
    counter = (sixth + 1i);
    let seventh = counter;
    counter = (seventh + 1i);
    output[base] = u32(((((((first + second) + third) + fourth) + fifth) + sixth) + seventh));
    let _e42 = counter;
    output[u32((base + 1u))] = u32(_e42);
    mutable_value = 1i;
    frozen_value = 2i;
    Constant = 3i;
    mutable_copy = 4i;
    frozen_copy = 5i;
    constant_copy = 6i;
    local = 1i;
    let _e62 = local;
    output[u32((base + 2u))] = u32(_e62);
    local_1 = 2i;
    let _e70 = local_1;
    output[u32((base + 3u))] = u32(_e70);
    local_2 = 2i;
    let _e78 = local_2;
    output[u32((base + 4u))] = u32(_e78);
    let _e84 = global_decltype_value();
    output[u32((base + 5u))] = _e84;
    one = float1_(2f);
    one_copy.x = 3f;
    two = vec2<f32>(1f, 2f);
    two_copy.x = 3f;
    two_copy.y = 4f;
    three = float3_(1f, 2f, 3f);
    three_copy.x = 4f;
    three_copy.y = 5f;
    three_copy.z = 6f;
    four = vec4<f32>(1f, 2f, 3f, 4f);
    four_copy.x = 5f;
    four_copy.y = 6f;
    four_copy.z = 7f;
    four_copy.w = 8f;
    let _e132 = one_copy.x;
    output[u32((base + 6u))] = u32(_e132);
    let _e138 = one_copy;
    let _e139 = vector_decltype_kind(_e138);
    output[u32((base + 7u))] = u32(_e139);
    let _e146 = two_copy.y;
    output[u32((base + 8u))] = u32(_e146);
    let _e153 = three_copy.z;
    output[u32((base + 9u))] = u32(_e153);
    let _e160 = four_copy.w;
    output[u32((base + 10u))] = u32(_e160);
    record.tag = 1i;
    record.vector.x = 2f;
    record.vector.y = 3f;
    record.vector.z = 4f;
    record_copy.tag = 9i;
    record_copy.vector.x = 5f;
    record_copy.vector.y = 6f;
    record_copy.vector.z = 7f;
    records[0].tag = 2i;
    records[0].vector.x = 3f;
    records[0].vector.y = 4f;
    records[0].vector.z = 5f;
    records[1].tag = 6i;
    records[1].vector.x = 7f;
    records[1].vector.y = 8f;
    records[1].vector.z = 9f;
    let _e208 = record_copy.tag;
    let _e212 = record_copy.vector.y;
    output[u32((base + 11u))] = (u32(_e208) + u32(_e212));
    let _e223 = records[1i].vector.z;
    output[u32((base + 12u))] = u32(_e223);
    shape = dim3_(1u, 1u, 1u);
    default_shape = dim3_(1u, 1u, 1u);
    explicit_shape = dim3_(2u, 3u, 1u);
    braced_shape = dim3_(4u, 5u, 1u);
    let _e251 = default_shape.y;
    let _e254 = default_shape.x;
    let _e257 = default_shape.z;
    output[u32((base + 13u))] = ((_e254 + (10u * _e251)) + (100u * _e257));
    let _e267 = explicit_shape.y;
    let _e270 = explicit_shape.x;
    let _e273 = explicit_shape.z;
    output[u32((base + 14u))] = ((_e270 + (10u * _e267)) + (100u * _e273));
    let _e283 = braced_shape.y;
    let _e286 = braced_shape.x;
    let _e289 = braced_shape.z;
    output[u32((base + 15u))] = ((_e286 + (10u * _e283)) + (100u * _e289));
    let _e298 = copied_decltype_value_int(7i);
    output[u32((base + 16u))] = u32(_e298);
    let _e305 = copied_decltype_value_unsigned(9u);
    output[u32((base + 17u))] = u32(_e305);
    Hidden = 3i;
    outer_copy = 4i;
    let _e315 = outer_copy;
    output[u32((base + 18u))] = u32(_e315);
    {
        Hidden_1 = 2f;
        inner_copy = 3f;
        let _e325 = inner_copy;
        output[u32((base + 19u))] = u32(_e325);
    }
    after_copy = 5i;
    let _e333 = after_copy;
    output[u32((base + 20u))] = u32(_e333);
    old_nullptr_value();
    output[u32((base + 21u))] = u32(true);
    singles[0].x = 2f;
    singles[1].x = 5f;
    triples[0].x = 1f;
    triples[0].y = 2f;
    triples[0].z = 3f;
    triples[1].x = 4f;
    triples[1].y = 5f;
    triples[1].z = 6f;
    let _e370 = singles[1i].x;
    output[u32((base + 22u))] = u32(_e370);
    let _e379 = triples[1i].z;
    output[u32((base + 23u))] = u32(_e379);
    expression.tag = 10i;
    expression.vector.x = 11f;
    expression.vector.y = 12f;
    expression.vector.z = 13f;
    let _e396 = expression.tag;
    let _e400 = expression.vector.z;
    output[u32((base + 24u))] = (u32(_e396) + u32(_e400));
}
