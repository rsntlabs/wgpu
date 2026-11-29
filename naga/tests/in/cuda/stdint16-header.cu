#include <cstdint>
#include <stdint.h>
__global__ void copy_halfwords(const std::int16_t *input, std::uint16_t *output, unsigned count) {
    unsigned index = blockIdx.x * blockDim.x + threadIdx.x;
    if (index >= count) return;
    output[2u + index] = std::uint16_t(input[index]);
}
