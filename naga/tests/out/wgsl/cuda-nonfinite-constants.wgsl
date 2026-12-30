struct Packet_cuda_record_0_ {
    value: f32,
    values: array<f32, 2>,
}

struct float3_ {
    x: f32,
    y: f32,
    z: f32,
}

const Positive_bits: u32 = 2139095040u;
const Negative_bits: u32 = 4286578688u;
const NotANumber_bits: u32 = 2143289344u;
const Overflow_bits: u32 = 2139095040u;
const Inferred_bits: u32 = 2139095040u;
const Count: u32 = 3u;

@group(0) @binding(0)
var<storage, read_write> output: array<u32>;

fn copied(value_1: f32) -> f32 {
    return value_1;
}

fn selected_3u() -> u32 {
    return 3u;
}

fn selected_1u() -> u32 {
    return 1u;
}

@compute @workgroup_size(1, 1, 1)
fn nonfinite_constants() {
    var local: u32;
    var local_1: u32;
    var local_2: u32;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;
    var local_6: u32;
    var local_7: u32;
    var local_8: u32;
    var local_9: u32;
    var local_10: u32;
    var local_11: u32;
    var local_12: u32;
    var InfinityTrue: bool;
    var NaNTrue: bool;
    var NotNaN: bool;
    var Unordered: bool;
    var EqualNaN: bool;
    var local_13: u32;
    var local_14: u32;
    var PositiveZero: f32;
    var NegativeZero: f32;
    var local_15: u32;
    var local_16: u32;
    var local_17: u32;
    var samples: array<f32, 3>;
    var local_18: u32;
    var local_19: u32;
    var local_20: u32;
    var packet: Packet_cuda_record_0_;
    var local_21: u32;
    var local_22: u32;
    var local_23: u32;
    var vector: float3_;
    var local_24: u32;
    var local_25: u32;
    var local_26: u32;
    var local_27: u32;
    var local_28: u32;
    var Size: u32;
    var local_29: u32;
    var mutable_value: f32;
    var local_30: u32;
    var local_31: u32;
    var counter: u32;
    var local_32: u32;
    var local_33: u32;
    var choose: bool;
    var local_34: f32;
    var local_35: u32;
    var local_36: u32;
    var CommaCount: i32;
    var Disabled: bool;
    var Enabled: bool;
    var NaNCondition: bool;
    var value: f32;

    local = Positive_bits;
    let _e2 = local;
    output[u32(0i)] = bitcast<u32>(bitcast<f32>(_e2));
    local_1 = Negative_bits;
    let _e11 = local_1;
    output[u32(1i)] = bitcast<u32>(bitcast<f32>(_e11));
    local_2 = NotANumber_bits;
    let _e19 = local_2;
    output[u32(2i)] = bitcast<u32>(bitcast<f32>(_e19));
    local_3 = NotANumber_bits;
    local_4 = 4290772992u;
    let _e29 = local_4;
    output[u32(3i)] = bitcast<u32>(bitcast<f32>(_e29));
    local_5 = Overflow_bits;
    let _e37 = local_5;
    output[u32(4i)] = bitcast<u32>(bitcast<f32>(_e37));
    local_6 = Inferred_bits;
    let _e45 = local_6;
    output[u32(5i)] = bitcast<u32>(bitcast<f32>(_e45));
    local_7 = 2139095040u;
    let _e53 = local_7;
    let LocalInfinity = bitcast<f32>(_e53);
    local_8 = 2143289344u;
    let _e57 = local_8;
    let LocalNaN = bitcast<f32>(_e57);
    local_9 = 2139095040u;
    let _e61 = local_9;
    let LocalOverflow = bitcast<f32>(_e61);
    local_10 = 4286578688u;
    let _e65 = local_10;
    let LocalInferred = bitcast<f32>(_e65);
    local_11 = 2139095040u;
    let _e69 = local_11;
    let Braced = bitcast<f32>(_e69);
    local_12 = 4286578688u;
    let _e73 = local_12;
    let Direct = bitcast<f32>(_e73);
    output[u32(6i)] = bitcast<u32>(LocalInfinity);
    output[u32(7i)] = bitcast<u32>(LocalNaN);
    output[u32(8i)] = bitcast<u32>(LocalOverflow);
    output[u32(9i)] = bitcast<u32>(LocalInferred);
    output[u32(10i)] = bitcast<u32>(Braced);
    output[u32(11i)] = bitcast<u32>(Direct);
    InfinityTrue = true;
    NaNTrue = true;
    NotNaN = false;
    Unordered = true;
    EqualNaN = false;
    let _e109 = InfinityTrue;
    output[u32(12i)] = u32(_e109);
    let _e114 = NaNTrue;
    output[u32(13i)] = u32(_e114);
    let _e119 = NotNaN;
    output[u32(14i)] = u32(_e119);
    let _e124 = Unordered;
    output[u32(15i)] = u32(_e124);
    let _e129 = EqualNaN;
    output[u32(16i)] = u32(_e129);
    local_13 = 2143289344u;
    let _e136 = local_13;
    let Cancellation = bitcast<f32>(_e136);
    local_14 = 2143289344u;
    let _e140 = local_14;
    let ZeroProduct = bitcast<f32>(_e140);
    PositiveZero = 0f;
    NegativeZero = -0f;
    local_15 = 2143289344u;
    let _e148 = local_15;
    let NaNQuotient = bitcast<f32>(_e148);
    local_16 = 2143289344u;
    let _e152 = local_16;
    let InfiniteQuotient = bitcast<f32>(_e152);
    output[u32(17i)] = bitcast<u32>(Cancellation);
    output[u32(18i)] = bitcast<u32>(ZeroProduct);
    let _e162 = PositiveZero;
    output[u32(19i)] = bitcast<u32>(_e162);
    let _e167 = NegativeZero;
    output[u32(20i)] = bitcast<u32>(_e167);
    output[u32(21i)] = bitcast<u32>(NaNQuotient);
    output[u32(22i)] = bitcast<u32>(InfiniteQuotient);
    local_17 = NotANumber_bits;
    let _e182 = local_17;
    output[u32(23i)] = bitcast<u32>(bitcast<f32>(_e182));
    local_18 = Positive_bits;
    let _e192 = local_18;
    samples[0] = bitcast<f32>(_e192);
    local_19 = Negative_bits;
    let _e197 = local_19;
    samples[1] = bitcast<f32>(_e197);
    local_20 = NotANumber_bits;
    let _e202 = local_20;
    samples[2] = bitcast<f32>(_e202);
    let _e206 = samples[0i];
    output[u32(24i)] = bitcast<u32>(_e206);
    let _e213 = samples[1i];
    output[u32(25i)] = bitcast<u32>(_e213);
    let _e220 = samples[2i];
    output[u32(26i)] = bitcast<u32>(_e220);
    local_21 = Positive_bits;
    let _e227 = local_21;
    packet.value = bitcast<f32>(_e227);
    local_22 = Negative_bits;
    let _e234 = local_22;
    packet.values[0] = bitcast<f32>(_e234);
    local_23 = NotANumber_bits;
    let _e240 = local_23;
    packet.values[1] = bitcast<f32>(_e240);
    let _e243 = packet.value;
    output[u32(27i)] = bitcast<u32>(_e243);
    let _e251 = packet.values[0i];
    output[u32(28i)] = bitcast<u32>(_e251);
    let _e259 = packet.values[1i];
    output[u32(29i)] = bitcast<u32>(_e259);
    local_24 = Positive_bits;
    let _e266 = local_24;
    vector.x = bitcast<f32>(_e266);
    local_25 = Negative_bits;
    let _e272 = local_25;
    vector.y = bitcast<f32>(_e272);
    local_26 = NotANumber_bits;
    let _e277 = local_26;
    vector.z = bitcast<f32>(_e277);
    let _e281 = vector.x;
    output[u32(30i)] = bitcast<u32>(_e281);
    let _e287 = vector.y;
    output[u32(31i)] = bitcast<u32>(_e287);
    let _e293 = vector.z;
    output[u32(32i)] = bitcast<u32>(_e293);
    local_27 = 2139095040u;
    let _e300 = local_27;
    output[u32(33i)] = bitcast<u32>(LocalInfinity);
    output[u32(34i)] = bitcast<u32>(bitcast<f32>(_e300));
    local_28 = Positive_bits;
    let _e312 = local_28;
    let _e314 = copied(bitcast<f32>(_e312));
    output[u32(35i)] = bitcast<u32>(_e314);
    Size = 3u;
    let _e321 = Size;
    output[u32(36i)] = _e321;
    let _e325 = selected_3u();
    output[u32(37i)] = _e325;
    let _e329 = selected_1u();
    output[u32(38i)] = _e329;
    output[u32(39i)] = bitcast<u32>(Braced);
    local_29 = Positive_bits;
    let _e339 = local_29;
    let local_float = bitcast<f32>(_e339);
    output[u32(40i)] = bitcast<u32>(local_float);
    local_30 = Negative_bits;
    let _e347 = local_30;
    mutable_value = bitcast<f32>(_e347);
    let _e350 = mutable_value;
    output[u32(41i)] = bitcast<u32>(_e350);
    local_31 = Positive_bits;
    let _e357 = local_31;
    value = f32();
    value = bitcast<f32>(_e357);
    let _e362 = value;
    mutable_value = _e362;
    let _e363 = mutable_value;
    output[u32(42i)] = bitcast<u32>(_e363);
    counter = 0u;
    let _e370 = counter;
    counter = (_e370 + u32(1i));
    local_32 = Positive_bits;
    let _e376 = local_32;
    let first = bitcast<f32>(_e376);
    output[u32(43i)] = bitcast<u32>(first);
    let _e382 = counter;
    output[u32(44i)] = _e382;
    let _e386 = counter;
    counter = (_e386 + u32(1i));
    local_33 = NotANumber_bits;
    let _e392 = local_33;
    let later = bitcast<f32>(_e392);
    output[u32(45i)] = bitcast<u32>(later);
    let _e398 = counter;
    output[u32(46i)] = _e398;
    choose = false;
    let _e404 = choose;
    if _e404 {
        let _e405 = counter;
        counter = (_e405 + u32(1i));
        local_35 = Positive_bits;
        let _e411 = local_35;
        local_34 = bitcast<f32>(_e411);
    } else {
        let _e414 = counter;
        counter = (_e414 + u32(1i));
        local_36 = Negative_bits;
        let _e420 = local_36;
        local_34 = bitcast<f32>(_e420);
    }
    let chosen = local_34;
    output[u32(47i)] = bitcast<u32>(chosen);
    let _e429 = counter;
    output[u32(48i)] = _e429;
    CommaCount = 3i;
    Disabled = false;
    Enabled = true;
    NaNCondition = true;
    let _e441 = CommaCount;
    output[u32(49i)] = u32(_e441);
    let _e446 = Disabled;
    output[u32(50i)] = u32(_e446);
    let _e451 = Enabled;
    output[u32(51i)] = u32(_e451);
    let _e456 = NaNCondition;
    output[u32(52i)] = u32(_e456);
}
