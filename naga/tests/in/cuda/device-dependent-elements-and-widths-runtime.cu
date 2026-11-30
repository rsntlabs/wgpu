template<class T, int Width = 7> __device__ T typed_last(const T rows[][Width], unsigned&);
template<class Element, int Extent> __device__ Element typed_last(const Element (*rows)[Extent], unsigned &counter) {
    ++counter;
    return rows[0][Extent - 1];
}
template<int Width, class T> __device__ T typed_first(const T rows[][Width]) { return rows[0][0]; }
template<class T, int Width> __device__ int typed_kind(const T (*rows)[Width]) { return Width; }
template<int Width> __device__ int typed_kind(const int (*rows)[Width]) { return 30 + Width; }
template<class T, int Width> __global__ void device_typed_bound_rows(const T (*input)[Width], int (*output)[2], unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned cursor = lane, counter = 0u;
    T last = typed_last(input + cursor++, counter);
    (void)typed_last<T>(input + lane, counter);
    unsigned base = 1u + lane * 4u;
    constexpr unsigned bytes = sizeof(*input);
    output[base][0] = int(last);
    output[base][1] = int(typed_first<Width>(input + lane));
    output[base + 1u][0] = int(cursor);
    output[base + 1u][1] = int(counter);
    output[base + 2u][0] = typed_kind(input);
    output[base + 2u][1] = int(bytes);
}
template __global__ void device_typed_bound_rows<int,3>(const int (*)[3], int (*)[2], unsigned);
template __global__ void device_typed_bound_rows<float,4>(const float [][4], int [][2], unsigned);
