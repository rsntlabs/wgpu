template<class T> __device__ T multi_sample(const T planes[][2][3], unsigned&);
template<class Element> __device__ Element multi_sample(const Element (*planes)[2][3], unsigned &cursor) {
    planes = planes + cursor++;
    Element value = planes[0][1][2];
    return value;
}
template<class T> __device__ T multi_control(const T planes[][2][3], unsigned lane) { return planes[lane][0][1]; }
template<class T> __device__ int multi_shape(const T (*planes)[2]) { return 1; }
template<class T> __device__ int multi_shape(const T (*planes)[2][3]) { return 2; }
template<class T> __global__ void multi_rows(const T input[][2][3], int output[][2], unsigned count);
template<class Element> __global__ void multi_rows(const Element (*input)[2][3], int (*output)[2], unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned row = 1u + lane * 4u;
    unsigned cursor = lane;
    Element sampled = multi_sample(input, cursor);
    output[row][0] = int(sampled);
    output[row][1] = int(multi_control<Element>(input, lane));
    output[row + 1u][0] = int(cursor);
    output[row + 1u][1] = multi_shape(input);
    output[row + 2u][0] = int(input[lane][0][0]);
    output[row + 2u][1] = multi_shape<Element>(input);
}
template __global__ void multi_rows<int>(const int (*)[2][3], int (*)[2], unsigned);
template __global__ void multi_rows<float>(const float [][2][3], int [][2], unsigned);
