struct type_5 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input_1: array<array<i32, 3>>;
@group(0) @binding(1)
var<storage, read_write> output_1: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_5;

@compute @workgroup_size(4, 1, 1)
fn pointer_braced_assignment(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var input: array<u32, 2>;
    var output: array<u32, 2>;
    var local: array<u32, 2>;
    var a: array<i32, 3>;
    var b: array<i32, 3>;
    var p: array<u32, 2>;
    var q: array<u32, 2>;
    var local_1: array<u32, 2>;
    var local_2: array<u32, 2>;
    var local_3: bool;
    var local_4: array<u32, 2>;
    var local_5: u32;
    var local_6: array<u32, 2>;
    var local_7: bool;
    var local_8: array<u32, 2>;
    var local_9: u32;
    var local_10: array<u32, 2>;
    var local_11: bool;
    var saved: array<u32, 2>;
    var local_12: array<u32, 2>;
    var local_13: array<u32, 2>;
    var local_14: u32;
    var local_15: array<u32, 2>;
    var local_16: u32;
    var local_17: array<u32, 2>;
    var local_18: u32;
    var local_19: array<u32, 2>;
    var local_20: u32;
    var order: u32;
    var local_21: u32;
    var local_22: array<u32, 2>;
    var local_23: u32;
    var local_24: array<u32, 2>;
    var local_25: u32;
    var local_26: array<u32, 2>;
    var local_27: u32;
    var local_28: u32;
    var local_29: u32;
    var local_30: u32;
    var local_31: u32;
    var local_32: array<u32, 2>;
    var chosen: array<u32, 2>;
    var local_33: array<u32, 2>;
    var local_34: array<u32, 2>;
    var local_35: u32;
    var local_36: array<u32, 2>;
    var local_37: array<u32, 2>;
    var local_38: u32;
    var local_39: array<u32, 2>;
    var local_40: array<u32, 2>;
    var local_41: u32;
    var local_42: array<u32, 2>;
    var local_43: u32;
    var local_44: array<u32, 2>;
    var local_45: u32;
    var local_46: array<u32, 2>;
    var local_47: u32;
    var local_48: array<u32, 2>;
    var local_49: u32;
    var local_50: array<u32, 2>;
    var local_51: u32;
    var local_52: u32;
    var local_53: array<u32, 2>;
    var local_54: array<u32, 2>;
    var local_55: u32;
    var local_56: array<u32, 2>;
    var local_57: u32;
    var local_58: array<u32, 2>;
    var local_59: array<u32, 2>;
    var local_60: u32;
    var local_61: array<u32, 2>;
    var local_62: u32;
    var row: array<u32, 2>;
    var cursor: u32;
    var local_63: array<u32, 2>;
    var local_64: array<u32, 2>;
    var local_65: u32;
    var local_66: array<u32, 2>;
    var local_67: u32;
    var local_68: array<u32, 2>;
    var local_69: u32;
    var readonly_: array<u32, 2>;
    var local_70: array<u32, 2>;
    var local_71: array<u32, 2>;
    var local_72: u32;
    var local_73: array<u32, 2>;
    var local_74: array<u32, 2>;
    var local_75: u32;
    var local_76: array<u32, 2>;
    var local_77: array<u32, 2>;
    var local_78: u32;
    var local_79: array<u32, 2>;
    var local_80: bool;
    var local_81: array<u32, 2>;
    var local_82: u32;
    var local_83: array<u32, 2>;
    var local_84: array<u32, 2>;
    var local_85: u32;
    var local_86: array<u32, 2>;
    var local_87: u32;
    var local_88: u32;
    var value: array<u32, 2>;
    var local_89: array<u32, 2>;
    var local_90: u32;
    var local_91: array<u32, 2>;
    var local_92: i32;
    var local_93: array<u32, 2>;
    var local_94: u32;
    var local_95: u32;
    var local_96: array<u32, 2>;
    var local_97: array<u32, 2>;
    var local_98: array<u32, 2>;
    var local_99: u32;
    var local_100: u32;
    var local_101: array<u32, 2>;
    var local_102: array<u32, 2>;
    var local_103: array<u32, 2>;
    var local_104: u32;
    var local_105: u32;
    var local_106: array<u32, 2>;
    var local_107: array<u32, 2>;
    var local_108: array<u32, 2>;
    var local_109: u32;
    var local_110: u32;
    var local_111: array<u32, 2>;
    var local_112: array<u32, 2>;
    var local_113: array<u32, 2>;
    var local_114: array<u32, 2>;
    var local_115: u32;
    var local_116: u32;
    var local_117: i32;
    var local_118: array<u32, 2>;
    var local_119: u32;
    var local_120: u32;
    var local_121: array<u32, 2>;
    var local_122: u32;
    var local_123: u32;
    var local_124: i32;
    var local_125: array<u32, 2>;
    var local_126: u32;
    var local_127: u32;
    var local_128: array<u32, 2>;
    var local_129: array<u32, 2>;
    var local_130: u32;
    var local_131: u32;
    var local_132: array<u32, 2>;
    var local_133: u32;
    var local_134: u32;
    var local_135: i32;
    var local_136: array<u32, 2>;
    var local_137: u32;
    var local_138: u32;
    var local_139: array<u32, 2>;
    var local_140: u32;
    var local_141: u32;
    var local_142: array<u32, 2>;
    var local_143: u32;
    var local_144: u32;
    var local_145: array<u32, 2>;
    var local_146: u32;
    var local_147: u32;
    var local_148: i32;
    var local_149: array<u32, 2>;
    var local_150: u32;
    var local_151: u32;
    var local_152: array<u32, 2>;
    var local_153: u32;
    var local_154: u32;
    var local_155: i32;
    var local_156: array<u32, 2>;
    var local_157: u32;
    var local_158: u32;
    var local_159: array<u32, 2>;
    var local_160: u32;
    var local_161: u32;
    var local_162: array<u32, 2>;
    var local_163: u32;
    var local_164: u32;
    var local_165: array<u32, 2>;
    var local_166: u32;
    var local_167: u32;
    var local_168: array<u32, 2>;
    var local_169: u32;
    var local_170: u32;
    var local_171: array<u32, 2>;
    var local_172: u32;
    var local_173: u32;
    var local_174: array<u32, 2>;
    var local_175: u32;
    var local_176: u32;
    var local_177: array<u32, 2>;
    var local_178: array<u32, 2>;
    var local_179: u32;
    var local_180: u32;
    var local_181: array<u32, 2>;
    var local_182: u32;
    var local_183: u32;
    var local_184: array<u32, 2>;
    var local_185: u32;
    var local_186: u32;
    var local_187: i32;
    var local_188: array<u32, 2>;
    var local_189: u32;
    var local_190: u32;
    var local_191: array<u32, 2>;
    var local_192: u32;
    var local_193: u32;
    var local_194: i32;
    var local_195: array<u32, 2>;
    var local_196: u32;
    var local_197: u32;
    var local_198: array<u32, 2>;
    var local_199: array<u32, 2>;
    var local_200: u32;
    var local_201: u32;
    var local_202: i32;
    var local_203: array<u32, 2>;
    var local_204: u32;
    var local_205: u32;
    var local_206: array<u32, 2>;
    var local_207: u32;
    var local_208: u32;
    var local_209: array<u32, 2>;
    var local_210: array<u32, 2>;
    var local_211: u32;
    var local_212: u32;
    var local_213: i32;
    var local_214: array<u32, 2>;
    var local_215: u32;
    var local_216: u32;
    var local_217: array<u32, 2>;
    var local_218: u32;
    var local_219: u32;
    var local_220: i32;
    var local_221: array<u32, 2>;
    var local_222: u32;
    var local_223: u32;
    var local_224: array<u32, 2>;
    var local_225: array<u32, 2>;
    var local_226: array<u32, 2>;
    var local_227: u32;
    var local_228: u32;
    var local_229: array<u32, 2>;
    var local_230: array<u32, 2>;
    var local_231: u32;
    var local_232: u32;
    var local_233: i32;
    var local_234: array<u32, 2>;
    var local_235: u32;
    var local_236: u32;
    var local_237: array<u32, 2>;
    var local_238: u32;
    var local_239: u32;
    var local_240: i32;
    var local_241: array<u32, 2>;
    var local_242: u32;
    var local_243: u32;

    input = array<u32, 2>();
    input[0] = 2u;
    input[1] = 0u;
    output = array<u32, 2>();
    output[0] = 3u;
    output[1] = 0u;
    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let _e24 = input;
    local = _e24;
    let _e28 = local;
    local_93 = _e28;
    let _e31 = local_93[1];
    local_93[1] = (_e31 + lane);
    let _e35 = local_93[0];
    local_94 = u32(_e35);
    let _e39 = local_93[1];
    local_95 = u32(_e39);
    let _e42 = local_95;
    let _e46 = input_1[_e42][u32(0i)];
    let seed = u32(_e46);
    let base = (4u + (lane * 28u));
    a[0] = i32(seed);
    a[1] = i32((seed + 1u));
    a[2] = i32((seed + 2u));
    b[0] = i32((seed + 10u));
    b[1] = i32((seed + 11u));
    b[2] = i32((seed + 12u));
    p = array<u32, 2>();
    p[0] = 4u;
    p[1] = 0u;
    q = array<u32, 2>();
    q[0] = 5u;
    q[1] = 0u;
    local_96 = array<u32, 2>();
    local_96[0] = 1u;
    let _e92 = local_96;
    p = _e92;
    let _e94 = p;
    local_2 = _e94;
    let _e96 = local_2;
    local_97 = _e96;
    let _e99 = local_97[0];
    local_3 = (_e99 == 1u);
    let _e103 = local_3;
    let _e106 = output;
    local_1 = _e106;
    let _e108 = local_1;
    local_98 = _e108;
    let _e111 = local_98[1];
    local_98[1] = (_e111 + base);
    let _e115 = local_98[0];
    local_99 = u32(_e115);
    let _e119 = local_98[1];
    local_100 = u32(_e119);
    let _e122 = local_100;
    output_1[_e122] = u32(_e103);
    local_101 = array<u32, 2>();
    local_101[0] = 1u;
    let _e129 = local_101;
    p = _e129;
    let _e130 = p;
    local_6 = _e130;
    let _e132 = local_6;
    local_102 = _e132;
    let _e135 = local_102[0];
    local_7 = (_e135 == 1u);
    let _e139 = local_7;
    let _e141 = output;
    local_4 = _e141;
    local_5 = u32((base + 1u));
    let _e147 = local_4;
    local_103 = _e147;
    let _e149 = local_5;
    let _e151 = local_103[1];
    local_103[1] = (_e151 + _e149);
    let _e155 = local_103[0];
    local_104 = u32(_e155);
    let _e159 = local_103[1];
    local_105 = u32(_e159);
    let _e162 = local_105;
    output_1[_e162] = u32(_e139);
    local_106 = array<u32, 2>();
    local_106[0] = 1u;
    let _e168 = local_106;
    p = _e168;
    let _e169 = p;
    local_10 = _e169;
    let _e171 = local_10;
    local_107 = _e171;
    let _e174 = local_107[0];
    local_11 = (_e174 == 1u);
    let _e178 = local_11;
    let _e180 = output;
    local_8 = _e180;
    local_9 = u32((base + 2u));
    let _e186 = local_8;
    local_108 = _e186;
    let _e188 = local_9;
    let _e190 = local_108[1];
    local_108[1] = (_e190 + _e188);
    let _e194 = local_108[0];
    local_109 = u32(_e194);
    let _e198 = local_108[1];
    local_110 = u32(_e198);
    let _e201 = local_110;
    output_1[_e201] = u32(_e178);
    local_111 = array<u32, 2>();
    local_111[0] = 4u;
    local_111[1] = 0u;
    let _e209 = local_111;
    p = _e209;
    saved = array<u32, 2>();
    saved[0] = 1u;
    let _e214 = p;
    local_12 = _e214;
    let _e216 = local_12;
    local_112 = _e216;
    let _e218 = local_112;
    saved = _e218;
    local_113 = array<u32, 2>();
    local_113[0] = 5u;
    local_113[1] = 0u;
    let _e226 = local_113;
    p = _e226;
    let _e227 = saved;
    local_15 = _e227;
    local_16 = u32(1i);
    let _e232 = local_15;
    local_114 = _e232;
    let _e234 = local_16;
    let _e236 = local_114[1];
    local_114[1] = (_e236 + _e234);
    let _e240 = local_114[0];
    local_115 = u32(_e240);
    let _e244 = local_114[1];
    local_116 = u32(_e244);
    local_117 = i32();
    let _e249 = local_115;
    switch _e249 {
        case 5u: {
            let _e250 = local_116;
            let _e252 = b[_e250];
            local_117 = _e252;
        }
        case 4u: {
            let _e253 = local_116;
            let _e255 = a[_e253];
            local_117 = _e255;
        }
        default: {
        }
    }
    let _e256 = local_117;
    let _e258 = output;
    local_13 = _e258;
    local_14 = u32((base + 3u));
    let _e264 = local_13;
    local_118 = _e264;
    let _e266 = local_14;
    let _e268 = local_118[1];
    local_118[1] = (_e268 + _e266);
    let _e272 = local_118[0];
    local_119 = u32(_e272);
    let _e276 = local_118[1];
    local_120 = u32(_e276);
    let _e279 = local_120;
    output_1[_e279] = u32(_e256);
    let _e281 = p;
    local_19 = _e281;
    local_20 = u32(1i);
    let _e286 = local_19;
    local_121 = _e286;
    let _e288 = local_20;
    let _e290 = local_121[1];
    local_121[1] = (_e290 + _e288);
    let _e294 = local_121[0];
    local_122 = u32(_e294);
    let _e298 = local_121[1];
    local_123 = u32(_e298);
    local_124 = i32();
    let _e303 = local_122;
    switch _e303 {
        case 5u: {
            let _e304 = local_123;
            let _e306 = b[_e304];
            local_124 = _e306;
        }
        case 4u: {
            let _e307 = local_123;
            let _e309 = a[_e307];
            local_124 = _e309;
        }
        default: {
        }
    }
    let _e310 = local_124;
    let _e312 = output;
    local_17 = _e312;
    local_18 = u32((base + 4u));
    let _e318 = local_17;
    local_125 = _e318;
    let _e320 = local_18;
    let _e322 = local_125[1];
    local_125[1] = (_e322 + _e320);
    let _e326 = local_125[0];
    local_126 = u32(_e326);
    let _e330 = local_125[1];
    local_127 = u32(_e330);
    let _e333 = local_127;
    output_1[_e333] = u32(_e310);
    order = 0u;
    let _e337 = order;
    order = ((_e337 * 10u) + 2u);
    local_21 = u32(1i);
    let _e345 = order;
    order = ((_e345 * 10u) + 1u);
    local_128 = array<u32, 2>();
    local_128[0] = 4u;
    local_128[1] = 0u;
    let _e356 = local_21;
    let _e358 = local_128[1];
    local_128[1] = (_e358 + _e356);
    let _e361 = local_128;
    p = _e361;
    let _e362 = order;
    let _e363 = output;
    local_22 = _e363;
    local_23 = u32((base + 5u));
    let _e369 = local_22;
    local_129 = _e369;
    let _e371 = local_23;
    let _e373 = local_129[1];
    local_129[1] = (_e373 + _e371);
    let _e377 = local_129[0];
    local_130 = u32(_e377);
    let _e381 = local_129[1];
    local_131 = u32(_e381);
    let _e384 = local_131;
    output_1[_e384] = _e362;
    let _e386 = p;
    local_26 = _e386;
    let _e388 = local_26;
    local_132 = _e388;
    let _e391 = local_132[0];
    local_133 = u32(_e391);
    let _e395 = local_132[1];
    local_134 = u32(_e395);
    local_135 = i32();
    let _e400 = local_133;
    switch _e400 {
        case 5u: {
            let _e401 = local_134;
            let _e403 = b[_e401];
            local_135 = _e403;
        }
        case 4u: {
            let _e404 = local_134;
            let _e406 = a[_e404];
            local_135 = _e406;
        }
        default: {
        }
    }
    let _e407 = local_135;
    let _e409 = output;
    local_24 = _e409;
    local_25 = u32((base + 6u));
    let _e415 = local_24;
    local_136 = _e415;
    let _e417 = local_25;
    let _e419 = local_136[1];
    local_136[1] = (_e419 + _e417);
    let _e423 = local_136[0];
    local_137 = u32(_e423);
    let _e427 = local_136[1];
    local_138 = u32(_e427);
    let _e430 = local_138;
    output_1[_e430] = u32(_e407);
    let flag = ((lane & 1u) != 0u);
    local_29 = u32(2i);
    if flag {
        local_28 = 5u;
        local_27 = 1u;
    } else {
        local_28 = 7u;
        local_27 = 0u;
    }
    let _e448 = local_28;
    switch _e448 {
        case 5u: {
            local_87 = 6u;
        }
        default: {
            local_87 = 19u;
        }
    }
    local_139 = array<u32, 2>();
    local_139[0] = 4u;
    local_139[1] = 0u;
    let _e459 = local_29;
    let _e461 = local_139[1];
    local_139[1] = (_e461 + _e459);
    let _e465 = local_87;
    switch _e465 {
        case 6u: {
            local_140 = 6u;
        }
        default: {
            local_140 = 22u;
        }
    }
    let _e471 = local_140;
    switch _e471 {
        case 6u: {
            let _e472 = local_139;
            p = _e472;
        }
        default: {
            let _e473 = local_139;
            q = _e473;
        }
    }
    if flag {
        local_31 = 5u;
        local_30 = 1u;
    } else {
        local_31 = 7u;
        local_30 = 0u;
    }
    let _e484 = local_31;
    switch _e484 {
        case 5u: {
            local_88 = 6u;
        }
        default: {
            local_88 = 19u;
        }
    }
    let _e490 = local_88;
    switch _e490 {
        case 6u: {
            local_141 = 6u;
        }
        default: {
            local_141 = 22u;
        }
    }
    let _e496 = local_141;
    switch _e496 {
        case 6u: {
            let _e497 = p;
            local_32 = _e497;
        }
        default: {
            let _e500 = q;
            local_32 = _e500;
        }
    }
    let _e503 = local_32;
    chosen = _e503;
    let _e507 = i32((70u + lane));
    let _e509 = chosen;
    local_33 = _e509;
    let _e511 = local_33;
    local_142 = _e511;
    let _e514 = local_142[0];
    local_143 = u32(_e514);
    let _e518 = local_142[1];
    local_144 = u32(_e518);
    let _e521 = local_143;
    switch _e521 {
        case 5u: {
            let _e522 = local_144;
            b[_e522] = _e507;
        }
        case 4u: {
            let _e524 = local_144;
            a[_e524] = _e507;
        }
        default: {
        }
    }
    let _e526 = p;
    local_36 = _e526;
    let _e528 = local_36;
    local_145 = _e528;
    let _e531 = local_145[0];
    local_146 = u32(_e531);
    let _e535 = local_145[1];
    local_147 = u32(_e535);
    local_148 = i32();
    let _e540 = local_146;
    switch _e540 {
        case 5u: {
            let _e541 = local_147;
            let _e543 = b[_e541];
            local_148 = _e543;
        }
        case 4u: {
            let _e544 = local_147;
            let _e546 = a[_e544];
            local_148 = _e546;
        }
        default: {
        }
    }
    let _e547 = local_148;
    let _e549 = output;
    local_34 = _e549;
    local_35 = u32((base + 7u));
    let _e555 = local_34;
    local_149 = _e555;
    let _e557 = local_35;
    let _e559 = local_149[1];
    local_149[1] = (_e559 + _e557);
    let _e563 = local_149[0];
    local_150 = u32(_e563);
    let _e567 = local_149[1];
    local_151 = u32(_e567);
    let _e570 = local_151;
    output_1[_e570] = u32(_e547);
    let _e573 = q;
    local_39 = _e573;
    let _e575 = local_39;
    local_152 = _e575;
    let _e578 = local_152[0];
    local_153 = u32(_e578);
    let _e582 = local_152[1];
    local_154 = u32(_e582);
    let _e585 = local_153;
    switch _e585 {
        case 5u: {
            let _e586 = local_154;
            let _e588 = b[_e586];
            local_155 = _e588;
        }
        default: {
            let _e590 = local_154;
            let _e592 = a[_e590];
            local_155 = _e592;
        }
    }
    let _e595 = local_155;
    let _e597 = output;
    local_37 = _e597;
    local_38 = u32((base + 8u));
    let _e603 = local_37;
    local_156 = _e603;
    let _e605 = local_38;
    let _e607 = local_156[1];
    local_156[1] = (_e607 + _e605);
    let _e611 = local_156[0];
    local_157 = u32(_e611);
    let _e615 = local_156[1];
    local_158 = u32(_e615);
    let _e618 = local_158;
    output_1[_e618] = u32(_e595);
    let _e622 = a[0i];
    let _e624 = output;
    local_40 = _e624;
    local_41 = u32((base + 9u));
    let _e630 = local_40;
    local_159 = _e630;
    let _e632 = local_41;
    let _e634 = local_159[1];
    local_159[1] = (_e634 + _e632);
    let _e638 = local_159[0];
    local_160 = u32(_e638);
    let _e642 = local_159[1];
    local_161 = u32(_e642);
    let _e645 = local_161;
    output_1[_e645] = u32(_e622);
    let _e649 = a[1i];
    let _e651 = output;
    local_42 = _e651;
    local_43 = u32((base + 10u));
    let _e657 = local_42;
    local_162 = _e657;
    let _e659 = local_43;
    let _e661 = local_162[1];
    local_162[1] = (_e661 + _e659);
    let _e665 = local_162[0];
    local_163 = u32(_e665);
    let _e669 = local_162[1];
    local_164 = u32(_e669);
    let _e672 = local_164;
    output_1[_e672] = u32(_e649);
    let _e676 = a[2i];
    let _e678 = output;
    local_44 = _e678;
    local_45 = u32((base + 11u));
    let _e684 = local_44;
    local_165 = _e684;
    let _e686 = local_45;
    let _e688 = local_165[1];
    local_165[1] = (_e688 + _e686);
    let _e692 = local_165[0];
    local_166 = u32(_e692);
    let _e696 = local_165[1];
    local_167 = u32(_e696);
    let _e699 = local_167;
    output_1[_e699] = u32(_e676);
    let _e703 = b[0i];
    let _e705 = output;
    local_46 = _e705;
    local_47 = u32((base + 12u));
    let _e711 = local_46;
    local_168 = _e711;
    let _e713 = local_47;
    let _e715 = local_168[1];
    local_168[1] = (_e715 + _e713);
    let _e719 = local_168[0];
    local_169 = u32(_e719);
    let _e723 = local_168[1];
    local_170 = u32(_e723);
    let _e726 = local_170;
    output_1[_e726] = u32(_e703);
    let _e730 = b[1i];
    let _e732 = output;
    local_48 = _e732;
    local_49 = u32((base + 13u));
    let _e738 = local_48;
    local_171 = _e738;
    let _e740 = local_49;
    let _e742 = local_171[1];
    local_171[1] = (_e742 + _e740);
    let _e746 = local_171[0];
    local_172 = u32(_e746);
    let _e750 = local_171[1];
    local_173 = u32(_e750);
    let _e753 = local_173;
    output_1[_e753] = u32(_e730);
    let _e757 = b[2i];
    let _e759 = output;
    local_50 = _e759;
    local_51 = u32((base + 14u));
    let _e765 = local_50;
    local_174 = _e765;
    let _e767 = local_51;
    let _e769 = local_174[1];
    local_174[1] = (_e769 + _e767);
    let _e773 = local_174[0];
    local_175 = u32(_e773);
    let _e777 = local_174[1];
    local_176 = u32(_e777);
    let _e780 = local_176;
    output_1[_e780] = u32(_e757);
    let _e784 = i32((90u + lane));
    local_52 = u32(1i);
    local_177 = array<u32, 2>();
    local_177[0] = 5u;
    local_177[1] = 0u;
    let _e794 = local_52;
    let _e796 = local_177[1];
    local_177[1] = (_e796 + _e794);
    let _e799 = local_177;
    p = _e799;
    let _e800 = p;
    local_53 = _e800;
    let _e802 = local_53;
    local_178 = _e802;
    let _e805 = local_178[0];
    local_179 = u32(_e805);
    let _e809 = local_178[1];
    local_180 = u32(_e809);
    let _e812 = local_179;
    switch _e812 {
        case 5u: {
            let _e813 = local_180;
            b[_e813] = _e784;
        }
        case 4u: {
            let _e815 = local_180;
            a[_e815] = _e784;
        }
        default: {
        }
    }
    let _e819 = b[1i];
    let _e821 = output;
    local_54 = _e821;
    local_55 = u32((base + 15u));
    let _e827 = local_54;
    local_181 = _e827;
    let _e829 = local_55;
    let _e831 = local_181[1];
    local_181[1] = (_e831 + _e829);
    let _e835 = local_181[0];
    local_182 = u32(_e835);
    let _e839 = local_181[1];
    local_183 = u32(_e839);
    let _e842 = local_183;
    output_1[_e842] = u32(_e819);
    let _e844 = p;
    local_58 = _e844;
    let _e846 = local_58;
    local_184 = _e846;
    let _e849 = local_184[0];
    local_185 = u32(_e849);
    let _e853 = local_184[1];
    local_186 = u32(_e853);
    local_187 = i32();
    let _e858 = local_185;
    switch _e858 {
        case 5u: {
            let _e859 = local_186;
            let _e861 = b[_e859];
            local_187 = _e861;
        }
        case 4u: {
            let _e862 = local_186;
            let _e864 = a[_e862];
            local_187 = _e864;
        }
        default: {
        }
    }
    let _e865 = local_187;
    let _e867 = output;
    local_56 = _e867;
    local_57 = u32((base + 16u));
    let _e873 = local_56;
    local_188 = _e873;
    let _e875 = local_57;
    let _e877 = local_188[1];
    local_188[1] = (_e877 + _e875);
    let _e881 = local_188[0];
    local_189 = u32(_e881);
    let _e885 = local_188[1];
    local_190 = u32(_e885);
    let _e888 = local_190;
    output_1[_e888] = u32(_e865);
    let _e890 = saved;
    local_61 = _e890;
    local_62 = u32(1i);
    let _e895 = local_61;
    local_191 = _e895;
    let _e897 = local_62;
    let _e899 = local_191[1];
    local_191[1] = (_e899 + _e897);
    let _e903 = local_191[0];
    local_192 = u32(_e903);
    let _e907 = local_191[1];
    local_193 = u32(_e907);
    local_194 = i32();
    let _e912 = local_192;
    switch _e912 {
        case 5u: {
            let _e913 = local_193;
            let _e915 = b[_e913];
            local_194 = _e915;
        }
        case 4u: {
            let _e916 = local_193;
            let _e918 = a[_e916];
            local_194 = _e918;
        }
        default: {
        }
    }
    let _e919 = local_194;
    let _e921 = output;
    local_59 = _e921;
    local_60 = u32((base + 17u));
    let _e927 = local_59;
    local_195 = _e927;
    let _e929 = local_60;
    let _e931 = local_195[1];
    local_195[1] = (_e931 + _e929);
    let _e935 = local_195[0];
    local_196 = u32(_e935);
    let _e939 = local_195[1];
    local_197 = u32(_e939);
    let _e942 = local_197;
    output_1[_e942] = u32(_e919);
    row = array<u32, 2>();
    row[0] = 1u;
    cursor = lane;
    let _e949 = input;
    local_63 = _e949;
    let _e951 = cursor;
    cursor = (_e951 + u32(1i));
    let _e955 = local_63;
    local_198 = _e955;
    let _e958 = local_198[1];
    local_198[1] = (_e958 + _e951);
    let _e961 = local_198;
    row = _e961;
    let _e963 = row;
    local_66 = _e963;
    local_67 = u32(0i);
    let _e970 = local_66;
    local_199 = _e970;
    let _e972 = local_67;
    let _e974 = local_199[1];
    local_199[1] = (_e974 + _e972);
    let _e978 = local_199[0];
    local_200 = u32(_e978);
    let _e982 = local_199[1];
    local_201 = u32(_e982);
    local_202 = i32();
    let _e987 = local_200;
    switch _e987 {
        case 2u: {
            let _e988 = local_201;
            let _e991 = input_1[_e988][u32(2i)];
            local_202 = _e991;
        }
        default: {
        }
    }
    let _e992 = local_202;
    let _e994 = output;
    local_64 = _e994;
    local_65 = u32((base + 18u));
    let _e1000 = local_64;
    local_203 = _e1000;
    let _e1002 = local_65;
    let _e1004 = local_203[1];
    local_203[1] = (_e1004 + _e1002);
    let _e1008 = local_203[0];
    local_204 = u32(_e1008);
    let _e1012 = local_203[1];
    local_205 = u32(_e1012);
    let _e1015 = local_205;
    output_1[_e1015] = u32(_e992);
    let _e1017 = cursor;
    let _e1018 = output;
    local_68 = _e1018;
    local_69 = u32((base + 19u));
    let _e1024 = local_68;
    local_206 = _e1024;
    let _e1026 = local_69;
    let _e1028 = local_206[1];
    local_206[1] = (_e1028 + _e1026);
    let _e1032 = local_206[0];
    local_207 = u32(_e1032);
    let _e1036 = local_206[1];
    local_208 = u32(_e1036);
    let _e1039 = local_208;
    output_1[_e1039] = _e1017;
    readonly_ = array<u32, 2>();
    readonly_[0] = 1u;
    let _e1045 = saved;
    local_70 = _e1045;
    let _e1047 = local_70;
    local_209 = _e1047;
    let _e1049 = local_209;
    readonly_ = _e1049;
    let _e1051 = readonly_;
    local_73 = _e1051;
    let _e1053 = local_73;
    local_210 = _e1053;
    let _e1056 = local_210[0];
    local_211 = u32(_e1056);
    let _e1060 = local_210[1];
    local_212 = u32(_e1060);
    local_213 = i32();
    let _e1065 = local_211;
    switch _e1065 {
        case 5u: {
            let _e1066 = local_212;
            let _e1068 = b[_e1066];
            local_213 = _e1068;
        }
        case 4u: {
            let _e1069 = local_212;
            let _e1071 = a[_e1069];
            local_213 = _e1071;
        }
        default: {
        }
    }
    let _e1072 = local_213;
    let _e1074 = output;
    local_71 = _e1074;
    local_72 = u32((base + 20u));
    let _e1080 = local_71;
    local_214 = _e1080;
    let _e1082 = local_72;
    let _e1084 = local_214[1];
    local_214[1] = (_e1084 + _e1082);
    let _e1088 = local_214[0];
    local_215 = u32(_e1088);
    let _e1092 = local_214[1];
    local_216 = u32(_e1092);
    let _e1095 = local_216;
    output_1[_e1095] = u32(_e1072);
    let _e1097 = chosen;
    local_76 = _e1097;
    let _e1099 = local_76;
    local_217 = _e1099;
    let _e1102 = local_217[0];
    local_218 = u32(_e1102);
    let _e1106 = local_217[1];
    local_219 = u32(_e1106);
    local_220 = i32();
    let _e1111 = local_218;
    switch _e1111 {
        case 5u: {
            let _e1112 = local_219;
            let _e1114 = b[_e1112];
            local_220 = _e1114;
        }
        case 4u: {
            let _e1115 = local_219;
            let _e1117 = a[_e1115];
            local_220 = _e1117;
        }
        default: {
        }
    }
    let _e1118 = local_220;
    let _e1120 = output;
    local_74 = _e1120;
    local_75 = u32((base + 21u));
    let _e1126 = local_74;
    local_221 = _e1126;
    let _e1128 = local_75;
    let _e1130 = local_221[1];
    local_221[1] = (_e1130 + _e1128);
    let _e1134 = local_221[0];
    local_222 = u32(_e1134);
    let _e1138 = local_221[1];
    local_223 = u32(_e1138);
    let _e1141 = local_223;
    output_1[_e1141] = u32(_e1118);
    local_224 = array<u32, 2>();
    local_224[0] = 1u;
    let _e1147 = local_224;
    p = _e1147;
    let _e1148 = p;
    local_79 = _e1148;
    let _e1150 = local_79;
    local_225 = _e1150;
    let _e1153 = local_225[0];
    local_80 = (_e1153 == 1u);
    let _e1157 = local_80;
    let _e1159 = output;
    local_77 = _e1159;
    local_78 = u32((base + 22u));
    let _e1165 = local_77;
    local_226 = _e1165;
    let _e1167 = local_78;
    let _e1169 = local_226[1];
    local_226[1] = (_e1169 + _e1167);
    let _e1173 = local_226[0];
    local_227 = u32(_e1173);
    let _e1177 = local_226[1];
    local_228 = u32(_e1177);
    let _e1180 = local_228;
    output_1[_e1180] = u32(_e1157);
    let _e1182 = saved;
    local_83 = _e1182;
    local_90 = u32();
    local_92 = i32();
    let _e1188 = local_83;
    value = _e1188;
    let _e1191 = value;
    local_89 = _e1191;
    local_90 = u32(1i);
    let _e1196 = local_89;
    local_229 = _e1196;
    let _e1198 = local_90;
    let _e1200 = local_229[1];
    local_229[1] = (_e1200 + _e1198);
    let _e1203 = local_229;
    value = _e1203;
    let _e1204 = value;
    local_91 = _e1204;
    let _e1206 = local_91;
    local_230 = _e1206;
    let _e1209 = local_230[0];
    local_231 = u32(_e1209);
    let _e1213 = local_230[1];
    local_232 = u32(_e1213);
    local_233 = i32();
    let _e1218 = local_231;
    switch _e1218 {
        case 5u: {
            let _e1219 = local_232;
            let _e1221 = b[_e1219];
            local_233 = _e1221;
        }
        case 4u: {
            let _e1222 = local_232;
            let _e1224 = a[_e1222];
            local_233 = _e1224;
        }
        default: {
        }
    }
    let _e1225 = local_233;
    local_92 = _e1225;
    let _e1227 = local_92;
    let _e1229 = output;
    local_81 = _e1229;
    local_82 = u32((base + 23u));
    let _e1235 = local_81;
    local_234 = _e1235;
    let _e1237 = local_82;
    let _e1239 = local_234[1];
    local_234[1] = (_e1239 + _e1237);
    let _e1243 = local_234[0];
    local_235 = u32(_e1243);
    let _e1247 = local_234[1];
    local_236 = u32(_e1247);
    let _e1250 = local_236;
    output_1[_e1250] = u32(_e1227);
    let _e1252 = saved;
    local_86 = _e1252;
    let _e1254 = local_86;
    local_237 = _e1254;
    let _e1257 = local_237[0];
    local_238 = u32(_e1257);
    let _e1261 = local_237[1];
    local_239 = u32(_e1261);
    local_240 = i32();
    let _e1266 = local_238;
    switch _e1266 {
        case 5u: {
            let _e1267 = local_239;
            let _e1269 = b[_e1267];
            local_240 = _e1269;
        }
        case 4u: {
            let _e1270 = local_239;
            let _e1272 = a[_e1270];
            local_240 = _e1272;
        }
        default: {
        }
    }
    let _e1273 = local_240;
    let _e1275 = output;
    local_84 = _e1275;
    local_85 = u32((base + 24u));
    let _e1281 = local_84;
    local_241 = _e1281;
    let _e1283 = local_85;
    let _e1285 = local_241[1];
    local_241[1] = (_e1285 + _e1283);
    let _e1289 = local_241[0];
    local_242 = u32(_e1289);
    let _e1293 = local_241[1];
    local_243 = u32(_e1293);
    let _e1296 = local_243;
    output_1[_e1296] = u32(_e1273);
}
