// language: metal2.4
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

struct Pair_cuda_record_0_ {
    int first;
    int second;
};
struct Snapshot_cuda_record_1_ {
    Pair_cuda_record_0_ pair;
    int marker;
};
struct type_1 {
    int inner[2];
};
struct Packet_cuda_record_2_ {
    int head;
    type_1 values;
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
    metal::int2 value;
    uint tail;
    char _pad2[4];
};
struct ArrayBox_cuda_record_5_ {
    type_1 values;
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
typedef int type_4[1];
typedef uint type_5[1];
struct type_6 {
    uint value;
    char _pad1[12];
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
    short x;
};
struct short3_ {
    short x;
    short y;
    short z;
};
struct ushort1_ {
    ushort x;
};
struct ushort3_ {
    ushort x;
    ushort y;
    ushort z;
};
int naga_f2i32(float value) {
    return static_cast<int>(metal::clamp(value, -2147483600.0, 2147483500.0));
}

uint naga_f2u32(float value) {
    return static_cast<uint>(metal::clamp(value, 0.0, 4294967000.0));
}


struct parenthesized_aggregatesInput {
};
[[max_total_threads_per_threadgroup(4)]] kernel void parenthesized_aggregates(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_4 const& input [[buffer(0)]]
, device type_5& observations [[buffer(1)]]
, constant type_6& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    float1_ floating_one = {};
    metal::float2 floating_two = {};
    float3_ floating_three = {};
    metal::float4 floating_four = {};
    int1_ signed_one = {};
    metal::int2 signed_two = {};
    int3_ signed_three = {};
    metal::int4 signed_four = {};
    uint1_ unsigned_one = {};
    metal::uint2 unsigned_two = {};
    uint3_ unsigned_three = {};
    metal::uint4 unsigned_four = {};
    short1_ half_one = {};
    metal::short2 half_two = {};
    short3_ half_three = {};
    metal::short4 half_four = {};
    ushort1_ unsigned_half_one = {};
    metal::ushort2 unsigned_half_two = {};
    ushort3_ unsigned_half_three = {};
    metal::ushort4 unsigned_half_four = {};
    Pair_cuda_record_0_ self = {};
    metal::int2 self_vector = {};
    metal::short4 self_half = {};
    Pair_cuda_record_0_ source = {};
    Snapshot_cuda_record_1_ captured = {};
    Packet_cuda_record_2_ packet = {};
    dim3_ shape = {};
    dim3_ empty = {};
    int checksum = {};
    int iteration = {};
    int3_ reset = {};
    Pair_cuda_record_0_ tagged = {};
    Pair_cuda_record_0_ truncated = {};
    Pair_cuda_record_0_ modified = {};
    Snapshot_cuda_record_1_ flattened_pair = {};
    SingleBox_cuda_record_3_ flattened_single = {};
    VectorBox_cuda_record_4_ flattened_vector = {};
    ArrayBox_cuda_record_5_ flattened_array = {};
    ArrayBox_cuda_record_5_ flattened_comma = {};
    Snapshot_cuda_record_1_ named_nested = {};
    Snapshot_cuda_record_1_ c_style_nested = {};
    DimBox_cuda_record_6_ shaped = {};
    uint count_1 = count.value;
    uint index = (blockIdx.x * 4u) + threadIdx.x;
    if (index >= count_1) {
        return;
    }
    int _e13 = input[index];
    int value = _e13 & 255;
    float real = static_cast<float>(value) + 0.5;
    floating_one.x = real;
    floating_two.x = real;
    floating_two.y = float {};
    floating_three.x = real;
    floating_three.y = float {};
    floating_three.z = float {};
    floating_four.x = real;
    floating_four.y = float {};
    floating_four.z = float {};
    floating_four.w = float {};
    signed_one.x = as_type<int>(as_type<uint>(value) - as_type<uint>(128));
    signed_two.x = as_type<int>(as_type<uint>(value) - as_type<uint>(128));
    signed_two.y = int {};
    signed_three.x = as_type<int>(as_type<uint>(value) - as_type<uint>(128));
    signed_three.y = int {};
    signed_three.z = int {};
    signed_four.x = as_type<int>(as_type<uint>(value) - as_type<uint>(128));
    signed_four.y = int {};
    signed_four.z = int {};
    signed_four.w = int {};
    unsigned_one.x = static_cast<uint>(value) + 65535u;
    unsigned_two.x = static_cast<uint>(value) + 65535u;
    unsigned_two.y = uint {};
    unsigned_three.x = static_cast<uint>(value) + 65535u;
    unsigned_three.y = uint {};
    unsigned_three.z = uint {};
    unsigned_four.x = static_cast<uint>(value) + 65535u;
    unsigned_four.y = uint {};
    unsigned_four.z = uint {};
    unsigned_four.w = uint {};
    half_one.x = static_cast<short>(as_type<int>(as_type<uint>(value) + as_type<uint>(32768)));
    half_two.x = static_cast<short>(as_type<int>(as_type<uint>(value) + as_type<uint>(32768)));
    half_two.y = short {};
    half_three.x = static_cast<short>(as_type<int>(as_type<uint>(value) + as_type<uint>(32768)));
    half_three.y = short {};
    half_three.z = short {};
    half_four.x = static_cast<short>(as_type<int>(as_type<uint>(value) + as_type<uint>(32768)));
    half_four.y = short {};
    half_four.z = short {};
    half_four.w = short {};
    unsigned_half_one.x = static_cast<ushort>(as_type<int>(as_type<uint>(value) + as_type<uint>(65536)));
    unsigned_half_two.x = static_cast<ushort>(as_type<int>(as_type<uint>(value) + as_type<uint>(65536)));
    unsigned_half_two.y = ushort {};
    unsigned_half_three.x = static_cast<ushort>(as_type<int>(as_type<uint>(value) + as_type<uint>(65536)));
    unsigned_half_three.y = ushort {};
    unsigned_half_three.z = ushort {};
    unsigned_half_four.x = static_cast<ushort>(as_type<int>(as_type<uint>(value) + as_type<uint>(65536)));
    unsigned_half_four.y = ushort {};
    unsigned_half_four.z = ushort {};
    unsigned_half_four.w = ushort {};
    self.first = value;
    int _e167 = self.first;
    self.second = as_type<int>(as_type<uint>(_e167) + as_type<uint>(1));
    self_vector.x = value;
    int _e174 = self_vector.x;
    self_vector.y = as_type<int>(as_type<uint>(_e174) + as_type<uint>(2));
    self_half.x = static_cast<short>(as_type<int>(as_type<uint>(value) + as_type<uint>(32768)));
    short _e184 = self_half.x;
    self_half.y = static_cast<short>(as_type<int>(as_type<uint>(static_cast<int>(_e184)) + as_type<uint>(1)));
    short _e191 = self_half.y;
    self_half.z = static_cast<short>(as_type<int>(as_type<uint>(static_cast<int>(_e191)) + as_type<uint>(1)));
    short _e198 = self_half.z;
    self_half.w = static_cast<short>(as_type<int>(as_type<uint>(static_cast<int>(_e198)) + as_type<uint>(1)));
    source.first = value;
    source.second = as_type<int>(as_type<uint>(value) + as_type<uint>(1));
    Pair_cuda_record_0_ _e208 = source;
    captured.pair = _e208;
    int _e213 = source.first;
    source.first = as_type<int>(as_type<uint>(_e213) + as_type<uint>(100));
    int _e218 = source.first;
    captured.marker = _e218;
    packet.head = value;
    packet.values = type_1 {};
    packet.pair = Pair_cuda_record_0_ {};
    shape = dim3_ {static_cast<uint>(value), 1u, 1u};
    empty = dim3_ {1u, 1u, 1u};
    checksum = 0;
    {
        iteration = 0;
        uint2 loop_bound = uint2(4294967295u);
        bool loop_init = true;
        while(true) {
            if (metal::all(loop_bound == uint2(0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                int _e259 = iteration;
                iteration = as_type<int>(as_type<uint>(_e259) + as_type<uint>(1));
            }
            loop_init = false;
            int _e239 = iteration;
            if (_e239 < 2) {
            } else {
                break;
            }
            reset.x = value;
            reset.y = int {};
            reset.z = int {};
            int _e250 = reset.y;
            int _e251 = reset.z;
            int _e253 = checksum;
            checksum = as_type<int>(as_type<uint>(_e253) + as_type<uint>(as_type<int>(as_type<uint>(_e250) + as_type<uint>(_e251))));
            reset.y = 7;
            reset.z = 11;
        }
    }
    tagged.first = value;
    tagged.second = 7;
    truncated.first = naga_f2i32(real);
    truncated.second = naga_f2i32(3.75);
    modified.first = value;
    int _e276 = modified.first;
    modified.first = as_type<int>(as_type<uint>(_e276) + as_type<uint>(1));
    int _e279 = modified.first;
    modified.second = _e279;
    flattened_pair.pair.first = value;
    flattened_pair.pair.second = as_type<int>(as_type<uint>(value) + as_type<uint>(1));
    flattened_pair.marker = as_type<int>(as_type<uint>(value) + as_type<uint>(2));
    flattened_single.value.x = value;
    flattened_single.tail = as_type<int>(as_type<uint>(value) + as_type<uint>(3));
    flattened_vector.value.x = as_type<int>(as_type<uint>(value) + as_type<uint>(4));
    flattened_vector.value.y = int {};
    flattened_vector.tail = uint {};
    flattened_array.values.inner[0] = as_type<int>(as_type<uint>(value) + as_type<uint>(5));
    flattened_array.values.inner[1] = as_type<int>(as_type<uint>(value) + as_type<uint>(6));
    flattened_array.tail = int {};
    flattened_comma.values.inner[0] = as_type<int>(as_type<uint>(value) + as_type<uint>(8));
    flattened_comma.values.inner[1] = as_type<int>(as_type<uint>(value) + as_type<uint>(9));
    flattened_comma.tail = int {};
    named_nested.pair.first = as_type<int>(as_type<uint>(value) + as_type<uint>(10));
    named_nested.pair.second = int {};
    named_nested.marker = int {};
    c_style_nested.pair.first = as_type<int>(as_type<uint>(value) + as_type<uint>(11));
    c_style_nested.pair.second = int {};
    c_style_nested.marker = int {};
    shaped.shape = dim3_ {2u, 1u, 1u};
    shaped.tail = 3;
    uint base = index * 64u;
    float _e353 = floating_one.x;
    observations[base] = as_type<uint>(_e353);
    float _e358 = floating_two.x;
    observations[static_cast<uint>(base + 1u)] = as_type<uint>(_e358);
    float _e365 = floating_three.x;
    observations[static_cast<uint>(base + 2u)] = as_type<uint>(_e365);
    float _e372 = floating_four.x;
    observations[static_cast<uint>(base + 3u)] = as_type<uint>(_e372);
    int _e379 = signed_one.x;
    observations[static_cast<uint>(base + 4u)] = static_cast<uint>(_e379);
    int _e386 = signed_two.x;
    observations[static_cast<uint>(base + 5u)] = static_cast<uint>(_e386);
    int _e393 = signed_three.x;
    observations[static_cast<uint>(base + 6u)] = static_cast<uint>(_e393);
    int _e400 = signed_four.x;
    observations[static_cast<uint>(base + 7u)] = static_cast<uint>(_e400);
    uint _e407 = unsigned_one.x;
    observations[static_cast<uint>(base + 8u)] = _e407;
    uint _e413 = unsigned_two.x;
    observations[static_cast<uint>(base + 9u)] = _e413;
    uint _e419 = unsigned_three.x;
    observations[static_cast<uint>(base + 10u)] = _e419;
    uint _e425 = unsigned_four.x;
    observations[static_cast<uint>(base + 11u)] = _e425;
    short _e431 = half_one.x;
    observations[static_cast<uint>(base + 12u)] = static_cast<uint>(_e431);
    short _e438 = half_two.x;
    observations[static_cast<uint>(base + 13u)] = static_cast<uint>(_e438);
    short _e445 = half_three.x;
    observations[static_cast<uint>(base + 14u)] = static_cast<uint>(_e445);
    short _e452 = half_four.x;
    observations[static_cast<uint>(base + 15u)] = static_cast<uint>(_e452);
    ushort _e459 = unsigned_half_one.x;
    observations[static_cast<uint>(base + 16u)] = static_cast<uint>(_e459);
    ushort _e466 = unsigned_half_two.x;
    observations[static_cast<uint>(base + 17u)] = static_cast<uint>(_e466);
    ushort _e473 = unsigned_half_three.x;
    observations[static_cast<uint>(base + 18u)] = static_cast<uint>(_e473);
    ushort _e480 = unsigned_half_four.x;
    observations[static_cast<uint>(base + 19u)] = static_cast<uint>(_e480);
    float _e488 = floating_four.y;
    float _e489 = floating_four.z;
    float _e492 = floating_four.w;
    int _e497 = signed_four.y;
    int _e498 = signed_four.z;
    int _e501 = signed_four.w;
    uint _e506 = unsigned_four.y;
    uint _e509 = unsigned_four.z;
    uint _e512 = unsigned_four.w;
    short _e516 = half_four.y;
    short _e518 = half_four.z;
    short _e522 = half_four.w;
    ushort _e529 = unsigned_half_four.y;
    ushort _e531 = unsigned_half_four.z;
    ushort _e535 = unsigned_half_four.w;
    observations[static_cast<uint>(base + 20u)] = (((((naga_f2u32((_e488 + _e489) + _e492) | static_cast<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e497) + as_type<uint>(_e498))) + as_type<uint>(_e501)))) | _e506) | _e509) | _e512) | static_cast<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e516)) + as_type<uint>(static_cast<int>(_e518)))) + as_type<uint>(static_cast<int>(_e522))))) | static_cast<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e529)) + as_type<uint>(static_cast<int>(_e531)))) + as_type<uint>(static_cast<int>(_e535))));
    int _e545 = self.first;
    observations[static_cast<uint>(base + 21u)] = static_cast<uint>(_e545);
    int _e552 = self.second;
    observations[static_cast<uint>(base + 22u)] = static_cast<uint>(_e552);
    int _e559 = self_vector.x;
    observations[static_cast<uint>(base + 23u)] = static_cast<uint>(_e559);
    int _e566 = self_vector.y;
    observations[static_cast<uint>(base + 24u)] = static_cast<uint>(_e566);
    short _e573 = self_half.w;
    observations[static_cast<uint>(base + 25u)] = static_cast<uint>(_e573);
    int _e581 = captured.pair.first;
    observations[static_cast<uint>(base + 26u)] = static_cast<uint>(_e581);
    int _e589 = captured.pair.second;
    observations[static_cast<uint>(base + 27u)] = static_cast<uint>(_e589);
    int _e596 = captured.marker;
    observations[static_cast<uint>(base + 28u)] = static_cast<uint>(_e596);
    int _e603 = source.first;
    observations[static_cast<uint>(base + 29u)] = static_cast<uint>(_e603);
    int _e612 = packet.values.inner[0];
    observations[static_cast<uint>(base + 30u)] = static_cast<uint>(_e612);
    int _e620 = packet.pair.second;
    observations[static_cast<uint>(base + 31u)] = static_cast<uint>(_e620);
    uint _e627 = shape.y;
    observations[static_cast<uint>(base + 32u)] = _e627;
    uint _e633 = shape.z;
    observations[static_cast<uint>(base + 33u)] = _e633;
    uint _e640 = empty.x;
    uint _e641 = empty.y;
    uint _e644 = empty.z;
    observations[static_cast<uint>(base + 34u)] = (_e640 + _e641) + _e644;
    int _e650 = checksum;
    observations[static_cast<uint>(base + 35u)] = static_cast<uint>(_e650);
    int _e657 = tagged.second;
    observations[static_cast<uint>(base + 36u)] = static_cast<uint>(_e657);
    int _e664 = truncated.second;
    observations[static_cast<uint>(base + 37u)] = static_cast<uint>(_e664);
    int _e671 = modified.first;
    observations[static_cast<uint>(base + 38u)] = static_cast<uint>(_e671);
    int _e678 = modified.second;
    observations[static_cast<uint>(base + 39u)] = static_cast<uint>(_e678);
    int _e686 = flattened_pair.pair.first;
    observations[static_cast<uint>(base + 40u)] = static_cast<uint>(_e686);
    int _e694 = flattened_pair.pair.second;
    observations[static_cast<uint>(base + 41u)] = static_cast<uint>(_e694);
    int _e701 = flattened_pair.marker;
    observations[static_cast<uint>(base + 42u)] = static_cast<uint>(_e701);
    int _e709 = flattened_single.value.x;
    observations[static_cast<uint>(base + 43u)] = static_cast<uint>(_e709);
    int _e716 = flattened_single.tail;
    observations[static_cast<uint>(base + 44u)] = static_cast<uint>(_e716);
    int _e724 = flattened_vector.value.x;
    observations[static_cast<uint>(base + 45u)] = static_cast<uint>(_e724);
    int _e732 = flattened_vector.value.y;
    observations[static_cast<uint>(base + 46u)] = static_cast<uint>(_e732);
    uint _e739 = flattened_vector.tail;
    observations[static_cast<uint>(base + 47u)] = _e739;
    int _e747 = flattened_array.values.inner[0];
    observations[static_cast<uint>(base + 48u)] = static_cast<uint>(_e747);
    int _e756 = flattened_array.values.inner[1];
    observations[static_cast<uint>(base + 49u)] = static_cast<uint>(_e756);
    int _e763 = flattened_array.tail;
    observations[static_cast<uint>(base + 50u)] = static_cast<uint>(_e763);
    int _e772 = flattened_comma.values.inner[0];
    observations[static_cast<uint>(base + 51u)] = static_cast<uint>(_e772);
    int _e781 = flattened_comma.values.inner[1];
    observations[static_cast<uint>(base + 52u)] = static_cast<uint>(_e781);
    int _e788 = flattened_comma.tail;
    observations[static_cast<uint>(base + 53u)] = static_cast<uint>(_e788);
    int _e796 = named_nested.pair.first;
    observations[static_cast<uint>(base + 54u)] = static_cast<uint>(_e796);
    int _e804 = named_nested.pair.second;
    observations[static_cast<uint>(base + 55u)] = static_cast<uint>(_e804);
    int _e811 = named_nested.marker;
    observations[static_cast<uint>(base + 56u)] = static_cast<uint>(_e811);
    int _e819 = c_style_nested.pair.first;
    observations[static_cast<uint>(base + 57u)] = static_cast<uint>(_e819);
    int _e827 = c_style_nested.pair.second;
    observations[static_cast<uint>(base + 58u)] = static_cast<uint>(_e827);
    int _e834 = c_style_nested.marker;
    observations[static_cast<uint>(base + 59u)] = static_cast<uint>(_e834);
    uint _e842 = shaped.shape.x;
    observations[static_cast<uint>(base + 60u)] = _e842;
    uint _e849 = shaped.shape.y;
    observations[static_cast<uint>(base + 61u)] = _e849;
    uint _e856 = shaped.shape.z;
    observations[static_cast<uint>(base + 62u)] = _e856;
    int _e862 = shaped.tail;
    observations[static_cast<uint>(base + 63u)] = static_cast<uint>(_e862);
}
