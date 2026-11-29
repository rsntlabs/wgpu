struct type_5 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_5 count; }

int return_zero_int()
{
    return int(0);
}

bool return_zero_bool()
{
    return false;
}

uint return_zero_word()
{
    return 0u;
}

float return_zero_float()
{
    return 0.0;
}

int return_seven()
{
    return int(7);
}

bool return_true()
{
    return (int(1) != int(0));
}

int return_copy_int(int value)
{
    return value;
}

uint return_copy_unsigned(uint value_1)
{
    return value_1;
}

float return_copy_float(float value_2)
{
    return value_2;
}

bool return_copy_bool(bool value_3)
{
    return value_3;
}

int ZeroValueint() {
    return (int)0;
}

uint ZeroValueuint() {
    return (uint)0;
}

bool ZeroValuebool() {
    return (bool)0;
}

uint naga_f2u32(float value) {
    return uint(clamp(value, 0.0, 4294967000.0));
}

[numthreads(4, 1, 1)]
void scalar_braced_return(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint local_2 = (uint)0;
    uint counter = (uint)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    uint local_5 = (uint)0;
    int local_6 = (int)0;
    uint local_7 = (uint)0;
    uint local_8 = (uint)0;
    uint local_9 = (uint)0;
    uint local_10 = (uint)0;
    uint local_11 = (uint)0;
    uint local_12 = (uint)0;
    uint local_13 = (uint)0;
    uint local_14 = (uint)0;
    uint local_15 = (uint)0;
    int local_16 = (int)0;
    uint local_17 = (uint)0;
    uint local_18 = (uint)0;
    bool take = (bool)0;
    int local_19 = (int)0;
    uint local_20 = (uint)0;
    uint local_21 = (uint)0;
    bool local_22 = (bool)0;
    uint local_23 = (uint)0;
    uint local_24 = (uint)0;
    int local_25 = (int)0;
    uint local_26 = (uint)0;
    uint local_27 = (uint)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint seed = asuint(input.Load(lane*4));
    bool take_1 = ((seed & 1u) != 0u);
    uint base = (4u + (lane * 20u));
    const int _e22 = return_zero_int();
    output.Store(base*4, asuint(uint(_e22)));
    const bool _e26 = return_zero_bool();
    local = uint((base + 1u));
    uint _e32 = local;
    output.Store(_e32*4, asuint(uint(_e26)));
    const uint _e34 = return_zero_word();
    local_1 = uint((base + 2u));
    uint _e39 = local_1;
    output.Store(_e39*4, asuint(_e34));
    const float _e41 = return_zero_float();
    local_2 = uint((base + 3u));
    uint _e47 = local_2;
    output.Store(_e47*4, asuint(naga_f2u32(_e41)));
    counter = 0u;
    local_16 = ZeroValueint();
    local_17 = ZeroValueuint();
    local_18 = ZeroValueuint();
    uint _e57 = counter;
    local_17 = _e57;
    uint _e59 = local_17;
    counter = (_e59 + uint(int(1)));
    uint _e63 = counter;
    local_18 = _e63;
    uint _e65 = local_18;
    local_16 = int(_e65);
    int _e68 = local_16;
    local_3 = uint((base + 4u));
    uint _e74 = local_3;
    output.Store(_e74*4, asuint(uint(_e68)));
    uint _e76 = counter;
    local_4 = uint((base + 5u));
    uint _e81 = local_4;
    output.Store(_e81*4, asuint(_e76));
    take = ZeroValuebool();
    local_19 = ZeroValueint();
    local_20 = ZeroValueuint();
    local_21 = ZeroValueuint();
    local_22 = false;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        take = take_1;
        bool _e94 = take;
        if (_e94) {
            uint _e95 = counter;
            local_23 = _e95;
            uint _e97 = local_23;
            local_20 = _e97;
            uint _e99 = local_20;
            counter = (_e99 + uint(int(1)));
            uint _e103 = counter;
            local_24 = _e103;
            uint _e105 = local_24;
            local_21 = _e105;
            uint _e107 = local_21;
            local_19 = int(_e107);
            int _e110 = local_19;
            local_6 = _e110;
            local_22 = true;
            break;
        }
        local_6 = int(0);
        local_22 = true;
        break;
        break;
    }
    int _e117 = local_6;
    local_5 = uint((base + 6u));
    uint _e123 = local_5;
    output.Store(_e123*4, asuint(uint(_e117)));
    uint _e125 = counter;
    local_7 = uint((base + 7u));
    uint _e130 = local_7;
    output.Store(_e130*4, asuint(_e125));
    const int _e133 = return_copy_int(int(seed));
    local_8 = uint((base + 8u));
    uint _e139 = local_8;
    output.Store(_e139*4, asuint(uint(_e133)));
    const uint _e141 = return_copy_unsigned(seed);
    local_9 = uint((base + 9u));
    uint _e146 = local_9;
    output.Store(_e146*4, asuint(_e141));
    const float _e149 = return_copy_float(3.0);
    local_10 = uint((base + 10u));
    uint _e155 = local_10;
    output.Store(_e155*4, asuint(naga_f2u32(_e149)));
    const bool _e157 = return_copy_bool(take_1);
    local_11 = uint((base + 11u));
    uint _e163 = local_11;
    output.Store(_e163*4, asuint(uint(_e157)));
    local_25 = ZeroValueint();
    local_26 = ZeroValueuint();
    local_27 = ZeroValueuint();
    uint _e171 = counter;
    local_26 = _e171;
    uint _e173 = local_26;
    counter = (_e173 + uint(int(1)));
    uint _e177 = counter;
    local_27 = _e177;
    uint _e179 = local_27;
    local_25 = int(_e179);
    int _e182 = local_25;
    local_12 = uint((base + 12u));
    uint _e188 = local_12;
    output.Store(_e188*4, asuint(uint(_e182)));
    uint _e190 = counter;
    local_13 = uint((base + 13u));
    uint _e195 = local_13;
    output.Store(_e195*4, asuint(_e190));
    const int _e197 = return_seven();
    local_14 = uint((base + 14u));
    uint _e203 = local_14;
    output.Store(_e203*4, asuint(uint(_e197)));
    const bool _e205 = return_true();
    local_15 = uint((base + 15u));
    uint _e211 = local_15;
    output.Store(_e211*4, asuint(uint(_e205)));
}
