#include <limits.h>
#include <climits>
#if SHRT_MIN != (-32767 - 1) || SHRT_MAX != 32767 || USHRT_MAX != 65535
#error bad promoted short limits
#endif
#if INT_MIN != (-2147483647 - 1) || INT_MAX != 2147483647 || UINT_MAX != 4294967295U
#error bad int limits
#endif
#if LONG_MIN != (-9223372036854775807L - 1L) || LONG_MAX != 9223372036854775807L || ULONG_MAX != 18446744073709551615UL
#error bad long limits
#endif
#if LLONG_MIN != (-9223372036854775807LL - 1LL) || LLONG_MAX != 9223372036854775807LL || ULLONG_MAX != 18446744073709551615ULL
#error bad long long limits
#endif
#if UINT_MAX + 1U != 4294967296 || ULONG_MAX + 1UL != 0UL
#error bad preprocessor integer model
#endif
__device__ unsigned limit_kind(int value) { return 1u; }
__device__ unsigned limit_kind(unsigned value) { return 2u; }
__global__ void limits_header_runtime(const unsigned *input, unsigned *output, unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned bits = input[lane], base = 4u + lane * 12u;
    output[base] = (bits & unsigned(INT_MAX)) | (bits & unsigned(INT_MIN));
    output[base + 1u] = bits ^ UINT_MAX;
    output[base + 2u] = limit_kind(SHRT_MIN);
    output[base + 3u] = limit_kind(SHRT_MAX);
    output[base + 4u] = limit_kind(USHRT_MAX);
    output[base + 5u] = limit_kind(UINT_MAX);
    output[base + 6u] = unsigned(USHRT_MAX);
    output[base + 7u] = unsigned(SHRT_MIN);
}
