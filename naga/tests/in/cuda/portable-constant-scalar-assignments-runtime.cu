template<class T>
__global__ void portable_assignments(T (*output)[2], unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned base = 1u + lane * 4u;
    output[base][0] = sizeof(T)-1;
    output[base][1] = 7LL;
    int signed_value = 0;
    unsigned unsigned_value = 0u;
    signed_value = -3LL;
    unsigned_value = 11ULL;
    output[base + 1u][0] = signed_value + 5;
    output[base + 1u][1] = unsigned_value;
    unsigned stamp = lane + 1u;
    output[base + 2u][stamp++ & 1u] = (stamp *= 4u, stamp);
    output[base + 2u][1] = stamp;
}
template __global__ void portable_assignments<int>(int (*)[2], unsigned);
template __global__ void portable_assignments<unsigned>(unsigned [][2], unsigned);
