template<class T>
__global__ void portable_offsets(const T (*input)[2], T (*output)[2], unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned cursor = lane;
    const T (*window)[2] = input + cursor++;
    const T (*next)[2] = window + 2LL;
    const T *middle = next[0u] + 1ULL;
    unsigned base = 1u + lane * 4u;
    output[base][0] = window[sizeof(T)-1][0];
    output[base][1] = middle[-1LL];
    output[base + 1u][0] = (next - 1LL)[0][1];
    output[base + 1u][1] = (next - (-1LL))[0][1];
    output[base + 2u][0] = static_cast<T>(cursor);
    output[base + 2u][1] = window[3u][0];
}
template __global__ void portable_offsets<int>(const int (*)[2], int (*)[2], unsigned);
template __global__ void portable_offsets<float>(const float [][2], float [][2], unsigned);
