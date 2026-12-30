@group(0) @binding(0)
var<storage, read_write> output: array<i32>;
@group(0) @binding(1)
var<storage> input: array<i32>;

@compute @workgroup_size(4, 1, 1)
fn void_casts(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var value: i32;
    var index: i32;
    var local: u32;
    var local_1: u32;
    var turn: i32;
    var Count: i32;
    var array_: array<i32, 3>;
    var step_: i32;
    var previous: i32;
    var step_1: i32;
    var previous_1: i32;
    var local_2: i32;

    let lane = threadIdx.x;
    let base = (4u + (lane * 8u));
    value = (i32(lane) + 1i);
    let _e10 = value;
    value = (_e10 + 1i);
    let _e13 = value;
    value = (_e13 + 1i);
    let _e16 = value;
    value = (_e16 + 1i);
    let _e19 = value;
    output[base] = _e19;
    let choose = ((lane & 1u) == 0u);
    if choose {
        step_ = i32();
        previous = i32();
        step_ = 3i;
        let _e32 = value;
        previous = _e32;
        let _e34 = step_;
        let _e35 = value;
        value = (_e35 + _e34);
    } else {
        step_1 = i32();
        previous_1 = i32();
        step_1 = 7i;
        let _e43 = value;
        previous_1 = _e43;
        let _e45 = step_1;
        let _e46 = value;
        value = (_e46 + _e45);
    }
    let _e48 = value;
    output[u32((base + 1u))] = _e48;
    let _e53 = value;
    value = (_e53 + 1i);
    let _e56 = value;
    value = (_e56 + 1i);
    let _e59 = value;
    output[u32((base + 2u))] = _e59;
    index = 0i;
    let _e66 = index;
    index = (_e66 + 1i);
    local = u32(_e66);
    let _e71 = index;
    index = (_e71 + 1i);
    local_1 = u32(_e71);
    let _e76 = index;
    output[u32((base + 3u))] = _e76;
    let _e85 = input[u32(0i)];
    output[u32((base + 4u))] = _e85;
    local_2 = i32();
    let _e92 = value;
    local_2 = _e92;
    let _e94 = local_2;
    value = (_e94 + 1i);
    let _e97 = value;
    output[u32((base + 5u))] = _e97;
    {
        turn = 0i;
        loop {
            let _e104 = turn;
            if (_e104 < 2i) {
            } else {
                break;
            }
            let _e107 = value;
            value = (_e107 + 1i);
            continuing {
                let _e110 = turn;
                turn = (_e110 + 1i);
            }
        }
    }
    let _e113 = value;
    output[u32((base + 6u))] = _e113;
    Count = 3i;
    array_ = array<i32, 3>();
    let _e124 = array_[2i];
    output[u32((base + 7u))] = _e124;
}
