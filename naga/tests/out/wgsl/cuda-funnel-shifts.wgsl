@group(0) @binding(0)
var<storage, read_write> output: array<u32>;
@group(0) @binding(1)
var<storage> input: array<u32>;

@compute @workgroup_size(4, 1, 1)
fn funnel_shifts(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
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
            let _e48 = row;
            output[u32((4u + (_e48 * 2u)))] = select(_e35, ((_e35 << _e38) | (_e34 >> ((32u - _e38) & 31u))), (_e38 != 0u));
            let _e56 = lo;
            let _e57 = hi;
            let _e58 = shift;
            let _e60 = (_e58 & 31u);
            let _e70 = row;
            output[u32((5u + (_e70 * 2u)))] = select(_e56, ((_e56 >> _e60) | (_e57 << ((32u - _e60) & 31u))), (_e60 != 0u));
            continuing {
                let _e77 = row;
                row = (_e77 + 4u);
            }
        }
    }
    let base = ((4u + (count * 2u)) + (lane * 6u));
    value = 1u;
    let _e89 = value;
    value = (_e89 + u32(1i));
    let _e93 = value;
    value = (_e93 + u32(1i));
    let _e97 = value;
    value = (_e97 + u32(1i));
    let _e102 = (_e97 & 31u);
    output[base] = select(_e93, ((_e93 << _e102) | (_e89 >> ((32u - _e102) & 31u))), (_e102 != 0u));
    let _e114 = value;
    value = (_e114 + u32(1i));
    let _e118 = value;
    value = (_e118 + u32(1i));
    let _e122 = value;
    value = (_e122 + u32(1i));
    let _e127 = (_e122 & 31u);
    output[u32((base + 1u))] = select(_e114, ((_e114 >> _e127) | (_e118 << ((32u - _e127) & 31u))), (_e127 != 0u));
    if ((lane & 1u) == 0u) {
        let _e145 = value;
        value = (_e145 + u32(1i));
        let _e149 = value;
        value = (_e149 + u32(1i));
        let _e153 = value;
        value = (_e153 + u32(1i));
        let _e158 = (_e153 & 31u);
        local = select(_e149, ((_e149 << _e158) | (_e145 >> ((32u - _e158) & 31u))), (_e158 != 0u));
    } else {
        local = 0u;
    }
    let _e171 = value;
    output[u32((base + 2u))] = _e171;
    local_1 = false;
    if false {
        let _e178 = value;
        value = (_e178 + u32(1i));
        let _e182 = value;
        value = (_e182 + u32(1i));
        let _e186 = value;
        value = (_e186 + u32(1i));
        let _e191 = (_e186 & 31u);
        local_1 = (select(_e178, ((_e178 >> _e191) | (_e182 << ((32u - _e191) & 31u))), (_e191 != 0u)) != 0u);
    }
    local_2 = true;
    if true {
    } else {
        let _e205 = value;
        value = (_e205 + u32(1i));
        let _e209 = value;
        value = (_e209 + u32(1i));
        let _e213 = value;
        value = (_e213 + u32(1i));
        let _e218 = (_e213 & 31u);
        local_2 = (select(_e209, ((_e209 << _e218) | (_e205 >> ((32u - _e218) & 31u))), (_e218 != 0u)) != 0u);
    }
    let _e230 = value;
    value = (_e230 + u32(1i));
    let _e234 = value;
    value = (_e234 + u32(1i));
    let _e238 = value;
    value = (_e238 + u32(1i));
    let _e242 = value;
    output[u32((base + 3u))] = _e242;
    index = 1u;
    let _e249 = index;
    index = (_e249 + u32(1i));
    let _e254 = input[_e249];
    let _e255 = index;
    index = (_e255 + u32(1i));
    let _e260 = input[_e255];
    let _e261 = index;
    index = (_e261 + u32(1i));
    let _e266 = input[_e261];
    let _e268 = (_e266 & 31u);
    output[u32((base + 4u))] = select(_e260, ((_e260 << _e268) | (_e254 >> ((32u - _e268) & 31u))), (_e268 != 0u));
    let _e282 = index;
    output[u32((base + 5u))] = _e282;
}
