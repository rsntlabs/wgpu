template<int Width=3> __global__ void bound_rows(const int input[][Width], int output[][2], unsigned count);
template<int Extent> __global__ void bound_rows(const int (*input)[Extent], int (*output)[2], unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned cursor = lane;
    const int (*row)[Extent] = input + cursor++;
    constexpr unsigned bytes = sizeof(*row);
    unsigned base = 1u + lane * 4u;
    output[base][0] = row[0][Extent - 1];
    output[base][1] = row[0][0];
    output[base + 1u][0] = int(cursor);
    output[base + 1u][1] = Extent;
    output[base + 2u][0] = int(bytes);
    output[base + 2u][1] = row[0][1];
}
template __global__ void bound_rows<>(const int (*)[3], int (*)[2], unsigned);
template __global__ void bound_rows<4>(const int [][4], int [][2], unsigned);
