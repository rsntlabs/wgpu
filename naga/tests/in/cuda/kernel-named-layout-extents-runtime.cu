using Scalar = int;
struct Pair { int x; int y; };
using RowAlias = Pair[2];
using Vector = float4;

template<class T = int, int N = 0>
__global__ void named_layout_rows(const T (*input)[N + sizeof(RowAlias) / sizeof(Scalar)]
                                               [N + alignof(float4) / alignof(Pair) - sizeof(dim3) / sizeof(Scalar)][3],
                                 T (*output)[2], unsigned count);

#define ROW_EXTENTS(X) [X + sizeof(RowAlias) / sizeof(Scalar)][X + alignof(Vector) / alignof(Pair) - sizeof(dim3) / sizeof(Scalar)][3]
template<class U, int Width>
__global__ void named_layout_rows(const U input[] ROW_EXTENTS(Width), U output[][2], unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned cursor = lane;
    const U (*row) ROW_EXTENTS(Width) = input + cursor++;
    constexpr unsigned bytes = sizeof(*row);
    constexpr unsigned slice_bytes = sizeof(row[0][0]);
    constexpr unsigned outer = bytes / slice_bytes;
    constexpr unsigned inner = slice_bytes / sizeof(row[0][0][0]);
    unsigned base = 1u + lane * 3u;
    output[base][0] = row[0][outer - 1u][inner - 1u][2];
    output[base][1] = static_cast<U>(cursor);
    output[base + 1u][0] = static_cast<U>(bytes);
    output[base + 1u][1] = static_cast<U>(slice_bytes);
}
template __global__ void named_layout_rows<>(const int (*)[4][1][3], int (*)[2], unsigned);
template __global__ void named_layout_rows<float,2>(const float [][6][3][3], float [][2], unsigned);
