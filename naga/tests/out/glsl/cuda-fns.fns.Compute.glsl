#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

layout(std430) buffer type_2_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) readonly buffer type_2_block_1Compute { uint _group_0_binding_1_cs[]; };

shared uint shared_values[4];


uint _naga_fns(uint mask, uint base, int offset) {
    int position = 0;
    int remaining = 0;
    if ((base > 31u)) {
        return 4294967295u;
    }
    uint _e8 = (base & 31u);
    if ((offset == 0)) {
        return ((((mask >> _e8) & 1u) != 0u) ? base : 4294967295u);
    }
    int _e18 = ((offset > 0) ? 1 : -1);
    position = int(_e8);
    remaining = offset;
    while(true) {
        int _e23 = position;
        if (((_e23 < 0) || (_e23 > 31))) {
            break;
        }
        uint _e27 = uint(_e23);
        if ((((mask >> (_e27 & 31u)) & 1u) != 0u)) {
            int _e32 = remaining;
            if ((_e32 == _e18)) {
                return _e27;
            }
            remaining = (_e32 - _e18);
        }
        position = (_e23 + _e18);
    }
    return 4294967295u;
}

void main() {
    if (gl_LocalInvocationID == uvec3(0u)) {
        shared_values = uint[4](0u, 0u, 0u, 0u);
    }
    memoryBarrierShared();
    barrier();
    uvec3 threadIdx = gl_LocalInvocationID;
    uint row = 0u;
    uint at = 0u;
    uint value = 0u;
    uint local = 0u;
    bool local_1 = false;
    bool local_2 = false;
    uint index = 0u;
    uint lane = threadIdx.x;
    uint count = _group_0_binding_1_cs[uint(0)];
    shared_values[lane] = (lane + 1u);
    uint _e14 = _naga_fns(1u, 0u, 1);
    if ((_e14 == 0u)) {
        memoryBarrierBuffer();
        memoryBarrierShared();
        barrier();
    }
    {
        row = lane;
        bool loop_init = true;
        while(true) {
            if (!loop_init) {
                uint _e49 = row;
                row = (_e49 + 4u);
            }
            loop_init = false;
            uint _e18 = row;
            if ((_e18 < count)) {
            } else {
                break;
            }
            uint _e20 = row;
            at = (1u + (_e20 * 3u));
            uint _e26 = at;
            uint _e28 = _group_0_binding_1_cs[_e26];
            uint _e29 = at;
            uint _e34 = _group_0_binding_1_cs[uint((_e29 + 1u))];
            uint _e35 = at;
            uint _e40 = _group_0_binding_1_cs[uint((_e35 + 2u))];
            uint _e42 = _naga_fns(_e28, _e34, int(_e40));
            uint _e43 = row;
            _group_0_binding_0_cs[uint((4u + _e43))] = _e42;
        }
    }
    uint base_1 = ((4u + count) + (lane * 11u));
    value = 1u;
    uint _e59 = value;
    value = (_e59 + uint(1));
    uint _e67 = value;
    value = (_e67 + uint(1));
    uint _e75 = value;
    value = (_e75 + uint(1));
    uint _e82 = _naga_fns(((_e59 * 16909060u) ^ 2164195711u), ((_e67 * 5u) & 31u), (2 - int(_e75)));
    _group_0_binding_0_cs[base_1] = _e82;
    uint _e85 = value;
    _group_0_binding_0_cs[uint((base_1 + 1u))] = _e85;
    if (((lane & 1u) == 0u)) {
        uint _e94 = value;
        value = (_e94 + uint(1));
        uint _e100 = _naga_fns(_e94, 0u, 1);
        local = _e100;
    } else {
        local = 0u;
    }
    uint _e104 = value;
    _group_0_binding_0_cs[uint((base_1 + 2u))] = _e104;
    local_1 = false;
    if (false) {
        uint _e111 = value;
        value = (_e111 + uint(1));
        uint _e117 = _naga_fns(_e111, 0u, 1);
        local_1 = (_e117 != 0u);
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e122 = value;
        value = (_e122 + uint(1));
        uint _e128 = _naga_fns(_e122, 0u, 1);
        local_2 = (_e128 != 0u);
    }
    uint _e131 = value;
    value = (_e131 + uint(1));
    uint _e137 = _naga_fns(_e131, 0u, 1);
    uint _e138 = value;
    _group_0_binding_0_cs[uint((base_1 + 3u))] = _e138;
    index = 1u;
    uint _e145 = index;
    index = (_e145 + uint(1));
    uint _e150 = _group_0_binding_1_cs[_e145];
    uint _e151 = index;
    index = (_e151 + uint(1));
    uint _e156 = _group_0_binding_1_cs[_e151];
    uint _e157 = index;
    index = (_e157 + uint(1));
    uint _e162 = _group_0_binding_1_cs[_e157];
    uint _e164 = _naga_fns(_e150, _e156, int(_e162));
    _group_0_binding_0_cs[uint((base_1 + 4u))] = _e164;
    uint _e169 = index;
    _group_0_binding_0_cs[uint((base_1 + 5u))] = _e169;
    uint _e177 = _naga_fns(2863311530u, 2u, 0);
    _group_0_binding_0_cs[uint((base_1 + 6u))] = _e177;
    uint _e185 = _naga_fns(2863311530u, 2u, 1);
    _group_0_binding_0_cs[uint((base_1 + 7u))] = _e185;
    uint _e194 = _naga_fns(2863311530u, 2u, -(1));
    _group_0_binding_0_cs[uint((base_1 + 8u))] = _e194;
    uint _e205 = _naga_fns(4294967295u, 31u, (-(2147483647) - 1));
    _group_0_binding_0_cs[uint((base_1 + 9u))] = _e205;
    uint _e215 = shared_values[((lane + 1u) & 3u)];
    _group_0_binding_0_cs[uint((base_1 + 10u))] = _e215;
}

