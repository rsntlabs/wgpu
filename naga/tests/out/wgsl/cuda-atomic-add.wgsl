@group(0) @binding(0)
var<storage, read_write> output: array<atomic<i32>>;

@compute @workgroup_size(1, 1, 1)
fn kernel() {
    var index: u32;
    var amount: i32;
    var local: bool;
    var local_1: u32;
    var local_2: bool;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;
    var local_6: i32;

    let before = atomicLoad((&output[u32(0i)]));
    let previous = atomicAdd((&output[u32(0u)]), -(3i));
    atomicStore((&output[u32(1i)]), before);
    atomicStore((&output[u32(2i)]), previous);
    let _e22 = atomicAdd((&output[u32(0u)]), i32(2.75f));
    let _e26 = atomicLoad((&output[u32(0i)]));
    atomicStore((&output[u32(3i)]), _e26);
    atomicStore((&output[u32(0i)]), 11i);
    let _e38 = atomicAdd((&output[u32(0u)]), 4i);
    atomicStore((&output[u32(4i)]), _e38);
    let _e45 = atomicLoad((&output[u32(0i)]));
    atomicStore((&output[u32(5i)]), _e45);
    index = u32(8i);
    amount = 3i;
    let _e54 = index;
    index = (_e54 + u32(1i));
    let _e58 = amount;
    amount = (_e58 + 1i);
    let _e62 = atomicAdd((&output[_e54]), _e58);
    atomicStore((&output[u32(6i)]), _e62);
    let _e66 = index;
    atomicStore((&output[u32(7i)]), i32(_e66));
    let _e71 = amount;
    atomicStore((&output[u32(9i)]), _e71);
    local = false;
    if false {
        local_1 = u32(8i);
        let _e80 = local_1;
        let _e83 = atomicAdd((&output[_e80]), 100i);
        local = (_e83 != 0i);
    }
    let skipped = local;
    local_2 = true;
    if true {
    } else {
        local_3 = u32(8i);
        let _e92 = local_3;
        let _e95 = atomicAdd((&output[_e92]), 100i);
        local_2 = (_e95 != 0i);
    }
    let ready = local_2;
    atomicStore((&output[u32(10i)]), (i32(skipped) + i32(ready)));
    let _e110 = atomicAdd((&output[u32(0u)]), -(20i));
    atomicStore((&output[u32(11i)]), _e110);
    let _e117 = atomicLoad((&output[u32(0i)]));
    atomicStore((&output[u32(12i)]), _e117);
    let _e124 = atomicLoad((&output[u32(7i)]));
    if (_e124 == 9i) {
        local_4 = u32(8i);
        let _e130 = local_4;
        let _e133 = atomicAdd((&output[_e130]), 2i);
        local_6 = _e133;
    } else {
        local_5 = u32(15i);
        let _e138 = local_5;
        let _e141 = atomicAdd((&output[_e138]), 100i);
        local_6 = _e141;
    }
    let _e144 = local_6;
    atomicStore((&output[u32(13i)]), _e144);
    let _e151 = atomicLoad((&output[u32(8i)]));
    atomicStore((&output[u32(14i)]), _e151);
}
