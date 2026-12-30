RWByteAddressBuffer output : register(u0);
ByteAddressBuffer input : register(t1);

int naga_neg(int val) {
    return asint(-asuint(val));
}

uint ZeroValueuint() {
    return (uint)0;
}

[numthreads(4, 1, 1)]
void half_add(uint3 threadIdx : SV_GroupThreadID)
{
    uint row = (uint)0;
    uint a = (uint)0;
    uint b = (uint)0;
    uint base = (uint)0;
    uint value = (uint)0;
    uint local = (uint)0;
    bool local_1 = (bool)0;
    bool local_2 = (bool)0;
    uint index = (uint)0;
    uint scale = (uint)0;
    uint scale_1 = (uint)0;
    uint scale_2 = (uint)0;
    uint scale_3 = (uint)0;
    uint scale_4 = (uint)0;
    uint scale_5 = (uint)0;
    uint scale_6 = (uint)0;
    uint scale_7 = (uint)0;

    uint lane = threadIdx.x;
    uint count = asuint(input.Load(uint(int(0))*4));
    {
        row = lane;
        uint2 loop_bound = uint2(4294967295u, 4294967295u);
        bool loop_init = true;
        while(true) {
            if (all(loop_bound == uint2(0u, 0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                uint _e86 = row;
                row = (_e86 + 4u);
            }
            loop_init = false;
            uint _e8 = row;
            if ((_e8 < count)) {
            } else {
                break;
            }
            uint _e10 = row;
            uint _e17 = asuint(input.Load(uint((1u + (_e10 * 2u)))*4));
            a = _e17;
            uint _e19 = row;
            uint _e26 = asuint(input.Load(uint((2u + (_e19 * 2u)))*4));
            b = _e26;
            uint _e28 = row;
            base = (4u + (_e28 * 4u));
            uint _e34 = a;
            int _e35 = int(_e34);
            uint _e36 = b;
            int _e37 = int(_e36);
            uint _e44 = base;
            output.Store(_e44*4, asuint(uint(asint(asuint((_e35 & _e37)) + asuint(((_e35 ^ _e37) >> 1u))))));
            uint _e47 = a;
            int _e48 = int(_e47);
            uint _e49 = b;
            int _e50 = int(_e49);
            uint _e57 = base;
            output.Store(uint((_e57 + 1u))*4, asuint(uint(asint(asuint((_e48 | _e50)) - asuint(((_e48 ^ _e50) >> 1u))))));
            uint _e62 = a;
            uint _e63 = b;
            uint _e69 = base;
            output.Store(uint((_e69 + 2u))*4, asuint(((_e62 & _e63) + ((_e62 ^ _e63) >> 1u))));
            uint _e74 = a;
            uint _e75 = b;
            uint _e81 = base;
            output.Store(uint((_e81 + 3u))*4, asuint(((_e74 | _e75) - ((_e74 ^ _e75) >> 1u))));
        }
    }
    uint base_1 = ((4u + (count * 4u)) + (lane * 10u));
    value = 1u;
    scale = ZeroValueuint();
    scale = 3u;
    uint _e102 = value;
    value = (_e102 + uint(int(1)));
    uint _e106 = scale;
    int _e108 = int((_e102 * _e106));
    scale_1 = ZeroValueuint();
    scale_1 = 5u;
    uint _e113 = value;
    value = (_e113 + uint(int(1)));
    uint _e117 = scale_1;
    int _e119 = int((_e113 * _e117));
    output.Store(base_1*4, asuint(uint(asint(asuint((_e108 & _e119)) + asuint(((_e108 ^ _e119) >> 1u))))));
    scale_2 = ZeroValueuint();
    scale_2 = 3u;
    uint _e132 = value;
    value = (_e132 + uint(int(1)));
    uint _e136 = scale_2;
    int _e138 = int((_e132 * _e136));
    scale_3 = ZeroValueuint();
    scale_3 = 5u;
    uint _e143 = value;
    value = (_e143 + uint(int(1)));
    uint _e147 = scale_3;
    int _e149 = int((_e143 * _e147));
    output.Store(uint((base_1 + 1u))*4, asuint(uint(asint(asuint((_e138 | _e149)) - asuint(((_e138 ^ _e149) >> 1u))))));
    scale_4 = ZeroValueuint();
    scale_4 = 3u;
    uint _e164 = value;
    value = (_e164 + uint(int(1)));
    uint _e168 = scale_4;
    uint _e169 = (_e164 * _e168);
    scale_5 = ZeroValueuint();
    scale_5 = 5u;
    uint _e174 = value;
    value = (_e174 + uint(int(1)));
    uint _e178 = scale_5;
    uint _e179 = (_e174 * _e178);
    output.Store(uint((base_1 + 2u))*4, asuint(((_e169 & _e179) + ((_e169 ^ _e179) >> 1u))));
    scale_6 = ZeroValueuint();
    scale_6 = 3u;
    uint _e193 = value;
    value = (_e193 + uint(int(1)));
    uint _e197 = scale_6;
    uint _e198 = (_e193 * _e197);
    scale_7 = ZeroValueuint();
    scale_7 = 5u;
    uint _e203 = value;
    value = (_e203 + uint(int(1)));
    uint _e207 = scale_7;
    uint _e208 = (_e203 * _e207);
    output.Store(uint((base_1 + 3u))*4, asuint(((_e198 | _e208) - ((_e198 ^ _e208) >> 1u))));
    if (((lane & 1u) == 0u)) {
        uint _e222 = value;
        value = (_e222 + uint(int(1)));
        uint _e226 = value;
        value = (_e226 + uint(int(1)));
        local = ((_e222 & _e226) + ((_e222 ^ _e226) >> 1u));
    } else {
        local = 0u;
    }
    uint _e238 = value;
    output.Store(uint((base_1 + 4u))*4, asuint(_e238));
    local_1 = false;
    if (false) {
        uint _e245 = value;
        value = (_e245 + uint(int(1)));
        int _e249 = int(_e245);
        uint _e250 = value;
        value = (_e250 + uint(int(1)));
        int _e254 = int(_e250);
        local_1 = (asint(asuint((_e249 & _e254)) + asuint(((_e249 ^ _e254) >> 1u))) != int(0));
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e264 = value;
        value = (_e264 + uint(int(1)));
        uint _e268 = value;
        value = (_e268 + uint(int(1)));
        local_2 = (((_e264 | _e268) - ((_e264 ^ _e268) >> 1u)) != 0u);
    }
    uint _e279 = value;
    value = (_e279 + uint(int(1)));
    uint _e283 = value;
    value = (_e283 + uint(int(1)));
    uint _e287 = value;
    output.Store(uint((base_1 + 5u))*4, asuint(_e287));
    index = 1u;
    uint _e294 = index;
    index = (_e294 + uint(int(1)));
    uint _e299 = asuint(input.Load(_e294*4));
    uint _e300 = index;
    index = (_e300 + uint(int(1)));
    uint _e305 = asuint(input.Load(_e300*4));
    output.Store(uint((base_1 + 6u))*4, asuint(((_e299 & _e305) + ((_e299 ^ _e305) >> 1u))));
    uint _e315 = index;
    output.Store(uint((base_1 + 7u))*4, asuint(_e315));
    int _e321 = naga_neg(int(1));
    output.Store(uint((base_1 + 8u))*4, asuint(uint(asint(asuint((_e321 & int(0))) + asuint(((_e321 ^ int(0)) >> 1u))))));
    int _e334 = naga_neg(int(1));
    output.Store(uint((base_1 + 9u))*4, asuint(uint(asint(asuint((_e334 | int(0))) - asuint(((_e334 ^ int(0)) >> 1u))))));
}
