__device__ float __nv_remquof(float, float, int*);
__device__ float forwarded(float x, float y, int *quotient) { return __nv_remquof(x, y, quotient); }
__device__ float counted(float value, unsigned &counter) { ++counter; return value; }
__global__ void remainder_parts(const uint2 *input, unsigned *output, int *quotients, unsigned count) {
    unsigned index = threadIdx.x + blockIdx.x * blockDim.x;
    if (index >= count) return;
    unsigned base = 4u + index * 10u;
    float x = __uint_as_float(input[index].x);
    float y = __uint_as_float(input[index].y);
    int quotient;
    output[base] = __float_as_uint(remquof(x, y, &quotient));
    output[base + 1u] = unsigned(quotient);
    output[base + 2u] = __float_as_uint(forwarded(x, y, quotients + index));
    output[base + 3u] = unsigned(quotients[index]);
    unsigned cursor = index;
    unsigned counter = 0u;
    output[base + 4u] = __float_as_uint(remquof(counted(x, counter), counted(y, counter), quotients + cursor++));
    output[base + 5u] = unsigned(quotients[index]);
    output[base + 6u] = counter;
    output[base + 7u] = cursor;
    output[base + 8u] = __float_as_uint(remainderf(x, y));
    output[base + 9u] = unsigned(quotient < 0);
}
