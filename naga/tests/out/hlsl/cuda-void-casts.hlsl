RWByteAddressBuffer output : register(u0);
ByteAddressBuffer input : register(t1);

int ZeroValueint() {
    return (int)0;
}

typedef int ret_ZeroValuearray3_int_[3];
ret_ZeroValuearray3_int_ ZeroValuearray3_int_() {
    return (int[3])0;
}

[numthreads(4, 1, 1)]
void void_casts(uint3 threadIdx : SV_GroupThreadID)
{
    int value = (int)0;
    int index = (int)0;
    uint local = (uint)0;
    uint local_1 = (uint)0;
    int turn = (int)0;
    int Count = (int)0;
    int array[3] = (int[3])0;
    int step_ = (int)0;
    int previous = (int)0;
    int step_1 = (int)0;
    int previous_1 = (int)0;
    int local_2 = (int)0;

    uint lane = threadIdx.x;
    uint base = (4u + (lane * 8u));
    value = asint(asuint(int(lane)) + asuint(int(1)));
    int _e10 = value;
    value = asint(asuint(_e10) + asuint(int(1)));
    int _e13 = value;
    value = asint(asuint(_e13) + asuint(int(1)));
    int _e16 = value;
    value = asint(asuint(_e16) + asuint(int(1)));
    int _e19 = value;
    output.Store(base*4, asuint(_e19));
    bool choose = ((lane & 1u) == 0u);
    if (choose) {
        step_ = ZeroValueint();
        previous = ZeroValueint();
        step_ = int(3);
        int _e32 = value;
        previous = _e32;
        int _e34 = step_;
        int _e35 = value;
        value = asint(asuint(_e35) + asuint(_e34));
    } else {
        step_1 = ZeroValueint();
        previous_1 = ZeroValueint();
        step_1 = int(7);
        int _e43 = value;
        previous_1 = _e43;
        int _e45 = step_1;
        int _e46 = value;
        value = asint(asuint(_e46) + asuint(_e45));
    }
    int _e48 = value;
    output.Store(uint((base + 1u))*4, asuint(_e48));
    int _e53 = value;
    value = asint(asuint(_e53) + asuint(int(1)));
    int _e56 = value;
    value = asint(asuint(_e56) + asuint(int(1)));
    int _e59 = value;
    output.Store(uint((base + 2u))*4, asuint(_e59));
    index = int(0);
    int _e66 = index;
    index = asint(asuint(_e66) + asuint(int(1)));
    local = uint(_e66);
    int _e71 = index;
    index = asint(asuint(_e71) + asuint(int(1)));
    local_1 = uint(_e71);
    int _e76 = index;
    output.Store(uint((base + 3u))*4, asuint(_e76));
    int _e85 = asint(input.Load(uint(int(0))*4));
    output.Store(uint((base + 4u))*4, asuint(_e85));
    local_2 = ZeroValueint();
    int _e92 = value;
    local_2 = _e92;
    int _e94 = local_2;
    value = asint(asuint(_e94) + asuint(int(1)));
    int _e97 = value;
    output.Store(uint((base + 5u))*4, asuint(_e97));
    {
        turn = int(0);
        uint2 loop_bound = uint2(4294967295u, 4294967295u);
        bool loop_init = true;
        while(true) {
            if (all(loop_bound == uint2(0u, 0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                int _e110 = turn;
                turn = asint(asuint(_e110) + asuint(int(1)));
            }
            loop_init = false;
            int _e104 = turn;
            if ((_e104 < int(2))) {
            } else {
                break;
            }
            int _e107 = value;
            value = asint(asuint(_e107) + asuint(int(1)));
        }
    }
    int _e113 = value;
    output.Store(uint((base + 6u))*4, asuint(_e113));
    Count = int(3);
    array = ZeroValuearray3_int_();
    int _e124 = array[int(2)];
    output.Store(uint((base + 7u))*4, asuint(_e124));
}
