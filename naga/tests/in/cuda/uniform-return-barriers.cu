__device__ void synchronize(unsigned enabled) {
    if (!enabled) return;
    __syncthreads();
}
__global__ void exchange_tiles(const unsigned *input, unsigned *output, unsigned tiles, unsigned enabled) {
    if (!enabled) return;
    if (blockIdx.x >= tiles) return;
    __shared__ unsigned tile[4];
    __shared__ unsigned staged[4];
    unsigned lane = threadIdx.x;
    unsigned base = blockIdx.x * 4u;
    tile[lane] = input[base + lane];
    __syncthreads();
    unsigned neighbor = tile[(lane + 1u) % 4u];
    staged[lane] = neighbor;
    unsigned remaining = tiles - blockIdx.x - 1u;
    synchronize(remaining);
    if (remaining) neighbor = staged[(lane + 1u) % 4u];
    output[4u + base + lane] = neighbor;
}
