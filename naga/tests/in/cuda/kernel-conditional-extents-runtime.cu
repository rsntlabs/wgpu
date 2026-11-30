template<class T = int, int N = 0>
__global__ void conditional_extent_rows(const T (*input)[N==0?4:8/N][N!=0&&8/N>=2?3:2][3],
                                        T (*output)[2], unsigned count);

#define ROW_EXTENTS(X) [((X)==0 ? 0x4 : 0x8/(X))][((X)!=0 && 0x8/(X)>=2) ? 3 : 2][3]
template<class U, int Width>
__global__ void conditional_extent_rows(const U input[] ROW_EXTENTS(Width), U output[][2], unsigned count) {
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
template __global__ void conditional_extent_rows<>(const int (*)[4][2][3], int (*)[2], unsigned);
template __global__ void conditional_extent_rows<float,4>(const float [][2][3][3], float [][2], unsigned);
