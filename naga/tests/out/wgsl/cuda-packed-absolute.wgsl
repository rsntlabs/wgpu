@group(0) @binding(0)
var<storage, read_write> output: array<u32>;
@group(0) @binding(1)
var<storage> input: array<u32>;

@compute @workgroup_size(64, 1, 1)
fn packed_absolute(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var row: u32;
    var value: u32;
    var base: u32;
    var value_1: u32;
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
            let _e15 = input[u32((1u + _e10))];
            value = _e15;
            let _e17 = row;
            base = (4u + (_e17 * 4u));
            let _e23 = value;
            let _e25 = (_e23 & 65535u);
            let _e33 = ((_e23 >> 16u) & 65535u);
            let _e39 = base;
            output[_e39] = (select(_e25, (65536u - _e25), (_e25 >= 32768u)) | (select(_e33, (65536u - _e33), (_e33 >= 32768u)) << 16u));
            let _e42 = value;
            let _e44 = (_e42 & 255u);
            let _e52 = ((_e42 >> 8u) & 255u);
            let _e60 = ((_e42 >> 16u) & 255u);
            let _e68 = ((_e42 >> 24u) & 255u);
            let _e74 = base;
            output[u32((_e74 + 1u))] = (((select(_e44, (256u - _e44), (_e44 >= 128u)) | (select(_e52, (256u - _e52), (_e52 >= 128u)) << 8u)) | (select(_e60, (256u - _e60), (_e60 >= 128u)) << 16u)) | (select(_e68, (256u - _e68), (_e68 >= 128u)) << 24u));
            let _e79 = value;
            let _e81 = (_e79 & 65535u);
            let _e91 = ((_e79 >> 16u) & 65535u);
            let _e98 = base;
            output[u32((_e98 + 2u))] = (min(select(_e81, (65536u - _e81), (_e81 >= 32768u)), 32767u) | (min(select(_e91, (65536u - _e91), (_e91 >= 32768u)), 32767u) << 16u));
            let _e103 = value;
            let _e105 = (_e103 & 255u);
            let _e115 = ((_e103 >> 8u) & 255u);
            let _e124 = ((_e103 >> 16u) & 255u);
            let _e133 = ((_e103 >> 24u) & 255u);
            let _e140 = base;
            output[u32((_e140 + 3u))] = (((min(select(_e105, (256u - _e105), (_e105 >= 128u)), 127u) | (min(select(_e115, (256u - _e115), (_e115 >= 128u)), 127u) << 8u)) | (min(select(_e124, (256u - _e124), (_e124 >= 128u)), 127u) << 16u)) | (min(select(_e133, (256u - _e133), (_e133 >= 128u)), 127u) << 24u));
            continuing {
                let _e145 = row;
                row = (_e145 + 64u);
            }
        }
    }
    let base_1 = ((4u + (count * 4u)) + (lane * 17u));
    value_1 = 1u;
    let _e157 = value_1;
    value_1 = (_e157 + u32(1i));
    let _e164 = ((_e157 * 16909060u) ^ 2164195711u);
    let _e166 = (_e164 & 65535u);
    let _e174 = ((_e164 >> 16u) & 65535u);
    output[base_1] = (select(_e166, (65536u - _e166), (_e166 >= 32768u)) | (select(_e174, (65536u - _e174), (_e174 >= 32768u)) << 16u));
    let _e182 = value_1;
    value_1 = (_e182 + u32(1i));
    let _e189 = ((_e182 * 16909060u) ^ 2164195711u);
    let _e191 = (_e189 & 255u);
    let _e199 = ((_e189 >> 8u) & 255u);
    let _e207 = ((_e189 >> 16u) & 255u);
    let _e215 = ((_e189 >> 24u) & 255u);
    output[u32((base_1 + 1u))] = (((select(_e191, (256u - _e191), (_e191 >= 128u)) | (select(_e199, (256u - _e199), (_e199 >= 128u)) << 8u)) | (select(_e207, (256u - _e207), (_e207 >= 128u)) << 16u)) | (select(_e215, (256u - _e215), (_e215 >= 128u)) << 24u));
    let _e225 = value_1;
    value_1 = (_e225 + u32(1i));
    let _e232 = ((_e225 * 16909060u) ^ 2164195711u);
    let _e234 = (_e232 & 65535u);
    let _e244 = ((_e232 >> 16u) & 65535u);
    output[u32((base_1 + 2u))] = (min(select(_e234, (65536u - _e234), (_e234 >= 32768u)), 32767u) | (min(select(_e244, (65536u - _e244), (_e244 >= 32768u)), 32767u) << 16u));
    let _e255 = value_1;
    value_1 = (_e255 + u32(1i));
    let _e262 = ((_e255 * 16909060u) ^ 2164195711u);
    let _e264 = (_e262 & 255u);
    let _e274 = ((_e262 >> 8u) & 255u);
    let _e283 = ((_e262 >> 16u) & 255u);
    let _e292 = ((_e262 >> 24u) & 255u);
    output[u32((base_1 + 3u))] = (((min(select(_e264, (256u - _e264), (_e264 >= 128u)), 127u) | (min(select(_e274, (256u - _e274), (_e274 >= 128u)), 127u) << 8u)) | (min(select(_e283, (256u - _e283), (_e283 >= 128u)), 127u) << 16u)) | (min(select(_e292, (256u - _e292), (_e292 >= 128u)), 127u) << 24u));
    let _e303 = value_1;
    value_1 = (_e303 + u32(1i));
    let _e308 = (_e303 & 255u);
    let _e316 = ((_e303 >> 8u) & 255u);
    let _e324 = ((_e303 >> 16u) & 255u);
    let _e332 = ((_e303 >> 24u) & 255u);
    let _e337 = (((select(_e308, (256u - _e308), (_e308 >= 128u)) | (select(_e316, (256u - _e316), (_e316 >= 128u)) << 8u)) | (select(_e324, (256u - _e324), (_e324 >= 128u)) << 16u)) | (select(_e332, (256u - _e332), (_e332 >= 128u)) << 24u));
    let _e339 = (_e337 & 255u);
    let _e347 = ((_e337 >> 8u) & 255u);
    let _e355 = ((_e337 >> 16u) & 255u);
    let _e363 = ((_e337 >> 24u) & 255u);
    output[u32((base_1 + 4u))] = (((select(_e339, (256u - _e339), (_e339 >= 128u)) | (select(_e347, (256u - _e347), (_e347 >= 128u)) << 8u)) | (select(_e355, (256u - _e355), (_e355 >= 128u)) << 16u)) | (select(_e363, (256u - _e363), (_e363 >= 128u)) << 24u));
    if ((lane & 1u) == 0u) {
        let _e377 = value_1;
        value_1 = (_e377 + u32(1i));
        let _e382 = (_e377 & 255u);
        let _e392 = ((_e377 >> 8u) & 255u);
        let _e401 = ((_e377 >> 16u) & 255u);
        let _e410 = ((_e377 >> 24u) & 255u);
        local = (((min(select(_e382, (256u - _e382), (_e382 >= 128u)), 127u) | (min(select(_e392, (256u - _e392), (_e392 >= 128u)), 127u) << 8u)) | (min(select(_e401, (256u - _e401), (_e401 >= 128u)), 127u) << 16u)) | (min(select(_e410, (256u - _e410), (_e410 >= 128u)), 127u) << 24u));
    } else {
        local = 0u;
    }
    let _e420 = value_1;
    output[u32((base_1 + 5u))] = _e420;
    local_1 = false;
    if false {
        let _e427 = value_1;
        value_1 = (_e427 + u32(1i));
        let _e432 = (_e427 & 65535u);
        let _e440 = ((_e427 >> 16u) & 65535u);
        local_1 = ((select(_e432, (65536u - _e432), (_e432 >= 32768u)) | (select(_e440, (65536u - _e440), (_e440 >= 32768u)) << 16u)) != 0u);
    }
    local_2 = true;
    if true {
    } else {
        let _e450 = value_1;
        value_1 = (_e450 + u32(1i));
        let _e455 = (_e450 & 255u);
        let _e463 = ((_e450 >> 8u) & 255u);
        let _e471 = ((_e450 >> 16u) & 255u);
        let _e479 = ((_e450 >> 24u) & 255u);
        local_2 = ((((select(_e455, (256u - _e455), (_e455 >= 128u)) | (select(_e463, (256u - _e463), (_e463 >= 128u)) << 8u)) | (select(_e471, (256u - _e471), (_e471 >= 128u)) << 16u)) | (select(_e479, (256u - _e479), (_e479 >= 128u)) << 24u)) != 0u);
    }
    let _e487 = value_1;
    value_1 = (_e487 + u32(1i));
    let _e491 = value_1;
    output[u32((base_1 + 6u))] = _e491;
    index = 1u;
    let _e498 = index;
    index = (_e498 + u32(1i));
    let _e503 = input[_e498];
    let _e505 = (_e503 & 65535u);
    let _e515 = ((_e503 >> 16u) & 65535u);
    output[u32((base_1 + 7u))] = (min(select(_e505, (65536u - _e505), (_e505 >= 32768u)), 32767u) | (min(select(_e515, (65536u - _e515), (_e515 >= 32768u)), 32767u) << 16u));
    let _e526 = index;
    output[u32((base_1 + 8u))] = _e526;
    let _e533 = (2147516416u & 65535u);
    let _e541 = ((2147516416u >> 16u) & 65535u);
    output[u32((base_1 + 9u))] = (select(_e533, (65536u - _e533), (_e533 >= 32768u)) | (select(_e541, (65536u - _e541), (_e541 >= 32768u)) << 16u));
    let _e553 = (2147516416u & 65535u);
    let _e563 = ((2147516416u >> 16u) & 65535u);
    output[u32((base_1 + 10u))] = (min(select(_e553, (65536u - _e553), (_e553 >= 32768u)), 32767u) | (min(select(_e563, (65536u - _e563), (_e563 >= 32768u)), 32767u) << 16u));
    let _e576 = (2155905152u & 255u);
    let _e584 = ((2155905152u >> 8u) & 255u);
    let _e592 = ((2155905152u >> 16u) & 255u);
    let _e600 = ((2155905152u >> 24u) & 255u);
    output[u32((base_1 + 11u))] = (((select(_e576, (256u - _e576), (_e576 >= 128u)) | (select(_e584, (256u - _e584), (_e584 >= 128u)) << 8u)) | (select(_e592, (256u - _e592), (_e592 >= 128u)) << 16u)) | (select(_e600, (256u - _e600), (_e600 >= 128u)) << 24u));
    let _e612 = (2155905152u & 255u);
    let _e622 = ((2155905152u >> 8u) & 255u);
    let _e631 = ((2155905152u >> 16u) & 255u);
    let _e640 = ((2155905152u >> 24u) & 255u);
    output[u32((base_1 + 12u))] = (((min(select(_e612, (256u - _e612), (_e612 >= 128u)), 127u) | (min(select(_e622, (256u - _e622), (_e622 >= 128u)), 127u) << 8u)) | (min(select(_e631, (256u - _e631), (_e631 >= 128u)), 127u) << 16u)) | (min(select(_e640, (256u - _e640), (_e640 >= 128u)), 127u) << 24u));
    let _e653 = (2147516416u & 65535u);
    let _e661 = ((2147516416u >> 16u) & 65535u);
    let _e666 = (select(_e653, (65536u - _e653), (_e653 >= 32768u)) | (select(_e661, (65536u - _e661), (_e661 >= 32768u)) << 16u));
    let _e668 = (_e666 & 65535u);
    let _e676 = ((_e666 >> 16u) & 65535u);
    output[u32((base_1 + 13u))] = (select(_e668, (65536u - _e668), (_e668 >= 32768u)) | (select(_e676, (65536u - _e676), (_e676 >= 32768u)) << 16u));
    let _e688 = (2155905152u & 255u);
    let _e696 = ((2155905152u >> 8u) & 255u);
    let _e704 = ((2155905152u >> 16u) & 255u);
    let _e712 = ((2155905152u >> 24u) & 255u);
    let _e717 = (((select(_e688, (256u - _e688), (_e688 >= 128u)) | (select(_e696, (256u - _e696), (_e696 >= 128u)) << 8u)) | (select(_e704, (256u - _e704), (_e704 >= 128u)) << 16u)) | (select(_e712, (256u - _e712), (_e712 >= 128u)) << 24u));
    let _e719 = (_e717 & 255u);
    let _e727 = ((_e717 >> 8u) & 255u);
    let _e735 = ((_e717 >> 16u) & 255u);
    let _e743 = ((_e717 >> 24u) & 255u);
    output[u32((base_1 + 14u))] = (((select(_e719, (256u - _e719), (_e719 >= 128u)) | (select(_e727, (256u - _e727), (_e727 >= 128u)) << 8u)) | (select(_e735, (256u - _e735), (_e735 >= 128u)) << 16u)) | (select(_e743, (256u - _e743), (_e743 >= 128u)) << 24u));
    let _e755 = (2147516416u & 65535u);
    let _e765 = ((2147516416u >> 16u) & 65535u);
    let _e771 = (min(select(_e755, (65536u - _e755), (_e755 >= 32768u)), 32767u) | (min(select(_e765, (65536u - _e765), (_e765 >= 32768u)), 32767u) << 16u));
    let _e773 = (_e771 & 65535u);
    let _e783 = ((_e771 >> 16u) & 65535u);
    output[u32((base_1 + 15u))] = (min(select(_e773, (65536u - _e773), (_e773 >= 32768u)), 32767u) | (min(select(_e783, (65536u - _e783), (_e783 >= 32768u)), 32767u) << 16u));
    let _e796 = (2155905152u & 255u);
    let _e806 = ((2155905152u >> 8u) & 255u);
    let _e815 = ((2155905152u >> 16u) & 255u);
    let _e824 = ((2155905152u >> 24u) & 255u);
    let _e830 = (((min(select(_e796, (256u - _e796), (_e796 >= 128u)), 127u) | (min(select(_e806, (256u - _e806), (_e806 >= 128u)), 127u) << 8u)) | (min(select(_e815, (256u - _e815), (_e815 >= 128u)), 127u) << 16u)) | (min(select(_e824, (256u - _e824), (_e824 >= 128u)), 127u) << 24u));
    let _e832 = (_e830 & 255u);
    let _e842 = ((_e830 >> 8u) & 255u);
    let _e851 = ((_e830 >> 16u) & 255u);
    let _e860 = ((_e830 >> 24u) & 255u);
    output[u32((base_1 + 16u))] = (((min(select(_e832, (256u - _e832), (_e832 >= 128u)), 127u) | (min(select(_e842, (256u - _e842), (_e842 >= 128u)), 127u) << 8u)) | (min(select(_e851, (256u - _e851), (_e851 >= 128u)), 127u) << 16u)) | (min(select(_e860, (256u - _e860), (_e860 >= 128u)), 127u) << 24u));
}
