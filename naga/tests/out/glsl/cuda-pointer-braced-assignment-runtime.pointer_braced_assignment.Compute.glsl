#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_5 {
    uint value;
};
layout(std430) readonly buffer type_3_block_0Compute { int _group_0_binding_0_cs[][3]; };

layout(std430) buffer type_4_block_1Compute { uint _group_0_binding_1_cs[]; };

layout(std140) uniform type_5_block_2Compute { type_5 _group_0_binding_2_cs; };


void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint input_[2] = uint[2](0u, 0u);
    uint output_[2] = uint[2](0u, 0u);
    uint local[2] = uint[2](0u, 0u);
    int a[3] = int[3](0, 0, 0);
    int b[3] = int[3](0, 0, 0);
    uint p[2] = uint[2](0u, 0u);
    uint q[2] = uint[2](0u, 0u);
    uint local_1[2] = uint[2](0u, 0u);
    uint local_2[2] = uint[2](0u, 0u);
    bool local_3 = false;
    uint local_4[2] = uint[2](0u, 0u);
    uint local_5 = 0u;
    uint local_6[2] = uint[2](0u, 0u);
    bool local_7 = false;
    uint local_8[2] = uint[2](0u, 0u);
    uint local_9 = 0u;
    uint local_10[2] = uint[2](0u, 0u);
    bool local_11 = false;
    uint saved[2] = uint[2](0u, 0u);
    uint local_12[2] = uint[2](0u, 0u);
    uint local_13[2] = uint[2](0u, 0u);
    uint local_14 = 0u;
    uint local_15[2] = uint[2](0u, 0u);
    uint local_16 = 0u;
    uint local_17[2] = uint[2](0u, 0u);
    uint local_18 = 0u;
    uint local_19[2] = uint[2](0u, 0u);
    uint local_20 = 0u;
    uint order = 0u;
    uint local_21 = 0u;
    uint local_22[2] = uint[2](0u, 0u);
    uint local_23 = 0u;
    uint local_24[2] = uint[2](0u, 0u);
    uint local_25 = 0u;
    uint local_26[2] = uint[2](0u, 0u);
    uint local_27 = 0u;
    uint local_28 = 0u;
    uint local_29 = 0u;
    uint local_30 = 0u;
    uint local_31 = 0u;
    uint local_32[2] = uint[2](0u, 0u);
    uint chosen[2] = uint[2](0u, 0u);
    uint local_33[2] = uint[2](0u, 0u);
    uint local_34[2] = uint[2](0u, 0u);
    uint local_35 = 0u;
    uint local_36[2] = uint[2](0u, 0u);
    uint local_37[2] = uint[2](0u, 0u);
    uint local_38 = 0u;
    uint local_39[2] = uint[2](0u, 0u);
    uint local_40[2] = uint[2](0u, 0u);
    uint local_41 = 0u;
    uint local_42[2] = uint[2](0u, 0u);
    uint local_43 = 0u;
    uint local_44[2] = uint[2](0u, 0u);
    uint local_45 = 0u;
    uint local_46[2] = uint[2](0u, 0u);
    uint local_47 = 0u;
    uint local_48[2] = uint[2](0u, 0u);
    uint local_49 = 0u;
    uint local_50[2] = uint[2](0u, 0u);
    uint local_51 = 0u;
    uint local_52 = 0u;
    uint local_53[2] = uint[2](0u, 0u);
    uint local_54[2] = uint[2](0u, 0u);
    uint local_55 = 0u;
    uint local_56[2] = uint[2](0u, 0u);
    uint local_57 = 0u;
    uint local_58[2] = uint[2](0u, 0u);
    uint local_59[2] = uint[2](0u, 0u);
    uint local_60 = 0u;
    uint local_61[2] = uint[2](0u, 0u);
    uint local_62 = 0u;
    uint row[2] = uint[2](0u, 0u);
    uint cursor = 0u;
    uint local_63[2] = uint[2](0u, 0u);
    uint local_64[2] = uint[2](0u, 0u);
    uint local_65 = 0u;
    uint local_66[2] = uint[2](0u, 0u);
    uint local_67 = 0u;
    uint local_68[2] = uint[2](0u, 0u);
    uint local_69 = 0u;
    uint readonly_[2] = uint[2](0u, 0u);
    uint local_70[2] = uint[2](0u, 0u);
    uint local_71[2] = uint[2](0u, 0u);
    uint local_72 = 0u;
    uint local_73[2] = uint[2](0u, 0u);
    uint local_74[2] = uint[2](0u, 0u);
    uint local_75 = 0u;
    uint local_76[2] = uint[2](0u, 0u);
    uint local_77[2] = uint[2](0u, 0u);
    uint local_78 = 0u;
    uint local_79[2] = uint[2](0u, 0u);
    bool local_80 = false;
    uint local_81[2] = uint[2](0u, 0u);
    uint local_82 = 0u;
    uint local_83[2] = uint[2](0u, 0u);
    uint local_84[2] = uint[2](0u, 0u);
    uint local_85 = 0u;
    uint local_86[2] = uint[2](0u, 0u);
    uint local_87 = 0u;
    uint local_88 = 0u;
    uint value[2] = uint[2](0u, 0u);
    uint local_89[2] = uint[2](0u, 0u);
    uint local_90 = 0u;
    uint local_91[2] = uint[2](0u, 0u);
    int local_92 = 0;
    uint local_93[2] = uint[2](0u, 0u);
    uint local_94 = 0u;
    uint local_95 = 0u;
    uint local_96[2] = uint[2](0u, 0u);
    uint local_97[2] = uint[2](0u, 0u);
    uint local_98[2] = uint[2](0u, 0u);
    uint local_99 = 0u;
    uint local_100 = 0u;
    uint local_101[2] = uint[2](0u, 0u);
    uint local_102[2] = uint[2](0u, 0u);
    uint local_103[2] = uint[2](0u, 0u);
    uint local_104 = 0u;
    uint local_105 = 0u;
    uint local_106[2] = uint[2](0u, 0u);
    uint local_107[2] = uint[2](0u, 0u);
    uint local_108[2] = uint[2](0u, 0u);
    uint local_109 = 0u;
    uint local_110 = 0u;
    uint local_111[2] = uint[2](0u, 0u);
    uint local_112[2] = uint[2](0u, 0u);
    uint local_113[2] = uint[2](0u, 0u);
    uint local_114[2] = uint[2](0u, 0u);
    uint local_115 = 0u;
    uint local_116 = 0u;
    int local_117 = 0;
    uint local_118[2] = uint[2](0u, 0u);
    uint local_119 = 0u;
    uint local_120 = 0u;
    uint local_121[2] = uint[2](0u, 0u);
    uint local_122 = 0u;
    uint local_123 = 0u;
    int local_124 = 0;
    uint local_125[2] = uint[2](0u, 0u);
    uint local_126 = 0u;
    uint local_127 = 0u;
    uint local_128[2] = uint[2](0u, 0u);
    uint local_129[2] = uint[2](0u, 0u);
    uint local_130 = 0u;
    uint local_131 = 0u;
    uint local_132[2] = uint[2](0u, 0u);
    uint local_133 = 0u;
    uint local_134 = 0u;
    int local_135 = 0;
    uint local_136[2] = uint[2](0u, 0u);
    uint local_137 = 0u;
    uint local_138 = 0u;
    uint local_139[2] = uint[2](0u, 0u);
    uint local_140 = 0u;
    uint local_141 = 0u;
    uint local_142[2] = uint[2](0u, 0u);
    uint local_143 = 0u;
    uint local_144 = 0u;
    uint local_145[2] = uint[2](0u, 0u);
    uint local_146 = 0u;
    uint local_147 = 0u;
    int local_148 = 0;
    uint local_149[2] = uint[2](0u, 0u);
    uint local_150 = 0u;
    uint local_151 = 0u;
    uint local_152[2] = uint[2](0u, 0u);
    uint local_153 = 0u;
    uint local_154 = 0u;
    int local_155 = 0;
    uint local_156[2] = uint[2](0u, 0u);
    uint local_157 = 0u;
    uint local_158 = 0u;
    uint local_159[2] = uint[2](0u, 0u);
    uint local_160 = 0u;
    uint local_161 = 0u;
    uint local_162[2] = uint[2](0u, 0u);
    uint local_163 = 0u;
    uint local_164 = 0u;
    uint local_165[2] = uint[2](0u, 0u);
    uint local_166 = 0u;
    uint local_167 = 0u;
    uint local_168[2] = uint[2](0u, 0u);
    uint local_169 = 0u;
    uint local_170 = 0u;
    uint local_171[2] = uint[2](0u, 0u);
    uint local_172 = 0u;
    uint local_173 = 0u;
    uint local_174[2] = uint[2](0u, 0u);
    uint local_175 = 0u;
    uint local_176 = 0u;
    uint local_177[2] = uint[2](0u, 0u);
    uint local_178[2] = uint[2](0u, 0u);
    uint local_179 = 0u;
    uint local_180 = 0u;
    uint local_181[2] = uint[2](0u, 0u);
    uint local_182 = 0u;
    uint local_183 = 0u;
    uint local_184[2] = uint[2](0u, 0u);
    uint local_185 = 0u;
    uint local_186 = 0u;
    int local_187 = 0;
    uint local_188[2] = uint[2](0u, 0u);
    uint local_189 = 0u;
    uint local_190 = 0u;
    uint local_191[2] = uint[2](0u, 0u);
    uint local_192 = 0u;
    uint local_193 = 0u;
    int local_194 = 0;
    uint local_195[2] = uint[2](0u, 0u);
    uint local_196 = 0u;
    uint local_197 = 0u;
    uint local_198[2] = uint[2](0u, 0u);
    uint local_199[2] = uint[2](0u, 0u);
    uint local_200 = 0u;
    uint local_201 = 0u;
    int local_202 = 0;
    uint local_203[2] = uint[2](0u, 0u);
    uint local_204 = 0u;
    uint local_205 = 0u;
    uint local_206[2] = uint[2](0u, 0u);
    uint local_207 = 0u;
    uint local_208 = 0u;
    uint local_209[2] = uint[2](0u, 0u);
    uint local_210[2] = uint[2](0u, 0u);
    uint local_211 = 0u;
    uint local_212 = 0u;
    int local_213 = 0;
    uint local_214[2] = uint[2](0u, 0u);
    uint local_215 = 0u;
    uint local_216 = 0u;
    uint local_217[2] = uint[2](0u, 0u);
    uint local_218 = 0u;
    uint local_219 = 0u;
    int local_220 = 0;
    uint local_221[2] = uint[2](0u, 0u);
    uint local_222 = 0u;
    uint local_223 = 0u;
    uint local_224[2] = uint[2](0u, 0u);
    uint local_225[2] = uint[2](0u, 0u);
    uint local_226[2] = uint[2](0u, 0u);
    uint local_227 = 0u;
    uint local_228 = 0u;
    uint local_229[2] = uint[2](0u, 0u);
    uint local_230[2] = uint[2](0u, 0u);
    uint local_231 = 0u;
    uint local_232 = 0u;
    int local_233 = 0;
    uint local_234[2] = uint[2](0u, 0u);
    uint local_235 = 0u;
    uint local_236 = 0u;
    uint local_237[2] = uint[2](0u, 0u);
    uint local_238 = 0u;
    uint local_239 = 0u;
    int local_240 = 0;
    uint local_241[2] = uint[2](0u, 0u);
    uint local_242 = 0u;
    uint local_243 = 0u;
    input_ = uint[2](0u, 0u);
    input_[0] = 2u;
    input_[1] = 0u;
    output_ = uint[2](0u, 0u);
    output_[0] = 3u;
    output_[1] = 0u;
    uint count_1 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint _e24[2] = input_;
    local = _e24;
    uint _e28[2] = local;
    local_93 = _e28;
    uint _e31 = local_93[1];
    local_93[1] = (_e31 + lane);
    uint _e35 = local_93[0];
    local_94 = uint(_e35);
    uint _e39 = local_93[1];
    local_95 = uint(_e39);
    uint _e42 = local_95;
    int _e46 = _group_0_binding_0_cs[_e42][uint(0)];
    uint seed = uint(_e46);
    uint base = (4u + (lane * 28u));
    a[0] = int(seed);
    a[1] = int((seed + 1u));
    a[2] = int((seed + 2u));
    b[0] = int((seed + 10u));
    b[1] = int((seed + 11u));
    b[2] = int((seed + 12u));
    p = uint[2](0u, 0u);
    p[0] = 4u;
    p[1] = 0u;
    q = uint[2](0u, 0u);
    q[0] = 5u;
    q[1] = 0u;
    local_96 = uint[2](0u, 0u);
    local_96[0] = 1u;
    uint _e92[2] = local_96;
    p = _e92;
    uint _e94[2] = p;
    local_2 = _e94;
    uint _e96[2] = local_2;
    local_97 = _e96;
    uint _e99 = local_97[0];
    local_3 = (_e99 == 1u);
    bool _e103 = local_3;
    uint _e106[2] = output_;
    local_1 = _e106;
    uint _e108[2] = local_1;
    local_98 = _e108;
    uint _e111 = local_98[1];
    local_98[1] = (_e111 + base);
    uint _e115 = local_98[0];
    local_99 = uint(_e115);
    uint _e119 = local_98[1];
    local_100 = uint(_e119);
    uint _e122 = local_100;
    _group_0_binding_1_cs[_e122] = uint(_e103);
    local_101 = uint[2](0u, 0u);
    local_101[0] = 1u;
    uint _e129[2] = local_101;
    p = _e129;
    uint _e130[2] = p;
    local_6 = _e130;
    uint _e132[2] = local_6;
    local_102 = _e132;
    uint _e135 = local_102[0];
    local_7 = (_e135 == 1u);
    bool _e139 = local_7;
    uint _e141[2] = output_;
    local_4 = _e141;
    local_5 = uint((base + 1u));
    uint _e147[2] = local_4;
    local_103 = _e147;
    uint _e149 = local_5;
    uint _e151 = local_103[1];
    local_103[1] = (_e151 + _e149);
    uint _e155 = local_103[0];
    local_104 = uint(_e155);
    uint _e159 = local_103[1];
    local_105 = uint(_e159);
    uint _e162 = local_105;
    _group_0_binding_1_cs[_e162] = uint(_e139);
    local_106 = uint[2](0u, 0u);
    local_106[0] = 1u;
    uint _e168[2] = local_106;
    p = _e168;
    uint _e169[2] = p;
    local_10 = _e169;
    uint _e171[2] = local_10;
    local_107 = _e171;
    uint _e174 = local_107[0];
    local_11 = (_e174 == 1u);
    bool _e178 = local_11;
    uint _e180[2] = output_;
    local_8 = _e180;
    local_9 = uint((base + 2u));
    uint _e186[2] = local_8;
    local_108 = _e186;
    uint _e188 = local_9;
    uint _e190 = local_108[1];
    local_108[1] = (_e190 + _e188);
    uint _e194 = local_108[0];
    local_109 = uint(_e194);
    uint _e198 = local_108[1];
    local_110 = uint(_e198);
    uint _e201 = local_110;
    _group_0_binding_1_cs[_e201] = uint(_e178);
    local_111 = uint[2](0u, 0u);
    local_111[0] = 4u;
    local_111[1] = 0u;
    uint _e209[2] = local_111;
    p = _e209;
    saved = uint[2](0u, 0u);
    saved[0] = 1u;
    uint _e214[2] = p;
    local_12 = _e214;
    uint _e216[2] = local_12;
    local_112 = _e216;
    uint _e218[2] = local_112;
    saved = _e218;
    local_113 = uint[2](0u, 0u);
    local_113[0] = 5u;
    local_113[1] = 0u;
    uint _e226[2] = local_113;
    p = _e226;
    uint _e227[2] = saved;
    local_15 = _e227;
    local_16 = uint(1);
    uint _e232[2] = local_15;
    local_114 = _e232;
    uint _e234 = local_16;
    uint _e236 = local_114[1];
    local_114[1] = (_e236 + _e234);
    uint _e240 = local_114[0];
    local_115 = uint(_e240);
    uint _e244 = local_114[1];
    local_116 = uint(_e244);
    local_117 = 0;
    uint _e249 = local_115;
    switch(_e249) {
        case 5u: {
            uint _e250 = local_116;
            int _e252 = b[_e250];
            local_117 = _e252;
            break;
        }
        case 4u: {
            uint _e253 = local_116;
            int _e255 = a[_e253];
            local_117 = _e255;
            break;
        }
        default: {
            break;
        }
    }
    int _e256 = local_117;
    uint _e258[2] = output_;
    local_13 = _e258;
    local_14 = uint((base + 3u));
    uint _e264[2] = local_13;
    local_118 = _e264;
    uint _e266 = local_14;
    uint _e268 = local_118[1];
    local_118[1] = (_e268 + _e266);
    uint _e272 = local_118[0];
    local_119 = uint(_e272);
    uint _e276 = local_118[1];
    local_120 = uint(_e276);
    uint _e279 = local_120;
    _group_0_binding_1_cs[_e279] = uint(_e256);
    uint _e281[2] = p;
    local_19 = _e281;
    local_20 = uint(1);
    uint _e286[2] = local_19;
    local_121 = _e286;
    uint _e288 = local_20;
    uint _e290 = local_121[1];
    local_121[1] = (_e290 + _e288);
    uint _e294 = local_121[0];
    local_122 = uint(_e294);
    uint _e298 = local_121[1];
    local_123 = uint(_e298);
    local_124 = 0;
    uint _e303 = local_122;
    switch(_e303) {
        case 5u: {
            uint _e304 = local_123;
            int _e306 = b[_e304];
            local_124 = _e306;
            break;
        }
        case 4u: {
            uint _e307 = local_123;
            int _e309 = a[_e307];
            local_124 = _e309;
            break;
        }
        default: {
            break;
        }
    }
    int _e310 = local_124;
    uint _e312[2] = output_;
    local_17 = _e312;
    local_18 = uint((base + 4u));
    uint _e318[2] = local_17;
    local_125 = _e318;
    uint _e320 = local_18;
    uint _e322 = local_125[1];
    local_125[1] = (_e322 + _e320);
    uint _e326 = local_125[0];
    local_126 = uint(_e326);
    uint _e330 = local_125[1];
    local_127 = uint(_e330);
    uint _e333 = local_127;
    _group_0_binding_1_cs[_e333] = uint(_e310);
    order = 0u;
    uint _e337 = order;
    order = ((_e337 * 10u) + 2u);
    local_21 = uint(1);
    uint _e345 = order;
    order = ((_e345 * 10u) + 1u);
    local_128 = uint[2](0u, 0u);
    local_128[0] = 4u;
    local_128[1] = 0u;
    uint _e356 = local_21;
    uint _e358 = local_128[1];
    local_128[1] = (_e358 + _e356);
    uint _e361[2] = local_128;
    p = _e361;
    uint _e362 = order;
    uint _e363[2] = output_;
    local_22 = _e363;
    local_23 = uint((base + 5u));
    uint _e369[2] = local_22;
    local_129 = _e369;
    uint _e371 = local_23;
    uint _e373 = local_129[1];
    local_129[1] = (_e373 + _e371);
    uint _e377 = local_129[0];
    local_130 = uint(_e377);
    uint _e381 = local_129[1];
    local_131 = uint(_e381);
    uint _e384 = local_131;
    _group_0_binding_1_cs[_e384] = _e362;
    uint _e386[2] = p;
    local_26 = _e386;
    uint _e388[2] = local_26;
    local_132 = _e388;
    uint _e391 = local_132[0];
    local_133 = uint(_e391);
    uint _e395 = local_132[1];
    local_134 = uint(_e395);
    local_135 = 0;
    uint _e400 = local_133;
    switch(_e400) {
        case 5u: {
            uint _e401 = local_134;
            int _e403 = b[_e401];
            local_135 = _e403;
            break;
        }
        case 4u: {
            uint _e404 = local_134;
            int _e406 = a[_e404];
            local_135 = _e406;
            break;
        }
        default: {
            break;
        }
    }
    int _e407 = local_135;
    uint _e409[2] = output_;
    local_24 = _e409;
    local_25 = uint((base + 6u));
    uint _e415[2] = local_24;
    local_136 = _e415;
    uint _e417 = local_25;
    uint _e419 = local_136[1];
    local_136[1] = (_e419 + _e417);
    uint _e423 = local_136[0];
    local_137 = uint(_e423);
    uint _e427 = local_136[1];
    local_138 = uint(_e427);
    uint _e430 = local_138;
    _group_0_binding_1_cs[_e430] = uint(_e407);
    bool flag = ((lane & 1u) != 0u);
    local_29 = uint(2);
    if (flag) {
        local_28 = 5u;
        local_27 = 1u;
    } else {
        local_28 = 7u;
        local_27 = 0u;
    }
    uint _e448 = local_28;
    switch(_e448) {
        case 5u: {
            local_87 = 6u;
            break;
        }
        default: {
            local_87 = 19u;
            break;
        }
    }
    local_139 = uint[2](0u, 0u);
    local_139[0] = 4u;
    local_139[1] = 0u;
    uint _e459 = local_29;
    uint _e461 = local_139[1];
    local_139[1] = (_e461 + _e459);
    uint _e465 = local_87;
    switch(_e465) {
        case 6u: {
            local_140 = 6u;
            break;
        }
        default: {
            local_140 = 22u;
            break;
        }
    }
    uint _e471 = local_140;
    switch(_e471) {
        case 6u: {
            uint _e472[2] = local_139;
            p = _e472;
            break;
        }
        default: {
            uint _e473[2] = local_139;
            q = _e473;
            break;
        }
    }
    if (flag) {
        local_31 = 5u;
        local_30 = 1u;
    } else {
        local_31 = 7u;
        local_30 = 0u;
    }
    uint _e484 = local_31;
    switch(_e484) {
        case 5u: {
            local_88 = 6u;
            break;
        }
        default: {
            local_88 = 19u;
            break;
        }
    }
    uint _e490 = local_88;
    switch(_e490) {
        case 6u: {
            local_141 = 6u;
            break;
        }
        default: {
            local_141 = 22u;
            break;
        }
    }
    uint _e496 = local_141;
    switch(_e496) {
        case 6u: {
            uint _e497[2] = p;
            local_32 = _e497;
            break;
        }
        default: {
            uint _e500[2] = q;
            local_32 = _e500;
            break;
        }
    }
    uint _e503[2] = local_32;
    chosen = _e503;
    int _e507 = int((70u + lane));
    uint _e509[2] = chosen;
    local_33 = _e509;
    uint _e511[2] = local_33;
    local_142 = _e511;
    uint _e514 = local_142[0];
    local_143 = uint(_e514);
    uint _e518 = local_142[1];
    local_144 = uint(_e518);
    uint _e521 = local_143;
    switch(_e521) {
        case 5u: {
            uint _e522 = local_144;
            b[_e522] = _e507;
            break;
        }
        case 4u: {
            uint _e524 = local_144;
            a[_e524] = _e507;
            break;
        }
        default: {
            break;
        }
    }
    uint _e526[2] = p;
    local_36 = _e526;
    uint _e528[2] = local_36;
    local_145 = _e528;
    uint _e531 = local_145[0];
    local_146 = uint(_e531);
    uint _e535 = local_145[1];
    local_147 = uint(_e535);
    local_148 = 0;
    uint _e540 = local_146;
    switch(_e540) {
        case 5u: {
            uint _e541 = local_147;
            int _e543 = b[_e541];
            local_148 = _e543;
            break;
        }
        case 4u: {
            uint _e544 = local_147;
            int _e546 = a[_e544];
            local_148 = _e546;
            break;
        }
        default: {
            break;
        }
    }
    int _e547 = local_148;
    uint _e549[2] = output_;
    local_34 = _e549;
    local_35 = uint((base + 7u));
    uint _e555[2] = local_34;
    local_149 = _e555;
    uint _e557 = local_35;
    uint _e559 = local_149[1];
    local_149[1] = (_e559 + _e557);
    uint _e563 = local_149[0];
    local_150 = uint(_e563);
    uint _e567 = local_149[1];
    local_151 = uint(_e567);
    uint _e570 = local_151;
    _group_0_binding_1_cs[_e570] = uint(_e547);
    uint _e573[2] = q;
    local_39 = _e573;
    uint _e575[2] = local_39;
    local_152 = _e575;
    uint _e578 = local_152[0];
    local_153 = uint(_e578);
    uint _e582 = local_152[1];
    local_154 = uint(_e582);
    uint _e585 = local_153;
    switch(_e585) {
        case 5u: {
            uint _e586 = local_154;
            int _e588 = b[_e586];
            local_155 = _e588;
            break;
        }
        default: {
            uint _e590 = local_154;
            int _e592 = a[_e590];
            local_155 = _e592;
            break;
        }
    }
    int _e595 = local_155;
    uint _e597[2] = output_;
    local_37 = _e597;
    local_38 = uint((base + 8u));
    uint _e603[2] = local_37;
    local_156 = _e603;
    uint _e605 = local_38;
    uint _e607 = local_156[1];
    local_156[1] = (_e607 + _e605);
    uint _e611 = local_156[0];
    local_157 = uint(_e611);
    uint _e615 = local_156[1];
    local_158 = uint(_e615);
    uint _e618 = local_158;
    _group_0_binding_1_cs[_e618] = uint(_e595);
    int _e622 = a[0];
    uint _e624[2] = output_;
    local_40 = _e624;
    local_41 = uint((base + 9u));
    uint _e630[2] = local_40;
    local_159 = _e630;
    uint _e632 = local_41;
    uint _e634 = local_159[1];
    local_159[1] = (_e634 + _e632);
    uint _e638 = local_159[0];
    local_160 = uint(_e638);
    uint _e642 = local_159[1];
    local_161 = uint(_e642);
    uint _e645 = local_161;
    _group_0_binding_1_cs[_e645] = uint(_e622);
    int _e649 = a[1];
    uint _e651[2] = output_;
    local_42 = _e651;
    local_43 = uint((base + 10u));
    uint _e657[2] = local_42;
    local_162 = _e657;
    uint _e659 = local_43;
    uint _e661 = local_162[1];
    local_162[1] = (_e661 + _e659);
    uint _e665 = local_162[0];
    local_163 = uint(_e665);
    uint _e669 = local_162[1];
    local_164 = uint(_e669);
    uint _e672 = local_164;
    _group_0_binding_1_cs[_e672] = uint(_e649);
    int _e676 = a[2];
    uint _e678[2] = output_;
    local_44 = _e678;
    local_45 = uint((base + 11u));
    uint _e684[2] = local_44;
    local_165 = _e684;
    uint _e686 = local_45;
    uint _e688 = local_165[1];
    local_165[1] = (_e688 + _e686);
    uint _e692 = local_165[0];
    local_166 = uint(_e692);
    uint _e696 = local_165[1];
    local_167 = uint(_e696);
    uint _e699 = local_167;
    _group_0_binding_1_cs[_e699] = uint(_e676);
    int _e703 = b[0];
    uint _e705[2] = output_;
    local_46 = _e705;
    local_47 = uint((base + 12u));
    uint _e711[2] = local_46;
    local_168 = _e711;
    uint _e713 = local_47;
    uint _e715 = local_168[1];
    local_168[1] = (_e715 + _e713);
    uint _e719 = local_168[0];
    local_169 = uint(_e719);
    uint _e723 = local_168[1];
    local_170 = uint(_e723);
    uint _e726 = local_170;
    _group_0_binding_1_cs[_e726] = uint(_e703);
    int _e730 = b[1];
    uint _e732[2] = output_;
    local_48 = _e732;
    local_49 = uint((base + 13u));
    uint _e738[2] = local_48;
    local_171 = _e738;
    uint _e740 = local_49;
    uint _e742 = local_171[1];
    local_171[1] = (_e742 + _e740);
    uint _e746 = local_171[0];
    local_172 = uint(_e746);
    uint _e750 = local_171[1];
    local_173 = uint(_e750);
    uint _e753 = local_173;
    _group_0_binding_1_cs[_e753] = uint(_e730);
    int _e757 = b[2];
    uint _e759[2] = output_;
    local_50 = _e759;
    local_51 = uint((base + 14u));
    uint _e765[2] = local_50;
    local_174 = _e765;
    uint _e767 = local_51;
    uint _e769 = local_174[1];
    local_174[1] = (_e769 + _e767);
    uint _e773 = local_174[0];
    local_175 = uint(_e773);
    uint _e777 = local_174[1];
    local_176 = uint(_e777);
    uint _e780 = local_176;
    _group_0_binding_1_cs[_e780] = uint(_e757);
    int _e784 = int((90u + lane));
    local_52 = uint(1);
    local_177 = uint[2](0u, 0u);
    local_177[0] = 5u;
    local_177[1] = 0u;
    uint _e794 = local_52;
    uint _e796 = local_177[1];
    local_177[1] = (_e796 + _e794);
    uint _e799[2] = local_177;
    p = _e799;
    uint _e800[2] = p;
    local_53 = _e800;
    uint _e802[2] = local_53;
    local_178 = _e802;
    uint _e805 = local_178[0];
    local_179 = uint(_e805);
    uint _e809 = local_178[1];
    local_180 = uint(_e809);
    uint _e812 = local_179;
    switch(_e812) {
        case 5u: {
            uint _e813 = local_180;
            b[_e813] = _e784;
            break;
        }
        case 4u: {
            uint _e815 = local_180;
            a[_e815] = _e784;
            break;
        }
        default: {
            break;
        }
    }
    int _e819 = b[1];
    uint _e821[2] = output_;
    local_54 = _e821;
    local_55 = uint((base + 15u));
    uint _e827[2] = local_54;
    local_181 = _e827;
    uint _e829 = local_55;
    uint _e831 = local_181[1];
    local_181[1] = (_e831 + _e829);
    uint _e835 = local_181[0];
    local_182 = uint(_e835);
    uint _e839 = local_181[1];
    local_183 = uint(_e839);
    uint _e842 = local_183;
    _group_0_binding_1_cs[_e842] = uint(_e819);
    uint _e844[2] = p;
    local_58 = _e844;
    uint _e846[2] = local_58;
    local_184 = _e846;
    uint _e849 = local_184[0];
    local_185 = uint(_e849);
    uint _e853 = local_184[1];
    local_186 = uint(_e853);
    local_187 = 0;
    uint _e858 = local_185;
    switch(_e858) {
        case 5u: {
            uint _e859 = local_186;
            int _e861 = b[_e859];
            local_187 = _e861;
            break;
        }
        case 4u: {
            uint _e862 = local_186;
            int _e864 = a[_e862];
            local_187 = _e864;
            break;
        }
        default: {
            break;
        }
    }
    int _e865 = local_187;
    uint _e867[2] = output_;
    local_56 = _e867;
    local_57 = uint((base + 16u));
    uint _e873[2] = local_56;
    local_188 = _e873;
    uint _e875 = local_57;
    uint _e877 = local_188[1];
    local_188[1] = (_e877 + _e875);
    uint _e881 = local_188[0];
    local_189 = uint(_e881);
    uint _e885 = local_188[1];
    local_190 = uint(_e885);
    uint _e888 = local_190;
    _group_0_binding_1_cs[_e888] = uint(_e865);
    uint _e890[2] = saved;
    local_61 = _e890;
    local_62 = uint(1);
    uint _e895[2] = local_61;
    local_191 = _e895;
    uint _e897 = local_62;
    uint _e899 = local_191[1];
    local_191[1] = (_e899 + _e897);
    uint _e903 = local_191[0];
    local_192 = uint(_e903);
    uint _e907 = local_191[1];
    local_193 = uint(_e907);
    local_194 = 0;
    uint _e912 = local_192;
    switch(_e912) {
        case 5u: {
            uint _e913 = local_193;
            int _e915 = b[_e913];
            local_194 = _e915;
            break;
        }
        case 4u: {
            uint _e916 = local_193;
            int _e918 = a[_e916];
            local_194 = _e918;
            break;
        }
        default: {
            break;
        }
    }
    int _e919 = local_194;
    uint _e921[2] = output_;
    local_59 = _e921;
    local_60 = uint((base + 17u));
    uint _e927[2] = local_59;
    local_195 = _e927;
    uint _e929 = local_60;
    uint _e931 = local_195[1];
    local_195[1] = (_e931 + _e929);
    uint _e935 = local_195[0];
    local_196 = uint(_e935);
    uint _e939 = local_195[1];
    local_197 = uint(_e939);
    uint _e942 = local_197;
    _group_0_binding_1_cs[_e942] = uint(_e919);
    row = uint[2](0u, 0u);
    row[0] = 1u;
    cursor = lane;
    uint _e949[2] = input_;
    local_63 = _e949;
    uint _e951 = cursor;
    cursor = (_e951 + uint(1));
    uint _e955[2] = local_63;
    local_198 = _e955;
    uint _e958 = local_198[1];
    local_198[1] = (_e958 + _e951);
    uint _e961[2] = local_198;
    row = _e961;
    uint _e963[2] = row;
    local_66 = _e963;
    local_67 = uint(0);
    uint _e970[2] = local_66;
    local_199 = _e970;
    uint _e972 = local_67;
    uint _e974 = local_199[1];
    local_199[1] = (_e974 + _e972);
    uint _e978 = local_199[0];
    local_200 = uint(_e978);
    uint _e982 = local_199[1];
    local_201 = uint(_e982);
    local_202 = 0;
    uint _e987 = local_200;
    switch(_e987) {
        case 2u: {
            uint _e988 = local_201;
            int _e991 = _group_0_binding_0_cs[_e988][uint(2)];
            local_202 = _e991;
            break;
        }
        default: {
            break;
        }
    }
    int _e992 = local_202;
    uint _e994[2] = output_;
    local_64 = _e994;
    local_65 = uint((base + 18u));
    uint _e1000[2] = local_64;
    local_203 = _e1000;
    uint _e1002 = local_65;
    uint _e1004 = local_203[1];
    local_203[1] = (_e1004 + _e1002);
    uint _e1008 = local_203[0];
    local_204 = uint(_e1008);
    uint _e1012 = local_203[1];
    local_205 = uint(_e1012);
    uint _e1015 = local_205;
    _group_0_binding_1_cs[_e1015] = uint(_e992);
    uint _e1017 = cursor;
    uint _e1018[2] = output_;
    local_68 = _e1018;
    local_69 = uint((base + 19u));
    uint _e1024[2] = local_68;
    local_206 = _e1024;
    uint _e1026 = local_69;
    uint _e1028 = local_206[1];
    local_206[1] = (_e1028 + _e1026);
    uint _e1032 = local_206[0];
    local_207 = uint(_e1032);
    uint _e1036 = local_206[1];
    local_208 = uint(_e1036);
    uint _e1039 = local_208;
    _group_0_binding_1_cs[_e1039] = _e1017;
    readonly_ = uint[2](0u, 0u);
    readonly_[0] = 1u;
    uint _e1045[2] = saved;
    local_70 = _e1045;
    uint _e1047[2] = local_70;
    local_209 = _e1047;
    uint _e1049[2] = local_209;
    readonly_ = _e1049;
    uint _e1051[2] = readonly_;
    local_73 = _e1051;
    uint _e1053[2] = local_73;
    local_210 = _e1053;
    uint _e1056 = local_210[0];
    local_211 = uint(_e1056);
    uint _e1060 = local_210[1];
    local_212 = uint(_e1060);
    local_213 = 0;
    uint _e1065 = local_211;
    switch(_e1065) {
        case 5u: {
            uint _e1066 = local_212;
            int _e1068 = b[_e1066];
            local_213 = _e1068;
            break;
        }
        case 4u: {
            uint _e1069 = local_212;
            int _e1071 = a[_e1069];
            local_213 = _e1071;
            break;
        }
        default: {
            break;
        }
    }
    int _e1072 = local_213;
    uint _e1074[2] = output_;
    local_71 = _e1074;
    local_72 = uint((base + 20u));
    uint _e1080[2] = local_71;
    local_214 = _e1080;
    uint _e1082 = local_72;
    uint _e1084 = local_214[1];
    local_214[1] = (_e1084 + _e1082);
    uint _e1088 = local_214[0];
    local_215 = uint(_e1088);
    uint _e1092 = local_214[1];
    local_216 = uint(_e1092);
    uint _e1095 = local_216;
    _group_0_binding_1_cs[_e1095] = uint(_e1072);
    uint _e1097[2] = chosen;
    local_76 = _e1097;
    uint _e1099[2] = local_76;
    local_217 = _e1099;
    uint _e1102 = local_217[0];
    local_218 = uint(_e1102);
    uint _e1106 = local_217[1];
    local_219 = uint(_e1106);
    local_220 = 0;
    uint _e1111 = local_218;
    switch(_e1111) {
        case 5u: {
            uint _e1112 = local_219;
            int _e1114 = b[_e1112];
            local_220 = _e1114;
            break;
        }
        case 4u: {
            uint _e1115 = local_219;
            int _e1117 = a[_e1115];
            local_220 = _e1117;
            break;
        }
        default: {
            break;
        }
    }
    int _e1118 = local_220;
    uint _e1120[2] = output_;
    local_74 = _e1120;
    local_75 = uint((base + 21u));
    uint _e1126[2] = local_74;
    local_221 = _e1126;
    uint _e1128 = local_75;
    uint _e1130 = local_221[1];
    local_221[1] = (_e1130 + _e1128);
    uint _e1134 = local_221[0];
    local_222 = uint(_e1134);
    uint _e1138 = local_221[1];
    local_223 = uint(_e1138);
    uint _e1141 = local_223;
    _group_0_binding_1_cs[_e1141] = uint(_e1118);
    local_224 = uint[2](0u, 0u);
    local_224[0] = 1u;
    uint _e1147[2] = local_224;
    p = _e1147;
    uint _e1148[2] = p;
    local_79 = _e1148;
    uint _e1150[2] = local_79;
    local_225 = _e1150;
    uint _e1153 = local_225[0];
    local_80 = (_e1153 == 1u);
    bool _e1157 = local_80;
    uint _e1159[2] = output_;
    local_77 = _e1159;
    local_78 = uint((base + 22u));
    uint _e1165[2] = local_77;
    local_226 = _e1165;
    uint _e1167 = local_78;
    uint _e1169 = local_226[1];
    local_226[1] = (_e1169 + _e1167);
    uint _e1173 = local_226[0];
    local_227 = uint(_e1173);
    uint _e1177 = local_226[1];
    local_228 = uint(_e1177);
    uint _e1180 = local_228;
    _group_0_binding_1_cs[_e1180] = uint(_e1157);
    uint _e1182[2] = saved;
    local_83 = _e1182;
    local_90 = 0u;
    local_92 = 0;
    uint _e1188[2] = local_83;
    value = _e1188;
    uint _e1191[2] = value;
    local_89 = _e1191;
    local_90 = uint(1);
    uint _e1196[2] = local_89;
    local_229 = _e1196;
    uint _e1198 = local_90;
    uint _e1200 = local_229[1];
    local_229[1] = (_e1200 + _e1198);
    uint _e1203[2] = local_229;
    value = _e1203;
    uint _e1204[2] = value;
    local_91 = _e1204;
    uint _e1206[2] = local_91;
    local_230 = _e1206;
    uint _e1209 = local_230[0];
    local_231 = uint(_e1209);
    uint _e1213 = local_230[1];
    local_232 = uint(_e1213);
    local_233 = 0;
    uint _e1218 = local_231;
    switch(_e1218) {
        case 5u: {
            uint _e1219 = local_232;
            int _e1221 = b[_e1219];
            local_233 = _e1221;
            break;
        }
        case 4u: {
            uint _e1222 = local_232;
            int _e1224 = a[_e1222];
            local_233 = _e1224;
            break;
        }
        default: {
            break;
        }
    }
    int _e1225 = local_233;
    local_92 = _e1225;
    int _e1227 = local_92;
    uint _e1229[2] = output_;
    local_81 = _e1229;
    local_82 = uint((base + 23u));
    uint _e1235[2] = local_81;
    local_234 = _e1235;
    uint _e1237 = local_82;
    uint _e1239 = local_234[1];
    local_234[1] = (_e1239 + _e1237);
    uint _e1243 = local_234[0];
    local_235 = uint(_e1243);
    uint _e1247 = local_234[1];
    local_236 = uint(_e1247);
    uint _e1250 = local_236;
    _group_0_binding_1_cs[_e1250] = uint(_e1227);
    uint _e1252[2] = saved;
    local_86 = _e1252;
    uint _e1254[2] = local_86;
    local_237 = _e1254;
    uint _e1257 = local_237[0];
    local_238 = uint(_e1257);
    uint _e1261 = local_237[1];
    local_239 = uint(_e1261);
    local_240 = 0;
    uint _e1266 = local_238;
    switch(_e1266) {
        case 5u: {
            uint _e1267 = local_239;
            int _e1269 = b[_e1267];
            local_240 = _e1269;
            break;
        }
        case 4u: {
            uint _e1270 = local_239;
            int _e1272 = a[_e1270];
            local_240 = _e1272;
            break;
        }
        default: {
            break;
        }
    }
    int _e1273 = local_240;
    uint _e1275[2] = output_;
    local_84 = _e1275;
    local_85 = uint((base + 24u));
    uint _e1281[2] = local_84;
    local_241 = _e1281;
    uint _e1283 = local_85;
    uint _e1285 = local_241[1];
    local_241[1] = (_e1285 + _e1283);
    uint _e1289 = local_241[0];
    local_242 = uint(_e1289);
    uint _e1293 = local_241[1];
    local_243 = uint(_e1293);
    uint _e1296 = local_243;
    _group_0_binding_1_cs[_e1296] = uint(_e1273);
}

