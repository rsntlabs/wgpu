#include <float.h>
#include <cfloat>
#if FLT_RADIX != 2 || FLT_MANT_DIG != 24 || FLT_DIG != 6 || FLT_DECIMAL_DIG != 9
#error bad binary32 precision
#endif
#if FLT_MIN_EXP != -125 || FLT_MAX_EXP != 128 || FLT_MIN_10_EXP != -37 || FLT_MAX_10_EXP != 38
#error bad binary32 exponent traits
#endif
__device__ unsigned float_limit_kind(int value) { return 1u; }
__device__ unsigned float_limit_kind(float value) { return 2u; }
__global__ void float_header_runtime(const unsigned *input, unsigned *output, unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned base = 4u + lane * 16u;
    output[base] = __float_as_uint(FLT_MAX);
    output[base + 1u] = __float_as_uint(FLT_MIN);
    output[base + 2u] = __float_as_uint(FLT_EPSILON);
    output[base + 3u] = FLT_RADIX;
    output[base + 4u] = FLT_MANT_DIG;
    output[base + 5u] = FLT_DIG;
    output[base + 6u] = FLT_DECIMAL_DIG;
    output[base + 7u] = unsigned(FLT_MIN_EXP);
    output[base + 8u] = FLT_MAX_EXP;
    output[base + 9u] = float_limit_kind(FLT_MIN_EXP);
    output[base + 10u] = float_limit_kind(FLT_TRUE_MIN);
    output[base + 11u] = unsigned(__uint_as_float(input[lane]) >= FLT_MIN);
}
