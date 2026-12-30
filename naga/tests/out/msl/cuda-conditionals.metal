// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
    uint size2;
};

typedef int type_1[1];
struct type_3 {
    uint value;
    char _pad1[12];
};
struct type_4 {
    int inner[64];
};

int shifted(
    int value_1
) {
    return as_type<int>(as_type<uint>(value_1) + as_type<uint>(10));
}

void discard(
    int value_2
) {
    int value_3 = {};
    value_3 = value_2;
    int _e3 = value_3;
    value_3 = as_type<int>(as_type<uint>(_e3) + as_type<uint>(1));
    return;
}

int pair(
    int x,
    int y
) {
    return as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(x) * as_type<uint>(10))) + as_type<uint>(y));
}
uint naga_mod(uint lhs, uint rhs) {
    return lhs % metal::select(rhs, 1u, rhs == 0u);
}

int naga_f2i32(float value) {
    return static_cast<int>(metal::clamp(value, -2147483600.0, 2147483500.0));
}

int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}


struct conditionalsInput {
};
kernel void conditionals(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, uint __local_invocation_index [[thread_index_in_threadgroup]]
, device type_1& out [[user(fake0)]]
, device type_1 const& input_a [[user(fake0)]]
, device type_1 const& input_b [[user(fake0)]]
, constant type_3& n [[user(fake0)]]
, threadgroup type_4& shared_values
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    if (__local_invocation_index == 0u) {
        shared_values = {};
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint base = {};
    bool choose_a = {};
    int local = {};
    int a = {};
    int b = {};
    int local_1 = {};
    int index_a = {};
    int index_b = {};
    uint local_2 = {};
    uint local_3 = {};
    int local_4 = {};
    int local_5 = {};
    int c = {};
    int local_6 = {};
    int condition = {};
    uint lane = {};
    int local_value = {};
    float local_7 = {};
    uint local_8 = {};
    bool local_9 = {};
    int local_10 = {};
    uint local_11 = {};
    int shift_value = {};
    int local_12 = {};
    int value = {};
    int other = {};
    int local_13 = {};
    int count = {};
    int left = {};
    int right = {};
    uint n_1 = n.value;
    uint i = (blockIdx.x * 64u) + threadIdx.x;
    if (i < n_1) {
        base = i * 25u;
        choose_a = naga_mod(i, 2u) == 0u;
        bool _e19 = choose_a;
        if (_e19) {
            int _e22 = input_a[i];
            local = _e22;
        } else {
            int _e26 = input_b[i];
            local = _e26;
        }
        int _e29 = local;
        uint _e30 = base;
        out[_e30] = _e29;
        a = 3;
        b = 5;
        bool _e37 = choose_a;
        if (_e37) {
            int _e38 = a;
            a = as_type<int>(as_type<uint>(_e38) + as_type<uint>(1));
            int _e41 = shifted(_e38);
            local_1 = _e41;
        } else {
            int _e43 = b;
            b = as_type<int>(as_type<uint>(_e43) + as_type<uint>(1));
            int _e46 = shifted(_e43);
            local_1 = _e46;
        }
        int _e49 = local_1;
        uint _e50 = base;
        out[static_cast<uint>(_e50 + 1u)] = _e49;
        int _e55 = a;
        int _e58 = b;
        uint _e60 = base;
        out[static_cast<uint>(_e60 + 2u)] = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e55) * as_type<uint>(10))) + as_type<uint>(_e58));
        bool _e65 = choose_a;
        if (_e65) {
            int _e66 = a;
            a = as_type<int>(as_type<uint>(_e66) + as_type<uint>(1));
            discard(_e66);
        } else {
            int _e69 = b;
            b = as_type<int>(as_type<uint>(_e69) + as_type<uint>(1));
            discard(_e69);
        }
        int _e72 = a;
        int _e75 = b;
        uint _e77 = base;
        out[static_cast<uint>(_e77 + 3u)] = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e72) * as_type<uint>(10))) + as_type<uint>(_e75));
        index_a = 0;
        index_b = 0;
        bool _e86 = choose_a;
        if (_e86) {
            int _e87 = index_a;
            index_a = as_type<int>(as_type<uint>(_e87) + as_type<uint>(1));
            local_2 = static_cast<uint>(_e87);
        } else {
            int _e92 = index_b;
            index_b = as_type<int>(as_type<uint>(_e92) + as_type<uint>(1));
            local_3 = static_cast<uint>(_e92);
        }
        int _e97 = index_a;
        int _e100 = index_b;
        uint _e102 = base;
        out[static_cast<uint>(_e102 + 4u)] = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e97) * as_type<uint>(10))) + as_type<uint>(_e100));
        a = 3;
        b = 5;
        bool _e109 = choose_a;
        if (_e109) {
            a = 7;
        } else {
            b = 7;
        }
        int _e112 = a;
        int _e115 = b;
        uint _e117 = base;
        out[static_cast<uint>(_e117 + 5u)] = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e112) * as_type<uint>(10))) + as_type<uint>(_e115));
        bool _e122 = choose_a;
        if (_e122) {
            int _e123 = a;
            a = as_type<int>(as_type<uint>(_e123) + as_type<uint>(2));
        } else {
            int _e126 = b;
            b = as_type<int>(as_type<uint>(_e126) + as_type<uint>(2));
        }
        int _e129 = a;
        int _e132 = b;
        uint _e134 = base;
        out[static_cast<uint>(_e134 + 6u)] = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e129) * as_type<uint>(10))) + as_type<uint>(_e132));
        bool _e139 = choose_a;
        if (_e139) {
            int _e140 = a;
            a = as_type<int>(as_type<uint>(_e140) + as_type<uint>(1));
            int _e143 = a;
            local_4 = _e143;
        } else {
            int _e145 = b;
            b = as_type<int>(as_type<uint>(_e145) + as_type<uint>(1));
            int _e148 = b;
            local_4 = _e148;
        }
        int _e151 = local_4;
        uint _e152 = base;
        out[static_cast<uint>(_e152 + 7u)] = _e151;
        bool _e157 = choose_a;
        if (_e157) {
            int _e158 = a;
            a = as_type<int>(as_type<uint>(_e158) + as_type<uint>(1));
            local_5 = _e158;
        } else {
            int _e162 = b;
            b = as_type<int>(as_type<uint>(_e162) + as_type<uint>(1));
            local_5 = _e162;
        }
        int _e167 = local_5;
        uint _e168 = base;
        out[static_cast<uint>(_e168 + 8u)] = _e167;
        int _e173 = a;
        int _e176 = b;
        uint _e178 = base;
        out[static_cast<uint>(_e178 + 9u)] = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e173) * as_type<uint>(100))) + as_type<uint>(_e176));
        bool _e183 = choose_a;
        c = static_cast<int>(_e183);
        b = 7;
        int _e187 = c;
        if (_e187 != 0) {
            c = 0;
            int _e191 = c;
            c = as_type<int>(as_type<uint>(_e191) + as_type<uint>(1));
            local_6 = _e191;
        } else {
            b = 0;
            int _e196 = b;
            b = as_type<int>(as_type<uint>(_e196) + as_type<uint>(1));
            local_6 = _e196;
        }
        int _e201 = local_6;
        uint _e202 = base;
        out[static_cast<uint>(_e202 + 10u)] = _e201;
        int _e207 = c;
        int _e210 = b;
        uint _e212 = base;
        out[static_cast<uint>(_e212 + 11u)] = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e207) * as_type<uint>(10))) + as_type<uint>(_e210));
        condition = 0;
        a = 2;
        b = 4;
        condition = 1;
        int _e222 = condition;
        int _e223 = condition;
        if (_e223 != 0) {
            a = _e222;
        } else {
            b = _e222;
        }
        int _e226 = a;
        int _e229 = b;
        uint _e231 = base;
        out[static_cast<uint>(_e231 + 12u)] = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e226) * as_type<uint>(10))) + as_type<uint>(_e229));
        a = 2;
        b = 4;
        c = 6;
        bool _e239 = choose_a;
        if (_e239) {
            if (naga_mod(i, 4u) == 0u) {
                int _e244 = a;
                a = as_type<int>(as_type<uint>(_e244) + as_type<uint>(3));
            } else {
                int _e247 = b;
                b = as_type<int>(as_type<uint>(_e247) + as_type<uint>(3));
            }
        } else {
            int _e250 = c;
            c = as_type<int>(as_type<uint>(_e250) + as_type<uint>(3));
        }
        int _e253 = a;
        int _e256 = b;
        int _e260 = c;
        uint _e262 = base;
        out[static_cast<uint>(_e262 + 13u)] = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e253) * as_type<uint>(100))) + as_type<uint>(as_type<int>(as_type<uint>(_e256) * as_type<uint>(10))))) + as_type<uint>(_e260));
        lane = threadIdx.x;
        uint _e269 = lane;
        shared_values.inner[_e269] = 20;
        local_value = 10;
        bool _e275 = choose_a;
        if (_e275) {
            int _e276 = local_value;
            local_value = as_type<int>(as_type<uint>(_e276) + as_type<uint>(5));
        } else {
            uint _e279 = lane;
            int _e281 = shared_values.inner[_e279];
            shared_values.inner[_e279] = as_type<int>(as_type<uint>(_e281) + as_type<uint>(5));
        }
        int _e284 = local_value;
        uint _e287 = lane;
        int _e289 = shared_values.inner[_e287];
        uint _e291 = base;
        out[static_cast<uint>(_e291 + 14u)] = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e284) * as_type<uint>(100))) + as_type<uint>(_e289));
        bool _e296 = choose_a;
        if (_e296) {
            uint _e297 = lane;
            shared_values.inner[_e297] = 30;
        } else {
            uint _e300 = base;
            out[static_cast<uint>(_e300 + 15u)] = 30;
        }
        uint _e306 = lane;
        int _e308 = shared_values.inner[_e306];
        uint _e309 = base;
        out[static_cast<uint>(_e309 + 16u)] = _e308;
        bool _e314 = choose_a;
        if (_e314) {
            local_7 = 1.5;
        } else {
            local_7 = static_cast<float>(3);
        }
        float _e321 = local_7;
        uint _e322 = base;
        out[static_cast<uint>(_e322 + 17u)] = naga_f2i32(_e321);
        bool _e328 = choose_a;
        if (_e328) {
            local_8 = static_cast<uint>(naga_neg(1));
        } else {
            local_8 = 2u;
        }
        uint _e336 = local_8;
        uint _e337 = base;
        out[static_cast<uint>(_e337 + 18u)] = static_cast<int>(_e336);
        bool _e343 = choose_a;
        if (_e343) {
            local_9 = true;
        } else {
            local_9 = false;
        }
        bool _e349 = local_9;
        uint _e350 = base;
        out[static_cast<uint>(_e350 + 19u)] = static_cast<int>(_e349);
        bool _e356 = choose_a;
        if (_e356) {
            local_10 = static_cast<int>(true);
        } else {
            local_10 = 2;
        }
        int _e363 = local_10;
        uint _e364 = base;
        out[static_cast<uint>(_e364 + 20u)] = _e363;
        bool _e369 = choose_a;
        if (_e369) {
            local_11 = 4u;
        } else {
            local_11 = 8u;
        }
        uint _e375 = local_11;
        uint _e376 = base;
        out[static_cast<uint>(_e376 + 21u)] = static_cast<int>(_e375);
        a = 3;
        shift_value = 2;
        bool _e385 = choose_a;
        if (_e385) {
            int _e386 = shift_value;
            local_12 = _e386;
        } else {
            int _e388 = a;
            local_12 = _e388;
        }
        int _e391 = local_12;
        shift_value = 1;
        int _e393 = shift_value;
        uint _e396 = base;
        out[static_cast<uint>(_e396 + 22u)] = _e391 << static_cast<uint>(_e393);
        value = 3;
        other = 7;
        bool _e405 = choose_a;
        if (_e405) {
            int _e406 = value;
            local_13 = _e406;
        } else {
            int _e408 = other;
            local_13 = _e408;
        }
        int _e411 = local_13;
        int _e412 = value;
        value = as_type<int>(as_type<uint>(_e412) + as_type<uint>(1));
        int _e415 = pair(_e411, _e412);
        uint _e416 = base;
        out[static_cast<uint>(_e416 + 23u)] = _e415;
        count = 0;
        left = 0;
        right = 0;
        {
            uint2 loop_bound = uint2(4294967295u);
            bool loop_init = true;
            while(true) {
                if (metal::all(loop_bound == uint2(0u))) { break; }
                loop_bound -= uint2(loop_bound.y == 0u, 1u);
                if (!loop_init) {
                    bool _e436 = choose_a;
                    if (_e436) {
                        int _e437 = left;
                        left = as_type<int>(as_type<uint>(_e437) + as_type<uint>(1));
                    } else {
                        int _e440 = right;
                        right = as_type<int>(as_type<uint>(_e440) + as_type<uint>(1));
                    }
                }
                loop_init = false;
                int _e427 = count;
                if (_e427 < 3) {
                } else {
                    break;
                }
                int _e430 = count;
                count = as_type<int>(as_type<uint>(_e430) + as_type<uint>(1));
                int _e433 = count;
                if (_e433 == 2) {
                    continue;
                }
            }
        }
        int _e443 = left;
        int _e446 = right;
        int _e450 = count;
        uint _e452 = base;
        out[static_cast<uint>(_e452 + 24u)] = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e443) * as_type<uint>(100))) + as_type<uint>(as_type<int>(as_type<uint>(_e446) * as_type<uint>(10))))) + as_type<uint>(_e450));
    }
}
