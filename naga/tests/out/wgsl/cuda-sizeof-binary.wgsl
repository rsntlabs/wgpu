@group(0) @binding(0)
var<storage> input: array<i32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;

@compute @workgroup_size(4, 1, 1)
fn sizeof_binary(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var other: u32;
    var real: f32;
    var counter: i32;
    var grid: array<array<i32, 3>, 2>;
    var local: u32;
    var local_1: u32;
    var Add: u32;
    var Subtract: u32;
    var Multiply: u32;
    var Divide: u32;
    var Modulo: u32;
    var Left: u32;
    var Right: u32;
    var And: u32;
    var Or: u32;
    var Xor: u32;
    var Less: u32;
    var Equal: u32;
    var LogicalAnd: u32;
    var LogicalOr: u32;
    var Nested: u32;
    var Row: u32;
    var Element: u32;
    var Reference: u32;
    var BinaryIndex: u32;
    var InvalidShift: u32;
    var ReferenceDivide: u32;
    var GroupedComparison: u32;

    let lane = threadIdx.x;
    let base = (4u + (lane * 24u));
    let seed = input[lane];
    other = 33u;
    real = 2f;
    counter = 7i;
    local = 0u;
    loop {
        let _e17 = local;
        if (_e17 >= 2u) {
            break;
        }
        local_1 = 0u;
        loop {
            let _e24 = local_1;
            if (_e24 >= 3u) {
                break;
            }
            grid[_e17][_e24] = i32();
            continuing {
                let _e29 = local_1;
                local_1 = (_e29 + 1u);
            }
        }
        continuing {
            let _e32 = local;
            local = (_e32 + 1u);
        }
    }
    Add = 4u;
    Subtract = 4u;
    Multiply = 4u;
    Divide = 4u;
    Modulo = 4u;
    Left = 4u;
    Right = 4u;
    And = 4u;
    Or = 4u;
    Xor = 4u;
    Less = 1u;
    Equal = 1u;
    LogicalAnd = 1u;
    LogicalOr = 1u;
    Nested = 4u;
    Row = 12u;
    Element = 4u;
    Reference = 4u;
    BinaryIndex = 12u;
    InvalidShift = 4u;
    ReferenceDivide = 4u;
    GroupedComparison = 1u;
    let _e79 = Add;
    output[base] = _e79;
    let _e82 = Subtract;
    output[u32((base + 1u))] = _e82;
    let _e87 = Multiply;
    output[u32((base + 2u))] = _e87;
    let _e92 = Divide;
    output[u32((base + 3u))] = _e92;
    let _e97 = Modulo;
    output[u32((base + 4u))] = _e97;
    let _e102 = Left;
    output[u32((base + 5u))] = _e102;
    let _e107 = Right;
    output[u32((base + 6u))] = _e107;
    let _e112 = And;
    output[u32((base + 7u))] = _e112;
    let _e117 = Or;
    output[u32((base + 8u))] = _e117;
    let _e122 = Xor;
    output[u32((base + 9u))] = _e122;
    let _e127 = Less;
    output[u32((base + 10u))] = _e127;
    let _e132 = Equal;
    output[u32((base + 11u))] = _e132;
    let _e137 = LogicalAnd;
    output[u32((base + 12u))] = _e137;
    let _e142 = LogicalOr;
    output[u32((base + 13u))] = _e142;
    let _e147 = Nested;
    output[u32((base + 14u))] = _e147;
    let _e152 = Row;
    output[u32((base + 15u))] = _e152;
    let _e157 = Element;
    output[u32((base + 16u))] = _e157;
    let _e162 = Reference;
    output[u32((base + 17u))] = _e162;
    let _e167 = BinaryIndex;
    output[u32((base + 18u))] = _e167;
    let _e172 = InvalidShift;
    output[u32((base + 19u))] = _e172;
    let _e177 = counter;
    output[u32((base + 20u))] = u32(_e177);
    output[u32((base + 21u))] = u32(seed);
    let _e188 = ReferenceDivide;
    output[u32((base + 22u))] = _e188;
    let _e193 = GroupedComparison;
    output[u32((base + 23u))] = _e193;
}
