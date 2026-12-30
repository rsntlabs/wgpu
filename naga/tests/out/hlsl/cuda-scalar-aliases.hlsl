struct type_5 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

RWByteAddressBuffer out_ : register(u0);
ByteAddressBuffer input : register(t1);
cbuffer n : register(b2) { type_5 n; }
groupshared uint shared_values[64];

int naga_f2i32(float value) {
    return int(clamp(value, -2147483600.0, 2147483500.0));
}

int transform(float value, float multiplier, int offset)
{
    return naga_f2i32(((value * multiplier) + float(offset)));
}

int naga_neg(int val) {
    return asint(-asuint(val));
}

uint naga_mod(uint lhs, uint rhs) {
    return lhs % (rhs == 0u ? 1u : rhs);
}

uint naga_f2u32(float value) {
    return uint(clamp(value, 0.0, 4294967000.0));
}

[numthreads(64, 1, 1)]
void scalar_aliases(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID, uint local_invocation_index : SV_GroupIndex)
{
    [loop]
    for (uint zero_flat_index = local_invocation_index; zero_flat_index < 64u; zero_flat_index += 64u) {
        uint zero_index = zero_flat_index;
        shared_values[zero_index] = (uint)0;
    }
    GroupMemoryBarrierWithGroupSync();
    uint base = (uint)0;
    uint lane = (uint)0;
    int signed_count = (int)0;
    float fraction = (float)0;
    int after_block = (int)0;
    float coefficient = (float)0;
    bool selected = (bool)0;
    int total = (int)0;
    int current = (int)0;
    float after_loop = (float)0;

    uint n_1 = n.value;
    uint i = ((blockIdx.x * 64u) + threadIdx.x);
    if ((i < n_1)) {
        base = (i * 10u);
        lane = threadIdx.x;
        uint _e18 = lane;
        shared_values[min(uint(_e18), 63u)] = (i + 10u);
        uint _e21 = lane;
        uint _e23 = shared_values[min(uint(_e21), 63u)];
        uint _e24 = base;
        out_.Store(_e24*4, asuint(_e23));
        int _e29 = asint(input.Load(i*4));
        const int _e33 = transform(float(_e29), 2.0, int(1));
        uint _e35 = base;
        out_.Store(uint((_e35 + 1u))*4, asuint(uint(_e33)));
        signed_count = naga_neg(int(3));
        int _e43 = signed_count;
        uint _e45 = base;
        out_.Store(uint((_e45 + 2u))*4, asuint(uint(_e43)));
        {
            fraction = 3.75;
            float _e52 = fraction;
            uint _e54 = base;
            out_.Store(uint((_e54 + 3u))*4, asuint(naga_f2u32(_e52)));
        }
        after_block = naga_neg(int(5));
        int _e62 = after_block;
        uint _e64 = base;
        out_.Store(uint((_e64 + 4u))*4, asuint(uint(_e62)));
        coefficient = 1.25;
        float _e71 = coefficient;
        uint _e75 = base;
        out_.Store(uint((_e75 + 5u))*4, asuint(naga_f2u32((_e71 * 4.0))));
        selected = (naga_mod(i, 2u) == 0u);
        bool _e85 = selected;
        uint _e87 = base;
        out_.Store(uint((_e87 + 6u))*4, asuint(uint(_e85)));
        total = int(0);
        {
            uint2 loop_bound = uint2(4294967295u, 4294967295u);
            while(true) {
                if (all(loop_bound == uint2(0u, 0u))) { break; }
                loop_bound -= uint2(loop_bound.y == 0u, 1u);
                int _e94 = total;
                if ((_e94 < int(3))) {
                } else {
                    break;
                }
                int _e97 = total;
                current = _e97;
                int _e99 = current;
                total = asint(asuint(_e99) + asuint(int(1)));
            }
        }
        int _e102 = total;
        uint _e104 = base;
        out_.Store(uint((_e104 + 7u))*4, asuint(uint(_e102)));
        after_loop = 1.5;
        float _e111 = after_loop;
        uint _e115 = base;
        out_.Store(uint((_e115 + 8u))*4, asuint(naga_f2u32((_e111 * 2.0))));
        uint _e122 = base;
        out_.Store(uint((_e122 + 9u))*4, asuint(naga_f2u32(float(n_1))));
    }
}
