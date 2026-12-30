// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
};

struct type_2 {
    int inner[2];
};
struct Packet_cuda_record_0_ {
    uint tag;
    type_2 samples;
    char _pad2[4];
    metal::int2 pair;
};
typedef uint type_4[1];
struct uint3_ {
    uint x;
    uint y;
    uint z;
};

kernel void direct_aggregate_copy(
  device type_4& output [[user(fake0)]]
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    uint counter = {};
    Packet_cuda_record_0_ original = {};
    Packet_cuda_record_0_ copied = {};
    Packet_cuda_record_0_ following = {};
    Packet_cuda_record_0_ frozen = {};
    Packet_cuda_record_0_ called = {};
    Packet_cuda_record_0_ called_copy = {};
    metal::int2 point = {};
    metal::int2 point_copy = {};
    metal::int2 changed = {};
    metal::int2 frozen_point = {};
    metal::int2 from_call = {};
    uint3_ triple = {};
    uint3_ triple_copy = {};
    int seed = {};
    Packet_cuda_record_0_ result = {};
    int seed_1 = {};
    counter = 0u;
    original.tag = 3u;
    original.samples.inner[0] = 5;
    original.samples.inner[1] = 7;
    original.pair.x = 11;
    original.pair.y = 13;
    Packet_cuda_record_0_ _e15 = original;
    copied = _e15;
    original.samples.inner[0] = 17;
    Packet_cuda_record_0_ _e21 = original;
    following = _e21;
    Packet_cuda_record_0_ _e23 = copied;
    frozen = _e23;
    original.pair.x = 19;
    original.samples.inner[1] = 23;
    original.tag = 29u;
    int _e37 = copied.samples.inner[1];
    copied.samples.inner[1] = as_type<int>(as_type<uint>(_e37) + as_type<uint>(1));
    seed = int {};
    result = Packet_cuda_record_0_ {};
    seed = 31;
    uint _e46 = counter;
    counter = _e46 + static_cast<uint>(1);
    uint _e50 = counter;
    result.tag = _e50;
    int _e54 = seed;
    result.samples.inner[0] = _e54;
    int _e57 = seed;
    result.samples.inner[1] = as_type<int>(as_type<uint>(_e57) + as_type<uint>(1));
    int _e61 = seed;
    result.pair.x = as_type<int>(as_type<uint>(_e61) + as_type<uint>(2));
    int _e66 = seed;
    result.pair.y = as_type<int>(as_type<uint>(_e66) + as_type<uint>(3));
    Packet_cuda_record_0_ _e69 = result;
    called = _e69;
    Packet_cuda_record_0_ _e71 = called;
    called_copy = _e71;
    called.samples.inner[0] = 41;
    point.x = 43;
    point.y = 47;
    metal::int2 _e82 = point;
    point_copy = _e82;
    point.x = 53;
    metal::int2 _e86 = point;
    changed = _e86;
    metal::int2 _e88 = point_copy;
    frozen_point = _e88;
    point_copy.y = 59;
    seed_1 = int {};
    seed_1 = 61;
    uint _e96 = counter;
    counter = _e96 + static_cast<uint>(1);
    int _e100 = seed_1;
    int _e101 = seed_1;
    from_call = metal::int2(_e100, as_type<int>(as_type<uint>(_e101) + as_type<uint>(1)));
    triple.x = 67u;
    triple.y = 71u;
    triple.z = 73u;
    uint3_ _e113 = triple;
    triple_copy = _e113;
    triple.y = 79u;
    uint _e118 = copied.tag;
    output[static_cast<uint>(0)] = _e118;
    int _e126 = copied.samples.inner[0];
    output[static_cast<uint>(1)] = static_cast<uint>(_e126);
    int _e134 = copied.samples.inner[1];
    output[static_cast<uint>(2)] = static_cast<uint>(_e134);
    int _e142 = frozen.samples.inner[1];
    output[static_cast<uint>(3)] = static_cast<uint>(_e142);
    int _e149 = copied.pair.x;
    output[static_cast<uint>(4)] = static_cast<uint>(_e149);
    int _e156 = frozen.pair.y;
    output[static_cast<uint>(5)] = static_cast<uint>(_e156);
    int _e164 = following.samples.inner[0];
    output[static_cast<uint>(6)] = static_cast<uint>(_e164);
    int _e171 = following.pair.x;
    output[static_cast<uint>(7)] = static_cast<uint>(_e171);
    int _e179 = original.samples.inner[1];
    output[static_cast<uint>(8)] = static_cast<uint>(_e179);
    int _e186 = original.pair.x;
    output[static_cast<uint>(9)] = static_cast<uint>(_e186);
    uint _e192 = called.tag;
    output[static_cast<uint>(10)] = _e192;
    int _e199 = called_copy.samples.inner[0];
    output[static_cast<uint>(11)] = static_cast<uint>(_e199);
    int _e207 = called.samples.inner[0];
    output[static_cast<uint>(12)] = static_cast<uint>(_e207);
    int _e214 = called_copy.pair.y;
    output[static_cast<uint>(13)] = static_cast<uint>(_e214);
    int _e220 = point_copy.x;
    output[static_cast<uint>(14)] = static_cast<uint>(_e220);
    int _e226 = point_copy.y;
    output[static_cast<uint>(15)] = static_cast<uint>(_e226);
    int _e232 = changed.x;
    output[static_cast<uint>(16)] = static_cast<uint>(_e232);
    int _e238 = frozen_point.y;
    output[static_cast<uint>(17)] = static_cast<uint>(_e238);
    int _e244 = from_call.x;
    output[static_cast<uint>(18)] = static_cast<uint>(_e244);
    int _e250 = from_call.y;
    output[static_cast<uint>(19)] = static_cast<uint>(_e250);
    uint _e255 = counter;
    output[static_cast<uint>(20)] = _e255;
    uint _e260 = triple_copy.x;
    output[static_cast<uint>(21)] = _e260;
    uint _e265 = triple_copy.y;
    output[static_cast<uint>(22)] = _e265;
    uint _e270 = triple.y;
    output[static_cast<uint>(23)] = _e270;
}
