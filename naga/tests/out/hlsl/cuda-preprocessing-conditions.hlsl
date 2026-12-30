RWByteAddressBuffer out_ : register(u0);

uint later(uint value)
{
    return (value + 73u);
}

[numthreads(2, 1, 1)]
void preprocessing_conditions(uint3 threadIdx : SV_GroupThreadID)
{
    uint counter = (uint)0;

    uint lane = threadIdx.x;
    if ((lane >= 2u)) {
        return;
    }
    uint start = (lane * 24u);
    out_.Store(start*4, asuint(7u));
    out_.Store(uint((start + 1u))*4, asuint(11u));
    out_.Store(uint((start + 2u))*4, asuint(13u));
    out_.Store(uint((start + 3u))*4, asuint(17u));
    out_.Store(uint((start + 4u))*4, asuint(19u));
    out_.Store(uint((start + 5u))*4, asuint(23u));
    out_.Store(uint((start + 6u))*4, asuint(29u));
    out_.Store(uint((start + 7u))*4, asuint(31u));
    out_.Store(uint((start + 8u))*4, asuint(37u));
    out_.Store(uint((start + 9u))*4, asuint(41u));
    out_.Store(uint((start + 10u))*4, asuint(43u));
    out_.Store(uint((start + 11u))*4, asuint(47u));
    out_.Store(uint((start + 12u))*4, asuint(53u));
    out_.Store(uint((start + 13u))*4, asuint(59u));
    out_.Store(uint((start + 14u))*4, asuint(61u));
    out_.Store(uint((start + 15u))*4, asuint(67u));
    out_.Store(uint((start + 16u))*4, asuint(71u));
    const uint _e89 = later(lane);
    out_.Store(uint((start + 17u))*4, asuint(_e89));
    counter = 0u;
    uint _e96 = counter;
    counter = (_e96 + uint(int(1)));
    out_.Store(uint((start + 18u))*4, asuint(_e96));
    uint _e104 = counter;
    out_.Store(uint((start + 19u))*4, asuint(_e104));
    out_.Store(uint((start + 20u))*4, asuint(uint(true)));
    out_.Store(uint((start + 21u))*4, asuint(lane));
    out_.Store(uint((start + 22u))*4, asuint(asuint(-(0.0))));
    out_.Store(uint((start + 23u))*4, asuint(4294967295u));
}
