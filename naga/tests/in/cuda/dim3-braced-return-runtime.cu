__device__ dim3 dim_return_empty() { return {}; }
__device__ dim3 dim_return_one() { return {7u}; }
__device__ dim3 dim_return_two() { return {11u, 13u}; }
__device__ dim3 dim_return_three() { return {17u, 19u, 23u}; }
__device__ dim3 dim_return_from_uint3(uint3 value) { return {value}; }
template<class T> __device__ T dim_return_copy(T value) { return {value}; }
__device__ unsigned dim_return_next(unsigned &counter) { return ++counter; }
__device__ dim3 dim_return_selected(unsigned &counter, bool early) {
    if (early) return {dim_return_next(counter), dim_return_next(counter)};
    counter += 3u;
    return {dim_return_next(counter), dim_return_next(counter), dim_return_next(counter)};
}
__device__ unsigned dim_return_kind(dim3 value) { return 11u; }
__device__ unsigned dim_return_kind(uint3 value) { return 22u; }
__device__ void dim_return_store(unsigned *out, unsigned base, dim3 value) {
    out[base] = value.x; out[base + 1u] = value.y; out[base + 2u] = value.z;
}
__global__ void dim3_braced_return(const unsigned *input, unsigned *output, unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned base = 4u + lane * 28u;
    unsigned seed = input[lane];
    dim_return_store(output, base, dim_return_empty());
    dim_return_store(output, base + 3u, dim_return_one());
    dim_return_store(output, base + 6u, dim_return_two());
    dim_return_store(output, base + 9u, dim_return_three());
    dim3 original(seed + 1u, seed + 2u, seed + 3u);
    dim_return_store(output, base + 12u, dim_return_copy(original));
    uint3 packed = make_uint3(29u, 31u, 37u);
    dim_return_store(output, base + 15u, dim_return_from_uint3(packed));
    unsigned counter = 0u;
    dim_return_store(output, base + 18u, dim_return_selected(counter, (lane & 1u) != 0u));
    output[base + 21u] = counter;
    output[base + 22u] = dim_return_kind(dim_return_empty());
    output[base + 23u] = dim_return_kind(packed);
}
