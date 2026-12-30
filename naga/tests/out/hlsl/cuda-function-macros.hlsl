struct Pair_cuda_record_0_ {
    uint first;
    uint second;
};

RWByteAddressBuffer out_ : register(u0);

uint advance(uint value)
{
    return (value + 3u);
}

[numthreads(2, 1, 1)]
void function_macros(uint3 threadIdx : SV_GroupThreadID)
{
    Pair_cuda_record_0_ pair = (Pair_cuda_record_0_)0;
    uint values[3] = (uint[3])0;
    uint2 vector_ = (uint2)0;
    uint counter = (uint)0;
    uint local = (uint)0;
    uint declared = (uint)0;

    uint lane = threadIdx.x;
    if ((lane >= 2u)) {
        return;
    }
    uint start = (lane * 24u);
    pair.first = 11u;
    pair.second = 13u;
    values[0] = 2u;
    values[1] = 3u;
    values[2] = 5u;
    vector_ = uint2(17u, 19u);
    counter = 0u;
    out_.Store(start*4, asuint(7u));
    out_.Store(uint((start + 1u))*4, asuint(11u));
    out_.Store(uint((start + 2u))*4, asuint((2u + 3u)));
    out_.Store(uint((start + 3u))*4, asuint(((1u + 2u) * 3u)));
    out_.Store(uint((start + 4u))*4, asuint((5u + 6u)));
    out_.Store(uint((start + 5u))*4, asuint((7u + 8u)));
    uint _e63 = pair.first;
    out_.Store(uint((start + 6u))*4, asuint(_e63));
    uint _e69 = pair.second;
    out_.Store(uint((start + 7u))*4, asuint(_e69));
    out_.Store(uint((start + 8u))*4, asuint(uint(int(3))));
    uint _e81 = values[min(uint(lane), 2u)];
    out_.Store(uint((start + 9u))*4, asuint(_e81));
    uint _e87 = vector_.x;
    out_.Store(uint((start + 10u))*4, asuint(_e87));
    uint _e93 = vector_.y;
    out_.Store(uint((start + 11u))*4, asuint(_e93));
    uint _e98 = counter;
    counter = (_e98 + uint(int(1)));
    uint _e102 = counter;
    counter = (_e102 + uint(int(1)));
    out_.Store(uint((start + 12u))*4, asuint(_e102));
    uint _e110 = counter;
    out_.Store(uint((start + 13u))*4, asuint(_e110));
    out_.Store(uint((start + 14u))*4, asuint(19u));
    uint _e120 = counter;
    out_.Store(uint((start + 15u))*4, asuint(_e120));
    values[int(0)] = 23u;
    uint _e128 = values[int(0)];
    out_.Store(uint((start + 16u))*4, asuint(_e128));
    uint _e135 = values[int(0)];
    out_.Store(uint((start + 17u))*4, asuint(_e135));
    if ((lane == 0u)) {
        local = 29u;
    } else {
        local = 31u;
    }
    uint _e147 = local;
    out_.Store(uint((start + 18u))*4, asuint(_e147));
    const uint _e152 = advance(lane);
    out_.Store(uint((start + 19u))*4, asuint(_e152));
    declared = 37u;
    uint _e159 = declared;
    out_.Store(uint((start + 20u))*4, asuint(_e159));
    out_.Store(uint((start + 21u))*4, asuint(asuint(-(0.0))));
    out_.Store(uint((start + 22u))*4, asuint(4294967295u));
    out_.Store(uint((start + 23u))*4, asuint((41u + lane)));
}
