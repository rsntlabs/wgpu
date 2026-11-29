// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

struct type_1 {
    int inner[3];
};
typedef type_1 type_3[1];
typedef uint type_4[1];
struct type_5 {
    uint value;
    char _pad1[12];
};
struct type_8 {
    uint inner[2];
};

struct pointer_braced_assignmentInput {
};
kernel void pointer_braced_assignment(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_3 const& input_1 [[buffer(0)]]
, device type_4& output_1 [[buffer(1)]]
, constant type_5& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_8 input = {};
    type_8 output = {};
    type_8 local = {};
    type_1 a = {};
    type_1 b = {};
    type_8 p = {};
    type_8 q = {};
    type_8 local_1 = {};
    type_8 local_2 = {};
    bool local_3 = {};
    type_8 local_4 = {};
    uint local_5 = {};
    type_8 local_6 = {};
    bool local_7 = {};
    type_8 local_8 = {};
    uint local_9 = {};
    type_8 local_10 = {};
    bool local_11 = {};
    type_8 saved = {};
    type_8 local_12 = {};
    type_8 local_13 = {};
    uint local_14 = {};
    type_8 local_15 = {};
    uint local_16 = {};
    type_8 local_17 = {};
    uint local_18 = {};
    type_8 local_19 = {};
    uint local_20 = {};
    uint order = {};
    uint local_21 = {};
    type_8 local_22 = {};
    uint local_23 = {};
    type_8 local_24 = {};
    uint local_25 = {};
    type_8 local_26 = {};
    uint local_27 = {};
    uint local_28 = {};
    uint local_29 = {};
    uint local_30 = {};
    uint local_31 = {};
    type_8 local_32 = {};
    type_8 chosen = {};
    type_8 local_33 = {};
    type_8 local_34 = {};
    uint local_35 = {};
    type_8 local_36 = {};
    type_8 local_37 = {};
    uint local_38 = {};
    type_8 local_39 = {};
    type_8 local_40 = {};
    uint local_41 = {};
    type_8 local_42 = {};
    uint local_43 = {};
    type_8 local_44 = {};
    uint local_45 = {};
    type_8 local_46 = {};
    uint local_47 = {};
    type_8 local_48 = {};
    uint local_49 = {};
    type_8 local_50 = {};
    uint local_51 = {};
    uint local_52 = {};
    type_8 local_53 = {};
    type_8 local_54 = {};
    uint local_55 = {};
    type_8 local_56 = {};
    uint local_57 = {};
    type_8 local_58 = {};
    type_8 local_59 = {};
    uint local_60 = {};
    type_8 local_61 = {};
    uint local_62 = {};
    type_8 row = {};
    uint cursor = {};
    type_8 local_63 = {};
    type_8 local_64 = {};
    uint local_65 = {};
    type_8 local_66 = {};
    uint local_67 = {};
    type_8 local_68 = {};
    uint local_69 = {};
    type_8 readonly = {};
    type_8 local_70 = {};
    type_8 local_71 = {};
    uint local_72 = {};
    type_8 local_73 = {};
    type_8 local_74 = {};
    uint local_75 = {};
    type_8 local_76 = {};
    type_8 local_77 = {};
    uint local_78 = {};
    type_8 local_79 = {};
    bool local_80 = {};
    type_8 local_81 = {};
    uint local_82 = {};
    type_8 local_83 = {};
    type_8 local_84 = {};
    uint local_85 = {};
    type_8 local_86 = {};
    uint local_87 = {};
    uint local_88 = {};
    type_8 value = {};
    type_8 local_89 = {};
    uint local_90 = {};
    type_8 local_91 = {};
    int local_92 = {};
    type_8 local_93 = {};
    uint local_94 = {};
    uint local_95 = {};
    type_8 local_96 = {};
    type_8 local_97 = {};
    type_8 local_98 = {};
    uint local_99 = {};
    uint local_100 = {};
    type_8 local_101 = {};
    type_8 local_102 = {};
    type_8 local_103 = {};
    uint local_104 = {};
    uint local_105 = {};
    type_8 local_106 = {};
    type_8 local_107 = {};
    type_8 local_108 = {};
    uint local_109 = {};
    uint local_110 = {};
    type_8 local_111 = {};
    type_8 local_112 = {};
    type_8 local_113 = {};
    type_8 local_114 = {};
    uint local_115 = {};
    uint local_116 = {};
    int local_117 = {};
    type_8 local_118 = {};
    uint local_119 = {};
    uint local_120 = {};
    type_8 local_121 = {};
    uint local_122 = {};
    uint local_123 = {};
    int local_124 = {};
    type_8 local_125 = {};
    uint local_126 = {};
    uint local_127 = {};
    type_8 local_128 = {};
    type_8 local_129 = {};
    uint local_130 = {};
    uint local_131 = {};
    type_8 local_132 = {};
    uint local_133 = {};
    uint local_134 = {};
    int local_135 = {};
    type_8 local_136 = {};
    uint local_137 = {};
    uint local_138 = {};
    type_8 local_139 = {};
    uint local_140 = {};
    uint local_141 = {};
    type_8 local_142 = {};
    uint local_143 = {};
    uint local_144 = {};
    type_8 local_145 = {};
    uint local_146 = {};
    uint local_147 = {};
    int local_148 = {};
    type_8 local_149 = {};
    uint local_150 = {};
    uint local_151 = {};
    type_8 local_152 = {};
    uint local_153 = {};
    uint local_154 = {};
    int local_155 = {};
    type_8 local_156 = {};
    uint local_157 = {};
    uint local_158 = {};
    type_8 local_159 = {};
    uint local_160 = {};
    uint local_161 = {};
    type_8 local_162 = {};
    uint local_163 = {};
    uint local_164 = {};
    type_8 local_165 = {};
    uint local_166 = {};
    uint local_167 = {};
    type_8 local_168 = {};
    uint local_169 = {};
    uint local_170 = {};
    type_8 local_171 = {};
    uint local_172 = {};
    uint local_173 = {};
    type_8 local_174 = {};
    uint local_175 = {};
    uint local_176 = {};
    type_8 local_177 = {};
    type_8 local_178 = {};
    uint local_179 = {};
    uint local_180 = {};
    type_8 local_181 = {};
    uint local_182 = {};
    uint local_183 = {};
    type_8 local_184 = {};
    uint local_185 = {};
    uint local_186 = {};
    int local_187 = {};
    type_8 local_188 = {};
    uint local_189 = {};
    uint local_190 = {};
    type_8 local_191 = {};
    uint local_192 = {};
    uint local_193 = {};
    int local_194 = {};
    type_8 local_195 = {};
    uint local_196 = {};
    uint local_197 = {};
    type_8 local_198 = {};
    type_8 local_199 = {};
    uint local_200 = {};
    uint local_201 = {};
    int local_202 = {};
    type_8 local_203 = {};
    uint local_204 = {};
    uint local_205 = {};
    type_8 local_206 = {};
    uint local_207 = {};
    uint local_208 = {};
    type_8 local_209 = {};
    type_8 local_210 = {};
    uint local_211 = {};
    uint local_212 = {};
    int local_213 = {};
    type_8 local_214 = {};
    uint local_215 = {};
    uint local_216 = {};
    type_8 local_217 = {};
    uint local_218 = {};
    uint local_219 = {};
    int local_220 = {};
    type_8 local_221 = {};
    uint local_222 = {};
    uint local_223 = {};
    type_8 local_224 = {};
    type_8 local_225 = {};
    type_8 local_226 = {};
    uint local_227 = {};
    uint local_228 = {};
    type_8 local_229 = {};
    type_8 local_230 = {};
    uint local_231 = {};
    uint local_232 = {};
    int local_233 = {};
    type_8 local_234 = {};
    uint local_235 = {};
    uint local_236 = {};
    type_8 local_237 = {};
    uint local_238 = {};
    uint local_239 = {};
    int local_240 = {};
    type_8 local_241 = {};
    uint local_242 = {};
    uint local_243 = {};
    input = type_8 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    output = type_8 {};
    output.inner[0] = 3u;
    output.inner[1] = 0u;
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    type_8 _e24 = input;
    local = _e24;
    type_8 _e28 = local;
    local_93 = _e28;
    uint _e31 = local_93.inner[1];
    local_93.inner[1] = _e31 + lane;
    uint _e35 = local_93.inner[0];
    local_94 = static_cast<uint>(_e35);
    uint _e39 = local_93.inner[1];
    local_95 = static_cast<uint>(_e39);
    uint _e42 = local_95;
    int _e46 = input_1[_e42].inner[static_cast<uint>(0)];
    uint seed = static_cast<uint>(_e46);
    uint base = 4u + (lane * 28u);
    a.inner[0] = static_cast<int>(seed);
    a.inner[1] = static_cast<int>(seed + 1u);
    a.inner[2] = static_cast<int>(seed + 2u);
    b.inner[0] = static_cast<int>(seed + 10u);
    b.inner[1] = static_cast<int>(seed + 11u);
    b.inner[2] = static_cast<int>(seed + 12u);
    p = type_8 {};
    p.inner[0] = 4u;
    p.inner[1] = 0u;
    q = type_8 {};
    q.inner[0] = 5u;
    q.inner[1] = 0u;
    local_96 = type_8 {};
    local_96.inner[0] = 1u;
    type_8 _e92 = local_96;
    p = _e92;
    type_8 _e94 = p;
    local_2 = _e94;
    type_8 _e96 = local_2;
    local_97 = _e96;
    uint _e99 = local_97.inner[0];
    local_3 = _e99 == 1u;
    bool _e103 = local_3;
    type_8 _e106 = output;
    local_1 = _e106;
    type_8 _e108 = local_1;
    local_98 = _e108;
    uint _e111 = local_98.inner[1];
    local_98.inner[1] = _e111 + base;
    uint _e115 = local_98.inner[0];
    local_99 = static_cast<uint>(_e115);
    uint _e119 = local_98.inner[1];
    local_100 = static_cast<uint>(_e119);
    uint _e122 = local_100;
    output_1[_e122] = static_cast<uint>(_e103);
    local_101 = type_8 {};
    local_101.inner[0] = 1u;
    type_8 _e129 = local_101;
    p = _e129;
    type_8 _e130 = p;
    local_6 = _e130;
    type_8 _e132 = local_6;
    local_102 = _e132;
    uint _e135 = local_102.inner[0];
    local_7 = _e135 == 1u;
    bool _e139 = local_7;
    type_8 _e141 = output;
    local_4 = _e141;
    local_5 = static_cast<uint>(base + 1u);
    type_8 _e147 = local_4;
    local_103 = _e147;
    uint _e149 = local_5;
    uint _e151 = local_103.inner[1];
    local_103.inner[1] = _e151 + _e149;
    uint _e155 = local_103.inner[0];
    local_104 = static_cast<uint>(_e155);
    uint _e159 = local_103.inner[1];
    local_105 = static_cast<uint>(_e159);
    uint _e162 = local_105;
    output_1[_e162] = static_cast<uint>(_e139);
    local_106 = type_8 {};
    local_106.inner[0] = 1u;
    type_8 _e168 = local_106;
    p = _e168;
    type_8 _e169 = p;
    local_10 = _e169;
    type_8 _e171 = local_10;
    local_107 = _e171;
    uint _e174 = local_107.inner[0];
    local_11 = _e174 == 1u;
    bool _e178 = local_11;
    type_8 _e180 = output;
    local_8 = _e180;
    local_9 = static_cast<uint>(base + 2u);
    type_8 _e186 = local_8;
    local_108 = _e186;
    uint _e188 = local_9;
    uint _e190 = local_108.inner[1];
    local_108.inner[1] = _e190 + _e188;
    uint _e194 = local_108.inner[0];
    local_109 = static_cast<uint>(_e194);
    uint _e198 = local_108.inner[1];
    local_110 = static_cast<uint>(_e198);
    uint _e201 = local_110;
    output_1[_e201] = static_cast<uint>(_e178);
    local_111 = type_8 {};
    local_111.inner[0] = 4u;
    local_111.inner[1] = 0u;
    type_8 _e209 = local_111;
    p = _e209;
    saved = type_8 {};
    saved.inner[0] = 1u;
    type_8 _e214 = p;
    local_12 = _e214;
    type_8 _e216 = local_12;
    local_112 = _e216;
    type_8 _e218 = local_112;
    saved = _e218;
    local_113 = type_8 {};
    local_113.inner[0] = 5u;
    local_113.inner[1] = 0u;
    type_8 _e226 = local_113;
    p = _e226;
    type_8 _e227 = saved;
    local_15 = _e227;
    local_16 = static_cast<uint>(1);
    type_8 _e232 = local_15;
    local_114 = _e232;
    uint _e234 = local_16;
    uint _e236 = local_114.inner[1];
    local_114.inner[1] = _e236 + _e234;
    uint _e240 = local_114.inner[0];
    local_115 = static_cast<uint>(_e240);
    uint _e244 = local_114.inner[1];
    local_116 = static_cast<uint>(_e244);
    local_117 = int {};
    uint _e249 = local_115;
    switch(_e249) {
        case 5u: {
            uint _e250 = local_116;
            int _e252 = b.inner[_e250];
            local_117 = _e252;
            break;
        }
        case 4u: {
            uint _e253 = local_116;
            int _e255 = a.inner[_e253];
            local_117 = _e255;
            break;
        }
        default: {
            break;
        }
    }
    int _e256 = local_117;
    type_8 _e258 = output;
    local_13 = _e258;
    local_14 = static_cast<uint>(base + 3u);
    type_8 _e264 = local_13;
    local_118 = _e264;
    uint _e266 = local_14;
    uint _e268 = local_118.inner[1];
    local_118.inner[1] = _e268 + _e266;
    uint _e272 = local_118.inner[0];
    local_119 = static_cast<uint>(_e272);
    uint _e276 = local_118.inner[1];
    local_120 = static_cast<uint>(_e276);
    uint _e279 = local_120;
    output_1[_e279] = static_cast<uint>(_e256);
    type_8 _e281 = p;
    local_19 = _e281;
    local_20 = static_cast<uint>(1);
    type_8 _e286 = local_19;
    local_121 = _e286;
    uint _e288 = local_20;
    uint _e290 = local_121.inner[1];
    local_121.inner[1] = _e290 + _e288;
    uint _e294 = local_121.inner[0];
    local_122 = static_cast<uint>(_e294);
    uint _e298 = local_121.inner[1];
    local_123 = static_cast<uint>(_e298);
    local_124 = int {};
    uint _e303 = local_122;
    switch(_e303) {
        case 5u: {
            uint _e304 = local_123;
            int _e306 = b.inner[_e304];
            local_124 = _e306;
            break;
        }
        case 4u: {
            uint _e307 = local_123;
            int _e309 = a.inner[_e307];
            local_124 = _e309;
            break;
        }
        default: {
            break;
        }
    }
    int _e310 = local_124;
    type_8 _e312 = output;
    local_17 = _e312;
    local_18 = static_cast<uint>(base + 4u);
    type_8 _e318 = local_17;
    local_125 = _e318;
    uint _e320 = local_18;
    uint _e322 = local_125.inner[1];
    local_125.inner[1] = _e322 + _e320;
    uint _e326 = local_125.inner[0];
    local_126 = static_cast<uint>(_e326);
    uint _e330 = local_125.inner[1];
    local_127 = static_cast<uint>(_e330);
    uint _e333 = local_127;
    output_1[_e333] = static_cast<uint>(_e310);
    order = 0u;
    uint _e337 = order;
    order = (_e337 * 10u) + 2u;
    local_21 = static_cast<uint>(1);
    uint _e345 = order;
    order = (_e345 * 10u) + 1u;
    local_128 = type_8 {};
    local_128.inner[0] = 4u;
    local_128.inner[1] = 0u;
    uint _e356 = local_21;
    uint _e358 = local_128.inner[1];
    local_128.inner[1] = _e358 + _e356;
    type_8 _e361 = local_128;
    p = _e361;
    uint _e362 = order;
    type_8 _e363 = output;
    local_22 = _e363;
    local_23 = static_cast<uint>(base + 5u);
    type_8 _e369 = local_22;
    local_129 = _e369;
    uint _e371 = local_23;
    uint _e373 = local_129.inner[1];
    local_129.inner[1] = _e373 + _e371;
    uint _e377 = local_129.inner[0];
    local_130 = static_cast<uint>(_e377);
    uint _e381 = local_129.inner[1];
    local_131 = static_cast<uint>(_e381);
    uint _e384 = local_131;
    output_1[_e384] = _e362;
    type_8 _e386 = p;
    local_26 = _e386;
    type_8 _e388 = local_26;
    local_132 = _e388;
    uint _e391 = local_132.inner[0];
    local_133 = static_cast<uint>(_e391);
    uint _e395 = local_132.inner[1];
    local_134 = static_cast<uint>(_e395);
    local_135 = int {};
    uint _e400 = local_133;
    switch(_e400) {
        case 5u: {
            uint _e401 = local_134;
            int _e403 = b.inner[_e401];
            local_135 = _e403;
            break;
        }
        case 4u: {
            uint _e404 = local_134;
            int _e406 = a.inner[_e404];
            local_135 = _e406;
            break;
        }
        default: {
            break;
        }
    }
    int _e407 = local_135;
    type_8 _e409 = output;
    local_24 = _e409;
    local_25 = static_cast<uint>(base + 6u);
    type_8 _e415 = local_24;
    local_136 = _e415;
    uint _e417 = local_25;
    uint _e419 = local_136.inner[1];
    local_136.inner[1] = _e419 + _e417;
    uint _e423 = local_136.inner[0];
    local_137 = static_cast<uint>(_e423);
    uint _e427 = local_136.inner[1];
    local_138 = static_cast<uint>(_e427);
    uint _e430 = local_138;
    output_1[_e430] = static_cast<uint>(_e407);
    bool flag = (lane & 1u) != 0u;
    local_29 = static_cast<uint>(2);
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
    local_139 = type_8 {};
    local_139.inner[0] = 4u;
    local_139.inner[1] = 0u;
    uint _e459 = local_29;
    uint _e461 = local_139.inner[1];
    local_139.inner[1] = _e461 + _e459;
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
            type_8 _e472 = local_139;
            p = _e472;
            break;
        }
        default: {
            type_8 _e473 = local_139;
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
            type_8 _e497 = p;
            local_32 = _e497;
            break;
        }
        default: {
            type_8 _e500 = q;
            local_32 = _e500;
            break;
        }
    }
    type_8 _e503 = local_32;
    chosen = _e503;
    int _e507 = static_cast<int>(70u + lane);
    type_8 _e509 = chosen;
    local_33 = _e509;
    type_8 _e511 = local_33;
    local_142 = _e511;
    uint _e514 = local_142.inner[0];
    local_143 = static_cast<uint>(_e514);
    uint _e518 = local_142.inner[1];
    local_144 = static_cast<uint>(_e518);
    uint _e521 = local_143;
    switch(_e521) {
        case 5u: {
            uint _e522 = local_144;
            b.inner[_e522] = _e507;
            break;
        }
        case 4u: {
            uint _e524 = local_144;
            a.inner[_e524] = _e507;
            break;
        }
        default: {
            break;
        }
    }
    type_8 _e526 = p;
    local_36 = _e526;
    type_8 _e528 = local_36;
    local_145 = _e528;
    uint _e531 = local_145.inner[0];
    local_146 = static_cast<uint>(_e531);
    uint _e535 = local_145.inner[1];
    local_147 = static_cast<uint>(_e535);
    local_148 = int {};
    uint _e540 = local_146;
    switch(_e540) {
        case 5u: {
            uint _e541 = local_147;
            int _e543 = b.inner[_e541];
            local_148 = _e543;
            break;
        }
        case 4u: {
            uint _e544 = local_147;
            int _e546 = a.inner[_e544];
            local_148 = _e546;
            break;
        }
        default: {
            break;
        }
    }
    int _e547 = local_148;
    type_8 _e549 = output;
    local_34 = _e549;
    local_35 = static_cast<uint>(base + 7u);
    type_8 _e555 = local_34;
    local_149 = _e555;
    uint _e557 = local_35;
    uint _e559 = local_149.inner[1];
    local_149.inner[1] = _e559 + _e557;
    uint _e563 = local_149.inner[0];
    local_150 = static_cast<uint>(_e563);
    uint _e567 = local_149.inner[1];
    local_151 = static_cast<uint>(_e567);
    uint _e570 = local_151;
    output_1[_e570] = static_cast<uint>(_e547);
    type_8 _e573 = q;
    local_39 = _e573;
    type_8 _e575 = local_39;
    local_152 = _e575;
    uint _e578 = local_152.inner[0];
    local_153 = static_cast<uint>(_e578);
    uint _e582 = local_152.inner[1];
    local_154 = static_cast<uint>(_e582);
    uint _e585 = local_153;
    switch(_e585) {
        case 5u: {
            uint _e586 = local_154;
            int _e588 = b.inner[_e586];
            local_155 = _e588;
            break;
        }
        default: {
            uint _e590 = local_154;
            int _e592 = a.inner[_e590];
            local_155 = _e592;
            break;
        }
    }
    int _e595 = local_155;
    type_8 _e597 = output;
    local_37 = _e597;
    local_38 = static_cast<uint>(base + 8u);
    type_8 _e603 = local_37;
    local_156 = _e603;
    uint _e605 = local_38;
    uint _e607 = local_156.inner[1];
    local_156.inner[1] = _e607 + _e605;
    uint _e611 = local_156.inner[0];
    local_157 = static_cast<uint>(_e611);
    uint _e615 = local_156.inner[1];
    local_158 = static_cast<uint>(_e615);
    uint _e618 = local_158;
    output_1[_e618] = static_cast<uint>(_e595);
    int _e622 = a.inner[0];
    type_8 _e624 = output;
    local_40 = _e624;
    local_41 = static_cast<uint>(base + 9u);
    type_8 _e630 = local_40;
    local_159 = _e630;
    uint _e632 = local_41;
    uint _e634 = local_159.inner[1];
    local_159.inner[1] = _e634 + _e632;
    uint _e638 = local_159.inner[0];
    local_160 = static_cast<uint>(_e638);
    uint _e642 = local_159.inner[1];
    local_161 = static_cast<uint>(_e642);
    uint _e645 = local_161;
    output_1[_e645] = static_cast<uint>(_e622);
    int _e649 = a.inner[1];
    type_8 _e651 = output;
    local_42 = _e651;
    local_43 = static_cast<uint>(base + 10u);
    type_8 _e657 = local_42;
    local_162 = _e657;
    uint _e659 = local_43;
    uint _e661 = local_162.inner[1];
    local_162.inner[1] = _e661 + _e659;
    uint _e665 = local_162.inner[0];
    local_163 = static_cast<uint>(_e665);
    uint _e669 = local_162.inner[1];
    local_164 = static_cast<uint>(_e669);
    uint _e672 = local_164;
    output_1[_e672] = static_cast<uint>(_e649);
    int _e676 = a.inner[2];
    type_8 _e678 = output;
    local_44 = _e678;
    local_45 = static_cast<uint>(base + 11u);
    type_8 _e684 = local_44;
    local_165 = _e684;
    uint _e686 = local_45;
    uint _e688 = local_165.inner[1];
    local_165.inner[1] = _e688 + _e686;
    uint _e692 = local_165.inner[0];
    local_166 = static_cast<uint>(_e692);
    uint _e696 = local_165.inner[1];
    local_167 = static_cast<uint>(_e696);
    uint _e699 = local_167;
    output_1[_e699] = static_cast<uint>(_e676);
    int _e703 = b.inner[0];
    type_8 _e705 = output;
    local_46 = _e705;
    local_47 = static_cast<uint>(base + 12u);
    type_8 _e711 = local_46;
    local_168 = _e711;
    uint _e713 = local_47;
    uint _e715 = local_168.inner[1];
    local_168.inner[1] = _e715 + _e713;
    uint _e719 = local_168.inner[0];
    local_169 = static_cast<uint>(_e719);
    uint _e723 = local_168.inner[1];
    local_170 = static_cast<uint>(_e723);
    uint _e726 = local_170;
    output_1[_e726] = static_cast<uint>(_e703);
    int _e730 = b.inner[1];
    type_8 _e732 = output;
    local_48 = _e732;
    local_49 = static_cast<uint>(base + 13u);
    type_8 _e738 = local_48;
    local_171 = _e738;
    uint _e740 = local_49;
    uint _e742 = local_171.inner[1];
    local_171.inner[1] = _e742 + _e740;
    uint _e746 = local_171.inner[0];
    local_172 = static_cast<uint>(_e746);
    uint _e750 = local_171.inner[1];
    local_173 = static_cast<uint>(_e750);
    uint _e753 = local_173;
    output_1[_e753] = static_cast<uint>(_e730);
    int _e757 = b.inner[2];
    type_8 _e759 = output;
    local_50 = _e759;
    local_51 = static_cast<uint>(base + 14u);
    type_8 _e765 = local_50;
    local_174 = _e765;
    uint _e767 = local_51;
    uint _e769 = local_174.inner[1];
    local_174.inner[1] = _e769 + _e767;
    uint _e773 = local_174.inner[0];
    local_175 = static_cast<uint>(_e773);
    uint _e777 = local_174.inner[1];
    local_176 = static_cast<uint>(_e777);
    uint _e780 = local_176;
    output_1[_e780] = static_cast<uint>(_e757);
    int _e784 = static_cast<int>(90u + lane);
    local_52 = static_cast<uint>(1);
    local_177 = type_8 {};
    local_177.inner[0] = 5u;
    local_177.inner[1] = 0u;
    uint _e794 = local_52;
    uint _e796 = local_177.inner[1];
    local_177.inner[1] = _e796 + _e794;
    type_8 _e799 = local_177;
    p = _e799;
    type_8 _e800 = p;
    local_53 = _e800;
    type_8 _e802 = local_53;
    local_178 = _e802;
    uint _e805 = local_178.inner[0];
    local_179 = static_cast<uint>(_e805);
    uint _e809 = local_178.inner[1];
    local_180 = static_cast<uint>(_e809);
    uint _e812 = local_179;
    switch(_e812) {
        case 5u: {
            uint _e813 = local_180;
            b.inner[_e813] = _e784;
            break;
        }
        case 4u: {
            uint _e815 = local_180;
            a.inner[_e815] = _e784;
            break;
        }
        default: {
            break;
        }
    }
    int _e819 = b.inner[1];
    type_8 _e821 = output;
    local_54 = _e821;
    local_55 = static_cast<uint>(base + 15u);
    type_8 _e827 = local_54;
    local_181 = _e827;
    uint _e829 = local_55;
    uint _e831 = local_181.inner[1];
    local_181.inner[1] = _e831 + _e829;
    uint _e835 = local_181.inner[0];
    local_182 = static_cast<uint>(_e835);
    uint _e839 = local_181.inner[1];
    local_183 = static_cast<uint>(_e839);
    uint _e842 = local_183;
    output_1[_e842] = static_cast<uint>(_e819);
    type_8 _e844 = p;
    local_58 = _e844;
    type_8 _e846 = local_58;
    local_184 = _e846;
    uint _e849 = local_184.inner[0];
    local_185 = static_cast<uint>(_e849);
    uint _e853 = local_184.inner[1];
    local_186 = static_cast<uint>(_e853);
    local_187 = int {};
    uint _e858 = local_185;
    switch(_e858) {
        case 5u: {
            uint _e859 = local_186;
            int _e861 = b.inner[_e859];
            local_187 = _e861;
            break;
        }
        case 4u: {
            uint _e862 = local_186;
            int _e864 = a.inner[_e862];
            local_187 = _e864;
            break;
        }
        default: {
            break;
        }
    }
    int _e865 = local_187;
    type_8 _e867 = output;
    local_56 = _e867;
    local_57 = static_cast<uint>(base + 16u);
    type_8 _e873 = local_56;
    local_188 = _e873;
    uint _e875 = local_57;
    uint _e877 = local_188.inner[1];
    local_188.inner[1] = _e877 + _e875;
    uint _e881 = local_188.inner[0];
    local_189 = static_cast<uint>(_e881);
    uint _e885 = local_188.inner[1];
    local_190 = static_cast<uint>(_e885);
    uint _e888 = local_190;
    output_1[_e888] = static_cast<uint>(_e865);
    type_8 _e890 = saved;
    local_61 = _e890;
    local_62 = static_cast<uint>(1);
    type_8 _e895 = local_61;
    local_191 = _e895;
    uint _e897 = local_62;
    uint _e899 = local_191.inner[1];
    local_191.inner[1] = _e899 + _e897;
    uint _e903 = local_191.inner[0];
    local_192 = static_cast<uint>(_e903);
    uint _e907 = local_191.inner[1];
    local_193 = static_cast<uint>(_e907);
    local_194 = int {};
    uint _e912 = local_192;
    switch(_e912) {
        case 5u: {
            uint _e913 = local_193;
            int _e915 = b.inner[_e913];
            local_194 = _e915;
            break;
        }
        case 4u: {
            uint _e916 = local_193;
            int _e918 = a.inner[_e916];
            local_194 = _e918;
            break;
        }
        default: {
            break;
        }
    }
    int _e919 = local_194;
    type_8 _e921 = output;
    local_59 = _e921;
    local_60 = static_cast<uint>(base + 17u);
    type_8 _e927 = local_59;
    local_195 = _e927;
    uint _e929 = local_60;
    uint _e931 = local_195.inner[1];
    local_195.inner[1] = _e931 + _e929;
    uint _e935 = local_195.inner[0];
    local_196 = static_cast<uint>(_e935);
    uint _e939 = local_195.inner[1];
    local_197 = static_cast<uint>(_e939);
    uint _e942 = local_197;
    output_1[_e942] = static_cast<uint>(_e919);
    row = type_8 {};
    row.inner[0] = 1u;
    cursor = lane;
    type_8 _e949 = input;
    local_63 = _e949;
    uint _e951 = cursor;
    cursor = _e951 + static_cast<uint>(1);
    type_8 _e955 = local_63;
    local_198 = _e955;
    uint _e958 = local_198.inner[1];
    local_198.inner[1] = _e958 + _e951;
    type_8 _e961 = local_198;
    row = _e961;
    type_8 _e963 = row;
    local_66 = _e963;
    local_67 = static_cast<uint>(0);
    type_8 _e970 = local_66;
    local_199 = _e970;
    uint _e972 = local_67;
    uint _e974 = local_199.inner[1];
    local_199.inner[1] = _e974 + _e972;
    uint _e978 = local_199.inner[0];
    local_200 = static_cast<uint>(_e978);
    uint _e982 = local_199.inner[1];
    local_201 = static_cast<uint>(_e982);
    local_202 = int {};
    uint _e987 = local_200;
    switch(_e987) {
        case 2u: {
            uint _e988 = local_201;
            int _e991 = input_1[_e988].inner[static_cast<uint>(2)];
            local_202 = _e991;
            break;
        }
        default: {
            break;
        }
    }
    int _e992 = local_202;
    type_8 _e994 = output;
    local_64 = _e994;
    local_65 = static_cast<uint>(base + 18u);
    type_8 _e1000 = local_64;
    local_203 = _e1000;
    uint _e1002 = local_65;
    uint _e1004 = local_203.inner[1];
    local_203.inner[1] = _e1004 + _e1002;
    uint _e1008 = local_203.inner[0];
    local_204 = static_cast<uint>(_e1008);
    uint _e1012 = local_203.inner[1];
    local_205 = static_cast<uint>(_e1012);
    uint _e1015 = local_205;
    output_1[_e1015] = static_cast<uint>(_e992);
    uint _e1017 = cursor;
    type_8 _e1018 = output;
    local_68 = _e1018;
    local_69 = static_cast<uint>(base + 19u);
    type_8 _e1024 = local_68;
    local_206 = _e1024;
    uint _e1026 = local_69;
    uint _e1028 = local_206.inner[1];
    local_206.inner[1] = _e1028 + _e1026;
    uint _e1032 = local_206.inner[0];
    local_207 = static_cast<uint>(_e1032);
    uint _e1036 = local_206.inner[1];
    local_208 = static_cast<uint>(_e1036);
    uint _e1039 = local_208;
    output_1[_e1039] = _e1017;
    readonly = type_8 {};
    readonly.inner[0] = 1u;
    type_8 _e1045 = saved;
    local_70 = _e1045;
    type_8 _e1047 = local_70;
    local_209 = _e1047;
    type_8 _e1049 = local_209;
    readonly = _e1049;
    type_8 _e1051 = readonly;
    local_73 = _e1051;
    type_8 _e1053 = local_73;
    local_210 = _e1053;
    uint _e1056 = local_210.inner[0];
    local_211 = static_cast<uint>(_e1056);
    uint _e1060 = local_210.inner[1];
    local_212 = static_cast<uint>(_e1060);
    local_213 = int {};
    uint _e1065 = local_211;
    switch(_e1065) {
        case 5u: {
            uint _e1066 = local_212;
            int _e1068 = b.inner[_e1066];
            local_213 = _e1068;
            break;
        }
        case 4u: {
            uint _e1069 = local_212;
            int _e1071 = a.inner[_e1069];
            local_213 = _e1071;
            break;
        }
        default: {
            break;
        }
    }
    int _e1072 = local_213;
    type_8 _e1074 = output;
    local_71 = _e1074;
    local_72 = static_cast<uint>(base + 20u);
    type_8 _e1080 = local_71;
    local_214 = _e1080;
    uint _e1082 = local_72;
    uint _e1084 = local_214.inner[1];
    local_214.inner[1] = _e1084 + _e1082;
    uint _e1088 = local_214.inner[0];
    local_215 = static_cast<uint>(_e1088);
    uint _e1092 = local_214.inner[1];
    local_216 = static_cast<uint>(_e1092);
    uint _e1095 = local_216;
    output_1[_e1095] = static_cast<uint>(_e1072);
    type_8 _e1097 = chosen;
    local_76 = _e1097;
    type_8 _e1099 = local_76;
    local_217 = _e1099;
    uint _e1102 = local_217.inner[0];
    local_218 = static_cast<uint>(_e1102);
    uint _e1106 = local_217.inner[1];
    local_219 = static_cast<uint>(_e1106);
    local_220 = int {};
    uint _e1111 = local_218;
    switch(_e1111) {
        case 5u: {
            uint _e1112 = local_219;
            int _e1114 = b.inner[_e1112];
            local_220 = _e1114;
            break;
        }
        case 4u: {
            uint _e1115 = local_219;
            int _e1117 = a.inner[_e1115];
            local_220 = _e1117;
            break;
        }
        default: {
            break;
        }
    }
    int _e1118 = local_220;
    type_8 _e1120 = output;
    local_74 = _e1120;
    local_75 = static_cast<uint>(base + 21u);
    type_8 _e1126 = local_74;
    local_221 = _e1126;
    uint _e1128 = local_75;
    uint _e1130 = local_221.inner[1];
    local_221.inner[1] = _e1130 + _e1128;
    uint _e1134 = local_221.inner[0];
    local_222 = static_cast<uint>(_e1134);
    uint _e1138 = local_221.inner[1];
    local_223 = static_cast<uint>(_e1138);
    uint _e1141 = local_223;
    output_1[_e1141] = static_cast<uint>(_e1118);
    local_224 = type_8 {};
    local_224.inner[0] = 1u;
    type_8 _e1147 = local_224;
    p = _e1147;
    type_8 _e1148 = p;
    local_79 = _e1148;
    type_8 _e1150 = local_79;
    local_225 = _e1150;
    uint _e1153 = local_225.inner[0];
    local_80 = _e1153 == 1u;
    bool _e1157 = local_80;
    type_8 _e1159 = output;
    local_77 = _e1159;
    local_78 = static_cast<uint>(base + 22u);
    type_8 _e1165 = local_77;
    local_226 = _e1165;
    uint _e1167 = local_78;
    uint _e1169 = local_226.inner[1];
    local_226.inner[1] = _e1169 + _e1167;
    uint _e1173 = local_226.inner[0];
    local_227 = static_cast<uint>(_e1173);
    uint _e1177 = local_226.inner[1];
    local_228 = static_cast<uint>(_e1177);
    uint _e1180 = local_228;
    output_1[_e1180] = static_cast<uint>(_e1157);
    type_8 _e1182 = saved;
    local_83 = _e1182;
    local_90 = uint {};
    local_92 = int {};
    type_8 _e1188 = local_83;
    value = _e1188;
    type_8 _e1191 = value;
    local_89 = _e1191;
    local_90 = static_cast<uint>(1);
    type_8 _e1196 = local_89;
    local_229 = _e1196;
    uint _e1198 = local_90;
    uint _e1200 = local_229.inner[1];
    local_229.inner[1] = _e1200 + _e1198;
    type_8 _e1203 = local_229;
    value = _e1203;
    type_8 _e1204 = value;
    local_91 = _e1204;
    type_8 _e1206 = local_91;
    local_230 = _e1206;
    uint _e1209 = local_230.inner[0];
    local_231 = static_cast<uint>(_e1209);
    uint _e1213 = local_230.inner[1];
    local_232 = static_cast<uint>(_e1213);
    local_233 = int {};
    uint _e1218 = local_231;
    switch(_e1218) {
        case 5u: {
            uint _e1219 = local_232;
            int _e1221 = b.inner[_e1219];
            local_233 = _e1221;
            break;
        }
        case 4u: {
            uint _e1222 = local_232;
            int _e1224 = a.inner[_e1222];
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
    type_8 _e1229 = output;
    local_81 = _e1229;
    local_82 = static_cast<uint>(base + 23u);
    type_8 _e1235 = local_81;
    local_234 = _e1235;
    uint _e1237 = local_82;
    uint _e1239 = local_234.inner[1];
    local_234.inner[1] = _e1239 + _e1237;
    uint _e1243 = local_234.inner[0];
    local_235 = static_cast<uint>(_e1243);
    uint _e1247 = local_234.inner[1];
    local_236 = static_cast<uint>(_e1247);
    uint _e1250 = local_236;
    output_1[_e1250] = static_cast<uint>(_e1227);
    type_8 _e1252 = saved;
    local_86 = _e1252;
    type_8 _e1254 = local_86;
    local_237 = _e1254;
    uint _e1257 = local_237.inner[0];
    local_238 = static_cast<uint>(_e1257);
    uint _e1261 = local_237.inner[1];
    local_239 = static_cast<uint>(_e1261);
    local_240 = int {};
    uint _e1266 = local_238;
    switch(_e1266) {
        case 5u: {
            uint _e1267 = local_239;
            int _e1269 = b.inner[_e1267];
            local_240 = _e1269;
            break;
        }
        case 4u: {
            uint _e1270 = local_239;
            int _e1272 = a.inner[_e1270];
            local_240 = _e1272;
            break;
        }
        default: {
            break;
        }
    }
    int _e1273 = local_240;
    type_8 _e1275 = output;
    local_84 = _e1275;
    local_85 = static_cast<uint>(base + 24u);
    type_8 _e1281 = local_84;
    local_241 = _e1281;
    uint _e1283 = local_85;
    uint _e1285 = local_241.inner[1];
    local_241.inner[1] = _e1285 + _e1283;
    uint _e1289 = local_241.inner[0];
    local_242 = static_cast<uint>(_e1289);
    uint _e1293 = local_241.inner[1];
    local_243 = static_cast<uint>(_e1293);
    uint _e1296 = local_243;
    output_1[_e1296] = static_cast<uint>(_e1273);
}
