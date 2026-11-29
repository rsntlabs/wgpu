__device__ int maximum(int a, int b, int c) { return __viaddmax_s32(a, b, c); }
__device__ int minimum(int a, int b, int c) { return __viaddmin_s32(a, b, c); }
__device__ int left_value(unsigned &counter) { return int(counter++) * 3 - 11; }
__device__ int right_value(unsigned &counter) { return -2 - int(counter++) * 2; }
__device__ int third_value(unsigned &counter) { return int(counter++) * 5 - 12; }
__global__ void select_add_minmax(const int *input, unsigned *output, unsigned count) {
    unsigned index = threadIdx.x + blockIdx.x * blockDim.x;
    if (index >= count) return;
    unsigned base = 4u + index * 16u;
    int a = input[index * 3u];
    int b = input[index * 3u + 1u];
    int c = input[index * 3u + 2u];
    output[base] = unsigned(__viaddmax_s32(a, b, c));
    output[base + 1u] = unsigned(__viaddmin_s32(a, b, c));
    output[base + 2u] = unsigned(maximum(a, b, c));
    output[base + 3u] = unsigned(minimum(a, b, c));
    unsigned counter = 0u;
    output[base + 4u] = unsigned(__viaddmax_s32(left_value(counter), right_value(counter), third_value(counter)));
    output[base + 6u] = counter;
    counter = 0u;
    output[base + 5u] = unsigned(__viaddmin_s32(left_value(counter), right_value(counter), third_value(counter)));
    output[base + 7u] = counter;
    unsigned cursor = index * 3u;
    output[base + 8u] = unsigned(__viaddmax_s32(input[cursor++], input[cursor++], input[cursor++]));
    cursor = index * 3u;
    output[base + 9u] = unsigned(__viaddmin_s32(input[cursor++], input[cursor++], input[cursor++]));
    output[base + 10u] = cursor;
    output[base + 12u] = unsigned(__viaddmax_s32(2147483647, 1, 0));
    output[base + 13u] = unsigned(__viaddmin_s32(2147483647, 1, 0));
    output[base + 14u] = unsigned(__viaddmax_s32((-2147483647 - 1), -1, 0));
    output[base + 15u] = unsigned(__viaddmin_s32((-2147483647 - 1), -1, 0));
    output[base + 11u] = unsigned(__viaddmin_s32(-1, 3, 7) == 2 && __viaddmax_s32(-1, 3, 7) == 7);
}
