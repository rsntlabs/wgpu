struct type_2 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_2 count; }

[numthreads(4, 1, 1)]
void conditional_array_runtime(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    bool flag = (bool)0;
    uint a[4] = (uint[4])0;
    uint b[4] = (uint[4])0;
    uint c = (uint)0;
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint i = (uint)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    uint local_5 = (uint)0;
    uint local_6 = (uint)0;
    uint next = (uint)0;
    uint local_7 = (uint)0;
    uint local_8 = (uint)0;
    uint local_9 = (uint)0;
    uint local_10 = (uint)0;
    uint local_11 = (uint)0;
    uint local_12 = (uint)0;
    uint local_13 = (uint)0;
    uint local_14 = (uint)0;
    uint local_15 = (uint)0;
    uint local_16 = (uint)0;
    uint local_17 = (uint)0;
    uint local_18 = (uint)0;
    uint local_19 = (uint)0;
    uint local_20 = (uint)0;
    uint local_21 = (uint)0;
    uint local_22 = (uint)0;
    uint local_23 = (uint)0;
    uint local_24 = (uint)0;
    uint local_25 = (uint)0;
    uint local_26 = (uint)0;
    uint local_27 = (uint)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint _e13 = asuint(input.Load(lane*4));
    bool seed = ((_e13 & 1u) != 0u);
    flag = seed;
    a[0] = 10u;
    a[1] = 11u;
    a[2] = 12u;
    a[3] = 13u;
    b[0] = 20u;
    b[1] = 21u;
    b[2] = 22u;
    b[3] = 23u;
    c = 0u;
    bool _e39 = flag;
    if (_e39) {
        uint _e40 = c;
        c = (_e40 + uint(int(1)));
        local = 4u;
    } else {
        uint _e46 = c;
        c = (_e46 + 2u);
        local = 5u;
    }
    uint _e51 = c;
    c = (_e51 + uint(int(1)));
    uint _e56 = local;
    switch(_e56) {
        case 4u: {
            local_22 = 4u;
            break;
        }
        default: {
            local_22 = 5u;
            break;
        }
    }
    uint _e62 = local_22;
    switch(_e62) {
        case 4u: {
            uint _e64 = a[min(uint(_e51), 3u)];
            local_23 = _e64;
            break;
        }
        default: {
            uint _e67 = b[min(uint(_e51), 3u)];
            local_23 = _e67;
            break;
        }
    }
    uint got = local_23;
    uint base = (4u + (lane * 20u));
    output.Store(base*4, asuint(got));
    uint _e77 = c;
    local_1 = uint((base + 1u));
    uint _e82 = local_1;
    output.Store(_e82*4, asuint(_e77));
    i = 0u;
    bool _e86 = flag;
    if (_e86) {
        local_2 = 4u;
    } else {
        local_2 = 5u;
    }
    uint _e91 = i;
    i = (_e91 + uint(int(1)));
    uint _e95 = i;
    local_3 = uint((base + 17u));
    uint _e100 = local_3;
    output.Store(_e100*4, asuint(_e95));
    bool _e102 = flag;
    flag = !(_e102);
    i = 3u;
    uint _e106 = (70u + lane);
    uint _e108 = local_2;
    switch(_e108) {
        case 4u: {
            local_24 = 4u;
            break;
        }
        default: {
            local_24 = 5u;
            break;
        }
    }
    uint _e114 = local_24;
    switch(_e114) {
        case 4u: {
            a[min(uint(_e91), 3u)] = _e106;
            break;
        }
        default: {
            b[min(uint(_e91), 3u)] = _e106;
            break;
        }
    }
    uint _e119 = a[int(0)];
    local_4 = uint((base + 2u));
    uint _e124 = local_4;
    output.Store(_e124*4, asuint(_e119));
    uint _e128 = b[int(0)];
    local_5 = uint((base + 3u));
    uint _e133 = local_5;
    output.Store(_e133*4, asuint(_e128));
    uint _e135 = i;
    local_6 = uint((base + 4u));
    uint _e140 = local_6;
    output.Store(_e140*4, asuint(_e135));
    flag = seed;
    next = 1u;
    bool _e144 = flag;
    if (_e144) {
        local_7 = 4u;
    } else {
        local_7 = 5u;
    }
    bool _e149 = flag;
    flag = !(_e149);
    uint _e151 = next;
    next = (_e151 + uint(int(1)));
    uint _e156 = local_7;
    switch(_e156) {
        case 4u: {
            local_25 = 4u;
            break;
        }
        default: {
            local_25 = 5u;
            break;
        }
    }
    uint _e162 = local_25;
    switch(_e162) {
        case 4u: {
            uint _e164 = a[min(uint(_e151), 3u)];
            local_26 = _e164;
            break;
        }
        default: {
            uint _e167 = b[min(uint(_e151), 3u)];
            local_26 = _e167;
            break;
        }
    }
    uint _e170 = local_26;
    uint _e172 = (_e170 + 5u);
    uint _e173 = local_25;
    switch(_e173) {
        case 4u: {
            a[min(uint(_e151), 3u)] = _e172;
            break;
        }
        default: {
            b[min(uint(_e151), 3u)] = _e172;
            break;
        }
    }
    uint _e176 = next;
    local_8 = uint((base + 18u));
    uint _e181 = local_8;
    output.Store(_e181*4, asuint(_e176));
    bool _e183 = flag;
    local_9 = uint((base + 5u));
    uint _e189 = local_9;
    output.Store(_e189*4, asuint(uint(_e183)));
    uint _e193 = a[int(1)];
    local_10 = uint((base + 6u));
    uint _e198 = local_10;
    output.Store(_e198*4, asuint(_e193));
    uint _e202 = b[int(1)];
    local_11 = uint((base + 7u));
    uint _e207 = local_11;
    output.Store(_e207*4, asuint(_e202));
    flag = seed;
    c = 0u;
    uint _e211 = (90u + lane);
    bool _e212 = flag;
    if (_e212) {
        uint _e213 = c;
        c = (_e213 + uint(int(1)));
        local_12 = 4u;
    } else {
        uint _e219 = c;
        c = (_e219 + 2u);
        local_12 = 5u;
    }
    uint _e224 = c;
    c = (_e224 + uint(int(1)));
    uint _e229 = local_12;
    switch(_e229) {
        case 4u: {
            local_27 = 4u;
            break;
        }
        default: {
            local_27 = 5u;
            break;
        }
    }
    uint _e235 = local_27;
    switch(_e235) {
        case 4u: {
            a[min(uint(_e224), 3u)] = _e211;
            break;
        }
        default: {
            b[min(uint(_e224), 3u)] = _e211;
            break;
        }
    }
    uint _e238 = c;
    local_13 = uint((base + 8u));
    uint _e243 = local_13;
    output.Store(_e243*4, asuint(_e238));
    uint _e247 = a[int(0)];
    local_14 = uint((base + 9u));
    uint _e252 = local_14;
    output.Store(_e252*4, asuint(_e247));
    uint _e256 = a[int(1)];
    local_15 = uint((base + 10u));
    uint _e261 = local_15;
    output.Store(_e261*4, asuint(_e256));
    uint _e265 = a[int(2)];
    local_16 = uint((base + 11u));
    uint _e270 = local_16;
    output.Store(_e270*4, asuint(_e265));
    uint _e274 = a[int(3)];
    local_17 = uint((base + 12u));
    uint _e279 = local_17;
    output.Store(_e279*4, asuint(_e274));
    uint _e283 = b[int(0)];
    local_18 = uint((base + 13u));
    uint _e288 = local_18;
    output.Store(_e288*4, asuint(_e283));
    uint _e292 = b[int(1)];
    local_19 = uint((base + 14u));
    uint _e297 = local_19;
    output.Store(_e297*4, asuint(_e292));
    uint _e301 = b[int(2)];
    local_20 = uint((base + 15u));
    uint _e306 = local_20;
    output.Store(_e306*4, asuint(_e301));
    uint _e310 = b[int(3)];
    local_21 = uint((base + 16u));
    uint _e315 = local_21;
    output.Store(_e315*4, asuint(_e310));
}
