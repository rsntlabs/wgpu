using AssignNull = decltype(nullptr);
__device__ AssignNull null_assign_next(unsigned &counter) { ++counter; return nullptr; }
__device__ void null_assign_reset(AssignNull &value, unsigned &counter) { value = {null_assign_next(counter)}; }
template<class T> __device__ void null_assign_copy(T &value, T replacement) { value = {replacement}; }
__global__ void nullptr_braced_assignment(const unsigned *input, unsigned *output, unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned base = 4u + lane * 20u;
    AssignNull a = nullptr, b = nullptr;
    a = {}; output[base] = unsigned(a == nullptr);
    a = {0u}; output[base + 1u] = unsigned(a == nullptr);
    b = {0LL}; output[base + 2u] = unsigned(b == nullptr);
    b = {a,}; output[base + 3u] = unsigned(b == nullptr);
    unsigned order = 0u, counter = 0u, left_hits = 0u, right_hits = 0u;
    bool flag = (input[lane] & 1u) != 0u;
    (order = order * 10u + 1u, (flag ? ++left_hits : ++right_hits), a) =
        {(order = order * 10u + 2u, flag = !flag, null_assign_next(counter))};
    output[base + 4u] = order;
    output[base + 5u] = counter;
    output[base + 6u] = left_hits;
    output[base + 7u] = right_hits;
    output[base + 8u] = unsigned(flag);
    (flag ? a : b) = {0u};
    AssignNull &held = (a = b = {0});
    held = {nullptr}; output[base + 9u] = unsigned(held == nullptr);
    null_assign_reset(a, counter);
    output[base + 10u] = counter;
    output[base + 11u] = unsigned(a == nullptr);
    null_assign_copy(b, a);
    output[base + 12u] = unsigned(b == nullptr);
    (void)(a = {null_assign_next(counter)});
    output[base + 13u] = counter;
    output[base + 14u] = unsigned(a == nullptr);
}
