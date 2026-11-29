using PointerRow = int[3];
__device__ int pointer_assign_local(int *value) { value = {value + 1}; return *value; }
__global__ void pointer_braced_assignment(const PointerRow *input, unsigned *output, unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned seed = unsigned(input[lane][0]), base = 4u + lane * 28u;
    int a[3] = {int(seed), int(seed + 1u), int(seed + 2u)};
    int b[3] = {int(seed + 10u), int(seed + 11u), int(seed + 12u)};
    int *p = a, *q = b;
    p = {}; output[base] = unsigned(p == nullptr);
    p = {0u}; output[base + 1u] = unsigned(p == nullptr);
    p = {nullptr}; output[base + 2u] = unsigned(p == nullptr);
    p = {a,}; int *saved = nullptr; saved = {p}; p = {b};
    output[base + 3u] = unsigned(saved[1]); output[base + 4u] = unsigned(p[1]);
    unsigned order = 0u;
    (order = order * 10u + 1u, p) = {(order = order * 10u + 2u, a + 1)};
    output[base + 5u] = order; output[base + 6u] = unsigned(*p);
    bool flag = (lane & 1u) != 0u;
    (flag ? p : q) = {a + 2};
    int *chosen = flag ? p : q;
    *chosen = int(70u + lane);
    output[base + 7u] = unsigned(*p); output[base + 8u] = unsigned(*q);
    output[base + 9u] = unsigned(a[0]); output[base + 10u] = unsigned(a[1]); output[base + 11u] = unsigned(a[2]);
    output[base + 12u] = unsigned(b[0]); output[base + 13u] = unsigned(b[1]); output[base + 14u] = unsigned(b[2]);
    *(p = {b + 1}) = int(90u + lane);
    output[base + 15u] = unsigned(b[1]); output[base + 16u] = unsigned(*p); output[base + 17u] = unsigned(saved[1]);
    const PointerRow *row = nullptr;
    unsigned cursor = lane;
    row = {input + cursor++};
    output[base + 18u] = unsigned(row[0][2]); output[base + 19u] = cursor;
    const int *readonly = nullptr; readonly = {saved};
    output[base + 20u] = unsigned(*readonly); output[base + 21u] = unsigned(*chosen);
    p = {}; output[base + 22u] = unsigned(p == nullptr);
    output[base + 23u] = unsigned(pointer_assign_local(saved));
    output[base + 24u] = unsigned(*saved);
}
