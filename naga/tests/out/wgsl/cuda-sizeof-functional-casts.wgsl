@group(0) @binding(0)
var<storage> input: array<i32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;

@compute @workgroup_size(4, 1, 1)
fn sizeof_functional_casts(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var counter: i32;
    var matrix: array<array<i32, 3>, 2>;
    var local: u32;
    var local_1: u32;
    var Integer: u32;
    var Short: u32;
    var WideAlias: u32;
    var Real: u32;
    var Pointer: u32;
    var Array: u32;
    var Null: u32;
    var Group: u32;
    var Nested: u32;
    var Middle: u32;
    var Row: u32;
    var Range: u32;
    var Binding: u32;
    var Shift: u32;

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
    Integer = 4u;
    Short = 2u;
    WideAlias = 8u;
    Real = 4u;
    Pointer = 1u;
    Array = 1u;
    Null = 1u;
    Group = 4u;
    Nested = 2u;
    Middle = 1u;
    Row = 12u;
    Range = 4u;
    Binding = 3u;
    Shift = 4u;
    let _e57 = Integer;
    output[base] = _e57;
    let _e60 = Short;
    output[u32((base + 1u))] = _e60;
    let _e65 = WideAlias;
    output[u32((base + 2u))] = _e65;
    let _e70 = Real;
    output[u32((base + 3u))] = _e70;
    let _e75 = Pointer;
    output[u32((base + 4u))] = _e75;
    let _e80 = Array;
    output[u32((base + 5u))] = _e80;
    let _e85 = Null;
    output[u32((base + 6u))] = _e85;
    let _e90 = Group;
    output[u32((base + 7u))] = _e90;
    let _e95 = Nested;
    output[u32((base + 8u))] = _e95;
    let _e100 = Middle;
    output[u32((base + 9u))] = _e100;
    let _e105 = Row;
    output[u32((base + 10u))] = _e105;
    let _e110 = Range;
    output[u32((base + 11u))] = _e110;
    let _e115 = Binding;
    output[u32((base + 12u))] = _e115;
    let _e120 = Shift;
    output[u32((base + 13u))] = _e120;
    let _e125 = counter;
    output[u32((base + 14u))] = u32(_e125);
    let _e132 = input[lane];
    output[u32((base + 15u))] = u32(_e132);
}
