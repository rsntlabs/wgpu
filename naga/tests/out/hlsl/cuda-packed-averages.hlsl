RWByteAddressBuffer output : register(u0);
ByteAddressBuffer input : register(t1);

int naga_div(int lhs, int rhs) {
    return lhs / (((lhs == int(-2147483647 - 1) & rhs == -1) | (rhs == 0)) ? 1 : rhs);
}

uint ZeroValueuint() {
    return (uint)0;
}

[numthreads(64, 1, 1)]
void packed_averages(uint3 threadIdx : SV_GroupThreadID)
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
    uint bias = (uint)0;
    uint scale_1 = (uint)0;
    uint bias_1 = (uint)0;
    uint scale_2 = (uint)0;
    uint bias_2 = (uint)0;
    uint scale_3 = (uint)0;
    uint bias_3 = (uint)0;
    uint scale_4 = (uint)0;
    uint bias_4 = (uint)0;
    uint scale_5 = (uint)0;
    uint bias_5 = (uint)0;
    uint scale_6 = (uint)0;
    uint bias_6 = (uint)0;
    uint scale_7 = (uint)0;
    uint bias_7 = (uint)0;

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
                uint _e252 = row;
                row = (_e252 + 64u);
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
            uint _e35 = b;
            int _e47 = asint(asuint(asint(asuint(int(((_e34 & 65535u) ^ 32768u))) - asuint(int(32768)))) + asuint(asint(asuint(int(((_e35 & 65535u) ^ 32768u))) - asuint(int(32768)))));
            int _e71 = asint(asuint(asint(asuint(int((((_e34 >> 16u) & 65535u) ^ 32768u))) - asuint(int(32768)))) + asuint(asint(asuint(int((((_e35 >> 16u) & 65535u) ^ 32768u))) - asuint(int(32768)))));
            uint _e81 = base;
            output.Store(_e81*4, asuint(((uint(asint(asuint(naga_div(asint(asuint(_e47) + asuint(((_e47 < int(0)) ? int(-1) : int(1)))), int(2))) + asuint(int(65536)))) & 65535u) | ((uint(asint(asuint(naga_div(asint(asuint(_e71) + asuint(((_e71 < int(0)) ? int(-1) : int(1)))), int(2))) + asuint(int(65536)))) & 65535u) << 16u))));
            uint _e84 = a;
            uint _e85 = b;
            int _e97 = asint(asuint(asint(asuint(int(((_e84 & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int(((_e85 & 255u) ^ 128u))) - asuint(int(128)))));
            int _e121 = asint(asuint(asint(asuint(int((((_e84 >> 8u) & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int((((_e85 >> 8u) & 255u) ^ 128u))) - asuint(int(128)))));
            int _e142 = asint(asuint(asint(asuint(int((((_e84 >> 16u) & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int((((_e85 >> 16u) & 255u) ^ 128u))) - asuint(int(128)))));
            int _e163 = asint(asuint(asint(asuint(int((((_e84 >> 24u) & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int((((_e85 >> 24u) & 255u) ^ 128u))) - asuint(int(128)))));
            uint _e173 = base;
            output.Store(uint((_e173 + 1u))*4, asuint(((((uint(asint(asuint(naga_div(asint(asuint(_e97) + asuint(((_e97 < int(0)) ? int(-1) : int(1)))), int(2))) + asuint(int(256)))) & 255u) | ((uint(asint(asuint(naga_div(asint(asuint(_e121) + asuint(((_e121 < int(0)) ? int(-1) : int(1)))), int(2))) + asuint(int(256)))) & 255u) << 8u)) | ((uint(asint(asuint(naga_div(asint(asuint(_e142) + asuint(((_e142 < int(0)) ? int(-1) : int(1)))), int(2))) + asuint(int(256)))) & 255u) << 16u)) | ((uint(asint(asuint(naga_div(asint(asuint(_e163) + asuint(((_e163 < int(0)) ? int(-1) : int(1)))), int(2))) + asuint(int(256)))) & 255u) << 24u))));
            uint _e178 = a;
            uint _e179 = b;
            uint _e199 = base;
            output.Store(uint((_e199 + 2u))*4, asuint(((((((_e178 & 65535u) + (_e179 & 65535u)) + 1u) >> 1u) & 65535u) | (((((((_e178 >> 16u) & 65535u) + ((_e179 >> 16u) & 65535u)) + 1u) >> 1u) & 65535u) << 16u))));
            uint _e204 = a;
            uint _e205 = b;
            uint _e247 = base;
            output.Store(uint((_e247 + 3u))*4, asuint(((((((((_e204 & 255u) + (_e205 & 255u)) + 1u) >> 1u) & 255u) | (((((((_e204 >> 8u) & 255u) + ((_e205 >> 8u) & 255u)) + 1u) >> 1u) & 255u) << 8u)) | (((((((_e204 >> 16u) & 255u) + ((_e205 >> 16u) & 255u)) + 1u) >> 1u) & 255u) << 16u)) | (((((((_e204 >> 24u) & 255u) + ((_e205 >> 24u) & 255u)) + 1u) >> 1u) & 255u) << 24u))));
        }
    }
    uint base_1 = ((4u + (count * 4u)) + (lane * 12u));
    value = 1u;
    scale = ZeroValueuint();
    bias = ZeroValueuint();
    scale = 16909060u;
    bias = 2164195711u;
    uint _e272 = value;
    value = (_e272 + uint(int(1)));
    uint _e276 = scale;
    uint _e278 = bias;
    uint _e279 = ((_e272 * _e276) ^ _e278);
    scale_1 = ZeroValueuint();
    bias_1 = ZeroValueuint();
    scale_1 = 50661129u;
    bias_1 = 4261576960u;
    uint _e288 = value;
    value = (_e288 + uint(int(1)));
    uint _e292 = scale_1;
    uint _e294 = bias_1;
    uint _e295 = ((_e288 * _e292) ^ _e294);
    int _e307 = asint(asuint(asint(asuint(int(((_e279 & 65535u) ^ 32768u))) - asuint(int(32768)))) + asuint(asint(asuint(int(((_e295 & 65535u) ^ 32768u))) - asuint(int(32768)))));
    int _e331 = asint(asuint(asint(asuint(int((((_e279 >> 16u) & 65535u) ^ 32768u))) - asuint(int(32768)))) + asuint(asint(asuint(int((((_e295 >> 16u) & 65535u) ^ 32768u))) - asuint(int(32768)))));
    output.Store(base_1*4, asuint(((uint(asint(asuint(naga_div(asint(asuint(_e307) + asuint(((_e307 < int(0)) ? int(-1) : int(1)))), int(2))) + asuint(int(65536)))) & 65535u) | ((uint(asint(asuint(naga_div(asint(asuint(_e331) + asuint(((_e331 < int(0)) ? int(-1) : int(1)))), int(2))) + asuint(int(65536)))) & 65535u) << 16u))));
    scale_2 = ZeroValueuint();
    bias_2 = ZeroValueuint();
    scale_2 = 16909060u;
    bias_2 = 2164195711u;
    uint _e351 = value;
    value = (_e351 + uint(int(1)));
    uint _e355 = scale_2;
    uint _e357 = bias_2;
    uint _e358 = ((_e351 * _e355) ^ _e357);
    scale_3 = ZeroValueuint();
    bias_3 = ZeroValueuint();
    scale_3 = 50661129u;
    bias_3 = 4261576960u;
    uint _e367 = value;
    value = (_e367 + uint(int(1)));
    uint _e371 = scale_3;
    uint _e373 = bias_3;
    uint _e374 = ((_e367 * _e371) ^ _e373);
    int _e386 = asint(asuint(asint(asuint(int(((_e358 & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int(((_e374 & 255u) ^ 128u))) - asuint(int(128)))));
    int _e410 = asint(asuint(asint(asuint(int((((_e358 >> 8u) & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int((((_e374 >> 8u) & 255u) ^ 128u))) - asuint(int(128)))));
    int _e431 = asint(asuint(asint(asuint(int((((_e358 >> 16u) & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int((((_e374 >> 16u) & 255u) ^ 128u))) - asuint(int(128)))));
    int _e452 = asint(asuint(asint(asuint(int((((_e358 >> 24u) & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int((((_e374 >> 24u) & 255u) ^ 128u))) - asuint(int(128)))));
    output.Store(uint((base_1 + 1u))*4, asuint(((((uint(asint(asuint(naga_div(asint(asuint(_e386) + asuint(((_e386 < int(0)) ? int(-1) : int(1)))), int(2))) + asuint(int(256)))) & 255u) | ((uint(asint(asuint(naga_div(asint(asuint(_e410) + asuint(((_e410 < int(0)) ? int(-1) : int(1)))), int(2))) + asuint(int(256)))) & 255u) << 8u)) | ((uint(asint(asuint(naga_div(asint(asuint(_e431) + asuint(((_e431 < int(0)) ? int(-1) : int(1)))), int(2))) + asuint(int(256)))) & 255u) << 16u)) | ((uint(asint(asuint(naga_div(asint(asuint(_e452) + asuint(((_e452 < int(0)) ? int(-1) : int(1)))), int(2))) + asuint(int(256)))) & 255u) << 24u))));
    scale_4 = ZeroValueuint();
    bias_4 = ZeroValueuint();
    scale_4 = 16909060u;
    bias_4 = 2164195711u;
    uint _e474 = value;
    value = (_e474 + uint(int(1)));
    uint _e478 = scale_4;
    uint _e480 = bias_4;
    uint _e481 = ((_e474 * _e478) ^ _e480);
    scale_5 = ZeroValueuint();
    bias_5 = ZeroValueuint();
    scale_5 = 50661129u;
    bias_5 = 4261576960u;
    uint _e490 = value;
    value = (_e490 + uint(int(1)));
    uint _e494 = scale_5;
    uint _e496 = bias_5;
    uint _e497 = ((_e490 * _e494) ^ _e496);
    output.Store(uint((base_1 + 2u))*4, asuint(((((((_e481 & 65535u) + (_e497 & 65535u)) + 1u) >> 1u) & 65535u) | (((((((_e481 >> 16u) & 65535u) + ((_e497 >> 16u) & 65535u)) + 1u) >> 1u) & 65535u) << 16u))));
    scale_6 = ZeroValueuint();
    bias_6 = ZeroValueuint();
    scale_6 = 16909060u;
    bias_6 = 2164195711u;
    uint _e529 = value;
    value = (_e529 + uint(int(1)));
    uint _e533 = scale_6;
    uint _e535 = bias_6;
    uint _e536 = ((_e529 * _e533) ^ _e535);
    scale_7 = ZeroValueuint();
    bias_7 = ZeroValueuint();
    scale_7 = 50661129u;
    bias_7 = 4261576960u;
    uint _e545 = value;
    value = (_e545 + uint(int(1)));
    uint _e549 = scale_7;
    uint _e551 = bias_7;
    uint _e552 = ((_e545 * _e549) ^ _e551);
    output.Store(uint((base_1 + 3u))*4, asuint(((((((((_e536 & 255u) + (_e552 & 255u)) + 1u) >> 1u) & 255u) | (((((((_e536 >> 8u) & 255u) + ((_e552 >> 8u) & 255u)) + 1u) >> 1u) & 255u) << 8u)) | (((((((_e536 >> 16u) & 255u) + ((_e552 >> 16u) & 255u)) + 1u) >> 1u) & 255u) << 16u)) | (((((((_e536 >> 24u) & 255u) + ((_e552 >> 24u) & 255u)) + 1u) >> 1u) & 255u) << 24u))));
    if (((lane & 1u) == 0u)) {
        uint _e602 = value;
        value = (_e602 + uint(int(1)));
        uint _e606 = value;
        value = (_e606 + uint(int(1)));
        int _e621 = asint(asuint(asint(asuint(int(((_e602 & 65535u) ^ 32768u))) - asuint(int(32768)))) + asuint(asint(asuint(int(((_e606 & 65535u) ^ 32768u))) - asuint(int(32768)))));
        int _e645 = asint(asuint(asint(asuint(int((((_e602 >> 16u) & 65535u) ^ 32768u))) - asuint(int(32768)))) + asuint(asint(asuint(int((((_e606 >> 16u) & 65535u) ^ 32768u))) - asuint(int(32768)))));
        local = ((uint(asint(asuint(naga_div(asint(asuint(_e621) + asuint(((_e621 < int(0)) ? int(-1) : int(1)))), int(2))) + asuint(int(65536)))) & 65535u) | ((uint(asint(asuint(naga_div(asint(asuint(_e645) + asuint(((_e645 < int(0)) ? int(-1) : int(1)))), int(2))) + asuint(int(65536)))) & 65535u) << 16u));
    } else {
        local = 0u;
    }
    uint _e658 = value;
    output.Store(uint((base_1 + 4u))*4, asuint(_e658));
    local_1 = false;
    if (false) {
        uint _e665 = value;
        value = (_e665 + uint(int(1)));
        uint _e669 = value;
        value = (_e669 + uint(int(1)));
        local_1 = (((((((_e665 & 65535u) + (_e669 & 65535u)) + 1u) >> 1u) & 65535u) | (((((((_e665 >> 16u) & 65535u) + ((_e669 >> 16u) & 65535u)) + 1u) >> 1u) & 65535u) << 16u)) != 0u);
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e696 = value;
        value = (_e696 + uint(int(1)));
        uint _e700 = value;
        value = (_e700 + uint(int(1)));
        int _e715 = asint(asuint(asint(asuint(int(((_e696 & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int(((_e700 & 255u) ^ 128u))) - asuint(int(128)))));
        int _e739 = asint(asuint(asint(asuint(int((((_e696 >> 8u) & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int((((_e700 >> 8u) & 255u) ^ 128u))) - asuint(int(128)))));
        int _e760 = asint(asuint(asint(asuint(int((((_e696 >> 16u) & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int((((_e700 >> 16u) & 255u) ^ 128u))) - asuint(int(128)))));
        int _e781 = asint(asuint(asint(asuint(int((((_e696 >> 24u) & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int((((_e700 >> 24u) & 255u) ^ 128u))) - asuint(int(128)))));
        local_2 = (((((uint(asint(asuint(naga_div(asint(asuint(_e715) + asuint(((_e715 < int(0)) ? int(-1) : int(1)))), int(2))) + asuint(int(256)))) & 255u) | ((uint(asint(asuint(naga_div(asint(asuint(_e739) + asuint(((_e739 < int(0)) ? int(-1) : int(1)))), int(2))) + asuint(int(256)))) & 255u) << 8u)) | ((uint(asint(asuint(naga_div(asint(asuint(_e760) + asuint(((_e760 < int(0)) ? int(-1) : int(1)))), int(2))) + asuint(int(256)))) & 255u) << 16u)) | ((uint(asint(asuint(naga_div(asint(asuint(_e781) + asuint(((_e781 < int(0)) ? int(-1) : int(1)))), int(2))) + asuint(int(256)))) & 255u) << 24u)) != 0u);
    }
    uint _e793 = value;
    value = (_e793 + uint(int(1)));
    uint _e797 = value;
    value = (_e797 + uint(int(1)));
    uint _e801 = value;
    output.Store(uint((base_1 + 5u))*4, asuint(_e801));
    index = 1u;
    uint _e808 = index;
    index = (_e808 + uint(int(1)));
    uint _e813 = asuint(input.Load(_e808*4));
    uint _e814 = index;
    index = (_e814 + uint(int(1)));
    uint _e819 = asuint(input.Load(_e814*4));
    output.Store(uint((base_1 + 6u))*4, asuint(((((((((_e813 & 255u) + (_e819 & 255u)) + 1u) >> 1u) & 255u) | (((((((_e813 >> 8u) & 255u) + ((_e819 >> 8u) & 255u)) + 1u) >> 1u) & 255u) << 8u)) | (((((((_e813 >> 16u) & 255u) + ((_e819 >> 16u) & 255u)) + 1u) >> 1u) & 255u) << 16u)) | (((((((_e813 >> 24u) & 255u) + ((_e819 >> 24u) & 255u)) + 1u) >> 1u) & 255u) << 24u))));
    uint _e865 = index;
    output.Store(uint((base_1 + 7u))*4, asuint(_e865));
    int _e883 = asint(asuint(asint(asuint(int(((4294967295u & 65535u) ^ 32768u))) - asuint(int(32768)))) + asuint(asint(asuint(int(((0u & 65535u) ^ 32768u))) - asuint(int(32768)))));
    int _e907 = asint(asuint(asint(asuint(int((((4294967295u >> 16u) & 65535u) ^ 32768u))) - asuint(int(32768)))) + asuint(asint(asuint(int((((0u >> 16u) & 65535u) ^ 32768u))) - asuint(int(32768)))));
    output.Store(uint((base_1 + 8u))*4, asuint(((uint(asint(asuint(naga_div(asint(asuint(_e883) + asuint(((_e883 < int(0)) ? int(-1) : int(1)))), int(2))) + asuint(int(65536)))) & 65535u) | ((uint(asint(asuint(naga_div(asint(asuint(_e907) + asuint(((_e907 < int(0)) ? int(-1) : int(1)))), int(2))) + asuint(int(65536)))) & 65535u) << 16u))));
    int _e934 = asint(asuint(asint(asuint(int(((4261281277u & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int(((0u & 255u) ^ 128u))) - asuint(int(128)))));
    int _e958 = asint(asuint(asint(asuint(int((((4261281277u >> 8u) & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int((((0u >> 8u) & 255u) ^ 128u))) - asuint(int(128)))));
    int _e979 = asint(asuint(asint(asuint(int((((4261281277u >> 16u) & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int((((0u >> 16u) & 255u) ^ 128u))) - asuint(int(128)))));
    int _e1000 = asint(asuint(asint(asuint(int((((4261281277u >> 24u) & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int((((0u >> 24u) & 255u) ^ 128u))) - asuint(int(128)))));
    output.Store(uint((base_1 + 9u))*4, asuint(((((uint(asint(asuint(naga_div(asint(asuint(_e934) + asuint(((_e934 < int(0)) ? int(-1) : int(1)))), int(2))) + asuint(int(256)))) & 255u) | ((uint(asint(asuint(naga_div(asint(asuint(_e958) + asuint(((_e958 < int(0)) ? int(-1) : int(1)))), int(2))) + asuint(int(256)))) & 255u) << 8u)) | ((uint(asint(asuint(naga_div(asint(asuint(_e979) + asuint(((_e979 < int(0)) ? int(-1) : int(1)))), int(2))) + asuint(int(256)))) & 255u) << 16u)) | ((uint(asint(asuint(naga_div(asint(asuint(_e1000) + asuint(((_e1000 < int(0)) ? int(-1) : int(1)))), int(2))) + asuint(int(256)))) & 255u) << 24u))));
    output.Store(uint((base_1 + 10u))*4, asuint(((((((4294967295u & 65535u) + (0u & 65535u)) + 1u) >> 1u) & 65535u) | (((((((4294967295u >> 16u) & 65535u) + ((0u >> 16u) & 65535u)) + 1u) >> 1u) & 65535u) << 16u))));
    output.Store(uint((base_1 + 11u))*4, asuint(((((((((4294967295u & 255u) + (4294967295u & 255u)) + 1u) >> 1u) & 255u) | (((((((4294967295u >> 8u) & 255u) + ((4294967295u >> 8u) & 255u)) + 1u) >> 1u) & 255u) << 8u)) | (((((((4294967295u >> 16u) & 255u) + ((4294967295u >> 16u) & 255u)) + 1u) >> 1u) & 255u) << 16u)) | (((((((4294967295u >> 24u) & 255u) + ((4294967295u >> 24u) & 255u)) + 1u) >> 1u) & 255u) << 24u))));
}
