struct type_2 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

RWByteAddressBuffer out_ : register(u0);
ByteAddressBuffer input : register(t1);
cbuffer n : register(b2) { type_2 n; }
groupshared uint shared_values[64];

[numthreads(64, 1, 1)]
void integer_literals(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID, uint local_invocation_index : SV_GroupIndex)
{
    [loop]
    for (uint zero_flat_index = local_invocation_index; zero_flat_index < 64u; zero_flat_index += 64u) {
        uint zero_index = zero_flat_index;
        shared_values[zero_index] = (uint)0;
    }
    GroupMemoryBarrierWithGroupSync();
    uint value = (uint)0;
    uint shift = (uint)0;
    uint base = (uint)0;

    uint n_1 = n.value;
    uint i = ((blockIdx.x * 64u) + threadIdx.x);
    if ((i < n_1)) {
        uint _e13 = asuint(input.Load(i*4));
        value = _e13;
        uint _e15 = value;
        shift = (_e15 & 3u);
        base = (i * 18u);
        uint _e22 = value;
        shared_values[min(uint(threadIdx.x), 63u)] = (_e22 ^ uint(int(255)));
        uint _e31 = shared_values[min(uint(threadIdx.x), 63u)];
        uint _e32 = base;
        out_.Store(_e32*4, asuint(_e31));
        uint _e35 = value;
        uint _e39 = base;
        out_.Store(uint((_e39 + 1u))*4, asuint((_e35 & uint(int(255)))));
        uint _e44 = value;
        uint _e47 = base;
        out_.Store(uint((_e47 + 2u))*4, asuint((_e44 & 240u)));
        uint _e52 = value;
        uint _e55 = base;
        out_.Store(uint((_e55 + 3u))*4, asuint((_e52 + 1000u)));
        uint _e60 = shift;
        uint _e63 = base;
        out_.Store(uint((_e63 + 4u))*4, asuint((2147483648u >> _e60)));
        uint _e70 = shift;
        uint _e72 = base;
        out_.Store(uint((_e72 + 5u))*4, asuint(uint((int(2147483648u) >> _e70))));
        uint _e78 = value;
        uint _e81 = base;
        out_.Store(uint((_e81 + 6u))*4, asuint((4294967295u ^ _e78)));
        uint _e86 = value;
        uint _e89 = base;
        out_.Store(uint((_e89 + 7u))*4, asuint(uint((_e86 < 2147483648u))));
        uint _e95 = value;
        uint _e99 = base;
        out_.Store(uint((_e99 + 8u))*4, asuint(uint((int(_e95) < int(2147483647)))));
        uint _e105 = shift;
        uint _e108 = base;
        out_.Store(uint((_e108 + 9u))*4, asuint((2147483648u >> _e105)));
        uint _e113 = value;
        uint _e116 = base;
        out_.Store(uint((_e116 + 10u))*4, asuint((255u + _e113)));
        uint _e121 = value;
        uint _e128 = base;
        out_.Store(uint((_e128 + 11u))*4, asuint((((_e121 + 10u) + 8u) + 10u)));
        uint _e133 = value;
        uint _e137 = base;
        out_.Store(uint((_e137 + 12u))*4, asuint((_e133 + uint(int(15)))));
        uint _e142 = value;
        uint _e145 = base;
        out_.Store(uint((_e145 + 13u))*4, asuint((4294967295u - _e142)));
        uint _e150 = value;
        uint _e153 = base;
        out_.Store(uint((_e153 + 14u))*4, asuint((3735928559u ^ _e150)));
        uint _e160 = value;
        uint _e163 = base;
        out_.Store(uint((_e163 + 15u))*4, asuint(uint((~(int(2147483647)) < int(_e160)))));
        uint _e169 = value;
        uint _e176 = base;
        out_.Store(uint((_e176 + 16u))*4, asuint(((_e169 + uint(int(30))) + uint(int(2)))));
        uint _e181 = value;
        uint _e188 = base;
        out_.Store(uint((_e188 + 17u))*4, asuint(((_e181 + uint(int(30))) - uint(int(2)))));
    }
}
