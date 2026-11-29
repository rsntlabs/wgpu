__device__ unsigned scalar64_kind(long value) { return 1u; }
__device__ unsigned scalar64_kind(unsigned long value) { return 2u; }
__device__ unsigned scalar64_kind(long long value) { return 3u; }
__device__ unsigned scalar64_kind(unsigned long long value) { return 4u; }
__global__ void scalar64_braced_assignment(const long *input, unsigned long *output, unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned base = 4u + lane * 20u;
    long s = 9L;
    s = {input[lane]}; output[base] = static_cast<unsigned long>(s);
    s = {-9223372036854775807L - 1L}; output[base + 1u] = static_cast<unsigned long>(s);
    s = {9223372036854775807L,}; output[base + 2u] = static_cast<unsigned long>(s);
    s = {}; output[base + 3u] = static_cast<unsigned long>(s);
    unsigned long u = 7UL;
    u = {18446744073709551615UL}; output[base + 4u] = u;
    u = {}; output[base + 5u] = u;
    long long ll = 9LL;
    ll = {-9223372036854775807LL - 1LL}; output[base + 6u] = static_cast<unsigned long>(ll);
    ll = {}; output[base + 7u] = static_cast<unsigned long>(ll);
    unsigned long long ull = 7ULL;
    ull = {18446744073709551615ULL}; output[base + 8u] = static_cast<unsigned long>(ull);
    ull = {}; output[base + 9u] = static_cast<unsigned long>(ull);
    output[base + 10u] = scalar64_kind(s = {1L});
    output[base + 11u] = scalar64_kind(u = {1UL});
    output[base + 12u] = scalar64_kind(ll = {1LL});
    output[base + 13u] = scalar64_kind(ull = {1ULL});
    long values[3] = {9L, 8L, 7L};
    unsigned cursor = 0u;
    values[cursor++] = {long(++cursor)};
    output[base + 14u] = cursor;
    output[base + 15u] = static_cast<unsigned long>(values[1]);
}
