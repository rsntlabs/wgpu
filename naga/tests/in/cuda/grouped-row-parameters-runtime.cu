using GroupedParamRow = int[3];
__device__ int parameter_sample(const int (*)[3], unsigned);
__device__ int parameter_sample(const int (*renamed)[3], unsigned row) { return renamed[row][2]; }
__device__ int parameter_control(const GroupedParamRow *rows, unsigned row) { return rows[row][1]; }
__device__ int parameter_next(const int (*rows)[3], unsigned &cursor) {
    rows = rows + cursor++;
    return rows[0][0];
}
__device__ int parameter_write(int (*const rows)[3], int value) { rows[0][1] = value; return rows[0][1]; }
__global__ void grouped_row_parameters_runtime(const int (*input)[3], int (*output)[2], unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned base = 1u + lane * 4u;
    output[base][0] = parameter_sample(input, lane);
    output[base][1] = parameter_control(input, lane);
    unsigned cursor = lane;
    output[base + 1u][0] = parameter_next(input, cursor);
    output[base + 1u][1] = int(cursor);
    int local[1][3] = {{31, 37, 41}};
    output[base + 2u][0] = parameter_write(local, int(70u + lane));
    output[base + 2u][1] = input[lane][0];
}
