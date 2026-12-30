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

int cached_type(
    int value_1
) {
    int next = as_type<int>(as_type<uint>(value_1) + as_type<uint>(1));
    int result = as_type<int>(as_type<uint>(next) * as_type<uint>(2));
    return result;
}

int pair_add(
    int left,
    int right
) {
    return as_type<int>(as_type<uint>(left) + as_type<uint>(right));
}
int naga_f2i32(float value) {
    return static_cast<int>(metal::clamp(value, -2147483600.0, 2147483500.0));
}

uint naga_mod(uint lhs, uint rhs) {
    return lhs % metal::select(rhs, 1u, rhs == 0u);
}


struct local_declaratorsInput {
};
kernel void local_declarators(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_1& out [[user(fake0)]]
, device type_1 const& input [[user(fake0)]]
, constant type_3& n [[user(fake0)]]
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    uint base = {};
    int value = {};
    int first = {};
    int second = {};
    int third = {};
    int omitted = {};
    int initialized = {};
    int final = {};
    int fixed = {};
    int fixed_next = {};
    int alias_first = {};
    int alias_next = {};
    bool positive = {};
    bool same = {};
    bool local = {};
    float low = {};
    float high = {};
    uint start = {};
    uint finish = {};
    int outside = {};
    int outside_1 = {};
    int derived = {};
    int total = {};
    int iteration = {};
    int seed = {};
    int term = {};
    int copied = {};
    int from_call = {};
    int from_prior = {};
    uint n_1 = n.value;
    uint i = (blockIdx.x * 64u) + threadIdx.x;
    if (i < n_1) {
        base = i * 12u;
        int _e16 = input[i];
        value = _e16;
        int _e18 = value;
        value = as_type<int>(as_type<uint>(_e18) + as_type<uint>(1));
        first = _e18;
        int _e22 = value;
        value = as_type<int>(as_type<uint>(_e22) + as_type<uint>(1));
        second = _e22;
        int _e26 = value;
        third = _e26;
        int _e28 = first;
        int _e31 = second;
        int _e35 = third;
        uint _e37 = base;
        out[_e37] = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e28) * as_type<uint>(100))) + as_type<uint>(as_type<int>(as_type<uint>(_e31) * as_type<uint>(10))))) + as_type<uint>(_e35));
        int _e40 = value;
        uint _e41 = base;
        out[static_cast<uint>(_e41 + 1u)] = _e40;
        int _e46 = value;
        initialized = as_type<int>(as_type<uint>(_e46) + as_type<uint>(3));
        int _e50 = initialized;
        omitted = as_type<int>(as_type<uint>(_e50) + as_type<uint>(2));
        int _e54 = omitted;
        int _e55 = initialized;
        final = as_type<int>(as_type<uint>(_e54) + as_type<uint>(_e55));
        int _e58 = final;
        uint _e59 = base;
        out[static_cast<uint>(_e59 + 2u)] = _e58;
        int _e64 = value;
        fixed = as_type<int>(as_type<uint>(_e64) + as_type<uint>(1));
        int _e68 = fixed;
        fixed_next = as_type<int>(as_type<uint>(_e68) + as_type<uint>(2));
        int _e72 = fixed_next;
        uint _e73 = base;
        out[static_cast<uint>(_e73 + 3u)] = _e72;
        int _e78 = value;
        alias_first = as_type<int>(as_type<uint>(_e78) + as_type<uint>(4));
        int _e82 = alias_first;
        alias_next = as_type<int>(as_type<uint>(_e82) + as_type<uint>(1));
        int _e86 = alias_next;
        uint _e87 = base;
        out[static_cast<uint>(_e87 + 4u)] = _e86;
        int _e92 = value;
        positive = _e92 > 0;
        bool _e96 = positive;
        local = _e96;
        if (_e96) {
            int _e99 = input[i];
            int _e102 = value;
            local = _e102 == as_type<int>(as_type<uint>(_e99) + as_type<uint>(2));
        }
        bool _e104 = local;
        same = _e104;
        bool _e106 = same;
        uint _e107 = base;
        out[static_cast<uint>(_e107 + 5u)] = static_cast<int>(_e106);
        int _e113 = value;
        low = static_cast<float>(_e113) * 0.5;
        float _e118 = low;
        high = _e118 + 1.5;
        float _e122 = high;
        uint _e126 = base;
        out[static_cast<uint>(_e126 + 6u)] = naga_f2i32(_e122 * 2.0);
        start = naga_mod(i, 5u);
        uint _e134 = start;
        finish = _e134 + 3u;
        uint _e138 = finish;
        uint _e139 = base;
        out[static_cast<uint>(_e139 + 7u)] = static_cast<int>(_e138);
        int _e145 = value;
        int _e146 = cached_type(_e145);
        uint _e147 = base;
        out[static_cast<uint>(_e147 + 8u)] = _e146;
        int _e152 = value;
        outside = _e152;
        {
            int _e154 = value;
            outside_1 = as_type<int>(as_type<uint>(_e154) + as_type<uint>(5));
            int _e158 = outside_1;
            derived = as_type<int>(as_type<uint>(_e158) + as_type<uint>(2));
            int _e162 = derived;
            uint _e163 = base;
            out[static_cast<uint>(_e163 + 9u)] = _e162;
        }
        total = 0;
        {
            iteration = 0;
            int _e172 = value;
            seed = _e172;
            uint2 loop_bound = uint2(4294967295u);
            bool loop_init = true;
            while(true) {
                if (metal::all(loop_bound == uint2(0u))) { break; }
                loop_bound -= uint2(loop_bound.y == 0u, 1u);
                if (!loop_init) {
                    int _e189 = iteration;
                    iteration = as_type<int>(as_type<uint>(_e189) + as_type<uint>(1));
                }
                loop_init = false;
                int _e174 = iteration;
                if (_e174 < 4) {
                } else {
                    break;
                }
                int _e177 = iteration;
                if (_e177 == 1) {
                    continue;
                }
                int _e180 = seed;
                int _e181 = iteration;
                term = as_type<int>(as_type<uint>(_e180) + as_type<uint>(_e181));
                int _e184 = term;
                copied = _e184;
                int _e186 = copied;
                int _e187 = total;
                total = as_type<int>(as_type<uint>(_e187) + as_type<uint>(_e186));
            }
        }
        int _e192 = total;
        uint _e193 = base;
        out[static_cast<uint>(_e193 + 10u)] = _e192;
        int _e198 = value;
        int _e200 = pair_add(_e198, 2);
        from_call = _e200;
        int _e202 = from_call;
        int _e204 = pair_add(_e202, 3);
        from_prior = _e204;
        int _e206 = from_prior;
        int _e207 = outside;
        uint _e209 = base;
        out[static_cast<uint>(_e209 + 11u)] = as_type<int>(as_type<uint>(_e206) + as_type<uint>(_e207));
    }
}
