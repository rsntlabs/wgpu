template<int Width=7> __device__ int device_last(const int rows[][Width], unsigned&);
template<int Extent> __device__ int device_last(const int (*rows)[Extent], unsigned &counter) {
    ++counter;
    return rows[0][Extent - 1];
}
template<int Width> __device__ int device_first(const int rows[][Width]) { return rows[0][0]; }
template<int Width> __device__ int device_kind(const int (*rows)[Width]) { return Width; }
__device__ int device_kind(const int (*rows)[3]) { return 33; }
template<int Width> __global__ void device_bound_rows(const int (*input)[Width], int (*output)[2], unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned cursor = lane, counter = 0u;
    int last = device_last(input + cursor++, counter);
    (void)device_last<Width>(input + lane, counter);
    unsigned base = 1u + lane * 4u;
    constexpr unsigned bytes = sizeof(*input);
    output[base][0] = last;
    output[base][1] = device_first<Width>(input + lane);
    output[base + 1u][0] = int(cursor);
    output[base + 1u][1] = int(counter);
    output[base + 2u][0] = device_kind(input);
    output[base + 2u][1] = int(bytes);
}
template __global__ void device_bound_rows<3>(const int (*)[3], int (*)[2], unsigned);
template __global__ void device_bound_rows<4>(const int [][4], int [][2], unsigned);
