template<int Bias> __global__ void tile_rows(const int input[][3], int output[][2], unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned row = 1u + lane * 2u;
    output[row][0] = input[lane][2] + Bias;
    output[row][1] = input[lane][0];
}
template __global__ void tile_rows<7>(const int input[][3], int output[][2], unsigned count);
using InputRow = int[3];
using OutputRow = int[2];
template __global__ void tile_rows<11>(const InputRow *input, OutputRow *output, unsigned count);
