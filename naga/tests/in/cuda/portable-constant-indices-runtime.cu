template<class T>
__global__ void portable_indices(const T (*input)[2][4], T (*output)[2], unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned cursor = lane;
    const T (*row)[2][4] = input + cursor++;
    T local[4] = {static_cast<T>(5), static_cast<T>(11), static_cast<T>(23), static_cast<T>(31)};
    unsigned subscript = 1u;
    T observed = local[subscript++];
    unsigned base = 1u + lane * 3u;
    output[base][0] = row[0][1LL][sizeof(T)-1] + local[2ULL];
    output[base][1] = row[0][1u][3u] + local[2u];
    output[base + 1u][0] = static_cast<T>(cursor);
    output[base + 1u][1] = observed + static_cast<T>(subscript);
}
template __global__ void portable_indices<int>(const int (*)[2][4], int (*)[2], unsigned);
template __global__ void portable_indices<float>(const float [][2][4], float [][2], unsigned);
