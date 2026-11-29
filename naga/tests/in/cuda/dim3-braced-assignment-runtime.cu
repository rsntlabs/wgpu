__device__ unsigned dim_assign_next(unsigned &counter) { return ++counter; }
__device__ void dim_assign_store(unsigned *out, unsigned base, dim3 value) {
    out[base] = value.x; out[base + 1u] = value.y; out[base + 2u] = value.z;
}
__global__ void dim3_braced_assignment(const unsigned *input, unsigned *output, unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned base = 4u + lane * 40u;
    dim3 value(9u, 8u, 7u);
    value = {}; dim_assign_store(output, base, value);
    value = {7u}; dim_assign_store(output, base + 3u, value);
    value = {11u, 13u}; dim_assign_store(output, base + 6u, value);
    value = {value.z, value.x, value.y}; dim_assign_store(output, base + 9u, value);
    uint3 packed = make_uint3(17u, 19u, 23u);
    value = {packed}; dim_assign_store(output, base + 12u, value);
    dim3 values[3] = {dim3(31u, 37u, 41u), dim3(43u, 47u, 53u), dim3(59u, 61u, 67u)};
    unsigned cursor = 0u, counter = 0u;
    values[cursor++] = {(cursor = 1u, dim_assign_next(counter)), dim_assign_next(counter)};
    output[base + 15u] = cursor; output[base + 16u] = counter;
    dim_assign_store(output, base + 17u, values[0]);
    dim_assign_store(output, base + 20u, values[1]);
    dim_assign_store(output, base + 23u, values[2]);
    dim3 a(3u, 5u, 7u), b(11u, 13u, 17u);
    dim3 &held = (a = b = {19u}); held.y = 23u;
    dim_assign_store(output, base + 26u, a); dim_assign_store(output, base + 29u, b);
    ((input[lane] & 1u) != 0u ? a : b) = {29u, 31u};
    dim_assign_store(output, base + 32u, a); dim_assign_store(output, base + 35u, b);
}
