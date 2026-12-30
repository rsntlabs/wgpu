#version 450 core
#extension GL_ARB_compute_shader : require
#extension GL_ARB_shader_storage_buffer_object : require
#extension GL_EXT_shader_explicit_arithmetic_types_int16 : require
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct Pair_cuda_record_0_ {
    int first;
    int second;
};
struct Snapshot_cuda_record_1_ {
    Pair_cuda_record_0_ pair;
    int marker;
};
struct Packet_cuda_record_2_ {
    int head;
    int values[2];
    Pair_cuda_record_0_ pair;
};
struct int1_ {
    int x;
};
struct SingleBox_cuda_record_3_ {
    int1_ value;
    int tail;
};
struct VectorBox_cuda_record_4_ {
    ivec2 value;
    uint tail;
};
struct ArrayBox_cuda_record_5_ {
    int values[2];
    int tail;
};
struct dim3_ {
    uint x;
    uint y;
    uint z;
};
struct DimBox_cuda_record_6_ {
    dim3_ shape;
    int tail;
};
struct type_6 {
    uint value;
};
struct float1_ {
    float x;
};
struct float3_ {
    float x;
    float y;
    float z;
};
struct int3_ {
    int x;
    int y;
    int z;
};
struct uint1_ {
    uint x;
};
struct uint3_ {
    uint x;
    uint y;
    uint z;
};
struct short1_ {
    int16_t x;
};
struct short3_ {
    int16_t x;
    int16_t y;
    int16_t z;
};
struct ushort1_ {
    uint16_t x;
};
struct ushort3_ {
    uint16_t x;
    uint16_t y;
    uint16_t z;
};
layout(std430) readonly buffer type_4_block_0Compute { int _group_0_binding_0_cs[]; };

layout(std430) buffer type_5_block_1Compute { uint _group_0_binding_1_cs[]; };

layout(std140) uniform type_6_block_2Compute { type_6 _group_0_binding_2_cs; };


void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    float1_ floating_one = float1_(0.0);
    vec2 floating_two = vec2(0.0);
    float3_ floating_three = float3_(0.0, 0.0, 0.0);
    vec4 floating_four = vec4(0.0);
    int1_ signed_one = int1_(0);
    ivec2 signed_two = ivec2(0);
    int3_ signed_three = int3_(0, 0, 0);
    ivec4 signed_four = ivec4(0);
    uint1_ unsigned_one = uint1_(0u);
    uvec2 unsigned_two = uvec2(0u);
    uint3_ unsigned_three = uint3_(0u, 0u, 0u);
    uvec4 unsigned_four = uvec4(0u);
    short1_ half_one = short1_(int16_t(0));
    i16vec2 half_two = i16vec2(0);
    short3_ half_three = short3_(int16_t(0), int16_t(0), int16_t(0));
    i16vec4 half_four = i16vec4(0);
    ushort1_ unsigned_half_one = ushort1_(uint16_t(0));
    u16vec2 unsigned_half_two = u16vec2(0u);
    ushort3_ unsigned_half_three = ushort3_(uint16_t(0), uint16_t(0), uint16_t(0));
    u16vec4 unsigned_half_four = u16vec4(0u);
    Pair_cuda_record_0_ self = Pair_cuda_record_0_(0, 0);
    ivec2 self_vector = ivec2(0);
    i16vec4 self_half = i16vec4(0);
    Pair_cuda_record_0_ source = Pair_cuda_record_0_(0, 0);
    Snapshot_cuda_record_1_ captured = Snapshot_cuda_record_1_(Pair_cuda_record_0_(0, 0), 0);
    Packet_cuda_record_2_ packet = Packet_cuda_record_2_(0, int[2](0, 0), Pair_cuda_record_0_(0, 0));
    dim3_ shape = dim3_(0u, 0u, 0u);
    dim3_ empty = dim3_(0u, 0u, 0u);
    int checksum = 0;
    int iteration = 0;
    int3_ reset = int3_(0, 0, 0);
    Pair_cuda_record_0_ tagged = Pair_cuda_record_0_(0, 0);
    Pair_cuda_record_0_ truncated = Pair_cuda_record_0_(0, 0);
    Pair_cuda_record_0_ modified = Pair_cuda_record_0_(0, 0);
    Snapshot_cuda_record_1_ flattened_pair = Snapshot_cuda_record_1_(Pair_cuda_record_0_(0, 0), 0);
    SingleBox_cuda_record_3_ flattened_single = SingleBox_cuda_record_3_(int1_(0), 0);
    VectorBox_cuda_record_4_ flattened_vector = VectorBox_cuda_record_4_(ivec2(0), 0u);
    ArrayBox_cuda_record_5_ flattened_array = ArrayBox_cuda_record_5_(int[2](0, 0), 0);
    ArrayBox_cuda_record_5_ flattened_comma = ArrayBox_cuda_record_5_(int[2](0, 0), 0);
    Snapshot_cuda_record_1_ named_nested = Snapshot_cuda_record_1_(Pair_cuda_record_0_(0, 0), 0);
    Snapshot_cuda_record_1_ c_style_nested = Snapshot_cuda_record_1_(Pair_cuda_record_0_(0, 0), 0);
    DimBox_cuda_record_6_ shaped = DimBox_cuda_record_6_(dim3_(0u, 0u, 0u), 0);
    uint count_1 = _group_0_binding_2_cs.value;
    uint index = ((blockIdx.x * 4u) + threadIdx.x);
    if ((index >= count_1)) {
        return;
    }
    int _e13 = _group_0_binding_0_cs[index];
    int value = (_e13 & 255);
    float real = (float(value) + 0.5);
    floating_one.x = real;
    floating_two.x = real;
    floating_two.y = 0.0;
    floating_three.x = real;
    floating_three.y = 0.0;
    floating_three.z = 0.0;
    floating_four.x = real;
    floating_four.y = 0.0;
    floating_four.z = 0.0;
    floating_four.w = 0.0;
    signed_one.x = (value - 128);
    signed_two.x = (value - 128);
    signed_two.y = 0;
    signed_three.x = (value - 128);
    signed_three.y = 0;
    signed_three.z = 0;
    signed_four.x = (value - 128);
    signed_four.y = 0;
    signed_four.z = 0;
    signed_four.w = 0;
    unsigned_one.x = (uint(value) + 65535u);
    unsigned_two.x = (uint(value) + 65535u);
    unsigned_two.y = 0u;
    unsigned_three.x = (uint(value) + 65535u);
    unsigned_three.y = 0u;
    unsigned_three.z = 0u;
    unsigned_four.x = (uint(value) + 65535u);
    unsigned_four.y = 0u;
    unsigned_four.z = 0u;
    unsigned_four.w = 0u;
    half_one.x = int16_t((value + 32768));
    half_two.x = int16_t((value + 32768));
    half_two.y = int16_t(0);
    half_three.x = int16_t((value + 32768));
    half_three.y = int16_t(0);
    half_three.z = int16_t(0);
    half_four.x = int16_t((value + 32768));
    half_four.y = int16_t(0);
    half_four.z = int16_t(0);
    half_four.w = int16_t(0);
    unsigned_half_one.x = uint16_t((value + 65536));
    unsigned_half_two.x = uint16_t((value + 65536));
    unsigned_half_two.y = uint16_t(0);
    unsigned_half_three.x = uint16_t((value + 65536));
    unsigned_half_three.y = uint16_t(0);
    unsigned_half_three.z = uint16_t(0);
    unsigned_half_four.x = uint16_t((value + 65536));
    unsigned_half_four.y = uint16_t(0);
    unsigned_half_four.z = uint16_t(0);
    unsigned_half_four.w = uint16_t(0);
    self.first = value;
    int _e167 = self.first;
    self.second = (_e167 + 1);
    self_vector.x = value;
    int _e174 = self_vector.x;
    self_vector.y = (_e174 + 2);
    self_half.x = int16_t((value + 32768));
    int16_t _e184 = self_half.x;
    self_half.y = int16_t((int(_e184) + 1));
    int16_t _e191 = self_half.y;
    self_half.z = int16_t((int(_e191) + 1));
    int16_t _e198 = self_half.z;
    self_half.w = int16_t((int(_e198) + 1));
    source.first = value;
    source.second = (value + 1);
    Pair_cuda_record_0_ _e208 = source;
    captured.pair = _e208;
    int _e213 = source.first;
    source.first = (_e213 + 100);
    int _e218 = source.first;
    captured.marker = _e218;
    packet.head = value;
    packet.values = int[2](0, 0);
    packet.pair = Pair_cuda_record_0_(0, 0);
    shape = dim3_(uint(value), 1u, 1u);
    empty = dim3_(1u, 1u, 1u);
    checksum = 0;
    {
        iteration = 0;
        bool loop_init = true;
        while(true) {
            if (!loop_init) {
                int _e259 = iteration;
                iteration = (_e259 + 1);
            }
            loop_init = false;
            int _e239 = iteration;
            if ((_e239 < 2)) {
            } else {
                break;
            }
            reset.x = value;
            reset.y = 0;
            reset.z = 0;
            int _e250 = reset.y;
            int _e251 = reset.z;
            int _e253 = checksum;
            checksum = (_e253 + (_e250 + _e251));
            reset.y = 7;
            reset.z = 11;
        }
    }
    tagged.first = value;
    tagged.second = 7;
    truncated.first = int(real);
    truncated.second = int(3.75);
    modified.first = value;
    int _e276 = modified.first;
    modified.first = (_e276 + 1);
    int _e279 = modified.first;
    modified.second = _e279;
    flattened_pair.pair.first = value;
    flattened_pair.pair.second = (value + 1);
    flattened_pair.marker = (value + 2);
    flattened_single.value.x = value;
    flattened_single.tail = (value + 3);
    flattened_vector.value.x = (value + 4);
    flattened_vector.value.y = 0;
    flattened_vector.tail = 0u;
    flattened_array.values[0] = (value + 5);
    flattened_array.values[1] = (value + 6);
    flattened_array.tail = 0;
    flattened_comma.values[0] = (value + 8);
    flattened_comma.values[1] = (value + 9);
    flattened_comma.tail = 0;
    named_nested.pair.first = (value + 10);
    named_nested.pair.second = 0;
    named_nested.marker = 0;
    c_style_nested.pair.first = (value + 11);
    c_style_nested.pair.second = 0;
    c_style_nested.marker = 0;
    shaped.shape = dim3_(2u, 1u, 1u);
    shaped.tail = 3;
    uint base = (index * 64u);
    float _e353 = floating_one.x;
    _group_0_binding_1_cs[base] = floatBitsToUint(_e353);
    float _e358 = floating_two.x;
    _group_0_binding_1_cs[uint((base + 1u))] = floatBitsToUint(_e358);
    float _e365 = floating_three.x;
    _group_0_binding_1_cs[uint((base + 2u))] = floatBitsToUint(_e365);
    float _e372 = floating_four.x;
    _group_0_binding_1_cs[uint((base + 3u))] = floatBitsToUint(_e372);
    int _e379 = signed_one.x;
    _group_0_binding_1_cs[uint((base + 4u))] = uint(_e379);
    int _e386 = signed_two.x;
    _group_0_binding_1_cs[uint((base + 5u))] = uint(_e386);
    int _e393 = signed_three.x;
    _group_0_binding_1_cs[uint((base + 6u))] = uint(_e393);
    int _e400 = signed_four.x;
    _group_0_binding_1_cs[uint((base + 7u))] = uint(_e400);
    uint _e407 = unsigned_one.x;
    _group_0_binding_1_cs[uint((base + 8u))] = _e407;
    uint _e413 = unsigned_two.x;
    _group_0_binding_1_cs[uint((base + 9u))] = _e413;
    uint _e419 = unsigned_three.x;
    _group_0_binding_1_cs[uint((base + 10u))] = _e419;
    uint _e425 = unsigned_four.x;
    _group_0_binding_1_cs[uint((base + 11u))] = _e425;
    int16_t _e431 = half_one.x;
    _group_0_binding_1_cs[uint((base + 12u))] = uint(_e431);
    int16_t _e438 = half_two.x;
    _group_0_binding_1_cs[uint((base + 13u))] = uint(_e438);
    int16_t _e445 = half_three.x;
    _group_0_binding_1_cs[uint((base + 14u))] = uint(_e445);
    int16_t _e452 = half_four.x;
    _group_0_binding_1_cs[uint((base + 15u))] = uint(_e452);
    uint16_t _e459 = unsigned_half_one.x;
    _group_0_binding_1_cs[uint((base + 16u))] = uint(_e459);
    uint16_t _e466 = unsigned_half_two.x;
    _group_0_binding_1_cs[uint((base + 17u))] = uint(_e466);
    uint16_t _e473 = unsigned_half_three.x;
    _group_0_binding_1_cs[uint((base + 18u))] = uint(_e473);
    uint16_t _e480 = unsigned_half_four.x;
    _group_0_binding_1_cs[uint((base + 19u))] = uint(_e480);
    float _e488 = floating_four.y;
    float _e489 = floating_four.z;
    float _e492 = floating_four.w;
    int _e497 = signed_four.y;
    int _e498 = signed_four.z;
    int _e501 = signed_four.w;
    uint _e506 = unsigned_four.y;
    uint _e509 = unsigned_four.z;
    uint _e512 = unsigned_four.w;
    int16_t _e516 = half_four.y;
    int16_t _e518 = half_four.z;
    int16_t _e522 = half_four.w;
    uint16_t _e529 = unsigned_half_four.y;
    uint16_t _e531 = unsigned_half_four.z;
    uint16_t _e535 = unsigned_half_four.w;
    _group_0_binding_1_cs[uint((base + 20u))] = ((((((uint(((_e488 + _e489) + _e492)) | uint(((_e497 + _e498) + _e501))) | _e506) | _e509) | _e512) | uint(((int(_e516) + int(_e518)) + int(_e522)))) | uint(((int(_e529) + int(_e531)) + int(_e535))));
    int _e545 = self.first;
    _group_0_binding_1_cs[uint((base + 21u))] = uint(_e545);
    int _e552 = self.second;
    _group_0_binding_1_cs[uint((base + 22u))] = uint(_e552);
    int _e559 = self_vector.x;
    _group_0_binding_1_cs[uint((base + 23u))] = uint(_e559);
    int _e566 = self_vector.y;
    _group_0_binding_1_cs[uint((base + 24u))] = uint(_e566);
    int16_t _e573 = self_half.w;
    _group_0_binding_1_cs[uint((base + 25u))] = uint(_e573);
    int _e581 = captured.pair.first;
    _group_0_binding_1_cs[uint((base + 26u))] = uint(_e581);
    int _e589 = captured.pair.second;
    _group_0_binding_1_cs[uint((base + 27u))] = uint(_e589);
    int _e596 = captured.marker;
    _group_0_binding_1_cs[uint((base + 28u))] = uint(_e596);
    int _e603 = source.first;
    _group_0_binding_1_cs[uint((base + 29u))] = uint(_e603);
    int _e612 = packet.values[0];
    _group_0_binding_1_cs[uint((base + 30u))] = uint(_e612);
    int _e620 = packet.pair.second;
    _group_0_binding_1_cs[uint((base + 31u))] = uint(_e620);
    uint _e627 = shape.y;
    _group_0_binding_1_cs[uint((base + 32u))] = _e627;
    uint _e633 = shape.z;
    _group_0_binding_1_cs[uint((base + 33u))] = _e633;
    uint _e640 = empty.x;
    uint _e641 = empty.y;
    uint _e644 = empty.z;
    _group_0_binding_1_cs[uint((base + 34u))] = ((_e640 + _e641) + _e644);
    int _e650 = checksum;
    _group_0_binding_1_cs[uint((base + 35u))] = uint(_e650);
    int _e657 = tagged.second;
    _group_0_binding_1_cs[uint((base + 36u))] = uint(_e657);
    int _e664 = truncated.second;
    _group_0_binding_1_cs[uint((base + 37u))] = uint(_e664);
    int _e671 = modified.first;
    _group_0_binding_1_cs[uint((base + 38u))] = uint(_e671);
    int _e678 = modified.second;
    _group_0_binding_1_cs[uint((base + 39u))] = uint(_e678);
    int _e686 = flattened_pair.pair.first;
    _group_0_binding_1_cs[uint((base + 40u))] = uint(_e686);
    int _e694 = flattened_pair.pair.second;
    _group_0_binding_1_cs[uint((base + 41u))] = uint(_e694);
    int _e701 = flattened_pair.marker;
    _group_0_binding_1_cs[uint((base + 42u))] = uint(_e701);
    int _e709 = flattened_single.value.x;
    _group_0_binding_1_cs[uint((base + 43u))] = uint(_e709);
    int _e716 = flattened_single.tail;
    _group_0_binding_1_cs[uint((base + 44u))] = uint(_e716);
    int _e724 = flattened_vector.value.x;
    _group_0_binding_1_cs[uint((base + 45u))] = uint(_e724);
    int _e732 = flattened_vector.value.y;
    _group_0_binding_1_cs[uint((base + 46u))] = uint(_e732);
    uint _e739 = flattened_vector.tail;
    _group_0_binding_1_cs[uint((base + 47u))] = _e739;
    int _e747 = flattened_array.values[0];
    _group_0_binding_1_cs[uint((base + 48u))] = uint(_e747);
    int _e756 = flattened_array.values[1];
    _group_0_binding_1_cs[uint((base + 49u))] = uint(_e756);
    int _e763 = flattened_array.tail;
    _group_0_binding_1_cs[uint((base + 50u))] = uint(_e763);
    int _e772 = flattened_comma.values[0];
    _group_0_binding_1_cs[uint((base + 51u))] = uint(_e772);
    int _e781 = flattened_comma.values[1];
    _group_0_binding_1_cs[uint((base + 52u))] = uint(_e781);
    int _e788 = flattened_comma.tail;
    _group_0_binding_1_cs[uint((base + 53u))] = uint(_e788);
    int _e796 = named_nested.pair.first;
    _group_0_binding_1_cs[uint((base + 54u))] = uint(_e796);
    int _e804 = named_nested.pair.second;
    _group_0_binding_1_cs[uint((base + 55u))] = uint(_e804);
    int _e811 = named_nested.marker;
    _group_0_binding_1_cs[uint((base + 56u))] = uint(_e811);
    int _e819 = c_style_nested.pair.first;
    _group_0_binding_1_cs[uint((base + 57u))] = uint(_e819);
    int _e827 = c_style_nested.pair.second;
    _group_0_binding_1_cs[uint((base + 58u))] = uint(_e827);
    int _e834 = c_style_nested.marker;
    _group_0_binding_1_cs[uint((base + 59u))] = uint(_e834);
    uint _e842 = shaped.shape.x;
    _group_0_binding_1_cs[uint((base + 60u))] = _e842;
    uint _e849 = shaped.shape.y;
    _group_0_binding_1_cs[uint((base + 61u))] = _e849;
    uint _e856 = shaped.shape.z;
    _group_0_binding_1_cs[uint((base + 62u))] = _e856;
    int _e862 = shaped.tail;
    _group_0_binding_1_cs[uint((base + 63u))] = uint(_e862);
}

