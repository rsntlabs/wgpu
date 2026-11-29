__device__ int vector_return_next(unsigned &counter) { return int(++counter); }
__device__ int2 vector_return_pair(unsigned &counter, bool early) {
    if (early) return {vector_return_next(counter), vector_return_next(counter)};
    counter += 3u;
    return {vector_return_next(counter), vector_return_next(counter)};
}
__device__ int4 vector_return_four(unsigned &counter) {
    return {vector_return_next(counter), vector_return_next(counter),
            vector_return_next(counter), vector_return_next(counter)};
}
__device__ int4 vector_return_partial() { return {7,}; }
__device__ uint2 vector_return_empty() { return {}; }
__device__ uint4 vector_return_words() { return {11u, 13u, 17u, 19u}; }
__device__ float2 vector_return_reals() { return {1, 2}; }
__device__ float4 vector_return_real_partial() { return {3.0f, 4.0f}; }
template<class T> __device__ T vector_return_copy(T value) { return {value}; }
__global__ void vector_braced_return(const unsigned *input, unsigned *output, unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned seed = input[lane], counter = 0u;
    int2 pair = vector_return_pair(counter, (seed & 1u) != 0u);
    int4 four = vector_return_four(counter);
    int4 partial = vector_return_partial();
    uint2 empty = vector_return_empty();
    uint4 words = vector_return_words();
    float2 reals = vector_return_reals();
    float4 real_partial = vector_return_real_partial();
    int2 original = {int(seed), int(seed + 1u)};
    int2 copied = vector_return_copy(original);
    unsigned base = 4u + lane * 28u;
    output[base] = unsigned(pair.x); output[base + 1u] = unsigned(pair.y);
    output[base + 2u] = unsigned(four.x); output[base + 3u] = unsigned(four.y);
    output[base + 4u] = unsigned(four.z); output[base + 5u] = unsigned(four.w);
    output[base + 6u] = counter;
    output[base + 7u] = unsigned(partial.x); output[base + 8u] = unsigned(partial.y);
    output[base + 9u] = unsigned(partial.z); output[base + 10u] = unsigned(partial.w);
    output[base + 11u] = empty.x; output[base + 12u] = empty.y;
    output[base + 13u] = unsigned(reals.x); output[base + 14u] = unsigned(reals.y);
    output[base + 15u] = unsigned(real_partial.x); output[base + 16u] = unsigned(real_partial.y);
    output[base + 17u] = unsigned(real_partial.z); output[base + 18u] = unsigned(real_partial.w);
    output[base + 19u] = words.x; output[base + 20u] = words.y;
    output[base + 21u] = words.z; output[base + 22u] = words.w;
    output[base + 23u] = unsigned(copied.x); output[base + 24u] = unsigned(copied.y);
}
