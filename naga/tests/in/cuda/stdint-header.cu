#include <cstdint>
#include <cstdint>

#if INT16_C(0x7fff) != INT16_MAX || UINT16_C(0xffff) != UINT16_MAX
#error bad 16-bit integer constructor
#endif

__device__ std::uint32_t kind(std::int32_t value) { return 1u; }
__device__ std::uint32_t kind(std::uint32_t value) { return 2u; }
__device__ std::int32_t signed_word(std::uint32_t value) { return std::int32_t(value); }

__global__ void stdint_words(const std::uint32_t *input, std::uint32_t *output, std::uint32_t count) {
    std::uint32_t index = blockIdx.x * blockDim.x + threadIdx.x;
    if (index >= count) return;
    std::uint32_t cursor = index;
    std::uint32_t bits = input[cursor++];
    std::int32_t signed_value = signed_word(bits);
    std::uint32_t base = 4u + index * 8u;
    output[base] = std::uint32_t(signed_value) & UINT32_C(0xffffffff);
    output[base + 1u] = (bits & std::uint32_t(INT32_C(2147483647)))
                      | (bits & std::uint32_t((-INT32_C(2147483647) - 1)));
    output[base + 2u] = kind(signed_value);
    output[base + 3u] = kind(bits);
    output[base + 4u] = std::uint32_t(signed_value >> 31);
    output[base + 5u] = bits >> 31u;
    constexpr std::uint32_t complement_mask =
        (std::uint32_t(UINT16_C(0xffff)) << 16u) | std::uint32_t(INT16_C(0x7fff) - INT16_MIN);
    output[base + 6u] = bits ^ complement_mask;
    output[base + 7u] = cursor;
}
