// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

struct float3_ {
    float x;
    float y;
    float z;
};
typedef float3_ type_2[1];

float3_ shift(
    float3_ value
) {
    float3_ value_1 = {};
    value_1 = value;
    float _e4 = value_1.x;
    value_1.x = _e4 + 1.0;
    float _e9 = value_1.y;
    float _e10 = value_1.z;
    value_1.z = _e9 + _e10;
    float3_ _e12 = value_1;
    return _e12;
}

float pair(
    float3_ value_2,
    int digit
) {
    float3_ value_3 = {};
    value_3 = value_2;
    float _e4 = value_3.x;
    return (_e4 * 10.0) + static_cast<float>(digit);
}

kernel void vector_resources(
  device type_2 const& input [[user(fake0)]]
, device type_2& output [[user(fake0)]]
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    int i = {};
    float3_ copied = {};
    int index = {};
    bool choose_first = {};
    uint local = {};
    uint local_1 = {};
    uint local_2 = {};
    uint local_3 = {};
    float local_4 = {};
    uint local_5 = {};
    uint local_6 = {};
    float local_7 = {};
    float3_ local_8 = {};
    bool pick_local = {};
    uint local_9 = {};
    float3_ snapshot = {};
    {
        i = 0;
        uint2 loop_bound = uint2(4294967295u);
        bool loop_init = true;
        while(true) {
            if (metal::all(loop_bound == uint2(0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                int _e17 = i;
                i = as_type<int>(as_type<uint>(_e17) + as_type<uint>(1));
            }
            loop_init = false;
            int _e2 = i;
            if (_e2 < 3) {
            } else {
                break;
            }
            int _e5 = i;
            float3_ _e9 = input[static_cast<uint>(_e5)];
            copied = _e9;
            float3_ _e11 = copied;
            float3_ _e12 = shift(_e11);
            int _e13 = i;
            output[static_cast<uint>(_e13)] = _e12;
        }
    }
    float3_ _e24 = input[static_cast<uint>(0)];
    output[static_cast<uint>(3)] = _e24;
    float3_ _e32 = input[static_cast<uint>(1)];
    float3_ _e33 = shift(_e32);
    output[static_cast<uint>(3)].y = _e33.x;
    index = 0;
    index = 1;
    float _e46 = input[static_cast<uint>(2)].x;
    int _e47 = index;
    index = as_type<int>(as_type<uint>(_e47) + as_type<uint>(1));
    output[static_cast<uint>(_e47)].x = _e46;
    int _e53 = index;
    float _e58 = input[static_cast<uint>(0)].x;
    float _e63 = input[static_cast<uint>(1)].x;
    output[static_cast<uint>(4)] = float3_ {static_cast<float>(_e53), _e58, _e63};
    choose_first = true;
    bool _e71 = choose_first;
    if (_e71) {
        local = static_cast<uint>(0);
        uint _e75 = local;
        float _e78 = output[_e75].y;
        output[_e75].y = _e78 + 2.0;
    } else {
        local_1 = static_cast<uint>(2);
        uint _e86 = local_1;
        float _e89 = output[_e86].y;
        output[_e86].y = _e89 + 2.0;
    }
    bool _e94 = choose_first;
    if (_e94) {
        local_2 = static_cast<uint>(0);
        uint _e98 = local_2;
        float _e101 = output[_e98].z;
        output[_e98].z = _e101 + static_cast<float>(1);
        local_4 = _e101;
    } else {
        local_3 = static_cast<uint>(2);
        uint _e111 = local_3;
        float _e114 = output[_e111].z;
        output[_e111].z = _e114 + static_cast<float>(1);
        local_4 = _e114;
    }
    float _e122 = local_4;
    output[static_cast<uint>(4)].x = _e122;
    int _e127 = index;
    output[static_cast<uint>(4)].z = static_cast<float>(_e127);
    float3_ _e136 = input[static_cast<uint>(1)];
    bool _e137 = choose_first;
    if (_e137) {
        local_5 = static_cast<uint>(0);
        uint _e141 = local_5;
        output[_e141] = _e136;
        uint _e143 = local_5;
        float _e146 = output[_e143].x;
        output[_e143].x = _e146 + static_cast<float>(1);
        local_7 = _e146;
    } else {
        local_6 = static_cast<uint>(2);
        uint _e156 = local_6;
        output[_e156] = _e136;
        uint _e158 = local_6;
        float _e161 = output[_e158].x;
        output[_e158].x = _e161 + static_cast<float>(1);
        local_7 = _e161;
    }
    float3_ _e171 = output[static_cast<uint>(0)];
    output[static_cast<uint>(5)] = _e171;
    local_8 = float3_ {static_cast<float>(20), static_cast<float>(30), static_cast<float>(40)};
    pick_local = false;
    pick_local = true;
    bool _e186 = pick_local;
    if (_e186) {
        local_8.z = 7.0;
    } else {
        local_9 = static_cast<uint>(1);
        uint _e192 = local_9;
        output[_e192].z = 7.0;
    }
    float3_ _e196 = local_8;
    output[static_cast<uint>(6)] = _e196;
    float _e204 = output[static_cast<uint>(1)].z;
    output[static_cast<uint>(6)].x = _e204;
    float _e213 = output[static_cast<uint>(0)].x;
    float _e218 = output[static_cast<uint>(1)].x;
    float _e223 = output[static_cast<uint>(2)].x;
    output[static_cast<uint>(7)] = float3_ {_e213, _e218, _e223};
    float3_ _e231 = input[static_cast<uint>(0)];
    snapshot = _e231;
    float3_ _e233 = snapshot;
    snapshot.x = 9.0;
    float _e237 = pair(_e233, 4);
    float _e239 = snapshot.x;
    float _e244 = input[static_cast<uint>(2)].z;
    output[static_cast<uint>(8)] = float3_ {_e237, _e239, _e244};
}
