template<class T>
__global__ void portable_initializers(T (*output)[2], unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned base = 1u + lane * 4u;
    int size = sizeof(T)-1;
    unsigned direct(7LL);
    output[base][0] = size;
    output[base][1] = direct;
    int signed_value(-3LL);
    unsigned unsigned_value = 11ULL;
    output[base + 1u][0] = signed_value + 5;
    if (int flag = alignof(T)-3) output[base + 1u][1] = unsigned_value + flag;
    unsigned stamp = lane + 1u;
    unsigned sequence = ((stamp *= 4u), 20u);
    output[base + 2u][0] = sequence + stamp;
    output[base + 2u][1] = stamp;
}
template __global__ void portable_initializers<int>(int (*)[2], unsigned);
template __global__ void portable_initializers<unsigned>(unsigned [][2], unsigned);
