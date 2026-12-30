// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
};

typedef uint type_2[1];
struct type_3 {
    uint inner[4];
};
struct type_4 {
    uint inner[3];
};
struct type_5 {
    uint inner[2];
};

uint absent_unsigned_u002a(
) {
    type_5 value_2 = {};
    type_5 local_253 = {};
    bool local_254 = {};
    uint local_255 = {};
    type_5 local_256 = {};
    value_2 = type_5 {};
    value_2.inner[0] = 1u;
    type_5 _e6 = value_2;
    local_253 = _e6;
    type_5 _e9 = local_253;
    local_256 = _e9;
    uint _e11 = local_256.inner[0];
    local_254 = _e11 != 1u;
    bool _e14 = local_254;
    if (_e14) {
        local_255 = 37u;
    } else {
        local_255 = 41u;
    }
    uint _e20 = local_255;
    return _e20;
}

uint absent_const_u0020_unsigned_u002a(
) {
    type_5 value_3 = {};
    type_5 local_257 = {};
    bool local_258 = {};
    uint local_259 = {};
    type_5 local_260 = {};
    value_3 = type_5 {};
    value_3.inner[0] = 1u;
    type_5 _e6 = value_3;
    local_257 = _e6;
    type_5 _e9 = local_257;
    local_260 = _e9;
    uint _e11 = local_260.inner[0];
    local_258 = _e11 != 1u;
    bool _e14 = local_258;
    if (_e14) {
        local_259 = 37u;
    } else {
        local_259 = 41u;
    }
    uint _e20 = local_259;
    return _e20;
}

kernel void pointer_value_construction(
  uint __local_invocation_index [[thread_index_in_threadgroup]]
, device type_2& output_1 [[user(fake0)]]
, threadgroup type_4& shared
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    if (__local_invocation_index == 0u) {
        shared = {};
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    type_5 output = {};
    type_3 local = {};
    uint local_1 = {};
    uint local_2 = {};
    uint local_3 = {};
    type_5 empty = {};
    type_5 braced_empty = {};
    type_5 from_zero = {};
    type_5 from_braced_zero = {};
    type_5 qualified_null = {};
    type_5 cast_null = {};
    type_5 cursor = {};
    type_5 functional = {};
    uint local_4 = {};
    type_5 braced = {};
    uint local_5 = {};
    type_5 named = {};
    uint local_6 = {};
    type_5 c_style = {};
    type_5 read_functional = {};
    type_5 read_braced = {};
    type_5 read_named = {};
    type_5 read_c_style = {};
    uint local_7 = {};
    type_5 fixed = {};
    type_5 mutable_copy = {};
    type_5 braced_fixed = {};
    uint local_8 = {};
    uint local_9 = {};
    uint local_10 = {};
    uint local_11 = {};
    uint local_12 = {};
    uint local_13 = {};
    uint counter = {};
    uint index = {};
    type_5 captured = {};
    uint local_14 = {};
    type_5 frozen = {};
    type_5 selected = {};
    uint guarded_total = {};
    uint branch = {};
    uint local_15 = {};
    type_5 local_16 = {};
    uint local_17 = {};
    uint local_18 = {};
    uint local_19 = {};
    uint local_20 = {};
    uint local_21 = {};
    type_5 saved = {};
    uint local_22 = {};
    type_5 kept = {};
    type_5 old_null = {};
    uint local_23 = {};
    uint local_24 = {};
    uint local_25 = {};
    uint local_26 = {};
    uint local_27 = {};
    uint local_28 = {};
    uint local_29 = {};
    uint local_30 = {};
    uint local_31 = {};
    uint local_32 = {};
    uint local_33 = {};
    uint local_34 = {};
    uint local_35 = {};
    uint local_36 = {};
    uint local_37 = {};
    uint local_38 = {};
    uint local_39 = {};
    uint local_40 = {};
    uint local_41 = {};
    uint local_42 = {};
    uint local_43 = {};
    uint local_44 = {};
    uint local_45 = {};
    uint local_46 = {};
    uint local_47 = {};
    uint local_48 = {};
    uint local_49 = {};
    uint local_50 = {};
    uint local_51 = {};
    uint local_52 = {};
    uint local_53 = {};
    uint local_54 = {};
    uint local_55 = {};
    uint local_56 = {};
    uint local_57 = {};
    uint local_58 = {};
    uint local_59 = {};
    type_5 value = {};
    uint amount = {};
    bool local_60 = {};
    uint local_61 = {};
    type_5 value_1 = {};
    uint amount_1 = {};
    bool local_62 = {};
    uint local_63 = {};
    type_5 source = {};
    type_5 copy = {};
    uint local_64 = {};
    type_5 source_1 = {};
    type_5 copy_1 = {};
    uint local_65 = {};
    type_5 source_2 = {};
    type_5 copy_2 = {};
    uint local_66 = {};
    type_5 local_67 = {};
    uint local_68 = {};
    type_5 local_69 = {};
    uint local_70 = {};
    type_5 local_71 = {};
    uint local_72 = {};
    type_5 local_73 = {};
    type_5 local_74 = {};
    uint local_75 = {};
    type_5 local_76 = {};
    uint local_77 = {};
    type_5 local_78 = {};
    uint local_79 = {};
    type_5 local_80 = {};
    uint local_81 = {};
    type_5 local_82 = {};
    uint local_83 = {};
    type_5 local_84 = {};
    uint local_85 = {};
    type_5 local_86 = {};
    uint local_87 = {};
    type_5 local_88 = {};
    uint local_89 = {};
    type_5 local_90 = {};
    uint local_91 = {};
    type_5 local_92 = {};
    uint local_93 = {};
    type_5 local_94 = {};
    uint local_95 = {};
    type_5 local_96 = {};
    type_5 local_97 = {};
    type_5 local_98 = {};
    uint local_99 = {};
    type_5 local_100 = {};
    type_5 local_101 = {};
    type_5 local_102 = {};
    uint local_103 = {};
    type_5 local_104 = {};
    type_5 local_105 = {};
    type_5 local_106 = {};
    uint local_107 = {};
    type_5 local_108 = {};
    type_5 local_109 = {};
    type_5 local_110 = {};
    uint local_111 = {};
    type_5 local_112 = {};
    type_5 local_113 = {};
    uint local_114 = {};
    type_5 local_115 = {};
    uint local_116 = {};
    type_5 local_117 = {};
    type_5 local_118 = {};
    type_5 local_119 = {};
    type_5 local_120 = {};
    uint local_121 = {};
    type_5 local_122 = {};
    uint local_123 = {};
    type_5 local_124 = {};
    type_5 local_125 = {};
    type_5 local_126 = {};
    uint local_127 = {};
    type_5 local_128 = {};
    type_5 local_129 = {};
    type_5 local_130 = {};
    uint local_131 = {};
    type_5 local_132 = {};
    type_5 local_133 = {};
    uint local_134 = {};
    type_5 local_135 = {};
    uint local_136 = {};
    type_5 local_137 = {};
    type_5 local_138 = {};
    type_5 local_139 = {};
    type_5 local_140 = {};
    uint local_141 = {};
    type_5 local_142 = {};
    type_5 local_143 = {};
    uint local_144 = {};
    uint local_145 = {};
    uint local_146 = {};
    type_5 local_147 = {};
    type_5 local_148 = {};
    type_5 local_149 = {};
    type_5 local_150 = {};
    type_5 local_151 = {};
    type_5 local_152 = {};
    type_5 local_153 = {};
    uint local_154 = {};
    type_5 local_155 = {};
    uint local_156 = {};
    type_5 local_157 = {};
    uint local_158 = {};
    type_5 local_159 = {};
    uint local_160 = {};
    type_5 local_161 = {};
    uint local_162 = {};
    type_5 local_163 = {};
    uint local_164 = {};
    type_5 local_165 = {};
    uint local_166 = {};
    type_5 local_167 = {};
    uint local_168 = {};
    type_5 local_169 = {};
    uint local_170 = {};
    type_5 local_171 = {};
    uint local_172 = {};
    type_5 local_173 = {};
    uint local_174 = {};
    type_5 local_175 = {};
    uint local_176 = {};
    type_5 local_177 = {};
    uint local_178 = {};
    type_5 local_179 = {};
    uint local_180 = {};
    type_5 local_181 = {};
    uint local_182 = {};
    type_5 local_183 = {};
    uint local_184 = {};
    type_5 local_185 = {};
    uint local_186 = {};
    type_5 local_187 = {};
    uint local_188 = {};
    type_5 local_189 = {};
    uint local_190 = {};
    type_5 local_191 = {};
    uint local_192 = {};
    type_5 local_193 = {};
    uint local_194 = {};
    type_5 local_195 = {};
    uint local_196 = {};
    type_5 local_197 = {};
    uint local_198 = {};
    uint local_199 = {};
    type_5 local_200 = {};
    uint local_201 = {};
    type_5 local_202 = {};
    uint local_203 = {};
    type_5 local_204 = {};
    uint local_205 = {};
    type_5 local_206 = {};
    uint local_207 = {};
    type_5 local_208 = {};
    uint local_209 = {};
    type_5 local_210 = {};
    uint local_211 = {};
    type_5 local_212 = {};
    uint local_213 = {};
    type_5 local_214 = {};
    uint local_215 = {};
    type_5 local_216 = {};
    uint local_217 = {};
    type_5 local_218 = {};
    uint local_219 = {};
    type_5 local_220 = {};
    uint local_221 = {};
    type_5 local_222 = {};
    type_5 local_223 = {};
    type_5 local_224 = {};
    uint local_225 = {};
    type_5 local_226 = {};
    uint local_227 = {};
    type_5 local_228 = {};
    type_5 local_229 = {};
    uint local_230 = {};
    type_5 local_231 = {};
    uint local_232 = {};
    type_5 local_233 = {};
    uint local_234 = {};
    type_5 local_235 = {};
    uint local_236 = {};
    type_5 local_237 = {};
    type_5 local_238 = {};
    type_5 local_239 = {};
    uint local_240 = {};
    type_5 local_241 = {};
    uint local_242 = {};
    type_5 local_243 = {};
    uint local_244 = {};
    type_5 local_245 = {};
    uint local_246 = {};
    type_5 local_247 = {};
    uint local_248 = {};
    type_5 local_249 = {};
    type_5 local_250 = {};
    type_5 local_251 = {};
    uint local_252 = {};
    output = type_5 {};
    output.inner[0] = 2u;
    output.inner[1] = 0u;
    local.inner[0] = 3u;
    local.inner[1] = 5u;
    local.inner[2] = 7u;
    local.inner[3] = 11u;
    shared.inner[0] = 13u;
    shared.inner[1] = 17u;
    shared.inner[2] = 19u;
    type_5 _e26 = output;
    local_1 = static_cast<uint>(32);
    local_67 = _e26;
    uint _e31 = local_1;
    uint _e33 = local_67.inner[1];
    local_67.inner[1] = _e33 + _e31;
    uint _e37 = local_67.inner[0];
    local_68 = static_cast<uint>(_e37);
    uint _e41 = local_67.inner[1];
    output_1[static_cast<uint>(_e41)] = 23u;
    type_5 _e46 = output;
    local_2 = static_cast<uint>(33);
    local_69 = _e46;
    uint _e51 = local_2;
    uint _e53 = local_69.inner[1];
    local_69.inner[1] = _e53 + _e51;
    uint _e57 = local_69.inner[0];
    local_70 = static_cast<uint>(_e57);
    uint _e61 = local_69.inner[1];
    output_1[static_cast<uint>(_e61)] = 29u;
    type_5 _e65 = output;
    local_3 = static_cast<uint>(34);
    local_71 = _e65;
    uint _e70 = local_3;
    uint _e72 = local_71.inner[1];
    local_71.inner[1] = _e72 + _e70;
    uint _e76 = local_71.inner[0];
    local_72 = static_cast<uint>(_e76);
    uint _e80 = local_71.inner[1];
    output_1[static_cast<uint>(_e80)] = 31u;
    empty = type_5 {};
    empty.inner[0] = 1u;
    braced_empty = type_5 {};
    braced_empty.inner[0] = 1u;
    from_zero = type_5 {};
    from_zero.inner[0] = 1u;
    from_braced_zero = type_5 {};
    from_braced_zero.inner[0] = 1u;
    qualified_null = type_5 {};
    qualified_null.inner[0] = 1u;
    cast_null = type_5 {};
    cast_null.inner[0] = 1u;
    cursor = type_5 {};
    cursor.inner[0] = 3u;
    cursor.inner[1] = 0u;
    type_5 _e115 = cursor;
    functional = _e115;
    type_5 _e117 = cursor;
    local_4 = static_cast<uint>(1);
    braced = _e117;
    uint _e122 = local_4;
    uint _e124 = braced.inner[1];
    braced.inner[1] = _e124 + _e122;
    type_5 _e127 = cursor;
    local_5 = static_cast<uint>(2);
    named = _e127;
    uint _e132 = local_5;
    uint _e134 = named.inner[1];
    named.inner[1] = _e134 + _e132;
    type_5 _e137 = cursor;
    local_6 = static_cast<uint>(3);
    c_style = _e137;
    uint _e142 = local_6;
    uint _e144 = c_style.inner[1];
    c_style.inner[1] = _e144 + _e142;
    local_73 = type_5 {};
    local_73.inner[0] = 4u;
    local_73.inner[1] = 0u;
    type_5 _e153 = local_73;
    cursor = _e153;
    type_5 _e155 = functional;
    local_74 = _e155;
    uint _e158 = local_74.inner[0];
    uint _e159 = static_cast<uint>(_e158);
    uint _e161 = local_74.inner[1];
    uint _e162 = static_cast<uint>(_e161);
    switch(_e159) {
        case 4u: {
            uint _e164 = shared.inner[_e162];
            local_75 = _e164;
            break;
        }
        case 3u: {
            uint _e167 = local.inner[_e162];
            local_75 = _e167;
            break;
        }
        default: {
            uint _e170 = output_1[_e162];
            local_75 = _e170;
            break;
        }
    }
    uint _e173 = local_75;
    uint _e175 = _e173 + 2u;
    switch(_e159) {
        case 4u: {
            shared.inner[_e162] = _e175;
            break;
        }
        case 3u: {
            local.inner[_e162] = _e175;
            break;
        }
        default: {
            output_1[_e162] = _e175;
            break;
        }
    }
    type_5 _e180 = braced;
    local_76 = _e180;
    uint _e183 = local_76.inner[0];
    uint _e184 = static_cast<uint>(_e183);
    uint _e186 = local_76.inner[1];
    uint _e187 = static_cast<uint>(_e186);
    switch(_e184) {
        case 4u: {
            uint _e189 = shared.inner[_e187];
            local_77 = _e189;
            break;
        }
        case 3u: {
            uint _e192 = local.inner[_e187];
            local_77 = _e192;
            break;
        }
        default: {
            uint _e195 = output_1[_e187];
            local_77 = _e195;
            break;
        }
    }
    uint _e198 = local_77;
    uint _e200 = _e198 + 3u;
    switch(_e184) {
        case 4u: {
            shared.inner[_e187] = _e200;
            break;
        }
        case 3u: {
            local.inner[_e187] = _e200;
            break;
        }
        default: {
            output_1[_e187] = _e200;
            break;
        }
    }
    type_5 _e205 = named;
    local_78 = _e205;
    uint _e208 = local_78.inner[0];
    uint _e209 = static_cast<uint>(_e208);
    uint _e211 = local_78.inner[1];
    uint _e212 = static_cast<uint>(_e211);
    switch(_e209) {
        case 4u: {
            uint _e214 = shared.inner[_e212];
            local_79 = _e214;
            break;
        }
        case 3u: {
            uint _e217 = local.inner[_e212];
            local_79 = _e217;
            break;
        }
        default: {
            uint _e220 = output_1[_e212];
            local_79 = _e220;
            break;
        }
    }
    uint _e223 = local_79;
    uint _e225 = _e223 + 5u;
    switch(_e209) {
        case 4u: {
            shared.inner[_e212] = _e225;
            break;
        }
        case 3u: {
            local.inner[_e212] = _e225;
            break;
        }
        default: {
            output_1[_e212] = _e225;
            break;
        }
    }
    type_5 _e230 = c_style;
    local_80 = _e230;
    uint _e233 = local_80.inner[0];
    uint _e234 = static_cast<uint>(_e233);
    uint _e236 = local_80.inner[1];
    uint _e237 = static_cast<uint>(_e236);
    switch(_e234) {
        case 4u: {
            uint _e239 = shared.inner[_e237];
            local_81 = _e239;
            break;
        }
        case 3u: {
            uint _e242 = local.inner[_e237];
            local_81 = _e242;
            break;
        }
        default: {
            uint _e245 = output_1[_e237];
            local_81 = _e245;
            break;
        }
    }
    uint _e248 = local_81;
    uint _e250 = _e248 + 7u;
    switch(_e234) {
        case 4u: {
            shared.inner[_e237] = _e250;
            break;
        }
        case 3u: {
            local.inner[_e237] = _e250;
            break;
        }
        default: {
            output_1[_e237] = _e250;
            break;
        }
    }
    type_5 _e254 = functional;
    local_82 = _e254;
    uint _e257 = local_82.inner[0];
    uint _e260 = local_82.inner[1];
    uint _e261 = static_cast<uint>(_e260);
    switch(static_cast<uint>(_e257)) {
        case 4u: {
            uint _e263 = shared.inner[_e261];
            local_83 = _e263;
            break;
        }
        case 3u: {
            uint _e266 = local.inner[_e261];
            local_83 = _e266;
            break;
        }
        default: {
            uint _e269 = output_1[_e261];
            local_83 = _e269;
            break;
        }
    }
    uint first_copy = local_83;
    type_5 _e273 = functional;
    read_functional = _e273;
    type_5 _e275 = braced;
    read_braced = _e275;
    type_5 _e277 = named;
    read_named = _e277;
    type_5 _e279 = c_style;
    read_c_style = _e279;
    type_5 _e282 = read_functional;
    type_5 _e284 = read_braced;
    local_84 = _e282;
    uint _e287 = local_84.inner[0];
    uint _e290 = local_84.inner[1];
    uint _e291 = static_cast<uint>(_e290);
    switch(static_cast<uint>(_e287)) {
        case 4u: {
            uint _e293 = shared.inner[_e291];
            local_85 = _e293;
            break;
        }
        case 3u: {
            uint _e296 = local.inner[_e291];
            local_85 = _e296;
            break;
        }
        default: {
            uint _e299 = output_1[_e291];
            local_85 = _e299;
            break;
        }
    }
    uint _e302 = local_85;
    local_86 = _e284;
    uint _e305 = local_86.inner[0];
    uint _e308 = local_86.inner[1];
    uint _e309 = static_cast<uint>(_e308);
    switch(static_cast<uint>(_e305)) {
        case 4u: {
            uint _e311 = shared.inner[_e309];
            local_87 = _e311;
            break;
        }
        case 3u: {
            uint _e314 = local.inner[_e309];
            local_87 = _e314;
            break;
        }
        default: {
            uint _e317 = output_1[_e309];
            local_87 = _e317;
            break;
        }
    }
    uint _e320 = local_87;
    type_5 _e323 = read_named;
    local_88 = _e323;
    uint _e326 = local_88.inner[0];
    uint _e329 = local_88.inner[1];
    uint _e330 = static_cast<uint>(_e329);
    switch(static_cast<uint>(_e326)) {
        case 4u: {
            uint _e332 = shared.inner[_e330];
            local_89 = _e332;
            break;
        }
        case 3u: {
            uint _e335 = local.inner[_e330];
            local_89 = _e335;
            break;
        }
        default: {
            uint _e338 = output_1[_e330];
            local_89 = _e338;
            break;
        }
    }
    uint _e341 = local_89;
    type_5 _e344 = read_c_style;
    local_90 = _e344;
    uint _e347 = local_90.inner[0];
    uint _e350 = local_90.inner[1];
    uint _e351 = static_cast<uint>(_e350);
    switch(static_cast<uint>(_e347)) {
        case 4u: {
            uint _e353 = shared.inner[_e351];
            local_91 = _e353;
            break;
        }
        case 3u: {
            uint _e356 = local.inner[_e351];
            local_91 = _e356;
            break;
        }
        default: {
            uint _e359 = output_1[_e351];
            local_91 = _e359;
            break;
        }
    }
    uint _e362 = local_91;
    uint qualified_sum = ((_e302 + _e320) + _e341) + _e362;
    local_7 = static_cast<uint>(1);
    fixed = type_5 {};
    fixed.inner[0] = 4u;
    fixed.inner[1] = 0u;
    uint _e373 = local_7;
    uint _e375 = fixed.inner[1];
    fixed.inner[1] = _e375 + _e373;
    type_5 _e379 = fixed;
    mutable_copy = _e379;
    uint _e383 = mutable_copy.inner[1];
    mutable_copy.inner[1] = _e383 + 1u;
    type_5 _e387 = mutable_copy;
    local_92 = _e387;
    uint _e390 = local_92.inner[0];
    local_93 = static_cast<uint>(_e390);
    uint _e394 = local_92.inner[1];
    uint _e395 = static_cast<uint>(_e394);
    uint _e397 = shared.inner[_e395];
    shared.inner[_e395] = _e397 + 11u;
    type_5 _e401 = fixed;
    braced_fixed = _e401;
    uint _e405 = braced_fixed.inner[1];
    braced_fixed.inner[1] = _e405 + 1u;
    type_5 _e409 = fixed;
    local_94 = _e409;
    uint _e412 = local_94.inner[0];
    local_95 = static_cast<uint>(_e412);
    uint _e416 = local_94.inner[1];
    uint fixed_snapshot = shared.inner[static_cast<uint>(_e416)];
    local_96 = type_5 {};
    local_96.inner[0] = 3u;
    local_96.inner[1] = 0u;
    type_5 _e426 = local_96;
    cursor = _e426;
    type_5 _e427 = cursor;
    local_97 = type_5 {};
    local_97.inner[0] = 4u;
    local_97.inner[1] = 0u;
    type_5 _e434 = local_97;
    cursor = _e434;
    local_8 = static_cast<uint>(1u);
    local_98 = _e427;
    uint _e439 = local_8;
    uint _e441 = local_98.inner[1];
    local_98.inner[1] = _e441 + _e439;
    uint _e445 = local_98.inner[0];
    uint _e448 = local_98.inner[1];
    uint _e449 = static_cast<uint>(_e448);
    switch(static_cast<uint>(_e445)) {
        case 4u: {
            uint _e451 = shared.inner[_e449];
            local_99 = _e451;
            break;
        }
        case 3u: {
            uint _e454 = local.inner[_e449];
            local_99 = _e454;
            break;
        }
        default: {
            uint _e457 = output_1[_e449];
            local_99 = _e457;
            break;
        }
    }
    uint functional_snapshot = local_99;
    local_100 = type_5 {};
    local_100.inner[0] = 4u;
    local_100.inner[1] = 0u;
    type_5 _e467 = local_100;
    cursor = _e467;
    type_5 _e468 = cursor;
    type_5 _e469 = output;
    local_9 = static_cast<uint>(32);
    uint _e474 = local_9;
    uint _e476 = local_101.inner[1];
    local_101.inner[1] = _e476 + _e474;
    cursor = _e469;
    local_10 = static_cast<uint>(2u);
    local_102 = _e468;
    uint _e483 = local_10;
    uint _e485 = local_102.inner[1];
    local_102.inner[1] = _e485 + _e483;
    uint _e489 = local_102.inner[0];
    uint _e492 = local_102.inner[1];
    uint _e493 = static_cast<uint>(_e492);
    switch(static_cast<uint>(_e489)) {
        case 4u: {
            uint _e495 = shared.inner[_e493];
            local_103 = _e495;
            break;
        }
        case 3u: {
            uint _e498 = local.inner[_e493];
            local_103 = _e498;
            break;
        }
        default: {
            uint _e501 = output_1[_e493];
            local_103 = _e501;
            break;
        }
    }
    uint braced_snapshot = local_103;
    type_5 _e505 = output;
    local_11 = static_cast<uint>(32);
    uint _e510 = local_11;
    uint _e512 = local_104.inner[1];
    local_104.inner[1] = _e512 + _e510;
    cursor = _e505;
    type_5 _e515 = cursor;
    local_105 = type_5 {};
    local_105.inner[0] = 3u;
    local_105.inner[1] = 0u;
    type_5 _e522 = local_105;
    cursor = _e522;
    local_12 = static_cast<uint>(1u);
    local_106 = _e515;
    uint _e527 = local_12;
    uint _e529 = local_106.inner[1];
    local_106.inner[1] = _e529 + _e527;
    uint _e533 = local_106.inner[0];
    uint _e536 = local_106.inner[1];
    uint _e537 = static_cast<uint>(_e536);
    switch(static_cast<uint>(_e533)) {
        case 4u: {
            uint _e539 = shared.inner[_e537];
            local_107 = _e539;
            break;
        }
        case 3u: {
            uint _e542 = local.inner[_e537];
            local_107 = _e542;
            break;
        }
        default: {
            uint _e545 = output_1[_e537];
            local_107 = _e545;
            break;
        }
    }
    uint named_snapshot = local_107;
    local_108 = type_5 {};
    local_108.inner[0] = 3u;
    local_108.inner[1] = 0u;
    type_5 _e555 = local_108;
    cursor = _e555;
    type_5 _e556 = cursor;
    local_109 = type_5 {};
    local_109.inner[0] = 4u;
    local_109.inner[1] = 0u;
    type_5 _e563 = local_109;
    cursor = _e563;
    local_13 = static_cast<uint>(0u);
    local_110 = _e556;
    uint _e568 = local_13;
    uint _e570 = local_110.inner[1];
    local_110.inner[1] = _e570 + _e568;
    uint _e574 = local_110.inner[0];
    uint _e577 = local_110.inner[1];
    uint _e578 = static_cast<uint>(_e577);
    switch(static_cast<uint>(_e574)) {
        case 4u: {
            uint _e580 = shared.inner[_e578];
            local_111 = _e580;
            break;
        }
        case 3u: {
            uint _e583 = local.inner[_e578];
            local_111 = _e583;
            break;
        }
        default: {
            uint _e586 = output_1[_e578];
            local_111 = _e586;
            break;
        }
    }
    uint c_style_snapshot = local_111;
    counter = 0u;
    index = 0u;
    uint _e594 = counter;
    counter = _e594 + static_cast<uint>(1);
    uint _e598 = index;
    index = _e598 + static_cast<uint>(1);
    captured = type_5 {};
    captured.inner[0] = 3u;
    captured.inner[1] = 0u;
    uint _e609 = captured.inner[1];
    captured.inner[1] = _e609 + _e598;
    type_5 _e613 = captured;
    local_14 = static_cast<uint>(1);
    local_112 = type_5 {};
    local_112.inner[0] = 4u;
    local_112.inner[1] = 0u;
    uint _e623 = local_14;
    uint _e625 = local_112.inner[1];
    local_112.inner[1] = _e625 + _e623;
    type_5 _e628 = local_112;
    captured = _e628;
    index = 3u;
    local_113 = _e613;
    uint _e632 = local_113.inner[0];
    uint _e633 = static_cast<uint>(_e632);
    uint _e635 = local_113.inner[1];
    uint _e636 = static_cast<uint>(_e635);
    switch(_e633) {
        case 3u: {
            uint _e638 = local.inner[_e636];
            local_114 = _e638;
            break;
        }
        default: {
            uint _e641 = shared.inner[_e636];
            local_114 = _e641;
            break;
        }
    }
    uint _e644 = local_114;
    uint _e646 = _e644 + 13u;
    switch(_e633) {
        case 3u: {
            local.inner[_e636] = _e646;
            break;
        }
        default: {
            shared.inner[_e636] = _e646;
            break;
        }
    }
    uint _e649 = counter;
    counter = _e649 + static_cast<uint>(1);
    uint _e653 = index;
    index = _e653 - static_cast<uint>(1);
    frozen = type_5 {};
    frozen.inner[0] = 3u;
    frozen.inner[1] = 0u;
    uint _e664 = frozen.inner[1];
    frozen.inner[1] = _e664 + _e653;
    index = 0u;
    type_5 _e668 = functional;
    local_115 = _e668;
    uint _e671 = local_115.inner[0];
    uint _e672 = static_cast<uint>(_e671);
    uint _e674 = local_115.inner[1];
    uint _e675 = static_cast<uint>(_e674);
    switch(_e672) {
        case 4u: {
            uint _e677 = shared.inner[_e675];
            local_116 = _e677;
            break;
        }
        case 3u: {
            uint _e680 = local.inner[_e675];
            local_116 = _e680;
            break;
        }
        default: {
            uint _e683 = output_1[_e675];
            local_116 = _e683;
            break;
        }
    }
    uint _e686 = local_116;
    uint _e688 = _e686 + 2u;
    switch(_e672) {
        case 4u: {
            shared.inner[_e675] = _e688;
            break;
        }
        case 3u: {
            local.inner[_e675] = _e688;
            break;
        }
        default: {
            output_1[_e675] = _e688;
            break;
        }
    }
    uint after_capture = counter;
    selected = type_5 {};
    selected.inner[0] = 1u;
    guarded_total = 0u;
    {
        branch = 0u;
        uint2 loop_bound = uint2(4294967295u);
        bool loop_init = true;
        while(true) {
            if (metal::all(loop_bound == uint2(0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                uint _e863 = branch;
                branch = _e863 + static_cast<uint>(1);
            }
            loop_init = false;
            uint _e701 = branch;
            if (_e701 < 3u) {
            } else {
                break;
            }
            uint _e704 = branch;
            if (_e704 == 0u) {
                local_21 = 0u;
                local_20 = 1u;
            } else {
                uint _e711 = branch;
                if (_e711 == 1u) {
                    local_15 = static_cast<uint>(1);
                    local_19 = 0u;
                    local_18 = 1u;
                } else {
                    type_5 _e721 = output;
                    local_16 = _e721;
                    local_17 = static_cast<uint>(32);
                    local_19 = 0u;
                    local_18 = 0u;
                }
                uint _e731 = local_19;
                local_21 = _e731;
                local_20 = 0u;
            }
            uint _e736 = local_20;
            if (_e736 != 0u) {
                local_117 = type_5 {};
                local_117.inner[0] = 1u;
            } else {
                uint _e744 = local_18;
                if (_e744 != 0u) {
                    local_117 = type_5 {};
                    local_117.inner[0] = 4u;
                    local_117.inner[1] = 0u;
                    uint _e754 = local_15;
                    uint _e756 = local_117.inner[1];
                    local_117.inner[1] = _e756 + _e754;
                } else {
                    type_5 _e760 = local_16;
                    local_117 = _e760;
                    uint _e763 = local_17;
                    uint _e765 = local_117.inner[1];
                    local_117.inner[1] = _e765 + _e763;
                }
            }
            uint _e769 = local_21;
            uint _e772 = local_117.inner[1];
            local_117.inner[1] = _e772 + _e769;
            type_5 _e775 = local_117;
            selected = _e775;
            type_5 _e777 = selected;
            saved = _e777;
            local_118 = type_5 {};
            local_118.inner[0] = 1u;
            type_5 _e783 = local_118;
            selected = _e783;
            type_5 _e785 = saved;
            local_119 = _e785;
            uint _e788 = local_119.inner[0];
            if (_e788 != 1u) {
                uint _e791 = branch;
                type_5 _e792 = saved;
                local_120 = _e792;
                uint _e795 = local_120.inner[0];
                uint _e796 = static_cast<uint>(_e795);
                uint _e798 = local_120.inner[1];
                uint _e799 = static_cast<uint>(_e798);
                local_121 = uint {};
                switch(_e796) {
                    case 4u: {
                        uint _e803 = shared.inner[_e799];
                        local_121 = _e803;
                        break;
                    }
                    case 2u: {
                        uint _e805 = output_1[_e799];
                        local_121 = _e805;
                        break;
                    }
                    default: {
                        break;
                    }
                }
                uint _e806 = local_121;
                uint _e807 = _e806 + _e791;
                switch(_e796) {
                    case 4u: {
                        shared.inner[_e799] = _e807;
                        break;
                    }
                    case 2u: {
                        output_1[_e799] = _e807;
                        break;
                    }
                    default: {
                        break;
                    }
                }
                type_5 _e810 = saved;
                local_122 = _e810;
                uint _e813 = local_122.inner[0];
                uint _e816 = local_122.inner[1];
                uint _e817 = static_cast<uint>(_e816);
                local_123 = uint {};
                switch(static_cast<uint>(_e813)) {
                    case 4u: {
                        uint _e821 = shared.inner[_e817];
                        local_123 = _e821;
                        break;
                    }
                    case 2u: {
                        uint _e823 = output_1[_e817];
                        local_123 = _e823;
                        break;
                    }
                    default: {
                        break;
                    }
                }
                uint _e824 = local_123;
                uint _e825 = guarded_total;
                guarded_total = _e825 + _e824;
            }
            type_5 _e827 = selected;
            local_124 = _e827;
            uint _e830 = local_124.inner[0];
            type_5 _e835 = saved;
            local_125 = _e835;
            uint _e838 = local_125.inner[0];
            type_5 _e845 = output;
            uint _e846 = branch;
            local_126 = _e845;
            uint _e852 = local_126.inner[1];
            local_126.inner[1] = _e852 + static_cast<uint>(22u + _e846);
            uint _e856 = local_126.inner[0];
            local_127 = static_cast<uint>(_e856);
            uint _e860 = local_126.inner[1];
            output_1[static_cast<uint>(_e860)] = static_cast<uint>(!((_e830 != 1u))) + (2u * static_cast<uint>(_e838 != 1u));
        }
    }
    type_5 _e867 = output;
    local_22 = static_cast<uint>(33);
    kept = _e867;
    uint _e872 = local_22;
    uint _e874 = kept.inner[1];
    kept.inner[1] = _e874 + _e872;
    type_5 _e878 = selected;
    old_null = _e878;
    type_5 _e881 = kept;
    selected = _e881;
    local_128 = type_5 {};
    local_128.inner[0] = 1u;
    type_5 _e886 = local_128;
    kept = _e886;
    type_5 _e888 = old_null;
    local_129 = _e888;
    uint _e891 = local_129.inner[0];
    if (_e891 != 1u) {
        type_5 _e894 = output;
        local_23 = static_cast<uint>(34);
        local_130 = _e894;
        uint _e899 = local_23;
        uint _e901 = local_130.inner[1];
        local_130.inner[1] = _e901 + _e899;
        uint _e905 = local_130.inner[0];
        local_131 = static_cast<uint>(_e905);
        uint _e909 = local_130.inner[1];
        uint _e910 = static_cast<uint>(_e909);
        uint _e912 = output_1[_e910];
        output_1[_e910] = _e912 + 1000u;
    }
    type_5 _e916 = selected;
    local_132 = _e916;
    uint _e919 = local_132.inner[0];
    if (_e919 != 1u) {
        type_5 _e922 = selected;
        local_133 = _e922;
        uint _e925 = local_133.inner[0];
        uint _e926 = static_cast<uint>(_e925);
        uint _e928 = local_133.inner[1];
        uint _e929 = static_cast<uint>(_e928);
        local_134 = uint {};
        switch(_e926) {
            case 4u: {
                uint _e933 = shared.inner[_e929];
                local_134 = _e933;
                break;
            }
            case 2u: {
                uint _e935 = output_1[_e929];
                local_134 = _e935;
                break;
            }
            default: {
                break;
            }
        }
        uint _e936 = local_134;
        uint _e938 = _e936 + 5u;
        switch(_e926) {
            case 4u: {
                shared.inner[_e929] = _e938;
                break;
            }
            case 2u: {
                output_1[_e929] = _e938;
                break;
            }
            default: {
                break;
            }
        }
    }
    type_5 _e941 = selected;
    local_135 = _e941;
    uint _e944 = local_135.inner[0];
    uint _e947 = local_135.inner[1];
    uint _e948 = static_cast<uint>(_e947);
    local_136 = uint {};
    switch(static_cast<uint>(_e944)) {
        case 4u: {
            uint _e952 = shared.inner[_e948];
            local_136 = _e952;
            break;
        }
        case 2u: {
            uint _e954 = output_1[_e948];
            local_136 = _e954;
            break;
        }
        default: {
            break;
        }
    }
    uint selected_snapshot = local_136;
    type_5 _e956 = selected;
    local_137 = _e956;
    uint _e959 = local_137.inner[0];
    bool _e961 = _e959 != 1u;
    local_138 = type_5 {};
    local_138.inner[0] = 1u;
    type_5 _e966 = local_138;
    selected = _e966;
    uint _e967 = counter;
    counter = _e967 + static_cast<uint>(1);
    type_5 _e971 = output;
    local_24 = static_cast<uint>(34);
    amount = uint {};
    local_60 = bool {};
    local_61 = uint {};
    value = _e971;
    uint _e982 = local_24;
    uint _e984 = value.inner[1];
    value.inner[1] = _e984 + _e982;
    amount = 7u;
    uint _e989 = counter;
    counter = _e989 + static_cast<uint>(1);
    type_5 _e994 = value;
    local_139 = _e994;
    uint _e997 = local_139.inner[0];
    local_60 = _e997 != 1u;
    bool _e1001 = local_60;
    if (_e1001) {
        uint _e1002 = amount;
        type_5 _e1003 = value;
        local_140 = _e1003;
        uint _e1006 = local_140.inner[0];
        local_141 = static_cast<uint>(_e1006);
        uint _e1010 = local_140.inner[1];
        uint _e1011 = static_cast<uint>(_e1010);
        uint _e1013 = output_1[_e1011];
        local_61 = _e1013;
        uint _e1015 = local_61;
        output_1[_e1011] = _e1015 + _e1002;
    }
    amount_1 = uint {};
    local_62 = bool {};
    local_63 = uint {};
    value_1 = type_5 {};
    value_1.inner[0] = 1u;
    amount_1 = 1000u;
    uint _e1030 = counter;
    counter = _e1030 + static_cast<uint>(1);
    type_5 _e1035 = value_1;
    local_142 = _e1035;
    uint _e1038 = local_142.inner[0];
    local_62 = _e1038 != 1u;
    bool _e1042 = local_62;
    if (_e1042) {
        type_5 _e1043 = value_1;
        local_143 = _e1043;
        uint _e1046 = local_143.inner[0];
        local_144 = static_cast<uint>(_e1046);
        uint _e1050 = local_143.inner[1];
        local_145 = static_cast<uint>(_e1050);
        local_146 = uint {};
        uint _e1055 = local_146;
        local_63 = _e1055;
    }
    type_5 _e1058 = empty;
    local_147 = _e1058;
    uint _e1061 = local_147.inner[0];
    type_5 _e1067 = braced_empty;
    local_148 = _e1067;
    uint _e1070 = local_148.inner[0];
    type_5 _e1077 = from_zero;
    local_149 = _e1077;
    uint _e1080 = local_149.inner[0];
    type_5 _e1087 = from_braced_zero;
    local_150 = _e1087;
    uint _e1090 = local_150.inner[0];
    type_5 _e1097 = qualified_null;
    local_151 = _e1097;
    uint _e1100 = local_151.inner[0];
    type_5 _e1107 = cast_null;
    local_152 = _e1107;
    uint _e1110 = local_152.inner[0];
    type_5 _e1116 = output;
    local_25 = static_cast<uint>(0);
    local_153 = _e1116;
    uint _e1121 = local_25;
    uint _e1123 = local_153.inner[1];
    local_153.inner[1] = _e1123 + _e1121;
    uint _e1127 = local_153.inner[0];
    local_154 = static_cast<uint>(_e1127);
    uint _e1131 = local_153.inner[1];
    output_1[static_cast<uint>(_e1131)] = ((((static_cast<uint>(!((_e1061 != 1u))) + static_cast<uint>(!((_e1070 != 1u)))) + static_cast<uint>(!((_e1080 != 1u)))) + static_cast<uint>(!((_e1090 != 1u)))) + static_cast<uint>(!((_e1100 != 1u)))) + static_cast<uint>(!((_e1110 != 1u)));
    uint _e1134 = absent_unsigned_u002a();
    uint _e1135 = absent_const_u0020_unsigned_u002a();
    type_5 _e1137 = output;
    local_26 = static_cast<uint>(1);
    local_155 = _e1137;
    uint _e1142 = local_26;
    uint _e1144 = local_155.inner[1];
    local_155.inner[1] = _e1144 + _e1142;
    uint _e1148 = local_155.inner[0];
    local_156 = static_cast<uint>(_e1148);
    uint _e1152 = local_155.inner[1];
    output_1[static_cast<uint>(_e1152)] = _e1134 + _e1135;
    type_5 _e1155 = output;
    local_27 = static_cast<uint>(2);
    local_157 = _e1155;
    uint _e1160 = local_27;
    uint _e1162 = local_157.inner[1];
    local_157.inner[1] = _e1162 + _e1160;
    uint _e1166 = local_157.inner[0];
    local_158 = static_cast<uint>(_e1166);
    uint _e1170 = local_157.inner[1];
    output_1[static_cast<uint>(_e1170)] = first_copy;
    type_5 _e1173 = braced;
    local_159 = _e1173;
    uint _e1176 = local_159.inner[0];
    uint _e1179 = local_159.inner[1];
    uint _e1180 = static_cast<uint>(_e1179);
    switch(static_cast<uint>(_e1176)) {
        case 4u: {
            uint _e1182 = shared.inner[_e1180];
            local_160 = _e1182;
            break;
        }
        case 3u: {
            uint _e1185 = local.inner[_e1180];
            local_160 = _e1185;
            break;
        }
        default: {
            uint _e1188 = output_1[_e1180];
            local_160 = _e1188;
            break;
        }
    }
    uint _e1191 = local_160;
    type_5 _e1192 = output;
    local_28 = static_cast<uint>(3);
    local_161 = _e1192;
    uint _e1197 = local_28;
    uint _e1199 = local_161.inner[1];
    local_161.inner[1] = _e1199 + _e1197;
    uint _e1203 = local_161.inner[0];
    local_162 = static_cast<uint>(_e1203);
    uint _e1207 = local_161.inner[1];
    output_1[static_cast<uint>(_e1207)] = _e1191;
    type_5 _e1210 = named;
    local_163 = _e1210;
    uint _e1213 = local_163.inner[0];
    uint _e1216 = local_163.inner[1];
    uint _e1217 = static_cast<uint>(_e1216);
    switch(static_cast<uint>(_e1213)) {
        case 4u: {
            uint _e1219 = shared.inner[_e1217];
            local_164 = _e1219;
            break;
        }
        case 3u: {
            uint _e1222 = local.inner[_e1217];
            local_164 = _e1222;
            break;
        }
        default: {
            uint _e1225 = output_1[_e1217];
            local_164 = _e1225;
            break;
        }
    }
    uint _e1228 = local_164;
    type_5 _e1229 = output;
    local_29 = static_cast<uint>(4);
    local_165 = _e1229;
    uint _e1234 = local_29;
    uint _e1236 = local_165.inner[1];
    local_165.inner[1] = _e1236 + _e1234;
    uint _e1240 = local_165.inner[0];
    local_166 = static_cast<uint>(_e1240);
    uint _e1244 = local_165.inner[1];
    output_1[static_cast<uint>(_e1244)] = _e1228;
    type_5 _e1247 = c_style;
    local_167 = _e1247;
    uint _e1250 = local_167.inner[0];
    uint _e1253 = local_167.inner[1];
    uint _e1254 = static_cast<uint>(_e1253);
    switch(static_cast<uint>(_e1250)) {
        case 4u: {
            uint _e1256 = shared.inner[_e1254];
            local_168 = _e1256;
            break;
        }
        case 3u: {
            uint _e1259 = local.inner[_e1254];
            local_168 = _e1259;
            break;
        }
        default: {
            uint _e1262 = output_1[_e1254];
            local_168 = _e1262;
            break;
        }
    }
    uint _e1265 = local_168;
    type_5 _e1266 = output;
    local_30 = static_cast<uint>(5);
    local_169 = _e1266;
    uint _e1271 = local_30;
    uint _e1273 = local_169.inner[1];
    local_169.inner[1] = _e1273 + _e1271;
    uint _e1277 = local_169.inner[0];
    local_170 = static_cast<uint>(_e1277);
    uint _e1281 = local_169.inner[1];
    output_1[static_cast<uint>(_e1281)] = _e1265;
    type_5 _e1284 = cursor;
    local_171 = _e1284;
    uint _e1287 = local_171.inner[0];
    uint _e1290 = local_171.inner[1];
    uint _e1291 = static_cast<uint>(_e1290);
    switch(static_cast<uint>(_e1287)) {
        case 4u: {
            uint _e1293 = shared.inner[_e1291];
            local_172 = _e1293;
            break;
        }
        case 3u: {
            uint _e1296 = local.inner[_e1291];
            local_172 = _e1296;
            break;
        }
        default: {
            uint _e1299 = output_1[_e1291];
            local_172 = _e1299;
            break;
        }
    }
    uint _e1302 = local_172;
    type_5 _e1303 = output;
    local_31 = static_cast<uint>(6);
    local_173 = _e1303;
    uint _e1308 = local_31;
    uint _e1310 = local_173.inner[1];
    local_173.inner[1] = _e1310 + _e1308;
    uint _e1314 = local_173.inner[0];
    local_174 = static_cast<uint>(_e1314);
    uint _e1318 = local_173.inner[1];
    output_1[static_cast<uint>(_e1318)] = _e1302;
    type_5 _e1321 = output;
    local_32 = static_cast<uint>(7);
    local_175 = _e1321;
    uint _e1326 = local_32;
    uint _e1328 = local_175.inner[1];
    local_175.inner[1] = _e1328 + _e1326;
    uint _e1332 = local_175.inner[0];
    local_176 = static_cast<uint>(_e1332);
    uint _e1336 = local_175.inner[1];
    output_1[static_cast<uint>(_e1336)] = qualified_sum;
    type_5 _e1339 = output;
    local_33 = static_cast<uint>(8);
    local_177 = _e1339;
    uint _e1344 = local_33;
    uint _e1346 = local_177.inner[1];
    local_177.inner[1] = _e1346 + _e1344;
    uint _e1350 = local_177.inner[0];
    local_178 = static_cast<uint>(_e1350);
    uint _e1354 = local_177.inner[1];
    output_1[static_cast<uint>(_e1354)] = fixed_snapshot;
    type_5 _e1357 = mutable_copy;
    local_179 = _e1357;
    uint _e1360 = local_179.inner[0];
    local_180 = static_cast<uint>(_e1360);
    uint _e1364 = local_179.inner[1];
    uint _e1367 = shared.inner[static_cast<uint>(_e1364)];
    type_5 _e1368 = output;
    local_34 = static_cast<uint>(9);
    local_181 = _e1368;
    uint _e1373 = local_34;
    uint _e1375 = local_181.inner[1];
    local_181.inner[1] = _e1375 + _e1373;
    uint _e1379 = local_181.inner[0];
    local_182 = static_cast<uint>(_e1379);
    uint _e1383 = local_181.inner[1];
    output_1[static_cast<uint>(_e1383)] = _e1367;
    type_5 _e1386 = braced_fixed;
    local_183 = _e1386;
    uint _e1389 = local_183.inner[0];
    local_184 = static_cast<uint>(_e1389);
    uint _e1393 = local_183.inner[1];
    uint _e1396 = shared.inner[static_cast<uint>(_e1393)];
    type_5 _e1397 = output;
    local_35 = static_cast<uint>(10);
    local_185 = _e1397;
    uint _e1402 = local_35;
    uint _e1404 = local_185.inner[1];
    local_185.inner[1] = _e1404 + _e1402;
    uint _e1408 = local_185.inner[0];
    local_186 = static_cast<uint>(_e1408);
    uint _e1412 = local_185.inner[1];
    output_1[static_cast<uint>(_e1412)] = _e1396;
    type_5 _e1415 = output;
    local_36 = static_cast<uint>(11);
    local_187 = _e1415;
    uint _e1420 = local_36;
    uint _e1422 = local_187.inner[1];
    local_187.inner[1] = _e1422 + _e1420;
    uint _e1426 = local_187.inner[0];
    local_188 = static_cast<uint>(_e1426);
    uint _e1430 = local_187.inner[1];
    output_1[static_cast<uint>(_e1430)] = functional_snapshot;
    type_5 _e1433 = output;
    local_37 = static_cast<uint>(12);
    local_189 = _e1433;
    uint _e1438 = local_37;
    uint _e1440 = local_189.inner[1];
    local_189.inner[1] = _e1440 + _e1438;
    uint _e1444 = local_189.inner[0];
    local_190 = static_cast<uint>(_e1444);
    uint _e1448 = local_189.inner[1];
    output_1[static_cast<uint>(_e1448)] = braced_snapshot;
    type_5 _e1451 = output;
    local_38 = static_cast<uint>(13);
    local_191 = _e1451;
    uint _e1456 = local_38;
    uint _e1458 = local_191.inner[1];
    local_191.inner[1] = _e1458 + _e1456;
    uint _e1462 = local_191.inner[0];
    local_192 = static_cast<uint>(_e1462);
    uint _e1466 = local_191.inner[1];
    output_1[static_cast<uint>(_e1466)] = named_snapshot;
    type_5 _e1469 = output;
    local_39 = static_cast<uint>(14);
    local_193 = _e1469;
    uint _e1474 = local_39;
    uint _e1476 = local_193.inner[1];
    local_193.inner[1] = _e1476 + _e1474;
    uint _e1480 = local_193.inner[0];
    local_194 = static_cast<uint>(_e1480);
    uint _e1484 = local_193.inner[1];
    output_1[static_cast<uint>(_e1484)] = c_style_snapshot;
    type_5 _e1487 = cursor;
    local_195 = _e1487;
    uint _e1490 = local_195.inner[0];
    uint _e1493 = local_195.inner[1];
    uint _e1494 = static_cast<uint>(_e1493);
    switch(static_cast<uint>(_e1490)) {
        case 4u: {
            uint _e1496 = shared.inner[_e1494];
            local_196 = _e1496;
            break;
        }
        case 3u: {
            uint _e1499 = local.inner[_e1494];
            local_196 = _e1499;
            break;
        }
        default: {
            uint _e1502 = output_1[_e1494];
            local_196 = _e1502;
            break;
        }
    }
    uint _e1505 = local_196;
    type_5 _e1506 = output;
    local_40 = static_cast<uint>(15);
    local_197 = _e1506;
    uint _e1511 = local_40;
    uint _e1513 = local_197.inner[1];
    local_197.inner[1] = _e1513 + _e1511;
    uint _e1517 = local_197.inner[0];
    local_198 = static_cast<uint>(_e1517);
    uint _e1521 = local_197.inner[1];
    output_1[static_cast<uint>(_e1521)] = _e1505;
    switch(_e633) {
        case 3u: {
            uint _e1525 = local.inner[_e636];
            local_199 = _e1525;
            break;
        }
        default: {
            uint _e1528 = shared.inner[_e636];
            local_199 = _e1528;
            break;
        }
    }
    uint _e1531 = local_199;
    type_5 _e1532 = output;
    local_41 = static_cast<uint>(16);
    local_200 = _e1532;
    uint _e1537 = local_41;
    uint _e1539 = local_200.inner[1];
    local_200.inner[1] = _e1539 + _e1537;
    uint _e1543 = local_200.inner[0];
    local_201 = static_cast<uint>(_e1543);
    uint _e1547 = local_200.inner[1];
    output_1[static_cast<uint>(_e1547)] = _e1531;
    type_5 _e1550 = captured;
    local_202 = _e1550;
    uint _e1553 = local_202.inner[0];
    uint _e1556 = local_202.inner[1];
    uint _e1557 = static_cast<uint>(_e1556);
    switch(static_cast<uint>(_e1553)) {
        case 3u: {
            uint _e1559 = local.inner[_e1557];
            local_203 = _e1559;
            break;
        }
        default: {
            uint _e1562 = shared.inner[_e1557];
            local_203 = _e1562;
            break;
        }
    }
    uint _e1565 = local_203;
    type_5 _e1566 = output;
    local_42 = static_cast<uint>(17);
    local_204 = _e1566;
    uint _e1571 = local_42;
    uint _e1573 = local_204.inner[1];
    local_204.inner[1] = _e1573 + _e1571;
    uint _e1577 = local_204.inner[0];
    local_205 = static_cast<uint>(_e1577);
    uint _e1581 = local_204.inner[1];
    output_1[static_cast<uint>(_e1581)] = _e1565;
    type_5 _e1585 = frozen;
    local_206 = _e1585;
    uint _e1588 = local_206.inner[0];
    local_207 = static_cast<uint>(_e1588);
    uint _e1592 = local_206.inner[1];
    uint _e1595 = local.inner[static_cast<uint>(_e1592)];
    type_5 _e1596 = output;
    local_43 = static_cast<uint>(18);
    local_208 = _e1596;
    uint _e1601 = local_43;
    uint _e1603 = local_208.inner[1];
    local_208.inner[1] = _e1603 + _e1601;
    uint _e1607 = local_208.inner[0];
    local_209 = static_cast<uint>(_e1607);
    uint _e1611 = local_208.inner[1];
    output_1[static_cast<uint>(_e1611)] = _e1595;
    uint _e1614 = index;
    type_5 _e1615 = output;
    local_44 = static_cast<uint>(19);
    local_210 = _e1615;
    uint _e1620 = local_44;
    uint _e1622 = local_210.inner[1];
    local_210.inner[1] = _e1622 + _e1620;
    uint _e1626 = local_210.inner[0];
    local_211 = static_cast<uint>(_e1626);
    uint _e1630 = local_210.inner[1];
    output_1[static_cast<uint>(_e1630)] = _e1614;
    type_5 _e1633 = output;
    local_45 = static_cast<uint>(20);
    local_212 = _e1633;
    uint _e1638 = local_45;
    uint _e1640 = local_212.inner[1];
    local_212.inner[1] = _e1640 + _e1638;
    uint _e1644 = local_212.inner[0];
    local_213 = static_cast<uint>(_e1644);
    uint _e1648 = local_212.inner[1];
    output_1[static_cast<uint>(_e1648)] = after_capture;
    local_64 = uint {};
    source = type_5 {};
    source.inner[0] = 3u;
    source.inner[1] = 0u;
    type_5 _e1660 = source;
    copy = _e1660;
    type_5 _e1663 = copy;
    local_214 = _e1663;
    uint _e1666 = local_214.inner[0];
    local_215 = static_cast<uint>(_e1666);
    uint _e1670 = local_214.inner[1];
    uint _e1673 = local.inner[static_cast<uint>(_e1670)];
    local_64 = _e1673;
    uint _e1675 = local_64;
    local_65 = uint {};
    source_1 = type_5 {};
    source_1.inner[0] = 4u;
    source_1.inner[1] = 0u;
    type_5 _e1685 = source_1;
    copy_1 = _e1685;
    type_5 _e1688 = copy_1;
    local_216 = _e1688;
    uint _e1691 = local_216.inner[0];
    local_217 = static_cast<uint>(_e1691);
    uint _e1695 = local_216.inner[1];
    uint _e1698 = shared.inner[static_cast<uint>(_e1695)];
    local_65 = _e1698;
    uint _e1700 = local_65;
    type_5 _e1702 = output;
    local_46 = static_cast<uint>(21);
    local_218 = _e1702;
    uint _e1707 = local_46;
    uint _e1709 = local_218.inner[1];
    local_218.inner[1] = _e1709 + _e1707;
    uint _e1713 = local_218.inner[0];
    local_219 = static_cast<uint>(_e1713);
    uint _e1717 = local_218.inner[1];
    output_1[static_cast<uint>(_e1717)] = _e1675 + _e1700;
    uint _e1720 = guarded_total;
    type_5 _e1721 = output;
    local_47 = static_cast<uint>(25);
    local_220 = _e1721;
    uint _e1726 = local_47;
    uint _e1728 = local_220.inner[1];
    local_220.inner[1] = _e1728 + _e1726;
    uint _e1732 = local_220.inner[0];
    local_221 = static_cast<uint>(_e1732);
    uint _e1736 = local_220.inner[1];
    output_1[static_cast<uint>(_e1736)] = _e1720;
    type_5 _e1739 = kept;
    local_222 = _e1739;
    uint _e1742 = local_222.inner[0];
    type_5 _e1747 = old_null;
    local_223 = _e1747;
    uint _e1750 = local_223.inner[0];
    type_5 _e1756 = output;
    local_48 = static_cast<uint>(26);
    local_224 = _e1756;
    uint _e1761 = local_48;
    uint _e1763 = local_224.inner[1];
    local_224.inner[1] = _e1763 + _e1761;
    uint _e1767 = local_224.inner[0];
    local_225 = static_cast<uint>(_e1767);
    uint _e1771 = local_224.inner[1];
    output_1[static_cast<uint>(_e1771)] = static_cast<uint>(!((_e1742 != 1u))) + static_cast<uint>(!((_e1750 != 1u)));
    type_5 _e1774 = output;
    local_49 = static_cast<uint>(27);
    local_226 = _e1774;
    uint _e1779 = local_49;
    uint _e1781 = local_226.inner[1];
    local_226.inner[1] = _e1781 + _e1779;
    uint _e1785 = local_226.inner[0];
    local_227 = static_cast<uint>(_e1785);
    uint _e1789 = local_226.inner[1];
    output_1[static_cast<uint>(_e1789)] = selected_snapshot;
    type_5 _e1793 = selected;
    local_228 = _e1793;
    uint _e1796 = local_228.inner[0];
    type_5 _e1804 = output;
    local_50 = static_cast<uint>(28);
    local_229 = _e1804;
    uint _e1809 = local_50;
    uint _e1811 = local_229.inner[1];
    local_229.inner[1] = _e1811 + _e1809;
    uint _e1815 = local_229.inner[0];
    local_230 = static_cast<uint>(_e1815);
    uint _e1819 = local_229.inner[1];
    output_1[static_cast<uint>(_e1819)] = static_cast<uint>(_e961) + (2u * static_cast<uint>(!((_e1796 != 1u))));
    uint _e1822 = counter;
    type_5 _e1823 = output;
    local_51 = static_cast<uint>(29);
    local_231 = _e1823;
    uint _e1828 = local_51;
    uint _e1830 = local_231.inner[1];
    local_231.inner[1] = _e1830 + _e1828;
    uint _e1834 = local_231.inner[0];
    local_232 = static_cast<uint>(_e1834);
    uint _e1838 = local_231.inner[1];
    output_1[static_cast<uint>(_e1838)] = _e1822;
    local_53 = static_cast<uint>(2);
    local_66 = uint {};
    source_2 = type_5 {};
    source_2.inner[0] = 3u;
    source_2.inner[1] = 0u;
    uint _e1852 = local_53;
    uint _e1854 = source_2.inner[1];
    source_2.inner[1] = _e1854 + _e1852;
    type_5 _e1858 = source_2;
    copy_2 = _e1858;
    type_5 _e1861 = copy_2;
    local_233 = _e1861;
    uint _e1864 = local_233.inner[0];
    local_234 = static_cast<uint>(_e1864);
    uint _e1868 = local_233.inner[1];
    uint _e1871 = local.inner[static_cast<uint>(_e1868)];
    local_66 = _e1871;
    uint _e1873 = local_66;
    type_5 _e1874 = output;
    local_52 = static_cast<uint>(30);
    local_235 = _e1874;
    uint _e1879 = local_52;
    uint _e1881 = local_235.inner[1];
    local_235.inner[1] = _e1881 + _e1879;
    uint _e1885 = local_235.inner[0];
    local_236 = static_cast<uint>(_e1885);
    uint _e1889 = local_235.inner[1];
    output_1[static_cast<uint>(_e1889)] = _e1873;
    local_237 = type_5 {};
    local_237.inner[0] = 1u;
    uint _e1897 = local_237.inner[0];
    local_238 = type_5 {};
    local_238.inner[0] = 1u;
    uint _e1907 = local_238.inner[0];
    type_5 _e1913 = output;
    local_54 = static_cast<uint>(31);
    local_239 = _e1913;
    uint _e1918 = local_54;
    uint _e1920 = local_239.inner[1];
    local_239.inner[1] = _e1920 + _e1918;
    uint _e1924 = local_239.inner[0];
    local_240 = static_cast<uint>(_e1924);
    uint _e1928 = local_239.inner[1];
    output_1[static_cast<uint>(_e1928)] = static_cast<uint>(!((_e1897 != 1u))) + static_cast<uint>(!((_e1907 != 1u)));
    uint _e1933 = local.inner[0];
    type_5 _e1934 = output;
    local_55 = static_cast<uint>(35);
    local_241 = _e1934;
    uint _e1939 = local_55;
    uint _e1941 = local_241.inner[1];
    local_241.inner[1] = _e1941 + _e1939;
    uint _e1945 = local_241.inner[0];
    local_242 = static_cast<uint>(_e1945);
    uint _e1949 = local_241.inner[1];
    output_1[static_cast<uint>(_e1949)] = _e1933;
    uint _e1954 = local.inner[1];
    type_5 _e1955 = output;
    local_56 = static_cast<uint>(36);
    local_243 = _e1955;
    uint _e1960 = local_56;
    uint _e1962 = local_243.inner[1];
    local_243.inner[1] = _e1962 + _e1960;
    uint _e1966 = local_243.inner[0];
    local_244 = static_cast<uint>(_e1966);
    uint _e1970 = local_243.inner[1];
    output_1[static_cast<uint>(_e1970)] = _e1954;
    uint _e1975 = shared.inner[1];
    type_5 _e1976 = output;
    local_57 = static_cast<uint>(37);
    local_245 = _e1976;
    uint _e1981 = local_57;
    uint _e1983 = local_245.inner[1];
    local_245.inner[1] = _e1983 + _e1981;
    uint _e1987 = local_245.inner[0];
    local_246 = static_cast<uint>(_e1987);
    uint _e1991 = local_245.inner[1];
    output_1[static_cast<uint>(_e1991)] = _e1975;
    uint _e1996 = shared.inner[2];
    type_5 _e1997 = output;
    local_58 = static_cast<uint>(38);
    local_247 = _e1997;
    uint _e2002 = local_58;
    uint _e2004 = local_247.inner[1];
    local_247.inner[1] = _e2004 + _e2002;
    uint _e2008 = local_247.inner[0];
    local_248 = static_cast<uint>(_e2008);
    uint _e2012 = local_247.inner[1];
    output_1[static_cast<uint>(_e2012)] = _e1996;
    type_5 _e2015 = old_null;
    local_249 = _e2015;
    uint _e2018 = local_249.inner[0];
    type_5 _e2025 = selected;
    local_250 = _e2025;
    uint _e2028 = local_250.inner[0];
    type_5 _e2034 = output;
    local_59 = static_cast<uint>(39);
    local_251 = _e2034;
    uint _e2039 = local_59;
    uint _e2041 = local_251.inner[1];
    local_251.inner[1] = _e2041 + _e2039;
    uint _e2045 = local_251.inner[0];
    local_252 = static_cast<uint>(_e2045);
    uint _e2049 = local_251.inner[1];
    output_1[static_cast<uint>(_e2049)] = (static_cast<uint>(!((_e2018 != 1u))) + static_cast<uint>(_e961)) + static_cast<uint>(!((_e2028 != 1u)));
}
