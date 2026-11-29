__device__ short1 vreturn16_one() { return {-7}; }
__device__ short2 vreturn16_pair() { return {-32768, 32767}; }
__device__ short4 vreturn16_four() { return {-9,}; }
__device__ ushort1 vreturn16_uone() { return {65535}; }
__device__ ushort2 vreturn16_upair() { return {65535, 32768}; }
__device__ ushort3 vreturn16_empty() { return {}; }
__device__ ushort4 vreturn16_ufour() { return {65535, 32768}; }
__device__ short vreturn16_next(unsigned &counter) { return short(++counter); }
__device__ short3 vreturn16_selected(unsigned &counter, bool early) {
    if (early) return {vreturn16_next(counter), vreturn16_next(counter), vreturn16_next(counter)};
    counter += 3u;
    return {vreturn16_next(counter), vreturn16_next(counter), vreturn16_next(counter)};
}
template<class T> __device__ T vreturn16_copy(T value) { return {value}; }
__global__ void vector16_braced_return(const short3 *input, short3 *output,
                                      unsigned *observations, unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned base = 1u + lane * 8u, counter = 0u;
    output[base] = vreturn16_selected(counter, (lane & 1u) != 0u);
    output[base + 1u] = vreturn16_copy(input[lane]);
    short1 one = vreturn16_one(); short2 pair = vreturn16_pair();
    short4 four = vreturn16_four(); ushort3 empty = vreturn16_empty();
    output[base + 3u] = make_short3(one.x, pair.x, pair.y);
    output[base + 4u] = make_short3(four.x, four.y, four.z);
    output[base + 5u] = make_short3(four.w, short(counter), short(0));
    output[base + 6u] = make_short3(short(empty.x), short(empty.y), short(empty.z));
    ushort1 uone = vreturn16_uone(); ushort2 upair = vreturn16_upair();
    ushort4 ufour = vreturn16_ufour();
    unsigned offset = 4u + lane * 12u;
    observations[offset] = uone.x;
    observations[offset + 1u] = upair.x;
    observations[offset + 2u] = upair.y;
    observations[offset + 3u] = ufour.x;
    observations[offset + 4u] = ufour.y;
    observations[offset + 5u] = ufour.z;
    observations[offset + 6u] = ufour.w;
    observations[offset + 7u] = unsigned(int(one.x));
    observations[offset + 8u] = unsigned(int(pair.x));
    observations[offset + 9u] = counter;
}
