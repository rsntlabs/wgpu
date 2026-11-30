template<class T>
__global__ void portable_updates(const T (*input)[2], T (*output)[2], unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned cursor = lane;
    const T (*origin)[2] = input + cursor++;
    const T (*row)[2] = origin;
    unsigned base = 1u + lane * 4u;
    row += sizeof(T)-1;
    output[base][0] = row[0][0];
    row -= 2ULL;
    output[base][1] = row[0][1];
    row += -1LL;
    output[base + 1u][0] = row[0][0];
    row -= -1LL;
    output[base + 1u][1] = row[0][0];
    row += ((row = origin), cursor++, 1u);
    output[base + 2u][0] = row[0][1];
    output[base + 2u][1] = static_cast<T>(cursor);
}
template __global__ void portable_updates<int>(const int (*)[2], int (*)[2], unsigned);
template __global__ void portable_updates<float>(const float [][2], float [][2], unsigned);
