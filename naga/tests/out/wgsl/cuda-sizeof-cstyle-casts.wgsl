@group(0) @binding(0)
var<storage> input: array<i32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;

@compute @workgroup_size(4, 1, 1)
fn sizeof_cstyle_casts(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var counter: i32;
    var matrix: array<array<i32, 3>, 2>;
    var local: u32;
    var local_1: u32;
    var Short: u32;
    var Boolean: u32;
    var Alias: u32;
    var Wide: u32;
    var PointerBool: u32;
    var Nested: u32;
    var Comma: u32;
    var SameType: u32;
    var Mixed: u32;
    var Row: u32;
    var InvalidRange: u32;
    var InvalidMath: u32;
    var Binding: u32;
    var NullBool: u32;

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
    Short = 2u;
    Boolean = 1u;
    Alias = 4u;
    Wide = 8u;
    PointerBool = 1u;
    Nested = 2u;
    Comma = 1u;
    SameType = 2u;
    Mixed = 4u;
    Row = 12u;
    InvalidRange = 4u;
    InvalidMath = 1u;
    Binding = 5u;
    NullBool = 1u;
    let _e57 = Short;
    output[base] = _e57;
    let _e60 = Boolean;
    output[u32((base + 1u))] = _e60;
    let _e65 = Alias;
    output[u32((base + 2u))] = _e65;
    let _e70 = Wide;
    output[u32((base + 3u))] = _e70;
    let _e75 = PointerBool;
    output[u32((base + 4u))] = _e75;
    let _e80 = Nested;
    output[u32((base + 5u))] = _e80;
    let _e85 = Comma;
    output[u32((base + 6u))] = _e85;
    let _e90 = SameType;
    output[u32((base + 7u))] = _e90;
    let _e95 = Mixed;
    output[u32((base + 8u))] = _e95;
    let _e100 = Row;
    output[u32((base + 9u))] = _e100;
    let _e105 = InvalidRange;
    output[u32((base + 10u))] = _e105;
    let _e110 = InvalidMath;
    output[u32((base + 11u))] = _e110;
    let _e115 = Binding;
    output[u32((base + 12u))] = _e115;
    let _e120 = NullBool;
    output[u32((base + 13u))] = _e120;
    let _e125 = counter;
    output[u32((base + 14u))] = u32(_e125);
    let _e132 = input[lane];
    output[u32((base + 15u))] = u32(_e132);
}
