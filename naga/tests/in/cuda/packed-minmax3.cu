__device__ unsigned maximum(unsigned a, unsigned b, unsigned c) { return __vimax3_s16x2(a, b, c); }
__device__ unsigned minimum(unsigned a, unsigned b, unsigned c) { return __vimin3_s16x2(a, b, c); }
__device__ unsigned repeat_lane(int value) { unsigned lane = unsigned(value) & 0xffffu; return (lane << 16u) | lane; }
__device__ unsigned left_value(unsigned &counter) { return repeat_lane(int(counter++) * 3 - 11); }
__device__ unsigned right_value(unsigned &counter) { return repeat_lane(-2 - int(counter++) * 2); }
__device__ unsigned third_value(unsigned &counter) { return repeat_lane(int(counter++) * 5 - 12); }
__global__ void select_minmax(const unsigned *input, unsigned *output, unsigned count) {
    unsigned index = threadIdx.x + blockIdx.x * blockDim.x;
    if (index >= count) return;
    unsigned base = 4u + index * 12u;
    unsigned a = input[index * 3u];
    unsigned b = input[index * 3u + 1u];
    unsigned c = input[index * 3u + 2u];
    output[base] = unsigned(__vimax3_s16x2(a, b, c));
    output[base + 1u] = unsigned(__vimin3_s16x2(a, b, c));
    output[base + 2u] = unsigned(maximum(a, b, c));
    output[base + 3u] = unsigned(minimum(a, b, c));
    unsigned counter = 0u;
    output[base + 4u] = unsigned(__vimax3_s16x2(left_value(counter), right_value(counter), third_value(counter)));
    output[base + 6u] = counter;
    counter = 0u;
    output[base + 5u] = unsigned(__vimin3_s16x2(left_value(counter), right_value(counter), third_value(counter)));
    output[base + 7u] = counter;
    unsigned cursor = index * 3u;
    output[base + 8u] = unsigned(__vimax3_s16x2(input[cursor++], input[cursor++], input[cursor++]));
    cursor = index * 3u;
    output[base + 9u] = unsigned(__vimin3_s16x2(input[cursor++], input[cursor++], input[cursor++]));
    output[base + 10u] = cursor;
    output[base + 11u] = unsigned(__vimin3_s16x2(0xffffffffu, 0x00030003u, 0x00070007u) == 0xffffffffu && __vimax3_s16x2(0xffffffffu, 0x00030003u, 0x00070007u) == 0x00070007u);
}
