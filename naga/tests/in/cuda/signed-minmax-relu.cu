__device__ int maximum(int a, int b) { return __vimax_s32_relu(a, b); }
__device__ int minimum(int a, int b) { return __vimin_s32_relu(a, b); }
__device__ int left_value(unsigned &counter) { return int(counter++) * 3 + 1; }
__device__ int right_value(unsigned &counter) { return 10 - int(counter++) * 2; }
__global__ void select_relu(const int *input, unsigned *output, unsigned count) {
    unsigned index = threadIdx.x + blockIdx.x * blockDim.x;
    if (index >= count) return;
    unsigned base = 4u + index * 12u;
    int a = input[index * 2u];
    int b = input[index * 2u + 1u];
    output[base] = unsigned(__vimax_s32_relu(a, b));
    output[base + 1u] = unsigned(__vimin_s32_relu(a, b));
    output[base + 2u] = unsigned(maximum(a, b));
    output[base + 3u] = unsigned(minimum(a, b));
    unsigned counter = 0u;
    output[base + 4u] = unsigned(__vimax_s32_relu(left_value(counter), right_value(counter)));
    output[base + 6u] = counter;
    counter = 0u;
    output[base + 5u] = unsigned(__vimin_s32_relu(left_value(counter), right_value(counter)));
    output[base + 7u] = counter;
    unsigned cursor = index * 2u;
    output[base + 8u] = unsigned(__vimax_s32_relu(input[cursor++], input[cursor++]));
    cursor = index * 2u;
    output[base + 9u] = unsigned(__vimin_s32_relu(input[cursor++], input[cursor++]));
    output[base + 10u] = cursor;
    output[base + 11u] = unsigned(__vimin_s32_relu(-1, 7) == 0 && __vimax_s32_relu(-1, 7) == 7);
}
