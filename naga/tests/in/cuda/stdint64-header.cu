#include <stdint.h>
#include <cstdint>

#if INT64_MIN != (-INT64_C(9223372036854775807) - 1L) || INT64_MAX != INT64_C(9223372036854775807) || UINT64_MAX != UINT64_C(18446744073709551615)
#error bad 64-bit integer constants
#endif

__device__ unsigned kind(long value) { return 1u; }
__device__ unsigned kind(unsigned long value) { return 2u; }
__device__ unsigned kind(long long value) { return 3u; }
__device__ unsigned kind(unsigned long long value) { return 4u; }
__global__ void stdint64_words(const std::int64_t *signed_input,
                             const uint64_t *unsigned_input,
                             std::uint64_t *output, unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned cursor = lane;
    int64_t s = signed_input[cursor++];
    std::uint64_t u = unsigned_input[lane];
    unsigned base = 2u + lane * 8u;
    output[base] = uint64_t(s);
    output[base + 1u] = u;
    output[base + 2u] = kind(s);
    output[base + 3u] = kind(u);
    output[base + 4u] = kind(static_cast<long long>(s));
    output[base + 5u] = kind(static_cast<unsigned long long>(u));
    output[base + 6u] = s < (INT64_MIN + INT64_MAX + INT64_C(1));
    output[base + 7u] = cursor;
}
