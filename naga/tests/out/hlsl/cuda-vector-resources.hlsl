struct float3_ {
    float x;
    float y;
    float z;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);

float3_ shift(float3_ value)
{
    float3_ value_1 = (float3_)0;

    value_1 = value;
    float _e4 = value_1.x;
    value_1.x = (_e4 + 1.0);
    float _e9 = value_1.y;
    float _e10 = value_1.z;
    value_1.z = (_e9 + _e10);
    float3_ _e12 = value_1;
    const float3_ float3_1 = _e12;
    return float3_1;
}

float pair(float3_ value_2, int digit)
{
    float3_ value_3 = (float3_)0;

    value_3 = value_2;
    float _e4 = value_3.x;
    return ((_e4 * 10.0) + float(digit));
}

float3_ Constructfloat3_(float arg0, float arg1, float arg2) {
    float3_ ret = (float3_)0;
    ret.x = arg0;
    ret.y = arg1;
    ret.z = arg2;
    return ret;
}

[numthreads(1, 1, 1)]
void vector_resources()
{
    int i = (int)0;
    float3_ copied = (float3_)0;
    int index = (int)0;
    bool choose_first = (bool)0;
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    float local_4 = (float)0;
    uint local_5 = (uint)0;
    uint local_6 = (uint)0;
    float local_7 = (float)0;
    float3_ local_8 = (float3_)0;
    bool pick_local = (bool)0;
    uint local_9 = (uint)0;
    float3_ snapshot = (float3_)0;

    {
        i = int(0);
        uint2 loop_bound = uint2(4294967295u, 4294967295u);
        bool loop_init = true;
        while(true) {
            if (all(loop_bound == uint2(0u, 0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                int _e17 = i;
                i = asint(asuint(_e17) + asuint(int(1)));
            }
            loop_init = false;
            int _e2 = i;
            if ((_e2 < int(3))) {
            } else {
                break;
            }
            int _e5 = i;
            float3_ _e9 = Constructfloat3_(asfloat(input.Load(uint(_e5)*12+0)), asfloat(input.Load(uint(_e5)*12+4)), asfloat(input.Load(uint(_e5)*12+8)));
            copied = _e9;
            float3_ _e11 = copied;
            const float3_ _e12 = shift(_e11);
            int _e13 = i;
            {
                float3_ _value4 = _e12;
                output.Store(uint(_e13)*12+0, asuint(_value4.x));
                output.Store(uint(_e13)*12+4, asuint(_value4.y));
                output.Store(uint(_e13)*12+8, asuint(_value4.z));
            }
        }
    }
    float3_ _e24 = Constructfloat3_(asfloat(input.Load(uint(int(0))*12+0)), asfloat(input.Load(uint(int(0))*12+4)), asfloat(input.Load(uint(int(0))*12+8)));
    {
        float3_ _value2 = _e24;
        output.Store(uint(int(3))*12+0, asuint(_value2.x));
        output.Store(uint(int(3))*12+4, asuint(_value2.y));
        output.Store(uint(int(3))*12+8, asuint(_value2.z));
    }
    float3_ _e32 = Constructfloat3_(asfloat(input.Load(uint(int(1))*12+0)), asfloat(input.Load(uint(int(1))*12+4)), asfloat(input.Load(uint(int(1))*12+8)));
    const float3_ _e33 = shift(_e32);
    output.Store(4+uint(int(3))*12, asuint(_e33.x));
    index = int(0);
    index = int(1);
    float _e46 = asfloat(input.Load(0+uint(int(2))*12));
    int _e47 = index;
    index = asint(asuint(_e47) + asuint(int(1)));
    output.Store(0+uint(_e47)*12, asuint(_e46));
    int _e53 = index;
    float _e58 = asfloat(input.Load(0+uint(int(0))*12));
    float _e63 = asfloat(input.Load(0+uint(int(1))*12));
    {
        float3_ _value2 = Constructfloat3_(float(_e53), _e58, _e63);
        output.Store(uint(int(4))*12+0, asuint(_value2.x));
        output.Store(uint(int(4))*12+4, asuint(_value2.y));
        output.Store(uint(int(4))*12+8, asuint(_value2.z));
    }
    choose_first = true;
    bool _e71 = choose_first;
    if (_e71) {
        local = uint(int(0));
        uint _e75 = local;
        float _e78 = asfloat(output.Load(4+_e75*12));
        output.Store(4+_e75*12, asuint((_e78 + 2.0)));
    } else {
        local_1 = uint(int(2));
        uint _e86 = local_1;
        float _e89 = asfloat(output.Load(4+_e86*12));
        output.Store(4+_e86*12, asuint((_e89 + 2.0)));
    }
    bool _e94 = choose_first;
    if (_e94) {
        local_2 = uint(int(0));
        uint _e98 = local_2;
        float _e101 = asfloat(output.Load(8+_e98*12));
        output.Store(8+_e98*12, asuint((_e101 + float(int(1)))));
        local_4 = _e101;
    } else {
        local_3 = uint(int(2));
        uint _e111 = local_3;
        float _e114 = asfloat(output.Load(8+_e111*12));
        output.Store(8+_e111*12, asuint((_e114 + float(int(1)))));
        local_4 = _e114;
    }
    float _e122 = local_4;
    output.Store(0+uint(int(4))*12, asuint(_e122));
    int _e127 = index;
    output.Store(8+uint(int(4))*12, asuint(float(_e127)));
    float3_ _e136 = Constructfloat3_(asfloat(input.Load(uint(int(1))*12+0)), asfloat(input.Load(uint(int(1))*12+4)), asfloat(input.Load(uint(int(1))*12+8)));
    bool _e137 = choose_first;
    if (_e137) {
        local_5 = uint(int(0));
        uint _e141 = local_5;
        {
            float3_ _value3 = _e136;
            output.Store(_e141*12+0, asuint(_value3.x));
            output.Store(_e141*12+4, asuint(_value3.y));
            output.Store(_e141*12+8, asuint(_value3.z));
        }
        uint _e143 = local_5;
        float _e146 = asfloat(output.Load(0+_e143*12));
        output.Store(0+_e143*12, asuint((_e146 + float(int(1)))));
        local_7 = _e146;
    } else {
        local_6 = uint(int(2));
        uint _e156 = local_6;
        {
            float3_ _value3 = _e136;
            output.Store(_e156*12+0, asuint(_value3.x));
            output.Store(_e156*12+4, asuint(_value3.y));
            output.Store(_e156*12+8, asuint(_value3.z));
        }
        uint _e158 = local_6;
        float _e161 = asfloat(output.Load(0+_e158*12));
        output.Store(0+_e158*12, asuint((_e161 + float(int(1)))));
        local_7 = _e161;
    }
    float3_ _e171 = Constructfloat3_(asfloat(output.Load(uint(int(0))*12+0)), asfloat(output.Load(uint(int(0))*12+4)), asfloat(output.Load(uint(int(0))*12+8)));
    {
        float3_ _value2 = _e171;
        output.Store(uint(int(5))*12+0, asuint(_value2.x));
        output.Store(uint(int(5))*12+4, asuint(_value2.y));
        output.Store(uint(int(5))*12+8, asuint(_value2.z));
    }
    local_8 = Constructfloat3_(float(int(20)), float(int(30)), float(int(40)));
    pick_local = false;
    pick_local = true;
    bool _e186 = pick_local;
    if (_e186) {
        local_8.z = 7.0;
    } else {
        local_9 = uint(int(1));
        uint _e192 = local_9;
        output.Store(8+_e192*12, asuint(7.0));
    }
    float3_ _e196 = local_8;
    {
        float3_ _value2 = _e196;
        output.Store(uint(int(6))*12+0, asuint(_value2.x));
        output.Store(uint(int(6))*12+4, asuint(_value2.y));
        output.Store(uint(int(6))*12+8, asuint(_value2.z));
    }
    float _e204 = asfloat(output.Load(8+uint(int(1))*12));
    output.Store(0+uint(int(6))*12, asuint(_e204));
    float _e213 = asfloat(output.Load(0+uint(int(0))*12));
    float _e218 = asfloat(output.Load(0+uint(int(1))*12));
    float _e223 = asfloat(output.Load(0+uint(int(2))*12));
    {
        float3_ _value2 = Constructfloat3_(_e213, _e218, _e223);
        output.Store(uint(int(7))*12+0, asuint(_value2.x));
        output.Store(uint(int(7))*12+4, asuint(_value2.y));
        output.Store(uint(int(7))*12+8, asuint(_value2.z));
    }
    float3_ _e231 = Constructfloat3_(asfloat(input.Load(uint(int(0))*12+0)), asfloat(input.Load(uint(int(0))*12+4)), asfloat(input.Load(uint(int(0))*12+8)));
    snapshot = _e231;
    float3_ _e233 = snapshot;
    snapshot.x = 9.0;
    const float _e237 = pair(_e233, int(4));
    float _e239 = snapshot.x;
    float _e244 = asfloat(input.Load(8+uint(int(2))*12));
    {
        float3_ _value2 = Constructfloat3_(_e237, _e239, _e244);
        output.Store(uint(int(8))*12+0, asuint(_value2.x));
        output.Store(uint(int(8))*12+4, asuint(_value2.y));
        output.Store(uint(int(8))*12+8, asuint(_value2.z));
    }
}
