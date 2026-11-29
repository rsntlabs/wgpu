__device__ unsigned gnu_const_kind(int &value) { return 1u; }
__device__ unsigned gnu_const_kind(__const__ int &value) { return 2u; }
__device__ int gnu_const_read(__const int *value) { return value[0]; }
__device__ int ordinary_const_read(const int *value) { return value[0]; }
template<class T> __device__ T gnu_const_copy(__const__ T value) { return value; }
__global__ void gnu_const_runtime(__const__ int *input, unsigned *output, unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    __const int frozen = input[lane];
    int value = frozen;
    int * __const__ fixed = &value;
    __const__ int *alias = input + lane;
    unsigned base = 4u + lane * 12u;
    output[base] = unsigned(gnu_const_read(alias));
    output[base + 1u] = gnu_const_kind(value);
    output[base + 2u] = gnu_const_kind(frozen);
    *fixed += 1;
    output[base + 3u] = unsigned(value);
    output[base + 4u] = unsigned(gnu_const_copy(frozen));
    output[base + 5u] = unsigned(ordinary_const_read(input + lane));
}
