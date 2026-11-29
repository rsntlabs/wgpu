__global__ void conditional_array_runtime(const unsigned *input, unsigned *output, unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    bool seed = (input[lane] & 1u) != 0u;
    bool flag = seed;
    unsigned a[4] = {10u, 11u, 12u, 13u};
    unsigned b[4] = {20u, 21u, 22u, 23u};
    unsigned c = 0u;
    unsigned got = (flag ? (++c, a) : (c += 2u, b))[c++];
    unsigned base = 4u + lane * 20u;
    output[base] = got;
    output[base + 1u] = c;

    unsigned i = 0u;
    auto &held = (flag ? a : b)[i++];
    output[base + 17u] = i;
    flag = !flag;
    i = 3u;
    held = 70u + lane;
    output[base + 2u] = a[0];
    output[base + 3u] = b[0];
    output[base + 4u] = i;

    flag = seed;
    unsigned next = 1u;
    (flag ? a : b)[(flag = !flag, next++)] += 5u;
    output[base + 18u] = next;
    output[base + 5u] = unsigned(flag);
    output[base + 6u] = a[1];
    output[base + 7u] = b[1];

    flag = seed;
    c = 0u;
    (flag ? (++c, a) : (c += 2u, b))[c++] = 90u + lane;
    output[base + 8u] = c;
    output[base + 9u] = a[0];
    output[base + 10u] = a[1];
    output[base + 11u] = a[2];
    output[base + 12u] = a[3];
    output[base + 13u] = b[0];
    output[base + 14u] = b[1];
    output[base + 15u] = b[2];
    output[base + 16u] = b[3];
}
