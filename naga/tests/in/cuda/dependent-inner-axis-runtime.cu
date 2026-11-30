template<class T, int N> __device__ T inner_probe(const T rows[][2][N][3]);
template<class Element, int Width> __device__ Element inner_probe(const Element (*rows)[2][Width][3]) {
    return rows[0][1][Width - 1][2];
}
template<class T> __device__ int inner_tag(const T (*rows)[2]) { return -99; }
template<class T, int N> __device__ int inner_tag(const T (*rows)[2][N][3]) { return N; }
template<class T, int N> __global__ void inner_axis_rows(const T (*input)[2][N][3], T (*output)[2], unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned cursor = lane;
    T sample = inner_probe(input + cursor++);
    unsigned base = 1u + lane * 3u;
    constexpr unsigned bytes = sizeof(*input);
    output[base][0] = sample;
    output[base][1] = static_cast<T>(cursor);
    output[base + 1u][0] = static_cast<T>(inner_tag(input));
    output[base + 1u][1] = static_cast<T>(bytes);
}
template __global__ void inner_axis_rows<int,3>(const int (*)[2][3][3], int (*)[2], unsigned);
template __global__ void inner_axis_rows<float,4>(const float [][2][4][3], float [][2], unsigned);
