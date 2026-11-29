struct ReturnPair { int x; int y; };
struct ReturnBundle { ReturnPair pair; unsigned values[2]; dim3 shape; };
__device__ ReturnBundle record_return_empty() { return {}; }
__device__ ReturnBundle record_return_partial() { return {{7, 11}, {13}}; }
__device__ unsigned record_return_next(unsigned &counter) { return ++counter; }
__device__ ReturnBundle record_return_selected(unsigned &counter, bool early) {
    if (early) return {{int(record_return_next(counter)), int(record_return_next(counter))},
                       {record_return_next(counter), record_return_next(counter)},
                       dim3{record_return_next(counter), record_return_next(counter)}};
    counter += 3u;
    return {{int(record_return_next(counter)), int(record_return_next(counter))},
            {record_return_next(counter), record_return_next(counter)},
            dim3{record_return_next(counter), record_return_next(counter)}};
}
__device__ ReturnPair record_return_choose(bool flag, ReturnPair a, ReturnPair b) { return {flag ? a : b}; }
template<class T> __device__ T record_return_copy(T value) { return {value}; }
__global__ void record_braced_return(const ReturnPair *input, ReturnBundle *output, unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned base = 1u + lane * 6u;
    output[base] = record_return_empty();
    output[base + 1u] = record_return_partial();
    unsigned counter = 0u;
    output[base + 2u] = record_return_selected(counter, (lane & 1u) != 0u);
    ReturnPair selected = record_return_choose((lane & 1u) != 0u, input[lane], ReturnPair{71, 73});
    ReturnBundle original{selected, {17u, 19u}, dim3(23u, 29u, 31u)};
    output[base + 4u] = record_return_copy(original);
    ReturnBundle metadata{{int(counter), 41}, {43u, 47u}, dim3(53u, 59u, 61u)};
    output[base + 5u] = metadata;
}
