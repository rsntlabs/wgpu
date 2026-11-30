constexpr auto Padding = 2;
constexpr bool Enabled = true;
constexpr unsigned Fallback = 1u;

template<class T = int, int N = 0>
__global__ void global_extent_rows(const T (*input)[N + Padding][Enabled && N > 0 ? N + Fallback : Fallback][3],
                                   T (*output)[2], unsigned count);

#define ROW_EXTENTS(X) [X + Padding][Enabled && X > 0 ? X + Fallback : Fallback][3]
template<class U, int Width>
__global__ void global_extent_rows(const U input[] ROW_EXTENTS(Width), U output[][2], unsigned count) {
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
template __global__ void global_extent_rows<>(const int (*)[2][1][3], int (*)[2], unsigned);
template __global__ void global_extent_rows<float,3>(const float [][5][4][3], float [][2], unsigned);
