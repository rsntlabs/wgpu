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
    AssignPair_cuda_record_0_ target = {};
    AssignPair_cuda_record_0_ snapshot = {};
    AssignPair_cuda_record_0_ local_3 = {};
    AssignBundle_cuda_record_1_ local_4 = {};
    type_7 pairs = {};
    uint cursor = {};
    uint counter = {};
    AssignPair_cuda_record_0_ local_5 = {};
    AssignBundle_cuda_record_1_ local_6 = {};
    AssignPair_cuda_record_0_ a = {};
    AssignPair_cuda_record_0_ b = {};
    AssignPair_cuda_record_0_ local_7 = {};
    AssignPair_cuda_record_0_ local_8 = {};
    AssignBundle_cuda_record_1_ local_9 = {};
    AssignBundle_cuda_record_1_ copied = {};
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
    output[static_cast<uint>(base + 1u)] = _e68;
    AssignPair_cuda_record_0_ _e75 = input[lane];
    target = _e75;
    int _e78 = target.y;
    local_3.x = _e78;
    int _e83 = target.x;
    local_3.y = _e83;
    AssignPair_cuda_record_0_ _e84 = local_3;
    target = _e84;
    AssignPair_cuda_record_0_ _e85 = target;
    snapshot = _e85;
    target.x = 99;
    AssignPair_cuda_record_0_ _e89 = snapshot;
    local_4.pair = _e89;
    int _e94 = target.x;
    local_4.values.inner[0] = static_cast<uint>(_e94);
    int _e99 = target.y;
    local_4.values.inner[1] = static_cast<uint>(_e99);
    local_4.shape = dim3_ {17u, 19u, 23u};
    AssignBundle_cuda_record_1_ _e106 = local_4;
    value = _e106;
    AssignBundle_cuda_record_1_ _e107 = value;
    output[static_cast<uint>(base + 3u)] = _e107;
    pairs.inner[0].x = 31;
    pairs.inner[0].y = 37;
    pairs.inner[1].x = 41;
    pairs.inner[1].y = 43;
    pairs.inner[2].x = 47;
    pairs.inner[2].y = 53;
    cursor = 0u;
    counter = 0u;
    cursor = 1u;
    uint _e133 = counter;
    counter = _e133 + static_cast<uint>(1);
    uint _e137 = counter;
    local_5.x = static_cast<int>(_e137);
    uint _e142 = counter;
    counter = _e142 + static_cast<uint>(1);
    uint _e146 = counter;
    local_5.y = static_cast<int>(_e146);
    AssignPair_cuda_record_0_ _e148 = local_5;
    uint _e149 = cursor;
    cursor = _e149 + static_cast<uint>(1);
    pairs.inner[_e149] = _e148;
    AssignPair_cuda_record_0_ _e156 = pairs.inner[0];
    local_6.pair = _e156;
    int _e163 = pairs.inner[1].x;
    local_6.values.inner[0] = static_cast<uint>(_e163);
    int _e170 = pairs.inner[1].y;
    local_6.values.inner[1] = static_cast<uint>(_e170);
    uint _e173 = cursor;
    uint _e174 = counter;
    int _e178 = pairs.inner[2].x;
    local_6.shape = dim3_ {_e173, _e174, static_cast<uint>(_e178)};
    AssignBundle_cuda_record_1_ _e181 = local_6;
    value = _e181;
    AssignBundle_cuda_record_1_ _e182 = value;
    output[static_cast<uint>(base + 4u)] = _e182;
    a.x = 3;
    a.y = 7;
    b.x = 11;
    b.y = 13;
    local_7.x = 17;
    local_7.y = 19;
    AssignPair_cuda_record_0_ _e202 = local_7;
    b = _e202;
    AssignPair_cuda_record_0_ _e203 = b;
    a = _e203;
    a.x = 23;
    local_8.x = 29;
    local_8.y = 31;
    AssignPair_cuda_record_0_ _e211 = local_8;
    if ((lane & 1u) != 0u) {
        a = _e211;
    } else {
        b = _e211;
    }
    AssignPair_cuda_record_0_ _e216 = a;
    local_9.pair = _e216;
    int _e221 = b.x;
    local_9.values.inner[0] = static_cast<uint>(_e221);
    int _e226 = b.y;
    local_9.values.inner[1] = static_cast<uint>(_e226);
    local_9.shape = dim3_ {1u, 1u, 1u};
    AssignBundle_cuda_record_1_ _e233 = local_9;
    value = _e233;
    AssignBundle_cuda_record_1_ _e234 = value;
    output[static_cast<uint>(base + 5u)] = _e234;
    copied = AssignBundle_cuda_record_1_ {AssignPair_cuda_record_0_ {}, type_2 {}, dim3_ {1u, 1u, 1u}};
    AssignBundle_cuda_record_1_ _e247 = value;
    copied = _e247;
    value.pair.x = 101;
    AssignBundle_cuda_record_1_ _e251 = copied;
    output[static_cast<uint>(base + 6u)] = _e251;
}
