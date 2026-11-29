struct AssignPair { int x; int y; };
struct AssignBundle { AssignPair pair; unsigned values[2]; dim3 shape; };
__device__ int record_assign_next(unsigned &counter) { return int(++counter); }
__global__ void record_braced_assignment(const AssignPair *input, AssignBundle *output, unsigned count) {
    unsigned lane = blockIdx.x * blockDim.x + threadIdx.x;
    if (lane >= count) return;
    unsigned base = 1u + lane * 8u;
    AssignBundle value{{9, 8}, {7u, 6u}, dim3(5u, 4u, 3u)};
    value = {}; output[base] = value;
    value = {{7, 11}, {13u}}; output[base + 1u] = value;
    AssignPair target = input[lane];
    AssignPair snapshot = (target = {target.y, target.x});
    target.x = 99;
    value = {snapshot, {unsigned(target.x), unsigned(target.y)}, dim3(17u, 19u, 23u)};
    output[base + 3u] = value;
    AssignPair pairs[3] = {{31, 37}, {41, 43}, {47, 53}};
    unsigned cursor = 0u, counter = 0u;
    pairs[cursor++] = {(cursor = 1u, record_assign_next(counter)), record_assign_next(counter)};
    value = {pairs[0], {unsigned(pairs[1].x), unsigned(pairs[1].y)}, dim3(cursor, counter, unsigned(pairs[2].x))};
    output[base + 4u] = value;
    AssignPair a{3, 7}, b{11, 13};
    AssignPair &held = (a = b = {17, 19}); held.x = 23;
    ((lane & 1u) != 0u ? a : b) = {29, 31};
    value = {a, {unsigned(b.x), unsigned(b.y)}, dim3(1u, 1u, 1u)};
    output[base + 5u] = value;
    AssignBundle copied{};
    copied = {value};
    value.pair.x = 101;
    output[base + 6u] = copied;
}
