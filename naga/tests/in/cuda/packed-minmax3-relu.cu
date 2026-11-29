__device__ unsigned maximum(unsigned a, unsigned b, unsigned c) { return __vimax3_s16x2_relu(a, b, c); }
__device__ unsigned minimum(unsigned a, unsigned b, unsigned c) { return __vimin3_s16x2_relu(a, b, c); }
__device__ unsigned left_value(unsigned &counter) { return (counter++ * 3u + 1u) * 0x00010001u; }
__device__ unsigned right_value(unsigned &counter) { return (10u - counter++ * 2u) * 0x00010001u; }
__device__ unsigned third_value(unsigned &counter) { return (counter++ * 5u + 2u) * 0x00010001u; }
__global__ void select_relu(const unsigned *input, unsigned *output, unsigned count) {
    unsigned index = threadIdx.x + blockIdx.x * blockDim.x;
    if (index >= count) return;
    unsigned base = 4u + index * 12u;
    unsigned a = input[index * 3u];
    unsigned b = input[index * 3u + 1u];
    unsigned c = input[index * 3u + 2u];
    output[base] = unsigned(__vimax3_s16x2_relu(a, b, c));
    output[base + 1u] = unsigned(__vimin3_s16x2_relu(a, b, c));
    output[base + 2u] = unsigned(maximum(a, b, c));
    output[base + 3u] = unsigned(minimum(a, b, c));
    unsigned counter = 0u;
    output[base + 4u] = unsigned(__vimax3_s16x2_relu(left_value(counter), right_value(counter), third_value(counter)));
    output[base + 6u] = counter;
    counter = 0u;
    output[base + 5u] = unsigned(__vimin3_s16x2_relu(left_value(counter), right_value(counter), third_value(counter)));
    output[base + 7u] = counter;
    unsigned cursor = index * 3u;
    output[base + 8u] = unsigned(__vimax3_s16x2_relu(input[cursor++], input[cursor++], input[cursor++]));
    cursor = index * 3u;
    output[base + 9u] = unsigned(__vimin3_s16x2_relu(input[cursor++], input[cursor++], input[cursor++]));
    output[base + 10u] = cursor;
    output[base + 11u] = unsigned(__vimin3_s16x2_relu(0xffffffffu, 0x00030003u, 0x00070007u) == 0u && __vimax3_s16x2_relu(0xffffffffu, 0x00030003u, 0x00070007u) == 0x00070007u);
}
