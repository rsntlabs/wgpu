@group(0) @binding(0)
var<storage, read_write> output: array<u32>;
@group(0) @binding(1)
var<storage> input: array<u32>;

@compute @workgroup_size(4, 1, 1)
fn funnel_shifts_clamped(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var row: u32;
    var at: u32;
    var lo: u32;
    var hi: u32;
    var shift: u32;
    var value: u32;
    var local: u32;
    var local_1: bool;
    var local_2: bool;
    var index: u32;

    let lane = threadIdx.x;
    let count = input[u32(0i)];
    {
        row = lane;
        loop {
            let _e8 = row;
            if (_e8 < count) {
            } else {
                break;
            }
            let _e10 = row;
            at = (1u + (_e10 * 3u));
            let _e16 = at;
            let _e18 = input[_e16];
            lo = _e18;
            let _e20 = at;
            let _e25 = input[u32((_e20 + 1u))];
            hi = _e25;
            let _e27 = at;
            let _e32 = input[u32((_e27 + 2u))];
            shift = _e32;
            let _e34 = lo;
            let _e35 = hi;
            let _e36 = shift;
            let _e38 = (_e36 & 31u);
            let _e50 = row;
            output[u32((4u + (_e50 * 2u)))] = select(select(_e35, ((_e35 << _e38) | (_e34 >> ((32u - _e38) & 31u))), (_e38 != 0u)), _e34, (_e36 >= 32u));
            let _e58 = lo;
            let _e59 = hi;
            let _e60 = shift;
            let _e62 = (_e60 & 31u);
            let _e74 = row;
            output[u32((5u + (_e74 * 2u)))] = select(select(_e58, ((_e58 >> _e62) | (_e59 << ((32u - _e62) & 31u))), (_e62 != 0u)), _e59, (_e60 >= 32u));
            continuing {
                let _e81 = row;
                row = (_e81 + 4u);
            }
        }
    }
    let base = ((4u + (count * 2u)) + (lane * 6u));
    value = 1u;
    let _e93 = value;
    value = (_e93 + u32(1i));
    let _e97 = value;
    value = (_e97 + u32(1i));
    let _e101 = value;
    value = (_e101 + u32(1i));
    let _e106 = (_e101 & 31u);
    output[base] = select(select(_e97, ((_e97 << _e106) | (_e93 >> ((32u - _e106) & 31u))), (_e106 != 0u)), _e93, (_e101 >= 32u));
    let _e120 = value;
    value = (_e120 + u32(1i));
    let _e124 = value;
    value = (_e124 + u32(1i));
    let _e128 = value;
    value = (_e128 + u32(1i));
    let _e133 = (_e128 & 31u);
    output[u32((base + 1u))] = select(select(_e120, ((_e120 >> _e133) | (_e124 << ((32u - _e133) & 31u))), (_e133 != 0u)), _e124, (_e128 >= 32u));
    if ((lane & 1u) == 0u) {
        let _e153 = value;
        value = (_e153 + u32(1i));
        let _e157 = value;
        value = (_e157 + u32(1i));
        let _e161 = value;
        value = (_e161 + u32(1i));
        let _e166 = (_e161 & 31u);
        local = select(select(_e157, ((_e157 << _e166) | (_e153 >> ((32u - _e166) & 31u))), (_e166 != 0u)), _e153, (_e161 >= 32u));
    } else {
        local = 0u;
    }
    let _e181 = value;
    output[u32((base + 2u))] = _e181;
    local_1 = false;
    if false {
        let _e188 = value;
        value = (_e188 + u32(1i));
        let _e192 = value;
        value = (_e192 + u32(1i));
        let _e196 = value;
        value = (_e196 + u32(1i));
        let _e201 = (_e196 & 31u);
        local_1 = (select(select(_e188, ((_e188 >> _e201) | (_e192 << ((32u - _e201) & 31u))), (_e201 != 0u)), _e192, (_e196 >= 32u)) != 0u);
    }
    local_2 = true;
    if true {
    } else {
        let _e217 = value;
        value = (_e217 + u32(1i));
        let _e221 = value;
        value = (_e221 + u32(1i));
        let _e225 = value;
        value = (_e225 + u32(1i));
        let _e230 = (_e225 & 31u);
        local_2 = (select(select(_e221, ((_e221 << _e230) | (_e217 >> ((32u - _e230) & 31u))), (_e230 != 0u)), _e217, (_e225 >= 32u)) != 0u);
    }
    let _e244 = value;
    value = (_e244 + u32(1i));
    let _e248 = value;
    value = (_e248 + u32(1i));
    let _e252 = value;
    value = (_e252 + u32(1i));
    let _e256 = value;
    output[u32((base + 3u))] = _e256;
    index = 1u;
    let _e263 = index;
    index = (_e263 + u32(1i));
    let _e268 = input[_e263];
    let _e269 = index;
    index = (_e269 + u32(1i));
    let _e274 = input[_e269];
    let _e275 = index;
    index = (_e275 + u32(1i));
    let _e280 = input[_e275];
    let _e282 = (_e280 & 31u);
    output[u32((base + 4u))] = select(select(_e274, ((_e274 << _e282) | (_e268 >> ((32u - _e282) & 31u))), (_e282 != 0u)), _e268, (_e280 >= 32u));
    let _e298 = index;
    output[u32((base + 5u))] = _e298;
}
