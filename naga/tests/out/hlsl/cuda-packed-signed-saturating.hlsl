RWByteAddressBuffer output : register(u0);
ByteAddressBuffer input : register(t1);

uint ZeroValueuint() {
    return (uint)0;
}

[numthreads(64, 1, 1)]
void packed_signed_saturating(uint3 threadIdx : SV_GroupThreadID)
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
                uint _e280 = row;
                row = (_e280 + 64u);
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
            uint _e73 = base;
            output.Store(_e73*4, asuint(((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int(((_e34 & 65535u) ^ 32768u))) - asuint(int(32768)))) + asuint(asint(asuint(int(((_e35 & 65535u) ^ 32768u))) - asuint(int(32768))))), int(-32768), int(32767))) + asuint(int(65536)))) & 65535u) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((_e34 >> 16u) & 65535u) ^ 32768u))) - asuint(int(32768)))) + asuint(asint(asuint(int((((_e35 >> 16u) & 65535u) ^ 32768u))) - asuint(int(32768))))), int(-32768), int(32767))) + asuint(int(65536)))) & 65535u) << 16u))));
            uint _e76 = a;
            uint _e77 = b;
            uint _e151 = base;
            output.Store(uint((_e151 + 1u))*4, asuint(((((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int(((_e76 & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int(((_e77 & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((_e76 >> 8u) & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int((((_e77 >> 8u) & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) << 8u)) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((_e76 >> 16u) & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int((((_e77 >> 16u) & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) << 16u)) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((_e76 >> 24u) & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int((((_e77 >> 24u) & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) << 24u))));
            uint _e156 = a;
            uint _e157 = b;
            uint _e195 = base;
            output.Store(uint((_e195 + 2u))*4, asuint(((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int(((_e156 & 65535u) ^ 32768u))) - asuint(int(32768)))) - asuint(asint(asuint(int(((_e157 & 65535u) ^ 32768u))) - asuint(int(32768))))), int(-32768), int(32767))) + asuint(int(65536)))) & 65535u) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((_e156 >> 16u) & 65535u) ^ 32768u))) - asuint(int(32768)))) - asuint(asint(asuint(int((((_e157 >> 16u) & 65535u) ^ 32768u))) - asuint(int(32768))))), int(-32768), int(32767))) + asuint(int(65536)))) & 65535u) << 16u))));
            uint _e200 = a;
            uint _e201 = b;
            uint _e275 = base;
            output.Store(uint((_e275 + 3u))*4, asuint(((((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int(((_e200 & 255u) ^ 128u))) - asuint(int(128)))) - asuint(asint(asuint(int(((_e201 & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((_e200 >> 8u) & 255u) ^ 128u))) - asuint(int(128)))) - asuint(asint(asuint(int((((_e201 >> 8u) & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) << 8u)) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((_e200 >> 16u) & 255u) ^ 128u))) - asuint(int(128)))) - asuint(asint(asuint(int((((_e201 >> 16u) & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) << 16u)) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((_e200 >> 24u) & 255u) ^ 128u))) - asuint(int(128)))) - asuint(asint(asuint(int((((_e201 >> 24u) & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) << 24u))));
        }
    }
    uint base_1 = ((4u + (count * 4u)) + (lane * 12u));
    value = 1u;
    scale = ZeroValueuint();
    bias = ZeroValueuint();
    scale = 16909060u;
    bias = 2164195711u;
    uint _e300 = value;
    value = (_e300 + uint(int(1)));
    uint _e304 = scale;
    uint _e306 = bias;
    uint _e307 = ((_e300 * _e304) ^ _e306);
    scale_1 = ZeroValueuint();
    bias_1 = ZeroValueuint();
    scale_1 = 50661129u;
    bias_1 = 4261576960u;
    uint _e316 = value;
    value = (_e316 + uint(int(1)));
    uint _e320 = scale_1;
    uint _e322 = bias_1;
    uint _e323 = ((_e316 * _e320) ^ _e322);
    output.Store(base_1*4, asuint(((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int(((_e307 & 65535u) ^ 32768u))) - asuint(int(32768)))) + asuint(asint(asuint(int(((_e323 & 65535u) ^ 32768u))) - asuint(int(32768))))), int(-32768), int(32767))) + asuint(int(65536)))) & 65535u) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((_e307 >> 16u) & 65535u) ^ 32768u))) - asuint(int(32768)))) + asuint(asint(asuint(int((((_e323 >> 16u) & 65535u) ^ 32768u))) - asuint(int(32768))))), int(-32768), int(32767))) + asuint(int(65536)))) & 65535u) << 16u))));
    scale_2 = ZeroValueuint();
    bias_2 = ZeroValueuint();
    scale_2 = 16909060u;
    bias_2 = 2164195711u;
    uint _e371 = value;
    value = (_e371 + uint(int(1)));
    uint _e375 = scale_2;
    uint _e377 = bias_2;
    uint _e378 = ((_e371 * _e375) ^ _e377);
    scale_3 = ZeroValueuint();
    bias_3 = ZeroValueuint();
    scale_3 = 50661129u;
    bias_3 = 4261576960u;
    uint _e387 = value;
    value = (_e387 + uint(int(1)));
    uint _e391 = scale_3;
    uint _e393 = bias_3;
    uint _e394 = ((_e387 * _e391) ^ _e393);
    output.Store(uint((base_1 + 1u))*4, asuint(((((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int(((_e378 & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int(((_e394 & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((_e378 >> 8u) & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int((((_e394 >> 8u) & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) << 8u)) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((_e378 >> 16u) & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int((((_e394 >> 16u) & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) << 16u)) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((_e378 >> 24u) & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int((((_e394 >> 24u) & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) << 24u))));
    scale_4 = ZeroValueuint();
    bias_4 = ZeroValueuint();
    scale_4 = 16909060u;
    bias_4 = 2164195711u;
    uint _e480 = value;
    value = (_e480 + uint(int(1)));
    uint _e484 = scale_4;
    uint _e486 = bias_4;
    uint _e487 = ((_e480 * _e484) ^ _e486);
    scale_5 = ZeroValueuint();
    bias_5 = ZeroValueuint();
    scale_5 = 50661129u;
    bias_5 = 4261576960u;
    uint _e496 = value;
    value = (_e496 + uint(int(1)));
    uint _e500 = scale_5;
    uint _e502 = bias_5;
    uint _e503 = ((_e496 * _e500) ^ _e502);
    output.Store(uint((base_1 + 2u))*4, asuint(((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int(((_e487 & 65535u) ^ 32768u))) - asuint(int(32768)))) - asuint(asint(asuint(int(((_e503 & 65535u) ^ 32768u))) - asuint(int(32768))))), int(-32768), int(32767))) + asuint(int(65536)))) & 65535u) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((_e487 >> 16u) & 65535u) ^ 32768u))) - asuint(int(32768)))) - asuint(asint(asuint(int((((_e503 >> 16u) & 65535u) ^ 32768u))) - asuint(int(32768))))), int(-32768), int(32767))) + asuint(int(65536)))) & 65535u) << 16u))));
    scale_6 = ZeroValueuint();
    bias_6 = ZeroValueuint();
    scale_6 = 16909060u;
    bias_6 = 2164195711u;
    uint _e553 = value;
    value = (_e553 + uint(int(1)));
    uint _e557 = scale_6;
    uint _e559 = bias_6;
    uint _e560 = ((_e553 * _e557) ^ _e559);
    scale_7 = ZeroValueuint();
    bias_7 = ZeroValueuint();
    scale_7 = 50661129u;
    bias_7 = 4261576960u;
    uint _e569 = value;
    value = (_e569 + uint(int(1)));
    uint _e573 = scale_7;
    uint _e575 = bias_7;
    uint _e576 = ((_e569 * _e573) ^ _e575);
    output.Store(uint((base_1 + 3u))*4, asuint(((((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int(((_e560 & 255u) ^ 128u))) - asuint(int(128)))) - asuint(asint(asuint(int(((_e576 & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((_e560 >> 8u) & 255u) ^ 128u))) - asuint(int(128)))) - asuint(asint(asuint(int((((_e576 >> 8u) & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) << 8u)) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((_e560 >> 16u) & 255u) ^ 128u))) - asuint(int(128)))) - asuint(asint(asuint(int((((_e576 >> 16u) & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) << 16u)) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((_e560 >> 24u) & 255u) ^ 128u))) - asuint(int(128)))) - asuint(asint(asuint(int((((_e576 >> 24u) & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) << 24u))));
    if (((lane & 1u) == 0u)) {
        uint _e658 = value;
        value = (_e658 + uint(int(1)));
        uint _e662 = value;
        value = (_e662 + uint(int(1)));
        local = ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int(((_e658 & 65535u) ^ 32768u))) - asuint(int(32768)))) + asuint(asint(asuint(int(((_e662 & 65535u) ^ 32768u))) - asuint(int(32768))))), int(-32768), int(32767))) + asuint(int(65536)))) & 65535u) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((_e658 >> 16u) & 65535u) ^ 32768u))) - asuint(int(32768)))) + asuint(asint(asuint(int((((_e662 >> 16u) & 65535u) ^ 32768u))) - asuint(int(32768))))), int(-32768), int(32767))) + asuint(int(65536)))) & 65535u) << 16u));
    } else {
        local = 0u;
    }
    uint _e706 = value;
    output.Store(uint((base_1 + 4u))*4, asuint(_e706));
    local_1 = false;
    if (false) {
        uint _e713 = value;
        value = (_e713 + uint(int(1)));
        uint _e717 = value;
        value = (_e717 + uint(int(1)));
        local_1 = (((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int(((_e713 & 65535u) ^ 32768u))) - asuint(int(32768)))) - asuint(asint(asuint(int(((_e717 & 65535u) ^ 32768u))) - asuint(int(32768))))), int(-32768), int(32767))) + asuint(int(65536)))) & 65535u) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((_e713 >> 16u) & 65535u) ^ 32768u))) - asuint(int(32768)))) - asuint(asint(asuint(int((((_e717 >> 16u) & 65535u) ^ 32768u))) - asuint(int(32768))))), int(-32768), int(32767))) + asuint(int(65536)))) & 65535u) << 16u)) != 0u);
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e762 = value;
        value = (_e762 + uint(int(1)));
        uint _e766 = value;
        value = (_e766 + uint(int(1)));
        local_2 = (((((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int(((_e762 & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int(((_e766 & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((_e762 >> 8u) & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int((((_e766 >> 8u) & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) << 8u)) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((_e762 >> 16u) & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int((((_e766 >> 16u) & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) << 16u)) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((_e762 >> 24u) & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int((((_e766 >> 24u) & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) << 24u)) != 0u);
    }
    uint _e845 = value;
    value = (_e845 + uint(int(1)));
    uint _e849 = value;
    value = (_e849 + uint(int(1)));
    uint _e853 = value;
    output.Store(uint((base_1 + 5u))*4, asuint(_e853));
    index = 1u;
    uint _e860 = index;
    index = (_e860 + uint(int(1)));
    uint _e865 = asuint(input.Load(_e860*4));
    uint _e866 = index;
    index = (_e866 + uint(int(1)));
    uint _e871 = asuint(input.Load(_e866*4));
    output.Store(uint((base_1 + 6u))*4, asuint(((((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int(((_e865 & 255u) ^ 128u))) - asuint(int(128)))) - asuint(asint(asuint(int(((_e871 & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((_e865 >> 8u) & 255u) ^ 128u))) - asuint(int(128)))) - asuint(asint(asuint(int((((_e871 >> 8u) & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) << 8u)) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((_e865 >> 16u) & 255u) ^ 128u))) - asuint(int(128)))) - asuint(asint(asuint(int((((_e871 >> 16u) & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) << 16u)) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((_e865 >> 24u) & 255u) ^ 128u))) - asuint(int(128)))) - asuint(asint(asuint(int((((_e871 >> 24u) & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) << 24u))));
    uint _e949 = index;
    output.Store(uint((base_1 + 7u))*4, asuint(_e949));
    output.Store(uint((base_1 + 8u))*4, asuint(((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int(((2147450879u & 65535u) ^ 32768u))) - asuint(int(32768)))) + asuint(asint(asuint(int(((65537u & 65535u) ^ 32768u))) - asuint(int(32768))))), int(-32768), int(32767))) + asuint(int(65536)))) & 65535u) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((2147450879u >> 16u) & 65535u) ^ 32768u))) - asuint(int(32768)))) + asuint(asint(asuint(int((((65537u >> 16u) & 65535u) ^ 32768u))) - asuint(int(32768))))), int(-32768), int(32767))) + asuint(int(65536)))) & 65535u) << 16u))));
    output.Store(uint((base_1 + 9u))*4, asuint(((((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int(((2139062143u & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int(((16843009u & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((2139062143u >> 8u) & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int((((16843009u >> 8u) & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) << 8u)) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((2139062143u >> 16u) & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int((((16843009u >> 16u) & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) << 16u)) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((2139062143u >> 24u) & 255u) ^ 128u))) - asuint(int(128)))) + asuint(asint(asuint(int((((16843009u >> 24u) & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) << 24u))));
    output.Store(uint((base_1 + 10u))*4, asuint(((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int(((2147516416u & 65535u) ^ 32768u))) - asuint(int(32768)))) - asuint(asint(asuint(int(((65537u & 65535u) ^ 32768u))) - asuint(int(32768))))), int(-32768), int(32767))) + asuint(int(65536)))) & 65535u) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((2147516416u >> 16u) & 65535u) ^ 32768u))) - asuint(int(32768)))) - asuint(asint(asuint(int((((65537u >> 16u) & 65535u) ^ 32768u))) - asuint(int(32768))))), int(-32768), int(32767))) + asuint(int(65536)))) & 65535u) << 16u))));
    output.Store(uint((base_1 + 11u))*4, asuint(((((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int(((2155905152u & 255u) ^ 128u))) - asuint(int(128)))) - asuint(asint(asuint(int(((16843009u & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((2155905152u >> 8u) & 255u) ^ 128u))) - asuint(int(128)))) - asuint(asint(asuint(int((((16843009u >> 8u) & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) << 8u)) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((2155905152u >> 16u) & 255u) ^ 128u))) - asuint(int(128)))) - asuint(asint(asuint(int((((16843009u >> 16u) & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) << 16u)) | ((uint(asint(asuint(clamp(asint(asuint(asint(asuint(int((((2155905152u >> 24u) & 255u) ^ 128u))) - asuint(int(128)))) - asuint(asint(asuint(int((((16843009u >> 24u) & 255u) ^ 128u))) - asuint(int(128))))), int(-128), int(127))) + asuint(int(256)))) & 255u) << 24u))));
}
