using TemplateRow = int[3];
template<int Tag> __device__ int row_sample(const int values[][3], unsigned row, unsigned col);
template<int Tag> __device__ int row_sample(const int renamed[999][3], unsigned row, unsigned col) {
    return renamed[row][col] + Tag;
}
template<int Tag> __device__ int row_control(const TemplateRow *values, unsigned row, unsigned col) {
    return values[row][col] + Tag;
}
template<int Tag> __device__ unsigned row_width(const int values[][2]) { return 2u; }
template<int Tag> __device__ unsigned row_width(const int values[][3]) { return 3u; }
__device__ unsigned row_next(unsigned &cursor) { return cursor++; }
__global__ void template_fixed_row_parameters(const TemplateRow *input, unsigned *output, unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned base = 4u + lane * 8u;
    output[base] = unsigned(row_sample<7>(input, lane, 2u));
    output[base + 1u] = unsigned(row_control<11>(input, lane, 2u));
    unsigned cursor = lane;
    output[base + 2u] = unsigned(row_sample<3>(input, row_next(cursor), 0u));
    output[base + 3u] = cursor;
    int pairs[1][2] = {{31, 37}};
    output[base + 4u] = row_width<0>(pairs);
    output[base + 5u] = row_width<0>(input);
}
