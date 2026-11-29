typedef __signed__ Whole;
using Number = int __signed;
__device__ unsigned signed_kind(int value) { return 1u; }
__device__ unsigned signed_kind(unsigned value) { return 2u; }
__device__ signed canonical_add(signed value) { return value + 3; }
__device__ __signed__ int alternate_add(int __signed value) { return value + 3; }
template<class T = __signed__> __device__ T signed_copy(T value) { return value; }
__device__ __signed step(__signed value, unsigned &counter) { ++counter; return value + int(counter); }
__global__ void gnu_signed_runtime(const int __signed *input, __signed__ *output, unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    Whole seed = input[lane];
    Number copy = signed_copy(seed);
    unsigned counter = 0u;
    unsigned base = 4u + lane * 8u;
    output[base] = alternate_add(seed);
    output[base + 1u] = canonical_add(seed);
    output[base + 2u] = int(signed_kind(copy));
    output[base + 3u] = __signed(-3.75f);
    output[base + 4u] = step(seed, counter);
    output[base + 5u] = int(counter);
}
