__global__ void braced_vector16_assignment(const short3 *input, short3 *output,
                                         unsigned *observations, unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned base = 1u + lane * 8u;
    short3 value = input[lane];
    value = {value.z, value.x, value.y};
    output[base] = value;
    value = {-7};
    output[base + 1u] = value;
    unsigned cursor = 0u;
    output[base + cursor++] = {short(++cursor), short(++cursor), short(++cursor)};
    short1 one = {-99}; one = {}; short1 empty = one; one = {-3};
    short2 two = {-5, 6}; two = {two.y, two.x};
    short4 four = {1, 2, 3, 4}; four = {-9};
    output[base + 4u] = {short(cursor), one.x, two.x};
    output[base + 5u] = {two.y, four.x, four.y};
    output[base + 6u] = {four.z, four.w, empty.x};
    ushort1 uone = {7}; uone = {65535}; ushort1 copied = {0}; copied = {uone};
    ushort2 utwo = {1, 2}; utwo = {65535, 32768};
    ushort3 uthree = {1, 2, 3}; uthree = {12};
    ushort4 ufour = {1, 2, 3, 4}; ufour = {}; ufour = {65535, 32768};
    unsigned offset = 4u + lane * 12u;
    observations[offset] = copied.x;
    observations[offset + 1u] = utwo.x;
    observations[offset + 2u] = utwo.y;
    observations[offset + 3u] = uthree.x;
    observations[offset + 4u] = uthree.y;
    observations[offset + 5u] = uthree.z;
    observations[offset + 6u] = ufour.x;
    observations[offset + 7u] = ufour.y;
    observations[offset + 8u] = ufour.z;
    observations[offset + 9u] = ufour.w;
}
