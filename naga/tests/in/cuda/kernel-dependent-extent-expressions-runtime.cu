template<class T = int, int N = 3, int M = 2>
__global__ void extent_expr_rows(const T (*input)[(N+1)*M][N-M][3], T (*output)[2], unsigned count);

#define ROW_EXTENTS(X,Y) [((X+0x1)*(Y))][((X)-(Y))][3]
template<class U, int Width, int Height>
__global__ void extent_expr_rows(const U input[] ROW_EXTENTS(Width,Height), U output[][2], unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned cursor = lane;
    const U (*row) ROW_EXTENTS(Width,Height) = input + cursor++;
    unsigned base = 1u + lane * 3u;
    constexpr unsigned bytes = sizeof(*row);
    constexpr unsigned slice_bytes = sizeof(row[0][0]);
    output[base][0] = row[0][(Width+1)*Height-1][Width-Height-1][2];
    output[base][1] = static_cast<U>(cursor);
    output[base + 1u][0] = static_cast<U>(bytes);
    output[base + 1u][1] = static_cast<U>(slice_bytes);
}
template __global__ void extent_expr_rows<>(const int (*)[8][1][3], int (*)[2], unsigned);
template __global__ void extent_expr_rows<float,4,1>(const float [][5][3][3], float [][2], unsigned);
