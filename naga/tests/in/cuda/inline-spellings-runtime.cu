__device__ __inline__ int inline_next(unsigned &counter);
__inline __device__ int inline_next(unsigned &counter) { return int(++counter); }
__inline__ __device__ int inline_add(int value) { return value + 7; }
template<class T> __device__ __inline T inline_copy(T value) { return value; }
__global__ void inline_spellings(const unsigned *input, unsigned *output, unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned seed = input[lane], counter = 0u;
    unsigned base = 4u + lane * 8u;
    output[base] = unsigned(inline_add(int(seed)));
    output[base + 1u] = unsigned(inline_next(counter));
    output[base + 2u] = counter;
    output[base + 3u] = inline_copy(seed);
}
