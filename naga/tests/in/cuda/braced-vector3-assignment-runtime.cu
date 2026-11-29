__global__ void braced_vector3_assignment(const int3 *input, int3 *output, unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    int3 value = input[lane];
    value = {value.z, value.x, value.y};
    unsigned base = 1u + lane * 6u;
    output[base] = value;
    int seed = input[lane].x;
    value = {seed + 30,};
    output[base + 1u] = value;
    unsigned cursor = 0u;
    output[base + cursor++] = {int(++cursor), int(++cursor), int(++cursor)};
    uint3 words = {9u, 8u, 7u};
    words = {unsigned(seed), unsigned(seed) + 1u, unsigned(seed) + 2u};
    float3 floats = {9.0f, 8.0f, 7.0f};
    floats = {};
    float3 empty = floats;
    floats = {1.0f, 2.0f};
    output[base + 4u] = {int(cursor), int(words.z), int(floats.z + empty.x + empty.y + empty.z)};
}
