__device__ float counted(float value, unsigned &counter) { ++counter; return value; }
__global__ void split_parts(const unsigned *input, float *output, unsigned count) {
    unsigned index = threadIdx.x + blockIdx.x * blockDim.x;
    if (index >= count) return;
    unsigned base = 4u + index * 8u;
    float value = __uint_as_float(input[index]);
    float whole;
    output[base] = modff(value, &whole);
    output[base + 1u] = whole;
    float alias = value;
    output[base + 2u] = modff(alias, &alias);
    output[base + 3u] = alias;
    unsigned cursor = base + 5u;
    unsigned counter = 0u;
    output[base + 4u] = __nv_modff(counted(value, counter), output + cursor++);
    output[base + 6u] = float(cursor);
    output[base + 7u] = float(counter);
}
