#include <stdint.h>
#include <stdint.h>

__device__ uint32_t kind(int32_t value) { return 1u; }
__device__ uint32_t kind(uint32_t value) { return 2u; }
__device__ int32_t signed_word(uint32_t value) { return int32_t(value); }

__global__ void stdint_words(const uint32_t *input, uint32_t *output, uint32_t count) {
    uint32_t index = blockIdx.x * blockDim.x + threadIdx.x;
    if (index >= count) return;
    uint32_t cursor = index;
    uint32_t bits = input[cursor++];
    int32_t signed_value = signed_word(bits);
    uint32_t base = 4u + index * 8u;
    output[base] = uint32_t(signed_value) & UINT32_MAX;
    output[base + 1u] = (bits & uint32_t(INT32_MAX)) | (bits & uint32_t(INT32_MIN));
    output[base + 2u] = kind(signed_value);
    output[base + 3u] = kind(bits);
    output[base + 4u] = uint32_t(signed_value >> 31);
    output[base + 5u] = bits >> 31u;
    output[base + 6u] = bits ^ UINT32_MAX;
    output[base + 7u] = cursor;
}
