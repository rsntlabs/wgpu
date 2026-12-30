#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 1, local_size_y = 1, local_size_z = 1) in;

struct float3_ {
    float x;
    float y;
    float z;
};
layout(std430) readonly buffer type_2_block_0Compute { float3_ _group_0_binding_0_cs[]; };

layout(std430) buffer type_2_block_1Compute { float3_ _group_0_binding_1_cs[]; };


float3_ shift(float3_ value) {
    float3_ value_1 = float3_(0.0, 0.0, 0.0);
    value_1 = value;
    float _e4 = value_1.x;
    value_1.x = (_e4 + 1.0);
    float _e9 = value_1.y;
    float _e10 = value_1.z;
    value_1.z = (_e9 + _e10);
    float3_ _e12 = value_1;
    return _e12;
}

float pair(float3_ value_2, int digit) {
    float3_ value_3 = float3_(0.0, 0.0, 0.0);
    value_3 = value_2;
    float _e4 = value_3.x;
    return ((_e4 * 10.0) + float(digit));
}

void main() {
    int i = 0;
    float3_ copied = float3_(0.0, 0.0, 0.0);
    int index = 0;
    bool choose_first = false;
    uint local = 0u;
    uint local_1 = 0u;
    uint local_2 = 0u;
    uint local_3 = 0u;
    float local_4 = 0.0;
    uint local_5 = 0u;
    uint local_6 = 0u;
    float local_7 = 0.0;
    float3_ local_8 = float3_(0.0, 0.0, 0.0);
    bool pick_local = false;
    uint local_9 = 0u;
    float3_ snapshot = float3_(0.0, 0.0, 0.0);
    {
        i = 0;
        bool loop_init = true;
        while(true) {
            if (!loop_init) {
                int _e17 = i;
                i = (_e17 + 1);
            }
            loop_init = false;
            int _e2 = i;
            if ((_e2 < 3)) {
            } else {
                break;
            }
            int _e5 = i;
            float3_ _e9 = _group_0_binding_0_cs[uint(_e5)];
            copied = _e9;
            float3_ _e11 = copied;
            float3_ _e12 = shift(_e11);
            int _e13 = i;
            _group_0_binding_1_cs[uint(_e13)] = _e12;
        }
    }
    float3_ _e24 = _group_0_binding_0_cs[uint(0)];
    _group_0_binding_1_cs[uint(3)] = _e24;
    float3_ _e32 = _group_0_binding_0_cs[uint(1)];
    float3_ _e33 = shift(_e32);
    _group_0_binding_1_cs[uint(3)].y = _e33.x;
    index = 0;
    index = 1;
    float _e46 = _group_0_binding_0_cs[uint(2)].x;
    int _e47 = index;
    index = (_e47 + 1);
    _group_0_binding_1_cs[uint(_e47)].x = _e46;
    int _e53 = index;
    float _e58 = _group_0_binding_0_cs[uint(0)].x;
    float _e63 = _group_0_binding_0_cs[uint(1)].x;
    _group_0_binding_1_cs[uint(4)] = float3_(float(_e53), _e58, _e63);
    choose_first = true;
    bool _e71 = choose_first;
    if (_e71) {
        local = uint(0);
        uint _e75 = local;
        float _e78 = _group_0_binding_1_cs[_e75].y;
        _group_0_binding_1_cs[_e75].y = (_e78 + 2.0);
    } else {
        local_1 = uint(2);
        uint _e86 = local_1;
        float _e89 = _group_0_binding_1_cs[_e86].y;
        _group_0_binding_1_cs[_e86].y = (_e89 + 2.0);
    }
    bool _e94 = choose_first;
    if (_e94) {
        local_2 = uint(0);
        uint _e98 = local_2;
        float _e101 = _group_0_binding_1_cs[_e98].z;
        _group_0_binding_1_cs[_e98].z = (_e101 + float(1));
        local_4 = _e101;
    } else {
        local_3 = uint(2);
        uint _e111 = local_3;
        float _e114 = _group_0_binding_1_cs[_e111].z;
        _group_0_binding_1_cs[_e111].z = (_e114 + float(1));
        local_4 = _e114;
    }
    float _e122 = local_4;
    _group_0_binding_1_cs[uint(4)].x = _e122;
    int _e127 = index;
    _group_0_binding_1_cs[uint(4)].z = float(_e127);
    float3_ _e136 = _group_0_binding_0_cs[uint(1)];
    bool _e137 = choose_first;
    if (_e137) {
        local_5 = uint(0);
        uint _e141 = local_5;
        _group_0_binding_1_cs[_e141] = _e136;
        uint _e143 = local_5;
        float _e146 = _group_0_binding_1_cs[_e143].x;
        _group_0_binding_1_cs[_e143].x = (_e146 + float(1));
        local_7 = _e146;
    } else {
        local_6 = uint(2);
        uint _e156 = local_6;
        _group_0_binding_1_cs[_e156] = _e136;
        uint _e158 = local_6;
        float _e161 = _group_0_binding_1_cs[_e158].x;
        _group_0_binding_1_cs[_e158].x = (_e161 + float(1));
        local_7 = _e161;
    }
    float3_ _e171 = _group_0_binding_1_cs[uint(0)];
    _group_0_binding_1_cs[uint(5)] = _e171;
    local_8 = float3_(float(20), float(30), float(40));
    pick_local = false;
    pick_local = true;
    bool _e186 = pick_local;
    if (_e186) {
        local_8.z = 7.0;
    } else {
        local_9 = uint(1);
        uint _e192 = local_9;
        _group_0_binding_1_cs[_e192].z = 7.0;
    }
    float3_ _e196 = local_8;
    _group_0_binding_1_cs[uint(6)] = _e196;
    float _e204 = _group_0_binding_1_cs[uint(1)].z;
    _group_0_binding_1_cs[uint(6)].x = _e204;
    float _e213 = _group_0_binding_1_cs[uint(0)].x;
    float _e218 = _group_0_binding_1_cs[uint(1)].x;
    float _e223 = _group_0_binding_1_cs[uint(2)].x;
    _group_0_binding_1_cs[uint(7)] = float3_(_e213, _e218, _e223);
    float3_ _e231 = _group_0_binding_0_cs[uint(0)];
    snapshot = _e231;
    float3_ _e233 = snapshot;
    snapshot.x = 9.0;
    float _e237 = pair(_e233, 4);
    float _e239 = snapshot.x;
    float _e244 = _group_0_binding_0_cs[uint(2)].z;
    _group_0_binding_1_cs[uint(8)] = float3_(_e237, _e239, _e244);
}

