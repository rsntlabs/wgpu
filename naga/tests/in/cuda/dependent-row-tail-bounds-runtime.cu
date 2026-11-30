template<class T, int Width = 7> __device__ T tail_last(const T rows[][Width][3], unsigned&);
template<class Element, int Extent> __device__ Element tail_last(const Element (*rows)[Extent][3], unsigned &counter) {
    ++counter;
    return rows[0][Extent - 1][2];
}
template<int Width, class T> __device__ T tail_first(const T rows[][Width][3]) { return rows[0][0][0]; }
template<class T, int Width> __device__ int tail_kind(const T (*rows)[Width]) { return -99; }
template<class T, int Width> __device__ int tail_kind(const T (*rows)[Width][3]) { return Width; }
template<int Width> __device__ int tail_kind(const int (*rows)[Width][3]) { return 30 + Width; }
template<class T, int Width> __global__ void tail_bound_rows(const T (*input)[Width][3], T (*output)[2], unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned cursor = lane, counter = 0u;
    T last = tail_last(input + cursor++, counter);
    (void)tail_last<T>(input + lane, counter);
    unsigned base = 1u + lane * 4u;
    constexpr unsigned bytes = sizeof(*input);
    output[base][0] = last;
    output[base][1] = tail_first<Width>(input + lane);
    output[base + 1u][0] = static_cast<T>(cursor);
    output[base + 1u][1] = static_cast<T>(counter);
    output[base + 2u][0] = static_cast<T>(tail_kind(input));
    output[base + 2u][1] = static_cast<T>(bytes);
}
template __global__ void tail_bound_rows<int,2>(const int (*)[2][3], int (*)[2], unsigned);
template __global__ void tail_bound_rows<float,4>(const float [][4][3], float [][2], unsigned);
