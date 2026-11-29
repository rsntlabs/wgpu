using GroupedInputRow = int[3];
__global__ void grouped_row_pointers_runtime(const GroupedInputRow *input, unsigned *output, unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    const int (*readonly)[3] = input + lane;
    int seed = readonly[0][0];
    int a[2][3] = {{seed, seed + 1, seed + 2}, {seed + 3, seed + 4, seed + 5}};
    int b[2][3] = {{seed + 10, seed + 11, seed + 12}, {seed + 13, seed + 14, seed + 15}};
    int (*row)[3] = a;
    int (*saved)[3] = row;
    row = b;
    unsigned base = 4u + lane * 16u;
    output[base] = unsigned(saved[1][2]);
    output[base + 1u] = unsigned(row[1][2]);
    unsigned cursor = 0u;
    row = a + cursor++;
    output[base + 2u] = unsigned(row[0][2]);
    output[base + 3u] = cursor;
    row++;
    output[base + 4u] = unsigned(row[0][0]);
    int (*chosen)[3] = (lane & 1u) != 0u ? a : b;
    (*chosen)[1] = int(70u + lane);
    output[base + 5u] = unsigned(a[0][1]);
    output[base + 6u] = unsigned(b[0][1]);
    output[base + 7u] = unsigned(readonly[0][2]);
    row = nullptr;
    output[base + 8u] = unsigned(row == nullptr);
    output[base + 9u] = unsigned(saved[0][0]);
}
