// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

struct ReturnPair_cuda_record_0_ {
    int x;
    int y;
};
struct type_2 {
    uint inner[2];
};
struct dim3_ {
    uint x;
    uint y;
    uint z;
};
struct ReturnBundle_cuda_record_1_ {
    ReturnPair_cuda_record_0_ pair;
    type_2 values;
    dim3_ shape;
};
typedef ReturnPair_cuda_record_0_ type_4[1];
typedef ReturnBundle_cuda_record_1_ type_5[1];
struct type_6 {
    uint value;
    char _pad1[12];
};

ReturnBundle_cuda_record_1_ record_return_empty(
) {
    ReturnBundle_cuda_record_1_ local_41 = {};
    local_41 = ReturnBundle_cuda_record_1_ {ReturnPair_cuda_record_0_ {}, type_2 {}, dim3_ {1u, 1u, 1u}};
    ReturnBundle_cuda_record_1_ _e8 = local_41;
    return _e8;
}

ReturnBundle_cuda_record_1_ record_return_partial(
) {
    ReturnBundle_cuda_record_1_ local_42 = {};
    uint local_43 = {};
    local_42.pair.x = 7;
    local_42.pair.y = 11;
    local_42.values.inner[0] = static_cast<uint>(13);
    local_43 = 1u;
    uint2 loop_bound = uint2(4294967295u);
    bool loop_init = true;
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        if (!loop_init) {
            uint _e17 = local_43;
            local_43 = _e17 + 1u;
        }
        loop_init = false;
        uint _e13 = local_43;
        if (_e13 >= 2u) {
            break;
        }
        local_42.values.inner[_e13] = uint {};
    }
    local_42.shape = dim3_ {1u, 1u, 1u};
    ReturnBundle_cuda_record_1_ _e25 = local_42;
    return _e25;
}

ReturnPair_cuda_record_0_ record_return_choose(
    bool flag,
    ReturnPair_cuda_record_0_ a,
    ReturnPair_cuda_record_0_ b
) {
    ReturnPair_cuda_record_0_ a_1 = {};
    ReturnPair_cuda_record_0_ b_1 = {};
    ReturnPair_cuda_record_0_ local_44 = {};
    a_1 = a;
    b_1 = b;
    if (flag) {
        ReturnPair_cuda_record_0_ _e5 = a_1;
        local_44 = _e5;
    } else {
        ReturnPair_cuda_record_0_ _e7 = b_1;
        local_44 = _e7;
    }
    ReturnPair_cuda_record_0_ _e10 = local_44;
    return _e10;
}

ReturnBundle_cuda_record_1_ record_return_copy_ReturnBundle(
    ReturnBundle_cuda_record_1_ value
) {
    ReturnBundle_cuda_record_1_ value_1 = {};
    ReturnBundle_cuda_record_1_ local_45 = {};
    value_1 = value;
    ReturnBundle_cuda_record_1_ _e3 = value_1;
    local_45 = _e3;
    ReturnBundle_cuda_record_1_ _e4 = local_45;
    return _e4;
}

struct record_braced_returnInput {
};
kernel void record_braced_return(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_4 const& input [[buffer(0)]]
, device type_5& output [[buffer(1)]]
, constant type_6& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    uint counter = {};
    ReturnBundle_cuda_record_1_ local = {};
    ReturnPair_cuda_record_0_ selected = {};
    ReturnPair_cuda_record_0_ local_1 = {};
    ReturnBundle_cuda_record_1_ original = {};
    ReturnBundle_cuda_record_1_ metadata = {};
    bool early = {};
    ReturnBundle_cuda_record_1_ local_2 = {};
    uint local_3 = {};
    uint local_4 = {};
    uint local_5 = {};
    uint local_6 = {};
    uint local_7 = {};
    uint local_8 = {};
    ReturnBundle_cuda_record_1_ local_9 = {};
    uint local_10 = {};
    uint local_11 = {};
    uint local_12 = {};
    uint local_13 = {};
    uint local_14 = {};
    uint local_15 = {};
    uint local_16 = {};
    uint local_17 = {};
    uint local_18 = {};
    uint local_19 = {};
    uint local_20 = {};
    uint local_21 = {};
    uint local_22 = {};
    uint local_23 = {};
    uint local_24 = {};
    uint local_25 = {};
    uint local_26 = {};
    uint local_27 = {};
    uint local_28 = {};
    uint local_29 = {};
    uint local_30 = {};
    uint local_31 = {};
    uint local_32 = {};
    uint local_33 = {};
    uint local_34 = {};
    uint local_35 = {};
    uint local_36 = {};
    uint local_37 = {};
    uint local_38 = {};
    uint local_39 = {};
    bool local_40 = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    uint base = 1u + (lane * 6u);
    ReturnBundle_cuda_record_1_ _e15 = record_return_empty();
    output[base] = _e15;
    ReturnBundle_cuda_record_1_ _e18 = record_return_partial();
    output[static_cast<uint>(base + 1u)] = _e18;
    counter = 0u;
    early = bool {};
    local_2 = ReturnBundle_cuda_record_1_ {};
    local_3 = uint {};
    local_4 = uint {};
    local_5 = uint {};
    local_6 = uint {};
    local_7 = uint {};
    local_8 = uint {};
    local_9 = ReturnBundle_cuda_record_1_ {};
    local_10 = uint {};
    local_11 = uint {};
    local_12 = uint {};
    local_13 = uint {};
    local_14 = uint {};
    local_15 = uint {};
    local_16 = uint {};
    local_17 = uint {};
    local_18 = uint {};
    local_19 = uint {};
    local_20 = uint {};
    local_21 = uint {};
    local_22 = uint {};
    local_23 = uint {};
    local_24 = uint {};
    local_25 = uint {};
    local_26 = uint {};
    local_27 = uint {};
    local_28 = uint {};
    local_29 = uint {};
    local_30 = uint {};
    local_31 = uint {};
    local_32 = uint {};
    local_33 = uint {};
    local_34 = uint {};
    local_35 = uint {};
    local_36 = uint {};
    local_37 = uint {};
    local_38 = uint {};
    local_39 = uint {};
    local_40 = false;
    uint2 loop_bound_1 = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound_1 == uint2(0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        early = (lane & 1u) != 0u;
        bool _e110 = early;
        if (_e110) {
            uint _e113 = counter;
            local_16 = _e113;
            uint _e115 = local_16;
            counter = _e115 + static_cast<uint>(1);
            uint _e119 = counter;
            local_17 = _e119;
            uint _e121 = local_17;
            local_3 = _e121;
            uint _e123 = local_3;
            local_2.pair.x = static_cast<int>(_e123);
            uint _e127 = counter;
            local_18 = _e127;
            uint _e129 = local_18;
            counter = _e129 + static_cast<uint>(1);
            uint _e133 = counter;
            local_19 = _e133;
            uint _e135 = local_19;
            local_4 = _e135;
            uint _e137 = local_4;
            local_2.pair.y = static_cast<int>(_e137);
            uint _e140 = counter;
            local_20 = _e140;
            uint _e142 = local_20;
            counter = _e142 + static_cast<uint>(1);
            uint _e146 = counter;
            local_21 = _e146;
            uint _e148 = local_21;
            local_5 = _e148;
            uint _e150 = local_5;
            local_2.values.inner[0] = _e150;
            uint _e153 = counter;
            local_22 = _e153;
            uint _e155 = local_22;
            counter = _e155 + static_cast<uint>(1);
            uint _e159 = counter;
            local_23 = _e159;
            uint _e161 = local_23;
            local_6 = _e161;
            uint _e163 = local_6;
            local_2.values.inner[1] = _e163;
            uint _e165 = counter;
            local_24 = _e165;
            uint _e167 = local_24;
            counter = _e167 + static_cast<uint>(1);
            uint _e171 = counter;
            local_25 = _e171;
            uint _e173 = local_25;
            local_7 = _e173;
            uint _e175 = local_7;
            uint _e176 = counter;
            local_26 = _e176;
            uint _e178 = local_26;
            counter = _e178 + static_cast<uint>(1);
            uint _e182 = counter;
            local_27 = _e182;
            uint _e184 = local_27;
            local_8 = _e184;
            uint _e186 = local_8;
            local_2.shape = dim3_ {_e175, _e186, 1u};
            ReturnBundle_cuda_record_1_ _e189 = local_2;
            local = _e189;
            local_40 = true;
            break;
        }
        uint _e192 = counter;
        counter = _e192 + 3u;
        uint _e197 = counter;
        local_28 = _e197;
        uint _e199 = local_28;
        counter = _e199 + static_cast<uint>(1);
        uint _e203 = counter;
        local_29 = _e203;
        uint _e205 = local_29;
        local_10 = _e205;
        uint _e207 = local_10;
        local_9.pair.x = static_cast<int>(_e207);
        uint _e211 = counter;
        local_30 = _e211;
        uint _e213 = local_30;
        counter = _e213 + static_cast<uint>(1);
        uint _e217 = counter;
        local_31 = _e217;
        uint _e219 = local_31;
        local_11 = _e219;
        uint _e221 = local_11;
        local_9.pair.y = static_cast<int>(_e221);
        uint _e224 = counter;
        local_32 = _e224;
        uint _e226 = local_32;
        counter = _e226 + static_cast<uint>(1);
        uint _e230 = counter;
        local_33 = _e230;
        uint _e232 = local_33;
        local_12 = _e232;
        uint _e234 = local_12;
        local_9.values.inner[0] = _e234;
        uint _e237 = counter;
        local_34 = _e237;
        uint _e239 = local_34;
        counter = _e239 + static_cast<uint>(1);
        uint _e243 = counter;
        local_35 = _e243;
        uint _e245 = local_35;
        local_13 = _e245;
        uint _e247 = local_13;
        local_9.values.inner[1] = _e247;
        uint _e249 = counter;
        local_36 = _e249;
        uint _e251 = local_36;
        counter = _e251 + static_cast<uint>(1);
        uint _e255 = counter;
        local_37 = _e255;
        uint _e257 = local_37;
        local_14 = _e257;
        uint _e259 = local_14;
        uint _e260 = counter;
        local_38 = _e260;
        uint _e262 = local_38;
        counter = _e262 + static_cast<uint>(1);
        uint _e266 = counter;
        local_39 = _e266;
        uint _e268 = local_39;
        local_15 = _e268;
        uint _e270 = local_15;
        local_9.shape = dim3_ {_e259, _e270, 1u};
        ReturnBundle_cuda_record_1_ _e273 = local_9;
        local = _e273;
        local_40 = true;
        break;
        break;
    }
    ReturnBundle_cuda_record_1_ _e277 = local;
    output[static_cast<uint>(base + 2u)] = _e277;
    ReturnPair_cuda_record_0_ _e288 = input[lane];
    local_1.x = 71;
    local_1.y = 73;
    ReturnPair_cuda_record_0_ _e294 = local_1;
    ReturnPair_cuda_record_0_ _e295 = record_return_choose((lane & 1u) != 0u, _e288, _e294);
    selected = _e295;
    ReturnPair_cuda_record_0_ _e297 = selected;
    original.pair = _e297;
    original.values.inner[0] = 17u;
    original.values.inner[1] = 19u;
    original.shape = dim3_ {23u, 29u, 31u};
    ReturnBundle_cuda_record_1_ _e310 = original;
    ReturnBundle_cuda_record_1_ _e311 = record_return_copy_ReturnBundle(_e310);
    output[static_cast<uint>(base + 4u)] = _e311;
    uint _e318 = counter;
    metadata.pair.x = static_cast<int>(_e318);
    metadata.pair.y = 41;
    metadata.values.inner[0] = 43u;
    metadata.values.inner[1] = 47u;
    metadata.shape = dim3_ {53u, 59u, 61u};
    ReturnBundle_cuda_record_1_ _e333 = metadata;
    output[static_cast<uint>(base + 5u)] = _e333;
}
