@group(0) @binding(0)
var<storage> input: array<i32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;

@compute @workgroup_size(4, 1, 1)
fn sizeof_conditionals(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var cursor: i32;
    var grid: array<array<i32, 3>, 2>;
    var local: u32;
    var local_1: u32;
    var SameType: u32;
    var Boolean: u32;
    var Promoted: u32;
    var BoolInt: u32;
    var Real: u32;
    var NestedMiddle: u32;
    var NestedFinal: u32;
    var Grouped: u32;
    var Logical: u32;
    var Row: u32;
    var Element: u32;
    var InvalidDivide: u32;
    var InvalidShift: u32;
    var Reference: u32;
    var Storage: u32;
    var UnaryBinding: u32;
    var AddBinding: u32;

    let lane = threadIdx.x;
    let base = (4u + (lane * 20u));
    let seed = input[lane];
    let flag = (seed != 0i);
    cursor = 7i;
    local = 0u;
    loop {
        let _e15 = local;
        if (_e15 >= 2u) {
            break;
        }
        local_1 = 0u;
        loop {
            let _e22 = local_1;
            if (_e22 >= 3u) {
                break;
            }
            grid[_e15][_e22] = i32();
            continuing {
                let _e27 = local_1;
                local_1 = (_e27 + 1u);
            }
        }
        continuing {
            let _e30 = local;
            local = (_e30 + 1u);
        }
    }
    SameType = 4u;
    Boolean = 1u;
    Promoted = 4u;
    BoolInt = 4u;
    Real = 4u;
    NestedMiddle = 4u;
    NestedFinal = 4u;
    Grouped = 4u;
    Logical = 4u;
    Row = 12u;
    Element = 4u;
    InvalidDivide = 4u;
    InvalidShift = 4u;
    Reference = 4u;
    Storage = 4u;
    UnaryBinding = 7u;
    AddBinding = 5u;
    let _e67 = SameType;
    output[base] = _e67;
    let _e70 = Boolean;
    output[u32((base + 1u))] = _e70;
    let _e75 = Promoted;
    output[u32((base + 2u))] = _e75;
    let _e80 = BoolInt;
    output[u32((base + 3u))] = _e80;
    let _e85 = Real;
    output[u32((base + 4u))] = _e85;
    let _e90 = NestedMiddle;
    output[u32((base + 5u))] = _e90;
    let _e95 = NestedFinal;
    output[u32((base + 6u))] = _e95;
    let _e100 = Grouped;
    output[u32((base + 7u))] = _e100;
    let _e105 = Logical;
    output[u32((base + 8u))] = _e105;
    let _e110 = Row;
    output[u32((base + 9u))] = _e110;
    let _e115 = Element;
    output[u32((base + 10u))] = _e115;
    let _e120 = InvalidDivide;
    output[u32((base + 11u))] = _e120;
    let _e125 = InvalidShift;
    output[u32((base + 12u))] = _e125;
    let _e130 = Reference;
    output[u32((base + 13u))] = _e130;
    let _e135 = Storage;
    output[u32((base + 14u))] = _e135;
    let _e140 = UnaryBinding;
    output[u32((base + 15u))] = _e140;
    let _e145 = AddBinding;
    output[u32((base + 16u))] = _e145;
    let _e150 = cursor;
    output[u32((base + 17u))] = u32(_e150);
    output[u32((base + 18u))] = u32(seed);
    output[u32((base + 19u))] = u32(flag);
}
