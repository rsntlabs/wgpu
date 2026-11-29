using ReturnNull = decltype(nullptr);
__device__ ReturnNull null_return_empty() { return {}; }
__device__ ReturnNull null_return_copy(ReturnNull value) { return {value,}; }
__device__ ReturnNull null_return_selected(unsigned &counter, bool early) {
    if (early) return {(++counter, nullptr)};
    counter += 3u;
    return {(++counter, nullptr)};
}
__device__ ReturnNull null_return_control(unsigned &counter) { return (++counter, nullptr); }
__device__ unsigned null_return_tag(ReturnNull value) { return 17u; }
template<class T> __device__ T null_return_template(T value) { return {value}; }
__global__ void nullptr_braced_return(const unsigned *input, unsigned *output, unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned base = 4u + lane * 16u;
    output[base] = unsigned(null_return_empty() == nullptr);
    output[base + 1u] = unsigned(null_return_copy(nullptr) == nullptr);
    output[base + 2u] = unsigned(null_return_template(nullptr) == nullptr);
    unsigned counter = 0u;
    output[base + 3u] = unsigned(null_return_selected(counter, (input[lane] & 1u) != 0u) == nullptr);
    output[base + 4u] = counter;
    output[base + 5u] = unsigned(null_return_selected(counter, false) == nullptr);
    output[base + 6u] = counter;
    output[base + 7u] = unsigned(null_return_control(counter) == nullptr);
    output[base + 8u] = counter;
    output[base + 9u] = null_return_tag(null_return_selected(counter, true));
    output[base + 10u] = counter;
    ReturnNull copied = null_return_copy(nullptr);
    output[base + 11u] = unsigned(copied == nullptr);
}
