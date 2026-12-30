// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_1[1];
struct type_2 {
    uint value;
    char _pad1[12];
};
struct type_3 {
    uint inner[64];
};

struct integer_literalsInput {
};
kernel void integer_literals(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, uint __local_invocation_index [[thread_index_in_threadgroup]]
, device type_1& out [[user(fake0)]]
, device type_1 const& input [[user(fake0)]]
, constant type_2& n [[user(fake0)]]
, threadgroup type_3& shared_values
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    if (__local_invocation_index == 0u) {
        shared_values = {};
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint value = {};
    uint shift = {};
    uint base = {};
    uint n_1 = n.value;
    uint i = (blockIdx.x * 64u) + threadIdx.x;
    if (i < n_1) {
        uint _e13 = input[i];
        value = _e13;
        uint _e15 = value;
        shift = _e15 & 3u;
        base = i * 18u;
        uint _e22 = value;
        shared_values.inner[threadIdx.x] = _e22 ^ static_cast<uint>(255);
        uint _e31 = shared_values.inner[threadIdx.x];
        uint _e32 = base;
        out[_e32] = _e31;
        uint _e35 = value;
        uint _e39 = base;
        out[static_cast<uint>(_e39 + 1u)] = _e35 & static_cast<uint>(255);
        uint _e44 = value;
        uint _e47 = base;
        out[static_cast<uint>(_e47 + 2u)] = _e44 & 240u;
        uint _e52 = value;
        uint _e55 = base;
        out[static_cast<uint>(_e55 + 3u)] = _e52 + 1000u;
        uint _e60 = shift;
        uint _e63 = base;
        out[static_cast<uint>(_e63 + 4u)] = 2147483648u >> _e60;
        uint _e70 = shift;
        uint _e72 = base;
        out[static_cast<uint>(_e72 + 5u)] = static_cast<uint>(static_cast<int>(2147483648u) >> _e70);
        uint _e78 = value;
        uint _e81 = base;
        out[static_cast<uint>(_e81 + 6u)] = 4294967295u ^ _e78;
        uint _e86 = value;
        uint _e89 = base;
        out[static_cast<uint>(_e89 + 7u)] = static_cast<uint>(_e86 < 2147483648u);
        uint _e95 = value;
        uint _e99 = base;
        out[static_cast<uint>(_e99 + 8u)] = static_cast<uint>(static_cast<int>(_e95) < 2147483647);
        uint _e105 = shift;
        uint _e108 = base;
        out[static_cast<uint>(_e108 + 9u)] = 2147483648u >> _e105;
        uint _e113 = value;
        uint _e116 = base;
        out[static_cast<uint>(_e116 + 10u)] = 255u + _e113;
        uint _e121 = value;
        uint _e128 = base;
        out[static_cast<uint>(_e128 + 11u)] = ((_e121 + 10u) + 8u) + 10u;
        uint _e133 = value;
        uint _e137 = base;
        out[static_cast<uint>(_e137 + 12u)] = _e133 + static_cast<uint>(15);
        uint _e142 = value;
        uint _e145 = base;
        out[static_cast<uint>(_e145 + 13u)] = 4294967295u - _e142;
        uint _e150 = value;
        uint _e153 = base;
        out[static_cast<uint>(_e153 + 14u)] = 3735928559u ^ _e150;
        uint _e160 = value;
        uint _e163 = base;
        out[static_cast<uint>(_e163 + 15u)] = static_cast<uint>(~(2147483647) < static_cast<int>(_e160));
        uint _e169 = value;
        uint _e176 = base;
        out[static_cast<uint>(_e176 + 16u)] = (_e169 + static_cast<uint>(30)) + static_cast<uint>(2);
        uint _e181 = value;
        uint _e188 = base;
        out[static_cast<uint>(_e188 + 17u)] = (_e181 + static_cast<uint>(30)) - static_cast<uint>(2);
    }
}
