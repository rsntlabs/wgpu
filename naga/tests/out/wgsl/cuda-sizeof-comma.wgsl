struct Record_cuda_record_0_ {
    first: i32,
    second: u32,
    third: f32,
}

@group(0) @binding(0)
var<storage> input: array<i32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;

@compute @workgroup_size(4, 1, 1)
fn sizeof_comma(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var counter: i32;
    var matrix: array<array<i32, 3>, 2>;
    var local: u32;
    var local_1: u32;
    var record: Record_cuda_record_0_;
    var Scalar: u32;
    var Boolean: u32;
    var Array: u32;
    var Row: u32;
    var Element: u32;
    var Member: u32;
    var Pointer: u32;
    var Null: u32;
    var Middle: u32;
    var Outer: u32;
    var Nested: u32;
    var NoRead: u32;
    var InvalidMath: u32;
    var NullArm: u32;

    let lane = threadIdx.x;
    let base = (4u + (lane * 16u));
    counter = 7i;
    local = 0u;
    loop {
        let _e11 = local;
        if (_e11 >= 2u) {
            break;
        }
        local_1 = 0u;
        loop {
            let _e18 = local_1;
            if (_e18 >= 3u) {
                break;
            }
            matrix[_e11][_e18] = i32();
            continuing {
                let _e23 = local_1;
                local_1 = (_e23 + 1u);
            }
        }
        continuing {
            let _e26 = local;
            local = (_e26 + 1u);
        }
    }
    record = Record_cuda_record_0_();
    Scalar = 4u;
    Boolean = 1u;
    Array = 24u;
    Row = 12u;
    Element = 4u;
    Member = 4u;
    Pointer = 8u;
    Null = 8u;
    Middle = 1u;
    Outer = 1u;
    Nested = 1u;
    NoRead = 4u;
    InvalidMath = 1u;
    NullArm = 8u;
    let _e59 = Scalar;
    output[base] = _e59;
    let _e62 = Boolean;
    output[u32((base + 1u))] = _e62;
    let _e67 = Array;
    output[u32((base + 2u))] = _e67;
    let _e72 = Row;
    output[u32((base + 3u))] = _e72;
    let _e77 = Element;
    output[u32((base + 4u))] = _e77;
    let _e82 = Member;
    output[u32((base + 5u))] = _e82;
    let _e87 = Pointer;
    output[u32((base + 6u))] = _e87;
    let _e92 = Null;
    output[u32((base + 7u))] = _e92;
    let _e97 = Middle;
    output[u32((base + 8u))] = _e97;
    let _e102 = Outer;
    output[u32((base + 9u))] = _e102;
    let _e107 = Nested;
    output[u32((base + 10u))] = _e107;
    let _e112 = NoRead;
    output[u32((base + 11u))] = _e112;
    let _e117 = InvalidMath;
    output[u32((base + 12u))] = _e117;
    let _e122 = NullArm;
    output[u32((base + 13u))] = _e122;
    let _e127 = counter;
    output[u32((base + 14u))] = u32(_e127);
    let _e134 = input[lane];
    output[u32((base + 15u))] = u32(_e134);
}
