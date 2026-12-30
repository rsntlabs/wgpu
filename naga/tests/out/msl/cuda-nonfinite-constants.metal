// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
};

struct type_2 {
    float inner[2];
};
struct Packet_cuda_record_0_ {
    float value;
    type_2 values;
};
typedef uint type_3[1];
struct type_5 {
    float inner[3];
};
struct float3_ {
    float x;
    float y;
    float z;
};
constant uint Positive_bits = 2139095040u;
constant uint Negative_bits = 4286578688u;
constant uint NotANumber_bits = 2143289344u;
constant uint Overflow_bits = 2139095040u;
constant uint Inferred_bits = 2139095040u;
constant uint Count = 3u;

float copied(
    float value_1
) {
    return value_1;
}

uint selected_3u(
) {
    return 3u;
}

uint selected_1u(
) {
    return 1u;
}

kernel void nonfinite_constants(
  device type_3& output [[buffer(0)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(1)]]
) {
    uint local = {};
    uint local_1 = {};
    uint local_2 = {};
    uint local_3 = {};
    uint local_4 = {};
    uint local_5 = {};
    uint local_6 = {};
    uint local_7 = {};
    uint local_8 = {};
    uint local_9 = {};
    uint local_10 = {};
    uint local_11 = {};
    uint local_12 = {};
    bool InfinityTrue = {};
    bool NaNTrue = {};
    bool NotNaN = {};
    bool Unordered = {};
    bool EqualNaN = {};
    uint local_13 = {};
    uint local_14 = {};
    float PositiveZero = {};
    float NegativeZero = {};
    uint local_15 = {};
    uint local_16 = {};
    uint local_17 = {};
    type_5 samples = {};
    uint local_18 = {};
    uint local_19 = {};
    uint local_20 = {};
    Packet_cuda_record_0_ packet = {};
    uint local_21 = {};
    uint local_22 = {};
    uint local_23 = {};
    float3_ vector = {};
    uint local_24 = {};
    uint local_25 = {};
    uint local_26 = {};
    uint local_27 = {};
    uint local_28 = {};
    uint Size = {};
    uint local_29 = {};
    float mutable_value = {};
    uint local_30 = {};
    uint local_31 = {};
    uint counter = {};
    uint local_32 = {};
    uint local_33 = {};
    bool choose = {};
    float local_34 = {};
    uint local_35 = {};
    uint local_36 = {};
    int CommaCount = {};
    bool Disabled = {};
    bool Enabled = {};
    bool NaNCondition = {};
    float value = {};
    local = Positive_bits;
    uint _e2 = local;
    output[static_cast<uint>(0)] = as_type<uint>(as_type<float>(_e2));
    local_1 = Negative_bits;
    uint _e11 = local_1;
    output[static_cast<uint>(1)] = as_type<uint>(as_type<float>(_e11));
    local_2 = NotANumber_bits;
    uint _e19 = local_2;
    output[static_cast<uint>(2)] = as_type<uint>(as_type<float>(_e19));
    local_3 = NotANumber_bits;
    local_4 = 4290772992u;
    uint _e29 = local_4;
    output[static_cast<uint>(3)] = as_type<uint>(as_type<float>(_e29));
    local_5 = Overflow_bits;
    uint _e37 = local_5;
    output[static_cast<uint>(4)] = as_type<uint>(as_type<float>(_e37));
    local_6 = Inferred_bits;
    uint _e45 = local_6;
    output[static_cast<uint>(5)] = as_type<uint>(as_type<float>(_e45));
    local_7 = 2139095040u;
    uint _e53 = local_7;
    float LocalInfinity = as_type<float>(_e53);
    local_8 = 2143289344u;
    uint _e57 = local_8;
    float LocalNaN = as_type<float>(_e57);
    local_9 = 2139095040u;
    uint _e61 = local_9;
    float LocalOverflow = as_type<float>(_e61);
    local_10 = 4286578688u;
    uint _e65 = local_10;
    float LocalInferred = as_type<float>(_e65);
    local_11 = 2139095040u;
    uint _e69 = local_11;
    float Braced = as_type<float>(_e69);
    local_12 = 4286578688u;
    uint _e73 = local_12;
    float Direct = as_type<float>(_e73);
    output[static_cast<uint>(6)] = as_type<uint>(LocalInfinity);
    output[static_cast<uint>(7)] = as_type<uint>(LocalNaN);
    output[static_cast<uint>(8)] = as_type<uint>(LocalOverflow);
    output[static_cast<uint>(9)] = as_type<uint>(LocalInferred);
    output[static_cast<uint>(10)] = as_type<uint>(Braced);
    output[static_cast<uint>(11)] = as_type<uint>(Direct);
    InfinityTrue = true;
    NaNTrue = true;
    NotNaN = false;
    Unordered = true;
    EqualNaN = false;
    bool _e109 = InfinityTrue;
    output[static_cast<uint>(12)] = static_cast<uint>(_e109);
    bool _e114 = NaNTrue;
    output[static_cast<uint>(13)] = static_cast<uint>(_e114);
    bool _e119 = NotNaN;
    output[static_cast<uint>(14)] = static_cast<uint>(_e119);
    bool _e124 = Unordered;
    output[static_cast<uint>(15)] = static_cast<uint>(_e124);
    bool _e129 = EqualNaN;
    output[static_cast<uint>(16)] = static_cast<uint>(_e129);
    local_13 = 2143289344u;
    uint _e136 = local_13;
    float Cancellation = as_type<float>(_e136);
    local_14 = 2143289344u;
    uint _e140 = local_14;
    float ZeroProduct = as_type<float>(_e140);
    PositiveZero = 0.0;
    NegativeZero = -0.0;
    local_15 = 2143289344u;
    uint _e148 = local_15;
    float NaNQuotient = as_type<float>(_e148);
    local_16 = 2143289344u;
    uint _e152 = local_16;
    float InfiniteQuotient = as_type<float>(_e152);
    output[static_cast<uint>(17)] = as_type<uint>(Cancellation);
    output[static_cast<uint>(18)] = as_type<uint>(ZeroProduct);
    float _e162 = PositiveZero;
    output[static_cast<uint>(19)] = as_type<uint>(_e162);
    float _e167 = NegativeZero;
    output[static_cast<uint>(20)] = as_type<uint>(_e167);
    output[static_cast<uint>(21)] = as_type<uint>(NaNQuotient);
    output[static_cast<uint>(22)] = as_type<uint>(InfiniteQuotient);
    local_17 = NotANumber_bits;
    uint _e182 = local_17;
    output[static_cast<uint>(23)] = as_type<uint>(as_type<float>(_e182));
    local_18 = Positive_bits;
    uint _e192 = local_18;
    samples.inner[0] = as_type<float>(_e192);
    local_19 = Negative_bits;
    uint _e197 = local_19;
    samples.inner[1] = as_type<float>(_e197);
    local_20 = NotANumber_bits;
    uint _e202 = local_20;
    samples.inner[2] = as_type<float>(_e202);
    float _e206 = samples.inner[0];
    output[static_cast<uint>(24)] = as_type<uint>(_e206);
    float _e213 = samples.inner[1];
    output[static_cast<uint>(25)] = as_type<uint>(_e213);
    float _e220 = samples.inner[2];
    output[static_cast<uint>(26)] = as_type<uint>(_e220);
    local_21 = Positive_bits;
    uint _e227 = local_21;
    packet.value = as_type<float>(_e227);
    local_22 = Negative_bits;
    uint _e234 = local_22;
    packet.values.inner[0] = as_type<float>(_e234);
    local_23 = NotANumber_bits;
    uint _e240 = local_23;
    packet.values.inner[1] = as_type<float>(_e240);
    float _e243 = packet.value;
    output[static_cast<uint>(27)] = as_type<uint>(_e243);
    float _e251 = packet.values.inner[0];
    output[static_cast<uint>(28)] = as_type<uint>(_e251);
    float _e259 = packet.values.inner[1];
    output[static_cast<uint>(29)] = as_type<uint>(_e259);
    local_24 = Positive_bits;
    uint _e266 = local_24;
    vector.x = as_type<float>(_e266);
    local_25 = Negative_bits;
    uint _e272 = local_25;
    vector.y = as_type<float>(_e272);
    local_26 = NotANumber_bits;
    uint _e277 = local_26;
    vector.z = as_type<float>(_e277);
    float _e281 = vector.x;
    output[static_cast<uint>(30)] = as_type<uint>(_e281);
    float _e287 = vector.y;
    output[static_cast<uint>(31)] = as_type<uint>(_e287);
    float _e293 = vector.z;
    output[static_cast<uint>(32)] = as_type<uint>(_e293);
    local_27 = 2139095040u;
    uint _e300 = local_27;
    output[static_cast<uint>(33)] = as_type<uint>(LocalInfinity);
    output[static_cast<uint>(34)] = as_type<uint>(as_type<float>(_e300));
    local_28 = Positive_bits;
    uint _e312 = local_28;
    float _e314 = copied(as_type<float>(_e312));
    output[static_cast<uint>(35)] = as_type<uint>(_e314);
    Size = 3u;
    uint _e321 = Size;
    output[static_cast<uint>(36)] = _e321;
    uint _e325 = selected_3u();
    output[static_cast<uint>(37)] = _e325;
    uint _e329 = selected_1u();
    output[static_cast<uint>(38)] = _e329;
    output[static_cast<uint>(39)] = as_type<uint>(Braced);
    local_29 = Positive_bits;
    uint _e339 = local_29;
    float local_float = as_type<float>(_e339);
    output[static_cast<uint>(40)] = as_type<uint>(local_float);
    local_30 = Negative_bits;
    uint _e347 = local_30;
    mutable_value = as_type<float>(_e347);
    float _e350 = mutable_value;
    output[static_cast<uint>(41)] = as_type<uint>(_e350);
    local_31 = Positive_bits;
    uint _e357 = local_31;
    value = float {};
    value = as_type<float>(_e357);
    float _e362 = value;
    mutable_value = _e362;
    float _e363 = mutable_value;
    output[static_cast<uint>(42)] = as_type<uint>(_e363);
    counter = 0u;
    uint _e370 = counter;
    counter = _e370 + static_cast<uint>(1);
    local_32 = Positive_bits;
    uint _e376 = local_32;
    float first = as_type<float>(_e376);
    output[static_cast<uint>(43)] = as_type<uint>(first);
    uint _e382 = counter;
    output[static_cast<uint>(44)] = _e382;
    uint _e386 = counter;
    counter = _e386 + static_cast<uint>(1);
    local_33 = NotANumber_bits;
    uint _e392 = local_33;
    float later = as_type<float>(_e392);
    output[static_cast<uint>(45)] = as_type<uint>(later);
    uint _e398 = counter;
    output[static_cast<uint>(46)] = _e398;
    choose = false;
    bool _e404 = choose;
    if (_e404) {
        uint _e405 = counter;
        counter = _e405 + static_cast<uint>(1);
        local_35 = Positive_bits;
        uint _e411 = local_35;
        local_34 = as_type<float>(_e411);
    } else {
        uint _e414 = counter;
        counter = _e414 + static_cast<uint>(1);
        local_36 = Negative_bits;
        uint _e420 = local_36;
        local_34 = as_type<float>(_e420);
    }
    float chosen = local_34;
    output[static_cast<uint>(47)] = as_type<uint>(chosen);
    uint _e429 = counter;
    output[static_cast<uint>(48)] = _e429;
    CommaCount = 3;
    Disabled = false;
    Enabled = true;
    NaNCondition = true;
    int _e441 = CommaCount;
    output[static_cast<uint>(49)] = static_cast<uint>(_e441);
    bool _e446 = Disabled;
    output[static_cast<uint>(50)] = static_cast<uint>(_e446);
    bool _e451 = Enabled;
    output[static_cast<uint>(51)] = static_cast<uint>(_e451);
    bool _e456 = NaNCondition;
    output[static_cast<uint>(52)] = static_cast<uint>(_e456);
}
