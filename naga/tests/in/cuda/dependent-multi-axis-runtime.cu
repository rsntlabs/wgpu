template<class T, int N, int M> __device__ T multi_axis_probe(const T rows[][2][N][M][N][3]);
template<class Element, int Edge, int Middle> __device__ Element multi_axis_probe(const Element (*rows)[2][Edge][Middle][Edge][3]) {
    return rows[0][1][Edge - 1][Middle - 1][Edge - 1][2];
}
template<class T, int N, int M, int K> __device__ int multi_axis_tag(const T (*rows)[2][N][M][K][3]) { return -99; }
template<class T, int N, int M> __device__ int multi_axis_tag(const T (*rows)[2][N][M][N][3]) { return 10 * N + M; }
template<class T, int N, int M> __global__ void multi_axis_rows(const T (*input)[2][N][M][N][3], T (*output)[2], unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned cursor = lane;
    T sample = multi_axis_probe(input + cursor++);
    unsigned base = 1u + lane * 3u;
    constexpr unsigned bytes = sizeof(*input);
    output[base][0] = sample;
    output[base][1] = static_cast<T>(cursor);
    output[base + 1u][0] = static_cast<T>(multi_axis_tag(input));
    output[base + 1u][1] = static_cast<T>(bytes);
}
template __global__ void multi_axis_rows<int,2,3>(const int (*)[2][2][3][2][3], int (*)[2], unsigned);
template __global__ void multi_axis_rows<float,3,2>(const float [][2][3][2][3][3], float [][2], unsigned);
