@group(0) @binding(0)
var<storage, read_write> output: array<u32>;
@group(0) @binding(1)
var<storage> input: array<u32>;

@compute @workgroup_size(64, 1, 1)
fn byte_perm(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var row: u32;
    var at: u32;
    var value: u32;
    var local: u32;
    var local_1: bool;
    var local_2: bool;
    var index: u32;
    var scale: u32;
    var bias: u32;
    var scale_1: u32;
    var bias_1: u32;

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
            let _e19 = at;
            let _e24 = input[u32((_e19 + 1u))];
            let _e25 = at;
            let _e30 = input[u32((_e25 + 2u))];
            let _e34 = ((_e30 >> 0u) & 7u);
            let _e51 = ((_e30 >> 4u) & 7u);
            let _e63 = ((_e30 >> 8u) & 7u);
            let _e75 = ((_e30 >> 12u) & 7u);
            let _e85 = row;
            output[u32((4u + _e85))] = ((((0u | (((select(_e24, _e18, (_e34 < 4u)) >> ((_e34 & 3u) * 8u)) & 255u) << 0u)) | (((select(_e24, _e18, (_e51 < 4u)) >> ((_e51 & 3u) * 8u)) & 255u) << 8u)) | (((select(_e24, _e18, (_e63 < 4u)) >> ((_e63 & 3u) * 8u)) & 255u) << 16u)) | (((select(_e24, _e18, (_e75 < 4u)) >> ((_e75 & 3u) * 8u)) & 255u) << 24u));
            continuing {
                let _e91 = row;
                row = (_e91 + 64u);
            }
        }
    }
    let base = ((4u + count) + (lane * 10u));
    value = 1u;
    scale = u32();
    bias = u32();
    scale = 16909060u;
    bias = 2164195711u;
    let _e109 = value;
    value = (_e109 + u32(1i));
    let _e113 = scale;
    let _e115 = bias;
    let _e116 = ((_e109 * _e113) ^ _e115);
    scale_1 = u32();
    bias_1 = u32();
    scale_1 = 50661129u;
    bias_1 = 4261576960u;
    let _e125 = value;
    value = (_e125 + u32(1i));
    let _e129 = scale_1;
    let _e131 = bias_1;
    let _e132 = ((_e125 * _e129) ^ _e131);
    let _e133 = value;
    value = (_e133 + u32(1i));
    let _e140 = ((_e133 * 258u) ^ 30006u);
    let _e144 = ((_e140 >> 0u) & 7u);
    let _e161 = ((_e140 >> 4u) & 7u);
    let _e173 = ((_e140 >> 8u) & 7u);
    let _e185 = ((_e140 >> 12u) & 7u);
    output[base] = ((((0u | (((select(_e132, _e116, (_e144 < 4u)) >> ((_e144 & 3u) * 8u)) & 255u) << 0u)) | (((select(_e132, _e116, (_e161 < 4u)) >> ((_e161 & 3u) * 8u)) & 255u) << 8u)) | (((select(_e132, _e116, (_e173 < 4u)) >> ((_e173 & 3u) * 8u)) & 255u) << 16u)) | (((select(_e132, _e116, (_e185 < 4u)) >> ((_e185 & 3u) * 8u)) & 255u) << 24u));
    if ((lane & 1u) == 0u) {
        let _e201 = value;
        value = (_e201 + u32(1i));
        let _e205 = value;
        value = (_e205 + u32(1i));
        let _e209 = value;
        value = (_e209 + u32(1i));
        let _e216 = ((_e209 >> 0u) & 7u);
        let _e233 = ((_e209 >> 4u) & 7u);
        let _e245 = ((_e209 >> 8u) & 7u);
        let _e257 = ((_e209 >> 12u) & 7u);
        local = ((((0u | (((select(_e205, _e201, (_e216 < 4u)) >> ((_e216 & 3u) * 8u)) & 255u) << 0u)) | (((select(_e205, _e201, (_e233 < 4u)) >> ((_e233 & 3u) * 8u)) & 255u) << 8u)) | (((select(_e205, _e201, (_e245 < 4u)) >> ((_e245 & 3u) * 8u)) & 255u) << 16u)) | (((select(_e205, _e201, (_e257 < 4u)) >> ((_e257 & 3u) * 8u)) & 255u) << 24u));
    } else {
        local = 0u;
    }
    let _e270 = value;
    output[u32((base + 1u))] = _e270;
    local_1 = false;
    if false {
        let _e277 = value;
        value = (_e277 + u32(1i));
        let _e281 = value;
        value = (_e281 + u32(1i));
        let _e285 = value;
        value = (_e285 + u32(1i));
        let _e292 = ((_e285 >> 0u) & 7u);
        let _e309 = ((_e285 >> 4u) & 7u);
        let _e321 = ((_e285 >> 8u) & 7u);
        let _e333 = ((_e285 >> 12u) & 7u);
        local_1 = (((((0u | (((select(_e281, _e277, (_e292 < 4u)) >> ((_e292 & 3u) * 8u)) & 255u) << 0u)) | (((select(_e281, _e277, (_e309 < 4u)) >> ((_e309 & 3u) * 8u)) & 255u) << 8u)) | (((select(_e281, _e277, (_e321 < 4u)) >> ((_e321 & 3u) * 8u)) & 255u) << 16u)) | (((select(_e281, _e277, (_e333 < 4u)) >> ((_e333 & 3u) * 8u)) & 255u) << 24u)) != 0u);
    }
    local_2 = true;
    if true {
    } else {
        let _e347 = value;
        value = (_e347 + u32(1i));
        let _e351 = value;
        value = (_e351 + u32(1i));
        let _e355 = value;
        value = (_e355 + u32(1i));
        let _e362 = ((_e355 >> 0u) & 7u);
        let _e379 = ((_e355 >> 4u) & 7u);
        let _e391 = ((_e355 >> 8u) & 7u);
        let _e403 = ((_e355 >> 12u) & 7u);
        local_2 = (((((0u | (((select(_e351, _e347, (_e362 < 4u)) >> ((_e362 & 3u) * 8u)) & 255u) << 0u)) | (((select(_e351, _e347, (_e379 < 4u)) >> ((_e379 & 3u) * 8u)) & 255u) << 8u)) | (((select(_e351, _e347, (_e391 < 4u)) >> ((_e391 & 3u) * 8u)) & 255u) << 16u)) | (((select(_e351, _e347, (_e403 < 4u)) >> ((_e403 & 3u) * 8u)) & 255u) << 24u)) != 0u);
    }
    let _e415 = value;
    value = (_e415 + u32(1i));
    let _e419 = value;
    value = (_e419 + u32(1i));
    let _e423 = value;
    value = (_e423 + u32(1i));
    let _e427 = value;
    output[u32((base + 2u))] = _e427;
    index = 1u;
    let _e434 = index;
    index = (_e434 + u32(1i));
    let _e439 = input[_e434];
    let _e440 = index;
    index = (_e440 + u32(1i));
    let _e445 = input[_e440];
    let _e446 = index;
    index = (_e446 + u32(1i));
    let _e451 = input[_e446];
    let _e455 = ((_e451 >> 0u) & 7u);
    let _e472 = ((_e451 >> 4u) & 7u);
    let _e484 = ((_e451 >> 8u) & 7u);
    let _e496 = ((_e451 >> 12u) & 7u);
    output[u32((base + 3u))] = ((((0u | (((select(_e445, _e439, (_e455 < 4u)) >> ((_e455 & 3u) * 8u)) & 255u) << 0u)) | (((select(_e445, _e439, (_e472 < 4u)) >> ((_e472 & 3u) * 8u)) & 255u) << 8u)) | (((select(_e445, _e439, (_e484 < 4u)) >> ((_e484 & 3u) * 8u)) & 255u) << 16u)) | (((select(_e445, _e439, (_e496 < 4u)) >> ((_e496 & 3u) * 8u)) & 255u) << 24u));
    let _e510 = index;
    output[u32((base + 4u))] = _e510;
    let _e519 = ((65535u >> 0u) & 7u);
    let _e538 = ((65535u >> 4u) & 7u);
    let _e550 = ((65535u >> 8u) & 7u);
    let _e562 = ((65535u >> 12u) & 7u);
    output[u32((base + 5u))] = ((((0u | (((select(4261576960u, 2164195711u, (_e519 < 4u)) >> ((_e519 & 3u) * 8u)) & 255u) << 0u)) | (((select(4261576960u, 2164195711u, (_e538 < 4u)) >> ((_e538 & 3u) * 8u)) & 255u) << 8u)) | (((select(4261576960u, 2164195711u, (_e550 < 4u)) >> ((_e550 & 3u) * 8u)) & 255u) << 16u)) | (((select(4261576960u, 2164195711u, (_e562 < 4u)) >> ((_e562 & 3u) * 8u)) & 255u) << 24u));
    let _e580 = ((65535u >> 0u) & 7u);
    let _e599 = ((65535u >> 4u) & 7u);
    let _e611 = ((65535u >> 8u) & 7u);
    let _e623 = ((65535u >> 12u) & 7u);
    output[u32((base + 6u))] = ((((0u | (((select(0u, 4294967295u, (_e580 < 4u)) >> ((_e580 & 3u) * 8u)) & 255u) << 0u)) | (((select(0u, 4294967295u, (_e599 < 4u)) >> ((_e599 & 3u) * 8u)) & 255u) << 8u)) | (((select(0u, 4294967295u, (_e611 < 4u)) >> ((_e611 & 3u) * 8u)) & 255u) << 16u)) | (((select(0u, 4294967295u, (_e623 < 4u)) >> ((_e623 & 3u) * 8u)) & 255u) << 24u));
    let _e641 = ((4294932052u >> 0u) & 7u);
    let _e660 = ((4294932052u >> 4u) & 7u);
    let _e672 = ((4294932052u >> 8u) & 7u);
    let _e684 = ((4294932052u >> 12u) & 7u);
    output[u32((base + 7u))] = ((((0u | (((select(4261576960u, 2164195711u, (_e641 < 4u)) >> ((_e641 & 3u) * 8u)) & 255u) << 0u)) | (((select(4261576960u, 2164195711u, (_e660 < 4u)) >> ((_e660 & 3u) * 8u)) & 255u) << 8u)) | (((select(4261576960u, 2164195711u, (_e672 < 4u)) >> ((_e672 & 3u) * 8u)) & 255u) << 16u)) | (((select(4261576960u, 2164195711u, (_e684 < 4u)) >> ((_e684 & 3u) * 8u)) & 255u) << 24u));
    let _e700 = u32(-(1i));
    let _e704 = ((_e700 >> 0u) & 7u);
    let _e723 = ((_e700 >> 4u) & 7u);
    let _e735 = ((_e700 >> 8u) & 7u);
    let _e747 = ((_e700 >> 12u) & 7u);
    output[u32((base + 8u))] = ((((0u | (((select(4261576960u, 2164195711u, (_e704 < 4u)) >> ((_e704 & 3u) * 8u)) & 255u) << 0u)) | (((select(4261576960u, 2164195711u, (_e723 < 4u)) >> ((_e723 & 3u) * 8u)) & 255u) << 8u)) | (((select(4261576960u, 2164195711u, (_e735 < 4u)) >> ((_e735 & 3u) * 8u)) & 255u) << 16u)) | (((select(4261576960u, 2164195711u, (_e747 < 4u)) >> ((_e747 & 3u) * 8u)) & 255u) << 24u));
    let _e763 = u32(-(1i));
    let _e768 = ((12816u >> 0u) & 7u);
    let _e786 = ((12816u >> 4u) & 7u);
    let _e798 = ((12816u >> 8u) & 7u);
    let _e810 = ((12816u >> 12u) & 7u);
    output[u32((base + 9u))] = ((((0u | (((select(0u, _e763, (_e768 < 4u)) >> ((_e768 & 3u) * 8u)) & 255u) << 0u)) | (((select(0u, _e763, (_e786 < 4u)) >> ((_e786 & 3u) * 8u)) & 255u) << 8u)) | (((select(0u, _e763, (_e798 < 4u)) >> ((_e798 & 3u) * 8u)) & 255u) << 16u)) | (((select(0u, _e763, (_e810 < 4u)) >> ((_e810 & 3u) * 8u)) & 255u) << 24u));
}
