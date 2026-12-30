const RowIndex: u32 = 1u;
const ColumnIndex: i32 = 2i;

@group(0) @binding(0)
var<storage, read_write> output: array<u32>;

fn selected_offset_0u() -> u32 {
    var offset: u32;

    offset = 16u;
    let _e2 = offset;
    return _e2;
}

fn selected_offset_1u() -> u32 {
    var offset_1: u32;

    offset_1 = 32u;
    let _e2 = offset_1;
    return _e2;
}

@compute @workgroup_size(4, 1, 1)
fn named_offsets(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var cursor: i32;
    var LocalColumn: u32;
    var LocalRow: i32;
    var Zero: u32;
    var LastRow: bool;
    var Global: u32;
    var Local: u32;
    var Mixed: u32;
    var ZeroIndex: u32;
    var BoolIndex: u32;
    var Macro: u32;

    let lane = threadIdx.x;
    let base = (4u + (lane * 10u));
    cursor = 7i;
    LocalColumn = 1u;
    LocalRow = 1i;
    Zero = 0u;
    LastRow = true;
    Global = 56u;
    Local = 52u;
    Mixed = 28u;
    ZeroIndex = 8u;
    BoolIndex = 48u;
    Macro = 56u;
    let _e28 = Global;
    output[base] = _e28;
    let _e31 = Local;
    output[u32((base + 1u))] = _e31;
    let _e36 = Mixed;
    output[u32((base + 2u))] = _e36;
    let _e41 = ZeroIndex;
    output[u32((base + 3u))] = _e41;
    let _e46 = BoolIndex;
    output[u32((base + 4u))] = _e46;
    let _e51 = Macro;
    output[u32((base + 5u))] = _e51;
    let _e56 = selected_offset_0u();
    output[u32((base + 6u))] = _e56;
    let _e61 = selected_offset_1u();
    output[u32((base + 7u))] = _e61;
    let _e66 = cursor;
    output[u32((base + 8u))] = u32(_e66);
    output[u32((base + 9u))] = lane;
}
