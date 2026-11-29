__device__ int return_zero_int() { return {}; }
__device__ bool return_zero_bool() { return {}; }
__device__ unsigned return_zero_word() { return {}; }
__device__ float return_zero_float() { return {}; }
__device__ int return_next(unsigned &counter) { return int(++counter); }
__device__ int return_once(unsigned &counter) { return {return_next(counter),}; }
__device__ int return_branch(unsigned &counter, bool take) {
    if (take) return {return_next(counter)};
    return {};
}
__device__ int return_control(unsigned &counter) { return int{return_next(counter)}; }
__device__ int return_seven() { return {7}; }
__device__ bool return_true() { return {1}; }
template<class T> __device__ T return_copy(T value) { return {value,}; }
__global__ void scalar_braced_return(const unsigned *input, unsigned *output, unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned seed = input[lane];
    bool take = (seed & 1u) != 0u;
    unsigned base = 4u + lane * 20u;
    output[base] = unsigned(return_zero_int());
    output[base + 1u] = unsigned(return_zero_bool());
    output[base + 2u] = return_zero_word();
    output[base + 3u] = unsigned(return_zero_float());
    unsigned counter = 0u;
    output[base + 4u] = unsigned(return_once(counter));
    output[base + 5u] = counter;
    output[base + 6u] = unsigned(return_branch(counter, take));
    output[base + 7u] = counter;
    output[base + 8u] = unsigned(return_copy<int>(int(seed)));
    output[base + 9u] = return_copy<unsigned>(seed);
    output[base + 10u] = unsigned(return_copy<float>(3.0f));
    output[base + 11u] = unsigned(return_copy<bool>(take));
    output[base + 12u] = unsigned(return_control(counter));
    output[base + 13u] = counter;
    output[base + 14u] = unsigned(return_seven());
    output[base + 15u] = unsigned(return_true());
}
