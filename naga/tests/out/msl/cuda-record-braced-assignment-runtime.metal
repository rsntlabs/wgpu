// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

struct AssignPair_cuda_record_0_ {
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
struct AssignBundle_cuda_record_1_ {
    AssignPair_cuda_record_0_ pair;
    type_2 values;
    dim3_ shape;
};
typedef AssignPair_cuda_record_0_ type_3[1];
typedef AssignBundle_cuda_record_1_ type_4[1];
struct type_5 {
    uint value;
    char _pad1[12];
};
struct type_7 {
    AssignPair_cuda_record_0_ inner[3];
};

struct record_braced_assignmentInput {
};
kernel void record_braced_assignment(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_3 const& input [[buffer(0)]]
, device type_4& output [[buffer(1)]]
, constant type_5& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    AssignBundle_cuda_record_1_ value = {};
    AssignBundle_cuda_record_1_ local = {};
    AssignBundle_cuda_record_1_ local_1 = {};
    uint local_2 = {};
    uint local_3 = {};
    AssignPair_cuda_record_0_ target = {};
    AssignPair_cuda_record_0_ snapshot = {};
    AssignPair_cuda_record_0_ local_4 = {};
    AssignBundle_cuda_record_1_ local_5 = {};
    uint local_6 = {};
    type_7 pairs = {};
    uint cursor = {};
    uint counter = {};
    AssignPair_cuda_record_0_ local_7 = {};
    int local_8 = {};
    int local_9 = {};
    AssignBundle_cuda_record_1_ local_10 = {};
    uint local_11 = {};
    AssignPair_cuda_record_0_ a = {};
    AssignPair_cuda_record_0_ b = {};
    AssignPair_cuda_record_0_ local_12 = {};
    AssignPair_cuda_record_0_ local_13 = {};
    AssignBundle_cuda_record_1_ local_14 = {};
    uint local_15 = {};
    AssignBundle_cuda_record_1_ copied = {};
    AssignBundle_cuda_record_1_ local_16 = {};
    uint local_17 = {};
    AssignPair_cuda_record_0_ local_18 = {};
    AssignPair_cuda_record_0_ local_19 = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    uint base = 1u + (lane * 8u);
    value.pair.x = 9;
    value.pair.y = 8;
    value.values.inner[0] = 7u;
    value.values.inner[1] = 6u;
    value.shape = dim3_ {5u, 4u, 3u};
    local = AssignBundle_cuda_record_1_ {AssignPair_cuda_record_0_ {}, type_2 {}, dim3_ {1u, 1u, 1u}};
    AssignBundle_cuda_record_1_ _e39 = local;
    value = _e39;
    AssignBundle_cuda_record_1_ _e40 = value;
    output[base] = _e40;
    local_1.pair.x = 7;
    local_1.pair.y = 11;
    local_1.values.inner[0] = 13u;
    local_2 = 1u;
    uint2 loop_bound = uint2(4294967295u);
    bool loop_init = true;
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        if (!loop_init) {
            uint _e59 = local_2;
            local_2 = _e59 + 1u;
        }
        loop_init = false;
        uint _e54 = local_2;
        if (_e54 >= 2u) {
            break;
        }
        local_1.values.inner[_e54] = uint {};
    }
    local_1.shape = dim3_ {1u, 1u, 1u};
    AssignBundle_cuda_record_1_ _e67 = local_1;
    value = _e67;
    AssignBundle_cuda_record_1_ _e68 = value;
    local_3 = static_cast<uint>(base + 1u);
    uint _e73 = local_3;
    output[_e73] = _e68;
    AssignPair_cuda_record_0_ _e77 = input[lane];
    local_19 = _e77;
    AssignPair_cuda_record_0_ _e79 = local_19;
    local_18 = _e79;
    AssignPair_cuda_record_0_ _e81 = local_18;
    target = _e81;
    int _e84 = target.y;
    local_4.x = _e84;
    int _e89 = target.x;
    local_4.y = _e89;
    AssignPair_cuda_record_0_ _e90 = local_4;
    target = _e90;
    AssignPair_cuda_record_0_ _e91 = target;
    snapshot = _e91;
    target.x = 99;
    AssignPair_cuda_record_0_ _e95 = snapshot;
    local_5.pair = _e95;
    int _e100 = target.x;
    local_5.values.inner[0] = static_cast<uint>(_e100);
    int _e105 = target.y;
    local_5.values.inner[1] = static_cast<uint>(_e105);
    local_5.shape = dim3_ {17u, 19u, 23u};
    AssignBundle_cuda_record_1_ _e112 = local_5;
    value = _e112;
    AssignBundle_cuda_record_1_ _e113 = value;
    local_6 = static_cast<uint>(base + 3u);
    uint _e118 = local_6;
    output[_e118] = _e113;
    pairs.inner[0].x = 31;
    pairs.inner[0].y = 37;
    pairs.inner[1].x = 41;
    pairs.inner[1].y = 43;
    pairs.inner[2].x = 47;
    pairs.inner[2].y = 53;
    cursor = 0u;
    counter = 0u;
    cursor = 1u;
    uint _e141 = counter;
    counter = _e141 + static_cast<uint>(1);
    uint _e145 = counter;
    local_8 = static_cast<int>(_e145);
    int _e148 = local_8;
    local_7.x = _e148;
    uint _e152 = counter;
    counter = _e152 + static_cast<uint>(1);
    uint _e156 = counter;
    local_9 = static_cast<int>(_e156);
    int _e159 = local_9;
    local_7.y = _e159;
    AssignPair_cuda_record_0_ _e160 = local_7;
    uint _e161 = cursor;
    cursor = _e161 + static_cast<uint>(1);
    pairs.inner[_e161] = _e160;
    AssignPair_cuda_record_0_ _e168 = pairs.inner[0];
    local_10.pair = _e168;
    int _e175 = pairs.inner[1].x;
    local_10.values.inner[0] = static_cast<uint>(_e175);
    int _e182 = pairs.inner[1].y;
    local_10.values.inner[1] = static_cast<uint>(_e182);
    uint _e185 = cursor;
    uint _e186 = counter;
    int _e190 = pairs.inner[2].x;
    local_10.shape = dim3_ {_e185, _e186, static_cast<uint>(_e190)};
    AssignBundle_cuda_record_1_ _e193 = local_10;
    value = _e193;
    AssignBundle_cuda_record_1_ _e194 = value;
    local_11 = static_cast<uint>(base + 4u);
    uint _e199 = local_11;
    output[_e199] = _e194;
    a.x = 3;
    a.y = 7;
    b.x = 11;
    b.y = 13;
    local_12.x = 17;
    local_12.y = 19;
    AssignPair_cuda_record_0_ _e216 = local_12;
    b = _e216;
    AssignPair_cuda_record_0_ _e217 = b;
    a = _e217;
    a.x = 23;
    local_13.x = 29;
    local_13.y = 31;
    AssignPair_cuda_record_0_ _e225 = local_13;
    if ((lane & 1u) != 0u) {
        a = _e225;
    } else {
        b = _e225;
    }
    AssignPair_cuda_record_0_ _e230 = a;
    local_14.pair = _e230;
    int _e235 = b.x;
    local_14.values.inner[0] = static_cast<uint>(_e235);
    int _e240 = b.y;
    local_14.values.inner[1] = static_cast<uint>(_e240);
    local_14.shape = dim3_ {1u, 1u, 1u};
    AssignBundle_cuda_record_1_ _e247 = local_14;
    value = _e247;
    AssignBundle_cuda_record_1_ _e248 = value;
    local_15 = static_cast<uint>(base + 5u);
    uint _e253 = local_15;
    output[_e253] = _e248;
    copied = AssignBundle_cuda_record_1_ {AssignPair_cuda_record_0_ {}, type_2 {}, dim3_ {1u, 1u, 1u}};
    AssignBundle_cuda_record_1_ _e263 = value;
    local_16 = _e263;
    AssignBundle_cuda_record_1_ _e265 = local_16;
    copied = _e265;
    value.pair.x = 101;
    AssignBundle_cuda_record_1_ _e269 = copied;
    local_17 = static_cast<uint>(base + 6u);
    uint _e274 = local_17;
    output[_e274] = _e269;
}
