__device__ int1 return1_zero() { return {}; }
__device__ uint1 return1_uzero() { return {}; }
__device__ float1 return1_fzero() { return {}; }
__device__ uint1 return1_word(unsigned value) { return {value,}; }
__device__ float1 return1_real() { return {3}; }
__device__ float1 return1_real_copy(float1 value) { return {value}; }
__device__ int return1_next(unsigned &counter) { return int(++counter); }
__device__ int1 return1_selected(unsigned &counter, bool early) {
    if (early) return {return1_next(counter)};
    counter += 3u;
    return {return1_next(counter)};
}
template<class T> __device__ T return1_copy(T value) { return {value}; }
__global__ void vector1_braced_return(const int1 *input, int1 *output, unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned base = 1u + lane * 12u;
    output[base] = return1_zero();
    uint1 empty_word = return1_uzero();
    output[base + 1u] = make_int1(int(empty_word.x));
    float1 empty_real = return1_fzero();
    output[base + 2u] = make_int1(int(empty_real.x));
    uint1 word = return1_word(unsigned(input[lane].x));
    output[base + 3u] = make_int1(int(word.x));
    float1 real = return1_real();
    output[base + 4u] = make_int1(int(real.x));
    unsigned counter = 0u;
    output[base + 5u] = return1_selected(counter, (lane & 1u) != 0u);
    output[base + 6u] = make_int1(int(counter));
    output[base + 7u] = return1_copy(input[lane]);
    uint1 copied = return1_copy(return1_word(unsigned(input[lane].x) + 1u));
    output[base + 8u] = make_int1(int(copied.x));
    float1 copied_real = return1_real_copy(real);
    output[base + 9u] = make_int1(int(copied_real.x));
}
