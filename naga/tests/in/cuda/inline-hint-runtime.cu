__device__ __inline_hint__ int hinted_next(unsigned &counter);
__device__ int hinted_next(unsigned &counter) { return int(++counter); }
__device__ inline int hinted_add(int value);
__inline_hint__ __device__ int hinted_add(int value) { return value + 7; }
__device__ int plain_add(int value) { return value + 7; }
template<class T> __device__ inline __inline_hint__ T hinted_copy(T value) { return value; }
__global__ void inline_hint_runtime(const unsigned *input, unsigned *output, unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned seed = input[lane], counter = 0u;
    unsigned base = 4u + lane * 8u;
    output[base] = unsigned(hinted_add(int(seed)));
    output[base + 1u] = unsigned(plain_add(int(seed)));
    output[base + 2u] = unsigned(hinted_next(counter));
    output[base + 3u] = counter;
    output[base + 4u] = hinted_copy(seed);
    output[base + 5u] = seed;
}
