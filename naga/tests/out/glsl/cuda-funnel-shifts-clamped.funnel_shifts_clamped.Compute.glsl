#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

layout(std430) buffer type_1_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) readonly buffer type_1_block_1Compute { uint _group_0_binding_1_cs[]; };


void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uint row = 0u;
    uint at = 0u;
    uint lo = 0u;
    uint hi = 0u;
    uint shift = 0u;
    uint value = 0u;
    uint local = 0u;
    bool local_1 = false;
    bool local_2 = false;
    uint index = 0u;
    uint lane = threadIdx.x;
    uint count = _group_0_binding_1_cs[uint(0)];
    {
        row = lane;
        bool loop_init = true;
        while(true) {
            if (!loop_init) {
                uint _e81 = row;
                row = (_e81 + 4u);
            }
            loop_init = false;
            uint _e8 = row;
            if ((_e8 < count)) {
            } else {
                break;
            }
            uint _e10 = row;
            at = (1u + (_e10 * 3u));
            uint _e16 = at;
            uint _e18 = _group_0_binding_1_cs[_e16];
            lo = _e18;
            uint _e20 = at;
            uint _e25 = _group_0_binding_1_cs[uint((_e20 + 1u))];
            hi = _e25;
            uint _e27 = at;
            uint _e32 = _group_0_binding_1_cs[uint((_e27 + 2u))];
            shift = _e32;
            uint _e34 = lo;
            uint _e35 = hi;
            uint _e36 = shift;
            uint _e38 = (_e36 & 31u);
            uint _e50 = row;
            _group_0_binding_0_cs[uint((4u + (_e50 * 2u)))] = ((_e36 >= 32u) ? _e34 : ((_e38 != 0u) ? ((_e35 << _e38) | (_e34 >> ((32u - _e38) & 31u))) : _e35));
            uint _e58 = lo;
            uint _e59 = hi;
            uint _e60 = shift;
            uint _e62 = (_e60 & 31u);
            uint _e74 = row;
            _group_0_binding_0_cs[uint((5u + (_e74 * 2u)))] = ((_e60 >= 32u) ? _e59 : ((_e62 != 0u) ? ((_e58 >> _e62) | (_e59 << ((32u - _e62) & 31u))) : _e58));
        }
    }
    uint base = ((4u + (count * 2u)) + (lane * 6u));
    value = 1u;
    uint _e93 = value;
    value = (_e93 + uint(1));
    uint _e97 = value;
    value = (_e97 + uint(1));
    uint _e101 = value;
    value = (_e101 + uint(1));
    uint _e106 = (_e101 & 31u);
    _group_0_binding_0_cs[base] = ((_e101 >= 32u) ? _e93 : ((_e106 != 0u) ? ((_e97 << _e106) | (_e93 >> ((32u - _e106) & 31u))) : _e97));
    uint _e120 = value;
    value = (_e120 + uint(1));
    uint _e124 = value;
    value = (_e124 + uint(1));
    uint _e128 = value;
    value = (_e128 + uint(1));
    uint _e133 = (_e128 & 31u);
    _group_0_binding_0_cs[uint((base + 1u))] = ((_e128 >= 32u) ? _e124 : ((_e133 != 0u) ? ((_e120 >> _e133) | (_e124 << ((32u - _e133) & 31u))) : _e120));
    if (((lane & 1u) == 0u)) {
        uint _e153 = value;
        value = (_e153 + uint(1));
        uint _e157 = value;
        value = (_e157 + uint(1));
        uint _e161 = value;
        value = (_e161 + uint(1));
        uint _e166 = (_e161 & 31u);
        local = ((_e161 >= 32u) ? _e153 : ((_e166 != 0u) ? ((_e157 << _e166) | (_e153 >> ((32u - _e166) & 31u))) : _e157));
    } else {
        local = 0u;
    }
    uint _e181 = value;
    _group_0_binding_0_cs[uint((base + 2u))] = _e181;
    local_1 = false;
    if (false) {
        uint _e188 = value;
        value = (_e188 + uint(1));
        uint _e192 = value;
        value = (_e192 + uint(1));
        uint _e196 = value;
        value = (_e196 + uint(1));
        uint _e201 = (_e196 & 31u);
        local_1 = (((_e196 >= 32u) ? _e192 : ((_e201 != 0u) ? ((_e188 >> _e201) | (_e192 << ((32u - _e201) & 31u))) : _e188)) != 0u);
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e217 = value;
        value = (_e217 + uint(1));
        uint _e221 = value;
        value = (_e221 + uint(1));
        uint _e225 = value;
        value = (_e225 + uint(1));
        uint _e230 = (_e225 & 31u);
        local_2 = (((_e225 >= 32u) ? _e217 : ((_e230 != 0u) ? ((_e221 << _e230) | (_e217 >> ((32u - _e230) & 31u))) : _e221)) != 0u);
    }
    uint _e244 = value;
    value = (_e244 + uint(1));
    uint _e248 = value;
    value = (_e248 + uint(1));
    uint _e252 = value;
    value = (_e252 + uint(1));
    uint _e256 = value;
    _group_0_binding_0_cs[uint((base + 3u))] = _e256;
    index = 1u;
    uint _e263 = index;
    index = (_e263 + uint(1));
    uint _e268 = _group_0_binding_1_cs[_e263];
    uint _e269 = index;
    index = (_e269 + uint(1));
    uint _e274 = _group_0_binding_1_cs[_e269];
    uint _e275 = index;
    index = (_e275 + uint(1));
    uint _e280 = _group_0_binding_1_cs[_e275];
    uint _e282 = (_e280 & 31u);
    _group_0_binding_0_cs[uint((base + 4u))] = ((_e280 >= 32u) ? _e268 : ((_e282 != 0u) ? ((_e274 << _e282) | (_e268 >> ((32u - _e282) & 31u))) : _e274));
    uint _e298 = index;
    _group_0_binding_0_cs[uint((base + 5u))] = _e298;
}

