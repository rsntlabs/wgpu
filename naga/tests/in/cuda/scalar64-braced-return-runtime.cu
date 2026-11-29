__device__ long return64_min() { return {-9223372036854775807L - 1L}; }
__device__ long return64_max() { return {9223372036854775807L,}; }
__device__ unsigned long return64_umax() { return {18446744073709551615UL}; }
__device__ long long return64_llmin() { return {-9223372036854775807LL - 1LL}; }
__device__ unsigned long long return64_ullmax() { return {18446744073709551615ULL}; }
__device__ long return64_zero() { return {}; }
__device__ unsigned long return64_uzero() { return {}; }
__device__ long long return64_llzero() { return {}; }
__device__ unsigned long long return64_ullzero() { return {}; }
__device__ unsigned return64_kind(long value) { return 1u; }
__device__ unsigned return64_kind(unsigned long value) { return 2u; }
__device__ unsigned return64_kind(long long value) { return 3u; }
__device__ unsigned return64_kind(unsigned long long value) { return 4u; }
__device__ long return64_next(unsigned &counter) { return long(++counter); }
__device__ long return64_selected(unsigned &counter, bool take) {
    if (take) return {return64_next(counter)};
    return {};
}
template<class T> __device__ T return64_copy(T value) { return {value}; }
__global__ void scalar64_braced_return(const unsigned *input, unsigned long *output, unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned base = 4u + lane * 24u;
    output[base] = static_cast<unsigned long>(return64_min());
    output[base + 1u] = static_cast<unsigned long>(return64_max());
    output[base + 2u] = return64_umax();
    output[base + 3u] = static_cast<unsigned long>(return64_llmin());
    output[base + 4u] = static_cast<unsigned long>(return64_ullmax());
    output[base + 5u] = static_cast<unsigned long>(return64_zero());
    output[base + 6u] = return64_uzero();
    output[base + 7u] = static_cast<unsigned long>(return64_llzero());
    output[base + 8u] = static_cast<unsigned long>(return64_ullzero());
    output[base + 9u] = return64_kind(return64_min());
    output[base + 10u] = return64_kind(return64_umax());
    output[base + 11u] = return64_kind(return64_llmin());
    output[base + 12u] = return64_kind(return64_ullmax());
    unsigned counter = 0u;
    bool take = (input[lane] & 1u) != 0u;
    output[base + 13u] = static_cast<unsigned long>(return64_selected(counter, take));
    output[base + 14u] = counter;
    output[base + 15u] = static_cast<unsigned long>(return64_selected(counter, true));
    output[base + 16u] = counter;
    output[base + 17u] = return64_kind(return64_copy<long>(1L));
    output[base + 18u] = return64_kind(return64_copy<long long>(1LL));
}
