@group(0) @binding(0)
var<storage> input: array<i32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;

@compute @workgroup_size(4, 1, 1)
fn switch_initializers(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var state: i32;
    var bias: i32;
    var key: i32;
    var key_1: i32;
    var One: i32;
    var pass_: i32;
    var selected: i32;
    var counter: i32;
    var inner: i32;

    let lane = threadIdx.x;
    let base = (4u + (lane * 16u));
    let seed = input[lane];
    state = (i32(lane) + 1i);
    switch seed {
        case 0: {
            let _e13 = state;
            state = (_e13 + 1i);
            break;
        }
        default: {
            let _e16 = state;
            state = (_e16 + 2i);
        }
    }
    let _e19 = state;
    output[base] = u32(_e19);
    let _e23 = state;
    state = (_e23 + 1i);
    switch seed {
        case 0: {
            let _e26 = state;
            state = (_e26 + 10i);
            break;
        }
        case 1: {
            let _e29 = state;
            state = (_e29 + 20i);
            let _e32 = state;
            state = (_e32 + 30i);
            break;
        }
        case 2: {
            let _e35 = state;
            state = (_e35 + 30i);
            break;
        }
        default: {
            let _e38 = state;
            state = (_e38 + 40i);
        }
    }
    let _e41 = state;
    output[u32((base + 1u))] = u32(_e41);
    bias = 5i;
    switch seed {
        case 0: {
            let _e49 = bias;
            output[u32((base + 2u))] = u32(_e49);
            break;
        }
        case 1: {
            let _e55 = bias;
            output[u32((base + 2u))] = u32((_e55 + seed));
            break;
        }
        default: {
            let _e62 = bias;
            output[u32((base + 2u))] = u32((_e62 + seed));
        }
    }
    let key_2 = (seed + 1i);
    switch key_2 {
        case 1: {
            let _e71 = state;
            state = (_e71 + 3i);
            break;
        }
        default: {
            let _e74 = state;
            state = (_e74 + 4i);
        }
    }
    let _e77 = state;
    output[u32((base + 3u))] = u32(_e77);
    let _e83 = state;
    switch _e83 {
        default: {
            let _e84 = state;
            state = (_e84 + 7i);
        }
    }
    let _e87 = state;
    output[u32((base + 4u))] = u32(_e87);
    key = 99i;
    switch seed {
        case 0: {
            output[u32((base + 5u))] = u32((seed + 10i));
            break;
        }
        default: {
            output[u32((base + 5u))] = u32((seed + 20i));
        }
    }
    let _e109 = key;
    output[u32((base + 6u))] = u32(_e109);
    switch seed {
        default: {
            {
                {
                    key_1 = 9i;
                    let _e117 = key_1;
                    let _e118 = state;
                    state = (_e118 + _e117);
                }
                output[u32((base + 7u))] = u32((seed + 30i));
            }
        }
    }
    let _e127 = state;
    output[u32((base + 8u))] = u32(_e127);
    One = 1i;
    switch seed {
        case 1: {
            let _e135 = state;
            state = (_e135 + 1i);
            break;
        }
        default: {
            let _e138 = state;
            state = (_e138 + 2i);
        }
    }
    let _e141 = state;
    output[u32((base + 9u))] = u32(_e141);
    {
        pass_ = 0i;
        loop {
            let _e149 = pass_;
            if (_e149 < 4i) {
            } else {
                break;
            }
            let _e152 = pass_;
            selected = _e152;
            let _e154 = selected;
            switch _e154 {
                case 1: {
                    continue;
                }
                case 2: {
                    let _e155 = state;
                    state = (_e155 + 10i);
                    break;
                }
                default: {
                    let _e158 = state;
                    state = (_e158 + 1i);
                }
            }
            let _e161 = state;
            state = (_e161 + 2i);
            continuing {
                let _e164 = pass_;
                pass_ = (_e164 + 1i);
            }
        }
    }
    let _e167 = state;
    output[u32((base + 10u))] = u32(_e167);
    counter = 0i;
    let _e175 = counter;
    counter = (_e175 + 1i);
    let _e178 = state;
    state = (_e178 + 2i);
    switch seed {
        default: {
            let _e181 = state;
            state = (_e181 + 3i);
        }
    }
    let _e184 = counter;
    output[u32((base + 11u))] = u32(_e184);
    let _e190 = state;
    output[u32((base + 12u))] = u32(_e190);
    switch seed {
        case 0: {
            inner = (seed + 1i);
            let _e199 = inner;
            switch _e199 {
                default: {
                    let _e200 = inner;
                    let _e201 = state;
                    state = (_e201 + _e200);
                }
            }
            break;
        }
        default: {
            let _e203 = state;
            state = (_e203 + 4i);
        }
    }
    let _e206 = state;
    output[u32((base + 13u))] = u32(_e206);
    output[u32((base + 14u))] = u32(seed);
    let _e217 = counter;
    output[u32((base + 15u))] = u32(_e217);
}
