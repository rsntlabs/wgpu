RWByteAddressBuffer output_1 : register(u0);
groupshared uint shared_[3];

typedef uint ret_ZeroValuearray2_uint_[2];
ret_ZeroValuearray2_uint_ ZeroValuearray2_uint_() {
    return (uint[2])0;
}

uint absent_unsigned_u002a()
{
    uint value_2[2] = (uint[2])0;
    uint local_253[2] = (uint[2])0;
    bool local_254 = (bool)0;
    uint local_255 = (uint)0;
    uint local_256[2] = (uint[2])0;

    value_2 = ZeroValuearray2_uint_();
    value_2[0] = 1u;
    uint _e6[2] = value_2;
    local_253 = _e6;
    uint _e9[2] = local_253;
    local_256 = _e9;
    uint _e11 = local_256[0];
    local_254 = (_e11 != 1u);
    bool _e14 = local_254;
    if (_e14) {
        local_255 = 37u;
    } else {
        local_255 = 41u;
    }
    uint _e20 = local_255;
    return _e20;
}

uint absent_const_u0020_unsigned_u002a()
{
    uint value_3[2] = (uint[2])0;
    uint local_257[2] = (uint[2])0;
    bool local_258 = (bool)0;
    uint local_259 = (uint)0;
    uint local_260[2] = (uint[2])0;

    value_3 = ZeroValuearray2_uint_();
    value_3[0] = 1u;
    uint _e6[2] = value_3;
    local_257 = _e6;
    uint _e9[2] = local_257;
    local_260 = _e9;
    uint _e11 = local_260[0];
    local_258 = (_e11 != 1u);
    bool _e14 = local_258;
    if (_e14) {
        local_259 = 37u;
    } else {
        local_259 = 41u;
    }
    uint _e20 = local_259;
    return _e20;
}

uint ZeroValueuint() {
    return (uint)0;
}

bool ZeroValuebool() {
    return (bool)0;
}

[numthreads(1, 1, 1)]
void pointer_value_construction(uint local_invocation_index : SV_GroupIndex)
{
    [loop]
    for (uint zero_flat_index = local_invocation_index; zero_flat_index < 3u; zero_flat_index += 1u) {
        uint zero_index = zero_flat_index;
        shared_[zero_index] = (uint)0;
    }
    GroupMemoryBarrierWithGroupSync();
    uint output[2] = (uint[2])0;
    uint local[4] = (uint[4])0;
    uint local_1 = (uint)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    uint empty[2] = (uint[2])0;
    uint braced_empty[2] = (uint[2])0;
    uint from_zero[2] = (uint[2])0;
    uint from_braced_zero[2] = (uint[2])0;
    uint qualified_null[2] = (uint[2])0;
    uint cast_null[2] = (uint[2])0;
    uint cursor[2] = (uint[2])0;
    uint functional[2] = (uint[2])0;
    uint local_4 = (uint)0;
    uint braced[2] = (uint[2])0;
    uint local_5 = (uint)0;
    uint named[2] = (uint[2])0;
    uint local_6 = (uint)0;
    uint c_style[2] = (uint[2])0;
    uint read_functional[2] = (uint[2])0;
    uint read_braced[2] = (uint[2])0;
    uint read_named[2] = (uint[2])0;
    uint read_c_style[2] = (uint[2])0;
    uint local_7 = (uint)0;
    uint fixed[2] = (uint[2])0;
    uint mutable_copy[2] = (uint[2])0;
    uint braced_fixed[2] = (uint[2])0;
    uint local_8 = (uint)0;
    uint local_9 = (uint)0;
    uint local_10 = (uint)0;
    uint local_11 = (uint)0;
    uint local_12 = (uint)0;
    uint local_13 = (uint)0;
    uint counter = (uint)0;
    uint index = (uint)0;
    uint captured[2] = (uint[2])0;
    uint local_14 = (uint)0;
    uint frozen[2] = (uint[2])0;
    uint selected[2] = (uint[2])0;
    uint guarded_total = (uint)0;
    uint branch = (uint)0;
    uint local_15 = (uint)0;
    uint local_16[2] = (uint[2])0;
    uint local_17 = (uint)0;
    uint local_18 = (uint)0;
    uint local_19 = (uint)0;
    uint local_20 = (uint)0;
    uint local_21 = (uint)0;
    uint saved[2] = (uint[2])0;
    uint local_22 = (uint)0;
    uint kept[2] = (uint[2])0;
    uint old_null[2] = (uint[2])0;
    uint local_23 = (uint)0;
    uint local_24 = (uint)0;
    uint local_25 = (uint)0;
    uint local_26 = (uint)0;
    uint local_27 = (uint)0;
    uint local_28 = (uint)0;
    uint local_29 = (uint)0;
    uint local_30 = (uint)0;
    uint local_31 = (uint)0;
    uint local_32 = (uint)0;
    uint local_33 = (uint)0;
    uint local_34 = (uint)0;
    uint local_35 = (uint)0;
    uint local_36 = (uint)0;
    uint local_37 = (uint)0;
    uint local_38 = (uint)0;
    uint local_39 = (uint)0;
    uint local_40 = (uint)0;
    uint local_41 = (uint)0;
    uint local_42 = (uint)0;
    uint local_43 = (uint)0;
    uint local_44 = (uint)0;
    uint local_45 = (uint)0;
    uint local_46 = (uint)0;
    uint local_47 = (uint)0;
    uint local_48 = (uint)0;
    uint local_49 = (uint)0;
    uint local_50 = (uint)0;
    uint local_51 = (uint)0;
    uint local_52 = (uint)0;
    uint local_53 = (uint)0;
    uint local_54 = (uint)0;
    uint local_55 = (uint)0;
    uint local_56 = (uint)0;
    uint local_57 = (uint)0;
    uint local_58 = (uint)0;
    uint local_59 = (uint)0;
    uint value[2] = (uint[2])0;
    uint amount = (uint)0;
    bool local_60 = (bool)0;
    uint local_61 = (uint)0;
    uint value_1[2] = (uint[2])0;
    uint amount_1 = (uint)0;
    bool local_62 = (bool)0;
    uint local_63 = (uint)0;
    uint source[2] = (uint[2])0;
    uint copy[2] = (uint[2])0;
    uint local_64 = (uint)0;
    uint source_1[2] = (uint[2])0;
    uint copy_1[2] = (uint[2])0;
    uint local_65 = (uint)0;
    uint source_2[2] = (uint[2])0;
    uint copy_2[2] = (uint[2])0;
    uint local_66 = (uint)0;
    uint local_67[2] = (uint[2])0;
    uint local_68 = (uint)0;
    uint local_69[2] = (uint[2])0;
    uint local_70 = (uint)0;
    uint local_71[2] = (uint[2])0;
    uint local_72 = (uint)0;
    uint local_73[2] = (uint[2])0;
    uint local_74[2] = (uint[2])0;
    uint local_75 = (uint)0;
    uint local_76[2] = (uint[2])0;
    uint local_77 = (uint)0;
    uint local_78[2] = (uint[2])0;
    uint local_79 = (uint)0;
    uint local_80[2] = (uint[2])0;
    uint local_81 = (uint)0;
    uint local_82[2] = (uint[2])0;
    uint local_83 = (uint)0;
    uint local_84[2] = (uint[2])0;
    uint local_85 = (uint)0;
    uint local_86[2] = (uint[2])0;
    uint local_87 = (uint)0;
    uint local_88[2] = (uint[2])0;
    uint local_89 = (uint)0;
    uint local_90[2] = (uint[2])0;
    uint local_91 = (uint)0;
    uint local_92[2] = (uint[2])0;
    uint local_93 = (uint)0;
    uint local_94[2] = (uint[2])0;
    uint local_95 = (uint)0;
    uint local_96[2] = (uint[2])0;
    uint local_97[2] = (uint[2])0;
    uint local_98[2] = (uint[2])0;
    uint local_99 = (uint)0;
    uint local_100[2] = (uint[2])0;
    uint local_101[2] = (uint[2])0;
    uint local_102[2] = (uint[2])0;
    uint local_103 = (uint)0;
    uint local_104[2] = (uint[2])0;
    uint local_105[2] = (uint[2])0;
    uint local_106[2] = (uint[2])0;
    uint local_107 = (uint)0;
    uint local_108[2] = (uint[2])0;
    uint local_109[2] = (uint[2])0;
    uint local_110[2] = (uint[2])0;
    uint local_111 = (uint)0;
    uint local_112[2] = (uint[2])0;
    uint local_113[2] = (uint[2])0;
    uint local_114 = (uint)0;
    uint local_115[2] = (uint[2])0;
    uint local_116 = (uint)0;
    uint local_117[2] = (uint[2])0;
    uint local_118[2] = (uint[2])0;
    uint local_119[2] = (uint[2])0;
    uint local_120[2] = (uint[2])0;
    uint local_121 = (uint)0;
    uint local_122[2] = (uint[2])0;
    uint local_123 = (uint)0;
    uint local_124[2] = (uint[2])0;
    uint local_125[2] = (uint[2])0;
    uint local_126[2] = (uint[2])0;
    uint local_127 = (uint)0;
    uint local_128[2] = (uint[2])0;
    uint local_129[2] = (uint[2])0;
    uint local_130[2] = (uint[2])0;
    uint local_131 = (uint)0;
    uint local_132[2] = (uint[2])0;
    uint local_133[2] = (uint[2])0;
    uint local_134 = (uint)0;
    uint local_135[2] = (uint[2])0;
    uint local_136 = (uint)0;
    uint local_137[2] = (uint[2])0;
    uint local_138[2] = (uint[2])0;
    uint local_139[2] = (uint[2])0;
    uint local_140[2] = (uint[2])0;
    uint local_141 = (uint)0;
    uint local_142[2] = (uint[2])0;
    uint local_143[2] = (uint[2])0;
    uint local_144 = (uint)0;
    uint local_145 = (uint)0;
    uint local_146 = (uint)0;
    uint local_147[2] = (uint[2])0;
    uint local_148[2] = (uint[2])0;
    uint local_149[2] = (uint[2])0;
    uint local_150[2] = (uint[2])0;
    uint local_151[2] = (uint[2])0;
    uint local_152[2] = (uint[2])0;
    uint local_153[2] = (uint[2])0;
    uint local_154 = (uint)0;
    uint local_155[2] = (uint[2])0;
    uint local_156 = (uint)0;
    uint local_157[2] = (uint[2])0;
    uint local_158 = (uint)0;
    uint local_159[2] = (uint[2])0;
    uint local_160 = (uint)0;
    uint local_161[2] = (uint[2])0;
    uint local_162 = (uint)0;
    uint local_163[2] = (uint[2])0;
    uint local_164 = (uint)0;
    uint local_165[2] = (uint[2])0;
    uint local_166 = (uint)0;
    uint local_167[2] = (uint[2])0;
    uint local_168 = (uint)0;
    uint local_169[2] = (uint[2])0;
    uint local_170 = (uint)0;
    uint local_171[2] = (uint[2])0;
    uint local_172 = (uint)0;
    uint local_173[2] = (uint[2])0;
    uint local_174 = (uint)0;
    uint local_175[2] = (uint[2])0;
    uint local_176 = (uint)0;
    uint local_177[2] = (uint[2])0;
    uint local_178 = (uint)0;
    uint local_179[2] = (uint[2])0;
    uint local_180 = (uint)0;
    uint local_181[2] = (uint[2])0;
    uint local_182 = (uint)0;
    uint local_183[2] = (uint[2])0;
    uint local_184 = (uint)0;
    uint local_185[2] = (uint[2])0;
    uint local_186 = (uint)0;
    uint local_187[2] = (uint[2])0;
    uint local_188 = (uint)0;
    uint local_189[2] = (uint[2])0;
    uint local_190 = (uint)0;
    uint local_191[2] = (uint[2])0;
    uint local_192 = (uint)0;
    uint local_193[2] = (uint[2])0;
    uint local_194 = (uint)0;
    uint local_195[2] = (uint[2])0;
    uint local_196 = (uint)0;
    uint local_197[2] = (uint[2])0;
    uint local_198 = (uint)0;
    uint local_199 = (uint)0;
    uint local_200[2] = (uint[2])0;
    uint local_201 = (uint)0;
    uint local_202[2] = (uint[2])0;
    uint local_203 = (uint)0;
    uint local_204[2] = (uint[2])0;
    uint local_205 = (uint)0;
    uint local_206[2] = (uint[2])0;
    uint local_207 = (uint)0;
    uint local_208[2] = (uint[2])0;
    uint local_209 = (uint)0;
    uint local_210[2] = (uint[2])0;
    uint local_211 = (uint)0;
    uint local_212[2] = (uint[2])0;
    uint local_213 = (uint)0;
    uint local_214[2] = (uint[2])0;
    uint local_215 = (uint)0;
    uint local_216[2] = (uint[2])0;
    uint local_217 = (uint)0;
    uint local_218[2] = (uint[2])0;
    uint local_219 = (uint)0;
    uint local_220[2] = (uint[2])0;
    uint local_221 = (uint)0;
    uint local_222[2] = (uint[2])0;
    uint local_223[2] = (uint[2])0;
    uint local_224[2] = (uint[2])0;
    uint local_225 = (uint)0;
    uint local_226[2] = (uint[2])0;
    uint local_227 = (uint)0;
    uint local_228[2] = (uint[2])0;
    uint local_229[2] = (uint[2])0;
    uint local_230 = (uint)0;
    uint local_231[2] = (uint[2])0;
    uint local_232 = (uint)0;
    uint local_233[2] = (uint[2])0;
    uint local_234 = (uint)0;
    uint local_235[2] = (uint[2])0;
    uint local_236 = (uint)0;
    uint local_237[2] = (uint[2])0;
    uint local_238[2] = (uint[2])0;
    uint local_239[2] = (uint[2])0;
    uint local_240 = (uint)0;
    uint local_241[2] = (uint[2])0;
    uint local_242 = (uint)0;
    uint local_243[2] = (uint[2])0;
    uint local_244 = (uint)0;
    uint local_245[2] = (uint[2])0;
    uint local_246 = (uint)0;
    uint local_247[2] = (uint[2])0;
    uint local_248 = (uint)0;
    uint local_249[2] = (uint[2])0;
    uint local_250[2] = (uint[2])0;
    uint local_251[2] = (uint[2])0;
    uint local_252 = (uint)0;

    output = ZeroValuearray2_uint_();
    output[0] = 2u;
    output[1] = 0u;
    local[0] = 3u;
    local[1] = 5u;
    local[2] = 7u;
    local[3] = 11u;
    shared_[int(0)] = 13u;
    shared_[int(1)] = 17u;
    shared_[int(2)] = 19u;
    uint _e26[2] = output;
    local_1 = uint(int(32));
    local_67 = _e26;
    uint _e31 = local_1;
    uint _e33 = local_67[1];
    local_67[1] = (_e33 + _e31);
    uint _e37 = local_67[0];
    local_68 = uint(_e37);
    uint _e41 = local_67[1];
    output_1.Store(uint(_e41)*4, asuint(23u));
    uint _e46[2] = output;
    local_2 = uint(int(33));
    local_69 = _e46;
    uint _e51 = local_2;
    uint _e53 = local_69[1];
    local_69[1] = (_e53 + _e51);
    uint _e57 = local_69[0];
    local_70 = uint(_e57);
    uint _e61 = local_69[1];
    output_1.Store(uint(_e61)*4, asuint(29u));
    uint _e65[2] = output;
    local_3 = uint(int(34));
    local_71 = _e65;
    uint _e70 = local_3;
    uint _e72 = local_71[1];
    local_71[1] = (_e72 + _e70);
    uint _e76 = local_71[0];
    local_72 = uint(_e76);
    uint _e80 = local_71[1];
    output_1.Store(uint(_e80)*4, asuint(31u));
    empty = ZeroValuearray2_uint_();
    empty[0] = 1u;
    braced_empty = ZeroValuearray2_uint_();
    braced_empty[0] = 1u;
    from_zero = ZeroValuearray2_uint_();
    from_zero[0] = 1u;
    from_braced_zero = ZeroValuearray2_uint_();
    from_braced_zero[0] = 1u;
    qualified_null = ZeroValuearray2_uint_();
    qualified_null[0] = 1u;
    cast_null = ZeroValuearray2_uint_();
    cast_null[0] = 1u;
    cursor = ZeroValuearray2_uint_();
    cursor[0] = 3u;
    cursor[1] = 0u;
    uint _e115[2] = cursor;
    functional = _e115;
    uint _e117[2] = cursor;
    local_4 = uint(int(1));
    braced = _e117;
    uint _e122 = local_4;
    uint _e124 = braced[1];
    braced[1] = (_e124 + _e122);
    uint _e127[2] = cursor;
    local_5 = uint(int(2));
    named = _e127;
    uint _e132 = local_5;
    uint _e134 = named[1];
    named[1] = (_e134 + _e132);
    uint _e137[2] = cursor;
    local_6 = uint(int(3));
    c_style = _e137;
    uint _e142 = local_6;
    uint _e144 = c_style[1];
    c_style[1] = (_e144 + _e142);
    local_73 = ZeroValuearray2_uint_();
    local_73[0] = 4u;
    local_73[1] = 0u;
    uint _e153[2] = local_73;
    cursor = _e153;
    uint _e155[2] = functional;
    local_74 = _e155;
    uint _e158 = local_74[0];
    uint _e159 = uint(_e158);
    uint _e161 = local_74[1];
    uint _e162 = uint(_e161);
    switch(_e159) {
        case 4u: {
            uint _e164 = shared_[min(uint(_e162), 2u)];
            local_75 = _e164;
            break;
        }
        case 3u: {
            uint _e167 = local[min(uint(_e162), 3u)];
            local_75 = _e167;
            break;
        }
        default: {
            uint _e170 = asuint(output_1.Load(_e162*4));
            local_75 = _e170;
            break;
        }
    }
    uint _e173 = local_75;
    uint _e175 = (_e173 + 2u);
    switch(_e159) {
        case 4u: {
            shared_[min(uint(_e162), 2u)] = _e175;
            break;
        }
        case 3u: {
            local[min(uint(_e162), 3u)] = _e175;
            break;
        }
        default: {
            output_1.Store(_e162*4, asuint(_e175));
            break;
        }
    }
    uint _e180[2] = braced;
    local_76 = _e180;
    uint _e183 = local_76[0];
    uint _e184 = uint(_e183);
    uint _e186 = local_76[1];
    uint _e187 = uint(_e186);
    switch(_e184) {
        case 4u: {
            uint _e189 = shared_[min(uint(_e187), 2u)];
            local_77 = _e189;
            break;
        }
        case 3u: {
            uint _e192 = local[min(uint(_e187), 3u)];
            local_77 = _e192;
            break;
        }
        default: {
            uint _e195 = asuint(output_1.Load(_e187*4));
            local_77 = _e195;
            break;
        }
    }
    uint _e198 = local_77;
    uint _e200 = (_e198 + 3u);
    switch(_e184) {
        case 4u: {
            shared_[min(uint(_e187), 2u)] = _e200;
            break;
        }
        case 3u: {
            local[min(uint(_e187), 3u)] = _e200;
            break;
        }
        default: {
            output_1.Store(_e187*4, asuint(_e200));
            break;
        }
    }
    uint _e205[2] = named;
    local_78 = _e205;
    uint _e208 = local_78[0];
    uint _e209 = uint(_e208);
    uint _e211 = local_78[1];
    uint _e212 = uint(_e211);
    switch(_e209) {
        case 4u: {
            uint _e214 = shared_[min(uint(_e212), 2u)];
            local_79 = _e214;
            break;
        }
        case 3u: {
            uint _e217 = local[min(uint(_e212), 3u)];
            local_79 = _e217;
            break;
        }
        default: {
            uint _e220 = asuint(output_1.Load(_e212*4));
            local_79 = _e220;
            break;
        }
    }
    uint _e223 = local_79;
    uint _e225 = (_e223 + 5u);
    switch(_e209) {
        case 4u: {
            shared_[min(uint(_e212), 2u)] = _e225;
            break;
        }
        case 3u: {
            local[min(uint(_e212), 3u)] = _e225;
            break;
        }
        default: {
            output_1.Store(_e212*4, asuint(_e225));
            break;
        }
    }
    uint _e230[2] = c_style;
    local_80 = _e230;
    uint _e233 = local_80[0];
    uint _e234 = uint(_e233);
    uint _e236 = local_80[1];
    uint _e237 = uint(_e236);
    switch(_e234) {
        case 4u: {
            uint _e239 = shared_[min(uint(_e237), 2u)];
            local_81 = _e239;
            break;
        }
        case 3u: {
            uint _e242 = local[min(uint(_e237), 3u)];
            local_81 = _e242;
            break;
        }
        default: {
            uint _e245 = asuint(output_1.Load(_e237*4));
            local_81 = _e245;
            break;
        }
    }
    uint _e248 = local_81;
    uint _e250 = (_e248 + 7u);
    switch(_e234) {
        case 4u: {
            shared_[min(uint(_e237), 2u)] = _e250;
            break;
        }
        case 3u: {
            local[min(uint(_e237), 3u)] = _e250;
            break;
        }
        default: {
            output_1.Store(_e237*4, asuint(_e250));
            break;
        }
    }
    uint _e254[2] = functional;
    local_82 = _e254;
    uint _e257 = local_82[0];
    uint _e260 = local_82[1];
    uint _e261 = uint(_e260);
    switch(uint(_e257)) {
        case 4u: {
            uint _e263 = shared_[min(uint(_e261), 2u)];
            local_83 = _e263;
            break;
        }
        case 3u: {
            uint _e266 = local[min(uint(_e261), 3u)];
            local_83 = _e266;
            break;
        }
        default: {
            uint _e269 = asuint(output_1.Load(_e261*4));
            local_83 = _e269;
            break;
        }
    }
    uint first_copy = local_83;
    uint _e273[2] = functional;
    read_functional = _e273;
    uint _e275[2] = braced;
    read_braced = _e275;
    uint _e277[2] = named;
    read_named = _e277;
    uint _e279[2] = c_style;
    read_c_style = _e279;
    uint _e282[2] = read_functional;
    uint _e284[2] = read_braced;
    local_84 = _e282;
    uint _e287 = local_84[0];
    uint _e290 = local_84[1];
    uint _e291 = uint(_e290);
    switch(uint(_e287)) {
        case 4u: {
            uint _e293 = shared_[min(uint(_e291), 2u)];
            local_85 = _e293;
            break;
        }
        case 3u: {
            uint _e296 = local[min(uint(_e291), 3u)];
            local_85 = _e296;
            break;
        }
        default: {
            uint _e299 = asuint(output_1.Load(_e291*4));
            local_85 = _e299;
            break;
        }
    }
    uint _e302 = local_85;
    local_86 = _e284;
    uint _e305 = local_86[0];
    uint _e308 = local_86[1];
    uint _e309 = uint(_e308);
    switch(uint(_e305)) {
        case 4u: {
            uint _e311 = shared_[min(uint(_e309), 2u)];
            local_87 = _e311;
            break;
        }
        case 3u: {
            uint _e314 = local[min(uint(_e309), 3u)];
            local_87 = _e314;
            break;
        }
        default: {
            uint _e317 = asuint(output_1.Load(_e309*4));
            local_87 = _e317;
            break;
        }
    }
    uint _e320 = local_87;
    uint _e323[2] = read_named;
    local_88 = _e323;
    uint _e326 = local_88[0];
    uint _e329 = local_88[1];
    uint _e330 = uint(_e329);
    switch(uint(_e326)) {
        case 4u: {
            uint _e332 = shared_[min(uint(_e330), 2u)];
            local_89 = _e332;
            break;
        }
        case 3u: {
            uint _e335 = local[min(uint(_e330), 3u)];
            local_89 = _e335;
            break;
        }
        default: {
            uint _e338 = asuint(output_1.Load(_e330*4));
            local_89 = _e338;
            break;
        }
    }
    uint _e341 = local_89;
    uint _e344[2] = read_c_style;
    local_90 = _e344;
    uint _e347 = local_90[0];
    uint _e350 = local_90[1];
    uint _e351 = uint(_e350);
    switch(uint(_e347)) {
        case 4u: {
            uint _e353 = shared_[min(uint(_e351), 2u)];
            local_91 = _e353;
            break;
        }
        case 3u: {
            uint _e356 = local[min(uint(_e351), 3u)];
            local_91 = _e356;
            break;
        }
        default: {
            uint _e359 = asuint(output_1.Load(_e351*4));
            local_91 = _e359;
            break;
        }
    }
    uint _e362 = local_91;
    uint qualified_sum = (((_e302 + _e320) + _e341) + _e362);
    local_7 = uint(int(1));
    fixed = ZeroValuearray2_uint_();
    fixed[0] = 4u;
    fixed[1] = 0u;
    uint _e373 = local_7;
    uint _e375 = fixed[1];
    fixed[1] = (_e375 + _e373);
    uint _e379[2] = fixed;
    mutable_copy = _e379;
    uint _e383 = mutable_copy[1];
    mutable_copy[1] = (_e383 + 1u);
    uint _e387[2] = mutable_copy;
    local_92 = _e387;
    uint _e390 = local_92[0];
    local_93 = uint(_e390);
    uint _e394 = local_92[1];
    uint _e395 = uint(_e394);
    uint _e397 = shared_[min(uint(_e395), 2u)];
    shared_[min(uint(_e395), 2u)] = (_e397 + 11u);
    uint _e401[2] = fixed;
    braced_fixed = _e401;
    uint _e405 = braced_fixed[1];
    braced_fixed[1] = (_e405 + 1u);
    uint _e409[2] = fixed;
    local_94 = _e409;
    uint _e412 = local_94[0];
    local_95 = uint(_e412);
    uint _e416 = local_94[1];
    uint fixed_snapshot = shared_[min(uint(uint(_e416)), 2u)];
    local_96 = ZeroValuearray2_uint_();
    local_96[0] = 3u;
    local_96[1] = 0u;
    uint _e426[2] = local_96;
    cursor = _e426;
    uint _e427[2] = cursor;
    local_97 = ZeroValuearray2_uint_();
    local_97[0] = 4u;
    local_97[1] = 0u;
    uint _e434[2] = local_97;
    cursor = _e434;
    local_8 = uint(1u);
    local_98 = _e427;
    uint _e439 = local_8;
    uint _e441 = local_98[1];
    local_98[1] = (_e441 + _e439);
    uint _e445 = local_98[0];
    uint _e448 = local_98[1];
    uint _e449 = uint(_e448);
    switch(uint(_e445)) {
        case 4u: {
            uint _e451 = shared_[min(uint(_e449), 2u)];
            local_99 = _e451;
            break;
        }
        case 3u: {
            uint _e454 = local[min(uint(_e449), 3u)];
            local_99 = _e454;
            break;
        }
        default: {
            uint _e457 = asuint(output_1.Load(_e449*4));
            local_99 = _e457;
            break;
        }
    }
    uint functional_snapshot = local_99;
    local_100 = ZeroValuearray2_uint_();
    local_100[0] = 4u;
    local_100[1] = 0u;
    uint _e467[2] = local_100;
    cursor = _e467;
    uint _e468[2] = cursor;
    uint _e469[2] = output;
    local_9 = uint(int(32));
    uint _e474 = local_9;
    uint _e476 = local_101[1];
    local_101[1] = (_e476 + _e474);
    cursor = _e469;
    local_10 = uint(2u);
    local_102 = _e468;
    uint _e483 = local_10;
    uint _e485 = local_102[1];
    local_102[1] = (_e485 + _e483);
    uint _e489 = local_102[0];
    uint _e492 = local_102[1];
    uint _e493 = uint(_e492);
    switch(uint(_e489)) {
        case 4u: {
            uint _e495 = shared_[min(uint(_e493), 2u)];
            local_103 = _e495;
            break;
        }
        case 3u: {
            uint _e498 = local[min(uint(_e493), 3u)];
            local_103 = _e498;
            break;
        }
        default: {
            uint _e501 = asuint(output_1.Load(_e493*4));
            local_103 = _e501;
            break;
        }
    }
    uint braced_snapshot = local_103;
    uint _e505[2] = output;
    local_11 = uint(int(32));
    uint _e510 = local_11;
    uint _e512 = local_104[1];
    local_104[1] = (_e512 + _e510);
    cursor = _e505;
    uint _e515[2] = cursor;
    local_105 = ZeroValuearray2_uint_();
    local_105[0] = 3u;
    local_105[1] = 0u;
    uint _e522[2] = local_105;
    cursor = _e522;
    local_12 = uint(1u);
    local_106 = _e515;
    uint _e527 = local_12;
    uint _e529 = local_106[1];
    local_106[1] = (_e529 + _e527);
    uint _e533 = local_106[0];
    uint _e536 = local_106[1];
    uint _e537 = uint(_e536);
    switch(uint(_e533)) {
        case 4u: {
            uint _e539 = shared_[min(uint(_e537), 2u)];
            local_107 = _e539;
            break;
        }
        case 3u: {
            uint _e542 = local[min(uint(_e537), 3u)];
            local_107 = _e542;
            break;
        }
        default: {
            uint _e545 = asuint(output_1.Load(_e537*4));
            local_107 = _e545;
            break;
        }
    }
    uint named_snapshot = local_107;
    local_108 = ZeroValuearray2_uint_();
    local_108[0] = 3u;
    local_108[1] = 0u;
    uint _e555[2] = local_108;
    cursor = _e555;
    uint _e556[2] = cursor;
    local_109 = ZeroValuearray2_uint_();
    local_109[0] = 4u;
    local_109[1] = 0u;
    uint _e563[2] = local_109;
    cursor = _e563;
    local_13 = uint(0u);
    local_110 = _e556;
    uint _e568 = local_13;
    uint _e570 = local_110[1];
    local_110[1] = (_e570 + _e568);
    uint _e574 = local_110[0];
    uint _e577 = local_110[1];
    uint _e578 = uint(_e577);
    switch(uint(_e574)) {
        case 4u: {
            uint _e580 = shared_[min(uint(_e578), 2u)];
            local_111 = _e580;
            break;
        }
        case 3u: {
            uint _e583 = local[min(uint(_e578), 3u)];
            local_111 = _e583;
            break;
        }
        default: {
            uint _e586 = asuint(output_1.Load(_e578*4));
            local_111 = _e586;
            break;
        }
    }
    uint c_style_snapshot = local_111;
    counter = 0u;
    index = 0u;
    uint _e594 = counter;
    counter = (_e594 + uint(int(1)));
    uint _e598 = index;
    index = (_e598 + uint(int(1)));
    captured = ZeroValuearray2_uint_();
    captured[0] = 3u;
    captured[1] = 0u;
    uint _e609 = captured[1];
    captured[1] = (_e609 + _e598);
    uint _e613[2] = captured;
    local_14 = uint(int(1));
    local_112 = ZeroValuearray2_uint_();
    local_112[0] = 4u;
    local_112[1] = 0u;
    uint _e623 = local_14;
    uint _e625 = local_112[1];
    local_112[1] = (_e625 + _e623);
    uint _e628[2] = local_112;
    captured = _e628;
    index = 3u;
    local_113 = _e613;
    uint _e632 = local_113[0];
    uint _e633 = uint(_e632);
    uint _e635 = local_113[1];
    uint _e636 = uint(_e635);
    switch(_e633) {
        case 3u: {
            uint _e638 = local[min(uint(_e636), 3u)];
            local_114 = _e638;
            break;
        }
        default: {
            uint _e641 = shared_[min(uint(_e636), 2u)];
            local_114 = _e641;
            break;
        }
    }
    uint _e644 = local_114;
    uint _e646 = (_e644 + 13u);
    switch(_e633) {
        case 3u: {
            local[min(uint(_e636), 3u)] = _e646;
            break;
        }
        default: {
            shared_[min(uint(_e636), 2u)] = _e646;
            break;
        }
    }
    uint _e649 = counter;
    counter = (_e649 + uint(int(1)));
    uint _e653 = index;
    index = (_e653 - uint(int(1)));
    frozen = ZeroValuearray2_uint_();
    frozen[0] = 3u;
    frozen[1] = 0u;
    uint _e664 = frozen[1];
    frozen[1] = (_e664 + _e653);
    index = 0u;
    uint _e668[2] = functional;
    local_115 = _e668;
    uint _e671 = local_115[0];
    uint _e672 = uint(_e671);
    uint _e674 = local_115[1];
    uint _e675 = uint(_e674);
    switch(_e672) {
        case 4u: {
            uint _e677 = shared_[min(uint(_e675), 2u)];
            local_116 = _e677;
            break;
        }
        case 3u: {
            uint _e680 = local[min(uint(_e675), 3u)];
            local_116 = _e680;
            break;
        }
        default: {
            uint _e683 = asuint(output_1.Load(_e675*4));
            local_116 = _e683;
            break;
        }
    }
    uint _e686 = local_116;
    uint _e688 = (_e686 + 2u);
    switch(_e672) {
        case 4u: {
            shared_[min(uint(_e675), 2u)] = _e688;
            break;
        }
        case 3u: {
            local[min(uint(_e675), 3u)] = _e688;
            break;
        }
        default: {
            output_1.Store(_e675*4, asuint(_e688));
            break;
        }
    }
    uint after_capture = counter;
    selected = ZeroValuearray2_uint_();
    selected[0] = 1u;
    guarded_total = 0u;
    {
        branch = 0u;
        uint2 loop_bound = uint2(4294967295u, 4294967295u);
        bool loop_init = true;
        while(true) {
            if (all(loop_bound == uint2(0u, 0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                uint _e863 = branch;
                branch = (_e863 + uint(int(1)));
            }
            loop_init = false;
            uint _e701 = branch;
            if ((_e701 < 3u)) {
            } else {
                break;
            }
            uint _e704 = branch;
            if ((_e704 == 0u)) {
                local_21 = 0u;
                local_20 = 1u;
            } else {
                uint _e711 = branch;
                if ((_e711 == 1u)) {
                    local_15 = uint(int(1));
                    local_19 = 0u;
                    local_18 = 1u;
                } else {
                    uint _e721[2] = output;
                    local_16 = _e721;
                    local_17 = uint(int(32));
                    local_19 = 0u;
                    local_18 = 0u;
                }
                uint _e731 = local_19;
                local_21 = _e731;
                local_20 = 0u;
            }
            uint _e736 = local_20;
            if ((_e736 != 0u)) {
                local_117 = ZeroValuearray2_uint_();
                local_117[0] = 1u;
            } else {
                uint _e744 = local_18;
                if ((_e744 != 0u)) {
                    local_117 = ZeroValuearray2_uint_();
                    local_117[0] = 4u;
                    local_117[1] = 0u;
                    uint _e754 = local_15;
                    uint _e756 = local_117[1];
                    local_117[1] = (_e756 + _e754);
                } else {
                    uint _e760[2] = local_16;
                    local_117 = _e760;
                    uint _e763 = local_17;
                    uint _e765 = local_117[1];
                    local_117[1] = (_e765 + _e763);
                }
            }
            uint _e769 = local_21;
            uint _e772 = local_117[1];
            local_117[1] = (_e772 + _e769);
            uint _e775[2] = local_117;
            selected = _e775;
            uint _e777[2] = selected;
            saved = _e777;
            local_118 = ZeroValuearray2_uint_();
            local_118[0] = 1u;
            uint _e783[2] = local_118;
            selected = _e783;
            uint _e785[2] = saved;
            local_119 = _e785;
            uint _e788 = local_119[0];
            if ((_e788 != 1u)) {
                uint _e791 = branch;
                uint _e792[2] = saved;
                local_120 = _e792;
                uint _e795 = local_120[0];
                uint _e796 = uint(_e795);
                uint _e798 = local_120[1];
                uint _e799 = uint(_e798);
                local_121 = ZeroValueuint();
                bool should_continue = false;
                switch(_e796) {
                    case 4u: {
                        uint _e803 = shared_[min(uint(_e799), 2u)];
                        local_121 = _e803;
                        break;
                    }
                    case 2u: {
                        uint _e805 = asuint(output_1.Load(_e799*4));
                        local_121 = _e805;
                        break;
                    }
                    default: {
                        break;
                    }
                }
                uint _e806 = local_121;
                uint _e807 = (_e806 + _e791);
                bool should_continue_1 = false;
                switch(_e796) {
                    case 4u: {
                        shared_[min(uint(_e799), 2u)] = _e807;
                        break;
                    }
                    case 2u: {
                        output_1.Store(_e799*4, asuint(_e807));
                        break;
                    }
                    default: {
                        break;
                    }
                }
                uint _e810[2] = saved;
                local_122 = _e810;
                uint _e813 = local_122[0];
                uint _e816 = local_122[1];
                uint _e817 = uint(_e816);
                local_123 = ZeroValueuint();
                bool should_continue_2 = false;
                switch(uint(_e813)) {
                    case 4u: {
                        uint _e821 = shared_[min(uint(_e817), 2u)];
                        local_123 = _e821;
                        break;
                    }
                    case 2u: {
                        uint _e823 = asuint(output_1.Load(_e817*4));
                        local_123 = _e823;
                        break;
                    }
                    default: {
                        break;
                    }
                }
                uint _e824 = local_123;
                uint _e825 = guarded_total;
                guarded_total = (_e825 + _e824);
            }
            uint _e827[2] = selected;
            local_124 = _e827;
            uint _e830 = local_124[0];
            uint _e835[2] = saved;
            local_125 = _e835;
            uint _e838 = local_125[0];
            uint _e845[2] = output;
            uint _e846 = branch;
            local_126 = _e845;
            uint _e852 = local_126[1];
            local_126[1] = (_e852 + uint((22u + _e846)));
            uint _e856 = local_126[0];
            local_127 = uint(_e856);
            uint _e860 = local_126[1];
            output_1.Store(uint(_e860)*4, asuint((uint(!((_e830 != 1u))) + (2u * uint((_e838 != 1u))))));
        }
    }
    uint _e867[2] = output;
    local_22 = uint(int(33));
    kept = _e867;
    uint _e872 = local_22;
    uint _e874 = kept[1];
    kept[1] = (_e874 + _e872);
    uint _e878[2] = selected;
    old_null = _e878;
    uint _e881[2] = kept;
    selected = _e881;
    local_128 = ZeroValuearray2_uint_();
    local_128[0] = 1u;
    uint _e886[2] = local_128;
    kept = _e886;
    uint _e888[2] = old_null;
    local_129 = _e888;
    uint _e891 = local_129[0];
    if ((_e891 != 1u)) {
        uint _e894[2] = output;
        local_23 = uint(int(34));
        local_130 = _e894;
        uint _e899 = local_23;
        uint _e901 = local_130[1];
        local_130[1] = (_e901 + _e899);
        uint _e905 = local_130[0];
        local_131 = uint(_e905);
        uint _e909 = local_130[1];
        uint _e910 = uint(_e909);
        uint _e912 = asuint(output_1.Load(_e910*4));
        output_1.Store(_e910*4, asuint((_e912 + 1000u)));
    }
    uint _e916[2] = selected;
    local_132 = _e916;
    uint _e919 = local_132[0];
    if ((_e919 != 1u)) {
        uint _e922[2] = selected;
        local_133 = _e922;
        uint _e925 = local_133[0];
        uint _e926 = uint(_e925);
        uint _e928 = local_133[1];
        uint _e929 = uint(_e928);
        local_134 = ZeroValueuint();
        switch(_e926) {
            case 4u: {
                uint _e933 = shared_[min(uint(_e929), 2u)];
                local_134 = _e933;
                break;
            }
            case 2u: {
                uint _e935 = asuint(output_1.Load(_e929*4));
                local_134 = _e935;
                break;
            }
            default: {
                break;
            }
        }
        uint _e936 = local_134;
        uint _e938 = (_e936 + 5u);
        switch(_e926) {
            case 4u: {
                shared_[min(uint(_e929), 2u)] = _e938;
                break;
            }
            case 2u: {
                output_1.Store(_e929*4, asuint(_e938));
                break;
            }
            default: {
                break;
            }
        }
    }
    uint _e941[2] = selected;
    local_135 = _e941;
    uint _e944 = local_135[0];
    uint _e947 = local_135[1];
    uint _e948 = uint(_e947);
    local_136 = ZeroValueuint();
    switch(uint(_e944)) {
        case 4u: {
            uint _e952 = shared_[min(uint(_e948), 2u)];
            local_136 = _e952;
            break;
        }
        case 2u: {
            uint _e954 = asuint(output_1.Load(_e948*4));
            local_136 = _e954;
            break;
        }
        default: {
            break;
        }
    }
    uint selected_snapshot = local_136;
    uint _e956[2] = selected;
    local_137 = _e956;
    uint _e959 = local_137[0];
    bool _e961 = (_e959 != 1u);
    local_138 = ZeroValuearray2_uint_();
    local_138[0] = 1u;
    uint _e966[2] = local_138;
    selected = _e966;
    uint _e967 = counter;
    counter = (_e967 + uint(int(1)));
    uint _e971[2] = output;
    local_24 = uint(int(34));
    amount = ZeroValueuint();
    local_60 = ZeroValuebool();
    local_61 = ZeroValueuint();
    value = _e971;
    uint _e982 = local_24;
    uint _e984 = value[1];
    value[1] = (_e984 + _e982);
    amount = 7u;
    uint _e989 = counter;
    counter = (_e989 + uint(int(1)));
    uint _e994[2] = value;
    local_139 = _e994;
    uint _e997 = local_139[0];
    local_60 = (_e997 != 1u);
    bool _e1001 = local_60;
    if (_e1001) {
        uint _e1002 = amount;
        uint _e1003[2] = value;
        local_140 = _e1003;
        uint _e1006 = local_140[0];
        local_141 = uint(_e1006);
        uint _e1010 = local_140[1];
        uint _e1011 = uint(_e1010);
        uint _e1013 = asuint(output_1.Load(_e1011*4));
        local_61 = _e1013;
        uint _e1015 = local_61;
        output_1.Store(_e1011*4, asuint((_e1015 + _e1002)));
    }
    amount_1 = ZeroValueuint();
    local_62 = ZeroValuebool();
    local_63 = ZeroValueuint();
    value_1 = ZeroValuearray2_uint_();
    value_1[0] = 1u;
    amount_1 = 1000u;
    uint _e1030 = counter;
    counter = (_e1030 + uint(int(1)));
    uint _e1035[2] = value_1;
    local_142 = _e1035;
    uint _e1038 = local_142[0];
    local_62 = (_e1038 != 1u);
    bool _e1042 = local_62;
    if (_e1042) {
        uint _e1043[2] = value_1;
        local_143 = _e1043;
        uint _e1046 = local_143[0];
        local_144 = uint(_e1046);
        uint _e1050 = local_143[1];
        local_145 = uint(_e1050);
        local_146 = ZeroValueuint();
        uint _e1055 = local_146;
        local_63 = _e1055;
    }
    uint _e1058[2] = empty;
    local_147 = _e1058;
    uint _e1061 = local_147[0];
    uint _e1067[2] = braced_empty;
    local_148 = _e1067;
    uint _e1070 = local_148[0];
    uint _e1077[2] = from_zero;
    local_149 = _e1077;
    uint _e1080 = local_149[0];
    uint _e1087[2] = from_braced_zero;
    local_150 = _e1087;
    uint _e1090 = local_150[0];
    uint _e1097[2] = qualified_null;
    local_151 = _e1097;
    uint _e1100 = local_151[0];
    uint _e1107[2] = cast_null;
    local_152 = _e1107;
    uint _e1110 = local_152[0];
    uint _e1116[2] = output;
    local_25 = uint(int(0));
    local_153 = _e1116;
    uint _e1121 = local_25;
    uint _e1123 = local_153[1];
    local_153[1] = (_e1123 + _e1121);
    uint _e1127 = local_153[0];
    local_154 = uint(_e1127);
    uint _e1131 = local_153[1];
    output_1.Store(uint(_e1131)*4, asuint((((((uint(!((_e1061 != 1u))) + uint(!((_e1070 != 1u)))) + uint(!((_e1080 != 1u)))) + uint(!((_e1090 != 1u)))) + uint(!((_e1100 != 1u)))) + uint(!((_e1110 != 1u))))));
    const uint _e1134 = absent_unsigned_u002a();
    const uint _e1135 = absent_const_u0020_unsigned_u002a();
    uint _e1137[2] = output;
    local_26 = uint(int(1));
    local_155 = _e1137;
    uint _e1142 = local_26;
    uint _e1144 = local_155[1];
    local_155[1] = (_e1144 + _e1142);
    uint _e1148 = local_155[0];
    local_156 = uint(_e1148);
    uint _e1152 = local_155[1];
    output_1.Store(uint(_e1152)*4, asuint((_e1134 + _e1135)));
    uint _e1155[2] = output;
    local_27 = uint(int(2));
    local_157 = _e1155;
    uint _e1160 = local_27;
    uint _e1162 = local_157[1];
    local_157[1] = (_e1162 + _e1160);
    uint _e1166 = local_157[0];
    local_158 = uint(_e1166);
    uint _e1170 = local_157[1];
    output_1.Store(uint(_e1170)*4, asuint(first_copy));
    uint _e1173[2] = braced;
    local_159 = _e1173;
    uint _e1176 = local_159[0];
    uint _e1179 = local_159[1];
    uint _e1180 = uint(_e1179);
    switch(uint(_e1176)) {
        case 4u: {
            uint _e1182 = shared_[min(uint(_e1180), 2u)];
            local_160 = _e1182;
            break;
        }
        case 3u: {
            uint _e1185 = local[min(uint(_e1180), 3u)];
            local_160 = _e1185;
            break;
        }
        default: {
            uint _e1188 = asuint(output_1.Load(_e1180*4));
            local_160 = _e1188;
            break;
        }
    }
    uint _e1191 = local_160;
    uint _e1192[2] = output;
    local_28 = uint(int(3));
    local_161 = _e1192;
    uint _e1197 = local_28;
    uint _e1199 = local_161[1];
    local_161[1] = (_e1199 + _e1197);
    uint _e1203 = local_161[0];
    local_162 = uint(_e1203);
    uint _e1207 = local_161[1];
    output_1.Store(uint(_e1207)*4, asuint(_e1191));
    uint _e1210[2] = named;
    local_163 = _e1210;
    uint _e1213 = local_163[0];
    uint _e1216 = local_163[1];
    uint _e1217 = uint(_e1216);
    switch(uint(_e1213)) {
        case 4u: {
            uint _e1219 = shared_[min(uint(_e1217), 2u)];
            local_164 = _e1219;
            break;
        }
        case 3u: {
            uint _e1222 = local[min(uint(_e1217), 3u)];
            local_164 = _e1222;
            break;
        }
        default: {
            uint _e1225 = asuint(output_1.Load(_e1217*4));
            local_164 = _e1225;
            break;
        }
    }
    uint _e1228 = local_164;
    uint _e1229[2] = output;
    local_29 = uint(int(4));
    local_165 = _e1229;
    uint _e1234 = local_29;
    uint _e1236 = local_165[1];
    local_165[1] = (_e1236 + _e1234);
    uint _e1240 = local_165[0];
    local_166 = uint(_e1240);
    uint _e1244 = local_165[1];
    output_1.Store(uint(_e1244)*4, asuint(_e1228));
    uint _e1247[2] = c_style;
    local_167 = _e1247;
    uint _e1250 = local_167[0];
    uint _e1253 = local_167[1];
    uint _e1254 = uint(_e1253);
    switch(uint(_e1250)) {
        case 4u: {
            uint _e1256 = shared_[min(uint(_e1254), 2u)];
            local_168 = _e1256;
            break;
        }
        case 3u: {
            uint _e1259 = local[min(uint(_e1254), 3u)];
            local_168 = _e1259;
            break;
        }
        default: {
            uint _e1262 = asuint(output_1.Load(_e1254*4));
            local_168 = _e1262;
            break;
        }
    }
    uint _e1265 = local_168;
    uint _e1266[2] = output;
    local_30 = uint(int(5));
    local_169 = _e1266;
    uint _e1271 = local_30;
    uint _e1273 = local_169[1];
    local_169[1] = (_e1273 + _e1271);
    uint _e1277 = local_169[0];
    local_170 = uint(_e1277);
    uint _e1281 = local_169[1];
    output_1.Store(uint(_e1281)*4, asuint(_e1265));
    uint _e1284[2] = cursor;
    local_171 = _e1284;
    uint _e1287 = local_171[0];
    uint _e1290 = local_171[1];
    uint _e1291 = uint(_e1290);
    switch(uint(_e1287)) {
        case 4u: {
            uint _e1293 = shared_[min(uint(_e1291), 2u)];
            local_172 = _e1293;
            break;
        }
        case 3u: {
            uint _e1296 = local[min(uint(_e1291), 3u)];
            local_172 = _e1296;
            break;
        }
        default: {
            uint _e1299 = asuint(output_1.Load(_e1291*4));
            local_172 = _e1299;
            break;
        }
    }
    uint _e1302 = local_172;
    uint _e1303[2] = output;
    local_31 = uint(int(6));
    local_173 = _e1303;
    uint _e1308 = local_31;
    uint _e1310 = local_173[1];
    local_173[1] = (_e1310 + _e1308);
    uint _e1314 = local_173[0];
    local_174 = uint(_e1314);
    uint _e1318 = local_173[1];
    output_1.Store(uint(_e1318)*4, asuint(_e1302));
    uint _e1321[2] = output;
    local_32 = uint(int(7));
    local_175 = _e1321;
    uint _e1326 = local_32;
    uint _e1328 = local_175[1];
    local_175[1] = (_e1328 + _e1326);
    uint _e1332 = local_175[0];
    local_176 = uint(_e1332);
    uint _e1336 = local_175[1];
    output_1.Store(uint(_e1336)*4, asuint(qualified_sum));
    uint _e1339[2] = output;
    local_33 = uint(int(8));
    local_177 = _e1339;
    uint _e1344 = local_33;
    uint _e1346 = local_177[1];
    local_177[1] = (_e1346 + _e1344);
    uint _e1350 = local_177[0];
    local_178 = uint(_e1350);
    uint _e1354 = local_177[1];
    output_1.Store(uint(_e1354)*4, asuint(fixed_snapshot));
    uint _e1357[2] = mutable_copy;
    local_179 = _e1357;
    uint _e1360 = local_179[0];
    local_180 = uint(_e1360);
    uint _e1364 = local_179[1];
    uint _e1367 = shared_[min(uint(uint(_e1364)), 2u)];
    uint _e1368[2] = output;
    local_34 = uint(int(9));
    local_181 = _e1368;
    uint _e1373 = local_34;
    uint _e1375 = local_181[1];
    local_181[1] = (_e1375 + _e1373);
    uint _e1379 = local_181[0];
    local_182 = uint(_e1379);
    uint _e1383 = local_181[1];
    output_1.Store(uint(_e1383)*4, asuint(_e1367));
    uint _e1386[2] = braced_fixed;
    local_183 = _e1386;
    uint _e1389 = local_183[0];
    local_184 = uint(_e1389);
    uint _e1393 = local_183[1];
    uint _e1396 = shared_[min(uint(uint(_e1393)), 2u)];
    uint _e1397[2] = output;
    local_35 = uint(int(10));
    local_185 = _e1397;
    uint _e1402 = local_35;
    uint _e1404 = local_185[1];
    local_185[1] = (_e1404 + _e1402);
    uint _e1408 = local_185[0];
    local_186 = uint(_e1408);
    uint _e1412 = local_185[1];
    output_1.Store(uint(_e1412)*4, asuint(_e1396));
    uint _e1415[2] = output;
    local_36 = uint(int(11));
    local_187 = _e1415;
    uint _e1420 = local_36;
    uint _e1422 = local_187[1];
    local_187[1] = (_e1422 + _e1420);
    uint _e1426 = local_187[0];
    local_188 = uint(_e1426);
    uint _e1430 = local_187[1];
    output_1.Store(uint(_e1430)*4, asuint(functional_snapshot));
    uint _e1433[2] = output;
    local_37 = uint(int(12));
    local_189 = _e1433;
    uint _e1438 = local_37;
    uint _e1440 = local_189[1];
    local_189[1] = (_e1440 + _e1438);
    uint _e1444 = local_189[0];
    local_190 = uint(_e1444);
    uint _e1448 = local_189[1];
    output_1.Store(uint(_e1448)*4, asuint(braced_snapshot));
    uint _e1451[2] = output;
    local_38 = uint(int(13));
    local_191 = _e1451;
    uint _e1456 = local_38;
    uint _e1458 = local_191[1];
    local_191[1] = (_e1458 + _e1456);
    uint _e1462 = local_191[0];
    local_192 = uint(_e1462);
    uint _e1466 = local_191[1];
    output_1.Store(uint(_e1466)*4, asuint(named_snapshot));
    uint _e1469[2] = output;
    local_39 = uint(int(14));
    local_193 = _e1469;
    uint _e1474 = local_39;
    uint _e1476 = local_193[1];
    local_193[1] = (_e1476 + _e1474);
    uint _e1480 = local_193[0];
    local_194 = uint(_e1480);
    uint _e1484 = local_193[1];
    output_1.Store(uint(_e1484)*4, asuint(c_style_snapshot));
    uint _e1487[2] = cursor;
    local_195 = _e1487;
    uint _e1490 = local_195[0];
    uint _e1493 = local_195[1];
    uint _e1494 = uint(_e1493);
    switch(uint(_e1490)) {
        case 4u: {
            uint _e1496 = shared_[min(uint(_e1494), 2u)];
            local_196 = _e1496;
            break;
        }
        case 3u: {
            uint _e1499 = local[min(uint(_e1494), 3u)];
            local_196 = _e1499;
            break;
        }
        default: {
            uint _e1502 = asuint(output_1.Load(_e1494*4));
            local_196 = _e1502;
            break;
        }
    }
    uint _e1505 = local_196;
    uint _e1506[2] = output;
    local_40 = uint(int(15));
    local_197 = _e1506;
    uint _e1511 = local_40;
    uint _e1513 = local_197[1];
    local_197[1] = (_e1513 + _e1511);
    uint _e1517 = local_197[0];
    local_198 = uint(_e1517);
    uint _e1521 = local_197[1];
    output_1.Store(uint(_e1521)*4, asuint(_e1505));
    switch(_e633) {
        case 3u: {
            uint _e1525 = local[min(uint(_e636), 3u)];
            local_199 = _e1525;
            break;
        }
        default: {
            uint _e1528 = shared_[min(uint(_e636), 2u)];
            local_199 = _e1528;
            break;
        }
    }
    uint _e1531 = local_199;
    uint _e1532[2] = output;
    local_41 = uint(int(16));
    local_200 = _e1532;
    uint _e1537 = local_41;
    uint _e1539 = local_200[1];
    local_200[1] = (_e1539 + _e1537);
    uint _e1543 = local_200[0];
    local_201 = uint(_e1543);
    uint _e1547 = local_200[1];
    output_1.Store(uint(_e1547)*4, asuint(_e1531));
    uint _e1550[2] = captured;
    local_202 = _e1550;
    uint _e1553 = local_202[0];
    uint _e1556 = local_202[1];
    uint _e1557 = uint(_e1556);
    switch(uint(_e1553)) {
        case 3u: {
            uint _e1559 = local[min(uint(_e1557), 3u)];
            local_203 = _e1559;
            break;
        }
        default: {
            uint _e1562 = shared_[min(uint(_e1557), 2u)];
            local_203 = _e1562;
            break;
        }
    }
    uint _e1565 = local_203;
    uint _e1566[2] = output;
    local_42 = uint(int(17));
    local_204 = _e1566;
    uint _e1571 = local_42;
    uint _e1573 = local_204[1];
    local_204[1] = (_e1573 + _e1571);
    uint _e1577 = local_204[0];
    local_205 = uint(_e1577);
    uint _e1581 = local_204[1];
    output_1.Store(uint(_e1581)*4, asuint(_e1565));
    uint _e1585[2] = frozen;
    local_206 = _e1585;
    uint _e1588 = local_206[0];
    local_207 = uint(_e1588);
    uint _e1592 = local_206[1];
    uint _e1595 = local[min(uint(uint(_e1592)), 3u)];
    uint _e1596[2] = output;
    local_43 = uint(int(18));
    local_208 = _e1596;
    uint _e1601 = local_43;
    uint _e1603 = local_208[1];
    local_208[1] = (_e1603 + _e1601);
    uint _e1607 = local_208[0];
    local_209 = uint(_e1607);
    uint _e1611 = local_208[1];
    output_1.Store(uint(_e1611)*4, asuint(_e1595));
    uint _e1614 = index;
    uint _e1615[2] = output;
    local_44 = uint(int(19));
    local_210 = _e1615;
    uint _e1620 = local_44;
    uint _e1622 = local_210[1];
    local_210[1] = (_e1622 + _e1620);
    uint _e1626 = local_210[0];
    local_211 = uint(_e1626);
    uint _e1630 = local_210[1];
    output_1.Store(uint(_e1630)*4, asuint(_e1614));
    uint _e1633[2] = output;
    local_45 = uint(int(20));
    local_212 = _e1633;
    uint _e1638 = local_45;
    uint _e1640 = local_212[1];
    local_212[1] = (_e1640 + _e1638);
    uint _e1644 = local_212[0];
    local_213 = uint(_e1644);
    uint _e1648 = local_212[1];
    output_1.Store(uint(_e1648)*4, asuint(after_capture));
    local_64 = ZeroValueuint();
    source = ZeroValuearray2_uint_();
    source[0] = 3u;
    source[1] = 0u;
    uint _e1660[2] = source;
    copy = _e1660;
    uint _e1663[2] = copy;
    local_214 = _e1663;
    uint _e1666 = local_214[0];
    local_215 = uint(_e1666);
    uint _e1670 = local_214[1];
    uint _e1673 = local[min(uint(uint(_e1670)), 3u)];
    local_64 = _e1673;
    uint _e1675 = local_64;
    local_65 = ZeroValueuint();
    source_1 = ZeroValuearray2_uint_();
    source_1[0] = 4u;
    source_1[1] = 0u;
    uint _e1685[2] = source_1;
    copy_1 = _e1685;
    uint _e1688[2] = copy_1;
    local_216 = _e1688;
    uint _e1691 = local_216[0];
    local_217 = uint(_e1691);
    uint _e1695 = local_216[1];
    uint _e1698 = shared_[min(uint(uint(_e1695)), 2u)];
    local_65 = _e1698;
    uint _e1700 = local_65;
    uint _e1702[2] = output;
    local_46 = uint(int(21));
    local_218 = _e1702;
    uint _e1707 = local_46;
    uint _e1709 = local_218[1];
    local_218[1] = (_e1709 + _e1707);
    uint _e1713 = local_218[0];
    local_219 = uint(_e1713);
    uint _e1717 = local_218[1];
    output_1.Store(uint(_e1717)*4, asuint((_e1675 + _e1700)));
    uint _e1720 = guarded_total;
    uint _e1721[2] = output;
    local_47 = uint(int(25));
    local_220 = _e1721;
    uint _e1726 = local_47;
    uint _e1728 = local_220[1];
    local_220[1] = (_e1728 + _e1726);
    uint _e1732 = local_220[0];
    local_221 = uint(_e1732);
    uint _e1736 = local_220[1];
    output_1.Store(uint(_e1736)*4, asuint(_e1720));
    uint _e1739[2] = kept;
    local_222 = _e1739;
    uint _e1742 = local_222[0];
    uint _e1747[2] = old_null;
    local_223 = _e1747;
    uint _e1750 = local_223[0];
    uint _e1756[2] = output;
    local_48 = uint(int(26));
    local_224 = _e1756;
    uint _e1761 = local_48;
    uint _e1763 = local_224[1];
    local_224[1] = (_e1763 + _e1761);
    uint _e1767 = local_224[0];
    local_225 = uint(_e1767);
    uint _e1771 = local_224[1];
    output_1.Store(uint(_e1771)*4, asuint((uint(!((_e1742 != 1u))) + uint(!((_e1750 != 1u))))));
    uint _e1774[2] = output;
    local_49 = uint(int(27));
    local_226 = _e1774;
    uint _e1779 = local_49;
    uint _e1781 = local_226[1];
    local_226[1] = (_e1781 + _e1779);
    uint _e1785 = local_226[0];
    local_227 = uint(_e1785);
    uint _e1789 = local_226[1];
    output_1.Store(uint(_e1789)*4, asuint(selected_snapshot));
    uint _e1793[2] = selected;
    local_228 = _e1793;
    uint _e1796 = local_228[0];
    uint _e1804[2] = output;
    local_50 = uint(int(28));
    local_229 = _e1804;
    uint _e1809 = local_50;
    uint _e1811 = local_229[1];
    local_229[1] = (_e1811 + _e1809);
    uint _e1815 = local_229[0];
    local_230 = uint(_e1815);
    uint _e1819 = local_229[1];
    output_1.Store(uint(_e1819)*4, asuint((uint(_e961) + (2u * uint(!((_e1796 != 1u)))))));
    uint _e1822 = counter;
    uint _e1823[2] = output;
    local_51 = uint(int(29));
    local_231 = _e1823;
    uint _e1828 = local_51;
    uint _e1830 = local_231[1];
    local_231[1] = (_e1830 + _e1828);
    uint _e1834 = local_231[0];
    local_232 = uint(_e1834);
    uint _e1838 = local_231[1];
    output_1.Store(uint(_e1838)*4, asuint(_e1822));
    local_53 = uint(int(2));
    local_66 = ZeroValueuint();
    source_2 = ZeroValuearray2_uint_();
    source_2[0] = 3u;
    source_2[1] = 0u;
    uint _e1852 = local_53;
    uint _e1854 = source_2[1];
    source_2[1] = (_e1854 + _e1852);
    uint _e1858[2] = source_2;
    copy_2 = _e1858;
    uint _e1861[2] = copy_2;
    local_233 = _e1861;
    uint _e1864 = local_233[0];
    local_234 = uint(_e1864);
    uint _e1868 = local_233[1];
    uint _e1871 = local[min(uint(uint(_e1868)), 3u)];
    local_66 = _e1871;
    uint _e1873 = local_66;
    uint _e1874[2] = output;
    local_52 = uint(int(30));
    local_235 = _e1874;
    uint _e1879 = local_52;
    uint _e1881 = local_235[1];
    local_235[1] = (_e1881 + _e1879);
    uint _e1885 = local_235[0];
    local_236 = uint(_e1885);
    uint _e1889 = local_235[1];
    output_1.Store(uint(_e1889)*4, asuint(_e1873));
    local_237 = ZeroValuearray2_uint_();
    local_237[0] = 1u;
    uint _e1897 = local_237[0];
    local_238 = ZeroValuearray2_uint_();
    local_238[0] = 1u;
    uint _e1907 = local_238[0];
    uint _e1913[2] = output;
    local_54 = uint(int(31));
    local_239 = _e1913;
    uint _e1918 = local_54;
    uint _e1920 = local_239[1];
    local_239[1] = (_e1920 + _e1918);
    uint _e1924 = local_239[0];
    local_240 = uint(_e1924);
    uint _e1928 = local_239[1];
    output_1.Store(uint(_e1928)*4, asuint((uint(!((_e1897 != 1u))) + uint(!((_e1907 != 1u))))));
    uint _e1933 = local[int(0)];
    uint _e1934[2] = output;
    local_55 = uint(int(35));
    local_241 = _e1934;
    uint _e1939 = local_55;
    uint _e1941 = local_241[1];
    local_241[1] = (_e1941 + _e1939);
    uint _e1945 = local_241[0];
    local_242 = uint(_e1945);
    uint _e1949 = local_241[1];
    output_1.Store(uint(_e1949)*4, asuint(_e1933));
    uint _e1954 = local[int(1)];
    uint _e1955[2] = output;
    local_56 = uint(int(36));
    local_243 = _e1955;
    uint _e1960 = local_56;
    uint _e1962 = local_243[1];
    local_243[1] = (_e1962 + _e1960);
    uint _e1966 = local_243[0];
    local_244 = uint(_e1966);
    uint _e1970 = local_243[1];
    output_1.Store(uint(_e1970)*4, asuint(_e1954));
    uint _e1975 = shared_[int(1)];
    uint _e1976[2] = output;
    local_57 = uint(int(37));
    local_245 = _e1976;
    uint _e1981 = local_57;
    uint _e1983 = local_245[1];
    local_245[1] = (_e1983 + _e1981);
    uint _e1987 = local_245[0];
    local_246 = uint(_e1987);
    uint _e1991 = local_245[1];
    output_1.Store(uint(_e1991)*4, asuint(_e1975));
    uint _e1996 = shared_[int(2)];
    uint _e1997[2] = output;
    local_58 = uint(int(38));
    local_247 = _e1997;
    uint _e2002 = local_58;
    uint _e2004 = local_247[1];
    local_247[1] = (_e2004 + _e2002);
    uint _e2008 = local_247[0];
    local_248 = uint(_e2008);
    uint _e2012 = local_247[1];
    output_1.Store(uint(_e2012)*4, asuint(_e1996));
    uint _e2015[2] = old_null;
    local_249 = _e2015;
    uint _e2018 = local_249[0];
    uint _e2025[2] = selected;
    local_250 = _e2025;
    uint _e2028 = local_250[0];
    uint _e2034[2] = output;
    local_59 = uint(int(39));
    local_251 = _e2034;
    uint _e2039 = local_59;
    uint _e2041 = local_251[1];
    local_251[1] = (_e2041 + _e2039);
    uint _e2045 = local_251[0];
    local_252 = uint(_e2045);
    uint _e2049 = local_251[1];
    output_1.Store(uint(_e2049)*4, asuint(((uint(!((_e2018 != 1u))) + uint(_e961)) + uint(!((_e2028 != 1u))))));
}
