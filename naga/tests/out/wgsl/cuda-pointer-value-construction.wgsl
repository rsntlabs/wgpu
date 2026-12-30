@group(0) @binding(0)
var<storage, read_write> output_1: array<u32>;
var<workgroup> shared_: array<u32, 3>;

fn absent_unsigned_u002a() -> u32 {
    var value_2: array<u32, 2>;
    var local_253: array<u32, 2>;
    var local_254: bool;
    var local_255: u32;
    var local_256: array<u32, 2>;

    value_2 = array<u32, 2>();
    value_2[0] = 1u;
    let _e6 = value_2;
    local_253 = _e6;
    let _e9 = local_253;
    local_256 = _e9;
    let _e11 = local_256[0];
    local_254 = (_e11 != 1u);
    let _e14 = local_254;
    if _e14 {
        local_255 = 37u;
    } else {
        local_255 = 41u;
    }
    let _e20 = local_255;
    return _e20;
}

fn absent_const_u0020_unsigned_u002a() -> u32 {
    var value_3: array<u32, 2>;
    var local_257: array<u32, 2>;
    var local_258: bool;
    var local_259: u32;
    var local_260: array<u32, 2>;

    value_3 = array<u32, 2>();
    value_3[0] = 1u;
    let _e6 = value_3;
    local_257 = _e6;
    let _e9 = local_257;
    local_260 = _e9;
    let _e11 = local_260[0];
    local_258 = (_e11 != 1u);
    let _e14 = local_258;
    if _e14 {
        local_259 = 37u;
    } else {
        local_259 = 41u;
    }
    let _e20 = local_259;
    return _e20;
}

@compute @workgroup_size(1, 1, 1)
fn pointer_value_construction() {
    var output: array<u32, 2>;
    var local: array<u32, 4>;
    var local_1: u32;
    var local_2: u32;
    var local_3: u32;
    var empty: array<u32, 2>;
    var braced_empty: array<u32, 2>;
    var from_zero: array<u32, 2>;
    var from_braced_zero: array<u32, 2>;
    var qualified_null: array<u32, 2>;
    var cast_null: array<u32, 2>;
    var cursor: array<u32, 2>;
    var functional: array<u32, 2>;
    var local_4: u32;
    var braced: array<u32, 2>;
    var local_5: u32;
    var named: array<u32, 2>;
    var local_6: u32;
    var c_style: array<u32, 2>;
    var read_functional: array<u32, 2>;
    var read_braced: array<u32, 2>;
    var read_named: array<u32, 2>;
    var read_c_style: array<u32, 2>;
    var local_7: u32;
    var fixed: array<u32, 2>;
    var mutable_copy: array<u32, 2>;
    var braced_fixed: array<u32, 2>;
    var local_8: u32;
    var local_9: u32;
    var local_10: u32;
    var local_11: u32;
    var local_12: u32;
    var local_13: u32;
    var counter: u32;
    var index: u32;
    var captured: array<u32, 2>;
    var local_14: u32;
    var frozen: array<u32, 2>;
    var selected: array<u32, 2>;
    var guarded_total: u32;
    var branch: u32;
    var local_15: u32;
    var local_16: array<u32, 2>;
    var local_17: u32;
    var local_18: u32;
    var local_19: u32;
    var local_20: u32;
    var local_21: u32;
    var saved: array<u32, 2>;
    var local_22: u32;
    var kept: array<u32, 2>;
    var old_null: array<u32, 2>;
    var local_23: u32;
    var local_24: u32;
    var local_25: u32;
    var local_26: u32;
    var local_27: u32;
    var local_28: u32;
    var local_29: u32;
    var local_30: u32;
    var local_31: u32;
    var local_32: u32;
    var local_33: u32;
    var local_34: u32;
    var local_35: u32;
    var local_36: u32;
    var local_37: u32;
    var local_38: u32;
    var local_39: u32;
    var local_40: u32;
    var local_41: u32;
    var local_42: u32;
    var local_43: u32;
    var local_44: u32;
    var local_45: u32;
    var local_46: u32;
    var local_47: u32;
    var local_48: u32;
    var local_49: u32;
    var local_50: u32;
    var local_51: u32;
    var local_52: u32;
    var local_53: u32;
    var local_54: u32;
    var local_55: u32;
    var local_56: u32;
    var local_57: u32;
    var local_58: u32;
    var local_59: u32;
    var value: array<u32, 2>;
    var amount: u32;
    var local_60: bool;
    var local_61: u32;
    var value_1: array<u32, 2>;
    var amount_1: u32;
    var local_62: bool;
    var local_63: u32;
    var source: array<u32, 2>;
    var copy: array<u32, 2>;
    var local_64: u32;
    var source_1: array<u32, 2>;
    var copy_1: array<u32, 2>;
    var local_65: u32;
    var source_2: array<u32, 2>;
    var copy_2: array<u32, 2>;
    var local_66: u32;
    var local_67: array<u32, 2>;
    var local_68: u32;
    var local_69: array<u32, 2>;
    var local_70: u32;
    var local_71: array<u32, 2>;
    var local_72: u32;
    var local_73: array<u32, 2>;
    var local_74: array<u32, 2>;
    var local_75: u32;
    var local_76: array<u32, 2>;
    var local_77: u32;
    var local_78: array<u32, 2>;
    var local_79: u32;
    var local_80: array<u32, 2>;
    var local_81: u32;
    var local_82: array<u32, 2>;
    var local_83: u32;
    var local_84: array<u32, 2>;
    var local_85: u32;
    var local_86: array<u32, 2>;
    var local_87: u32;
    var local_88: array<u32, 2>;
    var local_89: u32;
    var local_90: array<u32, 2>;
    var local_91: u32;
    var local_92: array<u32, 2>;
    var local_93: u32;
    var local_94: array<u32, 2>;
    var local_95: u32;
    var local_96: array<u32, 2>;
    var local_97: array<u32, 2>;
    var local_98: array<u32, 2>;
    var local_99: u32;
    var local_100: array<u32, 2>;
    var local_101: array<u32, 2>;
    var local_102: array<u32, 2>;
    var local_103: u32;
    var local_104: array<u32, 2>;
    var local_105: array<u32, 2>;
    var local_106: array<u32, 2>;
    var local_107: u32;
    var local_108: array<u32, 2>;
    var local_109: array<u32, 2>;
    var local_110: array<u32, 2>;
    var local_111: u32;
    var local_112: array<u32, 2>;
    var local_113: array<u32, 2>;
    var local_114: u32;
    var local_115: array<u32, 2>;
    var local_116: u32;
    var local_117: array<u32, 2>;
    var local_118: array<u32, 2>;
    var local_119: array<u32, 2>;
    var local_120: array<u32, 2>;
    var local_121: u32;
    var local_122: array<u32, 2>;
    var local_123: u32;
    var local_124: array<u32, 2>;
    var local_125: array<u32, 2>;
    var local_126: array<u32, 2>;
    var local_127: u32;
    var local_128: array<u32, 2>;
    var local_129: array<u32, 2>;
    var local_130: array<u32, 2>;
    var local_131: u32;
    var local_132: array<u32, 2>;
    var local_133: array<u32, 2>;
    var local_134: u32;
    var local_135: array<u32, 2>;
    var local_136: u32;
    var local_137: array<u32, 2>;
    var local_138: array<u32, 2>;
    var local_139: array<u32, 2>;
    var local_140: array<u32, 2>;
    var local_141: u32;
    var local_142: array<u32, 2>;
    var local_143: array<u32, 2>;
    var local_144: u32;
    var local_145: u32;
    var local_146: u32;
    var local_147: array<u32, 2>;
    var local_148: array<u32, 2>;
    var local_149: array<u32, 2>;
    var local_150: array<u32, 2>;
    var local_151: array<u32, 2>;
    var local_152: array<u32, 2>;
    var local_153: array<u32, 2>;
    var local_154: u32;
    var local_155: array<u32, 2>;
    var local_156: u32;
    var local_157: array<u32, 2>;
    var local_158: u32;
    var local_159: array<u32, 2>;
    var local_160: u32;
    var local_161: array<u32, 2>;
    var local_162: u32;
    var local_163: array<u32, 2>;
    var local_164: u32;
    var local_165: array<u32, 2>;
    var local_166: u32;
    var local_167: array<u32, 2>;
    var local_168: u32;
    var local_169: array<u32, 2>;
    var local_170: u32;
    var local_171: array<u32, 2>;
    var local_172: u32;
    var local_173: array<u32, 2>;
    var local_174: u32;
    var local_175: array<u32, 2>;
    var local_176: u32;
    var local_177: array<u32, 2>;
    var local_178: u32;
    var local_179: array<u32, 2>;
    var local_180: u32;
    var local_181: array<u32, 2>;
    var local_182: u32;
    var local_183: array<u32, 2>;
    var local_184: u32;
    var local_185: array<u32, 2>;
    var local_186: u32;
    var local_187: array<u32, 2>;
    var local_188: u32;
    var local_189: array<u32, 2>;
    var local_190: u32;
    var local_191: array<u32, 2>;
    var local_192: u32;
    var local_193: array<u32, 2>;
    var local_194: u32;
    var local_195: array<u32, 2>;
    var local_196: u32;
    var local_197: array<u32, 2>;
    var local_198: u32;
    var local_199: u32;
    var local_200: array<u32, 2>;
    var local_201: u32;
    var local_202: array<u32, 2>;
    var local_203: u32;
    var local_204: array<u32, 2>;
    var local_205: u32;
    var local_206: array<u32, 2>;
    var local_207: u32;
    var local_208: array<u32, 2>;
    var local_209: u32;
    var local_210: array<u32, 2>;
    var local_211: u32;
    var local_212: array<u32, 2>;
    var local_213: u32;
    var local_214: array<u32, 2>;
    var local_215: u32;
    var local_216: array<u32, 2>;
    var local_217: u32;
    var local_218: array<u32, 2>;
    var local_219: u32;
    var local_220: array<u32, 2>;
    var local_221: u32;
    var local_222: array<u32, 2>;
    var local_223: array<u32, 2>;
    var local_224: array<u32, 2>;
    var local_225: u32;
    var local_226: array<u32, 2>;
    var local_227: u32;
    var local_228: array<u32, 2>;
    var local_229: array<u32, 2>;
    var local_230: u32;
    var local_231: array<u32, 2>;
    var local_232: u32;
    var local_233: array<u32, 2>;
    var local_234: u32;
    var local_235: array<u32, 2>;
    var local_236: u32;
    var local_237: array<u32, 2>;
    var local_238: array<u32, 2>;
    var local_239: array<u32, 2>;
    var local_240: u32;
    var local_241: array<u32, 2>;
    var local_242: u32;
    var local_243: array<u32, 2>;
    var local_244: u32;
    var local_245: array<u32, 2>;
    var local_246: u32;
    var local_247: array<u32, 2>;
    var local_248: u32;
    var local_249: array<u32, 2>;
    var local_250: array<u32, 2>;
    var local_251: array<u32, 2>;
    var local_252: u32;

    output = array<u32, 2>();
    output[0] = 2u;
    output[1] = 0u;
    local[0] = 3u;
    local[1] = 5u;
    local[2] = 7u;
    local[3] = 11u;
    shared_[0i] = 13u;
    shared_[1i] = 17u;
    shared_[2i] = 19u;
    let _e26 = output;
    local_1 = u32(32i);
    local_67 = _e26;
    let _e31 = local_1;
    let _e33 = local_67[1];
    local_67[1] = (_e33 + _e31);
    let _e37 = local_67[0];
    local_68 = u32(_e37);
    let _e41 = local_67[1];
    output_1[u32(_e41)] = 23u;
    let _e46 = output;
    local_2 = u32(33i);
    local_69 = _e46;
    let _e51 = local_2;
    let _e53 = local_69[1];
    local_69[1] = (_e53 + _e51);
    let _e57 = local_69[0];
    local_70 = u32(_e57);
    let _e61 = local_69[1];
    output_1[u32(_e61)] = 29u;
    let _e65 = output;
    local_3 = u32(34i);
    local_71 = _e65;
    let _e70 = local_3;
    let _e72 = local_71[1];
    local_71[1] = (_e72 + _e70);
    let _e76 = local_71[0];
    local_72 = u32(_e76);
    let _e80 = local_71[1];
    output_1[u32(_e80)] = 31u;
    empty = array<u32, 2>();
    empty[0] = 1u;
    braced_empty = array<u32, 2>();
    braced_empty[0] = 1u;
    from_zero = array<u32, 2>();
    from_zero[0] = 1u;
    from_braced_zero = array<u32, 2>();
    from_braced_zero[0] = 1u;
    qualified_null = array<u32, 2>();
    qualified_null[0] = 1u;
    cast_null = array<u32, 2>();
    cast_null[0] = 1u;
    cursor = array<u32, 2>();
    cursor[0] = 3u;
    cursor[1] = 0u;
    let _e115 = cursor;
    functional = _e115;
    let _e117 = cursor;
    local_4 = u32(1i);
    braced = _e117;
    let _e122 = local_4;
    let _e124 = braced[1];
    braced[1] = (_e124 + _e122);
    let _e127 = cursor;
    local_5 = u32(2i);
    named = _e127;
    let _e132 = local_5;
    let _e134 = named[1];
    named[1] = (_e134 + _e132);
    let _e137 = cursor;
    local_6 = u32(3i);
    c_style = _e137;
    let _e142 = local_6;
    let _e144 = c_style[1];
    c_style[1] = (_e144 + _e142);
    local_73 = array<u32, 2>();
    local_73[0] = 4u;
    local_73[1] = 0u;
    let _e153 = local_73;
    cursor = _e153;
    let _e155 = functional;
    local_74 = _e155;
    let _e158 = local_74[0];
    let _e159 = u32(_e158);
    let _e161 = local_74[1];
    let _e162 = u32(_e161);
    switch _e159 {
        case 4u: {
            let _e164 = shared_[_e162];
            local_75 = _e164;
        }
        case 3u: {
            let _e167 = local[_e162];
            local_75 = _e167;
        }
        default: {
            let _e170 = output_1[_e162];
            local_75 = _e170;
        }
    }
    let _e173 = local_75;
    let _e175 = (_e173 + 2u);
    switch _e159 {
        case 4u: {
            shared_[_e162] = _e175;
        }
        case 3u: {
            local[_e162] = _e175;
        }
        default: {
            output_1[_e162] = _e175;
        }
    }
    let _e180 = braced;
    local_76 = _e180;
    let _e183 = local_76[0];
    let _e184 = u32(_e183);
    let _e186 = local_76[1];
    let _e187 = u32(_e186);
    switch _e184 {
        case 4u: {
            let _e189 = shared_[_e187];
            local_77 = _e189;
        }
        case 3u: {
            let _e192 = local[_e187];
            local_77 = _e192;
        }
        default: {
            let _e195 = output_1[_e187];
            local_77 = _e195;
        }
    }
    let _e198 = local_77;
    let _e200 = (_e198 + 3u);
    switch _e184 {
        case 4u: {
            shared_[_e187] = _e200;
        }
        case 3u: {
            local[_e187] = _e200;
        }
        default: {
            output_1[_e187] = _e200;
        }
    }
    let _e205 = named;
    local_78 = _e205;
    let _e208 = local_78[0];
    let _e209 = u32(_e208);
    let _e211 = local_78[1];
    let _e212 = u32(_e211);
    switch _e209 {
        case 4u: {
            let _e214 = shared_[_e212];
            local_79 = _e214;
        }
        case 3u: {
            let _e217 = local[_e212];
            local_79 = _e217;
        }
        default: {
            let _e220 = output_1[_e212];
            local_79 = _e220;
        }
    }
    let _e223 = local_79;
    let _e225 = (_e223 + 5u);
    switch _e209 {
        case 4u: {
            shared_[_e212] = _e225;
        }
        case 3u: {
            local[_e212] = _e225;
        }
        default: {
            output_1[_e212] = _e225;
        }
    }
    let _e230 = c_style;
    local_80 = _e230;
    let _e233 = local_80[0];
    let _e234 = u32(_e233);
    let _e236 = local_80[1];
    let _e237 = u32(_e236);
    switch _e234 {
        case 4u: {
            let _e239 = shared_[_e237];
            local_81 = _e239;
        }
        case 3u: {
            let _e242 = local[_e237];
            local_81 = _e242;
        }
        default: {
            let _e245 = output_1[_e237];
            local_81 = _e245;
        }
    }
    let _e248 = local_81;
    let _e250 = (_e248 + 7u);
    switch _e234 {
        case 4u: {
            shared_[_e237] = _e250;
        }
        case 3u: {
            local[_e237] = _e250;
        }
        default: {
            output_1[_e237] = _e250;
        }
    }
    let _e254 = functional;
    local_82 = _e254;
    let _e257 = local_82[0];
    let _e260 = local_82[1];
    let _e261 = u32(_e260);
    switch u32(_e257) {
        case 4u: {
            let _e263 = shared_[_e261];
            local_83 = _e263;
        }
        case 3u: {
            let _e266 = local[_e261];
            local_83 = _e266;
        }
        default: {
            let _e269 = output_1[_e261];
            local_83 = _e269;
        }
    }
    let first_copy = local_83;
    let _e273 = functional;
    read_functional = _e273;
    let _e275 = braced;
    read_braced = _e275;
    let _e277 = named;
    read_named = _e277;
    let _e279 = c_style;
    read_c_style = _e279;
    let _e282 = read_functional;
    let _e284 = read_braced;
    local_84 = _e282;
    let _e287 = local_84[0];
    let _e290 = local_84[1];
    let _e291 = u32(_e290);
    switch u32(_e287) {
        case 4u: {
            let _e293 = shared_[_e291];
            local_85 = _e293;
        }
        case 3u: {
            let _e296 = local[_e291];
            local_85 = _e296;
        }
        default: {
            let _e299 = output_1[_e291];
            local_85 = _e299;
        }
    }
    let _e302 = local_85;
    local_86 = _e284;
    let _e305 = local_86[0];
    let _e308 = local_86[1];
    let _e309 = u32(_e308);
    switch u32(_e305) {
        case 4u: {
            let _e311 = shared_[_e309];
            local_87 = _e311;
        }
        case 3u: {
            let _e314 = local[_e309];
            local_87 = _e314;
        }
        default: {
            let _e317 = output_1[_e309];
            local_87 = _e317;
        }
    }
    let _e320 = local_87;
    let _e323 = read_named;
    local_88 = _e323;
    let _e326 = local_88[0];
    let _e329 = local_88[1];
    let _e330 = u32(_e329);
    switch u32(_e326) {
        case 4u: {
            let _e332 = shared_[_e330];
            local_89 = _e332;
        }
        case 3u: {
            let _e335 = local[_e330];
            local_89 = _e335;
        }
        default: {
            let _e338 = output_1[_e330];
            local_89 = _e338;
        }
    }
    let _e341 = local_89;
    let _e344 = read_c_style;
    local_90 = _e344;
    let _e347 = local_90[0];
    let _e350 = local_90[1];
    let _e351 = u32(_e350);
    switch u32(_e347) {
        case 4u: {
            let _e353 = shared_[_e351];
            local_91 = _e353;
        }
        case 3u: {
            let _e356 = local[_e351];
            local_91 = _e356;
        }
        default: {
            let _e359 = output_1[_e351];
            local_91 = _e359;
        }
    }
    let _e362 = local_91;
    let qualified_sum = (((_e302 + _e320) + _e341) + _e362);
    local_7 = u32(1i);
    fixed = array<u32, 2>();
    fixed[0] = 4u;
    fixed[1] = 0u;
    let _e373 = local_7;
    let _e375 = fixed[1];
    fixed[1] = (_e375 + _e373);
    let _e379 = fixed;
    mutable_copy = _e379;
    let _e383 = mutable_copy[1];
    mutable_copy[1] = (_e383 + 1u);
    let _e387 = mutable_copy;
    local_92 = _e387;
    let _e390 = local_92[0];
    local_93 = u32(_e390);
    let _e394 = local_92[1];
    let _e395 = u32(_e394);
    let _e397 = shared_[_e395];
    shared_[_e395] = (_e397 + 11u);
    let _e401 = fixed;
    braced_fixed = _e401;
    let _e405 = braced_fixed[1];
    braced_fixed[1] = (_e405 + 1u);
    let _e409 = fixed;
    local_94 = _e409;
    let _e412 = local_94[0];
    local_95 = u32(_e412);
    let _e416 = local_94[1];
    let fixed_snapshot = shared_[u32(_e416)];
    local_96 = array<u32, 2>();
    local_96[0] = 3u;
    local_96[1] = 0u;
    let _e426 = local_96;
    cursor = _e426;
    let _e427 = cursor;
    local_97 = array<u32, 2>();
    local_97[0] = 4u;
    local_97[1] = 0u;
    let _e434 = local_97;
    cursor = _e434;
    local_8 = u32(1u);
    local_98 = _e427;
    let _e439 = local_8;
    let _e441 = local_98[1];
    local_98[1] = (_e441 + _e439);
    let _e445 = local_98[0];
    let _e448 = local_98[1];
    let _e449 = u32(_e448);
    switch u32(_e445) {
        case 4u: {
            let _e451 = shared_[_e449];
            local_99 = _e451;
        }
        case 3u: {
            let _e454 = local[_e449];
            local_99 = _e454;
        }
        default: {
            let _e457 = output_1[_e449];
            local_99 = _e457;
        }
    }
    let functional_snapshot = local_99;
    local_100 = array<u32, 2>();
    local_100[0] = 4u;
    local_100[1] = 0u;
    let _e467 = local_100;
    cursor = _e467;
    let _e468 = cursor;
    let _e469 = output;
    local_9 = u32(32i);
    let _e474 = local_9;
    let _e476 = local_101[1];
    local_101[1] = (_e476 + _e474);
    cursor = _e469;
    local_10 = u32(2u);
    local_102 = _e468;
    let _e483 = local_10;
    let _e485 = local_102[1];
    local_102[1] = (_e485 + _e483);
    let _e489 = local_102[0];
    let _e492 = local_102[1];
    let _e493 = u32(_e492);
    switch u32(_e489) {
        case 4u: {
            let _e495 = shared_[_e493];
            local_103 = _e495;
        }
        case 3u: {
            let _e498 = local[_e493];
            local_103 = _e498;
        }
        default: {
            let _e501 = output_1[_e493];
            local_103 = _e501;
        }
    }
    let braced_snapshot = local_103;
    let _e505 = output;
    local_11 = u32(32i);
    let _e510 = local_11;
    let _e512 = local_104[1];
    local_104[1] = (_e512 + _e510);
    cursor = _e505;
    let _e515 = cursor;
    local_105 = array<u32, 2>();
    local_105[0] = 3u;
    local_105[1] = 0u;
    let _e522 = local_105;
    cursor = _e522;
    local_12 = u32(1u);
    local_106 = _e515;
    let _e527 = local_12;
    let _e529 = local_106[1];
    local_106[1] = (_e529 + _e527);
    let _e533 = local_106[0];
    let _e536 = local_106[1];
    let _e537 = u32(_e536);
    switch u32(_e533) {
        case 4u: {
            let _e539 = shared_[_e537];
            local_107 = _e539;
        }
        case 3u: {
            let _e542 = local[_e537];
            local_107 = _e542;
        }
        default: {
            let _e545 = output_1[_e537];
            local_107 = _e545;
        }
    }
    let named_snapshot = local_107;
    local_108 = array<u32, 2>();
    local_108[0] = 3u;
    local_108[1] = 0u;
    let _e555 = local_108;
    cursor = _e555;
    let _e556 = cursor;
    local_109 = array<u32, 2>();
    local_109[0] = 4u;
    local_109[1] = 0u;
    let _e563 = local_109;
    cursor = _e563;
    local_13 = u32(0u);
    local_110 = _e556;
    let _e568 = local_13;
    let _e570 = local_110[1];
    local_110[1] = (_e570 + _e568);
    let _e574 = local_110[0];
    let _e577 = local_110[1];
    let _e578 = u32(_e577);
    switch u32(_e574) {
        case 4u: {
            let _e580 = shared_[_e578];
            local_111 = _e580;
        }
        case 3u: {
            let _e583 = local[_e578];
            local_111 = _e583;
        }
        default: {
            let _e586 = output_1[_e578];
            local_111 = _e586;
        }
    }
    let c_style_snapshot = local_111;
    counter = 0u;
    index = 0u;
    let _e594 = counter;
    counter = (_e594 + u32(1i));
    let _e598 = index;
    index = (_e598 + u32(1i));
    captured = array<u32, 2>();
    captured[0] = 3u;
    captured[1] = 0u;
    let _e609 = captured[1];
    captured[1] = (_e609 + _e598);
    let _e613 = captured;
    local_14 = u32(1i);
    local_112 = array<u32, 2>();
    local_112[0] = 4u;
    local_112[1] = 0u;
    let _e623 = local_14;
    let _e625 = local_112[1];
    local_112[1] = (_e625 + _e623);
    let _e628 = local_112;
    captured = _e628;
    index = 3u;
    local_113 = _e613;
    let _e632 = local_113[0];
    let _e633 = u32(_e632);
    let _e635 = local_113[1];
    let _e636 = u32(_e635);
    switch _e633 {
        case 3u: {
            let _e638 = local[_e636];
            local_114 = _e638;
        }
        default: {
            let _e641 = shared_[_e636];
            local_114 = _e641;
        }
    }
    let _e644 = local_114;
    let _e646 = (_e644 + 13u);
    switch _e633 {
        case 3u: {
            local[_e636] = _e646;
        }
        default: {
            shared_[_e636] = _e646;
        }
    }
    let _e649 = counter;
    counter = (_e649 + u32(1i));
    let _e653 = index;
    index = (_e653 - u32(1i));
    frozen = array<u32, 2>();
    frozen[0] = 3u;
    frozen[1] = 0u;
    let _e664 = frozen[1];
    frozen[1] = (_e664 + _e653);
    index = 0u;
    let _e668 = functional;
    local_115 = _e668;
    let _e671 = local_115[0];
    let _e672 = u32(_e671);
    let _e674 = local_115[1];
    let _e675 = u32(_e674);
    switch _e672 {
        case 4u: {
            let _e677 = shared_[_e675];
            local_116 = _e677;
        }
        case 3u: {
            let _e680 = local[_e675];
            local_116 = _e680;
        }
        default: {
            let _e683 = output_1[_e675];
            local_116 = _e683;
        }
    }
    let _e686 = local_116;
    let _e688 = (_e686 + 2u);
    switch _e672 {
        case 4u: {
            shared_[_e675] = _e688;
        }
        case 3u: {
            local[_e675] = _e688;
        }
        default: {
            output_1[_e675] = _e688;
        }
    }
    let after_capture = counter;
    selected = array<u32, 2>();
    selected[0] = 1u;
    guarded_total = 0u;
    {
        branch = 0u;
        loop {
            let _e701 = branch;
            if (_e701 < 3u) {
            } else {
                break;
            }
            let _e704 = branch;
            if (_e704 == 0u) {
                local_21 = 0u;
                local_20 = 1u;
            } else {
                let _e711 = branch;
                if (_e711 == 1u) {
                    local_15 = u32(1i);
                    local_19 = 0u;
                    local_18 = 1u;
                } else {
                    let _e721 = output;
                    local_16 = _e721;
                    local_17 = u32(32i);
                    local_19 = 0u;
                    local_18 = 0u;
                }
                let _e731 = local_19;
                local_21 = _e731;
                local_20 = 0u;
            }
            let _e736 = local_20;
            if (_e736 != 0u) {
                local_117 = array<u32, 2>();
                local_117[0] = 1u;
            } else {
                let _e744 = local_18;
                if (_e744 != 0u) {
                    local_117 = array<u32, 2>();
                    local_117[0] = 4u;
                    local_117[1] = 0u;
                    let _e754 = local_15;
                    let _e756 = local_117[1];
                    local_117[1] = (_e756 + _e754);
                } else {
                    let _e760 = local_16;
                    local_117 = _e760;
                    let _e763 = local_17;
                    let _e765 = local_117[1];
                    local_117[1] = (_e765 + _e763);
                }
            }
            let _e769 = local_21;
            let _e772 = local_117[1];
            local_117[1] = (_e772 + _e769);
            let _e775 = local_117;
            selected = _e775;
            let _e777 = selected;
            saved = _e777;
            local_118 = array<u32, 2>();
            local_118[0] = 1u;
            let _e783 = local_118;
            selected = _e783;
            let _e785 = saved;
            local_119 = _e785;
            let _e788 = local_119[0];
            if (_e788 != 1u) {
                let _e791 = branch;
                let _e792 = saved;
                local_120 = _e792;
                let _e795 = local_120[0];
                let _e796 = u32(_e795);
                let _e798 = local_120[1];
                let _e799 = u32(_e798);
                local_121 = u32();
                switch _e796 {
                    case 4u: {
                        let _e803 = shared_[_e799];
                        local_121 = _e803;
                    }
                    case 2u: {
                        let _e805 = output_1[_e799];
                        local_121 = _e805;
                    }
                    default: {
                    }
                }
                let _e806 = local_121;
                let _e807 = (_e806 + _e791);
                switch _e796 {
                    case 4u: {
                        shared_[_e799] = _e807;
                    }
                    case 2u: {
                        output_1[_e799] = _e807;
                    }
                    default: {
                    }
                }
                let _e810 = saved;
                local_122 = _e810;
                let _e813 = local_122[0];
                let _e816 = local_122[1];
                let _e817 = u32(_e816);
                local_123 = u32();
                switch u32(_e813) {
                    case 4u: {
                        let _e821 = shared_[_e817];
                        local_123 = _e821;
                    }
                    case 2u: {
                        let _e823 = output_1[_e817];
                        local_123 = _e823;
                    }
                    default: {
                    }
                }
                let _e824 = local_123;
                let _e825 = guarded_total;
                guarded_total = (_e825 + _e824);
            }
            let _e827 = selected;
            local_124 = _e827;
            let _e830 = local_124[0];
            let _e835 = saved;
            local_125 = _e835;
            let _e838 = local_125[0];
            let _e845 = output;
            let _e846 = branch;
            local_126 = _e845;
            let _e852 = local_126[1];
            local_126[1] = (_e852 + u32((22u + _e846)));
            let _e856 = local_126[0];
            local_127 = u32(_e856);
            let _e860 = local_126[1];
            output_1[u32(_e860)] = (u32(!((_e830 != 1u))) + (2u * u32((_e838 != 1u))));
            continuing {
                let _e863 = branch;
                branch = (_e863 + u32(1i));
            }
        }
    }
    let _e867 = output;
    local_22 = u32(33i);
    kept = _e867;
    let _e872 = local_22;
    let _e874 = kept[1];
    kept[1] = (_e874 + _e872);
    let _e878 = selected;
    old_null = _e878;
    let _e881 = kept;
    selected = _e881;
    local_128 = array<u32, 2>();
    local_128[0] = 1u;
    let _e886 = local_128;
    kept = _e886;
    let _e888 = old_null;
    local_129 = _e888;
    let _e891 = local_129[0];
    if (_e891 != 1u) {
        let _e894 = output;
        local_23 = u32(34i);
        local_130 = _e894;
        let _e899 = local_23;
        let _e901 = local_130[1];
        local_130[1] = (_e901 + _e899);
        let _e905 = local_130[0];
        local_131 = u32(_e905);
        let _e909 = local_130[1];
        let _e910 = u32(_e909);
        let _e912 = output_1[_e910];
        output_1[_e910] = (_e912 + 1000u);
    }
    let _e916 = selected;
    local_132 = _e916;
    let _e919 = local_132[0];
    if (_e919 != 1u) {
        let _e922 = selected;
        local_133 = _e922;
        let _e925 = local_133[0];
        let _e926 = u32(_e925);
        let _e928 = local_133[1];
        let _e929 = u32(_e928);
        local_134 = u32();
        switch _e926 {
            case 4u: {
                let _e933 = shared_[_e929];
                local_134 = _e933;
            }
            case 2u: {
                let _e935 = output_1[_e929];
                local_134 = _e935;
            }
            default: {
            }
        }
        let _e936 = local_134;
        let _e938 = (_e936 + 5u);
        switch _e926 {
            case 4u: {
                shared_[_e929] = _e938;
            }
            case 2u: {
                output_1[_e929] = _e938;
            }
            default: {
            }
        }
    }
    let _e941 = selected;
    local_135 = _e941;
    let _e944 = local_135[0];
    let _e947 = local_135[1];
    let _e948 = u32(_e947);
    local_136 = u32();
    switch u32(_e944) {
        case 4u: {
            let _e952 = shared_[_e948];
            local_136 = _e952;
        }
        case 2u: {
            let _e954 = output_1[_e948];
            local_136 = _e954;
        }
        default: {
        }
    }
    let selected_snapshot = local_136;
    let _e956 = selected;
    local_137 = _e956;
    let _e959 = local_137[0];
    let _e961 = (_e959 != 1u);
    local_138 = array<u32, 2>();
    local_138[0] = 1u;
    let _e966 = local_138;
    selected = _e966;
    let _e967 = counter;
    counter = (_e967 + u32(1i));
    let _e971 = output;
    local_24 = u32(34i);
    amount = u32();
    local_60 = bool();
    local_61 = u32();
    value = _e971;
    let _e982 = local_24;
    let _e984 = value[1];
    value[1] = (_e984 + _e982);
    amount = 7u;
    let _e989 = counter;
    counter = (_e989 + u32(1i));
    let _e994 = value;
    local_139 = _e994;
    let _e997 = local_139[0];
    local_60 = (_e997 != 1u);
    let _e1001 = local_60;
    if _e1001 {
        let _e1002 = amount;
        let _e1003 = value;
        local_140 = _e1003;
        let _e1006 = local_140[0];
        local_141 = u32(_e1006);
        let _e1010 = local_140[1];
        let _e1011 = u32(_e1010);
        let _e1013 = output_1[_e1011];
        local_61 = _e1013;
        let _e1015 = local_61;
        output_1[_e1011] = (_e1015 + _e1002);
    }
    amount_1 = u32();
    local_62 = bool();
    local_63 = u32();
    value_1 = array<u32, 2>();
    value_1[0] = 1u;
    amount_1 = 1000u;
    let _e1030 = counter;
    counter = (_e1030 + u32(1i));
    let _e1035 = value_1;
    local_142 = _e1035;
    let _e1038 = local_142[0];
    local_62 = (_e1038 != 1u);
    let _e1042 = local_62;
    if _e1042 {
        let _e1043 = value_1;
        local_143 = _e1043;
        let _e1046 = local_143[0];
        local_144 = u32(_e1046);
        let _e1050 = local_143[1];
        local_145 = u32(_e1050);
        local_146 = u32();
        let _e1055 = local_146;
        local_63 = _e1055;
    }
    let _e1058 = empty;
    local_147 = _e1058;
    let _e1061 = local_147[0];
    let _e1067 = braced_empty;
    local_148 = _e1067;
    let _e1070 = local_148[0];
    let _e1077 = from_zero;
    local_149 = _e1077;
    let _e1080 = local_149[0];
    let _e1087 = from_braced_zero;
    local_150 = _e1087;
    let _e1090 = local_150[0];
    let _e1097 = qualified_null;
    local_151 = _e1097;
    let _e1100 = local_151[0];
    let _e1107 = cast_null;
    local_152 = _e1107;
    let _e1110 = local_152[0];
    let _e1116 = output;
    local_25 = u32(0i);
    local_153 = _e1116;
    let _e1121 = local_25;
    let _e1123 = local_153[1];
    local_153[1] = (_e1123 + _e1121);
    let _e1127 = local_153[0];
    local_154 = u32(_e1127);
    let _e1131 = local_153[1];
    output_1[u32(_e1131)] = (((((u32(!((_e1061 != 1u))) + u32(!((_e1070 != 1u)))) + u32(!((_e1080 != 1u)))) + u32(!((_e1090 != 1u)))) + u32(!((_e1100 != 1u)))) + u32(!((_e1110 != 1u))));
    let _e1134 = absent_unsigned_u002a();
    let _e1135 = absent_const_u0020_unsigned_u002a();
    let _e1137 = output;
    local_26 = u32(1i);
    local_155 = _e1137;
    let _e1142 = local_26;
    let _e1144 = local_155[1];
    local_155[1] = (_e1144 + _e1142);
    let _e1148 = local_155[0];
    local_156 = u32(_e1148);
    let _e1152 = local_155[1];
    output_1[u32(_e1152)] = (_e1134 + _e1135);
    let _e1155 = output;
    local_27 = u32(2i);
    local_157 = _e1155;
    let _e1160 = local_27;
    let _e1162 = local_157[1];
    local_157[1] = (_e1162 + _e1160);
    let _e1166 = local_157[0];
    local_158 = u32(_e1166);
    let _e1170 = local_157[1];
    output_1[u32(_e1170)] = first_copy;
    let _e1173 = braced;
    local_159 = _e1173;
    let _e1176 = local_159[0];
    let _e1179 = local_159[1];
    let _e1180 = u32(_e1179);
    switch u32(_e1176) {
        case 4u: {
            let _e1182 = shared_[_e1180];
            local_160 = _e1182;
        }
        case 3u: {
            let _e1185 = local[_e1180];
            local_160 = _e1185;
        }
        default: {
            let _e1188 = output_1[_e1180];
            local_160 = _e1188;
        }
    }
    let _e1191 = local_160;
    let _e1192 = output;
    local_28 = u32(3i);
    local_161 = _e1192;
    let _e1197 = local_28;
    let _e1199 = local_161[1];
    local_161[1] = (_e1199 + _e1197);
    let _e1203 = local_161[0];
    local_162 = u32(_e1203);
    let _e1207 = local_161[1];
    output_1[u32(_e1207)] = _e1191;
    let _e1210 = named;
    local_163 = _e1210;
    let _e1213 = local_163[0];
    let _e1216 = local_163[1];
    let _e1217 = u32(_e1216);
    switch u32(_e1213) {
        case 4u: {
            let _e1219 = shared_[_e1217];
            local_164 = _e1219;
        }
        case 3u: {
            let _e1222 = local[_e1217];
            local_164 = _e1222;
        }
        default: {
            let _e1225 = output_1[_e1217];
            local_164 = _e1225;
        }
    }
    let _e1228 = local_164;
    let _e1229 = output;
    local_29 = u32(4i);
    local_165 = _e1229;
    let _e1234 = local_29;
    let _e1236 = local_165[1];
    local_165[1] = (_e1236 + _e1234);
    let _e1240 = local_165[0];
    local_166 = u32(_e1240);
    let _e1244 = local_165[1];
    output_1[u32(_e1244)] = _e1228;
    let _e1247 = c_style;
    local_167 = _e1247;
    let _e1250 = local_167[0];
    let _e1253 = local_167[1];
    let _e1254 = u32(_e1253);
    switch u32(_e1250) {
        case 4u: {
            let _e1256 = shared_[_e1254];
            local_168 = _e1256;
        }
        case 3u: {
            let _e1259 = local[_e1254];
            local_168 = _e1259;
        }
        default: {
            let _e1262 = output_1[_e1254];
            local_168 = _e1262;
        }
    }
    let _e1265 = local_168;
    let _e1266 = output;
    local_30 = u32(5i);
    local_169 = _e1266;
    let _e1271 = local_30;
    let _e1273 = local_169[1];
    local_169[1] = (_e1273 + _e1271);
    let _e1277 = local_169[0];
    local_170 = u32(_e1277);
    let _e1281 = local_169[1];
    output_1[u32(_e1281)] = _e1265;
    let _e1284 = cursor;
    local_171 = _e1284;
    let _e1287 = local_171[0];
    let _e1290 = local_171[1];
    let _e1291 = u32(_e1290);
    switch u32(_e1287) {
        case 4u: {
            let _e1293 = shared_[_e1291];
            local_172 = _e1293;
        }
        case 3u: {
            let _e1296 = local[_e1291];
            local_172 = _e1296;
        }
        default: {
            let _e1299 = output_1[_e1291];
            local_172 = _e1299;
        }
    }
    let _e1302 = local_172;
    let _e1303 = output;
    local_31 = u32(6i);
    local_173 = _e1303;
    let _e1308 = local_31;
    let _e1310 = local_173[1];
    local_173[1] = (_e1310 + _e1308);
    let _e1314 = local_173[0];
    local_174 = u32(_e1314);
    let _e1318 = local_173[1];
    output_1[u32(_e1318)] = _e1302;
    let _e1321 = output;
    local_32 = u32(7i);
    local_175 = _e1321;
    let _e1326 = local_32;
    let _e1328 = local_175[1];
    local_175[1] = (_e1328 + _e1326);
    let _e1332 = local_175[0];
    local_176 = u32(_e1332);
    let _e1336 = local_175[1];
    output_1[u32(_e1336)] = qualified_sum;
    let _e1339 = output;
    local_33 = u32(8i);
    local_177 = _e1339;
    let _e1344 = local_33;
    let _e1346 = local_177[1];
    local_177[1] = (_e1346 + _e1344);
    let _e1350 = local_177[0];
    local_178 = u32(_e1350);
    let _e1354 = local_177[1];
    output_1[u32(_e1354)] = fixed_snapshot;
    let _e1357 = mutable_copy;
    local_179 = _e1357;
    let _e1360 = local_179[0];
    local_180 = u32(_e1360);
    let _e1364 = local_179[1];
    let _e1367 = shared_[u32(_e1364)];
    let _e1368 = output;
    local_34 = u32(9i);
    local_181 = _e1368;
    let _e1373 = local_34;
    let _e1375 = local_181[1];
    local_181[1] = (_e1375 + _e1373);
    let _e1379 = local_181[0];
    local_182 = u32(_e1379);
    let _e1383 = local_181[1];
    output_1[u32(_e1383)] = _e1367;
    let _e1386 = braced_fixed;
    local_183 = _e1386;
    let _e1389 = local_183[0];
    local_184 = u32(_e1389);
    let _e1393 = local_183[1];
    let _e1396 = shared_[u32(_e1393)];
    let _e1397 = output;
    local_35 = u32(10i);
    local_185 = _e1397;
    let _e1402 = local_35;
    let _e1404 = local_185[1];
    local_185[1] = (_e1404 + _e1402);
    let _e1408 = local_185[0];
    local_186 = u32(_e1408);
    let _e1412 = local_185[1];
    output_1[u32(_e1412)] = _e1396;
    let _e1415 = output;
    local_36 = u32(11i);
    local_187 = _e1415;
    let _e1420 = local_36;
    let _e1422 = local_187[1];
    local_187[1] = (_e1422 + _e1420);
    let _e1426 = local_187[0];
    local_188 = u32(_e1426);
    let _e1430 = local_187[1];
    output_1[u32(_e1430)] = functional_snapshot;
    let _e1433 = output;
    local_37 = u32(12i);
    local_189 = _e1433;
    let _e1438 = local_37;
    let _e1440 = local_189[1];
    local_189[1] = (_e1440 + _e1438);
    let _e1444 = local_189[0];
    local_190 = u32(_e1444);
    let _e1448 = local_189[1];
    output_1[u32(_e1448)] = braced_snapshot;
    let _e1451 = output;
    local_38 = u32(13i);
    local_191 = _e1451;
    let _e1456 = local_38;
    let _e1458 = local_191[1];
    local_191[1] = (_e1458 + _e1456);
    let _e1462 = local_191[0];
    local_192 = u32(_e1462);
    let _e1466 = local_191[1];
    output_1[u32(_e1466)] = named_snapshot;
    let _e1469 = output;
    local_39 = u32(14i);
    local_193 = _e1469;
    let _e1474 = local_39;
    let _e1476 = local_193[1];
    local_193[1] = (_e1476 + _e1474);
    let _e1480 = local_193[0];
    local_194 = u32(_e1480);
    let _e1484 = local_193[1];
    output_1[u32(_e1484)] = c_style_snapshot;
    let _e1487 = cursor;
    local_195 = _e1487;
    let _e1490 = local_195[0];
    let _e1493 = local_195[1];
    let _e1494 = u32(_e1493);
    switch u32(_e1490) {
        case 4u: {
            let _e1496 = shared_[_e1494];
            local_196 = _e1496;
        }
        case 3u: {
            let _e1499 = local[_e1494];
            local_196 = _e1499;
        }
        default: {
            let _e1502 = output_1[_e1494];
            local_196 = _e1502;
        }
    }
    let _e1505 = local_196;
    let _e1506 = output;
    local_40 = u32(15i);
    local_197 = _e1506;
    let _e1511 = local_40;
    let _e1513 = local_197[1];
    local_197[1] = (_e1513 + _e1511);
    let _e1517 = local_197[0];
    local_198 = u32(_e1517);
    let _e1521 = local_197[1];
    output_1[u32(_e1521)] = _e1505;
    switch _e633 {
        case 3u: {
            let _e1525 = local[_e636];
            local_199 = _e1525;
        }
        default: {
            let _e1528 = shared_[_e636];
            local_199 = _e1528;
        }
    }
    let _e1531 = local_199;
    let _e1532 = output;
    local_41 = u32(16i);
    local_200 = _e1532;
    let _e1537 = local_41;
    let _e1539 = local_200[1];
    local_200[1] = (_e1539 + _e1537);
    let _e1543 = local_200[0];
    local_201 = u32(_e1543);
    let _e1547 = local_200[1];
    output_1[u32(_e1547)] = _e1531;
    let _e1550 = captured;
    local_202 = _e1550;
    let _e1553 = local_202[0];
    let _e1556 = local_202[1];
    let _e1557 = u32(_e1556);
    switch u32(_e1553) {
        case 3u: {
            let _e1559 = local[_e1557];
            local_203 = _e1559;
        }
        default: {
            let _e1562 = shared_[_e1557];
            local_203 = _e1562;
        }
    }
    let _e1565 = local_203;
    let _e1566 = output;
    local_42 = u32(17i);
    local_204 = _e1566;
    let _e1571 = local_42;
    let _e1573 = local_204[1];
    local_204[1] = (_e1573 + _e1571);
    let _e1577 = local_204[0];
    local_205 = u32(_e1577);
    let _e1581 = local_204[1];
    output_1[u32(_e1581)] = _e1565;
    let _e1585 = frozen;
    local_206 = _e1585;
    let _e1588 = local_206[0];
    local_207 = u32(_e1588);
    let _e1592 = local_206[1];
    let _e1595 = local[u32(_e1592)];
    let _e1596 = output;
    local_43 = u32(18i);
    local_208 = _e1596;
    let _e1601 = local_43;
    let _e1603 = local_208[1];
    local_208[1] = (_e1603 + _e1601);
    let _e1607 = local_208[0];
    local_209 = u32(_e1607);
    let _e1611 = local_208[1];
    output_1[u32(_e1611)] = _e1595;
    let _e1614 = index;
    let _e1615 = output;
    local_44 = u32(19i);
    local_210 = _e1615;
    let _e1620 = local_44;
    let _e1622 = local_210[1];
    local_210[1] = (_e1622 + _e1620);
    let _e1626 = local_210[0];
    local_211 = u32(_e1626);
    let _e1630 = local_210[1];
    output_1[u32(_e1630)] = _e1614;
    let _e1633 = output;
    local_45 = u32(20i);
    local_212 = _e1633;
    let _e1638 = local_45;
    let _e1640 = local_212[1];
    local_212[1] = (_e1640 + _e1638);
    let _e1644 = local_212[0];
    local_213 = u32(_e1644);
    let _e1648 = local_212[1];
    output_1[u32(_e1648)] = after_capture;
    local_64 = u32();
    source = array<u32, 2>();
    source[0] = 3u;
    source[1] = 0u;
    let _e1660 = source;
    copy = _e1660;
    let _e1663 = copy;
    local_214 = _e1663;
    let _e1666 = local_214[0];
    local_215 = u32(_e1666);
    let _e1670 = local_214[1];
    let _e1673 = local[u32(_e1670)];
    local_64 = _e1673;
    let _e1675 = local_64;
    local_65 = u32();
    source_1 = array<u32, 2>();
    source_1[0] = 4u;
    source_1[1] = 0u;
    let _e1685 = source_1;
    copy_1 = _e1685;
    let _e1688 = copy_1;
    local_216 = _e1688;
    let _e1691 = local_216[0];
    local_217 = u32(_e1691);
    let _e1695 = local_216[1];
    let _e1698 = shared_[u32(_e1695)];
    local_65 = _e1698;
    let _e1700 = local_65;
    let _e1702 = output;
    local_46 = u32(21i);
    local_218 = _e1702;
    let _e1707 = local_46;
    let _e1709 = local_218[1];
    local_218[1] = (_e1709 + _e1707);
    let _e1713 = local_218[0];
    local_219 = u32(_e1713);
    let _e1717 = local_218[1];
    output_1[u32(_e1717)] = (_e1675 + _e1700);
    let _e1720 = guarded_total;
    let _e1721 = output;
    local_47 = u32(25i);
    local_220 = _e1721;
    let _e1726 = local_47;
    let _e1728 = local_220[1];
    local_220[1] = (_e1728 + _e1726);
    let _e1732 = local_220[0];
    local_221 = u32(_e1732);
    let _e1736 = local_220[1];
    output_1[u32(_e1736)] = _e1720;
    let _e1739 = kept;
    local_222 = _e1739;
    let _e1742 = local_222[0];
    let _e1747 = old_null;
    local_223 = _e1747;
    let _e1750 = local_223[0];
    let _e1756 = output;
    local_48 = u32(26i);
    local_224 = _e1756;
    let _e1761 = local_48;
    let _e1763 = local_224[1];
    local_224[1] = (_e1763 + _e1761);
    let _e1767 = local_224[0];
    local_225 = u32(_e1767);
    let _e1771 = local_224[1];
    output_1[u32(_e1771)] = (u32(!((_e1742 != 1u))) + u32(!((_e1750 != 1u))));
    let _e1774 = output;
    local_49 = u32(27i);
    local_226 = _e1774;
    let _e1779 = local_49;
    let _e1781 = local_226[1];
    local_226[1] = (_e1781 + _e1779);
    let _e1785 = local_226[0];
    local_227 = u32(_e1785);
    let _e1789 = local_226[1];
    output_1[u32(_e1789)] = selected_snapshot;
    let _e1793 = selected;
    local_228 = _e1793;
    let _e1796 = local_228[0];
    let _e1804 = output;
    local_50 = u32(28i);
    local_229 = _e1804;
    let _e1809 = local_50;
    let _e1811 = local_229[1];
    local_229[1] = (_e1811 + _e1809);
    let _e1815 = local_229[0];
    local_230 = u32(_e1815);
    let _e1819 = local_229[1];
    output_1[u32(_e1819)] = (u32(_e961) + (2u * u32(!((_e1796 != 1u)))));
    let _e1822 = counter;
    let _e1823 = output;
    local_51 = u32(29i);
    local_231 = _e1823;
    let _e1828 = local_51;
    let _e1830 = local_231[1];
    local_231[1] = (_e1830 + _e1828);
    let _e1834 = local_231[0];
    local_232 = u32(_e1834);
    let _e1838 = local_231[1];
    output_1[u32(_e1838)] = _e1822;
    local_53 = u32(2i);
    local_66 = u32();
    source_2 = array<u32, 2>();
    source_2[0] = 3u;
    source_2[1] = 0u;
    let _e1852 = local_53;
    let _e1854 = source_2[1];
    source_2[1] = (_e1854 + _e1852);
    let _e1858 = source_2;
    copy_2 = _e1858;
    let _e1861 = copy_2;
    local_233 = _e1861;
    let _e1864 = local_233[0];
    local_234 = u32(_e1864);
    let _e1868 = local_233[1];
    let _e1871 = local[u32(_e1868)];
    local_66 = _e1871;
    let _e1873 = local_66;
    let _e1874 = output;
    local_52 = u32(30i);
    local_235 = _e1874;
    let _e1879 = local_52;
    let _e1881 = local_235[1];
    local_235[1] = (_e1881 + _e1879);
    let _e1885 = local_235[0];
    local_236 = u32(_e1885);
    let _e1889 = local_235[1];
    output_1[u32(_e1889)] = _e1873;
    local_237 = array<u32, 2>();
    local_237[0] = 1u;
    let _e1897 = local_237[0];
    local_238 = array<u32, 2>();
    local_238[0] = 1u;
    let _e1907 = local_238[0];
    let _e1913 = output;
    local_54 = u32(31i);
    local_239 = _e1913;
    let _e1918 = local_54;
    let _e1920 = local_239[1];
    local_239[1] = (_e1920 + _e1918);
    let _e1924 = local_239[0];
    local_240 = u32(_e1924);
    let _e1928 = local_239[1];
    output_1[u32(_e1928)] = (u32(!((_e1897 != 1u))) + u32(!((_e1907 != 1u))));
    let _e1933 = local[0i];
    let _e1934 = output;
    local_55 = u32(35i);
    local_241 = _e1934;
    let _e1939 = local_55;
    let _e1941 = local_241[1];
    local_241[1] = (_e1941 + _e1939);
    let _e1945 = local_241[0];
    local_242 = u32(_e1945);
    let _e1949 = local_241[1];
    output_1[u32(_e1949)] = _e1933;
    let _e1954 = local[1i];
    let _e1955 = output;
    local_56 = u32(36i);
    local_243 = _e1955;
    let _e1960 = local_56;
    let _e1962 = local_243[1];
    local_243[1] = (_e1962 + _e1960);
    let _e1966 = local_243[0];
    local_244 = u32(_e1966);
    let _e1970 = local_243[1];
    output_1[u32(_e1970)] = _e1954;
    let _e1975 = shared_[1i];
    let _e1976 = output;
    local_57 = u32(37i);
    local_245 = _e1976;
    let _e1981 = local_57;
    let _e1983 = local_245[1];
    local_245[1] = (_e1983 + _e1981);
    let _e1987 = local_245[0];
    local_246 = u32(_e1987);
    let _e1991 = local_245[1];
    output_1[u32(_e1991)] = _e1975;
    let _e1996 = shared_[2i];
    let _e1997 = output;
    local_58 = u32(38i);
    local_247 = _e1997;
    let _e2002 = local_58;
    let _e2004 = local_247[1];
    local_247[1] = (_e2004 + _e2002);
    let _e2008 = local_247[0];
    local_248 = u32(_e2008);
    let _e2012 = local_247[1];
    output_1[u32(_e2012)] = _e1996;
    let _e2015 = old_null;
    local_249 = _e2015;
    let _e2018 = local_249[0];
    let _e2025 = selected;
    local_250 = _e2025;
    let _e2028 = local_250[0];
    let _e2034 = output;
    local_59 = u32(39i);
    local_251 = _e2034;
    let _e2039 = local_59;
    let _e2041 = local_251[1];
    local_251[1] = (_e2041 + _e2039);
    let _e2045 = local_251[0];
    local_252 = u32(_e2045);
    let _e2049 = local_251[1];
    output_1[u32(_e2049)] = ((u32(!((_e2018 != 1u))) + u32(_e961)) + u32(!((_e2028 != 1u))));
}
