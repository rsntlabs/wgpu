#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

layout(std430) buffer type_1_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) readonly buffer type_1_block_1Compute { uint _group_0_binding_1_cs[]; };


void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uint row = 0u;
    uint a = 0u;
    uint b = 0u;
    uint value = 0u;
    uint local = 0u;
    bool local_1 = false;
    bool local_2 = false;
    uint index = 0u;
    uint scale = 0u;
    uint scale_1 = 0u;
    uint scale_2 = 0u;
    uint scale_3 = 0u;
    uint lane = threadIdx.x;
    uint count = _group_0_binding_1_cs[uint(0)];
    {
        row = lane;
        bool loop_init = true;
        while(true) {
            if (!loop_init) {
                uint _e89 = row;
                row = (_e89 + 4u);
            }
            loop_init = false;
            uint _e8 = row;
            if ((_e8 < count)) {
            } else {
                break;
            }
            uint _e10 = row;
            uint _e17 = _group_0_binding_1_cs[uint((1u + (_e10 * 2u)))];
            a = _e17;
            uint _e19 = row;
            uint _e26 = _group_0_binding_1_cs[uint((2u + (_e19 * 2u)))];
            b = _e26;
            uint _e28 = a;
            uint _e29 = b;
            uint _e31 = (_e28 & 65535u);
            uint _e32 = (_e29 & 65535u);
            uint _e34 = (_e28 >> 16u);
            uint _e35 = (_e29 >> 16u);
            uint _e39 = ((_e34 * _e32) + ((_e31 * _e32) >> 16u));
            uint _e48 = row;
            _group_0_binding_0_cs[uint((4u + (_e48 * 2u)))] = (((_e34 * _e35) + (_e39 >> 16u)) + (((_e31 * _e35) + (_e39 & 65535u)) >> 16u));
            uint _e56 = a;
            int _e57 = int(_e56);
            uint _e58 = b;
            int _e59 = int(_e58);
            int _e61 = (_e57 & 65535);
            int _e62 = (_e59 & 65535);
            int _e64 = (_e57 >> 16u);
            int _e65 = (_e59 >> 16u);
            int _e72 = ((_e64 * _e62) + int(((uint(_e61) * uint(_e62)) >> 16u)));
            uint _e82 = row;
            _group_0_binding_0_cs[uint((5u + (_e82 * 2u)))] = uint((((_e64 * _e65) + (_e72 >> 16u)) + (((_e61 * _e65) + (_e72 & 65535)) >> 16u)));
        }
    }
    uint base = ((4u + (count * 2u)) + (lane * 10u));
    value = 1u;
    scale = 0u;
    scale = 1073741825u;
    uint _e105 = value;
    value = (_e105 + uint(1));
    uint _e109 = scale;
    uint _e110 = (_e105 * _e109);
    scale_1 = 0u;
    scale_1 = 536870915u;
    uint _e115 = value;
    value = (_e115 + uint(1));
    uint _e119 = scale_1;
    uint _e120 = (_e115 * _e119);
    uint _e122 = (_e110 & 65535u);
    uint _e123 = (_e120 & 65535u);
    uint _e125 = (_e110 >> 16u);
    uint _e126 = (_e120 >> 16u);
    uint _e130 = ((_e125 * _e123) + ((_e122 * _e123) >> 16u));
    _group_0_binding_0_cs[base] = (((_e125 * _e126) + (_e130 >> 16u)) + (((_e122 * _e126) + (_e130 & 65535u)) >> 16u));
    scale_2 = 0u;
    scale_2 = 1073741825u;
    uint _e145 = value;
    value = (_e145 + uint(1));
    uint _e149 = scale_2;
    int _e151 = int((_e145 * _e149));
    scale_3 = 0u;
    scale_3 = 536870915u;
    uint _e156 = value;
    value = (_e156 + uint(1));
    uint _e160 = scale_3;
    int _e162 = int((_e156 * _e160));
    int _e164 = (_e151 & 65535);
    int _e165 = (_e162 & 65535);
    int _e167 = (_e151 >> 16u);
    int _e168 = (_e162 >> 16u);
    int _e175 = ((_e167 * _e165) + int(((uint(_e164) * uint(_e165)) >> 16u)));
    _group_0_binding_0_cs[uint((base + 1u))] = uint((((_e167 * _e168) + (_e175 >> 16u)) + (((_e164 * _e168) + (_e175 & 65535)) >> 16u)));
    if (((lane & 1u) == 0u)) {
        uint _e193 = value;
        value = (_e193 + uint(1));
        uint _e197 = value;
        value = (_e197 + uint(1));
        uint _e202 = (_e193 & 65535u);
        uint _e203 = (_e197 & 65535u);
        uint _e205 = (_e193 >> 16u);
        uint _e206 = (_e197 >> 16u);
        uint _e210 = ((_e205 * _e203) + ((_e202 * _e203) >> 16u));
        local = (((_e205 * _e206) + (_e210 >> 16u)) + (((_e202 * _e206) + (_e210 & 65535u)) >> 16u));
    } else {
        local = 0u;
    }
    uint _e222 = value;
    _group_0_binding_0_cs[uint((base + 2u))] = _e222;
    local_1 = false;
    if (false) {
        uint _e229 = value;
        value = (_e229 + uint(1));
        int _e233 = int(_e229);
        uint _e234 = value;
        value = (_e234 + uint(1));
        int _e238 = int(_e234);
        int _e240 = (_e233 & 65535);
        int _e241 = (_e238 & 65535);
        int _e243 = (_e233 >> 16u);
        int _e244 = (_e238 >> 16u);
        int _e251 = ((_e243 * _e241) + int(((uint(_e240) * uint(_e241)) >> 16u)));
        local_1 = ((((_e243 * _e244) + (_e251 >> 16u)) + (((_e240 * _e244) + (_e251 & 65535)) >> 16u)) != 0);
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e264 = value;
        value = (_e264 + uint(1));
        uint _e268 = value;
        value = (_e268 + uint(1));
        uint _e273 = (_e264 & 65535u);
        uint _e274 = (_e268 & 65535u);
        uint _e276 = (_e264 >> 16u);
        uint _e277 = (_e268 >> 16u);
        uint _e281 = ((_e276 * _e274) + ((_e273 * _e274) >> 16u));
        local_2 = ((((_e276 * _e277) + (_e281 >> 16u)) + (((_e273 * _e277) + (_e281 & 65535u)) >> 16u)) != 0u);
    }
    uint _e292 = value;
    value = (_e292 + uint(1));
    uint _e296 = value;
    value = (_e296 + uint(1));
    uint _e300 = value;
    _group_0_binding_0_cs[uint((base + 3u))] = _e300;
    index = 1u;
    uint _e307 = index;
    index = (_e307 + uint(1));
    uint _e312 = _group_0_binding_1_cs[_e307];
    uint _e313 = index;
    index = (_e313 + uint(1));
    uint _e318 = _group_0_binding_1_cs[_e313];
    uint _e320 = (_e312 & 65535u);
    uint _e321 = (_e318 & 65535u);
    uint _e323 = (_e312 >> 16u);
    uint _e324 = (_e318 >> 16u);
    uint _e328 = ((_e323 * _e321) + ((_e320 * _e321) >> 16u));
    _group_0_binding_0_cs[uint((base + 4u))] = (((_e323 * _e324) + (_e328 >> 16u)) + (((_e320 * _e324) + (_e328 & 65535u)) >> 16u));
    uint _e341 = index;
    _group_0_binding_0_cs[uint((base + 5u))] = _e341;
    int _e347 = -(1);
    int _e349 = (_e347 & 65535);
    int _e351 = (1 & 65535);
    int _e353 = (_e347 >> 16u);
    int _e354 = (1 >> 16u);
    int _e361 = ((_e353 * _e351) + int(((uint(_e349) * uint(_e351)) >> 16u)));
    _group_0_binding_0_cs[uint((base + 6u))] = uint((((_e353 * _e354) + (_e361 >> 16u)) + (((_e349 * _e354) + (_e361 & 65535)) >> 16u)));
    int _e378 = (-(2147483647) - 1);
    int _e382 = (-(2147483647) - 1);
    int _e384 = (_e378 & 65535);
    int _e385 = (_e382 & 65535);
    int _e387 = (_e378 >> 16u);
    int _e388 = (_e382 >> 16u);
    int _e395 = ((_e387 * _e385) + int(((uint(_e384) * uint(_e385)) >> 16u)));
    _group_0_binding_0_cs[uint((base + 7u))] = uint((((_e387 * _e388) + (_e395 >> 16u)) + (((_e384 * _e388) + (_e395 & 65535)) >> 16u)));
    uint _e411 = (4294967295u & 65535u);
    uint _e413 = (4294967295u & 65535u);
    uint _e415 = (4294967295u >> 16u);
    uint _e416 = (4294967295u >> 16u);
    uint _e420 = ((_e415 * _e413) + ((_e411 * _e413) >> 16u));
    _group_0_binding_0_cs[uint((base + 8u))] = (((_e415 * _e416) + (_e420 >> 16u)) + (((_e411 * _e416) + (_e420 & 65535u)) >> 16u));
    uint _e435 = uint(-(1));
    uint _e437 = (_e435 & 65535u);
    uint _e439 = (2u & 65535u);
    uint _e441 = (_e435 >> 16u);
    uint _e442 = (2u >> 16u);
    uint _e446 = ((_e441 * _e439) + ((_e437 * _e439) >> 16u));
    _group_0_binding_0_cs[uint((base + 9u))] = (((_e441 * _e442) + (_e446 >> 16u)) + (((_e437 * _e442) + (_e446 & 65535u)) >> 16u));
}

