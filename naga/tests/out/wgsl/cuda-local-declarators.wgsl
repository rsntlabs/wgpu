struct type_3 {
    value: u32,
}

@group(0) @binding(0)
var<storage, read_write> out: array<i32>;
@group(0) @binding(1)
var<storage> input: array<i32>;
@group(0) @binding(2)
var<uniform> n: type_3;

fn cached_type(value_1: i32) -> i32 {
    let next = (value_1 + 1i);
    let result = (next * 2i);
    return result;
}

fn pair_add(left: i32, right: i32) -> i32 {
    return (left + right);
}

@compute @workgroup_size(64, 1, 1)
fn local_declarators(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var base: u32;
    var value: i32;
    var first: i32;
    var second: i32;
    var third: i32;
    var omitted: i32;
    var initialized: i32;
    var final_: i32;
    var fixed: i32;
    var fixed_next: i32;
    var alias_first: i32;
    var alias_next: i32;
    var positive: bool;
    var same: bool;
    var local: bool;
    var low: f32;
    var high: f32;
    var start: u32;
    var finish: u32;
    var outside: i32;
    var outside_1: i32;
    var derived: i32;
    var total: i32;
    var iteration: i32;
    var seed: i32;
    var term: i32;
    var copied: i32;
    var from_call: i32;
    var from_prior: i32;

    let n_1 = n.value;
    let i = ((blockIdx.x * 64u) + threadIdx.x);
    if (i < n_1) {
        base = (i * 12u);
        let _e16 = input[i];
        value = _e16;
        let _e18 = value;
        value = (_e18 + 1i);
        first = _e18;
        let _e22 = value;
        value = (_e22 + 1i);
        second = _e22;
        let _e26 = value;
        third = _e26;
        let _e28 = first;
        let _e31 = second;
        let _e35 = third;
        let _e37 = base;
        out[_e37] = (((_e28 * 100i) + (_e31 * 10i)) + _e35);
        let _e40 = value;
        let _e41 = base;
        out[u32((_e41 + 1u))] = _e40;
        let _e46 = value;
        initialized = (_e46 + 3i);
        let _e50 = initialized;
        omitted = (_e50 + 2i);
        let _e54 = omitted;
        let _e55 = initialized;
        final_ = (_e54 + _e55);
        let _e58 = final_;
        let _e59 = base;
        out[u32((_e59 + 2u))] = _e58;
        let _e64 = value;
        fixed = (_e64 + 1i);
        let _e68 = fixed;
        fixed_next = (_e68 + 2i);
        let _e72 = fixed_next;
        let _e73 = base;
        out[u32((_e73 + 3u))] = _e72;
        let _e78 = value;
        alias_first = (_e78 + 4i);
        let _e82 = alias_first;
        alias_next = (_e82 + 1i);
        let _e86 = alias_next;
        let _e87 = base;
        out[u32((_e87 + 4u))] = _e86;
        let _e92 = value;
        positive = (_e92 > 0i);
        let _e96 = positive;
        local = _e96;
        if _e96 {
            let _e99 = input[i];
            let _e102 = value;
            local = (_e102 == (_e99 + 2i));
        }
        let _e104 = local;
        same = _e104;
        let _e106 = same;
        let _e107 = base;
        out[u32((_e107 + 5u))] = i32(_e106);
        let _e113 = value;
        low = (f32(_e113) * 0.5f);
        let _e118 = low;
        high = (_e118 + 1.5f);
        let _e122 = high;
        let _e126 = base;
        out[u32((_e126 + 6u))] = i32((_e122 * 2f));
        start = (i % 5u);
        let _e134 = start;
        finish = (_e134 + 3u);
        let _e138 = finish;
        let _e139 = base;
        out[u32((_e139 + 7u))] = i32(_e138);
        let _e145 = value;
        let _e146 = cached_type(_e145);
        let _e147 = base;
        out[u32((_e147 + 8u))] = _e146;
        let _e152 = value;
        outside = _e152;
        {
            let _e154 = value;
            outside_1 = (_e154 + 5i);
            let _e158 = outside_1;
            derived = (_e158 + 2i);
            let _e162 = derived;
            let _e163 = base;
            out[u32((_e163 + 9u))] = _e162;
        }
        total = 0i;
        {
            iteration = 0i;
            let _e172 = value;
            seed = _e172;
            loop {
                let _e174 = iteration;
                if (_e174 < 4i) {
                } else {
                    break;
                }
                let _e177 = iteration;
                if (_e177 == 1i) {
                    continue;
                }
                let _e180 = seed;
                let _e181 = iteration;
                term = (_e180 + _e181);
                let _e184 = term;
                copied = _e184;
                let _e186 = copied;
                let _e187 = total;
                total = (_e187 + _e186);
                continuing {
                    let _e189 = iteration;
                    iteration = (_e189 + 1i);
                }
            }
        }
        let _e192 = total;
        let _e193 = base;
        out[u32((_e193 + 10u))] = _e192;
        let _e198 = value;
        let _e200 = pair_add(_e198, 2i);
        from_call = _e200;
        let _e202 = from_call;
        let _e204 = pair_add(_e202, 3i);
        from_prior = _e204;
        let _e206 = from_prior;
        let _e207 = outside;
        let _e209 = base;
        out[u32((_e209 + 11u))] = (_e206 + _e207);
    }
}
