__device__ unsigned maximum(unsigned a, unsigned b) { return __vimax_s16x2_relu(a, b); }
__device__ unsigned minimum(unsigned a, unsigned b) { return __vimin_s16x2_relu(a, b); }
__device__ unsigned left_value(unsigned &counter) { return (counter++ * 3u + 1u) * 0x00010001u; }
__device__ unsigned right_value(unsigned &counter) { return (10u - counter++ * 2u) * 0x00010001u; }
__global__ void select_relu(const unsigned *input, unsigned *output, unsigned count) {
    unsigned index = threadIdx.x + blockIdx.x * blockDim.x;
    if (index >= count) return;
    unsigned base = 4u + index * 12u;
    unsigned a = input[index * 2u];
    unsigned b = input[index * 2u + 1u];
    output[base] = unsigned(__vimax_s16x2_relu(a, b));
    output[base + 1u] = unsigned(__vimin_s16x2_relu(a, b));
    output[base + 2u] = unsigned(maximum(a, b));
    output[base + 3u] = unsigned(minimum(a, b));
    unsigned counter = 0u;
    output[base + 4u] = unsigned(__vimax_s16x2_relu(left_value(counter), right_value(counter)));
    output[base + 6u] = counter;
    counter = 0u;
    output[base + 5u] = unsigned(__vimin_s16x2_relu(left_value(counter), right_value(counter)));
    output[base + 7u] = counter;
    unsigned cursor = index * 2u;
    output[base + 8u] = unsigned(__vimax_s16x2_relu(input[cursor++], input[cursor++]));
    cursor = index * 2u;
    output[base + 9u] = unsigned(__vimin_s16x2_relu(input[cursor++], input[cursor++]));
    output[base + 10u] = cursor;
    output[base + 11u] = unsigned(__vimin_s16x2_relu(0xffffffffu, 0x00070007u) == 0u && __vimax_s16x2_relu(0xffffffffu, 0x00070007u) == 0x00070007u);
}
