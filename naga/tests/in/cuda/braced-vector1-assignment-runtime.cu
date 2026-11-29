__global__ void braced_vector1_assignment(const int1 *input, int1 *output, unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    int1 value = input[lane];
    value = {value.x + 10};
    unsigned base = 1u + lane * 8u;
    output[base] = value;
    value = {};
    output[base + 6u] = value;
    unsigned cursor = 0u;
    output[base + cursor++] = {int(++cursor)};
    uint1 words = {7u};
    words = {};
    uint1 empty_word = words;
    words = {unsigned(input[lane].x)};
    uint1 copy = {0u};
    copy = {words};
    float1 real = {9.0f};
    real = {};
    float1 empty_real = real;
    real = {2.0f};
    float1 copied_real = {0.0f};
    copied_real = {real};
    output[base + 2u] = {int(cursor)};
    output[base + 3u] = {int(empty_word.x) + int(empty_real.x)};
    output[base + 4u] = {int(copy.x)};
    output[base + 5u] = {int(copied_real.x)};
}
