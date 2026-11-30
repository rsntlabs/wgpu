using Scalar = int;

__device__ Scalar sample_value(Scalar value) { return value; }
__device__ Scalar sample_value(float2 value) { return static_cast<Scalar>(value.x + value.y); }

template<class T = int>
__global__ void query_extent_rows(const T (*input)[sizeof(T)/sizeof(Scalar)][alignof(T)/alignof(Scalar)][3],
                                  Scalar (*output)[2], unsigned count);

#define ROW_EXTENTS(X) [sizeof(X)/sizeof(Scalar)][alignof(X)/alignof(Scalar)][3]
template<class Element>
__global__ void query_extent_rows(const Element input[] ROW_EXTENTS(Element), Scalar output[][2], unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned cursor = lane;
    const Element (*row) ROW_EXTENTS(Element) = input + cursor++;
    constexpr unsigned bytes = sizeof(*row);
    constexpr unsigned slice_bytes = sizeof(row[0][0]);
    constexpr unsigned outer = bytes / slice_bytes;
    constexpr unsigned inner = slice_bytes / sizeof(row[0][0][0]);
    unsigned base = 1u + lane * 3u;
    output[base][0] = sample_value(row[0][outer - 1u][inner - 1u][2]);
    output[base][1] = static_cast<Scalar>(cursor);
    output[base + 1u][0] = static_cast<Scalar>(bytes);
    output[base + 1u][1] = static_cast<Scalar>(slice_bytes);
}
template __global__ void query_extent_rows<>(const int (*)[1][1][3], Scalar (*)[2], unsigned);
template __global__ void query_extent_rows<float2>(const float2 [][2][2][3], Scalar [][2], unsigned);
