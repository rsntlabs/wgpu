__device__ short return16_min() { return {-32768}; }
__device__ short return16_max() { return {32767,}; }
__device__ short return16_zero() { return {}; }
__device__ unsigned short return16_umax() { return {65535}; }
__device__ unsigned short return16_uzero() { return {}; }
__device__ short return16_next(unsigned &counter) { return short(++counter); }
__device__ short return16_selected(unsigned &counter, bool take) {
    if (take) return {return16_next(counter)};
    return {};
}
template<class T> __device__ T return16_copy(T value) { return {value}; }
__global__ void scalar16_braced_return(const unsigned *input, unsigned *output, unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    bool take = (input[lane] & 1u) != 0u;
    unsigned base = 4u + lane * 12u;
    output[base] = unsigned(int(return16_min()));
    output[base + 1u] = unsigned(int(return16_max()));
    output[base + 2u] = unsigned(int(return16_zero()));
    output[base + 3u] = return16_umax();
    output[base + 4u] = return16_uzero();
    unsigned counter = 0u;
    output[base + 5u] = unsigned(int(return16_selected(counter, take)));
    output[base + 6u] = counter;
    output[base + 7u] = unsigned(int(return16_selected(counter, true)));
    output[base + 8u] = counter;
    output[base + 9u] = unsigned(int(return16_copy<short>(short(-7))));
    output[base + 10u] = return16_copy<unsigned short>(65535);
}
