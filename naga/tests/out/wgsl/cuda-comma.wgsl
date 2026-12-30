struct type_3 {
    value: u32,
}

@group(0) @binding(0)
var<storage, read_write> out: array<i32>;
@group(0) @binding(1)
var<storage> input: array<i32>;
@group(0) @binding(2)
var<uniform> n: type_3;

fn consume(value_1: i32) {
    if (value_1 < 0i) {
        return;
    } else {
        return;
    }
}

fn pair_add(left_1: i32, right_1: i32) -> i32 {
    return (left_1 + right_1);
}

@compute @workgroup_size(64, 1, 1)
fn comma(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var base: u32;
    var value: i32;
    var choose: bool;
    var x: i32;
    var sequenced: i32;
    var target_: i32;
    var rhs: i32;
    var middle: i32;
    var selected: i32;
    var local: i32;
    var left: i32;
    var right: i32;
    var identity: i32;
    var position: u32;
    var effect: i32;
    var total: i32;
    var iteration: i32;
    var current: i32;
    var ticks: i32;
    var passes: i32;
    var argument: i32;
    var first: i32;
    var second: i32;

    let n_1 = n.value;
    let i = ((blockIdx.x * 64u) + threadIdx.x);
    if (i < n_1) {
        base = (i * 12u);
        let _e16 = input[i];
        value = _e16;
        choose = ((i % 2u) == 0u);
        let _e23 = value;
        x = _e23;
        let _e25 = x;
        x = (_e25 + 2i);
        let _e28 = x;
        x = (_e28 * 3i);
        let _e31 = x;
        sequenced = (_e31 - 1i);
        let _e35 = sequenced;
        let _e36 = base;
        out[_e36] = _e35;
        let _e39 = x;
        let _e40 = base;
        out[u32((_e40 + 1u))] = _e39;
        target_ = 0i;
        let _e47 = value;
        target_ = _e47;
        let _e48 = target_;
        target_ = (_e48 + 4i);
        let _e51 = target_;
        let _e52 = base;
        out[u32((_e52 + 2u))] = _e51;
        let _e57 = value;
        target_ = (_e57 + 1i);
        let _e60 = target_;
        rhs = (_e60 + 3i);
        let _e64 = rhs;
        let _e67 = target_;
        let _e69 = base;
        out[u32((_e69 + 3u))] = ((_e64 * 10i) + _e67);
        middle = 0i;
        let _e76 = choose;
        if _e76 {
            let _e77 = value;
            middle = (_e77 + 2i);
            let _e80 = middle;
            local = (_e80 + 3i);
        } else {
            let _e84 = value;
            local = (_e84 - 2i);
        }
        let _e89 = local;
        selected = _e89;
        let _e91 = selected;
        let _e94 = middle;
        let _e96 = base;
        out[u32((_e96 + 4u))] = ((_e91 * 10i) + _e94);
        let _e101 = value;
        left = _e101;
        let _e103 = value;
        right = (_e103 + 10i);
        let _e107 = value;
        consume(_e107);
        let _e108 = choose;
        if _e108 {
            let _e109 = left;
            left = (_e109 + 3i);
        } else {
            let _e112 = right;
            right = (_e112 + 3i);
        }
        let _e115 = left;
        let _e118 = right;
        let _e120 = base;
        out[u32((_e120 + 5u))] = ((_e115 * 100i) + _e118);
        let _e125 = value;
        identity = _e125;
        let _e127 = identity;
        identity = (_e127 + 1i);
        consume(_e127);
        let _e130 = identity;
        identity = (_e130 + 1i);
        let _e133 = identity;
        let _e134 = base;
        out[u32((_e134 + 6u))] = _e133;
        let _e139 = base;
        position = (_e139 + 4u);
        let _e143 = position;
        position = (_e143 + 2u);
        let _e146 = value;
        let _e151 = position;
        position = (_e151 + u32(1i));
        let _e155 = position;
        out[_e155] = ((_e146 * 2i) + 2i);
        let _e157 = value;
        effect = _e157;
        let _e159 = effect;
        effect = (_e159 + 1i);
        consume(_e159);
        let _e162 = effect;
        effect = (_e162 + 1i);
        consume(_e162);
        let _e165 = effect;
        effect = (_e165 + 1i);
        consume(_e165);
        let _e168 = effect;
        effect = (_e168 + 1i);
        consume(_e168);
        let _e171 = effect;
        let _e172 = base;
        out[u32((_e172 + 8u))] = _e171;
        total = 0i;
        {
            iteration = 0i;
            let _e181 = value;
            current = _e181;
            loop {
                let _e183 = iteration;
                if (_e183 < 4i) {
                } else {
                    break;
                }
                let _e186 = iteration;
                if (_e186 != 1i) {
                    let _e189 = current;
                    let _e190 = total;
                    total = (_e190 + _e189);
                } else {
                    continue;
                }
                continuing {
                    let _e192 = iteration;
                    iteration = (_e192 + 1i);
                    let _e195 = current;
                    current = (_e195 + 2i);
                }
            }
        }
        let _e198 = total;
        let _e199 = base;
        out[u32((_e199 + 9u))] = _e198;
        let _e204 = value;
        ticks = _e204;
        passes = 0i;
        {
            let _e208 = value;
            ticks = (_e208 + 1i);
            passes = 0i;
            loop {
                let _e212 = passes;
                passes = (_e212 + 1i);
                let _e215 = passes;
                if (_e215 < 4i) {
                } else {
                    break;
                }
                continuing {
                    let _e218 = ticks;
                    ticks = (_e218 + 2i);
                }
            }
        }
        let _e221 = ticks;
        let _e224 = passes;
        let _e226 = base;
        out[u32((_e226 + 10u))] = ((_e221 * 10i) + _e224);
        let _e231 = value;
        argument = _e231;
        let _e233 = argument;
        argument = (_e233 + 1i);
        let _e236 = argument;
        let _e238 = pair_add(_e236, 2i);
        first = _e238;
        let _e240 = first;
        let _e242 = pair_add(_e240, 3i);
        second = _e242;
        let _e244 = second;
        let _e247 = argument;
        let _e249 = base;
        out[u32((_e249 + 11u))] = ((_e244 * 10i) + _e247);
    }
}
