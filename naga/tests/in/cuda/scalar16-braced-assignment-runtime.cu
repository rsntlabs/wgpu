__global__ void scalar16_braced_assignment(const short *input, short *output,
                                         unsigned *observations, unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned base = 2u + lane * 8u;
    short value = 9;
    value = {-32768};
    output[base] = value;
    value = {32767,};
    output[base + 1u] = value;
    value = {};
    output[base + 2u] = value;
    short values[3] = {9, 8, 7};
    unsigned cursor = 0u;
    values[cursor++] = {short(++cursor)};
    output[base + 3u] = values[1];
    value = {input[lane]};
    output[base + 4u] = value;
    unsigned short word = 7;
    word = {65535};
    unsigned offset = 4u + lane * 8u;
    observations[offset] = word;
    word = {32768,};
    observations[offset + 1u] = word;
    word = {};
    observations[offset + 2u] = word;
    observations[offset + 3u] = cursor;
    observations[offset + 4u] = unsigned(values[0]);
    observations[offset + 5u] = unsigned(values[2]);
}
