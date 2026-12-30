ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);

[numthreads(4, 1, 1)]
void if_initializers(uint3 threadIdx : SV_GroupThreadID)
{
    int state = (int)0;
    int index = (int)0;
    int header = (int)0;
    int header_1 = (int)0;
    int header_2 = (int)0;
    int pass_ = (int)0;
    int selected = (int)0;
    int selected_1 = (int)0;
    int read = (int)0;

    uint lane = threadIdx.x;
    uint base = (4u + (lane * 16u));
    int seed = asint(input.Load(lane*4));
    int other = asint(input.Load(uint((lane + 4u))*4));
    state = asint(asuint(int(lane)) + asuint(int(1)));
    if ((seed > int(0))) {
        int _e20 = state;
        state = asint(asuint(_e20) + asuint(int(10)));
    } else {
        int _e23 = state;
        state = asint(asuint(_e23) + asuint(int(20)));
    }
    int _e26 = state;
    output.Store(base*4, asuint(uint(_e26)));
    int _e30 = state;
    state = asint(asuint(_e30) + asuint(int(1)));
    if (false) {
        int _e34 = state;
        state = asint(asuint(_e34) + asuint(int(99)));
    } else {
        int _e37 = state;
        output.Store(uint((base + 1u))*4, asuint(uint(_e37)));
    }
    index = int(0);
    int _e45 = index;
    index = asint(asuint(_e45) + asuint(int(1)));
    int _e48 = state;
    state = asint(asuint(_e48) + asuint(int(2)));
    if ((seed < other)) {
        int _e52 = state;
        state = asint(asuint(_e52) + asuint(int(3)));
    } else {
        int _e55 = state;
        state = asint(asuint(_e55) + asuint(int(5)));
    }
    int _e58 = index;
    output.Store(uint((base + 2u))*4, asuint(uint(_e58)));
    int _e64 = state;
    output.Store(uint((base + 3u))*4, asuint(uint(_e64)));
    if ((seed < other)) {
        output.Store(uint((base + 4u))*4, asuint(uint(asint(asuint(seed) + asuint(int(100))))));
    } else {
        output.Store(uint((base + 4u))*4, asuint(uint(asint(asuint(other) + asuint(int(200))))));
    }
    if (true) {
        output.Store(uint((base + 5u))*4, asuint(uint(asint(asuint(seed) + asuint(int(300))))));
    }
    int _e93 = state;
    if ((_e93 > int(0))) {
        int _e96 = state;
        state = asint(asuint(_e96) + asuint(int(7)));
    }
    int _e99 = state;
    output.Store(uint((base + 6u))*4, asuint(uint(_e99)));
    header = int(50);
    if ((seed > int(0))) {
        output.Store(uint((base + 7u))*4, asuint(uint(asint(asuint(seed) + asuint(int(400))))));
    } else {
        header_1 = other;
        int _e117 = header_1;
        if ((_e117 > int(0))) {
            int _e120 = header_1;
            output.Store(uint((base + 7u))*4, asuint(uint(asint(asuint(_e120) + asuint(int(500))))));
        } else {
            int _e128 = header_1;
            output.Store(uint((base + 7u))*4, asuint(uint(asint(asuint(_e128) + asuint(int(600))))));
        }
    }
    int _e136 = header;
    output.Store(uint((base + 8u))*4, asuint(uint(_e136)));
    if (true) {
        {
            header_2 = int(9);
            int _e145 = header_2;
            int _e146 = state;
            state = asint(asuint(_e146) + asuint(_e145));
        }
        output.Store(uint((base + 9u))*4, asuint(uint(asint(asuint(seed) + asuint(int(20))))));
    }
    int _e155 = state;
    output.Store(uint((base + 10u))*4, asuint(uint(_e155)));
    {
        pass_ = int(0);
        uint2 loop_bound = uint2(4294967295u, 4294967295u);
        bool loop_init = true;
        while(true) {
            if (all(loop_bound == uint2(0u, 0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                int _e181 = pass_;
                pass_ = asint(asuint(_e181) + asuint(int(1)));
            }
            loop_init = false;
            int _e163 = pass_;
            if ((_e163 < int(4))) {
            } else {
                break;
            }
            int _e166 = pass_;
            selected = _e166;
            int _e168 = selected;
            if ((_e168 == int(1))) {
                continue;
            }
            int _e171 = pass_;
            selected_1 = _e171;
            int _e173 = selected_1;
            if ((_e173 == int(3))) {
                break;
            }
            int _e176 = pass_;
            int _e179 = state;
            state = asint(asuint(_e179) + asuint(asint(asuint(_e176) + asuint(int(1)))));
        }
    }
    int _e184 = state;
    output.Store(uint((base + 11u))*4, asuint(uint(_e184)));
    int _e190 = state;
    state = asint(asuint(_e190) + asuint(int(1)));
    if (true) {
        int _e194 = state;
        output.Store(uint((base + 12u))*4, asuint(uint(_e194)));
    }
    read = int(0);
    int _e202 = read;
    read = asint(asuint(_e202) + asuint(int(1)));
    int saved = asint(input.Load(uint((lane + uint(_e202)))*4));
    if ((saved > int(0))) {
        int _e212 = read;
        output.Store(uint((base + 13u))*4, asuint(uint(asint(asuint(_e212) + asuint(int(100))))));
    } else {
        int _e220 = read;
        output.Store(uint((base + 13u))*4, asuint(uint(asint(asuint(_e220) + asuint(int(200))))));
    }
    int _e228 = state;
    output.Store(uint((base + 14u))*4, asuint(uint(_e228)));
    int _e234 = index;
    output.Store(uint((base + 15u))*4, asuint(uint(_e234)));
}
