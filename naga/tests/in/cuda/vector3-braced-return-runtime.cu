__device__ int return3_next(unsigned &counter) { return int(++counter); }
__device__ int3 return3_selected(unsigned &counter, bool early) {
    if (early) return {return3_next(counter), return3_next(counter), return3_next(counter)};
    counter += 3u;
    return {return3_next(counter), return3_next(counter), return3_next(counter)};
}
__device__ int3 return3_partial() { return {7,}; }
__device__ uint3 return3_empty() { return {}; }
__device__ float3 return3_reals() { return {1.0f, 2.0f}; }
using ReturnTriple = int3;
__device__ ReturnTriple return3_cycle(ReturnTriple value) { return {value.z, value.x, value.y}; }
template<class T> __device__ T return3_copy(T value) { return {value}; }
__global__ void vector3_braced_return(const int3 *input, int3 *output, unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned counter = 0u;
    unsigned base = 1u + lane * 8u;
    output[base] = return3_selected(counter, (lane & 1u) != 0u);
    output[base + 1u] = return3_partial();
    uint3 empty = return3_empty();
    output[base + 3u] = make_int3(int(empty.x), int(empty.y), int(empty.z));
    float3 reals = return3_reals();
    output[base + 4u] = make_int3(int(reals.x), int(reals.y), int(reals.z));
    output[base + 5u] = return3_copy(return3_cycle(input[lane]));
    output[base + 6u] = make_int3(int(counter), 17, 19);
}
