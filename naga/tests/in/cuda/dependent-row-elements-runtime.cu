template<class T> __device__ T dependent_sample(const T rows[][3], unsigned&);
template<class Element> __device__ Element dependent_sample(const Element (*rows)[3], unsigned &cursor) {
    rows = rows + cursor++;
    Element value = rows[0][2];
    return value;
}
template<class U> __device__ int dependent_control(U *rows, unsigned lane) { return -999; }
template<class T> __device__ T dependent_control(const T rows[][3], unsigned lane) { return rows[lane][1]; }
__device__ int dependent_kind(int value) { return 1; }
__device__ int dependent_kind(float value) { return 2; }
template<class T> __global__ void dependent_rows(const T input[][3], int output[][2], unsigned count);
template<class Element> __global__ void dependent_rows(const Element (*input)[3], int (*output)[2], unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned row = 1u + lane * 4u;
    unsigned cursor = lane;
    Element sampled = dependent_sample(input, cursor);
    output[row][0] = int(sampled);
    output[row][1] = int(dependent_control<Element>(input, lane));
    output[row + 1u][0] = int(cursor);
    output[row + 1u][1] = dependent_kind(sampled);
    output[row + 2u][0] = int(input[lane][0]);
    output[row + 2u][1] = dependent_kind(dependent_control(input, lane));
}
template __global__ void dependent_rows<int>(const int (*)[3], int (*)[2], unsigned);
template __global__ void dependent_rows<float>(const float [][3], int [][2], unsigned);
