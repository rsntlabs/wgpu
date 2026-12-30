ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);

[numthreads(4, 1, 1)]
void switch_initializers(uint3 threadIdx : SV_GroupThreadID)
{
    int state = (int)0;
    int bias = (int)0;
    int key = (int)0;
    int key_1 = (int)0;
    int One = (int)0;
    int pass_ = (int)0;
    int selected = (int)0;
    int counter = (int)0;
    int inner = (int)0;

    uint lane = threadIdx.x;
    uint base = (4u + (lane * 16u));
    int seed = asint(input.Load(lane*4));
    state = asint(asuint(int(lane)) + asuint(int(1)));
    switch(seed) {
        case 0: {
            int _e13 = state;
            state = asint(asuint(_e13) + asuint(int(1)));
            break;
        }
        default: {
            int _e16 = state;
            state = asint(asuint(_e16) + asuint(int(2)));
            break;
        }
    }
    int _e19 = state;
    output.Store(base*4, asuint(uint(_e19)));
    int _e23 = state;
    state = asint(asuint(_e23) + asuint(int(1)));
    switch(seed) {
        case 0: {
            int _e26 = state;
            state = asint(asuint(_e26) + asuint(int(10)));
            break;
        }
        case 1: {
            int _e29 = state;
            state = asint(asuint(_e29) + asuint(int(20)));
            int _e32 = state;
            state = asint(asuint(_e32) + asuint(int(30)));
            break;
        }
        case 2: {
            int _e35 = state;
            state = asint(asuint(_e35) + asuint(int(30)));
            break;
        }
        default: {
            int _e38 = state;
            state = asint(asuint(_e38) + asuint(int(40)));
            break;
        }
    }
    int _e41 = state;
    output.Store(uint((base + 1u))*4, asuint(uint(_e41)));
    bias = int(5);
    switch(seed) {
        case 0: {
            int _e49 = bias;
            output.Store(uint((base + 2u))*4, asuint(uint(_e49)));
            break;
        }
        case 1: {
            int _e55 = bias;
            output.Store(uint((base + 2u))*4, asuint(uint(asint(asuint(_e55) + asuint(seed)))));
            break;
        }
        default: {
            int _e62 = bias;
            output.Store(uint((base + 2u))*4, asuint(uint(asint(asuint(_e62) + asuint(seed)))));
            break;
        }
    }
    int key_2 = asint(asuint(seed) + asuint(int(1)));
    switch(key_2) {
        case 1: {
            int _e71 = state;
            state = asint(asuint(_e71) + asuint(int(3)));
            break;
        }
        default: {
            int _e74 = state;
            state = asint(asuint(_e74) + asuint(int(4)));
            break;
        }
    }
    int _e77 = state;
    output.Store(uint((base + 3u))*4, asuint(uint(_e77)));
    int _e83 = state;
    do {
        int _e84 = state;
        state = asint(asuint(_e84) + asuint(int(7)));
    } while(false);
    int _e87 = state;
    output.Store(uint((base + 4u))*4, asuint(uint(_e87)));
    key = int(99);
    switch(seed) {
        case 0: {
            output.Store(uint((base + 5u))*4, asuint(uint(asint(asuint(seed) + asuint(int(10))))));
            break;
        }
        default: {
            output.Store(uint((base + 5u))*4, asuint(uint(asint(asuint(seed) + asuint(int(20))))));
            break;
        }
    }
    int _e109 = key;
    output.Store(uint((base + 6u))*4, asuint(uint(_e109)));
    do {
        {
            {
                key_1 = int(9);
                int _e117 = key_1;
                int _e118 = state;
                state = asint(asuint(_e118) + asuint(_e117));
            }
            output.Store(uint((base + 7u))*4, asuint(uint(asint(asuint(seed) + asuint(int(30))))));
        }
    } while(false);
    int _e127 = state;
    output.Store(uint((base + 8u))*4, asuint(uint(_e127)));
    One = int(1);
    switch(seed) {
        case 1: {
            int _e135 = state;
            state = asint(asuint(_e135) + asuint(int(1)));
            break;
        }
        default: {
            int _e138 = state;
            state = asint(asuint(_e138) + asuint(int(2)));
            break;
        }
    }
    int _e141 = state;
    output.Store(uint((base + 9u))*4, asuint(uint(_e141)));
    {
        pass_ = int(0);
        uint2 loop_bound = uint2(4294967295u, 4294967295u);
        bool loop_init = true;
        while(true) {
            if (all(loop_bound == uint2(0u, 0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                int _e164 = pass_;
                pass_ = asint(asuint(_e164) + asuint(int(1)));
            }
            loop_init = false;
            int _e149 = pass_;
            if ((_e149 < int(4))) {
            } else {
                break;
            }
            int _e152 = pass_;
            selected = _e152;
            int _e154 = selected;
            bool should_continue = false;
            switch(_e154) {
                case 1: {
                    should_continue = true;
                    break;
                }
                case 2: {
                    int _e155 = state;
                    state = asint(asuint(_e155) + asuint(int(10)));
                    break;
                }
                default: {
                    int _e158 = state;
                    state = asint(asuint(_e158) + asuint(int(1)));
                    break;
                }
            }
            if (should_continue) {
                continue;
            }
            int _e161 = state;
            state = asint(asuint(_e161) + asuint(int(2)));
        }
    }
    int _e167 = state;
    output.Store(uint((base + 10u))*4, asuint(uint(_e167)));
    counter = int(0);
    int _e175 = counter;
    counter = asint(asuint(_e175) + asuint(int(1)));
    int _e178 = state;
    state = asint(asuint(_e178) + asuint(int(2)));
    do {
        int _e181 = state;
        state = asint(asuint(_e181) + asuint(int(3)));
    } while(false);
    int _e184 = counter;
    output.Store(uint((base + 11u))*4, asuint(uint(_e184)));
    int _e190 = state;
    output.Store(uint((base + 12u))*4, asuint(uint(_e190)));
    switch(seed) {
        case 0: {
            inner = asint(asuint(seed) + asuint(int(1)));
            int _e199 = inner;
            do {
                int _e200 = inner;
                int _e201 = state;
                state = asint(asuint(_e201) + asuint(_e200));
            } while(false);
            break;
        }
        default: {
            int _e203 = state;
            state = asint(asuint(_e203) + asuint(int(4)));
            break;
        }
    }
    int _e206 = state;
    output.Store(uint((base + 13u))*4, asuint(uint(_e206)));
    output.Store(uint((base + 14u))*4, asuint(uint(seed)));
    int _e217 = counter;
    output.Store(uint((base + 15u))*4, asuint(uint(_e217)));
}
