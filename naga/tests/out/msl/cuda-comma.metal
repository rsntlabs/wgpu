// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef int type_1[1];
struct type_3 {
    uint value;
    char _pad1[12];
};

void consume(
    int value_1
) {
    if (value_1 < 0) {
        return;
    } else {
        return;
    }
}

int pair_add(
    int left_1,
    int right_1
) {
    return as_type<int>(as_type<uint>(left_1) + as_type<uint>(right_1));
}
uint naga_mod(uint lhs, uint rhs) {
    return lhs % metal::select(rhs, 1u, rhs == 0u);
}


struct commaInput {
};
kernel void comma(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1& out [[user(fake0)]]
, device type_1 const& input [[user(fake0)]]
, constant type_3& n [[user(fake0)]]
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    uint base = {};
    int value = {};
    bool choose = {};
    int x = {};
    int sequenced = {};
    int target = {};
    int rhs = {};
    int middle = {};
    int selected = {};
    int local = {};
    int left = {};
    int right = {};
    int identity = {};
    uint position = {};
    int effect = {};
    int total = {};
    int iteration = {};
    int current = {};
    int ticks = {};
    int passes = {};
    int argument = {};
    int first = {};
    int second = {};
    uint n_1 = n.value;
    uint i = (blockIdx.x * 64u) + threadIdx.x;
    if (i < n_1) {
        base = i * 12u;
        int _e16 = input[i];
        value = _e16;
        choose = naga_mod(i, 2u) == 0u;
        int _e23 = value;
        x = _e23;
        int _e25 = x;
        x = as_type<int>(as_type<uint>(_e25) + as_type<uint>(2));
        int _e28 = x;
        x = as_type<int>(as_type<uint>(_e28) * as_type<uint>(3));
        int _e31 = x;
        sequenced = as_type<int>(as_type<uint>(_e31) - as_type<uint>(1));
        int _e35 = sequenced;
        uint _e36 = base;
        out[_e36] = _e35;
        int _e39 = x;
        uint _e40 = base;
        out[static_cast<uint>(_e40 + 1u)] = _e39;
        target = 0;
        int _e47 = value;
        target = _e47;
        int _e48 = target;
        target = as_type<int>(as_type<uint>(_e48) + as_type<uint>(4));
        int _e51 = target;
        uint _e52 = base;
        out[static_cast<uint>(_e52 + 2u)] = _e51;
        int _e57 = value;
        target = as_type<int>(as_type<uint>(_e57) + as_type<uint>(1));
        int _e60 = target;
        rhs = as_type<int>(as_type<uint>(_e60) + as_type<uint>(3));
        int _e64 = rhs;
        int _e67 = target;
        uint _e69 = base;
        out[static_cast<uint>(_e69 + 3u)] = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e64) * as_type<uint>(10))) + as_type<uint>(_e67));
        middle = 0;
        bool _e76 = choose;
        if (_e76) {
            int _e77 = value;
            middle = as_type<int>(as_type<uint>(_e77) + as_type<uint>(2));
            int _e80 = middle;
            local = as_type<int>(as_type<uint>(_e80) + as_type<uint>(3));
        } else {
            int _e84 = value;
            local = as_type<int>(as_type<uint>(_e84) - as_type<uint>(2));
        }
        int _e89 = local;
        selected = _e89;
        int _e91 = selected;
        int _e94 = middle;
        uint _e96 = base;
        out[static_cast<uint>(_e96 + 4u)] = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e91) * as_type<uint>(10))) + as_type<uint>(_e94));
        int _e101 = value;
        left = _e101;
        int _e103 = value;
        right = as_type<int>(as_type<uint>(_e103) + as_type<uint>(10));
        int _e107 = value;
        consume(_e107);
        bool _e108 = choose;
        if (_e108) {
            int _e109 = left;
            left = as_type<int>(as_type<uint>(_e109) + as_type<uint>(3));
        } else {
            int _e112 = right;
            right = as_type<int>(as_type<uint>(_e112) + as_type<uint>(3));
        }
        int _e115 = left;
        int _e118 = right;
        uint _e120 = base;
        out[static_cast<uint>(_e120 + 5u)] = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e115) * as_type<uint>(100))) + as_type<uint>(_e118));
        int _e125 = value;
        identity = _e125;
        int _e127 = identity;
        identity = as_type<int>(as_type<uint>(_e127) + as_type<uint>(1));
        consume(_e127);
        int _e130 = identity;
        identity = as_type<int>(as_type<uint>(_e130) + as_type<uint>(1));
        int _e133 = identity;
        uint _e134 = base;
        out[static_cast<uint>(_e134 + 6u)] = _e133;
        uint _e139 = base;
        position = _e139 + 4u;
        uint _e143 = position;
        position = _e143 + 2u;
        int _e146 = value;
        uint _e151 = position;
        position = _e151 + static_cast<uint>(1);
        uint _e155 = position;
        out[_e155] = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e146) * as_type<uint>(2))) + as_type<uint>(2));
        int _e157 = value;
        effect = _e157;
        int _e159 = effect;
        effect = as_type<int>(as_type<uint>(_e159) + as_type<uint>(1));
        consume(_e159);
        int _e162 = effect;
        effect = as_type<int>(as_type<uint>(_e162) + as_type<uint>(1));
        consume(_e162);
        int _e165 = effect;
        effect = as_type<int>(as_type<uint>(_e165) + as_type<uint>(1));
        consume(_e165);
        int _e168 = effect;
        effect = as_type<int>(as_type<uint>(_e168) + as_type<uint>(1));
        consume(_e168);
        int _e171 = effect;
        uint _e172 = base;
        out[static_cast<uint>(_e172 + 8u)] = _e171;
        total = 0;
        {
            iteration = 0;
            int _e181 = value;
            current = _e181;
            uint2 loop_bound = uint2(4294967295u);
            bool loop_init = true;
            while(true) {
                if (metal::all(loop_bound == uint2(0u))) { break; }
                loop_bound -= uint2(loop_bound.y == 0u, 1u);
                if (!loop_init) {
                    int _e192 = iteration;
                    iteration = as_type<int>(as_type<uint>(_e192) + as_type<uint>(1));
                    int _e195 = current;
                    current = as_type<int>(as_type<uint>(_e195) + as_type<uint>(2));
                }
                loop_init = false;
                int _e183 = iteration;
                if (_e183 < 4) {
                } else {
                    break;
                }
                int _e186 = iteration;
                if (_e186 != 1) {
                    int _e189 = current;
                    int _e190 = total;
                    total = as_type<int>(as_type<uint>(_e190) + as_type<uint>(_e189));
                } else {
                    continue;
                }
            }
        }
        int _e198 = total;
        uint _e199 = base;
        out[static_cast<uint>(_e199 + 9u)] = _e198;
        int _e204 = value;
        ticks = _e204;
        passes = 0;
        {
            int _e208 = value;
            ticks = as_type<int>(as_type<uint>(_e208) + as_type<uint>(1));
            passes = 0;
            uint2 loop_bound_1 = uint2(4294967295u);
            bool loop_init_1 = true;
            while(true) {
                if (metal::all(loop_bound_1 == uint2(0u))) { break; }
                loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
                if (!loop_init_1) {
                    int _e218 = ticks;
                    ticks = as_type<int>(as_type<uint>(_e218) + as_type<uint>(2));
                }
                loop_init_1 = false;
                int _e212 = passes;
                passes = as_type<int>(as_type<uint>(_e212) + as_type<uint>(1));
                int _e215 = passes;
                if (_e215 < 4) {
                } else {
                    break;
                }
            }
        }
        int _e221 = ticks;
        int _e224 = passes;
        uint _e226 = base;
        out[static_cast<uint>(_e226 + 10u)] = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e221) * as_type<uint>(10))) + as_type<uint>(_e224));
        int _e231 = value;
        argument = _e231;
        int _e233 = argument;
        argument = as_type<int>(as_type<uint>(_e233) + as_type<uint>(1));
        int _e236 = argument;
        int _e238 = pair_add(_e236, 2);
        first = _e238;
        int _e240 = first;
        int _e242 = pair_add(_e240, 3);
        second = _e242;
        int _e244 = second;
        int _e247 = argument;
        uint _e249 = base;
        out[static_cast<uint>(_e249 + 11u)] = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e244) * as_type<uint>(10))) + as_type<uint>(_e247));
    }
}
