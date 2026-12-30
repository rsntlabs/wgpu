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
    uint i = (uint)0;
    uint local_1 = (uint)0;
    uint next = (uint)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    uint local_5 = (uint)0;
    uint local_6 = (uint)0;
    uint local_7 = (uint)0;
    uint local_8 = (uint)0;
    uint local_9 = (uint)0;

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
            local_4 = 4u;
            break;
        }
        default: {
            local_4 = 5u;
            break;
        }
    }
    uint _e62 = local_4;
    switch(_e62) {
        case 4u: {
            uint _e64 = a[min(uint(_e51), 3u)];
            local_5 = _e64;
            break;
        }
        default: {
            uint _e67 = b[min(uint(_e51), 3u)];
            local_5 = _e67;
            break;
        }
    }
    uint got = local_5;
    uint base = (4u + (lane * 20u));
    output.Store(base*4, asuint(got));
    uint _e77 = c;
    output.Store(uint((base + 1u))*4, asuint(_e77));
    i = 0u;
    bool _e84 = flag;
    if (_e84) {
        local_1 = 4u;
    } else {
        local_1 = 5u;
    }
    uint _e89 = i;
    i = (_e89 + uint(int(1)));
    uint _e93 = i;
    output.Store(uint((base + 17u))*4, asuint(_e93));
    bool _e98 = flag;
    flag = !(_e98);
    i = 3u;
    uint _e102 = (70u + lane);
    uint _e104 = local_1;
    switch(_e104) {
        case 4u: {
            local_6 = 4u;
            break;
        }
        default: {
            local_6 = 5u;
            break;
        }
    }
    uint _e110 = local_6;
    switch(_e110) {
        case 4u: {
            a[min(uint(_e89), 3u)] = _e102;
            break;
        }
        default: {
            b[min(uint(_e89), 3u)] = _e102;
            break;
        }
    }
    uint _e115 = a[int(0)];
    output.Store(uint((base + 2u))*4, asuint(_e115));
    uint _e122 = b[int(0)];
    output.Store(uint((base + 3u))*4, asuint(_e122));
    uint _e127 = i;
    output.Store(uint((base + 4u))*4, asuint(_e127));
    flag = seed;
    next = 1u;
    bool _e134 = flag;
    if (_e134) {
        local_2 = 4u;
    } else {
        local_2 = 5u;
    }
    bool _e139 = flag;
    flag = !(_e139);
    uint _e141 = next;
    next = (_e141 + uint(int(1)));
    uint _e146 = local_2;
    switch(_e146) {
        case 4u: {
            local_7 = 4u;
            break;
        }
        default: {
            local_7 = 5u;
            break;
        }
    }
    uint _e152 = local_7;
    switch(_e152) {
        case 4u: {
            uint _e154 = a[min(uint(_e141), 3u)];
            local_8 = _e154;
            break;
        }
        default: {
            uint _e157 = b[min(uint(_e141), 3u)];
            local_8 = _e157;
            break;
        }
    }
    uint _e160 = local_8;
    uint _e162 = (_e160 + 5u);
    uint _e163 = local_7;
    switch(_e163) {
        case 4u: {
            a[min(uint(_e141), 3u)] = _e162;
            break;
        }
        default: {
            b[min(uint(_e141), 3u)] = _e162;
            break;
        }
    }
    uint _e166 = next;
    output.Store(uint((base + 18u))*4, asuint(_e166));
    bool _e171 = flag;
    output.Store(uint((base + 5u))*4, asuint(uint(_e171)));
    uint _e179 = a[int(1)];
    output.Store(uint((base + 6u))*4, asuint(_e179));
    uint _e186 = b[int(1)];
    output.Store(uint((base + 7u))*4, asuint(_e186));
    flag = seed;
    c = 0u;
    uint _e193 = (90u + lane);
    bool _e194 = flag;
    if (_e194) {
        uint _e195 = c;
        c = (_e195 + uint(int(1)));
        local_3 = 4u;
    } else {
        uint _e201 = c;
        c = (_e201 + 2u);
        local_3 = 5u;
    }
    uint _e206 = c;
    c = (_e206 + uint(int(1)));
    uint _e211 = local_3;
    switch(_e211) {
        case 4u: {
            local_9 = 4u;
            break;
        }
        default: {
            local_9 = 5u;
            break;
        }
    }
    uint _e217 = local_9;
    switch(_e217) {
        case 4u: {
            a[min(uint(_e206), 3u)] = _e193;
            break;
        }
        default: {
            b[min(uint(_e206), 3u)] = _e193;
            break;
        }
    }
    uint _e220 = c;
    output.Store(uint((base + 8u))*4, asuint(_e220));
    uint _e227 = a[int(0)];
    output.Store(uint((base + 9u))*4, asuint(_e227));
    uint _e234 = a[int(1)];
    output.Store(uint((base + 10u))*4, asuint(_e234));
    uint _e241 = a[int(2)];
    output.Store(uint((base + 11u))*4, asuint(_e241));
    uint _e248 = a[int(3)];
    output.Store(uint((base + 12u))*4, asuint(_e248));
    uint _e255 = b[int(0)];
    output.Store(uint((base + 13u))*4, asuint(_e255));
    uint _e262 = b[int(1)];
    output.Store(uint((base + 14u))*4, asuint(_e262));
    uint _e269 = b[int(2)];
    output.Store(uint((base + 15u))*4, asuint(_e269));
    uint _e276 = b[int(3)];
    output.Store(uint((base + 16u))*4, asuint(_e276));
}
