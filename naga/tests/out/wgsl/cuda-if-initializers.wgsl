@group(0) @binding(0)
var<storage> input: array<i32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;

@compute @workgroup_size(4, 1, 1)
fn if_initializers(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var state: i32;
    var index: i32;
    var header: i32;
    var header_1: i32;
    var header_2: i32;
    var pass_: i32;
    var selected: i32;
    var selected_1: i32;
    var read_: i32;

    let lane = threadIdx.x;
    let base = (4u + (lane * 16u));
    let seed = input[lane];
    let other = input[u32((lane + 4u))];
    state = (i32(lane) + 1i);
    if (seed > 0i) {
        let _e20 = state;
        state = (_e20 + 10i);
    } else {
        let _e23 = state;
        state = (_e23 + 20i);
    }
    let _e26 = state;
    output[base] = u32(_e26);
    let _e30 = state;
    state = (_e30 + 1i);
    if false {
        let _e34 = state;
        state = (_e34 + 99i);
    } else {
        let _e37 = state;
        output[u32((base + 1u))] = u32(_e37);
    }
    index = 0i;
    let _e45 = index;
    index = (_e45 + 1i);
    let _e48 = state;
    state = (_e48 + 2i);
    if (seed < other) {
        let _e52 = state;
        state = (_e52 + 3i);
    } else {
        let _e55 = state;
        state = (_e55 + 5i);
    }
    let _e58 = index;
    output[u32((base + 2u))] = u32(_e58);
    let _e64 = state;
    output[u32((base + 3u))] = u32(_e64);
    if (seed < other) {
        output[u32((base + 4u))] = u32((seed + 100i));
    } else {
        output[u32((base + 4u))] = u32((other + 200i));
    }
    if true {
        output[u32((base + 5u))] = u32((seed + 300i));
    }
    let _e93 = state;
    if (_e93 > 0i) {
        let _e96 = state;
        state = (_e96 + 7i);
    }
    let _e99 = state;
    output[u32((base + 6u))] = u32(_e99);
    header = 50i;
    if (seed > 0i) {
        output[u32((base + 7u))] = u32((seed + 400i));
    } else {
        header_1 = other;
        let _e117 = header_1;
        if (_e117 > 0i) {
            let _e120 = header_1;
            output[u32((base + 7u))] = u32((_e120 + 500i));
        } else {
            let _e128 = header_1;
            output[u32((base + 7u))] = u32((_e128 + 600i));
        }
    }
    let _e136 = header;
    output[u32((base + 8u))] = u32(_e136);
    if true {
        {
            header_2 = 9i;
            let _e145 = header_2;
            let _e146 = state;
            state = (_e146 + _e145);
        }
        output[u32((base + 9u))] = u32((seed + 20i));
    }
    let _e155 = state;
    output[u32((base + 10u))] = u32(_e155);
    {
        pass_ = 0i;
        loop {
            let _e163 = pass_;
            if (_e163 < 4i) {
            } else {
                break;
            }
            let _e166 = pass_;
            selected = _e166;
            let _e168 = selected;
            if (_e168 == 1i) {
                continue;
            }
            let _e171 = pass_;
            selected_1 = _e171;
            let _e173 = selected_1;
            if (_e173 == 3i) {
                break;
            }
            let _e176 = pass_;
            let _e179 = state;
            state = (_e179 + (_e176 + 1i));
            continuing {
                let _e181 = pass_;
                pass_ = (_e181 + 1i);
            }
        }
    }
    let _e184 = state;
    output[u32((base + 11u))] = u32(_e184);
    let _e190 = state;
    state = (_e190 + 1i);
    if true {
        let _e194 = state;
        output[u32((base + 12u))] = u32(_e194);
    }
    read_ = 0i;
    let _e202 = read_;
    read_ = (_e202 + 1i);
    let saved = input[u32((lane + u32(_e202)))];
    if (saved > 0i) {
        let _e212 = read_;
        output[u32((base + 13u))] = u32((_e212 + 100i));
    } else {
        let _e220 = read_;
        output[u32((base + 13u))] = u32((_e220 + 200i));
    }
    let _e228 = state;
    output[u32((base + 14u))] = u32(_e228);
    let _e234 = index;
    output[u32((base + 15u))] = u32(_e234);
}
