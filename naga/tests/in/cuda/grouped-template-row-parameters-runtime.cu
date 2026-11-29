using GroupedTemplateInputRow = int[3];
using GroupedTemplateOutputRow = int[2];
template<int Bias> __device__ int grouped_sample(const int (*)[3], unsigned&);
template<int Bias> __device__ int grouped_sample(const int (*rows)[3], unsigned &cursor) {
    return rows[cursor++][2] + Bias;
}
template<int Bias> __device__ int alias_sample(const GroupedTemplateInputRow *rows, unsigned lane) {
    return rows[lane][1] + Bias;
}
template<int Bias> __global__ void grouped_template_rows(const int (*input)[3], int (*output)[2], unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned row = 1u + lane * 3u;
    unsigned cursor = lane;
    output[row][0] = grouped_sample<Bias>(input, cursor);
    output[row][1] = alias_sample<Bias>(input, lane);
    output[row + 1u][0] = input[lane][0];
    output[row + 1u][1] = int(cursor);
}
template __global__ void grouped_template_rows<7>(const int (*)[3], int (*)[2], unsigned);
template __global__ void grouped_template_rows<11>(const GroupedTemplateInputRow *, GroupedTemplateOutputRow *, unsigned);
