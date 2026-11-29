__device__ float forwarded(float value, int *exponent) { return __nv_frexpf(value, exponent); }
__device__ float counted(float value, unsigned &counter) { ++counter; return value; }
__global__ void split_values(const unsigned *input, unsigned *output, int *exponents, unsigned count) {
    unsigned index = threadIdx.x + blockIdx.x * blockDim.x;
    if (index >= count) return;
    unsigned base = 4u + index * 8u;
    float value = __uint_as_float(input[index]);
    int exponent;
    output[base] = __float_as_uint(frexpf(value, &exponent));
    output[base + 1u] = unsigned(exponent);
    output[base + 2u] = __float_as_uint(forwarded(value, exponents + index));
    output[base + 3u] = unsigned(exponents[index]);
    unsigned cursor = index;
    unsigned counter = 0u;
    output[base + 4u] = __float_as_uint(frexpf(counted(value, counter), exponents + cursor++));
    output[base + 5u] = cursor;
    output[base + 6u] = counter;
    output[base + 7u] = unsigned(exponents[index]);
}
