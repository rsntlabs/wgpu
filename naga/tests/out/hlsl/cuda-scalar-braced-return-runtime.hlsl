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
    uint counter = (uint)0;
    int local = (int)0;
    int local_1 = (int)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    bool take = (bool)0;
    int local_4 = (int)0;
    uint local_5 = (uint)0;
    uint local_6 = (uint)0;
    bool local_7 = (bool)0;
    int local_8 = (int)0;
    uint local_9 = (uint)0;
    uint local_10 = (uint)0;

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
    output.Store(uint((base + 1u))*4, asuint(uint(_e26)));
    const uint _e32 = return_zero_word();
    output.Store(uint((base + 2u))*4, asuint(_e32));
    const float _e37 = return_zero_float();
    output.Store(uint((base + 3u))*4, asuint(naga_f2u32(_e37)));
    counter = 0u;
    local_1 = ZeroValueint();
    local_2 = ZeroValueuint();
    local_3 = ZeroValueuint();
    uint _e51 = counter;
    local_2 = _e51;
    uint _e53 = local_2;
    counter = (_e53 + uint(int(1)));
    uint _e57 = counter;
    local_3 = _e57;
    uint _e59 = local_3;
    local_1 = int(_e59);
    int _e62 = local_1;
    output.Store(uint((base + 4u))*4, asuint(uint(_e62)));
    uint _e68 = counter;
    output.Store(uint((base + 5u))*4, asuint(_e68));
    take = ZeroValuebool();
    local_4 = ZeroValueint();
    local_5 = ZeroValueuint();
    local_6 = ZeroValueuint();
    local_7 = false;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        take = take_1;
        bool _e84 = take;
        if (_e84) {
            uint _e85 = counter;
            local_5 = _e85;
            uint _e87 = local_5;
            counter = (_e87 + uint(int(1)));
            uint _e91 = counter;
            local_6 = _e91;
            uint _e93 = local_6;
            local_4 = int(_e93);
            int _e96 = local_4;
            local = _e96;
            local_7 = true;
            break;
        }
        local = int(0);
        local_7 = true;
        break;
        break;
    }
    int _e103 = local;
    output.Store(uint((base + 6u))*4, asuint(uint(_e103)));
    uint _e109 = counter;
    output.Store(uint((base + 7u))*4, asuint(_e109));
    const int _e115 = return_copy_int(int(seed));
    output.Store(uint((base + 8u))*4, asuint(uint(_e115)));
    const uint _e121 = return_copy_unsigned(seed);
    output.Store(uint((base + 9u))*4, asuint(_e121));
    const float _e127 = return_copy_float(3.0);
    output.Store(uint((base + 10u))*4, asuint(naga_f2u32(_e127)));
    const bool _e133 = return_copy_bool(take_1);
    output.Store(uint((base + 11u))*4, asuint(uint(_e133)));
    local_8 = ZeroValueint();
    local_9 = ZeroValueuint();
    local_10 = ZeroValueuint();
    uint _e145 = counter;
    local_9 = _e145;
    uint _e147 = local_9;
    counter = (_e147 + uint(int(1)));
    uint _e151 = counter;
    local_10 = _e151;
    uint _e153 = local_10;
    local_8 = int(_e153);
    int _e156 = local_8;
    output.Store(uint((base + 12u))*4, asuint(uint(_e156)));
    uint _e162 = counter;
    output.Store(uint((base + 13u))*4, asuint(_e162));
    const int _e167 = return_seven();
    output.Store(uint((base + 14u))*4, asuint(uint(_e167)));
    const bool _e173 = return_true();
    output.Store(uint((base + 15u))*4, asuint(uint(_e173)));
}
