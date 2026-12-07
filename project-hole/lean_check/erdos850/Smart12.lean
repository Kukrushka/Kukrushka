import Smart12.Part0
import Smart12.Part1
import Smart12.Part2
import Smart12.Part3
import Smart12.Part4
import Smart12.Part5
import Smart12.Part6
import Smart12.Part7
import Smart12.Part8
import Smart12.Part9
import Smart12.Part10
import Smart12.Part11
import Smart12.Part12
import Smart12.Part13
import Smart12.Part14
import Smart12.Part15
import Smart12.Part16
import Smart12.Part17
import Smart12.Part18
import Smart12.Part19
import Smart12.Part20
import Smart12.Part21
import Smart12.Part22
import Smart12.Part23
import Smart12.Part24
import Smart12.Part25
import Smart12.Part26
import Smart12.Part27
import Smart12.Part28
import Smart12.Part29
import Smart12.Part30
import Smart12.Part31
import Smart12.Part32
import Smart12.Part33
import Smart12.Part34
import Smart12.Part35
import Smart12.Part36
import Smart12.Part37
import Smart12.Part38
import Smart12.Part39

namespace Erdos850Smart

theorem w3 : PW 2 5 6 55 58593750 = true := PW_step 2 5 6 54 58593750 rfl w1 w2
theorem w5 : PW 2 5 6 56 11718750 = true := PW_step 2 5 6 55 11718750 rfl w4 w3
theorem w7 : PW 2 5 6 57 2343750 = true := PW_step 2 5 6 56 2343750 rfl w6 w5
theorem w9 : PW 2 5 6 58 468750 = true := PW_step 2 5 6 57 468750 rfl w8 w7
theorem w11 : PW 2 5 6 59 93750 = true := PW_step 2 5 6 58 93750 rfl w10 w9
theorem w13 : PW 2 5 6 60 18750 = true := PW_step 2 5 6 59 18750 rfl w12 w11
theorem w15 : PW 2 5 6 61 3750 = true := PW_step 2 5 6 60 3750 rfl w14 w13
theorem w17 : PW 2 5 6 62 750 = true := PW_step 2 5 6 61 750 rfl w16 w15
theorem w19 : PW 2 5 6 63 150 = true := PW_step 2 5 6 62 150 rfl w18 w17
theorem w21 : PW 2 5 6 64 30 = true := PW_step 2 5 6 63 30 rfl w20 w19
theorem w24 : PW 3 7 6 60 100842 = true := PW_step 3 7 6 59 100842 rfl w22 w23
theorem w26 : PW 3 7 6 61 14406 = true := PW_step 3 7 6 60 14406 rfl w25 w24
theorem w28 : PW 3 7 6 62 2058 = true := PW_step 3 7 6 61 2058 rfl w27 w26
theorem w30 : PW 3 7 6 63 294 = true := PW_step 3 7 6 62 294 rfl w29 w28
theorem w32 : PW 3 7 6 64 42 = true := PW_step 3 7 6 63 42 rfl w31 w30
theorem w35 : W 7 6 6 = true := W_cons 7 19 6 6 rfl rfl w33 w34
theorem w37 : W 6 6 6 = true := W_cons 6 17 6 6 rfl rfl w36 w35
theorem w39 : W 5 6 6 = true := W_cons 5 13 6 6 rfl rfl w38 w37
theorem w41 : W 4 6 6 = true := W_cons 4 11 6 6 rfl rfl w40 w39
theorem w42 : W 3 6 6 = true := W_cons 3 7 6 6 rfl rfl w32 w41
theorem w43 : W 2 6 6 = true := W_cons 2 5 6 6 rfl rfl w21 w42
theorem w46 : PW 2 5 6 56 35156250 = true := PW_step 2 5 6 55 35156250 rfl w44 w45
theorem w48 : PW 2 5 6 57 7031250 = true := PW_step 2 5 6 56 7031250 rfl w47 w46
theorem w50 : PW 2 5 6 58 1406250 = true := PW_step 2 5 6 57 1406250 rfl w49 w48
theorem w52 : PW 2 5 6 59 281250 = true := PW_step 2 5 6 58 281250 rfl w51 w50
theorem w54 : PW 2 5 6 60 56250 = true := PW_step 2 5 6 59 56250 rfl w53 w52
theorem w56 : PW 2 5 6 61 11250 = true := PW_step 2 5 6 60 11250 rfl w55 w54
theorem w58 : PW 2 5 6 62 2250 = true := PW_step 2 5 6 61 2250 rfl w57 w56
theorem w60 : PW 2 5 6 63 450 = true := PW_step 2 5 6 62 450 rfl w59 w58
theorem w62 : PW 2 5 6 64 90 = true := PW_step 2 5 6 63 90 rfl w61 w60
theorem w65 : PW 3 7 6 60 302526 = true := PW_step 3 7 6 59 302526 rfl w63 w64
theorem w67 : PW 3 7 6 61 43218 = true := PW_step 3 7 6 60 43218 rfl w66 w65
theorem w69 : PW 3 7 6 62 6174 = true := PW_step 3 7 6 61 6174 rfl w68 w67
theorem w71 : PW 3 7 6 63 882 = true := PW_step 3 7 6 62 882 rfl w70 w69
theorem w73 : PW 3 7 6 64 126 = true := PW_step 3 7 6 63 126 rfl w72 w71
theorem w76 : W 7 18 6 = true := W_cons 7 19 18 6 rfl rfl w74 w75
theorem w78 : W 6 18 6 = true := W_cons 6 17 18 6 rfl rfl w77 w76
theorem w80 : W 5 18 6 = true := W_cons 5 13 18 6 rfl rfl w79 w78
theorem w82 : W 4 18 6 = true := W_cons 4 11 18 6 rfl rfl w81 w80
theorem w83 : W 3 18 6 = true := W_cons 3 7 18 6 rfl rfl w73 w82
theorem w84 : W 2 18 6 = true := W_cons 2 5 18 6 rfl rfl w62 w83
theorem w87 : PW 2 5 6 57 21093750 = true := PW_step 2 5 6 56 21093750 rfl w85 w86
theorem w89 : PW 2 5 6 58 4218750 = true := PW_step 2 5 6 57 4218750 rfl w88 w87
theorem w91 : PW 2 5 6 59 843750 = true := PW_step 2 5 6 58 843750 rfl w90 w89
theorem w93 : PW 2 5 6 60 168750 = true := PW_step 2 5 6 59 168750 rfl w92 w91
theorem w95 : PW 2 5 6 61 33750 = true := PW_step 2 5 6 60 33750 rfl w94 w93
theorem w97 : PW 2 5 6 62 6750 = true := PW_step 2 5 6 61 6750 rfl w96 w95
theorem w99 : PW 2 5 6 63 1350 = true := PW_step 2 5 6 62 1350 rfl w98 w97
theorem w101 : PW 2 5 6 64 270 = true := PW_step 2 5 6 63 270 rfl w100 w99
theorem w104 : PW 3 7 6 61 129654 = true := PW_step 3 7 6 60 129654 rfl w102 w103
theorem w106 : PW 3 7 6 62 18522 = true := PW_step 3 7 6 61 18522 rfl w105 w104
theorem w108 : PW 3 7 6 63 2646 = true := PW_step 3 7 6 62 2646 rfl w107 w106
theorem w110 : PW 3 7 6 64 378 = true := PW_step 3 7 6 63 378 rfl w109 w108
theorem w113 : W 6 54 6 = true := W_cons 6 17 54 6 rfl rfl w111 w112
theorem w115 : W 5 54 6 = true := W_cons 5 13 54 6 rfl rfl w114 w113
theorem w117 : W 4 54 6 = true := W_cons 4 11 54 6 rfl rfl w116 w115
theorem w118 : W 3 54 6 = true := W_cons 3 7 54 6 rfl rfl w110 w117
theorem w119 : W 2 54 6 = true := W_cons 2 5 54 6 rfl rfl w101 w118
theorem w122 : PW 2 5 6 57 63281250 = true := PW_step 2 5 6 56 63281250 rfl w120 w121
theorem w124 : PW 2 5 6 58 12656250 = true := PW_step 2 5 6 57 12656250 rfl w123 w122
theorem w126 : PW 2 5 6 59 2531250 = true := PW_step 2 5 6 58 2531250 rfl w125 w124
theorem w128 : PW 2 5 6 60 506250 = true := PW_step 2 5 6 59 506250 rfl w127 w126
theorem w130 : PW 2 5 6 61 101250 = true := PW_step 2 5 6 60 101250 rfl w129 w128
theorem w132 : PW 2 5 6 62 20250 = true := PW_step 2 5 6 61 20250 rfl w131 w130
theorem w134 : PW 2 5 6 63 4050 = true := PW_step 2 5 6 62 4050 rfl w133 w132
theorem w136 : PW 2 5 6 64 810 = true := PW_step 2 5 6 63 810 rfl w135 w134
theorem w139 : PW 3 7 6 62 55566 = true := PW_step 3 7 6 61 55566 rfl w137 w138
theorem w141 : PW 3 7 6 63 7938 = true := PW_step 3 7 6 62 7938 rfl w140 w139
theorem w143 : PW 3 7 6 64 1134 = true := PW_step 3 7 6 63 1134 rfl w142 w141
theorem w146 : W 22 162 6 = true := W_cons 22 83 162 6 rfl rfl w144 w145
theorem w148 : W 21 162 6 = true := W_cons 21 79 162 6 rfl rfl w147 w146
theorem w150 : W 20 162 6 = true := W_cons 20 73 162 6 rfl rfl w149 w148
theorem w152 : W 19 162 6 = true := W_cons 19 71 162 6 rfl rfl w151 w150
theorem w154 : W 18 162 6 = true := W_cons 18 67 162 6 rfl rfl w153 w152
theorem w156 : W 17 162 6 = true := W_cons 17 61 162 6 rfl rfl w155 w154
theorem w158 : W 16 162 6 = true := W_cons 16 59 162 6 rfl rfl w157 w156
theorem w160 : W 15 162 6 = true := W_cons 15 53 162 6 rfl rfl w159 w158
theorem w162 : W 14 162 6 = true := W_cons 14 47 162 6 rfl rfl w161 w160
theorem w164 : W 13 162 6 = true := W_cons 13 43 162 6 rfl rfl w163 w162
theorem w166 : W 12 162 6 = true := W_cons 12 41 162 6 rfl rfl w165 w164
theorem w168 : W 11 162 6 = true := W_cons 11 37 162 6 rfl rfl w167 w166
theorem w170 : W 10 162 6 = true := W_cons 10 31 162 6 rfl rfl w169 w168
theorem w172 : W 9 162 6 = true := W_cons 9 29 162 6 rfl rfl w171 w170
theorem w174 : W 8 162 6 = true := W_cons 8 23 162 6 rfl rfl w173 w172
theorem w176 : W 7 162 6 = true := W_cons 7 19 162 6 rfl rfl w175 w174
theorem w178 : W 6 162 6 = true := W_cons 6 17 162 6 rfl rfl w177 w176
theorem w180 : W 5 162 6 = true := W_cons 5 13 162 6 rfl rfl w179 w178
theorem w182 : W 4 162 6 = true := W_cons 4 11 162 6 rfl rfl w181 w180
theorem w183 : W 3 162 6 = true := W_cons 3 7 162 6 rfl rfl w143 w182
theorem w184 : W 2 162 6 = true := W_cons 2 5 162 6 rfl rfl w136 w183
theorem w187 : PW 2 5 6 58 37968750 = true := PW_step 2 5 6 57 37968750 rfl w185 w186
theorem w189 : PW 2 5 6 59 7593750 = true := PW_step 2 5 6 58 7593750 rfl w188 w187
theorem w191 : PW 2 5 6 60 1518750 = true := PW_step 2 5 6 59 1518750 rfl w190 w189
theorem w193 : PW 2 5 6 61 303750 = true := PW_step 2 5 6 60 303750 rfl w192 w191
theorem w195 : PW 2 5 6 62 60750 = true := PW_step 2 5 6 61 60750 rfl w194 w193
theorem w197 : PW 2 5 6 63 12150 = true := PW_step 2 5 6 62 12150 rfl w196 w195
theorem w199 : PW 2 5 6 64 2430 = true := PW_step 2 5 6 63 2430 rfl w198 w197
theorem w202 : PW 3 7 6 62 166698 = true := PW_step 3 7 6 61 166698 rfl w200 w201
theorem w204 : PW 3 7 6 63 23814 = true := PW_step 3 7 6 62 23814 rfl w203 w202
theorem w206 : PW 3 7 6 64 3402 = true := PW_step 3 7 6 63 3402 rfl w205 w204
theorem w209 : W 8 486 6 = true := W_cons 8 23 486 6 rfl rfl w207 w208
theorem w211 : W 7 486 6 = true := W_cons 7 19 486 6 rfl rfl w210 w209
theorem w213 : W 6 486 6 = true := W_cons 6 17 486 6 rfl rfl w212 w211
theorem w215 : W 5 486 6 = true := W_cons 5 13 486 6 rfl rfl w214 w213
theorem w217 : W 4 486 6 = true := W_cons 4 11 486 6 rfl rfl w216 w215
theorem w218 : W 3 486 6 = true := W_cons 3 7 486 6 rfl rfl w206 w217
theorem w219 : W 2 486 6 = true := W_cons 2 5 486 6 rfl rfl w199 w218
theorem w222 : PW 2 5 6 59 22781250 = true := PW_step 2 5 6 58 22781250 rfl w220 w221
theorem w224 : PW 2 5 6 60 4556250 = true := PW_step 2 5 6 59 4556250 rfl w223 w222
theorem w226 : PW 2 5 6 61 911250 = true := PW_step 2 5 6 60 911250 rfl w225 w224
theorem w228 : PW 2 5 6 62 182250 = true := PW_step 2 5 6 61 182250 rfl w227 w226
theorem w230 : PW 2 5 6 63 36450 = true := PW_step 2 5 6 62 36450 rfl w229 w228
theorem w232 : PW 2 5 6 64 7290 = true := PW_step 2 5 6 63 7290 rfl w231 w230
theorem w235 : PW 3 7 6 63 71442 = true := PW_step 3 7 6 62 71442 rfl w233 w234
theorem w237 : PW 3 7 6 64 10206 = true := PW_step 3 7 6 63 10206 rfl w236 w235
theorem w240 : W 7 1458 6 = true := W_cons 7 19 1458 6 rfl rfl w238 w239
theorem w242 : W 6 1458 6 = true := W_cons 6 17 1458 6 rfl rfl w241 w240
theorem w244 : W 5 1458 6 = true := W_cons 5 13 1458 6 rfl rfl w243 w242
theorem w246 : W 4 1458 6 = true := W_cons 4 11 1458 6 rfl rfl w245 w244
theorem w247 : W 3 1458 6 = true := W_cons 3 7 1458 6 rfl rfl w237 w246
theorem w248 : W 2 1458 6 = true := W_cons 2 5 1458 6 rfl rfl w232 w247
theorem w251 : PW 2 5 6 59 68343750 = true := PW_step 2 5 6 58 68343750 rfl w249 w250
theorem w253 : PW 2 5 6 60 13668750 = true := PW_step 2 5 6 59 13668750 rfl w252 w251
theorem w255 : PW 2 5 6 61 2733750 = true := PW_step 2 5 6 60 2733750 rfl w254 w253
theorem w257 : PW 2 5 6 62 546750 = true := PW_step 2 5 6 61 546750 rfl w256 w255
theorem w259 : PW 2 5 6 63 109350 = true := PW_step 2 5 6 62 109350 rfl w258 w257
theorem w261 : PW 2 5 6 64 21870 = true := PW_step 2 5 6 63 21870 rfl w260 w259
theorem w264 : PW 3 7 6 63 214326 = true := PW_step 3 7 6 62 214326 rfl w262 w263
theorem w266 : PW 3 7 6 64 30618 = true := PW_step 3 7 6 63 30618 rfl w265 w264
theorem w269 : W 6 4374 6 = true := W_cons 6 17 4374 6 rfl rfl w267 w268
theorem w271 : W 5 4374 6 = true := W_cons 5 13 4374 6 rfl rfl w270 w269
theorem w273 : W 4 4374 6 = true := W_cons 4 11 4374 6 rfl rfl w272 w271
theorem w274 : W 3 4374 6 = true := W_cons 3 7 4374 6 rfl rfl w266 w273
theorem w275 : W 2 4374 6 = true := W_cons 2 5 4374 6 rfl rfl w261 w274
theorem w278 : PW 2 5 6 60 41006250 = true := PW_step 2 5 6 59 41006250 rfl w276 w277
theorem w280 : PW 2 5 6 61 8201250 = true := PW_step 2 5 6 60 8201250 rfl w279 w278
theorem w282 : PW 2 5 6 62 1640250 = true := PW_step 2 5 6 61 1640250 rfl w281 w280
theorem w284 : PW 2 5 6 63 328050 = true := PW_step 2 5 6 62 328050 rfl w283 w282
theorem w286 : PW 2 5 6 64 65610 = true := PW_step 2 5 6 63 65610 rfl w285 w284
theorem w289 : PW 3 7 6 64 91854 = true := PW_step 3 7 6 63 91854 rfl w287 w288
theorem w292 : W 6 13122 6 = true := W_cons 6 17 13122 6 rfl rfl w290 w291
theorem w294 : W 5 13122 6 = true := W_cons 5 13 13122 6 rfl rfl w293 w292
theorem w296 : W 4 13122 6 = true := W_cons 4 11 13122 6 rfl rfl w295 w294
theorem w297 : W 3 13122 6 = true := W_cons 3 7 13122 6 rfl rfl w289 w296
theorem w298 : W 2 13122 6 = true := W_cons 2 5 13122 6 rfl rfl w286 w297
theorem w301 : PW 2 5 6 61 24603750 = true := PW_step 2 5 6 60 24603750 rfl w299 w300
theorem w303 : PW 2 5 6 62 4920750 = true := PW_step 2 5 6 61 4920750 rfl w302 w301
theorem w305 : PW 2 5 6 63 984150 = true := PW_step 2 5 6 62 984150 rfl w304 w303
theorem w307 : PW 2 5 6 64 196830 = true := PW_step 2 5 6 63 196830 rfl w306 w305
theorem w310 : PW 3 7 6 64 275562 = true := PW_step 3 7 6 63 275562 rfl w308 w309
theorem w313 : W 6 39366 6 = true := W_cons 6 17 39366 6 rfl rfl w311 w312
theorem w315 : W 5 39366 6 = true := W_cons 5 13 39366 6 rfl rfl w314 w313
theorem w317 : W 4 39366 6 = true := W_cons 4 11 39366 6 rfl rfl w316 w315
theorem w318 : W 3 39366 6 = true := W_cons 3 7 39366 6 rfl rfl w310 w317
theorem w319 : W 2 39366 6 = true := W_cons 2 5 39366 6 rfl rfl w307 w318
theorem w322 : PW 2 5 6 61 73811250 = true := PW_step 2 5 6 60 73811250 rfl w320 w321
theorem w324 : PW 2 5 6 62 14762250 = true := PW_step 2 5 6 61 14762250 rfl w323 w322
theorem w326 : PW 2 5 6 63 2952450 = true := PW_step 2 5 6 62 2952450 rfl w325 w324
theorem w328 : PW 2 5 6 64 590490 = true := PW_step 2 5 6 63 590490 rfl w327 w326
theorem w331 : W 7 118098 6 = true := W_cons 7 19 118098 6 rfl rfl w329 w330
theorem w333 : W 6 118098 6 = true := W_cons 6 17 118098 6 rfl rfl w332 w331
theorem w335 : W 5 118098 6 = true := W_cons 5 13 118098 6 rfl rfl w334 w333
theorem w337 : W 4 118098 6 = true := W_cons 4 11 118098 6 rfl rfl w336 w335
theorem w339 : W 3 118098 6 = true := W_cons 3 7 118098 6 rfl rfl w338 w337
theorem w340 : W 2 118098 6 = true := W_cons 2 5 118098 6 rfl rfl w328 w339
theorem w343 : PW 2 5 6 62 44286750 = true := PW_step 2 5 6 61 44286750 rfl w341 w342
theorem w345 : PW 2 5 6 63 8857350 = true := PW_step 2 5 6 62 8857350 rfl w344 w343
theorem w347 : PW 2 5 6 64 1771470 = true := PW_step 2 5 6 63 1771470 rfl w346 w345
theorem w350 : W 10 354294 6 = true := W_cons 10 31 354294 6 rfl rfl w348 w349
theorem w352 : W 9 354294 6 = true := W_cons 9 29 354294 6 rfl rfl w351 w350
theorem w354 : W 8 354294 6 = true := W_cons 8 23 354294 6 rfl rfl w353 w352
theorem w356 : W 7 354294 6 = true := W_cons 7 19 354294 6 rfl rfl w355 w354
theorem w358 : W 6 354294 6 = true := W_cons 6 17 354294 6 rfl rfl w357 w356
theorem w360 : W 5 354294 6 = true := W_cons 5 13 354294 6 rfl rfl w359 w358
theorem w362 : W 4 354294 6 = true := W_cons 4 11 354294 6 rfl rfl w361 w360
theorem w364 : W 3 354294 6 = true := W_cons 3 7 354294 6 rfl rfl w363 w362
theorem w365 : W 2 354294 6 = true := W_cons 2 5 354294 6 rfl rfl w347 w364
theorem w368 : PW 2 5 6 63 26572050 = true := PW_step 2 5 6 62 26572050 rfl w366 w367
theorem w370 : PW 2 5 6 64 5314410 = true := PW_step 2 5 6 63 5314410 rfl w369 w368
theorem w373 : W 5 1062882 6 = true := W_cons 5 13 1062882 6 rfl rfl w371 w372
theorem w375 : W 4 1062882 6 = true := W_cons 4 11 1062882 6 rfl rfl w374 w373
theorem w377 : W 3 1062882 6 = true := W_cons 3 7 1062882 6 rfl rfl w376 w375
theorem w378 : W 2 1062882 6 = true := W_cons 2 5 1062882 6 rfl rfl w370 w377
theorem w381 : PW 2 5 6 64 15943230 = true := PW_step 2 5 6 63 15943230 rfl w379 w380
theorem w384 : W 5 3188646 6 = true := W_cons 5 13 3188646 6 rfl rfl w382 w383
theorem w386 : W 4 3188646 6 = true := W_cons 4 11 3188646 6 rfl rfl w385 w384
theorem w388 : W 3 3188646 6 = true := W_cons 3 7 3188646 6 rfl rfl w387 w386
theorem w389 : W 2 3188646 6 = true := W_cons 2 5 3188646 6 rfl rfl w381 w388
theorem w392 : PW 2 5 6 64 47829690 = true := PW_step 2 5 6 63 47829690 rfl w390 w391
theorem w395 : W 4 9565938 6 = true := W_cons 4 11 9565938 6 rfl rfl w393 w394
theorem w397 : W 3 9565938 6 = true := W_cons 3 7 9565938 6 rfl rfl w396 w395
theorem w398 : W 2 9565938 6 = true := W_cons 2 5 9565938 6 rfl rfl w392 w397
theorem w401 : W 4 28697814 6 = true := W_cons 4 11 28697814 6 rfl rfl w399 w400
theorem w403 : W 3 28697814 6 = true := W_cons 3 7 28697814 6 rfl rfl w402 w401
theorem w405 : W 2 28697814 6 = true := W_cons 2 5 28697814 6 rfl rfl w404 w403
theorem w408 : W 3 86093442 6 = true := W_cons 3 7 86093442 6 rfl rfl w406 w407
theorem w410 : W 2 86093442 6 = true := W_cons 2 5 86093442 6 rfl rfl w409 w408
theorem w413 : W 5 258280326 6 = true := W_cons 5 13 258280326 6 rfl rfl w411 w412
theorem w415 : W 4 258280326 6 = true := W_cons 4 11 258280326 6 rfl rfl w414 w413
theorem w417 : W 3 258280326 6 = true := W_cons 3 7 258280326 6 rfl rfl w416 w415
theorem w419 : W 2 258280326 6 = true := W_cons 2 5 258280326 6 rfl rfl w418 w417
theorem w422 : W 3 774840978 6 = true := W_cons 3 7 774840978 6 rfl rfl w420 w421
theorem w424 : W 2 774840978 6 = true := W_cons 2 5 774840978 6 rfl rfl w423 w422
theorem w426 : PW 1 3 2 47 774840978 = true := PW_step 1 3 2 46 774840978 rfl w424 w425
theorem w427 : PW 1 3 2 48 258280326 = true := PW_step 1 3 2 47 258280326 rfl w419 w426
theorem w428 : PW 1 3 2 49 86093442 = true := PW_step 1 3 2 48 86093442 rfl w410 w427
theorem w429 : PW 1 3 2 50 28697814 = true := PW_step 1 3 2 49 28697814 rfl w405 w428
theorem w430 : PW 1 3 2 51 9565938 = true := PW_step 1 3 2 50 9565938 rfl w398 w429
theorem w431 : PW 1 3 2 52 3188646 = true := PW_step 1 3 2 51 3188646 rfl w389 w430
theorem w432 : PW 1 3 2 53 1062882 = true := PW_step 1 3 2 52 1062882 rfl w378 w431
theorem w433 : PW 1 3 2 54 354294 = true := PW_step 1 3 2 53 354294 rfl w365 w432
theorem w434 : PW 1 3 2 55 118098 = true := PW_step 1 3 2 54 118098 rfl w340 w433
theorem w435 : PW 1 3 2 56 39366 = true := PW_step 1 3 2 55 39366 rfl w319 w434
theorem w436 : PW 1 3 2 57 13122 = true := PW_step 1 3 2 56 13122 rfl w298 w435
theorem w437 : PW 1 3 2 58 4374 = true := PW_step 1 3 2 57 4374 rfl w275 w436
theorem w438 : PW 1 3 2 59 1458 = true := PW_step 1 3 2 58 1458 rfl w248 w437
theorem w439 : PW 1 3 2 60 486 = true := PW_step 1 3 2 59 486 rfl w219 w438
theorem w440 : PW 1 3 2 61 162 = true := PW_step 1 3 2 60 162 rfl w184 w439
theorem w441 : PW 1 3 2 62 54 = true := PW_step 1 3 2 61 54 rfl w119 w440
theorem w442 : PW 1 3 2 63 18 = true := PW_step 1 3 2 62 18 rfl w84 w441
theorem w443 : PW 1 3 2 64 6 = true := PW_step 1 3 2 63 6 rfl w43 w442
theorem w446 : PW 3 7 10 64 70 = true := PW_step 3 7 10 63 70 rfl w444 w445
theorem w449 : W 5 10 10 = true := W_cons 5 13 10 10 rfl rfl w447 w448
theorem w451 : W 4 10 10 = true := W_cons 4 11 10 10 rfl rfl w450 w449
theorem w452 : W 3 10 10 = true := W_cons 3 7 10 10 rfl rfl w446 w451
theorem w455 : PW 3 7 10 64 350 = true := PW_step 3 7 10 63 350 rfl w453 w454
theorem w458 : W 5 50 10 = true := W_cons 5 13 50 10 rfl rfl w456 w457
theorem w460 : W 4 50 10 = true := W_cons 4 11 50 10 rfl rfl w459 w458
theorem w461 : W 3 50 10 = true := W_cons 3 7 50 10 rfl rfl w455 w460
theorem w464 : W 4 250 10 = true := W_cons 4 11 250 10 rfl rfl w462 w463
theorem w466 : W 3 250 10 = true := W_cons 3 7 250 10 rfl rfl w465 w464
theorem w469 : W 5 1250 10 = true := W_cons 5 13 1250 10 rfl rfl w467 w468
theorem w471 : W 4 1250 10 = true := W_cons 4 11 1250 10 rfl rfl w470 w469
theorem w473 : W 3 1250 10 = true := W_cons 3 7 1250 10 rfl rfl w472 w471
theorem w476 : W 4 6250 10 = true := W_cons 4 11 6250 10 rfl rfl w474 w475
theorem w478 : W 3 6250 10 = true := W_cons 3 7 6250 10 rfl rfl w477 w476
theorem w481 : W 4 31250 10 = true := W_cons 4 11 31250 10 rfl rfl w479 w480
theorem w483 : W 3 31250 10 = true := W_cons 3 7 31250 10 rfl rfl w482 w481
theorem w486 : W 4 156250 10 = true := W_cons 4 11 156250 10 rfl rfl w484 w485
theorem w488 : W 3 156250 10 = true := W_cons 3 7 156250 10 rfl rfl w487 w486
theorem w491 : W 5 781250 10 = true := W_cons 5 13 781250 10 rfl rfl w489 w490
theorem w493 : W 4 781250 10 = true := W_cons 4 11 781250 10 rfl rfl w492 w491
theorem w495 : W 3 781250 10 = true := W_cons 3 7 781250 10 rfl rfl w494 w493
theorem w498 : W 3 3906250 10 = true := W_cons 3 7 3906250 10 rfl rfl w496 w497
theorem w501 : PW 2 5 2 53 488281250 = true := PW_step 2 5 2 52 488281250 rfl w499 w500
theorem w503 : PW 2 5 2 54 97656250 = true := PW_step 2 5 2 53 97656250 rfl w502 w501
theorem w505 : PW 2 5 2 55 19531250 = true := PW_step 2 5 2 54 19531250 rfl w504 w503
theorem w506 : PW 2 5 2 56 3906250 = true := PW_step 2 5 2 55 3906250 rfl w498 w505
theorem w507 : PW 2 5 2 57 781250 = true := PW_step 2 5 2 56 781250 rfl w495 w506
theorem w508 : PW 2 5 2 58 156250 = true := PW_step 2 5 2 57 156250 rfl w488 w507
theorem w509 : PW 2 5 2 59 31250 = true := PW_step 2 5 2 58 31250 rfl w483 w508
theorem w510 : PW 2 5 2 60 6250 = true := PW_step 2 5 2 59 6250 rfl w478 w509
theorem w511 : PW 2 5 2 61 1250 = true := PW_step 2 5 2 60 1250 rfl w473 w510
theorem w512 : PW 2 5 2 62 250 = true := PW_step 2 5 2 61 250 rfl w466 w511
theorem w513 : PW 2 5 2 63 50 = true := PW_step 2 5 2 62 50 rfl w461 w512
theorem w514 : PW 2 5 2 64 10 = true := PW_step 2 5 2 63 10 rfl w452 w513
theorem w517 : W 4 14 14 = true := W_cons 4 11 14 14 rfl rfl w515 w516
theorem w520 : W 4 98 14 = true := W_cons 4 11 98 14 rfl rfl w518 w519
theorem w523 : W 4 4802 14 = true := W_cons 4 11 4802 14 rfl rfl w521 w522
theorem w526 : PW 3 7 2 56 80707214 = true := PW_step 3 7 2 55 80707214 rfl w524 w525
theorem w528 : PW 3 7 2 57 11529602 = true := PW_step 3 7 2 56 11529602 rfl w527 w526
theorem w530 : PW 3 7 2 58 1647086 = true := PW_step 3 7 2 57 1647086 rfl w529 w528
theorem w532 : PW 3 7 2 59 235298 = true := PW_step 3 7 2 58 235298 rfl w531 w530
theorem w534 : PW 3 7 2 60 33614 = true := PW_step 3 7 2 59 33614 rfl w533 w532
theorem w535 : PW 3 7 2 61 4802 = true := PW_step 3 7 2 60 4802 rfl w523 w534
theorem w537 : PW 3 7 2 62 686 = true := PW_step 3 7 2 61 686 rfl w536 w535
theorem w538 : PW 3 7 2 63 98 = true := PW_step 3 7 2 62 98 rfl w520 w537
theorem w539 : PW 3 7 2 64 14 = true := PW_step 3 7 2 63 14 rfl w517 w538
theorem w542 : PW 4 11 2 59 3543122 = true := PW_step 4 11 2 58 3543122 rfl w540 w541
theorem w544 : PW 4 11 2 60 322102 = true := PW_step 4 11 2 59 322102 rfl w543 w542
theorem w546 : PW 4 11 2 61 29282 = true := PW_step 4 11 2 60 29282 rfl w545 w544
theorem w548 : PW 4 11 2 62 2662 = true := PW_step 4 11 2 61 2662 rfl w547 w546
theorem w550 : PW 4 11 2 63 242 = true := PW_step 4 11 2 62 242 rfl w549 w548
theorem w552 : PW 4 11 2 64 22 = true := PW_step 4 11 2 63 22 rfl w551 w550
theorem w555 : PW 5 13 2 61 57122 = true := PW_step 5 13 2 60 57122 rfl w553 w554
theorem w557 : PW 5 13 2 62 4394 = true := PW_step 5 13 2 61 4394 rfl w556 w555
theorem w559 : PW 5 13 2 63 338 = true := PW_step 5 13 2 62 338 rfl w558 w557
theorem w561 : PW 5 13 2 64 26 = true := PW_step 5 13 2 63 26 rfl w560 w559
theorem w564 : PW 6 17 2 64 34 = true := PW_step 6 17 2 63 34 rfl w562 w563
theorem w567 : W 14 2 2 = true := W_cons 14 47 2 2 rfl rfl w565 w566
theorem w569 : W 13 2 2 = true := W_cons 13 43 2 2 rfl rfl w568 w567
theorem w571 : W 12 2 2 = true := W_cons 12 41 2 2 rfl rfl w570 w569
theorem w573 : W 11 2 2 = true := W_cons 11 37 2 2 rfl rfl w572 w571
theorem w575 : W 10 2 2 = true := W_cons 10 31 2 2 rfl rfl w574 w573
theorem w577 : W 9 2 2 = true := W_cons 9 29 2 2 rfl rfl w576 w575
theorem w579 : W 8 2 2 = true := W_cons 8 23 2 2 rfl rfl w578 w577
theorem w581 : W 7 2 2 = true := W_cons 7 19 2 2 rfl rfl w580 w579
theorem w582 : W 6 2 2 = true := W_cons 6 17 2 2 rfl rfl w564 w581
theorem w583 : W 5 2 2 = true := W_cons 5 13 2 2 rfl rfl w561 w582
theorem w584 : W 4 2 2 = true := W_cons 4 11 2 2 rfl rfl w552 w583
theorem w585 : W 3 2 2 = true := W_cons 3 7 2 2 rfl rfl w539 w584
theorem w586 : W 2 2 2 = true := W_cons 2 5 2 2 rfl rfl w514 w585
theorem w587 : W 1 2 2 = true := W_cons 1 3 2 2 rfl rfl w443 w586
theorem w590 : PW 2 5 6 56 23437500 = true := PW_step 2 5 6 55 23437500 rfl w588 w589
theorem w592 : PW 2 5 6 57 4687500 = true := PW_step 2 5 6 56 4687500 rfl w591 w590
theorem w594 : PW 2 5 6 58 937500 = true := PW_step 2 5 6 57 937500 rfl w593 w592
theorem w596 : PW 2 5 6 59 187500 = true := PW_step 2 5 6 58 187500 rfl w595 w594
theorem w598 : PW 2 5 6 60 37500 = true := PW_step 2 5 6 59 37500 rfl w597 w596
theorem w600 : PW 2 5 6 61 7500 = true := PW_step 2 5 6 60 7500 rfl w599 w598
theorem w602 : PW 2 5 6 62 1500 = true := PW_step 2 5 6 61 1500 rfl w601 w600
theorem w604 : PW 2 5 6 63 300 = true := PW_step 2 5 6 62 300 rfl w603 w602
theorem w606 : PW 2 5 6 64 60 = true := PW_step 2 5 6 63 60 rfl w605 w604
theorem w609 : PW 3 7 6 60 201684 = true := PW_step 3 7 6 59 201684 rfl w607 w608
theorem w611 : PW 3 7 6 61 28812 = true := PW_step 3 7 6 60 28812 rfl w610 w609
theorem w613 : PW 3 7 6 62 4116 = true := PW_step 3 7 6 61 4116 rfl w612 w611
theorem w615 : PW 3 7 6 63 588 = true := PW_step 3 7 6 62 588 rfl w614 w613
theorem w617 : PW 3 7 6 64 84 = true := PW_step 3 7 6 63 84 rfl w616 w615
theorem w620 : W 7 12 6 = true := W_cons 7 19 12 6 rfl rfl w618 w619
theorem w622 : W 6 12 6 = true := W_cons 6 17 12 6 rfl rfl w621 w620
theorem w624 : W 5 12 6 = true := W_cons 5 13 12 6 rfl rfl w623 w622
theorem w626 : W 4 12 6 = true := W_cons 4 11 12 6 rfl rfl w625 w624
theorem w627 : W 3 12 6 = true := W_cons 3 7 12 6 rfl rfl w617 w626
theorem w628 : W 2 12 6 = true := W_cons 2 5 12 6 rfl rfl w606 w627
theorem w631 : PW 2 5 6 56 70312500 = true := PW_step 2 5 6 55 70312500 rfl w629 w630
theorem w633 : PW 2 5 6 57 14062500 = true := PW_step 2 5 6 56 14062500 rfl w632 w631
theorem w635 : PW 2 5 6 58 2812500 = true := PW_step 2 5 6 57 2812500 rfl w634 w633
theorem w637 : PW 2 5 6 59 562500 = true := PW_step 2 5 6 58 562500 rfl w636 w635
theorem w639 : PW 2 5 6 60 112500 = true := PW_step 2 5 6 59 112500 rfl w638 w637
theorem w641 : PW 2 5 6 61 22500 = true := PW_step 2 5 6 60 22500 rfl w640 w639
theorem w643 : PW 2 5 6 62 4500 = true := PW_step 2 5 6 61 4500 rfl w642 w641
theorem w645 : PW 2 5 6 63 900 = true := PW_step 2 5 6 62 900 rfl w644 w643
theorem w647 : PW 2 5 6 64 180 = true := PW_step 2 5 6 63 180 rfl w646 w645
theorem w650 : PW 3 7 6 61 86436 = true := PW_step 3 7 6 60 86436 rfl w648 w649
theorem w652 : PW 3 7 6 62 12348 = true := PW_step 3 7 6 61 12348 rfl w651 w650
theorem w654 : PW 3 7 6 63 1764 = true := PW_step 3 7 6 62 1764 rfl w653 w652
theorem w656 : PW 3 7 6 64 252 = true := PW_step 3 7 6 63 252 rfl w655 w654
theorem w659 : W 6 36 6 = true := W_cons 6 17 36 6 rfl rfl w657 w658
theorem w661 : W 5 36 6 = true := W_cons 5 13 36 6 rfl rfl w660 w659
theorem w663 : W 4 36 6 = true := W_cons 4 11 36 6 rfl rfl w662 w661
theorem w664 : W 3 36 6 = true := W_cons 3 7 36 6 rfl rfl w656 w663
theorem w665 : W 2 36 6 = true := W_cons 2 5 36 6 rfl rfl w647 w664
theorem w668 : PW 2 5 6 57 42187500 = true := PW_step 2 5 6 56 42187500 rfl w666 w667
theorem w670 : PW 2 5 6 58 8437500 = true := PW_step 2 5 6 57 8437500 rfl w669 w668
theorem w672 : PW 2 5 6 59 1687500 = true := PW_step 2 5 6 58 1687500 rfl w671 w670
theorem w674 : PW 2 5 6 60 337500 = true := PW_step 2 5 6 59 337500 rfl w673 w672
theorem w676 : PW 2 5 6 61 67500 = true := PW_step 2 5 6 60 67500 rfl w675 w674
theorem w678 : PW 2 5 6 62 13500 = true := PW_step 2 5 6 61 13500 rfl w677 w676
theorem w680 : PW 2 5 6 63 2700 = true := PW_step 2 5 6 62 2700 rfl w679 w678
theorem w682 : PW 2 5 6 64 540 = true := PW_step 2 5 6 63 540 rfl w681 w680
theorem w685 : PW 3 7 6 61 259308 = true := PW_step 3 7 6 60 259308 rfl w683 w684
theorem w687 : PW 3 7 6 62 37044 = true := PW_step 3 7 6 61 37044 rfl w686 w685
theorem w689 : PW 3 7 6 63 5292 = true := PW_step 3 7 6 62 5292 rfl w688 w687
theorem w691 : PW 3 7 6 64 756 = true := PW_step 3 7 6 63 756 rfl w690 w689
theorem w694 : W 6 108 6 = true := W_cons 6 17 108 6 rfl rfl w692 w693
theorem w696 : W 5 108 6 = true := W_cons 5 13 108 6 rfl rfl w695 w694
theorem w698 : W 4 108 6 = true := W_cons 4 11 108 6 rfl rfl w697 w696
theorem w699 : W 3 108 6 = true := W_cons 3 7 108 6 rfl rfl w691 w698
theorem w700 : W 2 108 6 = true := W_cons 2 5 108 6 rfl rfl w682 w699
theorem w703 : PW 2 5 6 58 25312500 = true := PW_step 2 5 6 57 25312500 rfl w701 w702
theorem w705 : PW 2 5 6 59 5062500 = true := PW_step 2 5 6 58 5062500 rfl w704 w703
theorem w707 : PW 2 5 6 60 1012500 = true := PW_step 2 5 6 59 1012500 rfl w706 w705
theorem w709 : PW 2 5 6 61 202500 = true := PW_step 2 5 6 60 202500 rfl w708 w707
theorem w711 : PW 2 5 6 62 40500 = true := PW_step 2 5 6 61 40500 rfl w710 w709
theorem w713 : PW 2 5 6 63 8100 = true := PW_step 2 5 6 62 8100 rfl w712 w711
theorem w715 : PW 2 5 6 64 1620 = true := PW_step 2 5 6 63 1620 rfl w714 w713
theorem w718 : PW 3 7 6 62 111132 = true := PW_step 3 7 6 61 111132 rfl w716 w717
theorem w720 : PW 3 7 6 63 15876 = true := PW_step 3 7 6 62 15876 rfl w719 w718
theorem w722 : PW 3 7 6 64 2268 = true := PW_step 3 7 6 63 2268 rfl w721 w720
theorem w725 : W 10 324 6 = true := W_cons 10 31 324 6 rfl rfl w723 w724
theorem w727 : W 9 324 6 = true := W_cons 9 29 324 6 rfl rfl w726 w725
theorem w729 : W 8 324 6 = true := W_cons 8 23 324 6 rfl rfl w728 w727
theorem w731 : W 7 324 6 = true := W_cons 7 19 324 6 rfl rfl w730 w729
theorem w733 : W 6 324 6 = true := W_cons 6 17 324 6 rfl rfl w732 w731
theorem w735 : W 5 324 6 = true := W_cons 5 13 324 6 rfl rfl w734 w733
theorem w737 : W 4 324 6 = true := W_cons 4 11 324 6 rfl rfl w736 w735
theorem w738 : W 3 324 6 = true := W_cons 3 7 324 6 rfl rfl w722 w737
theorem w739 : W 2 324 6 = true := W_cons 2 5 324 6 rfl rfl w715 w738
theorem w742 : PW 2 5 6 58 75937500 = true := PW_step 2 5 6 57 75937500 rfl w740 w741
theorem w744 : PW 2 5 6 59 15187500 = true := PW_step 2 5 6 58 15187500 rfl w743 w742
theorem w746 : PW 2 5 6 60 3037500 = true := PW_step 2 5 6 59 3037500 rfl w745 w744
theorem w748 : PW 2 5 6 61 607500 = true := PW_step 2 5 6 60 607500 rfl w747 w746
theorem w750 : PW 2 5 6 62 121500 = true := PW_step 2 5 6 61 121500 rfl w749 w748
theorem w752 : PW 2 5 6 63 24300 = true := PW_step 2 5 6 62 24300 rfl w751 w750
theorem w754 : PW 2 5 6 64 4860 = true := PW_step 2 5 6 63 4860 rfl w753 w752
theorem w757 : PW 3 7 6 62 333396 = true := PW_step 3 7 6 61 333396 rfl w755 w756
theorem w759 : PW 3 7 6 63 47628 = true := PW_step 3 7 6 62 47628 rfl w758 w757
theorem w761 : PW 3 7 6 64 6804 = true := PW_step 3 7 6 63 6804 rfl w760 w759
theorem w764 : W 7 972 6 = true := W_cons 7 19 972 6 rfl rfl w762 w763
theorem w766 : W 6 972 6 = true := W_cons 6 17 972 6 rfl rfl w765 w764
theorem w768 : W 5 972 6 = true := W_cons 5 13 972 6 rfl rfl w767 w766
theorem w770 : W 4 972 6 = true := W_cons 4 11 972 6 rfl rfl w769 w768
theorem w771 : W 3 972 6 = true := W_cons 3 7 972 6 rfl rfl w761 w770
theorem w772 : W 2 972 6 = true := W_cons 2 5 972 6 rfl rfl w754 w771
theorem w775 : PW 2 5 6 59 45562500 = true := PW_step 2 5 6 58 45562500 rfl w773 w774
theorem w777 : PW 2 5 6 60 9112500 = true := PW_step 2 5 6 59 9112500 rfl w776 w775
theorem w779 : PW 2 5 6 61 1822500 = true := PW_step 2 5 6 60 1822500 rfl w778 w777
theorem w781 : PW 2 5 6 62 364500 = true := PW_step 2 5 6 61 364500 rfl w780 w779
theorem w783 : PW 2 5 6 63 72900 = true := PW_step 2 5 6 62 72900 rfl w782 w781
theorem w785 : PW 2 5 6 64 14580 = true := PW_step 2 5 6 63 14580 rfl w784 w783
theorem w788 : PW 3 7 6 63 142884 = true := PW_step 3 7 6 62 142884 rfl w786 w787
theorem w790 : PW 3 7 6 64 20412 = true := PW_step 3 7 6 63 20412 rfl w789 w788
theorem w793 : W 6 2916 6 = true := W_cons 6 17 2916 6 rfl rfl w791 w792
theorem w795 : W 5 2916 6 = true := W_cons 5 13 2916 6 rfl rfl w794 w793
theorem w797 : W 4 2916 6 = true := W_cons 4 11 2916 6 rfl rfl w796 w795
theorem w798 : W 3 2916 6 = true := W_cons 3 7 2916 6 rfl rfl w790 w797
theorem w799 : W 2 2916 6 = true := W_cons 2 5 2916 6 rfl rfl w785 w798
theorem w802 : PW 2 5 6 60 27337500 = true := PW_step 2 5 6 59 27337500 rfl w800 w801
theorem w804 : PW 2 5 6 61 5467500 = true := PW_step 2 5 6 60 5467500 rfl w803 w802
theorem w806 : PW 2 5 6 62 1093500 = true := PW_step 2 5 6 61 1093500 rfl w805 w804
theorem w808 : PW 2 5 6 63 218700 = true := PW_step 2 5 6 62 218700 rfl w807 w806
theorem w810 : PW 2 5 6 64 43740 = true := PW_step 2 5 6 63 43740 rfl w809 w808
theorem w813 : PW 3 7 6 64 61236 = true := PW_step 3 7 6 63 61236 rfl w811 w812
theorem w816 : W 6 8748 6 = true := W_cons 6 17 8748 6 rfl rfl w814 w815
theorem w818 : W 5 8748 6 = true := W_cons 5 13 8748 6 rfl rfl w817 w816
theorem w820 : W 4 8748 6 = true := W_cons 4 11 8748 6 rfl rfl w819 w818
theorem w821 : W 3 8748 6 = true := W_cons 3 7 8748 6 rfl rfl w813 w820
theorem w822 : W 2 8748 6 = true := W_cons 2 5 8748 6 rfl rfl w810 w821
theorem w825 : PW 2 5 6 60 82012500 = true := PW_step 2 5 6 59 82012500 rfl w823 w824
theorem w827 : PW 2 5 6 61 16402500 = true := PW_step 2 5 6 60 16402500 rfl w826 w825
theorem w829 : PW 2 5 6 62 3280500 = true := PW_step 2 5 6 61 3280500 rfl w828 w827
theorem w831 : PW 2 5 6 63 656100 = true := PW_step 2 5 6 62 656100 rfl w830 w829
theorem w833 : PW 2 5 6 64 131220 = true := PW_step 2 5 6 63 131220 rfl w832 w831
theorem w836 : PW 3 7 6 64 183708 = true := PW_step 3 7 6 63 183708 rfl w834 w835
theorem w839 : W 5 26244 6 = true := W_cons 5 13 26244 6 rfl rfl w837 w838
theorem w841 : W 4 26244 6 = true := W_cons 4 11 26244 6 rfl rfl w840 w839
theorem w842 : W 3 26244 6 = true := W_cons 3 7 26244 6 rfl rfl w836 w841
theorem w843 : W 2 26244 6 = true := W_cons 2 5 26244 6 rfl rfl w833 w842
theorem w846 : PW 2 5 6 61 49207500 = true := PW_step 2 5 6 60 49207500 rfl w844 w845
theorem w848 : PW 2 5 6 62 9841500 = true := PW_step 2 5 6 61 9841500 rfl w847 w846
theorem w850 : PW 2 5 6 63 1968300 = true := PW_step 2 5 6 62 1968300 rfl w849 w848
theorem w852 : PW 2 5 6 64 393660 = true := PW_step 2 5 6 63 393660 rfl w851 w850
theorem w855 : W 6 78732 6 = true := W_cons 6 17 78732 6 rfl rfl w853 w854
theorem w857 : W 5 78732 6 = true := W_cons 5 13 78732 6 rfl rfl w856 w855
theorem w859 : W 4 78732 6 = true := W_cons 4 11 78732 6 rfl rfl w858 w857
theorem w861 : W 3 78732 6 = true := W_cons 3 7 78732 6 rfl rfl w860 w859
theorem w862 : W 2 78732 6 = true := W_cons 2 5 78732 6 rfl rfl w852 w861
theorem w865 : PW 2 5 6 62 29524500 = true := PW_step 2 5 6 61 29524500 rfl w863 w864
theorem w867 : PW 2 5 6 63 5904900 = true := PW_step 2 5 6 62 5904900 rfl w866 w865
theorem w869 : PW 2 5 6 64 1180980 = true := PW_step 2 5 6 63 1180980 rfl w868 w867
theorem w872 : W 19 236196 6 = true := W_cons 19 71 236196 6 rfl rfl w870 w871
theorem w874 : W 18 236196 6 = true := W_cons 18 67 236196 6 rfl rfl w873 w872
theorem w876 : W 17 236196 6 = true := W_cons 17 61 236196 6 rfl rfl w875 w874
theorem w878 : W 16 236196 6 = true := W_cons 16 59 236196 6 rfl rfl w877 w876
theorem w880 : W 15 236196 6 = true := W_cons 15 53 236196 6 rfl rfl w879 w878
theorem w882 : W 14 236196 6 = true := W_cons 14 47 236196 6 rfl rfl w881 w880
theorem w884 : W 13 236196 6 = true := W_cons 13 43 236196 6 rfl rfl w883 w882
theorem w886 : W 12 236196 6 = true := W_cons 12 41 236196 6 rfl rfl w885 w884
theorem w888 : W 11 236196 6 = true := W_cons 11 37 236196 6 rfl rfl w887 w886
theorem w890 : W 10 236196 6 = true := W_cons 10 31 236196 6 rfl rfl w889 w888
theorem w892 : W 9 236196 6 = true := W_cons 9 29 236196 6 rfl rfl w891 w890
theorem w894 : W 8 236196 6 = true := W_cons 8 23 236196 6 rfl rfl w893 w892
theorem w896 : W 7 236196 6 = true := W_cons 7 19 236196 6 rfl rfl w895 w894
theorem w898 : W 6 236196 6 = true := W_cons 6 17 236196 6 rfl rfl w897 w896
theorem w900 : W 5 236196 6 = true := W_cons 5 13 236196 6 rfl rfl w899 w898
theorem w902 : W 4 236196 6 = true := W_cons 4 11 236196 6 rfl rfl w901 w900
theorem w904 : W 3 236196 6 = true := W_cons 3 7 236196 6 rfl rfl w903 w902
theorem w905 : W 2 236196 6 = true := W_cons 2 5 236196 6 rfl rfl w869 w904
theorem w908 : PW 2 5 6 63 17714700 = true := PW_step 2 5 6 62 17714700 rfl w906 w907
theorem w910 : PW 2 5 6 64 3542940 = true := PW_step 2 5 6 63 3542940 rfl w909 w908
theorem w913 : W 6 708588 6 = true := W_cons 6 17 708588 6 rfl rfl w911 w912
theorem w915 : W 5 708588 6 = true := W_cons 5 13 708588 6 rfl rfl w914 w913
theorem w917 : W 4 708588 6 = true := W_cons 4 11 708588 6 rfl rfl w916 w915
theorem w919 : W 3 708588 6 = true := W_cons 3 7 708588 6 rfl rfl w918 w917
theorem w920 : W 2 708588 6 = true := W_cons 2 5 708588 6 rfl rfl w910 w919
theorem w923 : PW 2 5 6 63 53144100 = true := PW_step 2 5 6 62 53144100 rfl w921 w922
theorem w925 : PW 2 5 6 64 10628820 = true := PW_step 2 5 6 63 10628820 rfl w924 w923
theorem w928 : W 5 2125764 6 = true := W_cons 5 13 2125764 6 rfl rfl w926 w927
theorem w930 : W 4 2125764 6 = true := W_cons 4 11 2125764 6 rfl rfl w929 w928
theorem w932 : W 3 2125764 6 = true := W_cons 3 7 2125764 6 rfl rfl w931 w930
theorem w933 : W 2 2125764 6 = true := W_cons 2 5 2125764 6 rfl rfl w925 w932
theorem w936 : PW 2 5 6 64 31886460 = true := PW_step 2 5 6 63 31886460 rfl w934 w935
theorem w939 : W 4 6377292 6 = true := W_cons 4 11 6377292 6 rfl rfl w937 w938
theorem w941 : W 3 6377292 6 = true := W_cons 3 7 6377292 6 rfl rfl w940 w939
theorem w942 : W 2 6377292 6 = true := W_cons 2 5 6377292 6 rfl rfl w936 w941
theorem w945 : W 4 19131876 6 = true := W_cons 4 11 19131876 6 rfl rfl w943 w944
theorem w947 : W 3 19131876 6 = true := W_cons 3 7 19131876 6 rfl rfl w946 w945
theorem w949 : W 2 19131876 6 = true := W_cons 2 5 19131876 6 rfl rfl w948 w947
theorem w952 : W 3 57395628 6 = true := W_cons 3 7 57395628 6 rfl rfl w950 w951
theorem w954 : W 2 57395628 6 = true := W_cons 2 5 57395628 6 rfl rfl w953 w952
theorem w957 : W 4 172186884 6 = true := W_cons 4 11 172186884 6 rfl rfl w955 w956
theorem w959 : W 3 172186884 6 = true := W_cons 3 7 172186884 6 rfl rfl w958 w957
theorem w961 : W 2 172186884 6 = true := W_cons 2 5 172186884 6 rfl rfl w960 w959
theorem w964 : W 8 516560652 6 = true := W_cons 8 23 516560652 6 rfl rfl w962 w963
theorem w966 : W 7 516560652 6 = true := W_cons 7 19 516560652 6 rfl rfl w965 w964
theorem w968 : W 6 516560652 6 = true := W_cons 6 17 516560652 6 rfl rfl w967 w966
theorem w970 : W 5 516560652 6 = true := W_cons 5 13 516560652 6 rfl rfl w969 w968
theorem w972 : W 4 516560652 6 = true := W_cons 4 11 516560652 6 rfl rfl w971 w970
theorem w974 : W 3 516560652 6 = true := W_cons 3 7 516560652 6 rfl rfl w973 w972
theorem w976 : W 2 516560652 6 = true := W_cons 2 5 516560652 6 rfl rfl w975 w974
theorem w979 : PW 1 3 2 47 1549681956 = true := PW_step 1 3 2 46 1549681956 rfl w977 w978
theorem w980 : PW 1 3 2 48 516560652 = true := PW_step 1 3 2 47 516560652 rfl w976 w979
theorem w981 : PW 1 3 2 49 172186884 = true := PW_step 1 3 2 48 172186884 rfl w961 w980
theorem w982 : PW 1 3 2 50 57395628 = true := PW_step 1 3 2 49 57395628 rfl w954 w981
theorem w983 : PW 1 3 2 51 19131876 = true := PW_step 1 3 2 50 19131876 rfl w949 w982
theorem w984 : PW 1 3 2 52 6377292 = true := PW_step 1 3 2 51 6377292 rfl w942 w983
theorem w985 : PW 1 3 2 53 2125764 = true := PW_step 1 3 2 52 2125764 rfl w933 w984
theorem w986 : PW 1 3 2 54 708588 = true := PW_step 1 3 2 53 708588 rfl w920 w985
theorem w987 : PW 1 3 2 55 236196 = true := PW_step 1 3 2 54 236196 rfl w905 w986
theorem w988 : PW 1 3 2 56 78732 = true := PW_step 1 3 2 55 78732 rfl w862 w987
theorem w989 : PW 1 3 2 57 26244 = true := PW_step 1 3 2 56 26244 rfl w843 w988
theorem w990 : PW 1 3 2 58 8748 = true := PW_step 1 3 2 57 8748 rfl w822 w989
theorem w991 : PW 1 3 2 59 2916 = true := PW_step 1 3 2 58 2916 rfl w799 w990
theorem w992 : PW 1 3 2 60 972 = true := PW_step 1 3 2 59 972 rfl w772 w991
theorem w993 : PW 1 3 2 61 324 = true := PW_step 1 3 2 60 324 rfl w739 w992
theorem w994 : PW 1 3 2 62 108 = true := PW_step 1 3 2 61 108 rfl w700 w993
theorem w995 : PW 1 3 2 63 36 = true := PW_step 1 3 2 62 36 rfl w665 w994
theorem w996 : PW 1 3 2 64 12 = true := PW_step 1 3 2 63 12 rfl w628 w995
theorem w999 : PW 3 7 10 63 980 = true := PW_step 3 7 10 62 980 rfl w997 w998
theorem w1001 : PW 3 7 10 64 140 = true := PW_step 3 7 10 63 140 rfl w1000 w999
theorem w1004 : W 5 20 10 = true := W_cons 5 13 20 10 rfl rfl w1002 w1003
theorem w1006 : W 4 20 10 = true := W_cons 4 11 20 10 rfl rfl w1005 w1004
theorem w1007 : W 3 20 10 = true := W_cons 3 7 20 10 rfl rfl w1001 w1006
theorem w1010 : PW 3 7 10 64 700 = true := PW_step 3 7 10 63 700 rfl w1008 w1009
theorem w1013 : W 4 100 10 = true := W_cons 4 11 100 10 rfl rfl w1011 w1012
theorem w1014 : W 3 100 10 = true := W_cons 3 7 100 10 rfl rfl w1010 w1013
theorem w1017 : W 4 500 10 = true := W_cons 4 11 500 10 rfl rfl w1015 w1016
theorem w1019 : W 3 500 10 = true := W_cons 3 7 500 10 rfl rfl w1018 w1017
theorem w1022 : W 5 2500 10 = true := W_cons 5 13 2500 10 rfl rfl w1020 w1021
theorem w1024 : W 4 2500 10 = true := W_cons 4 11 2500 10 rfl rfl w1023 w1022
theorem w1026 : W 3 2500 10 = true := W_cons 3 7 2500 10 rfl rfl w1025 w1024
theorem w1029 : W 4 12500 10 = true := W_cons 4 11 12500 10 rfl rfl w1027 w1028
theorem w1031 : W 3 12500 10 = true := W_cons 3 7 12500 10 rfl rfl w1030 w1029
theorem w1034 : W 4 62500 10 = true := W_cons 4 11 62500 10 rfl rfl w1032 w1033
theorem w1036 : W 3 62500 10 = true := W_cons 3 7 62500 10 rfl rfl w1035 w1034
theorem w1039 : W 4 312500 10 = true := W_cons 4 11 312500 10 rfl rfl w1037 w1038
theorem w1041 : W 3 312500 10 = true := W_cons 3 7 312500 10 rfl rfl w1040 w1039
theorem w1044 : W 4 1562500 10 = true := W_cons 4 11 1562500 10 rfl rfl w1042 w1043
theorem w1046 : W 3 1562500 10 = true := W_cons 3 7 1562500 10 rfl rfl w1045 w1044
theorem w1049 : W 3 7812500 10 = true := W_cons 3 7 7812500 10 rfl rfl w1047 w1048
theorem w1052 : PW 2 5 2 53 976562500 = true := PW_step 2 5 2 52 976562500 rfl w1050 w1051
theorem w1054 : PW 2 5 2 54 195312500 = true := PW_step 2 5 2 53 195312500 rfl w1053 w1052
theorem w1056 : PW 2 5 2 55 39062500 = true := PW_step 2 5 2 54 39062500 rfl w1055 w1054
theorem w1057 : PW 2 5 2 56 7812500 = true := PW_step 2 5 2 55 7812500 rfl w1049 w1056
theorem w1058 : PW 2 5 2 57 1562500 = true := PW_step 2 5 2 56 1562500 rfl w1046 w1057
theorem w1059 : PW 2 5 2 58 312500 = true := PW_step 2 5 2 57 312500 rfl w1041 w1058
theorem w1060 : PW 2 5 2 59 62500 = true := PW_step 2 5 2 58 62500 rfl w1036 w1059
theorem w1061 : PW 2 5 2 60 12500 = true := PW_step 2 5 2 59 12500 rfl w1031 w1060
theorem w1062 : PW 2 5 2 61 2500 = true := PW_step 2 5 2 60 2500 rfl w1026 w1061
theorem w1063 : PW 2 5 2 62 500 = true := PW_step 2 5 2 61 500 rfl w1019 w1062
theorem w1064 : PW 2 5 2 63 100 = true := PW_step 2 5 2 62 100 rfl w1014 w1063
theorem w1065 : PW 2 5 2 64 20 = true := PW_step 2 5 2 63 20 rfl w1007 w1064
theorem w1068 : W 4 28 14 = true := W_cons 4 11 28 14 rfl rfl w1066 w1067
theorem w1071 : PW 3 7 2 56 161414428 = true := PW_step 3 7 2 55 161414428 rfl w1069 w1070
theorem w1073 : PW 3 7 2 57 23059204 = true := PW_step 3 7 2 56 23059204 rfl w1072 w1071
theorem w1075 : PW 3 7 2 58 3294172 = true := PW_step 3 7 2 57 3294172 rfl w1074 w1073
theorem w1077 : PW 3 7 2 59 470596 = true := PW_step 3 7 2 58 470596 rfl w1076 w1075
theorem w1079 : PW 3 7 2 60 67228 = true := PW_step 3 7 2 59 67228 rfl w1078 w1077
theorem w1081 : PW 3 7 2 61 9604 = true := PW_step 3 7 2 60 9604 rfl w1080 w1079
theorem w1083 : PW 3 7 2 62 1372 = true := PW_step 3 7 2 61 1372 rfl w1082 w1081
theorem w1085 : PW 3 7 2 63 196 = true := PW_step 3 7 2 62 196 rfl w1084 w1083
theorem w1086 : PW 3 7 2 64 28 = true := PW_step 3 7 2 63 28 rfl w1068 w1085
theorem w1089 : PW 4 11 2 60 644204 = true := PW_step 4 11 2 59 644204 rfl w1087 w1088
theorem w1091 : PW 4 11 2 61 58564 = true := PW_step 4 11 2 60 58564 rfl w1090 w1089
theorem w1093 : PW 4 11 2 62 5324 = true := PW_step 4 11 2 61 5324 rfl w1092 w1091
theorem w1095 : PW 4 11 2 63 484 = true := PW_step 4 11 2 62 484 rfl w1094 w1093
theorem w1097 : PW 4 11 2 64 44 = true := PW_step 4 11 2 63 44 rfl w1096 w1095
theorem w1100 : PW 5 13 2 62 8788 = true := PW_step 5 13 2 61 8788 rfl w1098 w1099
theorem w1102 : PW 5 13 2 63 676 = true := PW_step 5 13 2 62 676 rfl w1101 w1100
theorem w1104 : PW 5 13 2 64 52 = true := PW_step 5 13 2 63 52 rfl w1103 w1102
theorem w1107 : PW 6 17 2 64 68 = true := PW_step 6 17 2 63 68 rfl w1105 w1106
theorem w1110 : W 15 4 2 = true := W_cons 15 53 4 2 rfl rfl w1108 w1109
theorem w1112 : W 14 4 2 = true := W_cons 14 47 4 2 rfl rfl w1111 w1110
theorem w1114 : W 13 4 2 = true := W_cons 13 43 4 2 rfl rfl w1113 w1112
theorem w1116 : W 12 4 2 = true := W_cons 12 41 4 2 rfl rfl w1115 w1114
theorem w1118 : W 11 4 2 = true := W_cons 11 37 4 2 rfl rfl w1117 w1116
theorem w1120 : W 10 4 2 = true := W_cons 10 31 4 2 rfl rfl w1119 w1118
theorem w1122 : W 9 4 2 = true := W_cons 9 29 4 2 rfl rfl w1121 w1120
theorem w1124 : W 8 4 2 = true := W_cons 8 23 4 2 rfl rfl w1123 w1122
theorem w1126 : W 7 4 2 = true := W_cons 7 19 4 2 rfl rfl w1125 w1124
theorem w1127 : W 6 4 2 = true := W_cons 6 17 4 2 rfl rfl w1107 w1126
theorem w1128 : W 5 4 2 = true := W_cons 5 13 4 2 rfl rfl w1104 w1127
theorem w1129 : W 4 4 2 = true := W_cons 4 11 4 2 rfl rfl w1097 w1128
theorem w1130 : W 3 4 2 = true := W_cons 3 7 4 2 rfl rfl w1086 w1129
theorem w1131 : W 2 4 2 = true := W_cons 2 5 4 2 rfl rfl w1065 w1130
theorem w1132 : W 1 4 2 = true := W_cons 1 3 4 2 rfl rfl w996 w1131
theorem w1135 : PW 2 5 6 56 46875000 = true := PW_step 2 5 6 55 46875000 rfl w1133 w1134
theorem w1137 : PW 2 5 6 57 9375000 = true := PW_step 2 5 6 56 9375000 rfl w1136 w1135
theorem w1139 : PW 2 5 6 58 1875000 = true := PW_step 2 5 6 57 1875000 rfl w1138 w1137
theorem w1141 : PW 2 5 6 59 375000 = true := PW_step 2 5 6 58 375000 rfl w1140 w1139
theorem w1143 : PW 2 5 6 60 75000 = true := PW_step 2 5 6 59 75000 rfl w1142 w1141
theorem w1145 : PW 2 5 6 61 15000 = true := PW_step 2 5 6 60 15000 rfl w1144 w1143
theorem w1147 : PW 2 5 6 62 3000 = true := PW_step 2 5 6 61 3000 rfl w1146 w1145
theorem w1149 : PW 2 5 6 63 600 = true := PW_step 2 5 6 62 600 rfl w1148 w1147
theorem w1151 : PW 2 5 6 64 120 = true := PW_step 2 5 6 63 120 rfl w1150 w1149
theorem w1154 : PW 3 7 6 61 57624 = true := PW_step 3 7 6 60 57624 rfl w1152 w1153
theorem w1156 : PW 3 7 6 62 8232 = true := PW_step 3 7 6 61 8232 rfl w1155 w1154
theorem w1158 : PW 3 7 6 63 1176 = true := PW_step 3 7 6 62 1176 rfl w1157 w1156
theorem w1160 : PW 3 7 6 64 168 = true := PW_step 3 7 6 63 168 rfl w1159 w1158
theorem w1163 : W 7 24 6 = true := W_cons 7 19 24 6 rfl rfl w1161 w1162
theorem w1165 : W 6 24 6 = true := W_cons 6 17 24 6 rfl rfl w1164 w1163
theorem w1167 : W 5 24 6 = true := W_cons 5 13 24 6 rfl rfl w1166 w1165
theorem w1169 : W 4 24 6 = true := W_cons 4 11 24 6 rfl rfl w1168 w1167
theorem w1170 : W 3 24 6 = true := W_cons 3 7 24 6 rfl rfl w1160 w1169
theorem w1171 : W 2 24 6 = true := W_cons 2 5 24 6 rfl rfl w1151 w1170
theorem w1174 : PW 2 5 6 57 28125000 = true := PW_step 2 5 6 56 28125000 rfl w1172 w1173
theorem w1176 : PW 2 5 6 58 5625000 = true := PW_step 2 5 6 57 5625000 rfl w1175 w1174
theorem w1178 : PW 2 5 6 59 1125000 = true := PW_step 2 5 6 58 1125000 rfl w1177 w1176
theorem w1180 : PW 2 5 6 60 225000 = true := PW_step 2 5 6 59 225000 rfl w1179 w1178
theorem w1182 : PW 2 5 6 61 45000 = true := PW_step 2 5 6 60 45000 rfl w1181 w1180
theorem w1184 : PW 2 5 6 62 9000 = true := PW_step 2 5 6 61 9000 rfl w1183 w1182
theorem w1186 : PW 2 5 6 63 1800 = true := PW_step 2 5 6 62 1800 rfl w1185 w1184
theorem w1188 : PW 2 5 6 64 360 = true := PW_step 2 5 6 63 360 rfl w1187 w1186
theorem w1191 : PW 3 7 6 61 172872 = true := PW_step 3 7 6 60 172872 rfl w1189 w1190
theorem w1193 : PW 3 7 6 62 24696 = true := PW_step 3 7 6 61 24696 rfl w1192 w1191
theorem w1195 : PW 3 7 6 63 3528 = true := PW_step 3 7 6 62 3528 rfl w1194 w1193
theorem w1197 : PW 3 7 6 64 504 = true := PW_step 3 7 6 63 504 rfl w1196 w1195
theorem w1200 : W 6 72 6 = true := W_cons 6 17 72 6 rfl rfl w1198 w1199
theorem w1202 : W 5 72 6 = true := W_cons 5 13 72 6 rfl rfl w1201 w1200
theorem w1204 : W 4 72 6 = true := W_cons 4 11 72 6 rfl rfl w1203 w1202
theorem w1205 : W 3 72 6 = true := W_cons 3 7 72 6 rfl rfl w1197 w1204
theorem w1206 : W 2 72 6 = true := W_cons 2 5 72 6 rfl rfl w1188 w1205
theorem w1209 : PW 2 5 6 58 16875000 = true := PW_step 2 5 6 57 16875000 rfl w1207 w1208
theorem w1211 : PW 2 5 6 59 3375000 = true := PW_step 2 5 6 58 3375000 rfl w1210 w1209
theorem w1213 : PW 2 5 6 60 675000 = true := PW_step 2 5 6 59 675000 rfl w1212 w1211
theorem w1215 : PW 2 5 6 61 135000 = true := PW_step 2 5 6 60 135000 rfl w1214 w1213
theorem w1217 : PW 2 5 6 62 27000 = true := PW_step 2 5 6 61 27000 rfl w1216 w1215
theorem w1219 : PW 2 5 6 63 5400 = true := PW_step 2 5 6 62 5400 rfl w1218 w1217
theorem w1221 : PW 2 5 6 64 1080 = true := PW_step 2 5 6 63 1080 rfl w1220 w1219
theorem w1224 : PW 3 7 6 62 74088 = true := PW_step 3 7 6 61 74088 rfl w1222 w1223
theorem w1226 : PW 3 7 6 63 10584 = true := PW_step 3 7 6 62 10584 rfl w1225 w1224
theorem w1228 : PW 3 7 6 64 1512 = true := PW_step 3 7 6 63 1512 rfl w1227 w1226
theorem w1231 : W 13 216 6 = true := W_cons 13 43 216 6 rfl rfl w1229 w1230
theorem w1233 : W 12 216 6 = true := W_cons 12 41 216 6 rfl rfl w1232 w1231
theorem w1235 : W 11 216 6 = true := W_cons 11 37 216 6 rfl rfl w1234 w1233
theorem w1237 : W 10 216 6 = true := W_cons 10 31 216 6 rfl rfl w1236 w1235
theorem w1239 : W 9 216 6 = true := W_cons 9 29 216 6 rfl rfl w1238 w1237
theorem w1241 : W 8 216 6 = true := W_cons 8 23 216 6 rfl rfl w1240 w1239
theorem w1243 : W 7 216 6 = true := W_cons 7 19 216 6 rfl rfl w1242 w1241
theorem w1245 : W 6 216 6 = true := W_cons 6 17 216 6 rfl rfl w1244 w1243
theorem w1247 : W 5 216 6 = true := W_cons 5 13 216 6 rfl rfl w1246 w1245
theorem w1249 : W 4 216 6 = true := W_cons 4 11 216 6 rfl rfl w1248 w1247
theorem w1250 : W 3 216 6 = true := W_cons 3 7 216 6 rfl rfl w1228 w1249
theorem w1251 : W 2 216 6 = true := W_cons 2 5 216 6 rfl rfl w1221 w1250
theorem w1254 : PW 2 5 6 58 50625000 = true := PW_step 2 5 6 57 50625000 rfl w1252 w1253
theorem w1256 : PW 2 5 6 59 10125000 = true := PW_step 2 5 6 58 10125000 rfl w1255 w1254
theorem w1258 : PW 2 5 6 60 2025000 = true := PW_step 2 5 6 59 2025000 rfl w1257 w1256
theorem w1260 : PW 2 5 6 61 405000 = true := PW_step 2 5 6 60 405000 rfl w1259 w1258
theorem w1262 : PW 2 5 6 62 81000 = true := PW_step 2 5 6 61 81000 rfl w1261 w1260
theorem w1264 : PW 2 5 6 63 16200 = true := PW_step 2 5 6 62 16200 rfl w1263 w1262
theorem w1266 : PW 2 5 6 64 3240 = true := PW_step 2 5 6 63 3240 rfl w1265 w1264
theorem w1269 : PW 3 7 6 62 222264 = true := PW_step 3 7 6 61 222264 rfl w1267 w1268
theorem w1271 : PW 3 7 6 63 31752 = true := PW_step 3 7 6 62 31752 rfl w1270 w1269
theorem w1273 : PW 3 7 6 64 4536 = true := PW_step 3 7 6 63 4536 rfl w1272 w1271
theorem w1276 : W 8 648 6 = true := W_cons 8 23 648 6 rfl rfl w1274 w1275
theorem w1278 : W 7 648 6 = true := W_cons 7 19 648 6 rfl rfl w1277 w1276
theorem w1280 : W 6 648 6 = true := W_cons 6 17 648 6 rfl rfl w1279 w1278
theorem w1282 : W 5 648 6 = true := W_cons 5 13 648 6 rfl rfl w1281 w1280
theorem w1284 : W 4 648 6 = true := W_cons 4 11 648 6 rfl rfl w1283 w1282
theorem w1285 : W 3 648 6 = true := W_cons 3 7 648 6 rfl rfl w1273 w1284
theorem w1286 : W 2 648 6 = true := W_cons 2 5 648 6 rfl rfl w1266 w1285
theorem w1289 : PW 2 5 6 59 30375000 = true := PW_step 2 5 6 58 30375000 rfl w1287 w1288
theorem w1291 : PW 2 5 6 60 6075000 = true := PW_step 2 5 6 59 6075000 rfl w1290 w1289
theorem w1293 : PW 2 5 6 61 1215000 = true := PW_step 2 5 6 60 1215000 rfl w1292 w1291
theorem w1295 : PW 2 5 6 62 243000 = true := PW_step 2 5 6 61 243000 rfl w1294 w1293
theorem w1297 : PW 2 5 6 63 48600 = true := PW_step 2 5 6 62 48600 rfl w1296 w1295
theorem w1299 : PW 2 5 6 64 9720 = true := PW_step 2 5 6 63 9720 rfl w1298 w1297
theorem w1302 : PW 3 7 6 63 95256 = true := PW_step 3 7 6 62 95256 rfl w1300 w1301
theorem w1304 : PW 3 7 6 64 13608 = true := PW_step 3 7 6 63 13608 rfl w1303 w1302
theorem w1307 : W 6 1944 6 = true := W_cons 6 17 1944 6 rfl rfl w1305 w1306
theorem w1309 : W 5 1944 6 = true := W_cons 5 13 1944 6 rfl rfl w1308 w1307
theorem w1311 : W 4 1944 6 = true := W_cons 4 11 1944 6 rfl rfl w1310 w1309
theorem w1312 : W 3 1944 6 = true := W_cons 3 7 1944 6 rfl rfl w1304 w1311
theorem w1313 : W 2 1944 6 = true := W_cons 2 5 1944 6 rfl rfl w1299 w1312
theorem w1316 : PW 2 5 6 60 18225000 = true := PW_step 2 5 6 59 18225000 rfl w1314 w1315
theorem w1318 : PW 2 5 6 61 3645000 = true := PW_step 2 5 6 60 3645000 rfl w1317 w1316
theorem w1320 : PW 2 5 6 62 729000 = true := PW_step 2 5 6 61 729000 rfl w1319 w1318
theorem w1322 : PW 2 5 6 63 145800 = true := PW_step 2 5 6 62 145800 rfl w1321 w1320
theorem w1324 : PW 2 5 6 64 29160 = true := PW_step 2 5 6 63 29160 rfl w1323 w1322
theorem w1327 : PW 3 7 6 63 285768 = true := PW_step 3 7 6 62 285768 rfl w1325 w1326
theorem w1329 : PW 3 7 6 64 40824 = true := PW_step 3 7 6 63 40824 rfl w1328 w1327
theorem w1332 : W 6 5832 6 = true := W_cons 6 17 5832 6 rfl rfl w1330 w1331
theorem w1334 : W 5 5832 6 = true := W_cons 5 13 5832 6 rfl rfl w1333 w1332
theorem w1336 : W 4 5832 6 = true := W_cons 4 11 5832 6 rfl rfl w1335 w1334
theorem w1337 : W 3 5832 6 = true := W_cons 3 7 5832 6 rfl rfl w1329 w1336
theorem w1338 : W 2 5832 6 = true := W_cons 2 5 5832 6 rfl rfl w1324 w1337
theorem w1341 : PW 2 5 6 60 54675000 = true := PW_step 2 5 6 59 54675000 rfl w1339 w1340
theorem w1343 : PW 2 5 6 61 10935000 = true := PW_step 2 5 6 60 10935000 rfl w1342 w1341
theorem w1345 : PW 2 5 6 62 2187000 = true := PW_step 2 5 6 61 2187000 rfl w1344 w1343
theorem w1347 : PW 2 5 6 63 437400 = true := PW_step 2 5 6 62 437400 rfl w1346 w1345
theorem w1349 : PW 2 5 6 64 87480 = true := PW_step 2 5 6 63 87480 rfl w1348 w1347
theorem w1352 : PW 3 7 6 64 122472 = true := PW_step 3 7 6 63 122472 rfl w1350 w1351
theorem w1355 : W 6 17496 6 = true := W_cons 6 17 17496 6 rfl rfl w1353 w1354
theorem w1357 : W 5 17496 6 = true := W_cons 5 13 17496 6 rfl rfl w1356 w1355
theorem w1359 : W 4 17496 6 = true := W_cons 4 11 17496 6 rfl rfl w1358 w1357
theorem w1360 : W 3 17496 6 = true := W_cons 3 7 17496 6 rfl rfl w1352 w1359
theorem w1361 : W 2 17496 6 = true := W_cons 2 5 17496 6 rfl rfl w1349 w1360
theorem w1364 : PW 2 5 6 61 32805000 = true := PW_step 2 5 6 60 32805000 rfl w1362 w1363
theorem w1366 : PW 2 5 6 62 6561000 = true := PW_step 2 5 6 61 6561000 rfl w1365 w1364
theorem w1368 : PW 2 5 6 63 1312200 = true := PW_step 2 5 6 62 1312200 rfl w1367 w1366
theorem w1370 : PW 2 5 6 64 262440 = true := PW_step 2 5 6 63 262440 rfl w1369 w1368
theorem w1373 : PW 3 7 6 64 367416 = true := PW_step 3 7 6 63 367416 rfl w1371 w1372
theorem w1376 : W 6 52488 6 = true := W_cons 6 17 52488 6 rfl rfl w1374 w1375
theorem w1378 : W 5 52488 6 = true := W_cons 5 13 52488 6 rfl rfl w1377 w1376
theorem w1380 : W 4 52488 6 = true := W_cons 4 11 52488 6 rfl rfl w1379 w1378
theorem w1381 : W 3 52488 6 = true := W_cons 3 7 52488 6 rfl rfl w1373 w1380
theorem w1382 : W 2 52488 6 = true := W_cons 2 5 52488 6 rfl rfl w1370 w1381
theorem w1385 : PW 2 5 6 62 19683000 = true := PW_step 2 5 6 61 19683000 rfl w1383 w1384
theorem w1387 : PW 2 5 6 63 3936600 = true := PW_step 2 5 6 62 3936600 rfl w1386 w1385
theorem w1389 : PW 2 5 6 64 787320 = true := PW_step 2 5 6 63 787320 rfl w1388 w1387
theorem w1392 : W 8 157464 6 = true := W_cons 8 23 157464 6 rfl rfl w1390 w1391
theorem w1394 : W 7 157464 6 = true := W_cons 7 19 157464 6 rfl rfl w1393 w1392
theorem w1396 : W 6 157464 6 = true := W_cons 6 17 157464 6 rfl rfl w1395 w1394
theorem w1398 : W 5 157464 6 = true := W_cons 5 13 157464 6 rfl rfl w1397 w1396
theorem w1400 : W 4 157464 6 = true := W_cons 4 11 157464 6 rfl rfl w1399 w1398
theorem w1402 : W 3 157464 6 = true := W_cons 3 7 157464 6 rfl rfl w1401 w1400
theorem w1403 : W 2 157464 6 = true := W_cons 2 5 157464 6 rfl rfl w1389 w1402
theorem w1406 : PW 2 5 6 62 59049000 = true := PW_step 2 5 6 61 59049000 rfl w1404 w1405
theorem w1408 : PW 2 5 6 63 11809800 = true := PW_step 2 5 6 62 11809800 rfl w1407 w1406
theorem w1410 : PW 2 5 6 64 2361960 = true := PW_step 2 5 6 63 2361960 rfl w1409 w1408
theorem w1413 : W 8 472392 6 = true := W_cons 8 23 472392 6 rfl rfl w1411 w1412
theorem w1415 : W 7 472392 6 = true := W_cons 7 19 472392 6 rfl rfl w1414 w1413
theorem w1417 : W 6 472392 6 = true := W_cons 6 17 472392 6 rfl rfl w1416 w1415
theorem w1419 : W 5 472392 6 = true := W_cons 5 13 472392 6 rfl rfl w1418 w1417
theorem w1421 : W 4 472392 6 = true := W_cons 4 11 472392 6 rfl rfl w1420 w1419
theorem w1423 : W 3 472392 6 = true := W_cons 3 7 472392 6 rfl rfl w1422 w1421
theorem w1424 : W 2 472392 6 = true := W_cons 2 5 472392 6 rfl rfl w1410 w1423
theorem w1427 : PW 2 5 6 63 35429400 = true := PW_step 2 5 6 62 35429400 rfl w1425 w1426
theorem w1429 : PW 2 5 6 64 7085880 = true := PW_step 2 5 6 63 7085880 rfl w1428 w1427
theorem w1432 : W 5 1417176 6 = true := W_cons 5 13 1417176 6 rfl rfl w1430 w1431
theorem w1434 : W 4 1417176 6 = true := W_cons 4 11 1417176 6 rfl rfl w1433 w1432
theorem w1436 : W 3 1417176 6 = true := W_cons 3 7 1417176 6 rfl rfl w1435 w1434
theorem w1437 : W 2 1417176 6 = true := W_cons 2 5 1417176 6 rfl rfl w1429 w1436
theorem w1440 : PW 2 5 6 64 21257640 = true := PW_step 2 5 6 63 21257640 rfl w1438 w1439
theorem w1443 : W 5 4251528 6 = true := W_cons 5 13 4251528 6 rfl rfl w1441 w1442
theorem w1445 : W 4 4251528 6 = true := W_cons 4 11 4251528 6 rfl rfl w1444 w1443
theorem w1447 : W 3 4251528 6 = true := W_cons 3 7 4251528 6 rfl rfl w1446 w1445
theorem w1448 : W 2 4251528 6 = true := W_cons 2 5 4251528 6 rfl rfl w1440 w1447
theorem w1451 : PW 2 5 6 64 63772920 = true := PW_step 2 5 6 63 63772920 rfl w1449 w1450
theorem w1454 : W 4 12754584 6 = true := W_cons 4 11 12754584 6 rfl rfl w1452 w1453
theorem w1456 : W 3 12754584 6 = true := W_cons 3 7 12754584 6 rfl rfl w1455 w1454
theorem w1457 : W 2 12754584 6 = true := W_cons 2 5 12754584 6 rfl rfl w1451 w1456
theorem w1460 : W 4 38263752 6 = true := W_cons 4 11 38263752 6 rfl rfl w1458 w1459
theorem w1462 : W 3 38263752 6 = true := W_cons 3 7 38263752 6 rfl rfl w1461 w1460
theorem w1464 : W 2 38263752 6 = true := W_cons 2 5 38263752 6 rfl rfl w1463 w1462
theorem w1467 : W 3 114791256 6 = true := W_cons 3 7 114791256 6 rfl rfl w1465 w1466
theorem w1469 : W 2 114791256 6 = true := W_cons 2 5 114791256 6 rfl rfl w1468 w1467
theorem w1472 : W 7 344373768 6 = true := W_cons 7 19 344373768 6 rfl rfl w1470 w1471
theorem w1474 : W 6 344373768 6 = true := W_cons 6 17 344373768 6 rfl rfl w1473 w1472
theorem w1476 : W 5 344373768 6 = true := W_cons 5 13 344373768 6 rfl rfl w1475 w1474
theorem w1478 : W 4 344373768 6 = true := W_cons 4 11 344373768 6 rfl rfl w1477 w1476
theorem w1480 : W 3 344373768 6 = true := W_cons 3 7 344373768 6 rfl rfl w1479 w1478
theorem w1482 : W 2 344373768 6 = true := W_cons 2 5 344373768 6 rfl rfl w1481 w1480
theorem w1485 : W 2 1033121304 6 = true := W_cons 2 5 1033121304 6 rfl rfl w1483 w1484
theorem w1487 : PW 1 3 2 48 1033121304 = true := PW_step 1 3 2 47 1033121304 rfl w1485 w1486
theorem w1488 : PW 1 3 2 49 344373768 = true := PW_step 1 3 2 48 344373768 rfl w1482 w1487
theorem w1489 : PW 1 3 2 50 114791256 = true := PW_step 1 3 2 49 114791256 rfl w1469 w1488
theorem w1490 : PW 1 3 2 51 38263752 = true := PW_step 1 3 2 50 38263752 rfl w1464 w1489
theorem w1491 : PW 1 3 2 52 12754584 = true := PW_step 1 3 2 51 12754584 rfl w1457 w1490
theorem w1492 : PW 1 3 2 53 4251528 = true := PW_step 1 3 2 52 4251528 rfl w1448 w1491
theorem w1493 : PW 1 3 2 54 1417176 = true := PW_step 1 3 2 53 1417176 rfl w1437 w1492
theorem w1494 : PW 1 3 2 55 472392 = true := PW_step 1 3 2 54 472392 rfl w1424 w1493
theorem w1495 : PW 1 3 2 56 157464 = true := PW_step 1 3 2 55 157464 rfl w1403 w1494
theorem w1496 : PW 1 3 2 57 52488 = true := PW_step 1 3 2 56 52488 rfl w1382 w1495
theorem w1497 : PW 1 3 2 58 17496 = true := PW_step 1 3 2 57 17496 rfl w1361 w1496
theorem w1498 : PW 1 3 2 59 5832 = true := PW_step 1 3 2 58 5832 rfl w1338 w1497
theorem w1499 : PW 1 3 2 60 1944 = true := PW_step 1 3 2 59 1944 rfl w1313 w1498
theorem w1500 : PW 1 3 2 61 648 = true := PW_step 1 3 2 60 648 rfl w1286 w1499
theorem w1501 : PW 1 3 2 62 216 = true := PW_step 1 3 2 61 216 rfl w1251 w1500
theorem w1502 : PW 1 3 2 63 72 = true := PW_step 1 3 2 62 72 rfl w1206 w1501
theorem w1503 : PW 1 3 2 64 24 = true := PW_step 1 3 2 63 24 rfl w1171 w1502
theorem w1506 : PW 3 7 10 64 280 = true := PW_step 3 7 10 63 280 rfl w1504 w1505
theorem w1509 : W 5 40 10 = true := W_cons 5 13 40 10 rfl rfl w1507 w1508
theorem w1511 : W 4 40 10 = true := W_cons 4 11 40 10 rfl rfl w1510 w1509
theorem w1512 : W 3 40 10 = true := W_cons 3 7 40 10 rfl rfl w1506 w1511
theorem w1515 : W 4 200 10 = true := W_cons 4 11 200 10 rfl rfl w1513 w1514
theorem w1517 : W 3 200 10 = true := W_cons 3 7 200 10 rfl rfl w1516 w1515
theorem w1520 : W 6 1000 10 = true := W_cons 6 17 1000 10 rfl rfl w1518 w1519
theorem w1522 : W 5 1000 10 = true := W_cons 5 13 1000 10 rfl rfl w1521 w1520
theorem w1524 : W 4 1000 10 = true := W_cons 4 11 1000 10 rfl rfl w1523 w1522
theorem w1526 : W 3 1000 10 = true := W_cons 3 7 1000 10 rfl rfl w1525 w1524
theorem w1529 : W 4 5000 10 = true := W_cons 4 11 5000 10 rfl rfl w1527 w1528
theorem w1531 : W 3 5000 10 = true := W_cons 3 7 5000 10 rfl rfl w1530 w1529
theorem w1534 : W 4 25000 10 = true := W_cons 4 11 25000 10 rfl rfl w1532 w1533
theorem w1536 : W 3 25000 10 = true := W_cons 3 7 25000 10 rfl rfl w1535 w1534
theorem w1539 : W 3 125000 10 = true := W_cons 3 7 125000 10 rfl rfl w1537 w1538
theorem w1542 : W 5 625000 10 = true := W_cons 5 13 625000 10 rfl rfl w1540 w1541
theorem w1544 : W 4 625000 10 = true := W_cons 4 11 625000 10 rfl rfl w1543 w1542
theorem w1546 : W 3 625000 10 = true := W_cons 3 7 625000 10 rfl rfl w1545 w1544
theorem w1549 : W 3 3125000 10 = true := W_cons 3 7 3125000 10 rfl rfl w1547 w1548
theorem w1552 : W 3 15625000 10 = true := W_cons 3 7 15625000 10 rfl rfl w1550 w1551
theorem w1555 : PW 2 5 2 54 390625000 = true := PW_step 2 5 2 53 390625000 rfl w1553 w1554
theorem w1557 : PW 2 5 2 55 78125000 = true := PW_step 2 5 2 54 78125000 rfl w1556 w1555
theorem w1558 : PW 2 5 2 56 15625000 = true := PW_step 2 5 2 55 15625000 rfl w1552 w1557
theorem w1559 : PW 2 5 2 57 3125000 = true := PW_step 2 5 2 56 3125000 rfl w1549 w1558
theorem w1560 : PW 2 5 2 58 625000 = true := PW_step 2 5 2 57 625000 rfl w1546 w1559
theorem w1561 : PW 2 5 2 59 125000 = true := PW_step 2 5 2 58 125000 rfl w1539 w1560
theorem w1562 : PW 2 5 2 60 25000 = true := PW_step 2 5 2 59 25000 rfl w1536 w1561
theorem w1563 : PW 2 5 2 61 5000 = true := PW_step 2 5 2 60 5000 rfl w1531 w1562
theorem w1564 : PW 2 5 2 62 1000 = true := PW_step 2 5 2 61 1000 rfl w1526 w1563
theorem w1565 : PW 2 5 2 63 200 = true := PW_step 2 5 2 62 200 rfl w1517 w1564
theorem w1566 : PW 2 5 2 64 40 = true := PW_step 2 5 2 63 40 rfl w1512 w1565
theorem w1569 : W 4 56 14 = true := W_cons 4 11 56 14 rfl rfl w1567 w1568
theorem w1572 : W 4 2744 14 = true := W_cons 4 11 2744 14 rfl rfl w1570 w1571
theorem w1575 : PW 3 7 2 57 46118408 = true := PW_step 3 7 2 56 46118408 rfl w1573 w1574
theorem w1577 : PW 3 7 2 58 6588344 = true := PW_step 3 7 2 57 6588344 rfl w1576 w1575
theorem w1579 : PW 3 7 2 59 941192 = true := PW_step 3 7 2 58 941192 rfl w1578 w1577
theorem w1581 : PW 3 7 2 60 134456 = true := PW_step 3 7 2 59 134456 rfl w1580 w1579
theorem w1583 : PW 3 7 2 61 19208 = true := PW_step 3 7 2 60 19208 rfl w1582 w1581
theorem w1584 : PW 3 7 2 62 2744 = true := PW_step 3 7 2 61 2744 rfl w1572 w1583
theorem w1586 : PW 3 7 2 63 392 = true := PW_step 3 7 2 62 392 rfl w1585 w1584
theorem w1587 : PW 3 7 2 64 56 = true := PW_step 3 7 2 63 56 rfl w1569 w1586
theorem w1590 : PW 4 11 2 60 1288408 = true := PW_step 4 11 2 59 1288408 rfl w1588 w1589
theorem w1592 : PW 4 11 2 61 117128 = true := PW_step 4 11 2 60 117128 rfl w1591 w1590
theorem w1594 : PW 4 11 2 62 10648 = true := PW_step 4 11 2 61 10648 rfl w1593 w1592
theorem w1596 : PW 4 11 2 63 968 = true := PW_step 4 11 2 62 968 rfl w1595 w1594
theorem w1598 : PW 4 11 2 64 88 = true := PW_step 4 11 2 63 88 rfl w1597 w1596
theorem w1601 : PW 5 13 2 62 17576 = true := PW_step 5 13 2 61 17576 rfl w1599 w1600
theorem w1603 : PW 5 13 2 63 1352 = true := PW_step 5 13 2 62 1352 rfl w1602 w1601
theorem w1605 : PW 5 13 2 64 104 = true := PW_step 5 13 2 63 104 rfl w1604 w1603
theorem w1608 : PW 6 17 2 63 2312 = true := PW_step 6 17 2 62 2312 rfl w1606 w1607
theorem w1610 : PW 6 17 2 64 136 = true := PW_step 6 17 2 63 136 rfl w1609 w1608
theorem w1613 : W 384 8 2 = true := W_cons 384 2659 8 2 rfl rfl w1611 w1612
theorem w1615 : W 383 8 2 = true := W_cons 383 2657 8 2 rfl rfl w1614 w1613
theorem w1617 : W 382 8 2 = true := W_cons 382 2647 8 2 rfl rfl w1616 w1615
theorem w1619 : W 381 8 2 = true := W_cons 381 2633 8 2 rfl rfl w1618 w1617
theorem w1621 : W 380 8 2 = true := W_cons 380 2621 8 2 rfl rfl w1620 w1619
theorem w1623 : W 379 8 2 = true := W_cons 379 2617 8 2 rfl rfl w1622 w1621
theorem w1625 : W 378 8 2 = true := W_cons 378 2609 8 2 rfl rfl w1624 w1623
theorem w1627 : W 377 8 2 = true := W_cons 377 2593 8 2 rfl rfl w1626 w1625
theorem w1629 : W 376 8 2 = true := W_cons 376 2591 8 2 rfl rfl w1628 w1627
theorem w1631 : W 375 8 2 = true := W_cons 375 2579 8 2 rfl rfl w1630 w1629
theorem w1633 : W 374 8 2 = true := W_cons 374 2557 8 2 rfl rfl w1632 w1631
theorem w1635 : W 373 8 2 = true := W_cons 373 2551 8 2 rfl rfl w1634 w1633
theorem w1637 : W 372 8 2 = true := W_cons 372 2549 8 2 rfl rfl w1636 w1635
theorem w1639 : W 371 8 2 = true := W_cons 371 2543 8 2 rfl rfl w1638 w1637
theorem w1641 : W 370 8 2 = true := W_cons 370 2539 8 2 rfl rfl w1640 w1639
theorem w1643 : W 369 8 2 = true := W_cons 369 2531 8 2 rfl rfl w1642 w1641
theorem w1645 : W 368 8 2 = true := W_cons 368 2521 8 2 rfl rfl w1644 w1643
theorem w1647 : W 367 8 2 = true := W_cons 367 2503 8 2 rfl rfl w1646 w1645
theorem w1649 : W 366 8 2 = true := W_cons 366 2477 8 2 rfl rfl w1648 w1647
theorem w1651 : W 365 8 2 = true := W_cons 365 2473 8 2 rfl rfl w1650 w1649
theorem w1653 : W 364 8 2 = true := W_cons 364 2467 8 2 rfl rfl w1652 w1651
theorem w1655 : W 363 8 2 = true := W_cons 363 2459 8 2 rfl rfl w1654 w1653
theorem w1657 : W 362 8 2 = true := W_cons 362 2447 8 2 rfl rfl w1656 w1655
theorem w1659 : W 361 8 2 = true := W_cons 361 2441 8 2 rfl rfl w1658 w1657
theorem w1661 : W 360 8 2 = true := W_cons 360 2437 8 2 rfl rfl w1660 w1659
theorem w1663 : W 359 8 2 = true := W_cons 359 2423 8 2 rfl rfl w1662 w1661
theorem w1665 : W 358 8 2 = true := W_cons 358 2417 8 2 rfl rfl w1664 w1663
theorem w1667 : W 357 8 2 = true := W_cons 357 2411 8 2 rfl rfl w1666 w1665
theorem w1669 : W 356 8 2 = true := W_cons 356 2399 8 2 rfl rfl w1668 w1667
theorem w1671 : W 355 8 2 = true := W_cons 355 2393 8 2 rfl rfl w1670 w1669
theorem w1673 : W 354 8 2 = true := W_cons 354 2389 8 2 rfl rfl w1672 w1671
theorem w1675 : W 353 8 2 = true := W_cons 353 2383 8 2 rfl rfl w1674 w1673
theorem w1677 : W 352 8 2 = true := W_cons 352 2381 8 2 rfl rfl w1676 w1675
theorem w1679 : W 351 8 2 = true := W_cons 351 2377 8 2 rfl rfl w1678 w1677
theorem w1681 : W 350 8 2 = true := W_cons 350 2371 8 2 rfl rfl w1680 w1679
theorem w1683 : W 349 8 2 = true := W_cons 349 2357 8 2 rfl rfl w1682 w1681
theorem w1685 : W 348 8 2 = true := W_cons 348 2351 8 2 rfl rfl w1684 w1683
theorem w1687 : W 347 8 2 = true := W_cons 347 2347 8 2 rfl rfl w1686 w1685
theorem w1689 : W 346 8 2 = true := W_cons 346 2341 8 2 rfl rfl w1688 w1687
theorem w1691 : W 345 8 2 = true := W_cons 345 2339 8 2 rfl rfl w1690 w1689
theorem w1693 : W 344 8 2 = true := W_cons 344 2333 8 2 rfl rfl w1692 w1691
theorem w1695 : W 343 8 2 = true := W_cons 343 2311 8 2 rfl rfl w1694 w1693
theorem w1697 : W 342 8 2 = true := W_cons 342 2309 8 2 rfl rfl w1696 w1695
theorem w1699 : W 341 8 2 = true := W_cons 341 2297 8 2 rfl rfl w1698 w1697
theorem w1701 : W 340 8 2 = true := W_cons 340 2293 8 2 rfl rfl w1700 w1699
theorem w1703 : W 339 8 2 = true := W_cons 339 2287 8 2 rfl rfl w1702 w1701
theorem w1705 : W 338 8 2 = true := W_cons 338 2281 8 2 rfl rfl w1704 w1703
theorem w1707 : W 337 8 2 = true := W_cons 337 2273 8 2 rfl rfl w1706 w1705
theorem w1709 : W 336 8 2 = true := W_cons 336 2269 8 2 rfl rfl w1708 w1707
theorem w1711 : W 335 8 2 = true := W_cons 335 2267 8 2 rfl rfl w1710 w1709
theorem w1713 : W 334 8 2 = true := W_cons 334 2251 8 2 rfl rfl w1712 w1711
theorem w1715 : W 333 8 2 = true := W_cons 333 2243 8 2 rfl rfl w1714 w1713
theorem w1717 : W 332 8 2 = true := W_cons 332 2239 8 2 rfl rfl w1716 w1715
theorem w1719 : W 331 8 2 = true := W_cons 331 2237 8 2 rfl rfl w1718 w1717
theorem w1721 : W 330 8 2 = true := W_cons 330 2221 8 2 rfl rfl w1720 w1719
theorem w1723 : W 329 8 2 = true := W_cons 329 2213 8 2 rfl rfl w1722 w1721
theorem w1725 : W 328 8 2 = true := W_cons 328 2207 8 2 rfl rfl w1724 w1723
theorem w1727 : W 327 8 2 = true := W_cons 327 2203 8 2 rfl rfl w1726 w1725
theorem w1729 : W 326 8 2 = true := W_cons 326 2179 8 2 rfl rfl w1728 w1727
theorem w1731 : W 325 8 2 = true := W_cons 325 2161 8 2 rfl rfl w1730 w1729
theorem w1733 : W 324 8 2 = true := W_cons 324 2153 8 2 rfl rfl w1732 w1731
theorem w1735 : W 323 8 2 = true := W_cons 323 2143 8 2 rfl rfl w1734 w1733
theorem w1737 : W 322 8 2 = true := W_cons 322 2141 8 2 rfl rfl w1736 w1735
theorem w1739 : W 321 8 2 = true := W_cons 321 2137 8 2 rfl rfl w1738 w1737
theorem w1741 : W 320 8 2 = true := W_cons 320 2131 8 2 rfl rfl w1740 w1739
theorem w1743 : W 319 8 2 = true := W_cons 319 2129 8 2 rfl rfl w1742 w1741
theorem w1745 : W 318 8 2 = true := W_cons 318 2113 8 2 rfl rfl w1744 w1743
theorem w1747 : W 317 8 2 = true := W_cons 317 2111 8 2 rfl rfl w1746 w1745
theorem w1749 : W 316 8 2 = true := W_cons 316 2099 8 2 rfl rfl w1748 w1747
theorem w1751 : W 315 8 2 = true := W_cons 315 2089 8 2 rfl rfl w1750 w1749
theorem w1753 : W 314 8 2 = true := W_cons 314 2087 8 2 rfl rfl w1752 w1751
theorem w1755 : W 313 8 2 = true := W_cons 313 2083 8 2 rfl rfl w1754 w1753
theorem w1757 : W 312 8 2 = true := W_cons 312 2081 8 2 rfl rfl w1756 w1755
theorem w1759 : W 311 8 2 = true := W_cons 311 2069 8 2 rfl rfl w1758 w1757
theorem w1761 : W 310 8 2 = true := W_cons 310 2063 8 2 rfl rfl w1760 w1759
theorem w1763 : W 309 8 2 = true := W_cons 309 2053 8 2 rfl rfl w1762 w1761
theorem w1765 : W 308 8 2 = true := W_cons 308 2039 8 2 rfl rfl w1764 w1763
theorem w1767 : W 307 8 2 = true := W_cons 307 2029 8 2 rfl rfl w1766 w1765
theorem w1769 : W 306 8 2 = true := W_cons 306 2027 8 2 rfl rfl w1768 w1767
theorem w1771 : W 305 8 2 = true := W_cons 305 2017 8 2 rfl rfl w1770 w1769
theorem w1773 : W 304 8 2 = true := W_cons 304 2011 8 2 rfl rfl w1772 w1771
theorem w1775 : W 303 8 2 = true := W_cons 303 2003 8 2 rfl rfl w1774 w1773
theorem w1777 : W 302 8 2 = true := W_cons 302 1999 8 2 rfl rfl w1776 w1775
theorem w1779 : W 301 8 2 = true := W_cons 301 1997 8 2 rfl rfl w1778 w1777
theorem w1781 : W 300 8 2 = true := W_cons 300 1993 8 2 rfl rfl w1780 w1779
theorem w1783 : W 299 8 2 = true := W_cons 299 1987 8 2 rfl rfl w1782 w1781
theorem w1785 : W 298 8 2 = true := W_cons 298 1979 8 2 rfl rfl w1784 w1783
theorem w1787 : W 297 8 2 = true := W_cons 297 1973 8 2 rfl rfl w1786 w1785
theorem w1789 : W 296 8 2 = true := W_cons 296 1951 8 2 rfl rfl w1788 w1787
theorem w1791 : W 295 8 2 = true := W_cons 295 1949 8 2 rfl rfl w1790 w1789
theorem w1793 : W 294 8 2 = true := W_cons 294 1933 8 2 rfl rfl w1792 w1791
theorem w1795 : W 293 8 2 = true := W_cons 293 1931 8 2 rfl rfl w1794 w1793
theorem w1797 : W 292 8 2 = true := W_cons 292 1913 8 2 rfl rfl w1796 w1795
theorem w1799 : W 291 8 2 = true := W_cons 291 1907 8 2 rfl rfl w1798 w1797
theorem w1801 : W 290 8 2 = true := W_cons 290 1901 8 2 rfl rfl w1800 w1799
theorem w1803 : W 289 8 2 = true := W_cons 289 1889 8 2 rfl rfl w1802 w1801
theorem w1805 : W 288 8 2 = true := W_cons 288 1879 8 2 rfl rfl w1804 w1803
theorem w1807 : W 287 8 2 = true := W_cons 287 1877 8 2 rfl rfl w1806 w1805
theorem w1809 : W 286 8 2 = true := W_cons 286 1873 8 2 rfl rfl w1808 w1807
theorem w1811 : W 285 8 2 = true := W_cons 285 1871 8 2 rfl rfl w1810 w1809
theorem w1813 : W 284 8 2 = true := W_cons 284 1867 8 2 rfl rfl w1812 w1811
theorem w1815 : W 283 8 2 = true := W_cons 283 1861 8 2 rfl rfl w1814 w1813
theorem w1817 : W 282 8 2 = true := W_cons 282 1847 8 2 rfl rfl w1816 w1815
theorem w1819 : W 281 8 2 = true := W_cons 281 1831 8 2 rfl rfl w1818 w1817
theorem w1821 : W 280 8 2 = true := W_cons 280 1823 8 2 rfl rfl w1820 w1819
theorem w1823 : W 279 8 2 = true := W_cons 279 1811 8 2 rfl rfl w1822 w1821
theorem w1825 : W 278 8 2 = true := W_cons 278 1801 8 2 rfl rfl w1824 w1823
theorem w1827 : W 277 8 2 = true := W_cons 277 1789 8 2 rfl rfl w1826 w1825
theorem w1829 : W 276 8 2 = true := W_cons 276 1787 8 2 rfl rfl w1828 w1827
theorem w1831 : W 275 8 2 = true := W_cons 275 1783 8 2 rfl rfl w1830 w1829
theorem w1833 : W 274 8 2 = true := W_cons 274 1777 8 2 rfl rfl w1832 w1831
theorem w1835 : W 273 8 2 = true := W_cons 273 1759 8 2 rfl rfl w1834 w1833
theorem w1837 : W 272 8 2 = true := W_cons 272 1753 8 2 rfl rfl w1836 w1835
theorem w1839 : W 271 8 2 = true := W_cons 271 1747 8 2 rfl rfl w1838 w1837
theorem w1841 : W 270 8 2 = true := W_cons 270 1741 8 2 rfl rfl w1840 w1839
theorem w1843 : W 269 8 2 = true := W_cons 269 1733 8 2 rfl rfl w1842 w1841
theorem w1845 : W 268 8 2 = true := W_cons 268 1723 8 2 rfl rfl w1844 w1843
theorem w1847 : W 267 8 2 = true := W_cons 267 1721 8 2 rfl rfl w1846 w1845
theorem w1849 : W 266 8 2 = true := W_cons 266 1709 8 2 rfl rfl w1848 w1847
theorem w1851 : W 265 8 2 = true := W_cons 265 1699 8 2 rfl rfl w1850 w1849
theorem w1853 : W 264 8 2 = true := W_cons 264 1697 8 2 rfl rfl w1852 w1851
theorem w1855 : W 263 8 2 = true := W_cons 263 1693 8 2 rfl rfl w1854 w1853
theorem w1857 : W 262 8 2 = true := W_cons 262 1669 8 2 rfl rfl w1856 w1855
theorem w1859 : W 261 8 2 = true := W_cons 261 1667 8 2 rfl rfl w1858 w1857
theorem w1861 : W 260 8 2 = true := W_cons 260 1663 8 2 rfl rfl w1860 w1859
theorem w1863 : W 259 8 2 = true := W_cons 259 1657 8 2 rfl rfl w1862 w1861
theorem w1865 : W 258 8 2 = true := W_cons 258 1637 8 2 rfl rfl w1864 w1863
theorem w1867 : W 257 8 2 = true := W_cons 257 1627 8 2 rfl rfl w1866 w1865
theorem w1869 : W 256 8 2 = true := W_cons 256 1621 8 2 rfl rfl w1868 w1867
theorem w1871 : W 255 8 2 = true := W_cons 255 1619 8 2 rfl rfl w1870 w1869
theorem w1873 : W 254 8 2 = true := W_cons 254 1613 8 2 rfl rfl w1872 w1871
theorem w1875 : W 253 8 2 = true := W_cons 253 1609 8 2 rfl rfl w1874 w1873
theorem w1877 : W 252 8 2 = true := W_cons 252 1607 8 2 rfl rfl w1876 w1875
theorem w1879 : W 251 8 2 = true := W_cons 251 1601 8 2 rfl rfl w1878 w1877
theorem w1881 : W 250 8 2 = true := W_cons 250 1597 8 2 rfl rfl w1880 w1879
theorem w1883 : W 249 8 2 = true := W_cons 249 1583 8 2 rfl rfl w1882 w1881
theorem w1885 : W 248 8 2 = true := W_cons 248 1579 8 2 rfl rfl w1884 w1883
theorem w1887 : W 247 8 2 = true := W_cons 247 1571 8 2 rfl rfl w1886 w1885
theorem w1889 : W 246 8 2 = true := W_cons 246 1567 8 2 rfl rfl w1888 w1887
theorem w1891 : W 245 8 2 = true := W_cons 245 1559 8 2 rfl rfl w1890 w1889
theorem w1893 : W 244 8 2 = true := W_cons 244 1553 8 2 rfl rfl w1892 w1891
theorem w1895 : W 243 8 2 = true := W_cons 243 1549 8 2 rfl rfl w1894 w1893
theorem w1897 : W 242 8 2 = true := W_cons 242 1543 8 2 rfl rfl w1896 w1895
theorem w1899 : W 241 8 2 = true := W_cons 241 1531 8 2 rfl rfl w1898 w1897
theorem w1901 : W 240 8 2 = true := W_cons 240 1523 8 2 rfl rfl w1900 w1899
theorem w1903 : W 239 8 2 = true := W_cons 239 1511 8 2 rfl rfl w1902 w1901
theorem w1905 : W 238 8 2 = true := W_cons 238 1499 8 2 rfl rfl w1904 w1903
theorem w1907 : W 237 8 2 = true := W_cons 237 1493 8 2 rfl rfl w1906 w1905
theorem w1909 : W 236 8 2 = true := W_cons 236 1489 8 2 rfl rfl w1908 w1907
theorem w1911 : W 235 8 2 = true := W_cons 235 1487 8 2 rfl rfl w1910 w1909
theorem w1913 : W 234 8 2 = true := W_cons 234 1483 8 2 rfl rfl w1912 w1911
theorem w1915 : W 233 8 2 = true := W_cons 233 1481 8 2 rfl rfl w1914 w1913
theorem w1917 : W 232 8 2 = true := W_cons 232 1471 8 2 rfl rfl w1916 w1915
theorem w1919 : W 231 8 2 = true := W_cons 231 1459 8 2 rfl rfl w1918 w1917
theorem w1921 : W 230 8 2 = true := W_cons 230 1453 8 2 rfl rfl w1920 w1919
theorem w1923 : W 229 8 2 = true := W_cons 229 1451 8 2 rfl rfl w1922 w1921
theorem w1925 : W 228 8 2 = true := W_cons 228 1447 8 2 rfl rfl w1924 w1923
theorem w1927 : W 227 8 2 = true := W_cons 227 1439 8 2 rfl rfl w1926 w1925
theorem w1929 : W 226 8 2 = true := W_cons 226 1433 8 2 rfl rfl w1928 w1927
theorem w1931 : W 225 8 2 = true := W_cons 225 1429 8 2 rfl rfl w1930 w1929
theorem w1933 : W 224 8 2 = true := W_cons 224 1427 8 2 rfl rfl w1932 w1931
theorem w1935 : W 223 8 2 = true := W_cons 223 1423 8 2 rfl rfl w1934 w1933
theorem w1937 : W 222 8 2 = true := W_cons 222 1409 8 2 rfl rfl w1936 w1935
theorem w1939 : W 221 8 2 = true := W_cons 221 1399 8 2 rfl rfl w1938 w1937
theorem w1941 : W 220 8 2 = true := W_cons 220 1381 8 2 rfl rfl w1940 w1939
theorem w1943 : W 219 8 2 = true := W_cons 219 1373 8 2 rfl rfl w1942 w1941
theorem w1945 : W 218 8 2 = true := W_cons 218 1367 8 2 rfl rfl w1944 w1943
theorem w1947 : W 217 8 2 = true := W_cons 217 1361 8 2 rfl rfl w1946 w1945
theorem w1949 : W 216 8 2 = true := W_cons 216 1327 8 2 rfl rfl w1948 w1947
theorem w1951 : W 215 8 2 = true := W_cons 215 1321 8 2 rfl rfl w1950 w1949
theorem w1953 : W 214 8 2 = true := W_cons 214 1319 8 2 rfl rfl w1952 w1951
theorem w1955 : W 213 8 2 = true := W_cons 213 1307 8 2 rfl rfl w1954 w1953
theorem w1957 : W 212 8 2 = true := W_cons 212 1303 8 2 rfl rfl w1956 w1955
theorem w1959 : W 211 8 2 = true := W_cons 211 1301 8 2 rfl rfl w1958 w1957
theorem w1961 : W 210 8 2 = true := W_cons 210 1297 8 2 rfl rfl w1960 w1959
theorem w1963 : W 209 8 2 = true := W_cons 209 1291 8 2 rfl rfl w1962 w1961
theorem w1965 : W 208 8 2 = true := W_cons 208 1289 8 2 rfl rfl w1964 w1963
theorem w1967 : W 207 8 2 = true := W_cons 207 1283 8 2 rfl rfl w1966 w1965
theorem w1969 : W 206 8 2 = true := W_cons 206 1279 8 2 rfl rfl w1968 w1967
theorem w1971 : W 205 8 2 = true := W_cons 205 1277 8 2 rfl rfl w1970 w1969
theorem w1973 : W 204 8 2 = true := W_cons 204 1259 8 2 rfl rfl w1972 w1971
theorem w1975 : W 203 8 2 = true := W_cons 203 1249 8 2 rfl rfl w1974 w1973
theorem w1977 : W 202 8 2 = true := W_cons 202 1237 8 2 rfl rfl w1976 w1975
theorem w1979 : W 201 8 2 = true := W_cons 201 1231 8 2 rfl rfl w1978 w1977
theorem w1981 : W 200 8 2 = true := W_cons 200 1229 8 2 rfl rfl w1980 w1979
theorem w1983 : W 199 8 2 = true := W_cons 199 1223 8 2 rfl rfl w1982 w1981
theorem w1985 : W 198 8 2 = true := W_cons 198 1217 8 2 rfl rfl w1984 w1983
theorem w1987 : W 197 8 2 = true := W_cons 197 1213 8 2 rfl rfl w1986 w1985
theorem w1989 : W 196 8 2 = true := W_cons 196 1201 8 2 rfl rfl w1988 w1987
theorem w1991 : W 195 8 2 = true := W_cons 195 1193 8 2 rfl rfl w1990 w1989
theorem w1993 : W 194 8 2 = true := W_cons 194 1187 8 2 rfl rfl w1992 w1991
theorem w1995 : W 193 8 2 = true := W_cons 193 1181 8 2 rfl rfl w1994 w1993
theorem w1997 : W 192 8 2 = true := W_cons 192 1171 8 2 rfl rfl w1996 w1995
theorem w1999 : W 191 8 2 = true := W_cons 191 1163 8 2 rfl rfl w1998 w1997
theorem w2001 : W 190 8 2 = true := W_cons 190 1153 8 2 rfl rfl w2000 w1999
theorem w2003 : W 189 8 2 = true := W_cons 189 1151 8 2 rfl rfl w2002 w2001
theorem w2005 : W 188 8 2 = true := W_cons 188 1129 8 2 rfl rfl w2004 w2003
theorem w2007 : W 187 8 2 = true := W_cons 187 1123 8 2 rfl rfl w2006 w2005
theorem w2009 : W 186 8 2 = true := W_cons 186 1117 8 2 rfl rfl w2008 w2007
theorem w2011 : W 185 8 2 = true := W_cons 185 1109 8 2 rfl rfl w2010 w2009
theorem w2013 : W 184 8 2 = true := W_cons 184 1103 8 2 rfl rfl w2012 w2011
theorem w2015 : W 183 8 2 = true := W_cons 183 1097 8 2 rfl rfl w2014 w2013
theorem w2017 : W 182 8 2 = true := W_cons 182 1093 8 2 rfl rfl w2016 w2015
theorem w2019 : W 181 8 2 = true := W_cons 181 1091 8 2 rfl rfl w2018 w2017
theorem w2021 : W 180 8 2 = true := W_cons 180 1087 8 2 rfl rfl w2020 w2019
theorem w2023 : W 179 8 2 = true := W_cons 179 1069 8 2 rfl rfl w2022 w2021
theorem w2025 : W 178 8 2 = true := W_cons 178 1063 8 2 rfl rfl w2024 w2023
theorem w2027 : W 177 8 2 = true := W_cons 177 1061 8 2 rfl rfl w2026 w2025
theorem w2029 : W 176 8 2 = true := W_cons 176 1051 8 2 rfl rfl w2028 w2027
theorem w2031 : W 175 8 2 = true := W_cons 175 1049 8 2 rfl rfl w2030 w2029
theorem w2033 : W 174 8 2 = true := W_cons 174 1039 8 2 rfl rfl w2032 w2031
theorem w2035 : W 173 8 2 = true := W_cons 173 1033 8 2 rfl rfl w2034 w2033
theorem w2037 : W 172 8 2 = true := W_cons 172 1031 8 2 rfl rfl w2036 w2035
theorem w2039 : W 171 8 2 = true := W_cons 171 1021 8 2 rfl rfl w2038 w2037
theorem w2041 : W 170 8 2 = true := W_cons 170 1019 8 2 rfl rfl w2040 w2039
theorem w2043 : W 169 8 2 = true := W_cons 169 1013 8 2 rfl rfl w2042 w2041
theorem w2045 : W 168 8 2 = true := W_cons 168 1009 8 2 rfl rfl w2044 w2043
theorem w2047 : W 167 8 2 = true := W_cons 167 997 8 2 rfl rfl w2046 w2045
theorem w2049 : W 166 8 2 = true := W_cons 166 991 8 2 rfl rfl w2048 w2047
theorem w2051 : W 165 8 2 = true := W_cons 165 983 8 2 rfl rfl w2050 w2049
theorem w2053 : W 164 8 2 = true := W_cons 164 977 8 2 rfl rfl w2052 w2051
theorem w2055 : W 163 8 2 = true := W_cons 163 971 8 2 rfl rfl w2054 w2053
theorem w2057 : W 162 8 2 = true := W_cons 162 967 8 2 rfl rfl w2056 w2055
theorem w2059 : W 161 8 2 = true := W_cons 161 953 8 2 rfl rfl w2058 w2057
theorem w2061 : W 160 8 2 = true := W_cons 160 947 8 2 rfl rfl w2060 w2059
theorem w2063 : W 159 8 2 = true := W_cons 159 941 8 2 rfl rfl w2062 w2061
theorem w2065 : W 158 8 2 = true := W_cons 158 937 8 2 rfl rfl w2064 w2063
theorem w2067 : W 157 8 2 = true := W_cons 157 929 8 2 rfl rfl w2066 w2065
theorem w2069 : W 156 8 2 = true := W_cons 156 919 8 2 rfl rfl w2068 w2067
theorem w2071 : W 155 8 2 = true := W_cons 155 911 8 2 rfl rfl w2070 w2069
theorem w2073 : W 154 8 2 = true := W_cons 154 907 8 2 rfl rfl w2072 w2071
theorem w2075 : W 153 8 2 = true := W_cons 153 887 8 2 rfl rfl w2074 w2073
theorem w2077 : W 152 8 2 = true := W_cons 152 883 8 2 rfl rfl w2076 w2075
theorem w2079 : W 151 8 2 = true := W_cons 151 881 8 2 rfl rfl w2078 w2077
theorem w2081 : W 150 8 2 = true := W_cons 150 877 8 2 rfl rfl w2080 w2079
theorem w2083 : W 149 8 2 = true := W_cons 149 863 8 2 rfl rfl w2082 w2081
theorem w2085 : W 148 8 2 = true := W_cons 148 859 8 2 rfl rfl w2084 w2083
theorem w2087 : W 147 8 2 = true := W_cons 147 857 8 2 rfl rfl w2086 w2085
theorem w2089 : W 146 8 2 = true := W_cons 146 853 8 2 rfl rfl w2088 w2087
theorem w2091 : W 145 8 2 = true := W_cons 145 839 8 2 rfl rfl w2090 w2089
theorem w2093 : W 144 8 2 = true := W_cons 144 829 8 2 rfl rfl w2092 w2091
theorem w2095 : W 143 8 2 = true := W_cons 143 827 8 2 rfl rfl w2094 w2093
theorem w2097 : W 142 8 2 = true := W_cons 142 823 8 2 rfl rfl w2096 w2095
theorem w2099 : W 141 8 2 = true := W_cons 141 821 8 2 rfl rfl w2098 w2097
theorem w2101 : W 140 8 2 = true := W_cons 140 811 8 2 rfl rfl w2100 w2099
theorem w2103 : W 139 8 2 = true := W_cons 139 809 8 2 rfl rfl w2102 w2101
theorem w2105 : W 138 8 2 = true := W_cons 138 797 8 2 rfl rfl w2104 w2103
theorem w2107 : W 137 8 2 = true := W_cons 137 787 8 2 rfl rfl w2106 w2105
theorem w2109 : W 136 8 2 = true := W_cons 136 773 8 2 rfl rfl w2108 w2107
theorem w2111 : W 135 8 2 = true := W_cons 135 769 8 2 rfl rfl w2110 w2109
theorem w2113 : W 134 8 2 = true := W_cons 134 761 8 2 rfl rfl w2112 w2111
theorem w2115 : W 133 8 2 = true := W_cons 133 757 8 2 rfl rfl w2114 w2113
theorem w2117 : W 132 8 2 = true := W_cons 132 751 8 2 rfl rfl w2116 w2115
theorem w2119 : W 131 8 2 = true := W_cons 131 743 8 2 rfl rfl w2118 w2117
theorem w2121 : W 130 8 2 = true := W_cons 130 739 8 2 rfl rfl w2120 w2119
theorem w2123 : W 129 8 2 = true := W_cons 129 733 8 2 rfl rfl w2122 w2121
theorem w2125 : W 128 8 2 = true := W_cons 128 727 8 2 rfl rfl w2124 w2123
theorem w2127 : W 127 8 2 = true := W_cons 127 719 8 2 rfl rfl w2126 w2125
theorem w2129 : W 126 8 2 = true := W_cons 126 709 8 2 rfl rfl w2128 w2127
theorem w2131 : W 125 8 2 = true := W_cons 125 701 8 2 rfl rfl w2130 w2129
theorem w2133 : W 124 8 2 = true := W_cons 124 691 8 2 rfl rfl w2132 w2131
theorem w2135 : W 123 8 2 = true := W_cons 123 683 8 2 rfl rfl w2134 w2133
theorem w2137 : W 122 8 2 = true := W_cons 122 677 8 2 rfl rfl w2136 w2135
theorem w2139 : W 121 8 2 = true := W_cons 121 673 8 2 rfl rfl w2138 w2137
theorem w2141 : W 120 8 2 = true := W_cons 120 661 8 2 rfl rfl w2140 w2139
theorem w2143 : W 119 8 2 = true := W_cons 119 659 8 2 rfl rfl w2142 w2141
theorem w2145 : W 118 8 2 = true := W_cons 118 653 8 2 rfl rfl w2144 w2143
theorem w2147 : W 117 8 2 = true := W_cons 117 647 8 2 rfl rfl w2146 w2145
theorem w2149 : W 116 8 2 = true := W_cons 116 643 8 2 rfl rfl w2148 w2147
theorem w2151 : W 115 8 2 = true := W_cons 115 641 8 2 rfl rfl w2150 w2149
theorem w2153 : W 114 8 2 = true := W_cons 114 631 8 2 rfl rfl w2152 w2151
theorem w2155 : W 113 8 2 = true := W_cons 113 619 8 2 rfl rfl w2154 w2153
theorem w2157 : W 112 8 2 = true := W_cons 112 617 8 2 rfl rfl w2156 w2155
theorem w2159 : W 111 8 2 = true := W_cons 111 613 8 2 rfl rfl w2158 w2157
theorem w2161 : W 110 8 2 = true := W_cons 110 607 8 2 rfl rfl w2160 w2159
theorem w2163 : W 109 8 2 = true := W_cons 109 601 8 2 rfl rfl w2162 w2161
theorem w2165 : W 108 8 2 = true := W_cons 108 599 8 2 rfl rfl w2164 w2163
theorem w2167 : W 107 8 2 = true := W_cons 107 593 8 2 rfl rfl w2166 w2165
theorem w2169 : W 106 8 2 = true := W_cons 106 587 8 2 rfl rfl w2168 w2167
theorem w2171 : W 105 8 2 = true := W_cons 105 577 8 2 rfl rfl w2170 w2169
theorem w2173 : W 104 8 2 = true := W_cons 104 571 8 2 rfl rfl w2172 w2171
theorem w2175 : W 103 8 2 = true := W_cons 103 569 8 2 rfl rfl w2174 w2173
theorem w2177 : W 102 8 2 = true := W_cons 102 563 8 2 rfl rfl w2176 w2175
theorem w2179 : W 101 8 2 = true := W_cons 101 557 8 2 rfl rfl w2178 w2177
theorem w2181 : W 100 8 2 = true := W_cons 100 547 8 2 rfl rfl w2180 w2179
theorem w2183 : W 99 8 2 = true := W_cons 99 541 8 2 rfl rfl w2182 w2181
theorem w2185 : W 98 8 2 = true := W_cons 98 523 8 2 rfl rfl w2184 w2183
theorem w2187 : W 97 8 2 = true := W_cons 97 521 8 2 rfl rfl w2186 w2185
theorem w2189 : W 96 8 2 = true := W_cons 96 509 8 2 rfl rfl w2188 w2187
theorem w2191 : W 95 8 2 = true := W_cons 95 503 8 2 rfl rfl w2190 w2189
theorem w2193 : W 94 8 2 = true := W_cons 94 499 8 2 rfl rfl w2192 w2191
theorem w2195 : W 93 8 2 = true := W_cons 93 491 8 2 rfl rfl w2194 w2193
theorem w2197 : W 92 8 2 = true := W_cons 92 487 8 2 rfl rfl w2196 w2195
theorem w2199 : W 91 8 2 = true := W_cons 91 479 8 2 rfl rfl w2198 w2197
theorem w2201 : W 90 8 2 = true := W_cons 90 467 8 2 rfl rfl w2200 w2199
theorem w2203 : W 89 8 2 = true := W_cons 89 463 8 2 rfl rfl w2202 w2201
theorem w2205 : W 88 8 2 = true := W_cons 88 461 8 2 rfl rfl w2204 w2203
theorem w2207 : W 87 8 2 = true := W_cons 87 457 8 2 rfl rfl w2206 w2205
theorem w2209 : W 86 8 2 = true := W_cons 86 449 8 2 rfl rfl w2208 w2207
theorem w2211 : W 85 8 2 = true := W_cons 85 443 8 2 rfl rfl w2210 w2209
theorem w2213 : W 84 8 2 = true := W_cons 84 439 8 2 rfl rfl w2212 w2211
theorem w2215 : W 83 8 2 = true := W_cons 83 433 8 2 rfl rfl w2214 w2213
theorem w2217 : W 82 8 2 = true := W_cons 82 431 8 2 rfl rfl w2216 w2215
theorem w2219 : W 81 8 2 = true := W_cons 81 421 8 2 rfl rfl w2218 w2217
theorem w2221 : W 80 8 2 = true := W_cons 80 419 8 2 rfl rfl w2220 w2219
theorem w2223 : W 79 8 2 = true := W_cons 79 409 8 2 rfl rfl w2222 w2221
theorem w2225 : W 78 8 2 = true := W_cons 78 401 8 2 rfl rfl w2224 w2223
theorem w2227 : W 77 8 2 = true := W_cons 77 397 8 2 rfl rfl w2226 w2225
theorem w2229 : W 76 8 2 = true := W_cons 76 389 8 2 rfl rfl w2228 w2227
theorem w2231 : W 75 8 2 = true := W_cons 75 383 8 2 rfl rfl w2230 w2229
theorem w2233 : W 74 8 2 = true := W_cons 74 379 8 2 rfl rfl w2232 w2231
theorem w2235 : W 73 8 2 = true := W_cons 73 373 8 2 rfl rfl w2234 w2233
theorem w2237 : W 72 8 2 = true := W_cons 72 367 8 2 rfl rfl w2236 w2235
theorem w2239 : W 71 8 2 = true := W_cons 71 359 8 2 rfl rfl w2238 w2237
theorem w2241 : W 70 8 2 = true := W_cons 70 353 8 2 rfl rfl w2240 w2239
theorem w2243 : W 69 8 2 = true := W_cons 69 349 8 2 rfl rfl w2242 w2241
theorem w2245 : W 68 8 2 = true := W_cons 68 347 8 2 rfl rfl w2244 w2243
theorem w2247 : W 67 8 2 = true := W_cons 67 337 8 2 rfl rfl w2246 w2245
theorem w2249 : W 66 8 2 = true := W_cons 66 331 8 2 rfl rfl w2248 w2247
theorem w2251 : W 65 8 2 = true := W_cons 65 317 8 2 rfl rfl w2250 w2249
theorem w2253 : W 64 8 2 = true := W_cons 64 313 8 2 rfl rfl w2252 w2251
theorem w2255 : W 63 8 2 = true := W_cons 63 311 8 2 rfl rfl w2254 w2253
theorem w2257 : W 62 8 2 = true := W_cons 62 307 8 2 rfl rfl w2256 w2255
theorem w2259 : W 61 8 2 = true := W_cons 61 293 8 2 rfl rfl w2258 w2257
theorem w2261 : W 60 8 2 = true := W_cons 60 283 8 2 rfl rfl w2260 w2259
theorem w2263 : W 59 8 2 = true := W_cons 59 281 8 2 rfl rfl w2262 w2261
theorem w2265 : W 58 8 2 = true := W_cons 58 277 8 2 rfl rfl w2264 w2263
theorem w2267 : W 57 8 2 = true := W_cons 57 271 8 2 rfl rfl w2266 w2265
theorem w2269 : W 56 8 2 = true := W_cons 56 269 8 2 rfl rfl w2268 w2267
theorem w2271 : W 55 8 2 = true := W_cons 55 263 8 2 rfl rfl w2270 w2269
theorem w2273 : W 54 8 2 = true := W_cons 54 257 8 2 rfl rfl w2272 w2271
theorem w2275 : W 53 8 2 = true := W_cons 53 251 8 2 rfl rfl w2274 w2273
theorem w2277 : W 52 8 2 = true := W_cons 52 241 8 2 rfl rfl w2276 w2275
theorem w2279 : W 51 8 2 = true := W_cons 51 239 8 2 rfl rfl w2278 w2277
theorem w2281 : W 50 8 2 = true := W_cons 50 233 8 2 rfl rfl w2280 w2279
theorem w2283 : W 49 8 2 = true := W_cons 49 229 8 2 rfl rfl w2282 w2281
theorem w2285 : W 48 8 2 = true := W_cons 48 227 8 2 rfl rfl w2284 w2283
theorem w2287 : W 47 8 2 = true := W_cons 47 223 8 2 rfl rfl w2286 w2285
theorem w2289 : W 46 8 2 = true := W_cons 46 211 8 2 rfl rfl w2288 w2287
theorem w2291 : W 45 8 2 = true := W_cons 45 199 8 2 rfl rfl w2290 w2289
theorem w2293 : W 44 8 2 = true := W_cons 44 197 8 2 rfl rfl w2292 w2291
theorem w2295 : W 43 8 2 = true := W_cons 43 193 8 2 rfl rfl w2294 w2293
theorem w2297 : W 42 8 2 = true := W_cons 42 191 8 2 rfl rfl w2296 w2295
theorem w2299 : W 41 8 2 = true := W_cons 41 181 8 2 rfl rfl w2298 w2297
theorem w2301 : W 40 8 2 = true := W_cons 40 179 8 2 rfl rfl w2300 w2299
theorem w2303 : W 39 8 2 = true := W_cons 39 173 8 2 rfl rfl w2302 w2301
theorem w2305 : W 38 8 2 = true := W_cons 38 167 8 2 rfl rfl w2304 w2303
theorem w2307 : W 37 8 2 = true := W_cons 37 163 8 2 rfl rfl w2306 w2305
theorem w2309 : W 36 8 2 = true := W_cons 36 157 8 2 rfl rfl w2308 w2307
theorem w2311 : W 35 8 2 = true := W_cons 35 151 8 2 rfl rfl w2310 w2309
theorem w2313 : W 34 8 2 = true := W_cons 34 149 8 2 rfl rfl w2312 w2311
theorem w2315 : W 33 8 2 = true := W_cons 33 139 8 2 rfl rfl w2314 w2313
theorem w2317 : W 32 8 2 = true := W_cons 32 137 8 2 rfl rfl w2316 w2315
theorem w2319 : W 31 8 2 = true := W_cons 31 131 8 2 rfl rfl w2318 w2317
theorem w2321 : W 30 8 2 = true := W_cons 30 127 8 2 rfl rfl w2320 w2319
theorem w2323 : W 29 8 2 = true := W_cons 29 113 8 2 rfl rfl w2322 w2321
theorem w2325 : W 28 8 2 = true := W_cons 28 109 8 2 rfl rfl w2324 w2323
theorem w2327 : W 27 8 2 = true := W_cons 27 107 8 2 rfl rfl w2326 w2325
theorem w2329 : W 26 8 2 = true := W_cons 26 103 8 2 rfl rfl w2328 w2327
theorem w2331 : W 25 8 2 = true := W_cons 25 101 8 2 rfl rfl w2330 w2329
theorem w2333 : W 24 8 2 = true := W_cons 24 97 8 2 rfl rfl w2332 w2331
theorem w2335 : W 23 8 2 = true := W_cons 23 89 8 2 rfl rfl w2334 w2333
theorem w2337 : W 22 8 2 = true := W_cons 22 83 8 2 rfl rfl w2336 w2335
theorem w2339 : W 21 8 2 = true := W_cons 21 79 8 2 rfl rfl w2338 w2337
theorem w2341 : W 20 8 2 = true := W_cons 20 73 8 2 rfl rfl w2340 w2339
theorem w2343 : W 19 8 2 = true := W_cons 19 71 8 2 rfl rfl w2342 w2341
theorem w2345 : W 18 8 2 = true := W_cons 18 67 8 2 rfl rfl w2344 w2343
theorem w2347 : W 17 8 2 = true := W_cons 17 61 8 2 rfl rfl w2346 w2345
theorem w2349 : W 16 8 2 = true := W_cons 16 59 8 2 rfl rfl w2348 w2347
theorem w2351 : W 15 8 2 = true := W_cons 15 53 8 2 rfl rfl w2350 w2349
theorem w2353 : W 14 8 2 = true := W_cons 14 47 8 2 rfl rfl w2352 w2351
theorem w2355 : W 13 8 2 = true := W_cons 13 43 8 2 rfl rfl w2354 w2353
theorem w2357 : W 12 8 2 = true := W_cons 12 41 8 2 rfl rfl w2356 w2355
theorem w2359 : W 11 8 2 = true := W_cons 11 37 8 2 rfl rfl w2358 w2357
theorem w2361 : W 10 8 2 = true := W_cons 10 31 8 2 rfl rfl w2360 w2359
theorem w2363 : W 9 8 2 = true := W_cons 9 29 8 2 rfl rfl w2362 w2361
theorem w2365 : W 8 8 2 = true := W_cons 8 23 8 2 rfl rfl w2364 w2363
theorem w2367 : W 7 8 2 = true := W_cons 7 19 8 2 rfl rfl w2366 w2365
theorem w2368 : W 6 8 2 = true := W_cons 6 17 8 2 rfl rfl w1610 w2367
theorem w2369 : W 5 8 2 = true := W_cons 5 13 8 2 rfl rfl w1605 w2368
theorem w2370 : W 4 8 2 = true := W_cons 4 11 8 2 rfl rfl w1598 w2369
theorem w2371 : W 3 8 2 = true := W_cons 3 7 8 2 rfl rfl w1587 w2370
theorem w2372 : W 2 8 2 = true := W_cons 2 5 8 2 rfl rfl w1566 w2371
theorem w2373 : W 1 8 2 = true := W_cons 1 3 8 2 rfl rfl w1503 w2372
theorem w2376 : PW 2 5 6 56 93750000 = true := PW_step 2 5 6 55 93750000 rfl w2374 w2375
theorem w2378 : PW 2 5 6 57 18750000 = true := PW_step 2 5 6 56 18750000 rfl w2377 w2376
theorem w2380 : PW 2 5 6 58 3750000 = true := PW_step 2 5 6 57 3750000 rfl w2379 w2378
theorem w2382 : PW 2 5 6 59 750000 = true := PW_step 2 5 6 58 750000 rfl w2381 w2380
theorem w2384 : PW 2 5 6 60 150000 = true := PW_step 2 5 6 59 150000 rfl w2383 w2382
theorem w2386 : PW 2 5 6 61 30000 = true := PW_step 2 5 6 60 30000 rfl w2385 w2384
theorem w2388 : PW 2 5 6 62 6000 = true := PW_step 2 5 6 61 6000 rfl w2387 w2386
theorem w2390 : PW 2 5 6 63 1200 = true := PW_step 2 5 6 62 1200 rfl w2389 w2388
theorem w2392 : PW 2 5 6 64 240 = true := PW_step 2 5 6 63 240 rfl w2391 w2390
theorem w2395 : PW 3 7 6 61 115248 = true := PW_step 3 7 6 60 115248 rfl w2393 w2394
theorem w2397 : PW 3 7 6 62 16464 = true := PW_step 3 7 6 61 16464 rfl w2396 w2395
theorem w2399 : PW 3 7 6 63 2352 = true := PW_step 3 7 6 62 2352 rfl w2398 w2397
theorem w2401 : PW 3 7 6 64 336 = true := PW_step 3 7 6 63 336 rfl w2400 w2399
theorem w2404 : W 6 48 6 = true := W_cons 6 17 48 6 rfl rfl w2402 w2403
theorem w2406 : W 5 48 6 = true := W_cons 5 13 48 6 rfl rfl w2405 w2404
theorem w2408 : W 4 48 6 = true := W_cons 4 11 48 6 rfl rfl w2407 w2406
theorem w2409 : W 3 48 6 = true := W_cons 3 7 48 6 rfl rfl w2401 w2408
theorem w2410 : W 2 48 6 = true := W_cons 2 5 48 6 rfl rfl w2392 w2409
theorem w2413 : PW 2 5 6 57 56250000 = true := PW_step 2 5 6 56 56250000 rfl w2411 w2412
theorem w2415 : PW 2 5 6 58 11250000 = true := PW_step 2 5 6 57 11250000 rfl w2414 w2413
theorem w2417 : PW 2 5 6 59 2250000 = true := PW_step 2 5 6 58 2250000 rfl w2416 w2415
theorem w2419 : PW 2 5 6 60 450000 = true := PW_step 2 5 6 59 450000 rfl w2418 w2417
theorem w2421 : PW 2 5 6 61 90000 = true := PW_step 2 5 6 60 90000 rfl w2420 w2419
theorem w2423 : PW 2 5 6 62 18000 = true := PW_step 2 5 6 61 18000 rfl w2422 w2421
theorem w2425 : PW 2 5 6 63 3600 = true := PW_step 2 5 6 62 3600 rfl w2424 w2423
theorem w2427 : PW 2 5 6 64 720 = true := PW_step 2 5 6 63 720 rfl w2426 w2425
theorem w2430 : PW 3 7 6 61 345744 = true := PW_step 3 7 6 60 345744 rfl w2428 w2429
theorem w2432 : PW 3 7 6 62 49392 = true := PW_step 3 7 6 61 49392 rfl w2431 w2430
theorem w2434 : PW 3 7 6 63 7056 = true := PW_step 3 7 6 62 7056 rfl w2433 w2432
theorem w2436 : PW 3 7 6 64 1008 = true := PW_step 3 7 6 63 1008 rfl w2435 w2434
theorem w2439 : W 27 144 6 = true := W_cons 27 107 144 6 rfl rfl w2437 w2438
theorem w2441 : W 26 144 6 = true := W_cons 26 103 144 6 rfl rfl w2440 w2439
theorem w2443 : W 25 144 6 = true := W_cons 25 101 144 6 rfl rfl w2442 w2441
theorem w2445 : W 24 144 6 = true := W_cons 24 97 144 6 rfl rfl w2444 w2443
theorem w2447 : W 23 144 6 = true := W_cons 23 89 144 6 rfl rfl w2446 w2445
theorem w2449 : W 22 144 6 = true := W_cons 22 83 144 6 rfl rfl w2448 w2447
theorem w2451 : W 21 144 6 = true := W_cons 21 79 144 6 rfl rfl w2450 w2449
theorem w2453 : W 20 144 6 = true := W_cons 20 73 144 6 rfl rfl w2452 w2451
theorem w2455 : W 19 144 6 = true := W_cons 19 71 144 6 rfl rfl w2454 w2453
theorem w2457 : W 18 144 6 = true := W_cons 18 67 144 6 rfl rfl w2456 w2455
theorem w2459 : W 17 144 6 = true := W_cons 17 61 144 6 rfl rfl w2458 w2457
theorem w2461 : W 16 144 6 = true := W_cons 16 59 144 6 rfl rfl w2460 w2459
theorem w2463 : W 15 144 6 = true := W_cons 15 53 144 6 rfl rfl w2462 w2461
theorem w2465 : W 14 144 6 = true := W_cons 14 47 144 6 rfl rfl w2464 w2463
theorem w2467 : W 13 144 6 = true := W_cons 13 43 144 6 rfl rfl w2466 w2465
theorem w2469 : W 12 144 6 = true := W_cons 12 41 144 6 rfl rfl w2468 w2467
theorem w2471 : W 11 144 6 = true := W_cons 11 37 144 6 rfl rfl w2470 w2469
theorem w2473 : W 10 144 6 = true := W_cons 10 31 144 6 rfl rfl w2472 w2471
theorem w2475 : W 9 144 6 = true := W_cons 9 29 144 6 rfl rfl w2474 w2473
theorem w2477 : W 8 144 6 = true := W_cons 8 23 144 6 rfl rfl w2476 w2475
theorem w2479 : W 7 144 6 = true := W_cons 7 19 144 6 rfl rfl w2478 w2477
theorem w2481 : W 6 144 6 = true := W_cons 6 17 144 6 rfl rfl w2480 w2479
theorem w2483 : W 5 144 6 = true := W_cons 5 13 144 6 rfl rfl w2482 w2481
theorem w2485 : W 4 144 6 = true := W_cons 4 11 144 6 rfl rfl w2484 w2483
theorem w2486 : W 3 144 6 = true := W_cons 3 7 144 6 rfl rfl w2436 w2485
theorem w2487 : W 2 144 6 = true := W_cons 2 5 144 6 rfl rfl w2427 w2486
theorem w2490 : PW 2 5 6 58 33750000 = true := PW_step 2 5 6 57 33750000 rfl w2488 w2489
theorem w2492 : PW 2 5 6 59 6750000 = true := PW_step 2 5 6 58 6750000 rfl w2491 w2490
theorem w2494 : PW 2 5 6 60 1350000 = true := PW_step 2 5 6 59 1350000 rfl w2493 w2492
theorem w2496 : PW 2 5 6 61 270000 = true := PW_step 2 5 6 60 270000 rfl w2495 w2494
theorem w2498 : PW 2 5 6 62 54000 = true := PW_step 2 5 6 61 54000 rfl w2497 w2496
theorem w2500 : PW 2 5 6 63 10800 = true := PW_step 2 5 6 62 10800 rfl w2499 w2498
theorem w2502 : PW 2 5 6 64 2160 = true := PW_step 2 5 6 63 2160 rfl w2501 w2500
theorem w2505 : PW 3 7 6 62 148176 = true := PW_step 3 7 6 61 148176 rfl w2503 w2504
theorem w2507 : PW 3 7 6 63 21168 = true := PW_step 3 7 6 62 21168 rfl w2506 w2505
theorem w2509 : PW 3 7 6 64 3024 = true := PW_step 3 7 6 63 3024 rfl w2508 w2507
theorem w2512 : W 9 432 6 = true := W_cons 9 29 432 6 rfl rfl w2510 w2511
theorem w2514 : W 8 432 6 = true := W_cons 8 23 432 6 rfl rfl w2513 w2512
theorem w2516 : W 7 432 6 = true := W_cons 7 19 432 6 rfl rfl w2515 w2514
theorem w2518 : W 6 432 6 = true := W_cons 6 17 432 6 rfl rfl w2517 w2516
theorem w2520 : W 5 432 6 = true := W_cons 5 13 432 6 rfl rfl w2519 w2518
theorem w2522 : W 4 432 6 = true := W_cons 4 11 432 6 rfl rfl w2521 w2520
theorem w2523 : W 3 432 6 = true := W_cons 3 7 432 6 rfl rfl w2509 w2522
theorem w2524 : W 2 432 6 = true := W_cons 2 5 432 6 rfl rfl w2502 w2523
theorem w2527 : PW 2 5 6 59 20250000 = true := PW_step 2 5 6 58 20250000 rfl w2525 w2526
theorem w2529 : PW 2 5 6 60 4050000 = true := PW_step 2 5 6 59 4050000 rfl w2528 w2527
theorem w2531 : PW 2 5 6 61 810000 = true := PW_step 2 5 6 60 810000 rfl w2530 w2529
theorem w2533 : PW 2 5 6 62 162000 = true := PW_step 2 5 6 61 162000 rfl w2532 w2531
theorem w2535 : PW 2 5 6 63 32400 = true := PW_step 2 5 6 62 32400 rfl w2534 w2533
theorem w2537 : PW 2 5 6 64 6480 = true := PW_step 2 5 6 63 6480 rfl w2536 w2535
theorem w2540 : PW 3 7 6 63 63504 = true := PW_step 3 7 6 62 63504 rfl w2538 w2539
theorem w2542 : PW 3 7 6 64 9072 = true := PW_step 3 7 6 63 9072 rfl w2541 w2540
theorem w2545 : W 7 1296 6 = true := W_cons 7 19 1296 6 rfl rfl w2543 w2544
theorem w2547 : W 6 1296 6 = true := W_cons 6 17 1296 6 rfl rfl w2546 w2545
theorem w2549 : W 5 1296 6 = true := W_cons 5 13 1296 6 rfl rfl w2548 w2547
theorem w2551 : W 4 1296 6 = true := W_cons 4 11 1296 6 rfl rfl w2550 w2549
theorem w2552 : W 3 1296 6 = true := W_cons 3 7 1296 6 rfl rfl w2542 w2551
theorem w2553 : W 2 1296 6 = true := W_cons 2 5 1296 6 rfl rfl w2537 w2552
theorem w2556 : PW 2 5 6 59 60750000 = true := PW_step 2 5 6 58 60750000 rfl w2554 w2555
theorem w2558 : PW 2 5 6 60 12150000 = true := PW_step 2 5 6 59 12150000 rfl w2557 w2556
theorem w2560 : PW 2 5 6 61 2430000 = true := PW_step 2 5 6 60 2430000 rfl w2559 w2558
theorem w2562 : PW 2 5 6 62 486000 = true := PW_step 2 5 6 61 486000 rfl w2561 w2560
theorem w2564 : PW 2 5 6 63 97200 = true := PW_step 2 5 6 62 97200 rfl w2563 w2562
theorem w2566 : PW 2 5 6 64 19440 = true := PW_step 2 5 6 63 19440 rfl w2565 w2564
theorem w2569 : PW 3 7 6 63 190512 = true := PW_step 3 7 6 62 190512 rfl w2567 w2568
theorem w2571 : PW 3 7 6 64 27216 = true := PW_step 3 7 6 63 27216 rfl w2570 w2569
theorem w2574 : W 6 3888 6 = true := W_cons 6 17 3888 6 rfl rfl w2572 w2573
theorem w2576 : W 5 3888 6 = true := W_cons 5 13 3888 6 rfl rfl w2575 w2574
theorem w2578 : W 4 3888 6 = true := W_cons 4 11 3888 6 rfl rfl w2577 w2576
theorem w2579 : W 3 3888 6 = true := W_cons 3 7 3888 6 rfl rfl w2571 w2578
theorem w2580 : W 2 3888 6 = true := W_cons 2 5 3888 6 rfl rfl w2566 w2579
theorem w2583 : PW 2 5 6 60 36450000 = true := PW_step 2 5 6 59 36450000 rfl w2581 w2582
theorem w2585 : PW 2 5 6 61 7290000 = true := PW_step 2 5 6 60 7290000 rfl w2584 w2583
theorem w2587 : PW 2 5 6 62 1458000 = true := PW_step 2 5 6 61 1458000 rfl w2586 w2585
theorem w2589 : PW 2 5 6 63 291600 = true := PW_step 2 5 6 62 291600 rfl w2588 w2587
theorem w2591 : PW 2 5 6 64 58320 = true := PW_step 2 5 6 63 58320 rfl w2590 w2589
theorem w2594 : PW 3 7 6 64 81648 = true := PW_step 3 7 6 63 81648 rfl w2592 w2593
theorem w2597 : W 6 11664 6 = true := W_cons 6 17 11664 6 rfl rfl w2595 w2596
theorem w2599 : W 5 11664 6 = true := W_cons 5 13 11664 6 rfl rfl w2598 w2597
theorem w2601 : W 4 11664 6 = true := W_cons 4 11 11664 6 rfl rfl w2600 w2599
theorem w2602 : W 3 11664 6 = true := W_cons 3 7 11664 6 rfl rfl w2594 w2601
theorem w2603 : W 2 11664 6 = true := W_cons 2 5 11664 6 rfl rfl w2591 w2602
theorem w2606 : PW 2 5 6 61 21870000 = true := PW_step 2 5 6 60 21870000 rfl w2604 w2605
theorem w2608 : PW 2 5 6 62 4374000 = true := PW_step 2 5 6 61 4374000 rfl w2607 w2606
theorem w2610 : PW 2 5 6 63 874800 = true := PW_step 2 5 6 62 874800 rfl w2609 w2608
theorem w2612 : PW 2 5 6 64 174960 = true := PW_step 2 5 6 63 174960 rfl w2611 w2610
theorem w2615 : PW 3 7 6 64 244944 = true := PW_step 3 7 6 63 244944 rfl w2613 w2614
theorem w2618 : W 5 34992 6 = true := W_cons 5 13 34992 6 rfl rfl w2616 w2617
theorem w2620 : W 4 34992 6 = true := W_cons 4 11 34992 6 rfl rfl w2619 w2618
theorem w2621 : W 3 34992 6 = true := W_cons 3 7 34992 6 rfl rfl w2615 w2620
theorem w2622 : W 2 34992 6 = true := W_cons 2 5 34992 6 rfl rfl w2612 w2621
theorem w2625 : PW 2 5 6 61 65610000 = true := PW_step 2 5 6 60 65610000 rfl w2623 w2624
theorem w2627 : PW 2 5 6 62 13122000 = true := PW_step 2 5 6 61 13122000 rfl w2626 w2625
theorem w2629 : PW 2 5 6 63 2624400 = true := PW_step 2 5 6 62 2624400 rfl w2628 w2627
theorem w2631 : PW 2 5 6 64 524880 = true := PW_step 2 5 6 63 524880 rfl w2630 w2629
theorem w2634 : W 7 104976 6 = true := W_cons 7 19 104976 6 rfl rfl w2632 w2633
theorem w2636 : W 6 104976 6 = true := W_cons 6 17 104976 6 rfl rfl w2635 w2634
theorem w2638 : W 5 104976 6 = true := W_cons 5 13 104976 6 rfl rfl w2637 w2636
theorem w2640 : W 4 104976 6 = true := W_cons 4 11 104976 6 rfl rfl w2639 w2638
theorem w2642 : W 3 104976 6 = true := W_cons 3 7 104976 6 rfl rfl w2641 w2640
theorem w2643 : W 2 104976 6 = true := W_cons 2 5 104976 6 rfl rfl w2631 w2642
theorem w2646 : PW 2 5 6 62 39366000 = true := PW_step 2 5 6 61 39366000 rfl w2644 w2645
theorem w2648 : PW 2 5 6 63 7873200 = true := PW_step 2 5 6 62 7873200 rfl w2647 w2646
theorem w2650 : PW 2 5 6 64 1574640 = true := PW_step 2 5 6 63 1574640 rfl w2649 w2648
theorem w2653 : W 10 314928 6 = true := W_cons 10 31 314928 6 rfl rfl w2651 w2652
theorem w2655 : W 9 314928 6 = true := W_cons 9 29 314928 6 rfl rfl w2654 w2653
theorem w2657 : W 8 314928 6 = true := W_cons 8 23 314928 6 rfl rfl w2656 w2655
theorem w2659 : W 7 314928 6 = true := W_cons 7 19 314928 6 rfl rfl w2658 w2657
theorem w2661 : W 6 314928 6 = true := W_cons 6 17 314928 6 rfl rfl w2660 w2659
theorem w2663 : W 5 314928 6 = true := W_cons 5 13 314928 6 rfl rfl w2662 w2661
theorem w2665 : W 4 314928 6 = true := W_cons 4 11 314928 6 rfl rfl w2664 w2663
theorem w2667 : W 3 314928 6 = true := W_cons 3 7 314928 6 rfl rfl w2666 w2665
theorem w2668 : W 2 314928 6 = true := W_cons 2 5 314928 6 rfl rfl w2650 w2667
theorem w2671 : PW 2 5 6 63 23619600 = true := PW_step 2 5 6 62 23619600 rfl w2669 w2670
theorem w2673 : PW 2 5 6 64 4723920 = true := PW_step 2 5 6 63 4723920 rfl w2672 w2671
theorem w2676 : W 6 944784 6 = true := W_cons 6 17 944784 6 rfl rfl w2674 w2675
theorem w2678 : W 5 944784 6 = true := W_cons 5 13 944784 6 rfl rfl w2677 w2676
theorem w2680 : W 4 944784 6 = true := W_cons 4 11 944784 6 rfl rfl w2679 w2678
theorem w2682 : W 3 944784 6 = true := W_cons 3 7 944784 6 rfl rfl w2681 w2680
theorem w2683 : W 2 944784 6 = true := W_cons 2 5 944784 6 rfl rfl w2673 w2682
theorem w2686 : PW 2 5 6 63 70858800 = true := PW_step 2 5 6 62 70858800 rfl w2684 w2685
theorem w2688 : PW 2 5 6 64 14171760 = true := PW_step 2 5 6 63 14171760 rfl w2687 w2686
theorem w2691 : W 5 2834352 6 = true := W_cons 5 13 2834352 6 rfl rfl w2689 w2690
theorem w2693 : W 4 2834352 6 = true := W_cons 4 11 2834352 6 rfl rfl w2692 w2691
theorem w2695 : W 3 2834352 6 = true := W_cons 3 7 2834352 6 rfl rfl w2694 w2693
theorem w2696 : W 2 2834352 6 = true := W_cons 2 5 2834352 6 rfl rfl w2688 w2695
theorem w2699 : PW 2 5 6 64 42515280 = true := PW_step 2 5 6 63 42515280 rfl w2697 w2698
theorem w2702 : W 4 8503056 6 = true := W_cons 4 11 8503056 6 rfl rfl w2700 w2701
theorem w2704 : W 3 8503056 6 = true := W_cons 3 7 8503056 6 rfl rfl w2703 w2702
theorem w2705 : W 2 8503056 6 = true := W_cons 2 5 8503056 6 rfl rfl w2699 w2704
theorem w2708 : W 4 25509168 6 = true := W_cons 4 11 25509168 6 rfl rfl w2706 w2707
theorem w2710 : W 3 25509168 6 = true := W_cons 3 7 25509168 6 rfl rfl w2709 w2708
theorem w2712 : W 2 25509168 6 = true := W_cons 2 5 25509168 6 rfl rfl w2711 w2710
theorem w2715 : W 3 76527504 6 = true := W_cons 3 7 76527504 6 rfl rfl w2713 w2714
theorem w2717 : W 2 76527504 6 = true := W_cons 2 5 76527504 6 rfl rfl w2716 w2715
theorem w2720 : W 5 229582512 6 = true := W_cons 5 13 229582512 6 rfl rfl w2718 w2719
theorem w2722 : W 4 229582512 6 = true := W_cons 4 11 229582512 6 rfl rfl w2721 w2720
theorem w2724 : W 3 229582512 6 = true := W_cons 3 7 229582512 6 rfl rfl w2723 w2722
theorem w2726 : W 2 229582512 6 = true := W_cons 2 5 229582512 6 rfl rfl w2725 w2724
theorem w2729 : W 4 688747536 6 = true := W_cons 4 11 688747536 6 rfl rfl w2727 w2728
theorem w2731 : W 3 688747536 6 = true := W_cons 3 7 688747536 6 rfl rfl w2730 w2729
theorem w2733 : W 2 688747536 6 = true := W_cons 2 5 688747536 6 rfl rfl w2732 w2731
theorem w2735 : PW 1 3 2 49 688747536 = true := PW_step 1 3 2 48 688747536 rfl w2733 w2734
theorem w2736 : PW 1 3 2 50 229582512 = true := PW_step 1 3 2 49 229582512 rfl w2726 w2735
theorem w2737 : PW 1 3 2 51 76527504 = true := PW_step 1 3 2 50 76527504 rfl w2717 w2736
theorem w2738 : PW 1 3 2 52 25509168 = true := PW_step 1 3 2 51 25509168 rfl w2712 w2737
theorem w2739 : PW 1 3 2 53 8503056 = true := PW_step 1 3 2 52 8503056 rfl w2705 w2738
theorem w2740 : PW 1 3 2 54 2834352 = true := PW_step 1 3 2 53 2834352 rfl w2696 w2739
theorem w2741 : PW 1 3 2 55 944784 = true := PW_step 1 3 2 54 944784 rfl w2683 w2740
theorem w2742 : PW 1 3 2 56 314928 = true := PW_step 1 3 2 55 314928 rfl w2668 w2741
theorem w2743 : PW 1 3 2 57 104976 = true := PW_step 1 3 2 56 104976 rfl w2643 w2742
theorem w2744 : PW 1 3 2 58 34992 = true := PW_step 1 3 2 57 34992 rfl w2622 w2743
theorem w2745 : PW 1 3 2 59 11664 = true := PW_step 1 3 2 58 11664 rfl w2603 w2744
theorem w2746 : PW 1 3 2 60 3888 = true := PW_step 1 3 2 59 3888 rfl w2580 w2745
theorem w2747 : PW 1 3 2 61 1296 = true := PW_step 1 3 2 60 1296 rfl w2553 w2746
theorem w2748 : PW 1 3 2 62 432 = true := PW_step 1 3 2 61 432 rfl w2524 w2747
theorem w2749 : PW 1 3 2 63 144 = true := PW_step 1 3 2 62 144 rfl w2487 w2748
theorem w2750 : PW 1 3 2 64 48 = true := PW_step 1 3 2 63 48 rfl w2410 w2749
theorem w2753 : PW 3 7 10 64 560 = true := PW_step 3 7 10 63 560 rfl w2751 w2752
theorem w2756 : W 5 80 10 = true := W_cons 5 13 80 10 rfl rfl w2754 w2755
theorem w2758 : W 4 80 10 = true := W_cons 4 11 80 10 rfl rfl w2757 w2756
theorem w2759 : W 3 80 10 = true := W_cons 3 7 80 10 rfl rfl w2753 w2758
theorem w2762 : W 4 400 10 = true := W_cons 4 11 400 10 rfl rfl w2760 w2761
theorem w2764 : W 3 400 10 = true := W_cons 3 7 400 10 rfl rfl w2763 w2762
theorem w2767 : W 5 2000 10 = true := W_cons 5 13 2000 10 rfl rfl w2765 w2766
theorem w2769 : W 4 2000 10 = true := W_cons 4 11 2000 10 rfl rfl w2768 w2767
theorem w2771 : W 3 2000 10 = true := W_cons 3 7 2000 10 rfl rfl w2770 w2769
theorem w2774 : W 4 10000 10 = true := W_cons 4 11 10000 10 rfl rfl w2772 w2773
theorem w2776 : W 3 10000 10 = true := W_cons 3 7 10000 10 rfl rfl w2775 w2774
theorem w2779 : W 4 50000 10 = true := W_cons 4 11 50000 10 rfl rfl w2777 w2778
theorem w2781 : W 3 50000 10 = true := W_cons 3 7 50000 10 rfl rfl w2780 w2779
theorem w2784 : W 4 250000 10 = true := W_cons 4 11 250000 10 rfl rfl w2782 w2783
theorem w2786 : W 3 250000 10 = true := W_cons 3 7 250000 10 rfl rfl w2785 w2784
theorem w2789 : W 4 1250000 10 = true := W_cons 4 11 1250000 10 rfl rfl w2787 w2788
theorem w2791 : W 3 1250000 10 = true := W_cons 3 7 1250000 10 rfl rfl w2790 w2789
theorem w2794 : W 3 6250000 10 = true := W_cons 3 7 6250000 10 rfl rfl w2792 w2793
theorem w2797 : W 3 781250000 10 = true := W_cons 3 7 781250000 10 rfl rfl w2795 w2796
theorem w2799 : PW 2 5 2 54 781250000 = true := PW_step 2 5 2 53 781250000 rfl w2797 w2798
theorem w2801 : PW 2 5 2 55 156250000 = true := PW_step 2 5 2 54 156250000 rfl w2800 w2799
theorem w2803 : PW 2 5 2 56 31250000 = true := PW_step 2 5 2 55 31250000 rfl w2802 w2801
theorem w2804 : PW 2 5 2 57 6250000 = true := PW_step 2 5 2 56 6250000 rfl w2794 w2803
theorem w2805 : PW 2 5 2 58 1250000 = true := PW_step 2 5 2 57 1250000 rfl w2791 w2804
theorem w2806 : PW 2 5 2 59 250000 = true := PW_step 2 5 2 58 250000 rfl w2786 w2805
theorem w2807 : PW 2 5 2 60 50000 = true := PW_step 2 5 2 59 50000 rfl w2781 w2806
theorem w2808 : PW 2 5 2 61 10000 = true := PW_step 2 5 2 60 10000 rfl w2776 w2807
theorem w2809 : PW 2 5 2 62 2000 = true := PW_step 2 5 2 61 2000 rfl w2771 w2808
theorem w2810 : PW 2 5 2 63 400 = true := PW_step 2 5 2 62 400 rfl w2764 w2809
theorem w2811 : PW 2 5 2 64 80 = true := PW_step 2 5 2 63 80 rfl w2759 w2810
theorem w2814 : W 4 112 14 = true := W_cons 4 11 112 14 rfl rfl w2812 w2813
theorem w2817 : PW 3 7 2 57 92236816 = true := PW_step 3 7 2 56 92236816 rfl w2815 w2816
theorem w2819 : PW 3 7 2 58 13176688 = true := PW_step 3 7 2 57 13176688 rfl w2818 w2817
theorem w2821 : PW 3 7 2 59 1882384 = true := PW_step 3 7 2 58 1882384 rfl w2820 w2819
theorem w2823 : PW 3 7 2 60 268912 = true := PW_step 3 7 2 59 268912 rfl w2822 w2821
theorem w2825 : PW 3 7 2 61 38416 = true := PW_step 3 7 2 60 38416 rfl w2824 w2823
theorem w2827 : PW 3 7 2 62 5488 = true := PW_step 3 7 2 61 5488 rfl w2826 w2825
theorem w2829 : PW 3 7 2 63 784 = true := PW_step 3 7 2 62 784 rfl w2828 w2827
theorem w2830 : PW 3 7 2 64 112 = true := PW_step 3 7 2 63 112 rfl w2814 w2829
theorem w2833 : PW 4 11 2 60 2576816 = true := PW_step 4 11 2 59 2576816 rfl w2831 w2832
theorem w2835 : PW 4 11 2 61 234256 = true := PW_step 4 11 2 60 234256 rfl w2834 w2833
theorem w2837 : PW 4 11 2 62 21296 = true := PW_step 4 11 2 61 21296 rfl w2836 w2835
theorem w2839 : PW 4 11 2 63 1936 = true := PW_step 4 11 2 62 1936 rfl w2838 w2837
theorem w2841 : PW 4 11 2 64 176 = true := PW_step 4 11 2 63 176 rfl w2840 w2839
theorem w2844 : PW 5 13 2 62 35152 = true := PW_step 5 13 2 61 35152 rfl w2842 w2843
theorem w2846 : PW 5 13 2 63 2704 = true := PW_step 5 13 2 62 2704 rfl w2845 w2844
theorem w2848 : PW 5 13 2 64 208 = true := PW_step 5 13 2 63 208 rfl w2847 w2846
theorem w2851 : PW 6 17 2 64 272 = true := PW_step 6 17 2 63 272 rfl w2849 w2850
theorem w2854 : W 275 16 2 = true := W_cons 275 1783 16 2 rfl rfl w2852 w2853
theorem w2856 : W 274 16 2 = true := W_cons 274 1777 16 2 rfl rfl w2855 w2854
theorem w2858 : W 273 16 2 = true := W_cons 273 1759 16 2 rfl rfl w2857 w2856
theorem w2860 : W 272 16 2 = true := W_cons 272 1753 16 2 rfl rfl w2859 w2858
theorem w2862 : W 271 16 2 = true := W_cons 271 1747 16 2 rfl rfl w2861 w2860
theorem w2864 : W 270 16 2 = true := W_cons 270 1741 16 2 rfl rfl w2863 w2862
theorem w2866 : W 269 16 2 = true := W_cons 269 1733 16 2 rfl rfl w2865 w2864
theorem w2868 : W 268 16 2 = true := W_cons 268 1723 16 2 rfl rfl w2867 w2866
theorem w2870 : W 267 16 2 = true := W_cons 267 1721 16 2 rfl rfl w2869 w2868
theorem w2872 : W 266 16 2 = true := W_cons 266 1709 16 2 rfl rfl w2871 w2870
theorem w2874 : W 265 16 2 = true := W_cons 265 1699 16 2 rfl rfl w2873 w2872
theorem w2876 : W 264 16 2 = true := W_cons 264 1697 16 2 rfl rfl w2875 w2874
theorem w2878 : W 263 16 2 = true := W_cons 263 1693 16 2 rfl rfl w2877 w2876
theorem w2880 : W 262 16 2 = true := W_cons 262 1669 16 2 rfl rfl w2879 w2878
theorem w2882 : W 261 16 2 = true := W_cons 261 1667 16 2 rfl rfl w2881 w2880
theorem w2884 : W 260 16 2 = true := W_cons 260 1663 16 2 rfl rfl w2883 w2882
theorem w2886 : W 259 16 2 = true := W_cons 259 1657 16 2 rfl rfl w2885 w2884
theorem w2888 : W 258 16 2 = true := W_cons 258 1637 16 2 rfl rfl w2887 w2886
theorem w2890 : W 257 16 2 = true := W_cons 257 1627 16 2 rfl rfl w2889 w2888
theorem w2892 : W 256 16 2 = true := W_cons 256 1621 16 2 rfl rfl w2891 w2890
theorem w2894 : W 255 16 2 = true := W_cons 255 1619 16 2 rfl rfl w2893 w2892
theorem w2896 : W 254 16 2 = true := W_cons 254 1613 16 2 rfl rfl w2895 w2894
theorem w2898 : W 253 16 2 = true := W_cons 253 1609 16 2 rfl rfl w2897 w2896
theorem w2900 : W 252 16 2 = true := W_cons 252 1607 16 2 rfl rfl w2899 w2898
theorem w2902 : W 251 16 2 = true := W_cons 251 1601 16 2 rfl rfl w2901 w2900
theorem w2904 : W 250 16 2 = true := W_cons 250 1597 16 2 rfl rfl w2903 w2902
theorem w2906 : W 249 16 2 = true := W_cons 249 1583 16 2 rfl rfl w2905 w2904
theorem w2908 : W 248 16 2 = true := W_cons 248 1579 16 2 rfl rfl w2907 w2906
theorem w2910 : W 247 16 2 = true := W_cons 247 1571 16 2 rfl rfl w2909 w2908
theorem w2912 : W 246 16 2 = true := W_cons 246 1567 16 2 rfl rfl w2911 w2910
theorem w2914 : W 245 16 2 = true := W_cons 245 1559 16 2 rfl rfl w2913 w2912
theorem w2916 : W 244 16 2 = true := W_cons 244 1553 16 2 rfl rfl w2915 w2914
theorem w2918 : W 243 16 2 = true := W_cons 243 1549 16 2 rfl rfl w2917 w2916
theorem w2920 : W 242 16 2 = true := W_cons 242 1543 16 2 rfl rfl w2919 w2918
theorem w2922 : W 241 16 2 = true := W_cons 241 1531 16 2 rfl rfl w2921 w2920
theorem w2924 : W 240 16 2 = true := W_cons 240 1523 16 2 rfl rfl w2923 w2922
theorem w2926 : W 239 16 2 = true := W_cons 239 1511 16 2 rfl rfl w2925 w2924
theorem w2928 : W 238 16 2 = true := W_cons 238 1499 16 2 rfl rfl w2927 w2926
theorem w2930 : W 237 16 2 = true := W_cons 237 1493 16 2 rfl rfl w2929 w2928
theorem w2932 : W 236 16 2 = true := W_cons 236 1489 16 2 rfl rfl w2931 w2930
theorem w2934 : W 235 16 2 = true := W_cons 235 1487 16 2 rfl rfl w2933 w2932
theorem w2936 : W 234 16 2 = true := W_cons 234 1483 16 2 rfl rfl w2935 w2934
theorem w2938 : W 233 16 2 = true := W_cons 233 1481 16 2 rfl rfl w2937 w2936
theorem w2940 : W 232 16 2 = true := W_cons 232 1471 16 2 rfl rfl w2939 w2938
theorem w2942 : W 231 16 2 = true := W_cons 231 1459 16 2 rfl rfl w2941 w2940
theorem w2944 : W 230 16 2 = true := W_cons 230 1453 16 2 rfl rfl w2943 w2942
theorem w2946 : W 229 16 2 = true := W_cons 229 1451 16 2 rfl rfl w2945 w2944
theorem w2948 : W 228 16 2 = true := W_cons 228 1447 16 2 rfl rfl w2947 w2946
theorem w2950 : W 227 16 2 = true := W_cons 227 1439 16 2 rfl rfl w2949 w2948
theorem w2952 : W 226 16 2 = true := W_cons 226 1433 16 2 rfl rfl w2951 w2950
theorem w2954 : W 225 16 2 = true := W_cons 225 1429 16 2 rfl rfl w2953 w2952
theorem w2956 : W 224 16 2 = true := W_cons 224 1427 16 2 rfl rfl w2955 w2954
theorem w2958 : W 223 16 2 = true := W_cons 223 1423 16 2 rfl rfl w2957 w2956
theorem w2960 : W 222 16 2 = true := W_cons 222 1409 16 2 rfl rfl w2959 w2958
theorem w2962 : W 221 16 2 = true := W_cons 221 1399 16 2 rfl rfl w2961 w2960
theorem w2964 : W 220 16 2 = true := W_cons 220 1381 16 2 rfl rfl w2963 w2962
theorem w2966 : W 219 16 2 = true := W_cons 219 1373 16 2 rfl rfl w2965 w2964
theorem w2968 : W 218 16 2 = true := W_cons 218 1367 16 2 rfl rfl w2967 w2966
theorem w2970 : W 217 16 2 = true := W_cons 217 1361 16 2 rfl rfl w2969 w2968
theorem w2972 : W 216 16 2 = true := W_cons 216 1327 16 2 rfl rfl w2971 w2970
theorem w2974 : W 215 16 2 = true := W_cons 215 1321 16 2 rfl rfl w2973 w2972
theorem w2976 : W 214 16 2 = true := W_cons 214 1319 16 2 rfl rfl w2975 w2974
theorem w2978 : W 213 16 2 = true := W_cons 213 1307 16 2 rfl rfl w2977 w2976
theorem w2980 : W 212 16 2 = true := W_cons 212 1303 16 2 rfl rfl w2979 w2978
theorem w2982 : W 211 16 2 = true := W_cons 211 1301 16 2 rfl rfl w2981 w2980
theorem w2984 : W 210 16 2 = true := W_cons 210 1297 16 2 rfl rfl w2983 w2982
theorem w2986 : W 209 16 2 = true := W_cons 209 1291 16 2 rfl rfl w2985 w2984
theorem w2988 : W 208 16 2 = true := W_cons 208 1289 16 2 rfl rfl w2987 w2986
theorem w2990 : W 207 16 2 = true := W_cons 207 1283 16 2 rfl rfl w2989 w2988
theorem w2992 : W 206 16 2 = true := W_cons 206 1279 16 2 rfl rfl w2991 w2990
theorem w2994 : W 205 16 2 = true := W_cons 205 1277 16 2 rfl rfl w2993 w2992
theorem w2996 : W 204 16 2 = true := W_cons 204 1259 16 2 rfl rfl w2995 w2994
theorem w2998 : W 203 16 2 = true := W_cons 203 1249 16 2 rfl rfl w2997 w2996
theorem w3000 : W 202 16 2 = true := W_cons 202 1237 16 2 rfl rfl w2999 w2998
theorem w3002 : W 201 16 2 = true := W_cons 201 1231 16 2 rfl rfl w3001 w3000
theorem w3004 : W 200 16 2 = true := W_cons 200 1229 16 2 rfl rfl w3003 w3002
theorem w3006 : W 199 16 2 = true := W_cons 199 1223 16 2 rfl rfl w3005 w3004
theorem w3008 : W 198 16 2 = true := W_cons 198 1217 16 2 rfl rfl w3007 w3006
theorem w3010 : W 197 16 2 = true := W_cons 197 1213 16 2 rfl rfl w3009 w3008
theorem w3012 : W 196 16 2 = true := W_cons 196 1201 16 2 rfl rfl w3011 w3010
theorem w3014 : W 195 16 2 = true := W_cons 195 1193 16 2 rfl rfl w3013 w3012
theorem w3016 : W 194 16 2 = true := W_cons 194 1187 16 2 rfl rfl w3015 w3014
theorem w3018 : W 193 16 2 = true := W_cons 193 1181 16 2 rfl rfl w3017 w3016
theorem w3020 : W 192 16 2 = true := W_cons 192 1171 16 2 rfl rfl w3019 w3018
theorem w3022 : W 191 16 2 = true := W_cons 191 1163 16 2 rfl rfl w3021 w3020
theorem w3024 : W 190 16 2 = true := W_cons 190 1153 16 2 rfl rfl w3023 w3022
theorem w3026 : W 189 16 2 = true := W_cons 189 1151 16 2 rfl rfl w3025 w3024
theorem w3028 : W 188 16 2 = true := W_cons 188 1129 16 2 rfl rfl w3027 w3026
theorem w3030 : W 187 16 2 = true := W_cons 187 1123 16 2 rfl rfl w3029 w3028
theorem w3032 : W 186 16 2 = true := W_cons 186 1117 16 2 rfl rfl w3031 w3030
theorem w3034 : W 185 16 2 = true := W_cons 185 1109 16 2 rfl rfl w3033 w3032
theorem w3036 : W 184 16 2 = true := W_cons 184 1103 16 2 rfl rfl w3035 w3034
theorem w3038 : W 183 16 2 = true := W_cons 183 1097 16 2 rfl rfl w3037 w3036
theorem w3040 : W 182 16 2 = true := W_cons 182 1093 16 2 rfl rfl w3039 w3038
theorem w3042 : W 181 16 2 = true := W_cons 181 1091 16 2 rfl rfl w3041 w3040
theorem w3044 : W 180 16 2 = true := W_cons 180 1087 16 2 rfl rfl w3043 w3042
theorem w3046 : W 179 16 2 = true := W_cons 179 1069 16 2 rfl rfl w3045 w3044
theorem w3048 : W 178 16 2 = true := W_cons 178 1063 16 2 rfl rfl w3047 w3046
theorem w3050 : W 177 16 2 = true := W_cons 177 1061 16 2 rfl rfl w3049 w3048
theorem w3052 : W 176 16 2 = true := W_cons 176 1051 16 2 rfl rfl w3051 w3050
theorem w3054 : W 175 16 2 = true := W_cons 175 1049 16 2 rfl rfl w3053 w3052
theorem w3056 : W 174 16 2 = true := W_cons 174 1039 16 2 rfl rfl w3055 w3054
theorem w3058 : W 173 16 2 = true := W_cons 173 1033 16 2 rfl rfl w3057 w3056
theorem w3060 : W 172 16 2 = true := W_cons 172 1031 16 2 rfl rfl w3059 w3058
theorem w3062 : W 171 16 2 = true := W_cons 171 1021 16 2 rfl rfl w3061 w3060
theorem w3064 : W 170 16 2 = true := W_cons 170 1019 16 2 rfl rfl w3063 w3062
theorem w3066 : W 169 16 2 = true := W_cons 169 1013 16 2 rfl rfl w3065 w3064
theorem w3068 : W 168 16 2 = true := W_cons 168 1009 16 2 rfl rfl w3067 w3066
theorem w3070 : W 167 16 2 = true := W_cons 167 997 16 2 rfl rfl w3069 w3068
theorem w3072 : W 166 16 2 = true := W_cons 166 991 16 2 rfl rfl w3071 w3070
theorem w3074 : W 165 16 2 = true := W_cons 165 983 16 2 rfl rfl w3073 w3072
theorem w3076 : W 164 16 2 = true := W_cons 164 977 16 2 rfl rfl w3075 w3074
theorem w3078 : W 163 16 2 = true := W_cons 163 971 16 2 rfl rfl w3077 w3076
theorem w3080 : W 162 16 2 = true := W_cons 162 967 16 2 rfl rfl w3079 w3078
theorem w3082 : W 161 16 2 = true := W_cons 161 953 16 2 rfl rfl w3081 w3080
theorem w3084 : W 160 16 2 = true := W_cons 160 947 16 2 rfl rfl w3083 w3082
theorem w3086 : W 159 16 2 = true := W_cons 159 941 16 2 rfl rfl w3085 w3084
theorem w3088 : W 158 16 2 = true := W_cons 158 937 16 2 rfl rfl w3087 w3086
theorem w3090 : W 157 16 2 = true := W_cons 157 929 16 2 rfl rfl w3089 w3088
theorem w3092 : W 156 16 2 = true := W_cons 156 919 16 2 rfl rfl w3091 w3090
theorem w3094 : W 155 16 2 = true := W_cons 155 911 16 2 rfl rfl w3093 w3092
theorem w3096 : W 154 16 2 = true := W_cons 154 907 16 2 rfl rfl w3095 w3094
theorem w3098 : W 153 16 2 = true := W_cons 153 887 16 2 rfl rfl w3097 w3096
theorem w3100 : W 152 16 2 = true := W_cons 152 883 16 2 rfl rfl w3099 w3098
theorem w3102 : W 151 16 2 = true := W_cons 151 881 16 2 rfl rfl w3101 w3100
theorem w3104 : W 150 16 2 = true := W_cons 150 877 16 2 rfl rfl w3103 w3102
theorem w3106 : W 149 16 2 = true := W_cons 149 863 16 2 rfl rfl w3105 w3104
theorem w3108 : W 148 16 2 = true := W_cons 148 859 16 2 rfl rfl w3107 w3106
theorem w3110 : W 147 16 2 = true := W_cons 147 857 16 2 rfl rfl w3109 w3108
theorem w3112 : W 146 16 2 = true := W_cons 146 853 16 2 rfl rfl w3111 w3110
theorem w3114 : W 145 16 2 = true := W_cons 145 839 16 2 rfl rfl w3113 w3112
theorem w3116 : W 144 16 2 = true := W_cons 144 829 16 2 rfl rfl w3115 w3114
theorem w3118 : W 143 16 2 = true := W_cons 143 827 16 2 rfl rfl w3117 w3116
theorem w3120 : W 142 16 2 = true := W_cons 142 823 16 2 rfl rfl w3119 w3118
theorem w3122 : W 141 16 2 = true := W_cons 141 821 16 2 rfl rfl w3121 w3120
theorem w3124 : W 140 16 2 = true := W_cons 140 811 16 2 rfl rfl w3123 w3122
theorem w3126 : W 139 16 2 = true := W_cons 139 809 16 2 rfl rfl w3125 w3124
theorem w3128 : W 138 16 2 = true := W_cons 138 797 16 2 rfl rfl w3127 w3126
theorem w3130 : W 137 16 2 = true := W_cons 137 787 16 2 rfl rfl w3129 w3128
theorem w3132 : W 136 16 2 = true := W_cons 136 773 16 2 rfl rfl w3131 w3130
theorem w3134 : W 135 16 2 = true := W_cons 135 769 16 2 rfl rfl w3133 w3132
theorem w3136 : W 134 16 2 = true := W_cons 134 761 16 2 rfl rfl w3135 w3134
theorem w3138 : W 133 16 2 = true := W_cons 133 757 16 2 rfl rfl w3137 w3136
theorem w3140 : W 132 16 2 = true := W_cons 132 751 16 2 rfl rfl w3139 w3138
theorem w3142 : W 131 16 2 = true := W_cons 131 743 16 2 rfl rfl w3141 w3140
theorem w3144 : W 130 16 2 = true := W_cons 130 739 16 2 rfl rfl w3143 w3142
theorem w3146 : W 129 16 2 = true := W_cons 129 733 16 2 rfl rfl w3145 w3144
theorem w3148 : W 128 16 2 = true := W_cons 128 727 16 2 rfl rfl w3147 w3146
theorem w3150 : W 127 16 2 = true := W_cons 127 719 16 2 rfl rfl w3149 w3148
theorem w3152 : W 126 16 2 = true := W_cons 126 709 16 2 rfl rfl w3151 w3150
theorem w3154 : W 125 16 2 = true := W_cons 125 701 16 2 rfl rfl w3153 w3152
theorem w3156 : W 124 16 2 = true := W_cons 124 691 16 2 rfl rfl w3155 w3154
theorem w3158 : W 123 16 2 = true := W_cons 123 683 16 2 rfl rfl w3157 w3156
theorem w3160 : W 122 16 2 = true := W_cons 122 677 16 2 rfl rfl w3159 w3158
theorem w3162 : W 121 16 2 = true := W_cons 121 673 16 2 rfl rfl w3161 w3160
theorem w3164 : W 120 16 2 = true := W_cons 120 661 16 2 rfl rfl w3163 w3162
theorem w3166 : W 119 16 2 = true := W_cons 119 659 16 2 rfl rfl w3165 w3164
theorem w3168 : W 118 16 2 = true := W_cons 118 653 16 2 rfl rfl w3167 w3166
theorem w3170 : W 117 16 2 = true := W_cons 117 647 16 2 rfl rfl w3169 w3168
theorem w3172 : W 116 16 2 = true := W_cons 116 643 16 2 rfl rfl w3171 w3170
theorem w3174 : W 115 16 2 = true := W_cons 115 641 16 2 rfl rfl w3173 w3172
theorem w3176 : W 114 16 2 = true := W_cons 114 631 16 2 rfl rfl w3175 w3174
theorem w3178 : W 113 16 2 = true := W_cons 113 619 16 2 rfl rfl w3177 w3176
theorem w3180 : W 112 16 2 = true := W_cons 112 617 16 2 rfl rfl w3179 w3178
theorem w3182 : W 111 16 2 = true := W_cons 111 613 16 2 rfl rfl w3181 w3180
theorem w3184 : W 110 16 2 = true := W_cons 110 607 16 2 rfl rfl w3183 w3182
theorem w3186 : W 109 16 2 = true := W_cons 109 601 16 2 rfl rfl w3185 w3184
theorem w3188 : W 108 16 2 = true := W_cons 108 599 16 2 rfl rfl w3187 w3186
theorem w3190 : W 107 16 2 = true := W_cons 107 593 16 2 rfl rfl w3189 w3188
theorem w3192 : W 106 16 2 = true := W_cons 106 587 16 2 rfl rfl w3191 w3190
theorem w3194 : W 105 16 2 = true := W_cons 105 577 16 2 rfl rfl w3193 w3192
theorem w3196 : W 104 16 2 = true := W_cons 104 571 16 2 rfl rfl w3195 w3194
theorem w3198 : W 103 16 2 = true := W_cons 103 569 16 2 rfl rfl w3197 w3196
theorem w3200 : W 102 16 2 = true := W_cons 102 563 16 2 rfl rfl w3199 w3198
theorem w3202 : W 101 16 2 = true := W_cons 101 557 16 2 rfl rfl w3201 w3200
theorem w3204 : W 100 16 2 = true := W_cons 100 547 16 2 rfl rfl w3203 w3202
theorem w3206 : W 99 16 2 = true := W_cons 99 541 16 2 rfl rfl w3205 w3204
theorem w3208 : W 98 16 2 = true := W_cons 98 523 16 2 rfl rfl w3207 w3206
theorem w3210 : W 97 16 2 = true := W_cons 97 521 16 2 rfl rfl w3209 w3208
theorem w3212 : W 96 16 2 = true := W_cons 96 509 16 2 rfl rfl w3211 w3210
theorem w3214 : W 95 16 2 = true := W_cons 95 503 16 2 rfl rfl w3213 w3212
theorem w3216 : W 94 16 2 = true := W_cons 94 499 16 2 rfl rfl w3215 w3214
theorem w3218 : W 93 16 2 = true := W_cons 93 491 16 2 rfl rfl w3217 w3216
theorem w3220 : W 92 16 2 = true := W_cons 92 487 16 2 rfl rfl w3219 w3218
theorem w3222 : W 91 16 2 = true := W_cons 91 479 16 2 rfl rfl w3221 w3220
theorem w3224 : W 90 16 2 = true := W_cons 90 467 16 2 rfl rfl w3223 w3222
theorem w3226 : W 89 16 2 = true := W_cons 89 463 16 2 rfl rfl w3225 w3224
theorem w3228 : W 88 16 2 = true := W_cons 88 461 16 2 rfl rfl w3227 w3226
theorem w3230 : W 87 16 2 = true := W_cons 87 457 16 2 rfl rfl w3229 w3228
theorem w3232 : W 86 16 2 = true := W_cons 86 449 16 2 rfl rfl w3231 w3230
theorem w3234 : W 85 16 2 = true := W_cons 85 443 16 2 rfl rfl w3233 w3232
theorem w3236 : W 84 16 2 = true := W_cons 84 439 16 2 rfl rfl w3235 w3234
theorem w3238 : W 83 16 2 = true := W_cons 83 433 16 2 rfl rfl w3237 w3236
theorem w3240 : W 82 16 2 = true := W_cons 82 431 16 2 rfl rfl w3239 w3238
theorem w3242 : W 81 16 2 = true := W_cons 81 421 16 2 rfl rfl w3241 w3240
theorem w3244 : W 80 16 2 = true := W_cons 80 419 16 2 rfl rfl w3243 w3242
theorem w3246 : W 79 16 2 = true := W_cons 79 409 16 2 rfl rfl w3245 w3244
theorem w3248 : W 78 16 2 = true := W_cons 78 401 16 2 rfl rfl w3247 w3246
theorem w3250 : W 77 16 2 = true := W_cons 77 397 16 2 rfl rfl w3249 w3248
theorem w3252 : W 76 16 2 = true := W_cons 76 389 16 2 rfl rfl w3251 w3250
theorem w3254 : W 75 16 2 = true := W_cons 75 383 16 2 rfl rfl w3253 w3252
theorem w3256 : W 74 16 2 = true := W_cons 74 379 16 2 rfl rfl w3255 w3254
theorem w3258 : W 73 16 2 = true := W_cons 73 373 16 2 rfl rfl w3257 w3256
theorem w3260 : W 72 16 2 = true := W_cons 72 367 16 2 rfl rfl w3259 w3258
theorem w3262 : W 71 16 2 = true := W_cons 71 359 16 2 rfl rfl w3261 w3260
theorem w3264 : W 70 16 2 = true := W_cons 70 353 16 2 rfl rfl w3263 w3262
theorem w3266 : W 69 16 2 = true := W_cons 69 349 16 2 rfl rfl w3265 w3264
theorem w3268 : W 68 16 2 = true := W_cons 68 347 16 2 rfl rfl w3267 w3266
theorem w3270 : W 67 16 2 = true := W_cons 67 337 16 2 rfl rfl w3269 w3268
theorem w3272 : W 66 16 2 = true := W_cons 66 331 16 2 rfl rfl w3271 w3270
theorem w3274 : W 65 16 2 = true := W_cons 65 317 16 2 rfl rfl w3273 w3272
theorem w3276 : W 64 16 2 = true := W_cons 64 313 16 2 rfl rfl w3275 w3274
theorem w3278 : W 63 16 2 = true := W_cons 63 311 16 2 rfl rfl w3277 w3276
theorem w3280 : W 62 16 2 = true := W_cons 62 307 16 2 rfl rfl w3279 w3278
theorem w3282 : W 61 16 2 = true := W_cons 61 293 16 2 rfl rfl w3281 w3280
theorem w3284 : W 60 16 2 = true := W_cons 60 283 16 2 rfl rfl w3283 w3282
theorem w3286 : W 59 16 2 = true := W_cons 59 281 16 2 rfl rfl w3285 w3284
theorem w3288 : W 58 16 2 = true := W_cons 58 277 16 2 rfl rfl w3287 w3286
theorem w3290 : W 57 16 2 = true := W_cons 57 271 16 2 rfl rfl w3289 w3288
theorem w3292 : W 56 16 2 = true := W_cons 56 269 16 2 rfl rfl w3291 w3290
theorem w3294 : W 55 16 2 = true := W_cons 55 263 16 2 rfl rfl w3293 w3292
theorem w3296 : W 54 16 2 = true := W_cons 54 257 16 2 rfl rfl w3295 w3294
theorem w3298 : W 53 16 2 = true := W_cons 53 251 16 2 rfl rfl w3297 w3296
theorem w3300 : W 52 16 2 = true := W_cons 52 241 16 2 rfl rfl w3299 w3298
theorem w3302 : W 51 16 2 = true := W_cons 51 239 16 2 rfl rfl w3301 w3300
theorem w3304 : W 50 16 2 = true := W_cons 50 233 16 2 rfl rfl w3303 w3302
theorem w3306 : W 49 16 2 = true := W_cons 49 229 16 2 rfl rfl w3305 w3304
theorem w3308 : W 48 16 2 = true := W_cons 48 227 16 2 rfl rfl w3307 w3306
theorem w3310 : W 47 16 2 = true := W_cons 47 223 16 2 rfl rfl w3309 w3308
theorem w3312 : W 46 16 2 = true := W_cons 46 211 16 2 rfl rfl w3311 w3310
theorem w3314 : W 45 16 2 = true := W_cons 45 199 16 2 rfl rfl w3313 w3312
theorem w3316 : W 44 16 2 = true := W_cons 44 197 16 2 rfl rfl w3315 w3314
theorem w3318 : W 43 16 2 = true := W_cons 43 193 16 2 rfl rfl w3317 w3316
theorem w3320 : W 42 16 2 = true := W_cons 42 191 16 2 rfl rfl w3319 w3318
theorem w3322 : W 41 16 2 = true := W_cons 41 181 16 2 rfl rfl w3321 w3320
theorem w3324 : W 40 16 2 = true := W_cons 40 179 16 2 rfl rfl w3323 w3322
theorem w3326 : W 39 16 2 = true := W_cons 39 173 16 2 rfl rfl w3325 w3324
theorem w3328 : W 38 16 2 = true := W_cons 38 167 16 2 rfl rfl w3327 w3326
theorem w3330 : W 37 16 2 = true := W_cons 37 163 16 2 rfl rfl w3329 w3328
theorem w3332 : W 36 16 2 = true := W_cons 36 157 16 2 rfl rfl w3331 w3330
theorem w3334 : W 35 16 2 = true := W_cons 35 151 16 2 rfl rfl w3333 w3332
theorem w3336 : W 34 16 2 = true := W_cons 34 149 16 2 rfl rfl w3335 w3334
theorem w3338 : W 33 16 2 = true := W_cons 33 139 16 2 rfl rfl w3337 w3336
theorem w3340 : W 32 16 2 = true := W_cons 32 137 16 2 rfl rfl w3339 w3338
theorem w3342 : W 31 16 2 = true := W_cons 31 131 16 2 rfl rfl w3341 w3340
theorem w3344 : W 30 16 2 = true := W_cons 30 127 16 2 rfl rfl w3343 w3342
theorem w3346 : W 29 16 2 = true := W_cons 29 113 16 2 rfl rfl w3345 w3344
theorem w3348 : W 28 16 2 = true := W_cons 28 109 16 2 rfl rfl w3347 w3346
theorem w3350 : W 27 16 2 = true := W_cons 27 107 16 2 rfl rfl w3349 w3348
theorem w3352 : W 26 16 2 = true := W_cons 26 103 16 2 rfl rfl w3351 w3350
theorem w3354 : W 25 16 2 = true := W_cons 25 101 16 2 rfl rfl w3353 w3352
theorem w3356 : W 24 16 2 = true := W_cons 24 97 16 2 rfl rfl w3355 w3354
theorem w3358 : W 23 16 2 = true := W_cons 23 89 16 2 rfl rfl w3357 w3356
theorem w3360 : W 22 16 2 = true := W_cons 22 83 16 2 rfl rfl w3359 w3358
theorem w3362 : W 21 16 2 = true := W_cons 21 79 16 2 rfl rfl w3361 w3360
theorem w3364 : W 20 16 2 = true := W_cons 20 73 16 2 rfl rfl w3363 w3362
theorem w3366 : W 19 16 2 = true := W_cons 19 71 16 2 rfl rfl w3365 w3364
theorem w3368 : W 18 16 2 = true := W_cons 18 67 16 2 rfl rfl w3367 w3366
theorem w3370 : W 17 16 2 = true := W_cons 17 61 16 2 rfl rfl w3369 w3368
theorem w3372 : W 16 16 2 = true := W_cons 16 59 16 2 rfl rfl w3371 w3370
theorem w3374 : W 15 16 2 = true := W_cons 15 53 16 2 rfl rfl w3373 w3372
theorem w3376 : W 14 16 2 = true := W_cons 14 47 16 2 rfl rfl w3375 w3374
theorem w3378 : W 13 16 2 = true := W_cons 13 43 16 2 rfl rfl w3377 w3376
theorem w3380 : W 12 16 2 = true := W_cons 12 41 16 2 rfl rfl w3379 w3378
theorem w3382 : W 11 16 2 = true := W_cons 11 37 16 2 rfl rfl w3381 w3380
theorem w3384 : W 10 16 2 = true := W_cons 10 31 16 2 rfl rfl w3383 w3382
theorem w3386 : W 9 16 2 = true := W_cons 9 29 16 2 rfl rfl w3385 w3384
theorem w3388 : W 8 16 2 = true := W_cons 8 23 16 2 rfl rfl w3387 w3386
theorem w3390 : W 7 16 2 = true := W_cons 7 19 16 2 rfl rfl w3389 w3388
theorem w3391 : W 6 16 2 = true := W_cons 6 17 16 2 rfl rfl w2851 w3390
theorem w3392 : W 5 16 2 = true := W_cons 5 13 16 2 rfl rfl w2848 w3391
theorem w3393 : W 4 16 2 = true := W_cons 4 11 16 2 rfl rfl w2841 w3392
theorem w3394 : W 3 16 2 = true := W_cons 3 7 16 2 rfl rfl w2830 w3393
theorem w3395 : W 2 16 2 = true := W_cons 2 5 16 2 rfl rfl w2811 w3394
theorem w3396 : W 1 16 2 = true := W_cons 1 3 16 2 rfl rfl w2750 w3395
theorem w3399 : PW 2 5 6 57 37500000 = true := PW_step 2 5 6 56 37500000 rfl w3397 w3398
theorem w3401 : PW 2 5 6 58 7500000 = true := PW_step 2 5 6 57 7500000 rfl w3400 w3399
theorem w3403 : PW 2 5 6 59 1500000 = true := PW_step 2 5 6 58 1500000 rfl w3402 w3401
theorem w3405 : PW 2 5 6 60 300000 = true := PW_step 2 5 6 59 300000 rfl w3404 w3403
theorem w3407 : PW 2 5 6 61 60000 = true := PW_step 2 5 6 60 60000 rfl w3406 w3405
theorem w3409 : PW 2 5 6 62 12000 = true := PW_step 2 5 6 61 12000 rfl w3408 w3407
theorem w3411 : PW 2 5 6 63 2400 = true := PW_step 2 5 6 62 2400 rfl w3410 w3409
theorem w3413 : PW 2 5 6 64 480 = true := PW_step 2 5 6 63 480 rfl w3412 w3411
theorem w3416 : PW 3 7 6 61 230496 = true := PW_step 3 7 6 60 230496 rfl w3414 w3415
theorem w3418 : PW 3 7 6 62 32928 = true := PW_step 3 7 6 61 32928 rfl w3417 w3416
theorem w3420 : PW 3 7 6 63 4704 = true := PW_step 3 7 6 62 4704 rfl w3419 w3418
theorem w3422 : PW 3 7 6 64 672 = true := PW_step 3 7 6 63 672 rfl w3421 w3420
theorem w3425 : W 6 96 6 = true := W_cons 6 17 96 6 rfl rfl w3423 w3424
theorem w3427 : W 5 96 6 = true := W_cons 5 13 96 6 rfl rfl w3426 w3425
theorem w3429 : W 4 96 6 = true := W_cons 4 11 96 6 rfl rfl w3428 w3427
theorem w3430 : W 3 96 6 = true := W_cons 3 7 96 6 rfl rfl w3422 w3429
theorem w3431 : W 2 96 6 = true := W_cons 2 5 96 6 rfl rfl w3413 w3430
theorem w3434 : PW 2 5 6 58 22500000 = true := PW_step 2 5 6 57 22500000 rfl w3432 w3433
theorem w3436 : PW 2 5 6 59 4500000 = true := PW_step 2 5 6 58 4500000 rfl w3435 w3434
theorem w3438 : PW 2 5 6 60 900000 = true := PW_step 2 5 6 59 900000 rfl w3437 w3436
theorem w3440 : PW 2 5 6 61 180000 = true := PW_step 2 5 6 60 180000 rfl w3439 w3438
theorem w3442 : PW 2 5 6 62 36000 = true := PW_step 2 5 6 61 36000 rfl w3441 w3440
theorem w3444 : PW 2 5 6 63 7200 = true := PW_step 2 5 6 62 7200 rfl w3443 w3442
theorem w3446 : PW 2 5 6 64 1440 = true := PW_step 2 5 6 63 1440 rfl w3445 w3444
theorem w3449 : PW 3 7 6 62 98784 = true := PW_step 3 7 6 61 98784 rfl w3447 w3448
theorem w3451 : PW 3 7 6 63 14112 = true := PW_step 3 7 6 62 14112 rfl w3450 w3449
theorem w3453 : PW 3 7 6 64 2016 = true := PW_step 3 7 6 63 2016 rfl w3452 w3451
theorem w3456 : W 10 288 6 = true := W_cons 10 31 288 6 rfl rfl w3454 w3455
theorem w3458 : W 9 288 6 = true := W_cons 9 29 288 6 rfl rfl w3457 w3456
theorem w3460 : W 8 288 6 = true := W_cons 8 23 288 6 rfl rfl w3459 w3458
theorem w3462 : W 7 288 6 = true := W_cons 7 19 288 6 rfl rfl w3461 w3460
theorem w3464 : W 6 288 6 = true := W_cons 6 17 288 6 rfl rfl w3463 w3462
theorem w3466 : W 5 288 6 = true := W_cons 5 13 288 6 rfl rfl w3465 w3464
theorem w3468 : W 4 288 6 = true := W_cons 4 11 288 6 rfl rfl w3467 w3466
theorem w3469 : W 3 288 6 = true := W_cons 3 7 288 6 rfl rfl w3453 w3468
theorem w3470 : W 2 288 6 = true := W_cons 2 5 288 6 rfl rfl w3446 w3469
theorem w3473 : PW 2 5 6 58 67500000 = true := PW_step 2 5 6 57 67500000 rfl w3471 w3472
theorem w3475 : PW 2 5 6 59 13500000 = true := PW_step 2 5 6 58 13500000 rfl w3474 w3473
theorem w3477 : PW 2 5 6 60 2700000 = true := PW_step 2 5 6 59 2700000 rfl w3476 w3475
theorem w3479 : PW 2 5 6 61 540000 = true := PW_step 2 5 6 60 540000 rfl w3478 w3477
theorem w3481 : PW 2 5 6 62 108000 = true := PW_step 2 5 6 61 108000 rfl w3480 w3479
theorem w3483 : PW 2 5 6 63 21600 = true := PW_step 2 5 6 62 21600 rfl w3482 w3481
theorem w3485 : PW 2 5 6 64 4320 = true := PW_step 2 5 6 63 4320 rfl w3484 w3483
theorem w3488 : PW 3 7 6 62 296352 = true := PW_step 3 7 6 61 296352 rfl w3486 w3487
theorem w3490 : PW 3 7 6 63 42336 = true := PW_step 3 7 6 62 42336 rfl w3489 w3488
theorem w3492 : PW 3 7 6 64 6048 = true := PW_step 3 7 6 63 6048 rfl w3491 w3490
theorem w3495 : W 7 864 6 = true := W_cons 7 19 864 6 rfl rfl w3493 w3494
theorem w3497 : W 6 864 6 = true := W_cons 6 17 864 6 rfl rfl w3496 w3495
theorem w3499 : W 5 864 6 = true := W_cons 5 13 864 6 rfl rfl w3498 w3497
theorem w3501 : W 4 864 6 = true := W_cons 4 11 864 6 rfl rfl w3500 w3499
theorem w3502 : W 3 864 6 = true := W_cons 3 7 864 6 rfl rfl w3492 w3501
theorem w3503 : W 2 864 6 = true := W_cons 2 5 864 6 rfl rfl w3485 w3502
theorem w3506 : PW 2 5 6 59 40500000 = true := PW_step 2 5 6 58 40500000 rfl w3504 w3505
theorem w3508 : PW 2 5 6 60 8100000 = true := PW_step 2 5 6 59 8100000 rfl w3507 w3506
theorem w3510 : PW 2 5 6 61 1620000 = true := PW_step 2 5 6 60 1620000 rfl w3509 w3508
theorem w3512 : PW 2 5 6 62 324000 = true := PW_step 2 5 6 61 324000 rfl w3511 w3510
theorem w3514 : PW 2 5 6 63 64800 = true := PW_step 2 5 6 62 64800 rfl w3513 w3512
theorem w3516 : PW 2 5 6 64 12960 = true := PW_step 2 5 6 63 12960 rfl w3515 w3514
theorem w3519 : PW 3 7 6 63 127008 = true := PW_step 3 7 6 62 127008 rfl w3517 w3518
theorem w3521 : PW 3 7 6 64 18144 = true := PW_step 3 7 6 63 18144 rfl w3520 w3519
theorem w3524 : W 7 2592 6 = true := W_cons 7 19 2592 6 rfl rfl w3522 w3523
theorem w3526 : W 6 2592 6 = true := W_cons 6 17 2592 6 rfl rfl w3525 w3524
theorem w3528 : W 5 2592 6 = true := W_cons 5 13 2592 6 rfl rfl w3527 w3526
theorem w3530 : W 4 2592 6 = true := W_cons 4 11 2592 6 rfl rfl w3529 w3528
theorem w3531 : W 3 2592 6 = true := W_cons 3 7 2592 6 rfl rfl w3521 w3530
theorem w3532 : W 2 2592 6 = true := W_cons 2 5 2592 6 rfl rfl w3516 w3531
theorem w3535 : PW 2 5 6 60 24300000 = true := PW_step 2 5 6 59 24300000 rfl w3533 w3534
theorem w3537 : PW 2 5 6 61 4860000 = true := PW_step 2 5 6 60 4860000 rfl w3536 w3535
theorem w3539 : PW 2 5 6 62 972000 = true := PW_step 2 5 6 61 972000 rfl w3538 w3537
theorem w3541 : PW 2 5 6 63 194400 = true := PW_step 2 5 6 62 194400 rfl w3540 w3539
theorem w3543 : PW 2 5 6 64 38880 = true := PW_step 2 5 6 63 38880 rfl w3542 w3541
theorem w3546 : PW 3 7 6 64 54432 = true := PW_step 3 7 6 63 54432 rfl w3544 w3545
theorem w3549 : W 6 7776 6 = true := W_cons 6 17 7776 6 rfl rfl w3547 w3548
theorem w3551 : W 5 7776 6 = true := W_cons 5 13 7776 6 rfl rfl w3550 w3549
theorem w3553 : W 4 7776 6 = true := W_cons 4 11 7776 6 rfl rfl w3552 w3551
theorem w3554 : W 3 7776 6 = true := W_cons 3 7 7776 6 rfl rfl w3546 w3553
theorem w3555 : W 2 7776 6 = true := W_cons 2 5 7776 6 rfl rfl w3543 w3554
theorem w3558 : PW 2 5 6 60 72900000 = true := PW_step 2 5 6 59 72900000 rfl w3556 w3557
theorem w3560 : PW 2 5 6 61 14580000 = true := PW_step 2 5 6 60 14580000 rfl w3559 w3558
theorem w3562 : PW 2 5 6 62 2916000 = true := PW_step 2 5 6 61 2916000 rfl w3561 w3560
theorem w3564 : PW 2 5 6 63 583200 = true := PW_step 2 5 6 62 583200 rfl w3563 w3562
theorem w3566 : PW 2 5 6 64 116640 = true := PW_step 2 5 6 63 116640 rfl w3565 w3564
theorem w3569 : PW 3 7 6 64 163296 = true := PW_step 3 7 6 63 163296 rfl w3567 w3568
theorem w3572 : W 5 23328 6 = true := W_cons 5 13 23328 6 rfl rfl w3570 w3571
theorem w3574 : W 4 23328 6 = true := W_cons 4 11 23328 6 rfl rfl w3573 w3572
theorem w3575 : W 3 23328 6 = true := W_cons 3 7 23328 6 rfl rfl w3569 w3574
theorem w3576 : W 2 23328 6 = true := W_cons 2 5 23328 6 rfl rfl w3566 w3575
theorem w3579 : PW 2 5 6 61 43740000 = true := PW_step 2 5 6 60 43740000 rfl w3577 w3578
theorem w3581 : PW 2 5 6 62 8748000 = true := PW_step 2 5 6 61 8748000 rfl w3580 w3579
theorem w3583 : PW 2 5 6 63 1749600 = true := PW_step 2 5 6 62 1749600 rfl w3582 w3581
theorem w3585 : PW 2 5 6 64 349920 = true := PW_step 2 5 6 63 349920 rfl w3584 w3583
theorem w3588 : W 6 69984 6 = true := W_cons 6 17 69984 6 rfl rfl w3586 w3587
theorem w3590 : W 5 69984 6 = true := W_cons 5 13 69984 6 rfl rfl w3589 w3588
theorem w3592 : W 4 69984 6 = true := W_cons 4 11 69984 6 rfl rfl w3591 w3590
theorem w3594 : W 3 69984 6 = true := W_cons 3 7 69984 6 rfl rfl w3593 w3592
theorem w3595 : W 2 69984 6 = true := W_cons 2 5 69984 6 rfl rfl w3585 w3594
theorem w3598 : PW 2 5 6 62 26244000 = true := PW_step 2 5 6 61 26244000 rfl w3596 w3597
theorem w3600 : PW 2 5 6 63 5248800 = true := PW_step 2 5 6 62 5248800 rfl w3599 w3598
theorem w3602 : PW 2 5 6 64 1049760 = true := PW_step 2 5 6 63 1049760 rfl w3601 w3600
theorem w3605 : W 13 209952 6 = true := W_cons 13 43 209952 6 rfl rfl w3603 w3604
theorem w3607 : W 12 209952 6 = true := W_cons 12 41 209952 6 rfl rfl w3606 w3605
theorem w3609 : W 11 209952 6 = true := W_cons 11 37 209952 6 rfl rfl w3608 w3607
theorem w3611 : W 10 209952 6 = true := W_cons 10 31 209952 6 rfl rfl w3610 w3609
theorem w3613 : W 9 209952 6 = true := W_cons 9 29 209952 6 rfl rfl w3612 w3611
theorem w3615 : W 8 209952 6 = true := W_cons 8 23 209952 6 rfl rfl w3614 w3613
theorem w3617 : W 7 209952 6 = true := W_cons 7 19 209952 6 rfl rfl w3616 w3615
theorem w3619 : W 6 209952 6 = true := W_cons 6 17 209952 6 rfl rfl w3618 w3617
theorem w3621 : W 5 209952 6 = true := W_cons 5 13 209952 6 rfl rfl w3620 w3619
theorem w3623 : W 4 209952 6 = true := W_cons 4 11 209952 6 rfl rfl w3622 w3621
theorem w3625 : W 3 209952 6 = true := W_cons 3 7 209952 6 rfl rfl w3624 w3623
theorem w3626 : W 2 209952 6 = true := W_cons 2 5 209952 6 rfl rfl w3602 w3625
theorem w3629 : PW 2 5 6 63 15746400 = true := PW_step 2 5 6 62 15746400 rfl w3627 w3628
theorem w3631 : PW 2 5 6 64 3149280 = true := PW_step 2 5 6 63 3149280 rfl w3630 w3629
theorem w3634 : W 7 629856 6 = true := W_cons 7 19 629856 6 rfl rfl w3632 w3633
theorem w3636 : W 6 629856 6 = true := W_cons 6 17 629856 6 rfl rfl w3635 w3634
theorem w3638 : W 5 629856 6 = true := W_cons 5 13 629856 6 rfl rfl w3637 w3636
theorem w3640 : W 4 629856 6 = true := W_cons 4 11 629856 6 rfl rfl w3639 w3638
theorem w3642 : W 3 629856 6 = true := W_cons 3 7 629856 6 rfl rfl w3641 w3640
theorem w3643 : W 2 629856 6 = true := W_cons 2 5 629856 6 rfl rfl w3631 w3642
theorem w3646 : PW 2 5 6 63 47239200 = true := PW_step 2 5 6 62 47239200 rfl w3644 w3645
theorem w3648 : PW 2 5 6 64 9447840 = true := PW_step 2 5 6 63 9447840 rfl w3647 w3646
theorem w3651 : W 5 1889568 6 = true := W_cons 5 13 1889568 6 rfl rfl w3649 w3650
theorem w3653 : W 4 1889568 6 = true := W_cons 4 11 1889568 6 rfl rfl w3652 w3651
theorem w3655 : W 3 1889568 6 = true := W_cons 3 7 1889568 6 rfl rfl w3654 w3653
theorem w3656 : W 2 1889568 6 = true := W_cons 2 5 1889568 6 rfl rfl w3648 w3655
theorem w3659 : PW 2 5 6 64 28343520 = true := PW_step 2 5 6 63 28343520 rfl w3657 w3658
theorem w3662 : W 4 5668704 6 = true := W_cons 4 11 5668704 6 rfl rfl w3660 w3661
theorem w3664 : W 3 5668704 6 = true := W_cons 3 7 5668704 6 rfl rfl w3663 w3662
theorem w3665 : W 2 5668704 6 = true := W_cons 2 5 5668704 6 rfl rfl w3659 w3664
theorem w3668 : W 4 17006112 6 = true := W_cons 4 11 17006112 6 rfl rfl w3666 w3667
theorem w3670 : W 3 17006112 6 = true := W_cons 3 7 17006112 6 rfl rfl w3669 w3668
theorem w3672 : W 2 17006112 6 = true := W_cons 2 5 17006112 6 rfl rfl w3671 w3670
theorem w3675 : W 3 51018336 6 = true := W_cons 3 7 51018336 6 rfl rfl w3673 w3674
theorem w3677 : W 2 51018336 6 = true := W_cons 2 5 51018336 6 rfl rfl w3676 w3675
theorem w3680 : W 4 153055008 6 = true := W_cons 4 11 153055008 6 rfl rfl w3678 w3679
theorem w3682 : W 3 153055008 6 = true := W_cons 3 7 153055008 6 rfl rfl w3681 w3680
theorem w3684 : W 2 153055008 6 = true := W_cons 2 5 153055008 6 rfl rfl w3683 w3682
theorem w3687 : W 10 459165024 6 = true := W_cons 10 31 459165024 6 rfl rfl w3685 w3686
theorem w3689 : W 9 459165024 6 = true := W_cons 9 29 459165024 6 rfl rfl w3688 w3687
theorem w3691 : W 8 459165024 6 = true := W_cons 8 23 459165024 6 rfl rfl w3690 w3689
theorem w3693 : W 7 459165024 6 = true := W_cons 7 19 459165024 6 rfl rfl w3692 w3691
theorem w3695 : W 6 459165024 6 = true := W_cons 6 17 459165024 6 rfl rfl w3694 w3693
theorem w3697 : W 5 459165024 6 = true := W_cons 5 13 459165024 6 rfl rfl w3696 w3695
theorem w3699 : W 4 459165024 6 = true := W_cons 4 11 459165024 6 rfl rfl w3698 w3697
theorem w3701 : W 3 459165024 6 = true := W_cons 3 7 459165024 6 rfl rfl w3700 w3699
theorem w3703 : W 2 459165024 6 = true := W_cons 2 5 459165024 6 rfl rfl w3702 w3701
theorem w3706 : PW 1 3 2 49 1377495072 = true := PW_step 1 3 2 48 1377495072 rfl w3704 w3705
theorem w3707 : PW 1 3 2 50 459165024 = true := PW_step 1 3 2 49 459165024 rfl w3703 w3706
theorem w3708 : PW 1 3 2 51 153055008 = true := PW_step 1 3 2 50 153055008 rfl w3684 w3707
theorem w3709 : PW 1 3 2 52 51018336 = true := PW_step 1 3 2 51 51018336 rfl w3677 w3708
theorem w3710 : PW 1 3 2 53 17006112 = true := PW_step 1 3 2 52 17006112 rfl w3672 w3709
theorem w3711 : PW 1 3 2 54 5668704 = true := PW_step 1 3 2 53 5668704 rfl w3665 w3710
theorem w3712 : PW 1 3 2 55 1889568 = true := PW_step 1 3 2 54 1889568 rfl w3656 w3711
theorem w3713 : PW 1 3 2 56 629856 = true := PW_step 1 3 2 55 629856 rfl w3643 w3712
theorem w3714 : PW 1 3 2 57 209952 = true := PW_step 1 3 2 56 209952 rfl w3626 w3713
theorem w3715 : PW 1 3 2 58 69984 = true := PW_step 1 3 2 57 69984 rfl w3595 w3714
theorem w3716 : PW 1 3 2 59 23328 = true := PW_step 1 3 2 58 23328 rfl w3576 w3715
theorem w3717 : PW 1 3 2 60 7776 = true := PW_step 1 3 2 59 7776 rfl w3555 w3716
theorem w3718 : PW 1 3 2 61 2592 = true := PW_step 1 3 2 60 2592 rfl w3532 w3717
theorem w3719 : PW 1 3 2 62 864 = true := PW_step 1 3 2 61 864 rfl w3503 w3718
theorem w3720 : PW 1 3 2 63 288 = true := PW_step 1 3 2 62 288 rfl w3470 w3719
theorem w3721 : PW 1 3 2 64 96 = true := PW_step 1 3 2 63 96 rfl w3431 w3720
theorem w3724 : W 4 160 10 = true := W_cons 4 11 160 10 rfl rfl w3722 w3723
theorem w3726 : W 3 160 10 = true := W_cons 3 7 160 10 rfl rfl w3725 w3724
theorem w3729 : W 6 800 10 = true := W_cons 6 17 800 10 rfl rfl w3727 w3728
theorem w3731 : W 5 800 10 = true := W_cons 5 13 800 10 rfl rfl w3730 w3729
theorem w3733 : W 4 800 10 = true := W_cons 4 11 800 10 rfl rfl w3732 w3731
theorem w3735 : W 3 800 10 = true := W_cons 3 7 800 10 rfl rfl w3734 w3733
theorem w3738 : W 4 4000 10 = true := W_cons 4 11 4000 10 rfl rfl w3736 w3737
theorem w3740 : W 3 4000 10 = true := W_cons 3 7 4000 10 rfl rfl w3739 w3738
theorem w3743 : W 4 20000 10 = true := W_cons 4 11 20000 10 rfl rfl w3741 w3742
theorem w3745 : W 3 20000 10 = true := W_cons 3 7 20000 10 rfl rfl w3744 w3743
theorem w3748 : W 4 100000 10 = true := W_cons 4 11 100000 10 rfl rfl w3746 w3747
theorem w3750 : W 3 100000 10 = true := W_cons 3 7 100000 10 rfl rfl w3749 w3748
theorem w3753 : W 5 500000 10 = true := W_cons 5 13 500000 10 rfl rfl w3751 w3752
theorem w3755 : W 4 500000 10 = true := W_cons 4 11 500000 10 rfl rfl w3754 w3753
theorem w3757 : W 3 500000 10 = true := W_cons 3 7 500000 10 rfl rfl w3756 w3755
theorem w3760 : W 3 2500000 10 = true := W_cons 3 7 2500000 10 rfl rfl w3758 w3759
theorem w3763 : W 3 12500000 10 = true := W_cons 3 7 12500000 10 rfl rfl w3761 w3762
theorem w3766 : PW 2 5 2 55 312500000 = true := PW_step 2 5 2 54 312500000 rfl w3764 w3765
theorem w3768 : PW 2 5 2 56 62500000 = true := PW_step 2 5 2 55 62500000 rfl w3767 w3766
theorem w3769 : PW 2 5 2 57 12500000 = true := PW_step 2 5 2 56 12500000 rfl w3763 w3768
theorem w3770 : PW 2 5 2 58 2500000 = true := PW_step 2 5 2 57 2500000 rfl w3760 w3769
theorem w3771 : PW 2 5 2 59 500000 = true := PW_step 2 5 2 58 500000 rfl w3757 w3770
theorem w3772 : PW 2 5 2 60 100000 = true := PW_step 2 5 2 59 100000 rfl w3750 w3771
theorem w3773 : PW 2 5 2 61 20000 = true := PW_step 2 5 2 60 20000 rfl w3745 w3772
theorem w3774 : PW 2 5 2 62 4000 = true := PW_step 2 5 2 61 4000 rfl w3740 w3773
theorem w3775 : PW 2 5 2 63 800 = true := PW_step 2 5 2 62 800 rfl w3735 w3774
theorem w3776 : PW 2 5 2 64 160 = true := PW_step 2 5 2 63 160 rfl w3726 w3775
theorem w3779 : W 4 1568 14 = true := W_cons 4 11 1568 14 rfl rfl w3777 w3778
theorem w3782 : PW 3 7 2 57 184473632 = true := PW_step 3 7 2 56 184473632 rfl w3780 w3781
theorem w3784 : PW 3 7 2 58 26353376 = true := PW_step 3 7 2 57 26353376 rfl w3783 w3782
theorem w3786 : PW 3 7 2 59 3764768 = true := PW_step 3 7 2 58 3764768 rfl w3785 w3784
theorem w3788 : PW 3 7 2 60 537824 = true := PW_step 3 7 2 59 537824 rfl w3787 w3786
theorem w3790 : PW 3 7 2 61 76832 = true := PW_step 3 7 2 60 76832 rfl w3789 w3788
theorem w3792 : PW 3 7 2 62 10976 = true := PW_step 3 7 2 61 10976 rfl w3791 w3790
theorem w3793 : PW 3 7 2 63 1568 = true := PW_step 3 7 2 62 1568 rfl w3779 w3792
theorem w3795 : PW 3 7 2 64 224 = true := PW_step 3 7 2 63 224 rfl w3794 w3793
theorem w3798 : PW 4 11 2 61 468512 = true := PW_step 4 11 2 60 468512 rfl w3796 w3797
theorem w3800 : PW 4 11 2 62 42592 = true := PW_step 4 11 2 61 42592 rfl w3799 w3798
theorem w3802 : PW 4 11 2 63 3872 = true := PW_step 4 11 2 62 3872 rfl w3801 w3800
theorem w3804 : PW 4 11 2 64 352 = true := PW_step 4 11 2 63 352 rfl w3803 w3802
theorem w3807 : PW 5 13 2 62 70304 = true := PW_step 5 13 2 61 70304 rfl w3805 w3806
theorem w3809 : PW 5 13 2 63 5408 = true := PW_step 5 13 2 62 5408 rfl w3808 w3807
theorem w3811 : PW 5 13 2 64 416 = true := PW_step 5 13 2 63 416 rfl w3810 w3809
theorem w3814 : W 181 32 2 = true := W_cons 181 1091 32 2 rfl rfl w3812 w3813
theorem w3816 : W 180 32 2 = true := W_cons 180 1087 32 2 rfl rfl w3815 w3814
theorem w3818 : W 179 32 2 = true := W_cons 179 1069 32 2 rfl rfl w3817 w3816
theorem w3820 : W 178 32 2 = true := W_cons 178 1063 32 2 rfl rfl w3819 w3818
theorem w3822 : W 177 32 2 = true := W_cons 177 1061 32 2 rfl rfl w3821 w3820
theorem w3824 : W 176 32 2 = true := W_cons 176 1051 32 2 rfl rfl w3823 w3822
theorem w3826 : W 175 32 2 = true := W_cons 175 1049 32 2 rfl rfl w3825 w3824
theorem w3828 : W 174 32 2 = true := W_cons 174 1039 32 2 rfl rfl w3827 w3826
theorem w3830 : W 173 32 2 = true := W_cons 173 1033 32 2 rfl rfl w3829 w3828
theorem w3832 : W 172 32 2 = true := W_cons 172 1031 32 2 rfl rfl w3831 w3830
theorem w3834 : W 171 32 2 = true := W_cons 171 1021 32 2 rfl rfl w3833 w3832
theorem w3836 : W 170 32 2 = true := W_cons 170 1019 32 2 rfl rfl w3835 w3834
theorem w3838 : W 169 32 2 = true := W_cons 169 1013 32 2 rfl rfl w3837 w3836
theorem w3840 : W 168 32 2 = true := W_cons 168 1009 32 2 rfl rfl w3839 w3838
theorem w3842 : W 167 32 2 = true := W_cons 167 997 32 2 rfl rfl w3841 w3840
theorem w3844 : W 166 32 2 = true := W_cons 166 991 32 2 rfl rfl w3843 w3842
theorem w3846 : W 165 32 2 = true := W_cons 165 983 32 2 rfl rfl w3845 w3844
theorem w3848 : W 164 32 2 = true := W_cons 164 977 32 2 rfl rfl w3847 w3846
theorem w3850 : W 163 32 2 = true := W_cons 163 971 32 2 rfl rfl w3849 w3848
theorem w3852 : W 162 32 2 = true := W_cons 162 967 32 2 rfl rfl w3851 w3850
theorem w3854 : W 161 32 2 = true := W_cons 161 953 32 2 rfl rfl w3853 w3852
theorem w3856 : W 160 32 2 = true := W_cons 160 947 32 2 rfl rfl w3855 w3854
theorem w3858 : W 159 32 2 = true := W_cons 159 941 32 2 rfl rfl w3857 w3856
theorem w3860 : W 158 32 2 = true := W_cons 158 937 32 2 rfl rfl w3859 w3858
theorem w3862 : W 157 32 2 = true := W_cons 157 929 32 2 rfl rfl w3861 w3860
theorem w3864 : W 156 32 2 = true := W_cons 156 919 32 2 rfl rfl w3863 w3862
theorem w3866 : W 155 32 2 = true := W_cons 155 911 32 2 rfl rfl w3865 w3864
theorem w3868 : W 154 32 2 = true := W_cons 154 907 32 2 rfl rfl w3867 w3866
theorem w3870 : W 153 32 2 = true := W_cons 153 887 32 2 rfl rfl w3869 w3868
theorem w3872 : W 152 32 2 = true := W_cons 152 883 32 2 rfl rfl w3871 w3870
theorem w3874 : W 151 32 2 = true := W_cons 151 881 32 2 rfl rfl w3873 w3872
theorem w3876 : W 150 32 2 = true := W_cons 150 877 32 2 rfl rfl w3875 w3874
theorem w3878 : W 149 32 2 = true := W_cons 149 863 32 2 rfl rfl w3877 w3876
theorem w3880 : W 148 32 2 = true := W_cons 148 859 32 2 rfl rfl w3879 w3878
theorem w3882 : W 147 32 2 = true := W_cons 147 857 32 2 rfl rfl w3881 w3880
theorem w3884 : W 146 32 2 = true := W_cons 146 853 32 2 rfl rfl w3883 w3882
theorem w3886 : W 145 32 2 = true := W_cons 145 839 32 2 rfl rfl w3885 w3884
theorem w3888 : W 144 32 2 = true := W_cons 144 829 32 2 rfl rfl w3887 w3886
theorem w3890 : W 143 32 2 = true := W_cons 143 827 32 2 rfl rfl w3889 w3888
theorem w3892 : W 142 32 2 = true := W_cons 142 823 32 2 rfl rfl w3891 w3890
theorem w3894 : W 141 32 2 = true := W_cons 141 821 32 2 rfl rfl w3893 w3892
theorem w3896 : W 140 32 2 = true := W_cons 140 811 32 2 rfl rfl w3895 w3894
theorem w3898 : W 139 32 2 = true := W_cons 139 809 32 2 rfl rfl w3897 w3896
theorem w3900 : W 138 32 2 = true := W_cons 138 797 32 2 rfl rfl w3899 w3898
theorem w3902 : W 137 32 2 = true := W_cons 137 787 32 2 rfl rfl w3901 w3900
theorem w3904 : W 136 32 2 = true := W_cons 136 773 32 2 rfl rfl w3903 w3902
theorem w3906 : W 135 32 2 = true := W_cons 135 769 32 2 rfl rfl w3905 w3904
theorem w3908 : W 134 32 2 = true := W_cons 134 761 32 2 rfl rfl w3907 w3906
theorem w3910 : W 133 32 2 = true := W_cons 133 757 32 2 rfl rfl w3909 w3908
theorem w3912 : W 132 32 2 = true := W_cons 132 751 32 2 rfl rfl w3911 w3910
theorem w3914 : W 131 32 2 = true := W_cons 131 743 32 2 rfl rfl w3913 w3912
theorem w3916 : W 130 32 2 = true := W_cons 130 739 32 2 rfl rfl w3915 w3914
theorem w3918 : W 129 32 2 = true := W_cons 129 733 32 2 rfl rfl w3917 w3916
theorem w3920 : W 128 32 2 = true := W_cons 128 727 32 2 rfl rfl w3919 w3918
theorem w3922 : W 127 32 2 = true := W_cons 127 719 32 2 rfl rfl w3921 w3920
theorem w3924 : W 126 32 2 = true := W_cons 126 709 32 2 rfl rfl w3923 w3922
theorem w3926 : W 125 32 2 = true := W_cons 125 701 32 2 rfl rfl w3925 w3924
theorem w3928 : W 124 32 2 = true := W_cons 124 691 32 2 rfl rfl w3927 w3926
theorem w3930 : W 123 32 2 = true := W_cons 123 683 32 2 rfl rfl w3929 w3928
theorem w3932 : W 122 32 2 = true := W_cons 122 677 32 2 rfl rfl w3931 w3930
theorem w3934 : W 121 32 2 = true := W_cons 121 673 32 2 rfl rfl w3933 w3932
theorem w3936 : W 120 32 2 = true := W_cons 120 661 32 2 rfl rfl w3935 w3934
theorem w3938 : W 119 32 2 = true := W_cons 119 659 32 2 rfl rfl w3937 w3936
theorem w3940 : W 118 32 2 = true := W_cons 118 653 32 2 rfl rfl w3939 w3938
theorem w3942 : W 117 32 2 = true := W_cons 117 647 32 2 rfl rfl w3941 w3940
theorem w3944 : W 116 32 2 = true := W_cons 116 643 32 2 rfl rfl w3943 w3942
theorem w3946 : W 115 32 2 = true := W_cons 115 641 32 2 rfl rfl w3945 w3944
theorem w3948 : W 114 32 2 = true := W_cons 114 631 32 2 rfl rfl w3947 w3946
theorem w3950 : W 113 32 2 = true := W_cons 113 619 32 2 rfl rfl w3949 w3948
theorem w3952 : W 112 32 2 = true := W_cons 112 617 32 2 rfl rfl w3951 w3950
theorem w3954 : W 111 32 2 = true := W_cons 111 613 32 2 rfl rfl w3953 w3952
theorem w3956 : W 110 32 2 = true := W_cons 110 607 32 2 rfl rfl w3955 w3954
theorem w3958 : W 109 32 2 = true := W_cons 109 601 32 2 rfl rfl w3957 w3956
theorem w3960 : W 108 32 2 = true := W_cons 108 599 32 2 rfl rfl w3959 w3958
theorem w3962 : W 107 32 2 = true := W_cons 107 593 32 2 rfl rfl w3961 w3960
theorem w3964 : W 106 32 2 = true := W_cons 106 587 32 2 rfl rfl w3963 w3962
theorem w3966 : W 105 32 2 = true := W_cons 105 577 32 2 rfl rfl w3965 w3964
theorem w3968 : W 104 32 2 = true := W_cons 104 571 32 2 rfl rfl w3967 w3966
theorem w3970 : W 103 32 2 = true := W_cons 103 569 32 2 rfl rfl w3969 w3968
theorem w3972 : W 102 32 2 = true := W_cons 102 563 32 2 rfl rfl w3971 w3970
theorem w3974 : W 101 32 2 = true := W_cons 101 557 32 2 rfl rfl w3973 w3972
theorem w3976 : W 100 32 2 = true := W_cons 100 547 32 2 rfl rfl w3975 w3974
theorem w3978 : W 99 32 2 = true := W_cons 99 541 32 2 rfl rfl w3977 w3976
theorem w3980 : W 98 32 2 = true := W_cons 98 523 32 2 rfl rfl w3979 w3978
theorem w3982 : W 97 32 2 = true := W_cons 97 521 32 2 rfl rfl w3981 w3980
theorem w3984 : W 96 32 2 = true := W_cons 96 509 32 2 rfl rfl w3983 w3982
theorem w3986 : W 95 32 2 = true := W_cons 95 503 32 2 rfl rfl w3985 w3984
theorem w3988 : W 94 32 2 = true := W_cons 94 499 32 2 rfl rfl w3987 w3986
theorem w3990 : W 93 32 2 = true := W_cons 93 491 32 2 rfl rfl w3989 w3988
theorem w3992 : W 92 32 2 = true := W_cons 92 487 32 2 rfl rfl w3991 w3990
theorem w3994 : W 91 32 2 = true := W_cons 91 479 32 2 rfl rfl w3993 w3992
theorem w3996 : W 90 32 2 = true := W_cons 90 467 32 2 rfl rfl w3995 w3994
theorem w3998 : W 89 32 2 = true := W_cons 89 463 32 2 rfl rfl w3997 w3996
theorem w4000 : W 88 32 2 = true := W_cons 88 461 32 2 rfl rfl w3999 w3998
theorem w4002 : W 87 32 2 = true := W_cons 87 457 32 2 rfl rfl w4001 w4000
theorem w4004 : W 86 32 2 = true := W_cons 86 449 32 2 rfl rfl w4003 w4002
theorem w4006 : W 85 32 2 = true := W_cons 85 443 32 2 rfl rfl w4005 w4004
theorem w4008 : W 84 32 2 = true := W_cons 84 439 32 2 rfl rfl w4007 w4006
theorem w4010 : W 83 32 2 = true := W_cons 83 433 32 2 rfl rfl w4009 w4008
theorem w4012 : W 82 32 2 = true := W_cons 82 431 32 2 rfl rfl w4011 w4010
theorem w4014 : W 81 32 2 = true := W_cons 81 421 32 2 rfl rfl w4013 w4012
theorem w4016 : W 80 32 2 = true := W_cons 80 419 32 2 rfl rfl w4015 w4014
theorem w4018 : W 79 32 2 = true := W_cons 79 409 32 2 rfl rfl w4017 w4016
theorem w4020 : W 78 32 2 = true := W_cons 78 401 32 2 rfl rfl w4019 w4018
theorem w4022 : W 77 32 2 = true := W_cons 77 397 32 2 rfl rfl w4021 w4020
theorem w4024 : W 76 32 2 = true := W_cons 76 389 32 2 rfl rfl w4023 w4022
theorem w4026 : W 75 32 2 = true := W_cons 75 383 32 2 rfl rfl w4025 w4024
theorem w4028 : W 74 32 2 = true := W_cons 74 379 32 2 rfl rfl w4027 w4026
theorem w4030 : W 73 32 2 = true := W_cons 73 373 32 2 rfl rfl w4029 w4028
theorem w4032 : W 72 32 2 = true := W_cons 72 367 32 2 rfl rfl w4031 w4030
theorem w4034 : W 71 32 2 = true := W_cons 71 359 32 2 rfl rfl w4033 w4032
theorem w4036 : W 70 32 2 = true := W_cons 70 353 32 2 rfl rfl w4035 w4034
theorem w4038 : W 69 32 2 = true := W_cons 69 349 32 2 rfl rfl w4037 w4036
theorem w4040 : W 68 32 2 = true := W_cons 68 347 32 2 rfl rfl w4039 w4038
theorem w4042 : W 67 32 2 = true := W_cons 67 337 32 2 rfl rfl w4041 w4040
theorem w4044 : W 66 32 2 = true := W_cons 66 331 32 2 rfl rfl w4043 w4042
theorem w4046 : W 65 32 2 = true := W_cons 65 317 32 2 rfl rfl w4045 w4044
theorem w4048 : W 64 32 2 = true := W_cons 64 313 32 2 rfl rfl w4047 w4046
theorem w4050 : W 63 32 2 = true := W_cons 63 311 32 2 rfl rfl w4049 w4048
theorem w4052 : W 62 32 2 = true := W_cons 62 307 32 2 rfl rfl w4051 w4050
theorem w4054 : W 61 32 2 = true := W_cons 61 293 32 2 rfl rfl w4053 w4052
theorem w4056 : W 60 32 2 = true := W_cons 60 283 32 2 rfl rfl w4055 w4054
theorem w4058 : W 59 32 2 = true := W_cons 59 281 32 2 rfl rfl w4057 w4056
theorem w4060 : W 58 32 2 = true := W_cons 58 277 32 2 rfl rfl w4059 w4058
theorem w4062 : W 57 32 2 = true := W_cons 57 271 32 2 rfl rfl w4061 w4060
theorem w4064 : W 56 32 2 = true := W_cons 56 269 32 2 rfl rfl w4063 w4062
theorem w4066 : W 55 32 2 = true := W_cons 55 263 32 2 rfl rfl w4065 w4064
theorem w4068 : W 54 32 2 = true := W_cons 54 257 32 2 rfl rfl w4067 w4066
theorem w4070 : W 53 32 2 = true := W_cons 53 251 32 2 rfl rfl w4069 w4068
theorem w4072 : W 52 32 2 = true := W_cons 52 241 32 2 rfl rfl w4071 w4070
theorem w4074 : W 51 32 2 = true := W_cons 51 239 32 2 rfl rfl w4073 w4072
theorem w4076 : W 50 32 2 = true := W_cons 50 233 32 2 rfl rfl w4075 w4074
theorem w4078 : W 49 32 2 = true := W_cons 49 229 32 2 rfl rfl w4077 w4076
theorem w4080 : W 48 32 2 = true := W_cons 48 227 32 2 rfl rfl w4079 w4078
theorem w4082 : W 47 32 2 = true := W_cons 47 223 32 2 rfl rfl w4081 w4080
theorem w4084 : W 46 32 2 = true := W_cons 46 211 32 2 rfl rfl w4083 w4082
theorem w4086 : W 45 32 2 = true := W_cons 45 199 32 2 rfl rfl w4085 w4084
theorem w4088 : W 44 32 2 = true := W_cons 44 197 32 2 rfl rfl w4087 w4086
theorem w4090 : W 43 32 2 = true := W_cons 43 193 32 2 rfl rfl w4089 w4088
theorem w4092 : W 42 32 2 = true := W_cons 42 191 32 2 rfl rfl w4091 w4090
theorem w4094 : W 41 32 2 = true := W_cons 41 181 32 2 rfl rfl w4093 w4092
theorem w4096 : W 40 32 2 = true := W_cons 40 179 32 2 rfl rfl w4095 w4094
theorem w4098 : W 39 32 2 = true := W_cons 39 173 32 2 rfl rfl w4097 w4096
theorem w4100 : W 38 32 2 = true := W_cons 38 167 32 2 rfl rfl w4099 w4098
theorem w4102 : W 37 32 2 = true := W_cons 37 163 32 2 rfl rfl w4101 w4100
theorem w4104 : W 36 32 2 = true := W_cons 36 157 32 2 rfl rfl w4103 w4102
theorem w4106 : W 35 32 2 = true := W_cons 35 151 32 2 rfl rfl w4105 w4104
theorem w4108 : W 34 32 2 = true := W_cons 34 149 32 2 rfl rfl w4107 w4106
theorem w4110 : W 33 32 2 = true := W_cons 33 139 32 2 rfl rfl w4109 w4108
theorem w4112 : W 32 32 2 = true := W_cons 32 137 32 2 rfl rfl w4111 w4110
theorem w4114 : W 31 32 2 = true := W_cons 31 131 32 2 rfl rfl w4113 w4112
theorem w4116 : W 30 32 2 = true := W_cons 30 127 32 2 rfl rfl w4115 w4114
theorem w4118 : W 29 32 2 = true := W_cons 29 113 32 2 rfl rfl w4117 w4116
theorem w4120 : W 28 32 2 = true := W_cons 28 109 32 2 rfl rfl w4119 w4118
theorem w4122 : W 27 32 2 = true := W_cons 27 107 32 2 rfl rfl w4121 w4120
theorem w4124 : W 26 32 2 = true := W_cons 26 103 32 2 rfl rfl w4123 w4122
theorem w4126 : W 25 32 2 = true := W_cons 25 101 32 2 rfl rfl w4125 w4124
theorem w4128 : W 24 32 2 = true := W_cons 24 97 32 2 rfl rfl w4127 w4126
theorem w4130 : W 23 32 2 = true := W_cons 23 89 32 2 rfl rfl w4129 w4128
theorem w4132 : W 22 32 2 = true := W_cons 22 83 32 2 rfl rfl w4131 w4130
theorem w4134 : W 21 32 2 = true := W_cons 21 79 32 2 rfl rfl w4133 w4132
theorem w4136 : W 20 32 2 = true := W_cons 20 73 32 2 rfl rfl w4135 w4134
theorem w4138 : W 19 32 2 = true := W_cons 19 71 32 2 rfl rfl w4137 w4136
theorem w4140 : W 18 32 2 = true := W_cons 18 67 32 2 rfl rfl w4139 w4138
theorem w4142 : W 17 32 2 = true := W_cons 17 61 32 2 rfl rfl w4141 w4140
theorem w4144 : W 16 32 2 = true := W_cons 16 59 32 2 rfl rfl w4143 w4142
theorem w4146 : W 15 32 2 = true := W_cons 15 53 32 2 rfl rfl w4145 w4144
theorem w4148 : W 14 32 2 = true := W_cons 14 47 32 2 rfl rfl w4147 w4146
theorem w4150 : W 13 32 2 = true := W_cons 13 43 32 2 rfl rfl w4149 w4148
theorem w4152 : W 12 32 2 = true := W_cons 12 41 32 2 rfl rfl w4151 w4150
theorem w4154 : W 11 32 2 = true := W_cons 11 37 32 2 rfl rfl w4153 w4152
theorem w4156 : W 10 32 2 = true := W_cons 10 31 32 2 rfl rfl w4155 w4154
theorem w4158 : W 9 32 2 = true := W_cons 9 29 32 2 rfl rfl w4157 w4156
theorem w4160 : W 8 32 2 = true := W_cons 8 23 32 2 rfl rfl w4159 w4158
theorem w4162 : W 7 32 2 = true := W_cons 7 19 32 2 rfl rfl w4161 w4160
theorem w4164 : W 6 32 2 = true := W_cons 6 17 32 2 rfl rfl w4163 w4162
theorem w4165 : W 5 32 2 = true := W_cons 5 13 32 2 rfl rfl w3811 w4164
theorem w4166 : W 4 32 2 = true := W_cons 4 11 32 2 rfl rfl w3804 w4165
theorem w4167 : W 3 32 2 = true := W_cons 3 7 32 2 rfl rfl w3795 w4166
theorem w4168 : W 2 32 2 = true := W_cons 2 5 32 2 rfl rfl w3776 w4167
theorem w4169 : W 1 32 2 = true := W_cons 1 3 32 2 rfl rfl w3721 w4168
theorem w4172 : PW 2 5 6 57 75000000 = true := PW_step 2 5 6 56 75000000 rfl w4170 w4171
theorem w4174 : PW 2 5 6 58 15000000 = true := PW_step 2 5 6 57 15000000 rfl w4173 w4172
theorem w4176 : PW 2 5 6 59 3000000 = true := PW_step 2 5 6 58 3000000 rfl w4175 w4174
theorem w4178 : PW 2 5 6 60 600000 = true := PW_step 2 5 6 59 600000 rfl w4177 w4176
theorem w4180 : PW 2 5 6 61 120000 = true := PW_step 2 5 6 60 120000 rfl w4179 w4178
theorem w4182 : PW 2 5 6 62 24000 = true := PW_step 2 5 6 61 24000 rfl w4181 w4180
theorem w4184 : PW 2 5 6 63 4800 = true := PW_step 2 5 6 62 4800 rfl w4183 w4182
theorem w4186 : PW 2 5 6 64 960 = true := PW_step 2 5 6 63 960 rfl w4185 w4184
theorem w4189 : PW 3 7 6 62 65856 = true := PW_step 3 7 6 61 65856 rfl w4187 w4188
theorem w4191 : PW 3 7 6 63 9408 = true := PW_step 3 7 6 62 9408 rfl w4190 w4189
theorem w4193 : PW 3 7 6 64 1344 = true := PW_step 3 7 6 63 1344 rfl w4192 w4191
theorem w4196 : W 17 192 6 = true := W_cons 17 61 192 6 rfl rfl w4194 w4195
theorem w4198 : W 16 192 6 = true := W_cons 16 59 192 6 rfl rfl w4197 w4196
theorem w4200 : W 15 192 6 = true := W_cons 15 53 192 6 rfl rfl w4199 w4198
theorem w4202 : W 14 192 6 = true := W_cons 14 47 192 6 rfl rfl w4201 w4200
theorem w4204 : W 13 192 6 = true := W_cons 13 43 192 6 rfl rfl w4203 w4202
theorem w4206 : W 12 192 6 = true := W_cons 12 41 192 6 rfl rfl w4205 w4204
theorem w4208 : W 11 192 6 = true := W_cons 11 37 192 6 rfl rfl w4207 w4206
theorem w4210 : W 10 192 6 = true := W_cons 10 31 192 6 rfl rfl w4209 w4208
theorem w4212 : W 9 192 6 = true := W_cons 9 29 192 6 rfl rfl w4211 w4210
theorem w4214 : W 8 192 6 = true := W_cons 8 23 192 6 rfl rfl w4213 w4212
theorem w4216 : W 7 192 6 = true := W_cons 7 19 192 6 rfl rfl w4215 w4214
theorem w4218 : W 6 192 6 = true := W_cons 6 17 192 6 rfl rfl w4217 w4216
theorem w4220 : W 5 192 6 = true := W_cons 5 13 192 6 rfl rfl w4219 w4218
theorem w4222 : W 4 192 6 = true := W_cons 4 11 192 6 rfl rfl w4221 w4220
theorem w4223 : W 3 192 6 = true := W_cons 3 7 192 6 rfl rfl w4193 w4222
theorem w4224 : W 2 192 6 = true := W_cons 2 5 192 6 rfl rfl w4186 w4223
theorem w4227 : PW 2 5 6 58 45000000 = true := PW_step 2 5 6 57 45000000 rfl w4225 w4226
theorem w4229 : PW 2 5 6 59 9000000 = true := PW_step 2 5 6 58 9000000 rfl w4228 w4227
theorem w4231 : PW 2 5 6 60 1800000 = true := PW_step 2 5 6 59 1800000 rfl w4230 w4229
theorem w4233 : PW 2 5 6 61 360000 = true := PW_step 2 5 6 60 360000 rfl w4232 w4231
theorem w4235 : PW 2 5 6 62 72000 = true := PW_step 2 5 6 61 72000 rfl w4234 w4233
theorem w4237 : PW 2 5 6 63 14400 = true := PW_step 2 5 6 62 14400 rfl w4236 w4235
theorem w4239 : PW 2 5 6 64 2880 = true := PW_step 2 5 6 63 2880 rfl w4238 w4237
theorem w4242 : PW 3 7 6 62 197568 = true := PW_step 3 7 6 61 197568 rfl w4240 w4241
theorem w4244 : PW 3 7 6 63 28224 = true := PW_step 3 7 6 62 28224 rfl w4243 w4242
theorem w4246 : PW 3 7 6 64 4032 = true := PW_step 3 7 6 63 4032 rfl w4245 w4244
theorem w4249 : W 8 576 6 = true := W_cons 8 23 576 6 rfl rfl w4247 w4248
theorem w4251 : W 7 576 6 = true := W_cons 7 19 576 6 rfl rfl w4250 w4249
theorem w4253 : W 6 576 6 = true := W_cons 6 17 576 6 rfl rfl w4252 w4251
theorem w4255 : W 5 576 6 = true := W_cons 5 13 576 6 rfl rfl w4254 w4253
theorem w4257 : W 4 576 6 = true := W_cons 4 11 576 6 rfl rfl w4256 w4255
theorem w4258 : W 3 576 6 = true := W_cons 3 7 576 6 rfl rfl w4246 w4257
theorem w4259 : W 2 576 6 = true := W_cons 2 5 576 6 rfl rfl w4239 w4258
theorem w4262 : PW 2 5 6 59 27000000 = true := PW_step 2 5 6 58 27000000 rfl w4260 w4261
theorem w4264 : PW 2 5 6 60 5400000 = true := PW_step 2 5 6 59 5400000 rfl w4263 w4262
theorem w4266 : PW 2 5 6 61 1080000 = true := PW_step 2 5 6 60 1080000 rfl w4265 w4264
theorem w4268 : PW 2 5 6 62 216000 = true := PW_step 2 5 6 61 216000 rfl w4267 w4266
theorem w4270 : PW 2 5 6 63 43200 = true := PW_step 2 5 6 62 43200 rfl w4269 w4268
theorem w4272 : PW 2 5 6 64 8640 = true := PW_step 2 5 6 63 8640 rfl w4271 w4270
theorem w4275 : PW 3 7 6 63 84672 = true := PW_step 3 7 6 62 84672 rfl w4273 w4274
theorem w4277 : PW 3 7 6 64 12096 = true := PW_step 3 7 6 63 12096 rfl w4276 w4275
theorem w4280 : W 6 1728 6 = true := W_cons 6 17 1728 6 rfl rfl w4278 w4279
theorem w4282 : W 5 1728 6 = true := W_cons 5 13 1728 6 rfl rfl w4281 w4280
theorem w4284 : W 4 1728 6 = true := W_cons 4 11 1728 6 rfl rfl w4283 w4282
theorem w4285 : W 3 1728 6 = true := W_cons 3 7 1728 6 rfl rfl w4277 w4284
theorem w4286 : W 2 1728 6 = true := W_cons 2 5 1728 6 rfl rfl w4272 w4285
theorem w4289 : PW 2 5 6 60 16200000 = true := PW_step 2 5 6 59 16200000 rfl w4287 w4288
theorem w4291 : PW 2 5 6 61 3240000 = true := PW_step 2 5 6 60 3240000 rfl w4290 w4289
theorem w4293 : PW 2 5 6 62 648000 = true := PW_step 2 5 6 61 648000 rfl w4292 w4291
theorem w4295 : PW 2 5 6 63 129600 = true := PW_step 2 5 6 62 129600 rfl w4294 w4293
theorem w4297 : PW 2 5 6 64 25920 = true := PW_step 2 5 6 63 25920 rfl w4296 w4295
theorem w4300 : PW 3 7 6 63 254016 = true := PW_step 3 7 6 62 254016 rfl w4298 w4299
theorem w4302 : PW 3 7 6 64 36288 = true := PW_step 3 7 6 63 36288 rfl w4301 w4300
theorem w4305 : W 6 5184 6 = true := W_cons 6 17 5184 6 rfl rfl w4303 w4304
theorem w4307 : W 5 5184 6 = true := W_cons 5 13 5184 6 rfl rfl w4306 w4305
theorem w4309 : W 4 5184 6 = true := W_cons 4 11 5184 6 rfl rfl w4308 w4307
theorem w4310 : W 3 5184 6 = true := W_cons 3 7 5184 6 rfl rfl w4302 w4309
theorem w4311 : W 2 5184 6 = true := W_cons 2 5 5184 6 rfl rfl w4297 w4310
theorem w4314 : PW 2 5 6 60 48600000 = true := PW_step 2 5 6 59 48600000 rfl w4312 w4313
theorem w4316 : PW 2 5 6 61 9720000 = true := PW_step 2 5 6 60 9720000 rfl w4315 w4314
theorem w4318 : PW 2 5 6 62 1944000 = true := PW_step 2 5 6 61 1944000 rfl w4317 w4316
theorem w4320 : PW 2 5 6 63 388800 = true := PW_step 2 5 6 62 388800 rfl w4319 w4318
theorem w4322 : PW 2 5 6 64 77760 = true := PW_step 2 5 6 63 77760 rfl w4321 w4320
theorem w4325 : PW 3 7 6 64 108864 = true := PW_step 3 7 6 63 108864 rfl w4323 w4324
theorem w4328 : W 6 15552 6 = true := W_cons 6 17 15552 6 rfl rfl w4326 w4327
theorem w4330 : W 5 15552 6 = true := W_cons 5 13 15552 6 rfl rfl w4329 w4328
theorem w4332 : W 4 15552 6 = true := W_cons 4 11 15552 6 rfl rfl w4331 w4330
theorem w4333 : W 3 15552 6 = true := W_cons 3 7 15552 6 rfl rfl w4325 w4332
theorem w4334 : W 2 15552 6 = true := W_cons 2 5 15552 6 rfl rfl w4322 w4333
theorem w4337 : PW 2 5 6 61 29160000 = true := PW_step 2 5 6 60 29160000 rfl w4335 w4336
theorem w4339 : PW 2 5 6 62 5832000 = true := PW_step 2 5 6 61 5832000 rfl w4338 w4337
theorem w4341 : PW 2 5 6 63 1166400 = true := PW_step 2 5 6 62 1166400 rfl w4340 w4339
theorem w4343 : PW 2 5 6 64 233280 = true := PW_step 2 5 6 63 233280 rfl w4342 w4341
theorem w4346 : PW 3 7 6 64 326592 = true := PW_step 3 7 6 63 326592 rfl w4344 w4345
theorem w4349 : W 6 46656 6 = true := W_cons 6 17 46656 6 rfl rfl w4347 w4348
theorem w4351 : W 5 46656 6 = true := W_cons 5 13 46656 6 rfl rfl w4350 w4349
theorem w4353 : W 4 46656 6 = true := W_cons 4 11 46656 6 rfl rfl w4352 w4351
theorem w4354 : W 3 46656 6 = true := W_cons 3 7 46656 6 rfl rfl w4346 w4353
theorem w4355 : W 2 46656 6 = true := W_cons 2 5 46656 6 rfl rfl w4343 w4354
theorem w4358 : PW 2 5 6 62 17496000 = true := PW_step 2 5 6 61 17496000 rfl w4356 w4357
theorem w4360 : PW 2 5 6 63 3499200 = true := PW_step 2 5 6 62 3499200 rfl w4359 w4358
theorem w4362 : PW 2 5 6 64 699840 = true := PW_step 2 5 6 63 699840 rfl w4361 w4360
theorem w4365 : W 7 139968 6 = true := W_cons 7 19 139968 6 rfl rfl w4363 w4364
theorem w4367 : W 6 139968 6 = true := W_cons 6 17 139968 6 rfl rfl w4366 w4365
theorem w4369 : W 5 139968 6 = true := W_cons 5 13 139968 6 rfl rfl w4368 w4367
theorem w4371 : W 4 139968 6 = true := W_cons 4 11 139968 6 rfl rfl w4370 w4369
theorem w4373 : W 3 139968 6 = true := W_cons 3 7 139968 6 rfl rfl w4372 w4371
theorem w4374 : W 2 139968 6 = true := W_cons 2 5 139968 6 rfl rfl w4362 w4373
theorem w4377 : PW 2 5 6 62 52488000 = true := PW_step 2 5 6 61 52488000 rfl w4375 w4376
theorem w4379 : PW 2 5 6 63 10497600 = true := PW_step 2 5 6 62 10497600 rfl w4378 w4377
theorem w4381 : PW 2 5 6 64 2099520 = true := PW_step 2 5 6 63 2099520 rfl w4380 w4379
theorem w4384 : W 9 419904 6 = true := W_cons 9 29 419904 6 rfl rfl w4382 w4383
theorem w4386 : W 8 419904 6 = true := W_cons 8 23 419904 6 rfl rfl w4385 w4384
theorem w4388 : W 7 419904 6 = true := W_cons 7 19 419904 6 rfl rfl w4387 w4386
theorem w4390 : W 6 419904 6 = true := W_cons 6 17 419904 6 rfl rfl w4389 w4388
theorem w4392 : W 5 419904 6 = true := W_cons 5 13 419904 6 rfl rfl w4391 w4390
theorem w4394 : W 4 419904 6 = true := W_cons 4 11 419904 6 rfl rfl w4393 w4392
theorem w4396 : W 3 419904 6 = true := W_cons 3 7 419904 6 rfl rfl w4395 w4394
theorem w4397 : W 2 419904 6 = true := W_cons 2 5 419904 6 rfl rfl w4381 w4396
theorem w4400 : PW 2 5 6 63 31492800 = true := PW_step 2 5 6 62 31492800 rfl w4398 w4399
theorem w4402 : PW 2 5 6 64 6298560 = true := PW_step 2 5 6 63 6298560 rfl w4401 w4400
theorem w4405 : W 5 1259712 6 = true := W_cons 5 13 1259712 6 rfl rfl w4403 w4404
theorem w4407 : W 4 1259712 6 = true := W_cons 4 11 1259712 6 rfl rfl w4406 w4405
theorem w4409 : W 3 1259712 6 = true := W_cons 3 7 1259712 6 rfl rfl w4408 w4407
theorem w4410 : W 2 1259712 6 = true := W_cons 2 5 1259712 6 rfl rfl w4402 w4409
theorem w4413 : PW 2 5 6 64 18895680 = true := PW_step 2 5 6 63 18895680 rfl w4411 w4412
theorem w4416 : W 5 3779136 6 = true := W_cons 5 13 3779136 6 rfl rfl w4414 w4415
theorem w4418 : W 4 3779136 6 = true := W_cons 4 11 3779136 6 rfl rfl w4417 w4416
theorem w4420 : W 3 3779136 6 = true := W_cons 3 7 3779136 6 rfl rfl w4419 w4418
theorem w4421 : W 2 3779136 6 = true := W_cons 2 5 3779136 6 rfl rfl w4413 w4420
theorem w4424 : PW 2 5 6 64 56687040 = true := PW_step 2 5 6 63 56687040 rfl w4422 w4423
theorem w4427 : W 4 11337408 6 = true := W_cons 4 11 11337408 6 rfl rfl w4425 w4426
theorem w4429 : W 3 11337408 6 = true := W_cons 3 7 11337408 6 rfl rfl w4428 w4427
theorem w4430 : W 2 11337408 6 = true := W_cons 2 5 11337408 6 rfl rfl w4424 w4429
theorem w4433 : W 4 34012224 6 = true := W_cons 4 11 34012224 6 rfl rfl w4431 w4432
theorem w4435 : W 3 34012224 6 = true := W_cons 3 7 34012224 6 rfl rfl w4434 w4433
theorem w4437 : W 2 34012224 6 = true := W_cons 2 5 34012224 6 rfl rfl w4436 w4435
theorem w4440 : W 3 102036672 6 = true := W_cons 3 7 102036672 6 rfl rfl w4438 w4439
theorem w4442 : W 2 102036672 6 = true := W_cons 2 5 102036672 6 rfl rfl w4441 w4440
theorem w4445 : W 6 306110016 6 = true := W_cons 6 17 306110016 6 rfl rfl w4443 w4444
theorem w4447 : W 5 306110016 6 = true := W_cons 5 13 306110016 6 rfl rfl w4446 w4445
theorem w4449 : W 4 306110016 6 = true := W_cons 4 11 306110016 6 rfl rfl w4448 w4447
theorem w4451 : W 3 306110016 6 = true := W_cons 3 7 306110016 6 rfl rfl w4450 w4449
theorem w4453 : W 2 306110016 6 = true := W_cons 2 5 306110016 6 rfl rfl w4452 w4451
theorem w4456 : W 2 918330048 6 = true := W_cons 2 5 918330048 6 rfl rfl w4454 w4455
theorem w4458 : PW 1 3 2 50 918330048 = true := PW_step 1 3 2 49 918330048 rfl w4456 w4457
theorem w4459 : PW 1 3 2 51 306110016 = true := PW_step 1 3 2 50 306110016 rfl w4453 w4458
theorem w4460 : PW 1 3 2 52 102036672 = true := PW_step 1 3 2 51 102036672 rfl w4442 w4459
theorem w4461 : PW 1 3 2 53 34012224 = true := PW_step 1 3 2 52 34012224 rfl w4437 w4460
theorem w4462 : PW 1 3 2 54 11337408 = true := PW_step 1 3 2 53 11337408 rfl w4430 w4461
theorem w4463 : PW 1 3 2 55 3779136 = true := PW_step 1 3 2 54 3779136 rfl w4421 w4462
theorem w4464 : PW 1 3 2 56 1259712 = true := PW_step 1 3 2 55 1259712 rfl w4410 w4463
theorem w4465 : PW 1 3 2 57 419904 = true := PW_step 1 3 2 56 419904 rfl w4397 w4464
theorem w4466 : PW 1 3 2 58 139968 = true := PW_step 1 3 2 57 139968 rfl w4374 w4465
theorem w4467 : PW 1 3 2 59 46656 = true := PW_step 1 3 2 58 46656 rfl w4355 w4466
theorem w4468 : PW 1 3 2 60 15552 = true := PW_step 1 3 2 59 15552 rfl w4334 w4467
theorem w4469 : PW 1 3 2 61 5184 = true := PW_step 1 3 2 60 5184 rfl w4311 w4468
theorem w4470 : PW 1 3 2 62 1728 = true := PW_step 1 3 2 61 1728 rfl w4286 w4469
theorem w4471 : PW 1 3 2 63 576 = true := PW_step 1 3 2 62 576 rfl w4259 w4470
theorem w4472 : PW 1 3 2 64 192 = true := PW_step 1 3 2 63 192 rfl w4224 w4471
theorem w4475 : W 4 320 10 = true := W_cons 4 11 320 10 rfl rfl w4473 w4474
theorem w4477 : W 3 320 10 = true := W_cons 3 7 320 10 rfl rfl w4476 w4475
theorem w4480 : W 5 1600 10 = true := W_cons 5 13 1600 10 rfl rfl w4478 w4479
theorem w4482 : W 4 1600 10 = true := W_cons 4 11 1600 10 rfl rfl w4481 w4480
theorem w4484 : W 3 1600 10 = true := W_cons 3 7 1600 10 rfl rfl w4483 w4482
theorem w4487 : W 4 8000 10 = true := W_cons 4 11 8000 10 rfl rfl w4485 w4486
theorem w4489 : W 3 8000 10 = true := W_cons 3 7 8000 10 rfl rfl w4488 w4487
theorem w4492 : W 4 40000 10 = true := W_cons 4 11 40000 10 rfl rfl w4490 w4491
theorem w4494 : W 3 40000 10 = true := W_cons 3 7 40000 10 rfl rfl w4493 w4492
theorem w4497 : W 4 200000 10 = true := W_cons 4 11 200000 10 rfl rfl w4495 w4496
theorem w4499 : W 3 200000 10 = true := W_cons 3 7 200000 10 rfl rfl w4498 w4497
theorem w4502 : W 4 1000000 10 = true := W_cons 4 11 1000000 10 rfl rfl w4500 w4501
theorem w4504 : W 3 1000000 10 = true := W_cons 3 7 1000000 10 rfl rfl w4503 w4502
theorem w4507 : W 3 5000000 10 = true := W_cons 3 7 5000000 10 rfl rfl w4505 w4506
theorem w4510 : PW 2 5 2 55 625000000 = true := PW_step 2 5 2 54 625000000 rfl w4508 w4509
theorem w4512 : PW 2 5 2 56 125000000 = true := PW_step 2 5 2 55 125000000 rfl w4511 w4510
theorem w4514 : PW 2 5 2 57 25000000 = true := PW_step 2 5 2 56 25000000 rfl w4513 w4512
theorem w4515 : PW 2 5 2 58 5000000 = true := PW_step 2 5 2 57 5000000 rfl w4507 w4514
theorem w4516 : PW 2 5 2 59 1000000 = true := PW_step 2 5 2 58 1000000 rfl w4504 w4515
theorem w4517 : PW 2 5 2 60 200000 = true := PW_step 2 5 2 59 200000 rfl w4499 w4516
theorem w4518 : PW 2 5 2 61 40000 = true := PW_step 2 5 2 60 40000 rfl w4494 w4517
theorem w4519 : PW 2 5 2 62 8000 = true := PW_step 2 5 2 61 8000 rfl w4489 w4518
theorem w4520 : PW 2 5 2 63 1600 = true := PW_step 2 5 2 62 1600 rfl w4484 w4519
theorem w4521 : PW 2 5 2 64 320 = true := PW_step 2 5 2 63 320 rfl w4477 w4520
theorem w4524 : W 4 3136 14 = true := W_cons 4 11 3136 14 rfl rfl w4522 w4523
theorem w4527 : PW 3 7 2 58 52706752 = true := PW_step 3 7 2 57 52706752 rfl w4525 w4526
theorem w4529 : PW 3 7 2 59 7529536 = true := PW_step 3 7 2 58 7529536 rfl w4528 w4527
theorem w4531 : PW 3 7 2 60 1075648 = true := PW_step 3 7 2 59 1075648 rfl w4530 w4529
theorem w4533 : PW 3 7 2 61 153664 = true := PW_step 3 7 2 60 153664 rfl w4532 w4531
theorem w4535 : PW 3 7 2 62 21952 = true := PW_step 3 7 2 61 21952 rfl w4534 w4533
theorem w4536 : PW 3 7 2 63 3136 = true := PW_step 3 7 2 62 3136 rfl w4524 w4535
theorem w4538 : PW 3 7 2 64 448 = true := PW_step 3 7 2 63 448 rfl w4537 w4536
theorem w4541 : PW 4 11 2 61 937024 = true := PW_step 4 11 2 60 937024 rfl w4539 w4540
theorem w4543 : PW 4 11 2 62 85184 = true := PW_step 4 11 2 61 85184 rfl w4542 w4541
theorem w4545 : PW 4 11 2 63 7744 = true := PW_step 4 11 2 62 7744 rfl w4544 w4543
theorem w4547 : PW 4 11 2 64 704 = true := PW_step 4 11 2 63 704 rfl w4546 w4545
theorem w4550 : PW 5 13 2 63 10816 = true := PW_step 5 13 2 62 10816 rfl w4548 w4549
theorem w4552 : PW 5 13 2 64 832 = true := PW_step 5 13 2 63 832 rfl w4551 w4550
theorem w4555 : W 109 64 2 = true := W_cons 109 601 64 2 rfl rfl w4553 w4554
theorem w4557 : W 108 64 2 = true := W_cons 108 599 64 2 rfl rfl w4556 w4555
theorem w4559 : W 107 64 2 = true := W_cons 107 593 64 2 rfl rfl w4558 w4557
theorem w4561 : W 106 64 2 = true := W_cons 106 587 64 2 rfl rfl w4560 w4559
theorem w4563 : W 105 64 2 = true := W_cons 105 577 64 2 rfl rfl w4562 w4561
theorem w4565 : W 104 64 2 = true := W_cons 104 571 64 2 rfl rfl w4564 w4563
theorem w4567 : W 103 64 2 = true := W_cons 103 569 64 2 rfl rfl w4566 w4565
theorem w4569 : W 102 64 2 = true := W_cons 102 563 64 2 rfl rfl w4568 w4567
theorem w4571 : W 101 64 2 = true := W_cons 101 557 64 2 rfl rfl w4570 w4569
theorem w4573 : W 100 64 2 = true := W_cons 100 547 64 2 rfl rfl w4572 w4571
theorem w4575 : W 99 64 2 = true := W_cons 99 541 64 2 rfl rfl w4574 w4573
theorem w4577 : W 98 64 2 = true := W_cons 98 523 64 2 rfl rfl w4576 w4575
theorem w4579 : W 97 64 2 = true := W_cons 97 521 64 2 rfl rfl w4578 w4577
theorem w4581 : W 96 64 2 = true := W_cons 96 509 64 2 rfl rfl w4580 w4579
theorem w4583 : W 95 64 2 = true := W_cons 95 503 64 2 rfl rfl w4582 w4581
theorem w4585 : W 94 64 2 = true := W_cons 94 499 64 2 rfl rfl w4584 w4583
theorem w4587 : W 93 64 2 = true := W_cons 93 491 64 2 rfl rfl w4586 w4585
theorem w4589 : W 92 64 2 = true := W_cons 92 487 64 2 rfl rfl w4588 w4587
theorem w4591 : W 91 64 2 = true := W_cons 91 479 64 2 rfl rfl w4590 w4589
theorem w4593 : W 90 64 2 = true := W_cons 90 467 64 2 rfl rfl w4592 w4591
theorem w4595 : W 89 64 2 = true := W_cons 89 463 64 2 rfl rfl w4594 w4593
theorem w4597 : W 88 64 2 = true := W_cons 88 461 64 2 rfl rfl w4596 w4595
theorem w4599 : W 87 64 2 = true := W_cons 87 457 64 2 rfl rfl w4598 w4597
theorem w4601 : W 86 64 2 = true := W_cons 86 449 64 2 rfl rfl w4600 w4599
theorem w4603 : W 85 64 2 = true := W_cons 85 443 64 2 rfl rfl w4602 w4601
theorem w4605 : W 84 64 2 = true := W_cons 84 439 64 2 rfl rfl w4604 w4603
theorem w4607 : W 83 64 2 = true := W_cons 83 433 64 2 rfl rfl w4606 w4605
theorem w4609 : W 82 64 2 = true := W_cons 82 431 64 2 rfl rfl w4608 w4607
theorem w4611 : W 81 64 2 = true := W_cons 81 421 64 2 rfl rfl w4610 w4609
theorem w4613 : W 80 64 2 = true := W_cons 80 419 64 2 rfl rfl w4612 w4611
theorem w4615 : W 79 64 2 = true := W_cons 79 409 64 2 rfl rfl w4614 w4613
theorem w4617 : W 78 64 2 = true := W_cons 78 401 64 2 rfl rfl w4616 w4615
theorem w4619 : W 77 64 2 = true := W_cons 77 397 64 2 rfl rfl w4618 w4617
theorem w4621 : W 76 64 2 = true := W_cons 76 389 64 2 rfl rfl w4620 w4619
theorem w4623 : W 75 64 2 = true := W_cons 75 383 64 2 rfl rfl w4622 w4621
theorem w4625 : W 74 64 2 = true := W_cons 74 379 64 2 rfl rfl w4624 w4623
theorem w4627 : W 73 64 2 = true := W_cons 73 373 64 2 rfl rfl w4626 w4625
theorem w4629 : W 72 64 2 = true := W_cons 72 367 64 2 rfl rfl w4628 w4627
theorem w4631 : W 71 64 2 = true := W_cons 71 359 64 2 rfl rfl w4630 w4629
theorem w4633 : W 70 64 2 = true := W_cons 70 353 64 2 rfl rfl w4632 w4631
theorem w4635 : W 69 64 2 = true := W_cons 69 349 64 2 rfl rfl w4634 w4633
theorem w4637 : W 68 64 2 = true := W_cons 68 347 64 2 rfl rfl w4636 w4635
theorem w4639 : W 67 64 2 = true := W_cons 67 337 64 2 rfl rfl w4638 w4637
theorem w4641 : W 66 64 2 = true := W_cons 66 331 64 2 rfl rfl w4640 w4639
theorem w4643 : W 65 64 2 = true := W_cons 65 317 64 2 rfl rfl w4642 w4641
theorem w4645 : W 64 64 2 = true := W_cons 64 313 64 2 rfl rfl w4644 w4643
theorem w4647 : W 63 64 2 = true := W_cons 63 311 64 2 rfl rfl w4646 w4645
theorem w4649 : W 62 64 2 = true := W_cons 62 307 64 2 rfl rfl w4648 w4647
theorem w4651 : W 61 64 2 = true := W_cons 61 293 64 2 rfl rfl w4650 w4649
theorem w4653 : W 60 64 2 = true := W_cons 60 283 64 2 rfl rfl w4652 w4651
theorem w4655 : W 59 64 2 = true := W_cons 59 281 64 2 rfl rfl w4654 w4653
theorem w4657 : W 58 64 2 = true := W_cons 58 277 64 2 rfl rfl w4656 w4655
theorem w4659 : W 57 64 2 = true := W_cons 57 271 64 2 rfl rfl w4658 w4657
theorem w4661 : W 56 64 2 = true := W_cons 56 269 64 2 rfl rfl w4660 w4659
theorem w4663 : W 55 64 2 = true := W_cons 55 263 64 2 rfl rfl w4662 w4661
theorem w4665 : W 54 64 2 = true := W_cons 54 257 64 2 rfl rfl w4664 w4663
theorem w4667 : W 53 64 2 = true := W_cons 53 251 64 2 rfl rfl w4666 w4665
theorem w4669 : W 52 64 2 = true := W_cons 52 241 64 2 rfl rfl w4668 w4667
theorem w4671 : W 51 64 2 = true := W_cons 51 239 64 2 rfl rfl w4670 w4669
theorem w4673 : W 50 64 2 = true := W_cons 50 233 64 2 rfl rfl w4672 w4671
theorem w4675 : W 49 64 2 = true := W_cons 49 229 64 2 rfl rfl w4674 w4673
theorem w4677 : W 48 64 2 = true := W_cons 48 227 64 2 rfl rfl w4676 w4675
theorem w4679 : W 47 64 2 = true := W_cons 47 223 64 2 rfl rfl w4678 w4677
theorem w4681 : W 46 64 2 = true := W_cons 46 211 64 2 rfl rfl w4680 w4679
theorem w4683 : W 45 64 2 = true := W_cons 45 199 64 2 rfl rfl w4682 w4681
theorem w4685 : W 44 64 2 = true := W_cons 44 197 64 2 rfl rfl w4684 w4683
theorem w4687 : W 43 64 2 = true := W_cons 43 193 64 2 rfl rfl w4686 w4685
theorem w4689 : W 42 64 2 = true := W_cons 42 191 64 2 rfl rfl w4688 w4687
theorem w4691 : W 41 64 2 = true := W_cons 41 181 64 2 rfl rfl w4690 w4689
theorem w4693 : W 40 64 2 = true := W_cons 40 179 64 2 rfl rfl w4692 w4691
theorem w4695 : W 39 64 2 = true := W_cons 39 173 64 2 rfl rfl w4694 w4693
theorem w4697 : W 38 64 2 = true := W_cons 38 167 64 2 rfl rfl w4696 w4695
theorem w4699 : W 37 64 2 = true := W_cons 37 163 64 2 rfl rfl w4698 w4697
theorem w4701 : W 36 64 2 = true := W_cons 36 157 64 2 rfl rfl w4700 w4699
theorem w4703 : W 35 64 2 = true := W_cons 35 151 64 2 rfl rfl w4702 w4701
theorem w4705 : W 34 64 2 = true := W_cons 34 149 64 2 rfl rfl w4704 w4703
theorem w4707 : W 33 64 2 = true := W_cons 33 139 64 2 rfl rfl w4706 w4705
theorem w4709 : W 32 64 2 = true := W_cons 32 137 64 2 rfl rfl w4708 w4707
theorem w4711 : W 31 64 2 = true := W_cons 31 131 64 2 rfl rfl w4710 w4709
theorem w4713 : W 30 64 2 = true := W_cons 30 127 64 2 rfl rfl w4712 w4711
theorem w4715 : W 29 64 2 = true := W_cons 29 113 64 2 rfl rfl w4714 w4713
theorem w4717 : W 28 64 2 = true := W_cons 28 109 64 2 rfl rfl w4716 w4715
theorem w4719 : W 27 64 2 = true := W_cons 27 107 64 2 rfl rfl w4718 w4717
theorem w4721 : W 26 64 2 = true := W_cons 26 103 64 2 rfl rfl w4720 w4719
theorem w4723 : W 25 64 2 = true := W_cons 25 101 64 2 rfl rfl w4722 w4721
theorem w4725 : W 24 64 2 = true := W_cons 24 97 64 2 rfl rfl w4724 w4723
theorem w4727 : W 23 64 2 = true := W_cons 23 89 64 2 rfl rfl w4726 w4725
theorem w4729 : W 22 64 2 = true := W_cons 22 83 64 2 rfl rfl w4728 w4727
theorem w4731 : W 21 64 2 = true := W_cons 21 79 64 2 rfl rfl w4730 w4729
theorem w4733 : W 20 64 2 = true := W_cons 20 73 64 2 rfl rfl w4732 w4731
theorem w4735 : W 19 64 2 = true := W_cons 19 71 64 2 rfl rfl w4734 w4733
theorem w4737 : W 18 64 2 = true := W_cons 18 67 64 2 rfl rfl w4736 w4735
theorem w4739 : W 17 64 2 = true := W_cons 17 61 64 2 rfl rfl w4738 w4737
theorem w4741 : W 16 64 2 = true := W_cons 16 59 64 2 rfl rfl w4740 w4739
theorem w4743 : W 15 64 2 = true := W_cons 15 53 64 2 rfl rfl w4742 w4741
theorem w4745 : W 14 64 2 = true := W_cons 14 47 64 2 rfl rfl w4744 w4743
theorem w4747 : W 13 64 2 = true := W_cons 13 43 64 2 rfl rfl w4746 w4745
theorem w4749 : W 12 64 2 = true := W_cons 12 41 64 2 rfl rfl w4748 w4747
theorem w4751 : W 11 64 2 = true := W_cons 11 37 64 2 rfl rfl w4750 w4749
theorem w4753 : W 10 64 2 = true := W_cons 10 31 64 2 rfl rfl w4752 w4751
theorem w4755 : W 9 64 2 = true := W_cons 9 29 64 2 rfl rfl w4754 w4753
theorem w4757 : W 8 64 2 = true := W_cons 8 23 64 2 rfl rfl w4756 w4755
theorem w4759 : W 7 64 2 = true := W_cons 7 19 64 2 rfl rfl w4758 w4757
theorem w4761 : W 6 64 2 = true := W_cons 6 17 64 2 rfl rfl w4760 w4759
theorem w4762 : W 5 64 2 = true := W_cons 5 13 64 2 rfl rfl w4552 w4761
theorem w4763 : W 4 64 2 = true := W_cons 4 11 64 2 rfl rfl w4547 w4762
theorem w4764 : W 3 64 2 = true := W_cons 3 7 64 2 rfl rfl w4538 w4763
theorem w4765 : W 2 64 2 = true := W_cons 2 5 64 2 rfl rfl w4521 w4764
theorem w4766 : W 1 64 2 = true := W_cons 1 3 64 2 rfl rfl w4472 w4765
theorem w4769 : PW 2 5 6 58 30000000 = true := PW_step 2 5 6 57 30000000 rfl w4767 w4768
theorem w4771 : PW 2 5 6 59 6000000 = true := PW_step 2 5 6 58 6000000 rfl w4770 w4769
theorem w4773 : PW 2 5 6 60 1200000 = true := PW_step 2 5 6 59 1200000 rfl w4772 w4771
theorem w4775 : PW 2 5 6 61 240000 = true := PW_step 2 5 6 60 240000 rfl w4774 w4773
theorem w4777 : PW 2 5 6 62 48000 = true := PW_step 2 5 6 61 48000 rfl w4776 w4775
theorem w4779 : PW 2 5 6 63 9600 = true := PW_step 2 5 6 62 9600 rfl w4778 w4777
theorem w4781 : PW 2 5 6 64 1920 = true := PW_step 2 5 6 63 1920 rfl w4780 w4779
theorem w4784 : PW 3 7 6 62 131712 = true := PW_step 3 7 6 61 131712 rfl w4782 w4783
theorem w4786 : PW 3 7 6 63 18816 = true := PW_step 3 7 6 62 18816 rfl w4785 w4784
theorem w4788 : PW 3 7 6 64 2688 = true := PW_step 3 7 6 63 2688 rfl w4787 w4786
theorem w4791 : W 9 384 6 = true := W_cons 9 29 384 6 rfl rfl w4789 w4790
theorem w4793 : W 8 384 6 = true := W_cons 8 23 384 6 rfl rfl w4792 w4791
theorem w4795 : W 7 384 6 = true := W_cons 7 19 384 6 rfl rfl w4794 w4793
theorem w4797 : W 6 384 6 = true := W_cons 6 17 384 6 rfl rfl w4796 w4795
theorem w4799 : W 5 384 6 = true := W_cons 5 13 384 6 rfl rfl w4798 w4797
theorem w4801 : W 4 384 6 = true := W_cons 4 11 384 6 rfl rfl w4800 w4799
theorem w4802 : W 3 384 6 = true := W_cons 3 7 384 6 rfl rfl w4788 w4801
theorem w4803 : W 2 384 6 = true := W_cons 2 5 384 6 rfl rfl w4781 w4802
theorem w4806 : PW 2 5 6 59 18000000 = true := PW_step 2 5 6 58 18000000 rfl w4804 w4805
theorem w4808 : PW 2 5 6 60 3600000 = true := PW_step 2 5 6 59 3600000 rfl w4807 w4806
theorem w4810 : PW 2 5 6 61 720000 = true := PW_step 2 5 6 60 720000 rfl w4809 w4808
theorem w4812 : PW 2 5 6 62 144000 = true := PW_step 2 5 6 61 144000 rfl w4811 w4810
theorem w4814 : PW 2 5 6 63 28800 = true := PW_step 2 5 6 62 28800 rfl w4813 w4812
theorem w4816 : PW 2 5 6 64 5760 = true := PW_step 2 5 6 63 5760 rfl w4815 w4814
theorem w4819 : PW 3 7 6 63 56448 = true := PW_step 3 7 6 62 56448 rfl w4817 w4818
theorem w4821 : PW 3 7 6 64 8064 = true := PW_step 3 7 6 63 8064 rfl w4820 w4819
theorem w4824 : W 7 1152 6 = true := W_cons 7 19 1152 6 rfl rfl w4822 w4823
theorem w4826 : W 6 1152 6 = true := W_cons 6 17 1152 6 rfl rfl w4825 w4824
theorem w4828 : W 5 1152 6 = true := W_cons 5 13 1152 6 rfl rfl w4827 w4826
theorem w4830 : W 4 1152 6 = true := W_cons 4 11 1152 6 rfl rfl w4829 w4828
theorem w4831 : W 3 1152 6 = true := W_cons 3 7 1152 6 rfl rfl w4821 w4830
theorem w4832 : W 2 1152 6 = true := W_cons 2 5 1152 6 rfl rfl w4816 w4831
theorem w4835 : PW 2 5 6 59 54000000 = true := PW_step 2 5 6 58 54000000 rfl w4833 w4834
theorem w4837 : PW 2 5 6 60 10800000 = true := PW_step 2 5 6 59 10800000 rfl w4836 w4835
theorem w4839 : PW 2 5 6 61 2160000 = true := PW_step 2 5 6 60 2160000 rfl w4838 w4837
theorem w4841 : PW 2 5 6 62 432000 = true := PW_step 2 5 6 61 432000 rfl w4840 w4839
theorem w4843 : PW 2 5 6 63 86400 = true := PW_step 2 5 6 62 86400 rfl w4842 w4841
theorem w4845 : PW 2 5 6 64 17280 = true := PW_step 2 5 6 63 17280 rfl w4844 w4843
theorem w4848 : PW 3 7 6 63 169344 = true := PW_step 3 7 6 62 169344 rfl w4846 w4847
theorem w4850 : PW 3 7 6 64 24192 = true := PW_step 3 7 6 63 24192 rfl w4849 w4848
theorem w4853 : W 7 3456 6 = true := W_cons 7 19 3456 6 rfl rfl w4851 w4852
theorem w4855 : W 6 3456 6 = true := W_cons 6 17 3456 6 rfl rfl w4854 w4853
theorem w4857 : W 5 3456 6 = true := W_cons 5 13 3456 6 rfl rfl w4856 w4855
theorem w4859 : W 4 3456 6 = true := W_cons 4 11 3456 6 rfl rfl w4858 w4857
theorem w4860 : W 3 3456 6 = true := W_cons 3 7 3456 6 rfl rfl w4850 w4859
theorem w4861 : W 2 3456 6 = true := W_cons 2 5 3456 6 rfl rfl w4845 w4860
theorem w4864 : PW 2 5 6 60 32400000 = true := PW_step 2 5 6 59 32400000 rfl w4862 w4863
theorem w4866 : PW 2 5 6 61 6480000 = true := PW_step 2 5 6 60 6480000 rfl w4865 w4864
theorem w4868 : PW 2 5 6 62 1296000 = true := PW_step 2 5 6 61 1296000 rfl w4867 w4866
theorem w4870 : PW 2 5 6 63 259200 = true := PW_step 2 5 6 62 259200 rfl w4869 w4868
theorem w4872 : PW 2 5 6 64 51840 = true := PW_step 2 5 6 63 51840 rfl w4871 w4870
theorem w4875 : PW 3 7 6 64 72576 = true := PW_step 3 7 6 63 72576 rfl w4873 w4874
theorem w4878 : W 6 10368 6 = true := W_cons 6 17 10368 6 rfl rfl w4876 w4877
theorem w4880 : W 5 10368 6 = true := W_cons 5 13 10368 6 rfl rfl w4879 w4878
theorem w4882 : W 4 10368 6 = true := W_cons 4 11 10368 6 rfl rfl w4881 w4880
theorem w4883 : W 3 10368 6 = true := W_cons 3 7 10368 6 rfl rfl w4875 w4882
theorem w4884 : W 2 10368 6 = true := W_cons 2 5 10368 6 rfl rfl w4872 w4883
theorem w4887 : PW 2 5 6 61 19440000 = true := PW_step 2 5 6 60 19440000 rfl w4885 w4886
theorem w4889 : PW 2 5 6 62 3888000 = true := PW_step 2 5 6 61 3888000 rfl w4888 w4887
theorem w4891 : PW 2 5 6 63 777600 = true := PW_step 2 5 6 62 777600 rfl w4890 w4889
theorem w4893 : PW 2 5 6 64 155520 = true := PW_step 2 5 6 63 155520 rfl w4892 w4891
theorem w4896 : PW 3 7 6 64 217728 = true := PW_step 3 7 6 63 217728 rfl w4894 w4895
theorem w4899 : W 5 31104 6 = true := W_cons 5 13 31104 6 rfl rfl w4897 w4898
theorem w4901 : W 4 31104 6 = true := W_cons 4 11 31104 6 rfl rfl w4900 w4899
theorem w4902 : W 3 31104 6 = true := W_cons 3 7 31104 6 rfl rfl w4896 w4901
theorem w4903 : W 2 31104 6 = true := W_cons 2 5 31104 6 rfl rfl w4893 w4902
theorem w4906 : PW 2 5 6 61 58320000 = true := PW_step 2 5 6 60 58320000 rfl w4904 w4905
theorem w4908 : PW 2 5 6 62 11664000 = true := PW_step 2 5 6 61 11664000 rfl w4907 w4906
theorem w4910 : PW 2 5 6 63 2332800 = true := PW_step 2 5 6 62 2332800 rfl w4909 w4908
theorem w4912 : PW 2 5 6 64 466560 = true := PW_step 2 5 6 63 466560 rfl w4911 w4910
theorem w4915 : W 6 93312 6 = true := W_cons 6 17 93312 6 rfl rfl w4913 w4914
theorem w4917 : W 5 93312 6 = true := W_cons 5 13 93312 6 rfl rfl w4916 w4915
theorem w4919 : W 4 93312 6 = true := W_cons 4 11 93312 6 rfl rfl w4918 w4917
theorem w4921 : W 3 93312 6 = true := W_cons 3 7 93312 6 rfl rfl w4920 w4919
theorem w4922 : W 2 93312 6 = true := W_cons 2 5 93312 6 rfl rfl w4912 w4921
theorem w4925 : PW 2 5 6 62 34992000 = true := PW_step 2 5 6 61 34992000 rfl w4923 w4924
theorem w4927 : PW 2 5 6 63 6998400 = true := PW_step 2 5 6 62 6998400 rfl w4926 w4925
theorem w4929 : PW 2 5 6 64 1399680 = true := PW_step 2 5 6 63 1399680 rfl w4928 w4927
theorem w4932 : W 12 279936 6 = true := W_cons 12 41 279936 6 rfl rfl w4930 w4931
theorem w4934 : W 11 279936 6 = true := W_cons 11 37 279936 6 rfl rfl w4933 w4932
theorem w4936 : W 10 279936 6 = true := W_cons 10 31 279936 6 rfl rfl w4935 w4934
theorem w4938 : W 9 279936 6 = true := W_cons 9 29 279936 6 rfl rfl w4937 w4936
theorem w4940 : W 8 279936 6 = true := W_cons 8 23 279936 6 rfl rfl w4939 w4938
theorem w4942 : W 7 279936 6 = true := W_cons 7 19 279936 6 rfl rfl w4941 w4940
theorem w4944 : W 6 279936 6 = true := W_cons 6 17 279936 6 rfl rfl w4943 w4942
theorem w4946 : W 5 279936 6 = true := W_cons 5 13 279936 6 rfl rfl w4945 w4944
theorem w4948 : W 4 279936 6 = true := W_cons 4 11 279936 6 rfl rfl w4947 w4946
theorem w4950 : W 3 279936 6 = true := W_cons 3 7 279936 6 rfl rfl w4949 w4948
theorem w4951 : W 2 279936 6 = true := W_cons 2 5 279936 6 rfl rfl w4929 w4950
theorem w4954 : PW 2 5 6 63 20995200 = true := PW_step 2 5 6 62 20995200 rfl w4952 w4953
theorem w4956 : PW 2 5 6 64 4199040 = true := PW_step 2 5 6 63 4199040 rfl w4955 w4954
theorem w4959 : W 6 839808 6 = true := W_cons 6 17 839808 6 rfl rfl w4957 w4958
theorem w4961 : W 5 839808 6 = true := W_cons 5 13 839808 6 rfl rfl w4960 w4959
theorem w4963 : W 4 839808 6 = true := W_cons 4 11 839808 6 rfl rfl w4962 w4961
theorem w4965 : W 3 839808 6 = true := W_cons 3 7 839808 6 rfl rfl w4964 w4963
theorem w4966 : W 2 839808 6 = true := W_cons 2 5 839808 6 rfl rfl w4956 w4965
theorem w4969 : PW 2 5 6 63 62985600 = true := PW_step 2 5 6 62 62985600 rfl w4967 w4968
theorem w4971 : PW 2 5 6 64 12597120 = true := PW_step 2 5 6 63 12597120 rfl w4970 w4969
theorem w4974 : W 5 2519424 6 = true := W_cons 5 13 2519424 6 rfl rfl w4972 w4973
theorem w4976 : W 4 2519424 6 = true := W_cons 4 11 2519424 6 rfl rfl w4975 w4974
theorem w4978 : W 3 2519424 6 = true := W_cons 3 7 2519424 6 rfl rfl w4977 w4976
theorem w4979 : W 2 2519424 6 = true := W_cons 2 5 2519424 6 rfl rfl w4971 w4978
theorem w4982 : PW 2 5 6 64 37791360 = true := PW_step 2 5 6 63 37791360 rfl w4980 w4981
theorem w4985 : W 4 7558272 6 = true := W_cons 4 11 7558272 6 rfl rfl w4983 w4984
theorem w4987 : W 3 7558272 6 = true := W_cons 3 7 7558272 6 rfl rfl w4986 w4985
theorem w4988 : W 2 7558272 6 = true := W_cons 2 5 7558272 6 rfl rfl w4982 w4987
theorem w4991 : W 4 22674816 6 = true := W_cons 4 11 22674816 6 rfl rfl w4989 w4990
theorem w4993 : W 3 22674816 6 = true := W_cons 3 7 22674816 6 rfl rfl w4992 w4991
theorem w4995 : W 2 22674816 6 = true := W_cons 2 5 22674816 6 rfl rfl w4994 w4993
theorem w4998 : W 3 68024448 6 = true := W_cons 3 7 68024448 6 rfl rfl w4996 w4997
theorem w5000 : W 2 68024448 6 = true := W_cons 2 5 68024448 6 rfl rfl w4999 w4998
theorem w5003 : W 4 204073344 6 = true := W_cons 4 11 204073344 6 rfl rfl w5001 w5002
theorem w5005 : W 3 204073344 6 = true := W_cons 3 7 204073344 6 rfl rfl w5004 w5003
theorem w5007 : W 2 204073344 6 = true := W_cons 2 5 204073344 6 rfl rfl w5006 w5005
theorem w5010 : W 5 612220032 6 = true := W_cons 5 13 612220032 6 rfl rfl w5008 w5009
theorem w5012 : W 4 612220032 6 = true := W_cons 4 11 612220032 6 rfl rfl w5011 w5010
theorem w5014 : W 3 612220032 6 = true := W_cons 3 7 612220032 6 rfl rfl w5013 w5012
theorem w5016 : W 2 612220032 6 = true := W_cons 2 5 612220032 6 rfl rfl w5015 w5014
theorem w5018 : PW 1 3 2 51 612220032 = true := PW_step 1 3 2 50 612220032 rfl w5016 w5017
theorem w5019 : PW 1 3 2 52 204073344 = true := PW_step 1 3 2 51 204073344 rfl w5007 w5018
theorem w5020 : PW 1 3 2 53 68024448 = true := PW_step 1 3 2 52 68024448 rfl w5000 w5019
theorem w5021 : PW 1 3 2 54 22674816 = true := PW_step 1 3 2 53 22674816 rfl w4995 w5020
theorem w5022 : PW 1 3 2 55 7558272 = true := PW_step 1 3 2 54 7558272 rfl w4988 w5021
theorem w5023 : PW 1 3 2 56 2519424 = true := PW_step 1 3 2 55 2519424 rfl w4979 w5022
theorem w5024 : PW 1 3 2 57 839808 = true := PW_step 1 3 2 56 839808 rfl w4966 w5023
theorem w5025 : PW 1 3 2 58 279936 = true := PW_step 1 3 2 57 279936 rfl w4951 w5024
theorem w5026 : PW 1 3 2 59 93312 = true := PW_step 1 3 2 58 93312 rfl w4922 w5025
theorem w5027 : PW 1 3 2 60 31104 = true := PW_step 1 3 2 59 31104 rfl w4903 w5026
theorem w5028 : PW 1 3 2 61 10368 = true := PW_step 1 3 2 60 10368 rfl w4884 w5027
theorem w5029 : PW 1 3 2 62 3456 = true := PW_step 1 3 2 61 3456 rfl w4861 w5028
theorem w5030 : PW 1 3 2 63 1152 = true := PW_step 1 3 2 62 1152 rfl w4832 w5029
theorem w5031 : PW 1 3 2 64 384 = true := PW_step 1 3 2 63 384 rfl w4803 w5030
theorem w5034 : W 6 640 10 = true := W_cons 6 17 640 10 rfl rfl w5032 w5033
theorem w5036 : W 5 640 10 = true := W_cons 5 13 640 10 rfl rfl w5035 w5034
theorem w5038 : W 4 640 10 = true := W_cons 4 11 640 10 rfl rfl w5037 w5036
theorem w5040 : W 3 640 10 = true := W_cons 3 7 640 10 rfl rfl w5039 w5038
theorem w5043 : W 5 3200 10 = true := W_cons 5 13 3200 10 rfl rfl w5041 w5042
theorem w5045 : W 4 3200 10 = true := W_cons 4 11 3200 10 rfl rfl w5044 w5043
theorem w5047 : W 3 3200 10 = true := W_cons 3 7 3200 10 rfl rfl w5046 w5045
theorem w5050 : W 4 16000 10 = true := W_cons 4 11 16000 10 rfl rfl w5048 w5049
theorem w5052 : W 3 16000 10 = true := W_cons 3 7 16000 10 rfl rfl w5051 w5050
theorem w5055 : W 4 80000 10 = true := W_cons 4 11 80000 10 rfl rfl w5053 w5054
theorem w5057 : W 3 80000 10 = true := W_cons 3 7 80000 10 rfl rfl w5056 w5055
theorem w5060 : W 4 400000 10 = true := W_cons 4 11 400000 10 rfl rfl w5058 w5059
theorem w5062 : W 3 400000 10 = true := W_cons 3 7 400000 10 rfl rfl w5061 w5060
theorem w5065 : W 3 2000000 10 = true := W_cons 3 7 2000000 10 rfl rfl w5063 w5064
theorem w5068 : W 3 10000000 10 = true := W_cons 3 7 10000000 10 rfl rfl w5066 w5067
theorem w5071 : PW 2 5 2 56 250000000 = true := PW_step 2 5 2 55 250000000 rfl w5069 w5070
theorem w5073 : PW 2 5 2 57 50000000 = true := PW_step 2 5 2 56 50000000 rfl w5072 w5071
theorem w5074 : PW 2 5 2 58 10000000 = true := PW_step 2 5 2 57 10000000 rfl w5068 w5073
theorem w5075 : PW 2 5 2 59 2000000 = true := PW_step 2 5 2 58 2000000 rfl w5065 w5074
theorem w5076 : PW 2 5 2 60 400000 = true := PW_step 2 5 2 59 400000 rfl w5062 w5075
theorem w5077 : PW 2 5 2 61 80000 = true := PW_step 2 5 2 60 80000 rfl w5057 w5076
theorem w5078 : PW 2 5 2 62 16000 = true := PW_step 2 5 2 61 16000 rfl w5052 w5077
theorem w5079 : PW 2 5 2 63 3200 = true := PW_step 2 5 2 62 3200 rfl w5047 w5078
theorem w5080 : PW 2 5 2 64 640 = true := PW_step 2 5 2 63 640 rfl w5040 w5079
theorem w5083 : PW 3 7 2 58 105413504 = true := PW_step 3 7 2 57 105413504 rfl w5081 w5082
theorem w5085 : PW 3 7 2 59 15059072 = true := PW_step 3 7 2 58 15059072 rfl w5084 w5083
theorem w5087 : PW 3 7 2 60 2151296 = true := PW_step 3 7 2 59 2151296 rfl w5086 w5085
theorem w5089 : PW 3 7 2 61 307328 = true := PW_step 3 7 2 60 307328 rfl w5088 w5087
theorem w5091 : PW 3 7 2 62 43904 = true := PW_step 3 7 2 61 43904 rfl w5090 w5089
theorem w5093 : PW 3 7 2 63 6272 = true := PW_step 3 7 2 62 6272 rfl w5092 w5091
theorem w5095 : PW 3 7 2 64 896 = true := PW_step 3 7 2 63 896 rfl w5094 w5093
theorem w5098 : PW 4 11 2 61 1874048 = true := PW_step 4 11 2 60 1874048 rfl w5096 w5097
theorem w5100 : PW 4 11 2 62 170368 = true := PW_step 4 11 2 61 170368 rfl w5099 w5098
theorem w5102 : PW 4 11 2 63 15488 = true := PW_step 4 11 2 62 15488 rfl w5101 w5100
theorem w5104 : PW 4 11 2 64 1408 = true := PW_step 4 11 2 63 1408 rfl w5103 w5102
theorem w5107 : PW 5 13 2 63 21632 = true := PW_step 5 13 2 62 21632 rfl w5105 w5106
theorem w5109 : PW 5 13 2 64 1664 = true := PW_step 5 13 2 63 1664 rfl w5108 w5107
theorem w5112 : PW 6 17 2 64 2176 = true := PW_step 6 17 2 63 2176 rfl w5110 w5111
theorem w5115 : W 54 128 2 = true := W_cons 54 257 128 2 rfl rfl w5113 w5114
theorem w5117 : W 53 128 2 = true := W_cons 53 251 128 2 rfl rfl w5116 w5115
theorem w5119 : W 52 128 2 = true := W_cons 52 241 128 2 rfl rfl w5118 w5117
theorem w5121 : W 51 128 2 = true := W_cons 51 239 128 2 rfl rfl w5120 w5119
theorem w5123 : W 50 128 2 = true := W_cons 50 233 128 2 rfl rfl w5122 w5121
theorem w5125 : W 49 128 2 = true := W_cons 49 229 128 2 rfl rfl w5124 w5123
theorem w5127 : W 48 128 2 = true := W_cons 48 227 128 2 rfl rfl w5126 w5125
theorem w5129 : W 47 128 2 = true := W_cons 47 223 128 2 rfl rfl w5128 w5127
theorem w5131 : W 46 128 2 = true := W_cons 46 211 128 2 rfl rfl w5130 w5129
theorem w5133 : W 45 128 2 = true := W_cons 45 199 128 2 rfl rfl w5132 w5131
theorem w5135 : W 44 128 2 = true := W_cons 44 197 128 2 rfl rfl w5134 w5133
theorem w5137 : W 43 128 2 = true := W_cons 43 193 128 2 rfl rfl w5136 w5135
theorem w5139 : W 42 128 2 = true := W_cons 42 191 128 2 rfl rfl w5138 w5137
theorem w5141 : W 41 128 2 = true := W_cons 41 181 128 2 rfl rfl w5140 w5139
theorem w5143 : W 40 128 2 = true := W_cons 40 179 128 2 rfl rfl w5142 w5141
theorem w5145 : W 39 128 2 = true := W_cons 39 173 128 2 rfl rfl w5144 w5143
theorem w5147 : W 38 128 2 = true := W_cons 38 167 128 2 rfl rfl w5146 w5145
theorem w5149 : W 37 128 2 = true := W_cons 37 163 128 2 rfl rfl w5148 w5147
theorem w5151 : W 36 128 2 = true := W_cons 36 157 128 2 rfl rfl w5150 w5149
theorem w5153 : W 35 128 2 = true := W_cons 35 151 128 2 rfl rfl w5152 w5151
theorem w5155 : W 34 128 2 = true := W_cons 34 149 128 2 rfl rfl w5154 w5153
theorem w5157 : W 33 128 2 = true := W_cons 33 139 128 2 rfl rfl w5156 w5155
theorem w5159 : W 32 128 2 = true := W_cons 32 137 128 2 rfl rfl w5158 w5157
theorem w5161 : W 31 128 2 = true := W_cons 31 131 128 2 rfl rfl w5160 w5159
theorem w5163 : W 30 128 2 = true := W_cons 30 127 128 2 rfl rfl w5162 w5161
theorem w5165 : W 29 128 2 = true := W_cons 29 113 128 2 rfl rfl w5164 w5163
theorem w5167 : W 28 128 2 = true := W_cons 28 109 128 2 rfl rfl w5166 w5165
theorem w5169 : W 27 128 2 = true := W_cons 27 107 128 2 rfl rfl w5168 w5167
theorem w5171 : W 26 128 2 = true := W_cons 26 103 128 2 rfl rfl w5170 w5169
theorem w5173 : W 25 128 2 = true := W_cons 25 101 128 2 rfl rfl w5172 w5171
theorem w5175 : W 24 128 2 = true := W_cons 24 97 128 2 rfl rfl w5174 w5173
theorem w5177 : W 23 128 2 = true := W_cons 23 89 128 2 rfl rfl w5176 w5175
theorem w5179 : W 22 128 2 = true := W_cons 22 83 128 2 rfl rfl w5178 w5177
theorem w5181 : W 21 128 2 = true := W_cons 21 79 128 2 rfl rfl w5180 w5179
theorem w5183 : W 20 128 2 = true := W_cons 20 73 128 2 rfl rfl w5182 w5181
theorem w5185 : W 19 128 2 = true := W_cons 19 71 128 2 rfl rfl w5184 w5183
theorem w5187 : W 18 128 2 = true := W_cons 18 67 128 2 rfl rfl w5186 w5185
theorem w5189 : W 17 128 2 = true := W_cons 17 61 128 2 rfl rfl w5188 w5187
theorem w5191 : W 16 128 2 = true := W_cons 16 59 128 2 rfl rfl w5190 w5189
theorem w5193 : W 15 128 2 = true := W_cons 15 53 128 2 rfl rfl w5192 w5191
theorem w5195 : W 14 128 2 = true := W_cons 14 47 128 2 rfl rfl w5194 w5193
theorem w5197 : W 13 128 2 = true := W_cons 13 43 128 2 rfl rfl w5196 w5195
theorem w5199 : W 12 128 2 = true := W_cons 12 41 128 2 rfl rfl w5198 w5197
theorem w5201 : W 11 128 2 = true := W_cons 11 37 128 2 rfl rfl w5200 w5199
theorem w5203 : W 10 128 2 = true := W_cons 10 31 128 2 rfl rfl w5202 w5201
theorem w5205 : W 9 128 2 = true := W_cons 9 29 128 2 rfl rfl w5204 w5203
theorem w5207 : W 8 128 2 = true := W_cons 8 23 128 2 rfl rfl w5206 w5205
theorem w5209 : W 7 128 2 = true := W_cons 7 19 128 2 rfl rfl w5208 w5207
theorem w5210 : W 6 128 2 = true := W_cons 6 17 128 2 rfl rfl w5112 w5209
theorem w5211 : W 5 128 2 = true := W_cons 5 13 128 2 rfl rfl w5109 w5210
theorem w5212 : W 4 128 2 = true := W_cons 4 11 128 2 rfl rfl w5104 w5211
theorem w5213 : W 3 128 2 = true := W_cons 3 7 128 2 rfl rfl w5095 w5212
theorem w5214 : W 2 128 2 = true := W_cons 2 5 128 2 rfl rfl w5080 w5213
theorem w5215 : W 1 128 2 = true := W_cons 1 3 128 2 rfl rfl w5031 w5214
theorem w5218 : PW 2 5 6 58 60000000 = true := PW_step 2 5 6 57 60000000 rfl w5216 w5217
theorem w5220 : PW 2 5 6 59 12000000 = true := PW_step 2 5 6 58 12000000 rfl w5219 w5218
theorem w5222 : PW 2 5 6 60 2400000 = true := PW_step 2 5 6 59 2400000 rfl w5221 w5220
theorem w5224 : PW 2 5 6 61 480000 = true := PW_step 2 5 6 60 480000 rfl w5223 w5222
theorem w5226 : PW 2 5 6 62 96000 = true := PW_step 2 5 6 61 96000 rfl w5225 w5224
theorem w5228 : PW 2 5 6 63 19200 = true := PW_step 2 5 6 62 19200 rfl w5227 w5226
theorem w5230 : PW 2 5 6 64 3840 = true := PW_step 2 5 6 63 3840 rfl w5229 w5228
theorem w5233 : PW 3 7 6 62 263424 = true := PW_step 3 7 6 61 263424 rfl w5231 w5232
theorem w5235 : PW 3 7 6 63 37632 = true := PW_step 3 7 6 62 37632 rfl w5234 w5233
theorem w5237 : PW 3 7 6 64 5376 = true := PW_step 3 7 6 63 5376 rfl w5236 w5235
theorem w5240 : W 7 768 6 = true := W_cons 7 19 768 6 rfl rfl w5238 w5239
theorem w5242 : W 6 768 6 = true := W_cons 6 17 768 6 rfl rfl w5241 w5240
theorem w5244 : W 5 768 6 = true := W_cons 5 13 768 6 rfl rfl w5243 w5242
theorem w5246 : W 4 768 6 = true := W_cons 4 11 768 6 rfl rfl w5245 w5244
theorem w5247 : W 3 768 6 = true := W_cons 3 7 768 6 rfl rfl w5237 w5246
theorem w5248 : W 2 768 6 = true := W_cons 2 5 768 6 rfl rfl w5230 w5247
theorem w5251 : PW 2 5 6 59 36000000 = true := PW_step 2 5 6 58 36000000 rfl w5249 w5250
theorem w5253 : PW 2 5 6 60 7200000 = true := PW_step 2 5 6 59 7200000 rfl w5252 w5251
theorem w5255 : PW 2 5 6 61 1440000 = true := PW_step 2 5 6 60 1440000 rfl w5254 w5253
theorem w5257 : PW 2 5 6 62 288000 = true := PW_step 2 5 6 61 288000 rfl w5256 w5255
theorem w5259 : PW 2 5 6 63 57600 = true := PW_step 2 5 6 62 57600 rfl w5258 w5257
theorem w5261 : PW 2 5 6 64 11520 = true := PW_step 2 5 6 63 11520 rfl w5260 w5259
theorem w5264 : PW 3 7 6 63 112896 = true := PW_step 3 7 6 62 112896 rfl w5262 w5263
theorem w5266 : PW 3 7 6 64 16128 = true := PW_step 3 7 6 63 16128 rfl w5265 w5264
theorem w5269 : W 6 2304 6 = true := W_cons 6 17 2304 6 rfl rfl w5267 w5268
theorem w5271 : W 5 2304 6 = true := W_cons 5 13 2304 6 rfl rfl w5270 w5269
theorem w5273 : W 4 2304 6 = true := W_cons 4 11 2304 6 rfl rfl w5272 w5271
theorem w5274 : W 3 2304 6 = true := W_cons 3 7 2304 6 rfl rfl w5266 w5273
theorem w5275 : W 2 2304 6 = true := W_cons 2 5 2304 6 rfl rfl w5261 w5274
theorem w5278 : PW 2 5 6 60 21600000 = true := PW_step 2 5 6 59 21600000 rfl w5276 w5277
theorem w5280 : PW 2 5 6 61 4320000 = true := PW_step 2 5 6 60 4320000 rfl w5279 w5278
theorem w5282 : PW 2 5 6 62 864000 = true := PW_step 2 5 6 61 864000 rfl w5281 w5280
theorem w5284 : PW 2 5 6 63 172800 = true := PW_step 2 5 6 62 172800 rfl w5283 w5282
theorem w5286 : PW 2 5 6 64 34560 = true := PW_step 2 5 6 63 34560 rfl w5285 w5284
theorem w5289 : PW 3 7 6 63 338688 = true := PW_step 3 7 6 62 338688 rfl w5287 w5288
theorem w5291 : PW 3 7 6 64 48384 = true := PW_step 3 7 6 63 48384 rfl w5290 w5289
theorem w5294 : W 6 6912 6 = true := W_cons 6 17 6912 6 rfl rfl w5292 w5293
theorem w5296 : W 5 6912 6 = true := W_cons 5 13 6912 6 rfl rfl w5295 w5294
theorem w5298 : W 4 6912 6 = true := W_cons 4 11 6912 6 rfl rfl w5297 w5296
theorem w5299 : W 3 6912 6 = true := W_cons 3 7 6912 6 rfl rfl w5291 w5298
theorem w5300 : W 2 6912 6 = true := W_cons 2 5 6912 6 rfl rfl w5286 w5299
theorem w5303 : PW 2 5 6 60 64800000 = true := PW_step 2 5 6 59 64800000 rfl w5301 w5302
theorem w5305 : PW 2 5 6 61 12960000 = true := PW_step 2 5 6 60 12960000 rfl w5304 w5303
theorem w5307 : PW 2 5 6 62 2592000 = true := PW_step 2 5 6 61 2592000 rfl w5306 w5305
theorem w5309 : PW 2 5 6 63 518400 = true := PW_step 2 5 6 62 518400 rfl w5308 w5307
theorem w5311 : PW 2 5 6 64 103680 = true := PW_step 2 5 6 63 103680 rfl w5310 w5309
theorem w5314 : PW 3 7 6 64 145152 = true := PW_step 3 7 6 63 145152 rfl w5312 w5313
theorem w5317 : W 5 20736 6 = true := W_cons 5 13 20736 6 rfl rfl w5315 w5316
theorem w5319 : W 4 20736 6 = true := W_cons 4 11 20736 6 rfl rfl w5318 w5317
theorem w5320 : W 3 20736 6 = true := W_cons 3 7 20736 6 rfl rfl w5314 w5319
theorem w5321 : W 2 20736 6 = true := W_cons 2 5 20736 6 rfl rfl w5311 w5320
theorem w5324 : PW 2 5 6 61 38880000 = true := PW_step 2 5 6 60 38880000 rfl w5322 w5323
theorem w5326 : PW 2 5 6 62 7776000 = true := PW_step 2 5 6 61 7776000 rfl w5325 w5324
theorem w5328 : PW 2 5 6 63 1555200 = true := PW_step 2 5 6 62 1555200 rfl w5327 w5326
theorem w5330 : PW 2 5 6 64 311040 = true := PW_step 2 5 6 63 311040 rfl w5329 w5328
theorem w5333 : W 6 62208 6 = true := W_cons 6 17 62208 6 rfl rfl w5331 w5332
theorem w5335 : W 5 62208 6 = true := W_cons 5 13 62208 6 rfl rfl w5334 w5333
theorem w5337 : W 4 62208 6 = true := W_cons 4 11 62208 6 rfl rfl w5336 w5335
theorem w5339 : W 3 62208 6 = true := W_cons 3 7 62208 6 rfl rfl w5338 w5337
theorem w5340 : W 2 62208 6 = true := W_cons 2 5 62208 6 rfl rfl w5330 w5339
theorem w5343 : PW 2 5 6 62 23328000 = true := PW_step 2 5 6 61 23328000 rfl w5341 w5342
theorem w5345 : PW 2 5 6 63 4665600 = true := PW_step 2 5 6 62 4665600 rfl w5344 w5343
theorem w5347 : PW 2 5 6 64 933120 = true := PW_step 2 5 6 63 933120 rfl w5346 w5345
theorem w5350 : W 10 186624 6 = true := W_cons 10 31 186624 6 rfl rfl w5348 w5349
theorem w5352 : W 9 186624 6 = true := W_cons 9 29 186624 6 rfl rfl w5351 w5350
theorem w5354 : W 8 186624 6 = true := W_cons 8 23 186624 6 rfl rfl w5353 w5352
theorem w5356 : W 7 186624 6 = true := W_cons 7 19 186624 6 rfl rfl w5355 w5354
theorem w5358 : W 6 186624 6 = true := W_cons 6 17 186624 6 rfl rfl w5357 w5356
theorem w5360 : W 5 186624 6 = true := W_cons 5 13 186624 6 rfl rfl w5359 w5358
theorem w5362 : W 4 186624 6 = true := W_cons 4 11 186624 6 rfl rfl w5361 w5360
theorem w5364 : W 3 186624 6 = true := W_cons 3 7 186624 6 rfl rfl w5363 w5362
theorem w5365 : W 2 186624 6 = true := W_cons 2 5 186624 6 rfl rfl w5347 w5364
theorem w5368 : PW 2 5 6 62 69984000 = true := PW_step 2 5 6 61 69984000 rfl w5366 w5367
theorem w5370 : PW 2 5 6 63 13996800 = true := PW_step 2 5 6 62 13996800 rfl w5369 w5368
theorem w5372 : PW 2 5 6 64 2799360 = true := PW_step 2 5 6 63 2799360 rfl w5371 w5370
theorem w5375 : W 7 559872 6 = true := W_cons 7 19 559872 6 rfl rfl w5373 w5374
theorem w5377 : W 6 559872 6 = true := W_cons 6 17 559872 6 rfl rfl w5376 w5375
theorem w5379 : W 5 559872 6 = true := W_cons 5 13 559872 6 rfl rfl w5378 w5377
theorem w5381 : W 4 559872 6 = true := W_cons 4 11 559872 6 rfl rfl w5380 w5379
theorem w5383 : W 3 559872 6 = true := W_cons 3 7 559872 6 rfl rfl w5382 w5381
theorem w5384 : W 2 559872 6 = true := W_cons 2 5 559872 6 rfl rfl w5372 w5383
theorem w5387 : PW 2 5 6 63 41990400 = true := PW_step 2 5 6 62 41990400 rfl w5385 w5386
theorem w5389 : PW 2 5 6 64 8398080 = true := PW_step 2 5 6 63 8398080 rfl w5388 w5387
theorem w5392 : W 5 1679616 6 = true := W_cons 5 13 1679616 6 rfl rfl w5390 w5391
theorem w5394 : W 4 1679616 6 = true := W_cons 4 11 1679616 6 rfl rfl w5393 w5392
theorem w5396 : W 3 1679616 6 = true := W_cons 3 7 1679616 6 rfl rfl w5395 w5394
theorem w5397 : W 2 1679616 6 = true := W_cons 2 5 1679616 6 rfl rfl w5389 w5396
theorem w5400 : PW 2 5 6 64 25194240 = true := PW_step 2 5 6 63 25194240 rfl w5398 w5399
theorem w5403 : W 5 5038848 6 = true := W_cons 5 13 5038848 6 rfl rfl w5401 w5402
theorem w5405 : W 4 5038848 6 = true := W_cons 4 11 5038848 6 rfl rfl w5404 w5403
theorem w5407 : W 3 5038848 6 = true := W_cons 3 7 5038848 6 rfl rfl w5406 w5405
theorem w5408 : W 2 5038848 6 = true := W_cons 2 5 5038848 6 rfl rfl w5400 w5407
theorem w5411 : PW 2 5 6 64 75582720 = true := PW_step 2 5 6 63 75582720 rfl w5409 w5410
theorem w5414 : W 4 15116544 6 = true := W_cons 4 11 15116544 6 rfl rfl w5412 w5413
theorem w5416 : W 3 15116544 6 = true := W_cons 3 7 15116544 6 rfl rfl w5415 w5414
theorem w5417 : W 2 15116544 6 = true := W_cons 2 5 15116544 6 rfl rfl w5411 w5416
theorem w5420 : W 3 45349632 6 = true := W_cons 3 7 45349632 6 rfl rfl w5418 w5419
theorem w5422 : W 2 45349632 6 = true := W_cons 2 5 45349632 6 rfl rfl w5421 w5420
theorem w5425 : W 3 136048896 6 = true := W_cons 3 7 136048896 6 rfl rfl w5423 w5424
theorem w5427 : W 2 136048896 6 = true := W_cons 2 5 136048896 6 rfl rfl w5426 w5425
theorem w5430 : W 8 408146688 6 = true := W_cons 8 23 408146688 6 rfl rfl w5428 w5429
theorem w5432 : W 7 408146688 6 = true := W_cons 7 19 408146688 6 rfl rfl w5431 w5430
theorem w5434 : W 6 408146688 6 = true := W_cons 6 17 408146688 6 rfl rfl w5433 w5432
theorem w5436 : W 5 408146688 6 = true := W_cons 5 13 408146688 6 rfl rfl w5435 w5434
theorem w5438 : W 4 408146688 6 = true := W_cons 4 11 408146688 6 rfl rfl w5437 w5436
theorem w5440 : W 3 408146688 6 = true := W_cons 3 7 408146688 6 rfl rfl w5439 w5438
theorem w5442 : W 2 408146688 6 = true := W_cons 2 5 408146688 6 rfl rfl w5441 w5440
theorem w5445 : PW 1 3 2 51 1224440064 = true := PW_step 1 3 2 50 1224440064 rfl w5443 w5444
theorem w5446 : PW 1 3 2 52 408146688 = true := PW_step 1 3 2 51 408146688 rfl w5442 w5445
theorem w5447 : PW 1 3 2 53 136048896 = true := PW_step 1 3 2 52 136048896 rfl w5427 w5446
theorem w5448 : PW 1 3 2 54 45349632 = true := PW_step 1 3 2 53 45349632 rfl w5422 w5447
theorem w5449 : PW 1 3 2 55 15116544 = true := PW_step 1 3 2 54 15116544 rfl w5417 w5448
theorem w5450 : PW 1 3 2 56 5038848 = true := PW_step 1 3 2 55 5038848 rfl w5408 w5449
theorem w5451 : PW 1 3 2 57 1679616 = true := PW_step 1 3 2 56 1679616 rfl w5397 w5450
theorem w5452 : PW 1 3 2 58 559872 = true := PW_step 1 3 2 57 559872 rfl w5384 w5451
theorem w5453 : PW 1 3 2 59 186624 = true := PW_step 1 3 2 58 186624 rfl w5365 w5452
theorem w5454 : PW 1 3 2 60 62208 = true := PW_step 1 3 2 59 62208 rfl w5340 w5453
theorem w5455 : PW 1 3 2 61 20736 = true := PW_step 1 3 2 60 20736 rfl w5321 w5454
theorem w5456 : PW 1 3 2 62 6912 = true := PW_step 1 3 2 61 6912 rfl w5300 w5455
theorem w5457 : PW 1 3 2 63 2304 = true := PW_step 1 3 2 62 2304 rfl w5275 w5456
theorem w5458 : PW 1 3 2 64 768 = true := PW_step 1 3 2 63 768 rfl w5248 w5457
theorem w5461 : W 5 1280 10 = true := W_cons 5 13 1280 10 rfl rfl w5459 w5460
theorem w5463 : W 4 1280 10 = true := W_cons 4 11 1280 10 rfl rfl w5462 w5461
theorem w5465 : W 3 1280 10 = true := W_cons 3 7 1280 10 rfl rfl w5464 w5463
theorem w5468 : W 4 6400 10 = true := W_cons 4 11 6400 10 rfl rfl w5466 w5467
theorem w5470 : W 3 6400 10 = true := W_cons 3 7 6400 10 rfl rfl w5469 w5468
theorem w5473 : W 4 32000 10 = true := W_cons 4 11 32000 10 rfl rfl w5471 w5472
theorem w5475 : W 3 32000 10 = true := W_cons 3 7 32000 10 rfl rfl w5474 w5473
theorem w5478 : W 4 160000 10 = true := W_cons 4 11 160000 10 rfl rfl w5476 w5477
theorem w5480 : W 3 160000 10 = true := W_cons 3 7 160000 10 rfl rfl w5479 w5478
theorem w5483 : W 5 800000 10 = true := W_cons 5 13 800000 10 rfl rfl w5481 w5482
theorem w5485 : W 4 800000 10 = true := W_cons 4 11 800000 10 rfl rfl w5484 w5483
theorem w5487 : W 3 800000 10 = true := W_cons 3 7 800000 10 rfl rfl w5486 w5485
theorem w5490 : W 3 4000000 10 = true := W_cons 3 7 4000000 10 rfl rfl w5488 w5489
theorem w5493 : PW 2 5 2 56 500000000 = true := PW_step 2 5 2 55 500000000 rfl w5491 w5492
theorem w5495 : PW 2 5 2 57 100000000 = true := PW_step 2 5 2 56 100000000 rfl w5494 w5493
theorem w5497 : PW 2 5 2 58 20000000 = true := PW_step 2 5 2 57 20000000 rfl w5496 w5495
theorem w5498 : PW 2 5 2 59 4000000 = true := PW_step 2 5 2 58 4000000 rfl w5490 w5497
theorem w5499 : PW 2 5 2 60 800000 = true := PW_step 2 5 2 59 800000 rfl w5487 w5498
theorem w5500 : PW 2 5 2 61 160000 = true := PW_step 2 5 2 60 160000 rfl w5480 w5499
theorem w5501 : PW 2 5 2 62 32000 = true := PW_step 2 5 2 61 32000 rfl w5475 w5500
theorem w5502 : PW 2 5 2 63 6400 = true := PW_step 2 5 2 62 6400 rfl w5470 w5501
theorem w5503 : PW 2 5 2 64 1280 = true := PW_step 2 5 2 63 1280 rfl w5465 w5502
theorem w5506 : W 4 1792 14 = true := W_cons 4 11 1792 14 rfl rfl w5504 w5505
theorem w5509 : PW 3 7 2 59 30118144 = true := PW_step 3 7 2 58 30118144 rfl w5507 w5508
theorem w5511 : PW 3 7 2 60 4302592 = true := PW_step 3 7 2 59 4302592 rfl w5510 w5509
theorem w5513 : PW 3 7 2 61 614656 = true := PW_step 3 7 2 60 614656 rfl w5512 w5511
theorem w5515 : PW 3 7 2 62 87808 = true := PW_step 3 7 2 61 87808 rfl w5514 w5513
theorem w5517 : PW 3 7 2 63 12544 = true := PW_step 3 7 2 62 12544 rfl w5516 w5515
theorem w5518 : PW 3 7 2 64 1792 = true := PW_step 3 7 2 63 1792 rfl w5506 w5517
theorem w5521 : PW 4 11 2 61 3748096 = true := PW_step 4 11 2 60 3748096 rfl w5519 w5520
theorem w5523 : PW 4 11 2 62 340736 = true := PW_step 4 11 2 61 340736 rfl w5522 w5521
theorem w5525 : PW 4 11 2 63 30976 = true := PW_step 4 11 2 62 30976 rfl w5524 w5523
theorem w5527 : PW 4 11 2 64 2816 = true := PW_step 4 11 2 63 2816 rfl w5526 w5525
theorem w5530 : PW 5 13 2 63 43264 = true := PW_step 5 13 2 62 43264 rfl w5528 w5529
theorem w5532 : PW 5 13 2 64 3328 = true := PW_step 5 13 2 63 3328 rfl w5531 w5530
theorem w5535 : W 26 256 2 = true := W_cons 26 103 256 2 rfl rfl w5533 w5534
theorem w5537 : W 25 256 2 = true := W_cons 25 101 256 2 rfl rfl w5536 w5535
theorem w5539 : W 24 256 2 = true := W_cons 24 97 256 2 rfl rfl w5538 w5537
theorem w5541 : W 23 256 2 = true := W_cons 23 89 256 2 rfl rfl w5540 w5539
theorem w5543 : W 22 256 2 = true := W_cons 22 83 256 2 rfl rfl w5542 w5541
theorem w5545 : W 21 256 2 = true := W_cons 21 79 256 2 rfl rfl w5544 w5543
theorem w5547 : W 20 256 2 = true := W_cons 20 73 256 2 rfl rfl w5546 w5545
theorem w5549 : W 19 256 2 = true := W_cons 19 71 256 2 rfl rfl w5548 w5547
theorem w5551 : W 18 256 2 = true := W_cons 18 67 256 2 rfl rfl w5550 w5549
theorem w5553 : W 17 256 2 = true := W_cons 17 61 256 2 rfl rfl w5552 w5551
theorem w5555 : W 16 256 2 = true := W_cons 16 59 256 2 rfl rfl w5554 w5553
theorem w5557 : W 15 256 2 = true := W_cons 15 53 256 2 rfl rfl w5556 w5555
theorem w5559 : W 14 256 2 = true := W_cons 14 47 256 2 rfl rfl w5558 w5557
theorem w5561 : W 13 256 2 = true := W_cons 13 43 256 2 rfl rfl w5560 w5559
theorem w5563 : W 12 256 2 = true := W_cons 12 41 256 2 rfl rfl w5562 w5561
theorem w5565 : W 11 256 2 = true := W_cons 11 37 256 2 rfl rfl w5564 w5563
theorem w5567 : W 10 256 2 = true := W_cons 10 31 256 2 rfl rfl w5566 w5565
theorem w5569 : W 9 256 2 = true := W_cons 9 29 256 2 rfl rfl w5568 w5567
theorem w5571 : W 8 256 2 = true := W_cons 8 23 256 2 rfl rfl w5570 w5569
theorem w5573 : W 7 256 2 = true := W_cons 7 19 256 2 rfl rfl w5572 w5571
theorem w5575 : W 6 256 2 = true := W_cons 6 17 256 2 rfl rfl w5574 w5573
theorem w5576 : W 5 256 2 = true := W_cons 5 13 256 2 rfl rfl w5532 w5575
theorem w5577 : W 4 256 2 = true := W_cons 4 11 256 2 rfl rfl w5527 w5576
theorem w5578 : W 3 256 2 = true := W_cons 3 7 256 2 rfl rfl w5518 w5577
theorem w5579 : W 2 256 2 = true := W_cons 2 5 256 2 rfl rfl w5503 w5578
theorem w5580 : W 1 256 2 = true := W_cons 1 3 256 2 rfl rfl w5458 w5579
theorem w5583 : PW 2 5 6 59 24000000 = true := PW_step 2 5 6 58 24000000 rfl w5581 w5582
theorem w5585 : PW 2 5 6 60 4800000 = true := PW_step 2 5 6 59 4800000 rfl w5584 w5583
theorem w5587 : PW 2 5 6 61 960000 = true := PW_step 2 5 6 60 960000 rfl w5586 w5585
theorem w5589 : PW 2 5 6 62 192000 = true := PW_step 2 5 6 61 192000 rfl w5588 w5587
theorem w5591 : PW 2 5 6 63 38400 = true := PW_step 2 5 6 62 38400 rfl w5590 w5589
theorem w5593 : PW 2 5 6 64 7680 = true := PW_step 2 5 6 63 7680 rfl w5592 w5591
theorem w5596 : PW 3 7 6 63 75264 = true := PW_step 3 7 6 62 75264 rfl w5594 w5595
theorem w5598 : PW 3 7 6 64 10752 = true := PW_step 3 7 6 63 10752 rfl w5597 w5596
theorem w5601 : W 7 1536 6 = true := W_cons 7 19 1536 6 rfl rfl w5599 w5600
theorem w5603 : W 6 1536 6 = true := W_cons 6 17 1536 6 rfl rfl w5602 w5601
theorem w5605 : W 5 1536 6 = true := W_cons 5 13 1536 6 rfl rfl w5604 w5603
theorem w5607 : W 4 1536 6 = true := W_cons 4 11 1536 6 rfl rfl w5606 w5605
theorem w5608 : W 3 1536 6 = true := W_cons 3 7 1536 6 rfl rfl w5598 w5607
theorem w5609 : W 2 1536 6 = true := W_cons 2 5 1536 6 rfl rfl w5593 w5608
theorem w5612 : PW 2 5 6 59 72000000 = true := PW_step 2 5 6 58 72000000 rfl w5610 w5611
theorem w5614 : PW 2 5 6 60 14400000 = true := PW_step 2 5 6 59 14400000 rfl w5613 w5612
theorem w5616 : PW 2 5 6 61 2880000 = true := PW_step 2 5 6 60 2880000 rfl w5615 w5614
theorem w5618 : PW 2 5 6 62 576000 = true := PW_step 2 5 6 61 576000 rfl w5617 w5616
theorem w5620 : PW 2 5 6 63 115200 = true := PW_step 2 5 6 62 115200 rfl w5619 w5618
theorem w5622 : PW 2 5 6 64 23040 = true := PW_step 2 5 6 63 23040 rfl w5621 w5620
theorem w5625 : PW 3 7 6 63 225792 = true := PW_step 3 7 6 62 225792 rfl w5623 w5624
theorem w5627 : PW 3 7 6 64 32256 = true := PW_step 3 7 6 63 32256 rfl w5626 w5625
theorem w5630 : W 6 4608 6 = true := W_cons 6 17 4608 6 rfl rfl w5628 w5629
theorem w5632 : W 5 4608 6 = true := W_cons 5 13 4608 6 rfl rfl w5631 w5630
theorem w5634 : W 4 4608 6 = true := W_cons 4 11 4608 6 rfl rfl w5633 w5632
theorem w5635 : W 3 4608 6 = true := W_cons 3 7 4608 6 rfl rfl w5627 w5634
theorem w5636 : W 2 4608 6 = true := W_cons 2 5 4608 6 rfl rfl w5622 w5635
theorem w5639 : PW 2 5 6 60 43200000 = true := PW_step 2 5 6 59 43200000 rfl w5637 w5638
theorem w5641 : PW 2 5 6 61 8640000 = true := PW_step 2 5 6 60 8640000 rfl w5640 w5639
theorem w5643 : PW 2 5 6 62 1728000 = true := PW_step 2 5 6 61 1728000 rfl w5642 w5641
theorem w5645 : PW 2 5 6 63 345600 = true := PW_step 2 5 6 62 345600 rfl w5644 w5643
theorem w5647 : PW 2 5 6 64 69120 = true := PW_step 2 5 6 63 69120 rfl w5646 w5645
theorem w5650 : PW 3 7 6 64 96768 = true := PW_step 3 7 6 63 96768 rfl w5648 w5649
theorem w5653 : W 6 13824 6 = true := W_cons 6 17 13824 6 rfl rfl w5651 w5652
theorem w5655 : W 5 13824 6 = true := W_cons 5 13 13824 6 rfl rfl w5654 w5653
theorem w5657 : W 4 13824 6 = true := W_cons 4 11 13824 6 rfl rfl w5656 w5655
theorem w5658 : W 3 13824 6 = true := W_cons 3 7 13824 6 rfl rfl w5650 w5657
theorem w5659 : W 2 13824 6 = true := W_cons 2 5 13824 6 rfl rfl w5647 w5658
theorem w5662 : PW 2 5 6 61 25920000 = true := PW_step 2 5 6 60 25920000 rfl w5660 w5661
theorem w5664 : PW 2 5 6 62 5184000 = true := PW_step 2 5 6 61 5184000 rfl w5663 w5662
theorem w5666 : PW 2 5 6 63 1036800 = true := PW_step 2 5 6 62 1036800 rfl w5665 w5664
theorem w5668 : PW 2 5 6 64 207360 = true := PW_step 2 5 6 63 207360 rfl w5667 w5666
theorem w5671 : PW 3 7 6 64 290304 = true := PW_step 3 7 6 63 290304 rfl w5669 w5670
theorem w5674 : W 6 41472 6 = true := W_cons 6 17 41472 6 rfl rfl w5672 w5673
theorem w5676 : W 5 41472 6 = true := W_cons 5 13 41472 6 rfl rfl w5675 w5674
theorem w5678 : W 4 41472 6 = true := W_cons 4 11 41472 6 rfl rfl w5677 w5676
theorem w5679 : W 3 41472 6 = true := W_cons 3 7 41472 6 rfl rfl w5671 w5678
theorem w5680 : W 2 41472 6 = true := W_cons 2 5 41472 6 rfl rfl w5668 w5679
theorem w5683 : PW 2 5 6 62 15552000 = true := PW_step 2 5 6 61 15552000 rfl w5681 w5682
theorem w5685 : PW 2 5 6 63 3110400 = true := PW_step 2 5 6 62 3110400 rfl w5684 w5683
theorem w5687 : PW 2 5 6 64 622080 = true := PW_step 2 5 6 63 622080 rfl w5686 w5685
theorem w5690 : W 7 124416 6 = true := W_cons 7 19 124416 6 rfl rfl w5688 w5689
theorem w5692 : W 6 124416 6 = true := W_cons 6 17 124416 6 rfl rfl w5691 w5690
theorem w5694 : W 5 124416 6 = true := W_cons 5 13 124416 6 rfl rfl w5693 w5692
theorem w5696 : W 4 124416 6 = true := W_cons 4 11 124416 6 rfl rfl w5695 w5694
theorem w5698 : W 3 124416 6 = true := W_cons 3 7 124416 6 rfl rfl w5697 w5696
theorem w5699 : W 2 124416 6 = true := W_cons 2 5 124416 6 rfl rfl w5687 w5698
theorem w5702 : PW 2 5 6 62 46656000 = true := PW_step 2 5 6 61 46656000 rfl w5700 w5701
theorem w5704 : PW 2 5 6 63 9331200 = true := PW_step 2 5 6 62 9331200 rfl w5703 w5702
theorem w5706 : PW 2 5 6 64 1866240 = true := PW_step 2 5 6 63 1866240 rfl w5705 w5704
theorem w5709 : W 9 373248 6 = true := W_cons 9 29 373248 6 rfl rfl w5707 w5708
theorem w5711 : W 8 373248 6 = true := W_cons 8 23 373248 6 rfl rfl w5710 w5709
theorem w5713 : W 7 373248 6 = true := W_cons 7 19 373248 6 rfl rfl w5712 w5711
theorem w5715 : W 6 373248 6 = true := W_cons 6 17 373248 6 rfl rfl w5714 w5713
theorem w5717 : W 5 373248 6 = true := W_cons 5 13 373248 6 rfl rfl w5716 w5715
theorem w5719 : W 4 373248 6 = true := W_cons 4 11 373248 6 rfl rfl w5718 w5717
theorem w5721 : W 3 373248 6 = true := W_cons 3 7 373248 6 rfl rfl w5720 w5719
theorem w5722 : W 2 373248 6 = true := W_cons 2 5 373248 6 rfl rfl w5706 w5721
theorem w5725 : PW 2 5 6 63 27993600 = true := PW_step 2 5 6 62 27993600 rfl w5723 w5724
theorem w5727 : PW 2 5 6 64 5598720 = true := PW_step 2 5 6 63 5598720 rfl w5726 w5725
theorem w5730 : W 5 1119744 6 = true := W_cons 5 13 1119744 6 rfl rfl w5728 w5729
theorem w5732 : W 4 1119744 6 = true := W_cons 4 11 1119744 6 rfl rfl w5731 w5730
theorem w5734 : W 3 1119744 6 = true := W_cons 3 7 1119744 6 rfl rfl w5733 w5732
theorem w5735 : W 2 1119744 6 = true := W_cons 2 5 1119744 6 rfl rfl w5727 w5734
theorem w5738 : PW 2 5 6 64 16796160 = true := PW_step 2 5 6 63 16796160 rfl w5736 w5737
theorem w5741 : W 5 3359232 6 = true := W_cons 5 13 3359232 6 rfl rfl w5739 w5740
theorem w5743 : W 4 3359232 6 = true := W_cons 4 11 3359232 6 rfl rfl w5742 w5741
theorem w5745 : W 3 3359232 6 = true := W_cons 3 7 3359232 6 rfl rfl w5744 w5743
theorem w5746 : W 2 3359232 6 = true := W_cons 2 5 3359232 6 rfl rfl w5738 w5745
theorem w5749 : PW 2 5 6 64 50388480 = true := PW_step 2 5 6 63 50388480 rfl w5747 w5748
theorem w5752 : W 4 10077696 6 = true := W_cons 4 11 10077696 6 rfl rfl w5750 w5751
theorem w5754 : W 3 10077696 6 = true := W_cons 3 7 10077696 6 rfl rfl w5753 w5752
theorem w5755 : W 2 10077696 6 = true := W_cons 2 5 10077696 6 rfl rfl w5749 w5754
theorem w5758 : W 4 30233088 6 = true := W_cons 4 11 30233088 6 rfl rfl w5756 w5757
theorem w5760 : W 3 30233088 6 = true := W_cons 3 7 30233088 6 rfl rfl w5759 w5758
theorem w5762 : W 2 30233088 6 = true := W_cons 2 5 30233088 6 rfl rfl w5761 w5760
theorem w5765 : W 3 90699264 6 = true := W_cons 3 7 90699264 6 rfl rfl w5763 w5764
theorem w5767 : W 2 90699264 6 = true := W_cons 2 5 90699264 6 rfl rfl w5766 w5765
theorem w5770 : W 5 272097792 6 = true := W_cons 5 13 272097792 6 rfl rfl w5768 w5769
theorem w5772 : W 4 272097792 6 = true := W_cons 4 11 272097792 6 rfl rfl w5771 w5770
theorem w5774 : W 3 272097792 6 = true := W_cons 3 7 272097792 6 rfl rfl w5773 w5772
theorem w5776 : W 2 272097792 6 = true := W_cons 2 5 272097792 6 rfl rfl w5775 w5774
theorem w5779 : W 3 816293376 6 = true := W_cons 3 7 816293376 6 rfl rfl w5777 w5778
theorem w5781 : W 2 816293376 6 = true := W_cons 2 5 816293376 6 rfl rfl w5780 w5779
theorem w5783 : PW 1 3 2 52 816293376 = true := PW_step 1 3 2 51 816293376 rfl w5781 w5782
theorem w5784 : PW 1 3 2 53 272097792 = true := PW_step 1 3 2 52 272097792 rfl w5776 w5783
theorem w5785 : PW 1 3 2 54 90699264 = true := PW_step 1 3 2 53 90699264 rfl w5767 w5784
theorem w5786 : PW 1 3 2 55 30233088 = true := PW_step 1 3 2 54 30233088 rfl w5762 w5785
theorem w5787 : PW 1 3 2 56 10077696 = true := PW_step 1 3 2 55 10077696 rfl w5755 w5786
theorem w5788 : PW 1 3 2 57 3359232 = true := PW_step 1 3 2 56 3359232 rfl w5746 w5787
theorem w5789 : PW 1 3 2 58 1119744 = true := PW_step 1 3 2 57 1119744 rfl w5735 w5788
theorem w5790 : PW 1 3 2 59 373248 = true := PW_step 1 3 2 58 373248 rfl w5722 w5789
theorem w5791 : PW 1 3 2 60 124416 = true := PW_step 1 3 2 59 124416 rfl w5699 w5790
theorem w5792 : PW 1 3 2 61 41472 = true := PW_step 1 3 2 60 41472 rfl w5680 w5791
theorem w5793 : PW 1 3 2 62 13824 = true := PW_step 1 3 2 61 13824 rfl w5659 w5792
theorem w5794 : PW 1 3 2 63 4608 = true := PW_step 1 3 2 62 4608 rfl w5636 w5793
theorem w5795 : PW 1 3 2 64 1536 = true := PW_step 1 3 2 63 1536 rfl w5609 w5794
theorem w5798 : W 5 2560 10 = true := W_cons 5 13 2560 10 rfl rfl w5796 w5797
theorem w5800 : W 4 2560 10 = true := W_cons 4 11 2560 10 rfl rfl w5799 w5798
theorem w5802 : W 3 2560 10 = true := W_cons 3 7 2560 10 rfl rfl w5801 w5800
theorem w5805 : W 4 12800 10 = true := W_cons 4 11 12800 10 rfl rfl w5803 w5804
theorem w5807 : W 3 12800 10 = true := W_cons 3 7 12800 10 rfl rfl w5806 w5805
theorem w5810 : W 4 64000 10 = true := W_cons 4 11 64000 10 rfl rfl w5808 w5809
theorem w5812 : W 3 64000 10 = true := W_cons 3 7 64000 10 rfl rfl w5811 w5810
theorem w5815 : W 4 320000 10 = true := W_cons 4 11 320000 10 rfl rfl w5813 w5814
theorem w5817 : W 3 320000 10 = true := W_cons 3 7 320000 10 rfl rfl w5816 w5815
theorem w5820 : W 4 1600000 10 = true := W_cons 4 11 1600000 10 rfl rfl w5818 w5819
theorem w5822 : W 3 1600000 10 = true := W_cons 3 7 1600000 10 rfl rfl w5821 w5820
theorem w5825 : W 3 8000000 10 = true := W_cons 3 7 8000000 10 rfl rfl w5823 w5824
theorem w5828 : PW 2 5 2 56 1000000000 = true := PW_step 2 5 2 55 1000000000 rfl w5826 w5827
theorem w5830 : PW 2 5 2 57 200000000 = true := PW_step 2 5 2 56 200000000 rfl w5829 w5828
theorem w5832 : PW 2 5 2 58 40000000 = true := PW_step 2 5 2 57 40000000 rfl w5831 w5830
theorem w5833 : PW 2 5 2 59 8000000 = true := PW_step 2 5 2 58 8000000 rfl w5825 w5832
theorem w5834 : PW 2 5 2 60 1600000 = true := PW_step 2 5 2 59 1600000 rfl w5822 w5833
theorem w5835 : PW 2 5 2 61 320000 = true := PW_step 2 5 2 60 320000 rfl w5817 w5834
theorem w5836 : PW 2 5 2 62 64000 = true := PW_step 2 5 2 61 64000 rfl w5812 w5835
theorem w5837 : PW 2 5 2 63 12800 = true := PW_step 2 5 2 62 12800 rfl w5807 w5836
theorem w5838 : PW 2 5 2 64 2560 = true := PW_step 2 5 2 63 2560 rfl w5802 w5837
theorem w5841 : W 4 3584 14 = true := W_cons 4 11 3584 14 rfl rfl w5839 w5840
theorem w5844 : PW 3 7 2 59 60236288 = true := PW_step 3 7 2 58 60236288 rfl w5842 w5843
theorem w5846 : PW 3 7 2 60 8605184 = true := PW_step 3 7 2 59 8605184 rfl w5845 w5844
theorem w5848 : PW 3 7 2 61 1229312 = true := PW_step 3 7 2 60 1229312 rfl w5847 w5846
theorem w5850 : PW 3 7 2 62 175616 = true := PW_step 3 7 2 61 175616 rfl w5849 w5848
theorem w5852 : PW 3 7 2 63 25088 = true := PW_step 3 7 2 62 25088 rfl w5851 w5850
theorem w5853 : PW 3 7 2 64 3584 = true := PW_step 3 7 2 63 3584 rfl w5841 w5852
theorem w5856 : PW 4 11 2 62 681472 = true := PW_step 4 11 2 61 681472 rfl w5854 w5855
theorem w5858 : PW 4 11 2 63 61952 = true := PW_step 4 11 2 62 61952 rfl w5857 w5856
theorem w5860 : PW 4 11 2 64 5632 = true := PW_step 4 11 2 63 5632 rfl w5859 w5858
theorem w5863 : PW 5 13 2 64 6656 = true := PW_step 5 13 2 63 6656 rfl w5861 w5862
theorem w5866 : W 17 512 2 = true := W_cons 17 61 512 2 rfl rfl w5864 w5865
theorem w5868 : W 16 512 2 = true := W_cons 16 59 512 2 rfl rfl w5867 w5866
theorem w5870 : W 15 512 2 = true := W_cons 15 53 512 2 rfl rfl w5869 w5868
theorem w5872 : W 14 512 2 = true := W_cons 14 47 512 2 rfl rfl w5871 w5870
theorem w5874 : W 13 512 2 = true := W_cons 13 43 512 2 rfl rfl w5873 w5872
theorem w5876 : W 12 512 2 = true := W_cons 12 41 512 2 rfl rfl w5875 w5874
theorem w5878 : W 11 512 2 = true := W_cons 11 37 512 2 rfl rfl w5877 w5876
theorem w5880 : W 10 512 2 = true := W_cons 10 31 512 2 rfl rfl w5879 w5878
theorem w5882 : W 9 512 2 = true := W_cons 9 29 512 2 rfl rfl w5881 w5880
theorem w5884 : W 8 512 2 = true := W_cons 8 23 512 2 rfl rfl w5883 w5882
theorem w5886 : W 7 512 2 = true := W_cons 7 19 512 2 rfl rfl w5885 w5884
theorem w5888 : W 6 512 2 = true := W_cons 6 17 512 2 rfl rfl w5887 w5886
theorem w5889 : W 5 512 2 = true := W_cons 5 13 512 2 rfl rfl w5863 w5888
theorem w5890 : W 4 512 2 = true := W_cons 4 11 512 2 rfl rfl w5860 w5889
theorem w5891 : W 3 512 2 = true := W_cons 3 7 512 2 rfl rfl w5853 w5890
theorem w5892 : W 2 512 2 = true := W_cons 2 5 512 2 rfl rfl w5838 w5891
theorem w5893 : W 1 512 2 = true := W_cons 1 3 512 2 rfl rfl w5795 w5892
theorem w5896 : PW 2 5 6 59 48000000 = true := PW_step 2 5 6 58 48000000 rfl w5894 w5895
theorem w5898 : PW 2 5 6 60 9600000 = true := PW_step 2 5 6 59 9600000 rfl w5897 w5896
theorem w5900 : PW 2 5 6 61 1920000 = true := PW_step 2 5 6 60 1920000 rfl w5899 w5898
theorem w5902 : PW 2 5 6 62 384000 = true := PW_step 2 5 6 61 384000 rfl w5901 w5900
theorem w5904 : PW 2 5 6 63 76800 = true := PW_step 2 5 6 62 76800 rfl w5903 w5902
theorem w5906 : PW 2 5 6 64 15360 = true := PW_step 2 5 6 63 15360 rfl w5905 w5904
theorem w5909 : PW 3 7 6 63 150528 = true := PW_step 3 7 6 62 150528 rfl w5907 w5908
theorem w5911 : PW 3 7 6 64 21504 = true := PW_step 3 7 6 63 21504 rfl w5910 w5909
theorem w5914 : W 6 3072 6 = true := W_cons 6 17 3072 6 rfl rfl w5912 w5913
theorem w5916 : W 5 3072 6 = true := W_cons 5 13 3072 6 rfl rfl w5915 w5914
theorem w5918 : W 4 3072 6 = true := W_cons 4 11 3072 6 rfl rfl w5917 w5916
theorem w5919 : W 3 3072 6 = true := W_cons 3 7 3072 6 rfl rfl w5911 w5918
theorem w5920 : W 2 3072 6 = true := W_cons 2 5 3072 6 rfl rfl w5906 w5919
theorem w5923 : PW 2 5 6 60 28800000 = true := PW_step 2 5 6 59 28800000 rfl w5921 w5922
theorem w5925 : PW 2 5 6 61 5760000 = true := PW_step 2 5 6 60 5760000 rfl w5924 w5923
theorem w5927 : PW 2 5 6 62 1152000 = true := PW_step 2 5 6 61 1152000 rfl w5926 w5925
theorem w5929 : PW 2 5 6 63 230400 = true := PW_step 2 5 6 62 230400 rfl w5928 w5927
theorem w5931 : PW 2 5 6 64 46080 = true := PW_step 2 5 6 63 46080 rfl w5930 w5929
theorem w5934 : PW 3 7 6 64 64512 = true := PW_step 3 7 6 63 64512 rfl w5932 w5933
theorem w5937 : W 6 9216 6 = true := W_cons 6 17 9216 6 rfl rfl w5935 w5936
theorem w5939 : W 5 9216 6 = true := W_cons 5 13 9216 6 rfl rfl w5938 w5937
theorem w5941 : W 4 9216 6 = true := W_cons 4 11 9216 6 rfl rfl w5940 w5939
theorem w5942 : W 3 9216 6 = true := W_cons 3 7 9216 6 rfl rfl w5934 w5941
theorem w5943 : W 2 9216 6 = true := W_cons 2 5 9216 6 rfl rfl w5931 w5942
theorem w5946 : PW 2 5 6 61 17280000 = true := PW_step 2 5 6 60 17280000 rfl w5944 w5945
theorem w5948 : PW 2 5 6 62 3456000 = true := PW_step 2 5 6 61 3456000 rfl w5947 w5946
theorem w5950 : PW 2 5 6 63 691200 = true := PW_step 2 5 6 62 691200 rfl w5949 w5948
theorem w5952 : PW 2 5 6 64 138240 = true := PW_step 2 5 6 63 138240 rfl w5951 w5950
theorem w5955 : PW 3 7 6 64 193536 = true := PW_step 3 7 6 63 193536 rfl w5953 w5954
theorem w5958 : W 5 27648 6 = true := W_cons 5 13 27648 6 rfl rfl w5956 w5957
theorem w5960 : W 4 27648 6 = true := W_cons 4 11 27648 6 rfl rfl w5959 w5958
theorem w5961 : W 3 27648 6 = true := W_cons 3 7 27648 6 rfl rfl w5955 w5960
theorem w5962 : W 2 27648 6 = true := W_cons 2 5 27648 6 rfl rfl w5952 w5961
theorem w5965 : PW 2 5 6 61 51840000 = true := PW_step 2 5 6 60 51840000 rfl w5963 w5964
theorem w5967 : PW 2 5 6 62 10368000 = true := PW_step 2 5 6 61 10368000 rfl w5966 w5965
theorem w5969 : PW 2 5 6 63 2073600 = true := PW_step 2 5 6 62 2073600 rfl w5968 w5967
theorem w5971 : PW 2 5 6 64 414720 = true := PW_step 2 5 6 63 414720 rfl w5970 w5969
theorem w5974 : W 6 82944 6 = true := W_cons 6 17 82944 6 rfl rfl w5972 w5973
theorem w5976 : W 5 82944 6 = true := W_cons 5 13 82944 6 rfl rfl w5975 w5974
theorem w5978 : W 4 82944 6 = true := W_cons 4 11 82944 6 rfl rfl w5977 w5976
theorem w5980 : W 3 82944 6 = true := W_cons 3 7 82944 6 rfl rfl w5979 w5978
theorem w5981 : W 2 82944 6 = true := W_cons 2 5 82944 6 rfl rfl w5971 w5980
theorem w5984 : PW 2 5 6 62 31104000 = true := PW_step 2 5 6 61 31104000 rfl w5982 w5983
theorem w5986 : PW 2 5 6 63 6220800 = true := PW_step 2 5 6 62 6220800 rfl w5985 w5984
theorem w5988 : PW 2 5 6 64 1244160 = true := PW_step 2 5 6 63 1244160 rfl w5987 w5986
theorem w5991 : W 16 248832 6 = true := W_cons 16 59 248832 6 rfl rfl w5989 w5990
theorem w5993 : W 15 248832 6 = true := W_cons 15 53 248832 6 rfl rfl w5992 w5991
theorem w5995 : W 14 248832 6 = true := W_cons 14 47 248832 6 rfl rfl w5994 w5993
theorem w5997 : W 13 248832 6 = true := W_cons 13 43 248832 6 rfl rfl w5996 w5995
theorem w5999 : W 12 248832 6 = true := W_cons 12 41 248832 6 rfl rfl w5998 w5997
theorem w6001 : W 11 248832 6 = true := W_cons 11 37 248832 6 rfl rfl w6000 w5999
theorem w6003 : W 10 248832 6 = true := W_cons 10 31 248832 6 rfl rfl w6002 w6001
theorem w6005 : W 9 248832 6 = true := W_cons 9 29 248832 6 rfl rfl w6004 w6003
theorem w6007 : W 8 248832 6 = true := W_cons 8 23 248832 6 rfl rfl w6006 w6005
theorem w6009 : W 7 248832 6 = true := W_cons 7 19 248832 6 rfl rfl w6008 w6007
theorem w6011 : W 6 248832 6 = true := W_cons 6 17 248832 6 rfl rfl w6010 w6009
theorem w6013 : W 5 248832 6 = true := W_cons 5 13 248832 6 rfl rfl w6012 w6011
theorem w6015 : W 4 248832 6 = true := W_cons 4 11 248832 6 rfl rfl w6014 w6013
theorem w6017 : W 3 248832 6 = true := W_cons 3 7 248832 6 rfl rfl w6016 w6015
theorem w6018 : W 2 248832 6 = true := W_cons 2 5 248832 6 rfl rfl w5988 w6017
theorem w6021 : PW 2 5 6 62 93312000 = true := PW_step 2 5 6 61 93312000 rfl w6019 w6020
theorem w6023 : PW 2 5 6 63 18662400 = true := PW_step 2 5 6 62 18662400 rfl w6022 w6021
theorem w6025 : PW 2 5 6 64 3732480 = true := PW_step 2 5 6 63 3732480 rfl w6024 w6023
theorem w6028 : W 6 746496 6 = true := W_cons 6 17 746496 6 rfl rfl w6026 w6027
theorem w6030 : W 5 746496 6 = true := W_cons 5 13 746496 6 rfl rfl w6029 w6028
theorem w6032 : W 4 746496 6 = true := W_cons 4 11 746496 6 rfl rfl w6031 w6030
theorem w6034 : W 3 746496 6 = true := W_cons 3 7 746496 6 rfl rfl w6033 w6032
theorem w6035 : W 2 746496 6 = true := W_cons 2 5 746496 6 rfl rfl w6025 w6034
theorem w6038 : PW 2 5 6 63 55987200 = true := PW_step 2 5 6 62 55987200 rfl w6036 w6037
theorem w6040 : PW 2 5 6 64 11197440 = true := PW_step 2 5 6 63 11197440 rfl w6039 w6038
theorem w6043 : W 5 2239488 6 = true := W_cons 5 13 2239488 6 rfl rfl w6041 w6042
theorem w6045 : W 4 2239488 6 = true := W_cons 4 11 2239488 6 rfl rfl w6044 w6043
theorem w6047 : W 3 2239488 6 = true := W_cons 3 7 2239488 6 rfl rfl w6046 w6045
theorem w6048 : W 2 2239488 6 = true := W_cons 2 5 2239488 6 rfl rfl w6040 w6047
theorem w6051 : PW 2 5 6 64 33592320 = true := PW_step 2 5 6 63 33592320 rfl w6049 w6050
theorem w6054 : W 4 6718464 6 = true := W_cons 4 11 6718464 6 rfl rfl w6052 w6053
theorem w6056 : W 3 6718464 6 = true := W_cons 3 7 6718464 6 rfl rfl w6055 w6054
theorem w6057 : W 2 6718464 6 = true := W_cons 2 5 6718464 6 rfl rfl w6051 w6056
theorem w6060 : W 4 20155392 6 = true := W_cons 4 11 20155392 6 rfl rfl w6058 w6059
theorem w6062 : W 3 20155392 6 = true := W_cons 3 7 20155392 6 rfl rfl w6061 w6060
theorem w6064 : W 2 20155392 6 = true := W_cons 2 5 20155392 6 rfl rfl w6063 w6062
theorem w6067 : W 3 60466176 6 = true := W_cons 3 7 60466176 6 rfl rfl w6065 w6066
theorem w6069 : W 2 60466176 6 = true := W_cons 2 5 60466176 6 rfl rfl w6068 w6067
theorem w6072 : W 4 181398528 6 = true := W_cons 4 11 181398528 6 rfl rfl w6070 w6071
theorem w6074 : W 3 181398528 6 = true := W_cons 3 7 181398528 6 rfl rfl w6073 w6072
theorem w6076 : W 2 181398528 6 = true := W_cons 2 5 181398528 6 rfl rfl w6075 w6074
theorem w6079 : W 7 544195584 6 = true := W_cons 7 19 544195584 6 rfl rfl w6077 w6078
theorem w6081 : W 6 544195584 6 = true := W_cons 6 17 544195584 6 rfl rfl w6080 w6079
theorem w6083 : W 5 544195584 6 = true := W_cons 5 13 544195584 6 rfl rfl w6082 w6081
theorem w6085 : W 4 544195584 6 = true := W_cons 4 11 544195584 6 rfl rfl w6084 w6083
theorem w6087 : W 3 544195584 6 = true := W_cons 3 7 544195584 6 rfl rfl w6086 w6085
theorem w6089 : W 2 544195584 6 = true := W_cons 2 5 544195584 6 rfl rfl w6088 w6087
theorem w6091 : PW 1 3 2 53 544195584 = true := PW_step 1 3 2 52 544195584 rfl w6089 w6090
theorem w6092 : PW 1 3 2 54 181398528 = true := PW_step 1 3 2 53 181398528 rfl w6076 w6091
theorem w6093 : PW 1 3 2 55 60466176 = true := PW_step 1 3 2 54 60466176 rfl w6069 w6092
theorem w6094 : PW 1 3 2 56 20155392 = true := PW_step 1 3 2 55 20155392 rfl w6064 w6093
theorem w6095 : PW 1 3 2 57 6718464 = true := PW_step 1 3 2 56 6718464 rfl w6057 w6094
theorem w6096 : PW 1 3 2 58 2239488 = true := PW_step 1 3 2 57 2239488 rfl w6048 w6095
theorem w6097 : PW 1 3 2 59 746496 = true := PW_step 1 3 2 58 746496 rfl w6035 w6096
theorem w6098 : PW 1 3 2 60 248832 = true := PW_step 1 3 2 59 248832 rfl w6018 w6097
theorem w6099 : PW 1 3 2 61 82944 = true := PW_step 1 3 2 60 82944 rfl w5981 w6098
theorem w6100 : PW 1 3 2 62 27648 = true := PW_step 1 3 2 61 27648 rfl w5962 w6099
theorem w6101 : PW 1 3 2 63 9216 = true := PW_step 1 3 2 62 9216 rfl w5943 w6100
theorem w6102 : PW 1 3 2 64 3072 = true := PW_step 1 3 2 63 3072 rfl w5920 w6101
theorem w6105 : W 4 5120 10 = true := W_cons 4 11 5120 10 rfl rfl w6103 w6104
theorem w6107 : W 3 5120 10 = true := W_cons 3 7 5120 10 rfl rfl w6106 w6105
theorem w6110 : W 4 25600 10 = true := W_cons 4 11 25600 10 rfl rfl w6108 w6109
theorem w6112 : W 3 25600 10 = true := W_cons 3 7 25600 10 rfl rfl w6111 w6110
theorem w6115 : W 3 128000 10 = true := W_cons 3 7 128000 10 rfl rfl w6113 w6114
theorem w6118 : W 5 640000 10 = true := W_cons 5 13 640000 10 rfl rfl w6116 w6117
theorem w6120 : W 4 640000 10 = true := W_cons 4 11 640000 10 rfl rfl w6119 w6118
theorem w6122 : W 3 640000 10 = true := W_cons 3 7 640000 10 rfl rfl w6121 w6120
theorem w6125 : W 3 3200000 10 = true := W_cons 3 7 3200000 10 rfl rfl w6123 w6124
theorem w6128 : W 3 16000000 10 = true := W_cons 3 7 16000000 10 rfl rfl w6126 w6127
theorem w6131 : PW 2 5 2 57 400000000 = true := PW_step 2 5 2 56 400000000 rfl w6129 w6130
theorem w6133 : PW 2 5 2 58 80000000 = true := PW_step 2 5 2 57 80000000 rfl w6132 w6131
theorem w6134 : PW 2 5 2 59 16000000 = true := PW_step 2 5 2 58 16000000 rfl w6128 w6133
theorem w6135 : PW 2 5 2 60 3200000 = true := PW_step 2 5 2 59 3200000 rfl w6125 w6134
theorem w6136 : PW 2 5 2 61 640000 = true := PW_step 2 5 2 60 640000 rfl w6122 w6135
theorem w6137 : PW 2 5 2 62 128000 = true := PW_step 2 5 2 61 128000 rfl w6115 w6136
theorem w6138 : PW 2 5 2 63 25600 = true := PW_step 2 5 2 62 25600 rfl w6112 w6137
theorem w6139 : PW 2 5 2 64 5120 = true := PW_step 2 5 2 63 5120 rfl w6107 w6138
theorem w6142 : PW 3 7 2 59 120472576 = true := PW_step 3 7 2 58 120472576 rfl w6140 w6141
theorem w6144 : PW 3 7 2 60 17210368 = true := PW_step 3 7 2 59 17210368 rfl w6143 w6142
theorem w6146 : PW 3 7 2 61 2458624 = true := PW_step 3 7 2 60 2458624 rfl w6145 w6144
theorem w6148 : PW 3 7 2 62 351232 = true := PW_step 3 7 2 61 351232 rfl w6147 w6146
theorem w6150 : PW 3 7 2 63 50176 = true := PW_step 3 7 2 62 50176 rfl w6149 w6148
theorem w6152 : PW 3 7 2 64 7168 = true := PW_step 3 7 2 63 7168 rfl w6151 w6150
theorem w6155 : PW 4 11 2 62 1362944 = true := PW_step 4 11 2 61 1362944 rfl w6153 w6154
theorem w6157 : PW 4 11 2 63 123904 = true := PW_step 4 11 2 62 123904 rfl w6156 w6155
theorem w6159 : PW 4 11 2 64 11264 = true := PW_step 4 11 2 63 11264 rfl w6158 w6157
theorem w6162 : PW 5 13 2 64 13312 = true := PW_step 5 13 2 63 13312 rfl w6160 w6161
theorem w6165 : W 15 1024 2 = true := W_cons 15 53 1024 2 rfl rfl w6163 w6164
theorem w6167 : W 14 1024 2 = true := W_cons 14 47 1024 2 rfl rfl w6166 w6165
theorem w6169 : W 13 1024 2 = true := W_cons 13 43 1024 2 rfl rfl w6168 w6167
theorem w6171 : W 12 1024 2 = true := W_cons 12 41 1024 2 rfl rfl w6170 w6169
theorem w6173 : W 11 1024 2 = true := W_cons 11 37 1024 2 rfl rfl w6172 w6171
theorem w6175 : W 10 1024 2 = true := W_cons 10 31 1024 2 rfl rfl w6174 w6173
theorem w6177 : W 9 1024 2 = true := W_cons 9 29 1024 2 rfl rfl w6176 w6175
theorem w6179 : W 8 1024 2 = true := W_cons 8 23 1024 2 rfl rfl w6178 w6177
theorem w6181 : W 7 1024 2 = true := W_cons 7 19 1024 2 rfl rfl w6180 w6179
theorem w6183 : W 6 1024 2 = true := W_cons 6 17 1024 2 rfl rfl w6182 w6181
theorem w6184 : W 5 1024 2 = true := W_cons 5 13 1024 2 rfl rfl w6162 w6183
theorem w6185 : W 4 1024 2 = true := W_cons 4 11 1024 2 rfl rfl w6159 w6184
theorem w6186 : W 3 1024 2 = true := W_cons 3 7 1024 2 rfl rfl w6152 w6185
theorem w6187 : W 2 1024 2 = true := W_cons 2 5 1024 2 rfl rfl w6139 w6186
theorem w6188 : W 1 1024 2 = true := W_cons 1 3 1024 2 rfl rfl w6102 w6187
theorem w6191 : PW 2 5 6 60 19200000 = true := PW_step 2 5 6 59 19200000 rfl w6189 w6190
theorem w6193 : PW 2 5 6 61 3840000 = true := PW_step 2 5 6 60 3840000 rfl w6192 w6191
theorem w6195 : PW 2 5 6 62 768000 = true := PW_step 2 5 6 61 768000 rfl w6194 w6193
theorem w6197 : PW 2 5 6 63 153600 = true := PW_step 2 5 6 62 153600 rfl w6196 w6195
theorem w6199 : PW 2 5 6 64 30720 = true := PW_step 2 5 6 63 30720 rfl w6198 w6197
theorem w6202 : PW 3 7 6 63 301056 = true := PW_step 3 7 6 62 301056 rfl w6200 w6201
theorem w6204 : PW 3 7 6 64 43008 = true := PW_step 3 7 6 63 43008 rfl w6203 w6202
theorem w6207 : W 6 6144 6 = true := W_cons 6 17 6144 6 rfl rfl w6205 w6206
theorem w6209 : W 5 6144 6 = true := W_cons 5 13 6144 6 rfl rfl w6208 w6207
theorem w6211 : W 4 6144 6 = true := W_cons 4 11 6144 6 rfl rfl w6210 w6209
theorem w6212 : W 3 6144 6 = true := W_cons 3 7 6144 6 rfl rfl w6204 w6211
theorem w6213 : W 2 6144 6 = true := W_cons 2 5 6144 6 rfl rfl w6199 w6212
theorem w6216 : PW 2 5 6 60 57600000 = true := PW_step 2 5 6 59 57600000 rfl w6214 w6215
theorem w6218 : PW 2 5 6 61 11520000 = true := PW_step 2 5 6 60 11520000 rfl w6217 w6216
theorem w6220 : PW 2 5 6 62 2304000 = true := PW_step 2 5 6 61 2304000 rfl w6219 w6218
theorem w6222 : PW 2 5 6 63 460800 = true := PW_step 2 5 6 62 460800 rfl w6221 w6220
theorem w6224 : PW 2 5 6 64 92160 = true := PW_step 2 5 6 63 92160 rfl w6223 w6222
theorem w6227 : PW 3 7 6 64 129024 = true := PW_step 3 7 6 63 129024 rfl w6225 w6226
theorem w6230 : W 5 18432 6 = true := W_cons 5 13 18432 6 rfl rfl w6228 w6229
theorem w6232 : W 4 18432 6 = true := W_cons 4 11 18432 6 rfl rfl w6231 w6230
theorem w6233 : W 3 18432 6 = true := W_cons 3 7 18432 6 rfl rfl w6227 w6232
theorem w6234 : W 2 18432 6 = true := W_cons 2 5 18432 6 rfl rfl w6224 w6233
theorem w6237 : PW 2 5 6 61 34560000 = true := PW_step 2 5 6 60 34560000 rfl w6235 w6236
theorem w6239 : PW 2 5 6 62 6912000 = true := PW_step 2 5 6 61 6912000 rfl w6238 w6237
theorem w6241 : PW 2 5 6 63 1382400 = true := PW_step 2 5 6 62 1382400 rfl w6240 w6239
theorem w6243 : PW 2 5 6 64 276480 = true := PW_step 2 5 6 63 276480 rfl w6242 w6241
theorem w6246 : W 6 55296 6 = true := W_cons 6 17 55296 6 rfl rfl w6244 w6245
theorem w6248 : W 5 55296 6 = true := W_cons 5 13 55296 6 rfl rfl w6247 w6246
theorem w6250 : W 4 55296 6 = true := W_cons 4 11 55296 6 rfl rfl w6249 w6248
theorem w6252 : W 3 55296 6 = true := W_cons 3 7 55296 6 rfl rfl w6251 w6250
theorem w6253 : W 2 55296 6 = true := W_cons 2 5 55296 6 rfl rfl w6243 w6252
theorem w6256 : PW 2 5 6 62 20736000 = true := PW_step 2 5 6 61 20736000 rfl w6254 w6255
theorem w6258 : PW 2 5 6 63 4147200 = true := PW_step 2 5 6 62 4147200 rfl w6257 w6256
theorem w6260 : PW 2 5 6 64 829440 = true := PW_step 2 5 6 63 829440 rfl w6259 w6258
theorem w6263 : W 9 165888 6 = true := W_cons 9 29 165888 6 rfl rfl w6261 w6262
theorem w6265 : W 8 165888 6 = true := W_cons 8 23 165888 6 rfl rfl w6264 w6263
theorem w6267 : W 7 165888 6 = true := W_cons 7 19 165888 6 rfl rfl w6266 w6265
theorem w6269 : W 6 165888 6 = true := W_cons 6 17 165888 6 rfl rfl w6268 w6267
theorem w6271 : W 5 165888 6 = true := W_cons 5 13 165888 6 rfl rfl w6270 w6269
theorem w6273 : W 4 165888 6 = true := W_cons 4 11 165888 6 rfl rfl w6272 w6271
theorem w6275 : W 3 165888 6 = true := W_cons 3 7 165888 6 rfl rfl w6274 w6273
theorem w6276 : W 2 165888 6 = true := W_cons 2 5 165888 6 rfl rfl w6260 w6275
theorem w6279 : PW 2 5 6 62 62208000 = true := PW_step 2 5 6 61 62208000 rfl w6277 w6278
theorem w6281 : PW 2 5 6 63 12441600 = true := PW_step 2 5 6 62 12441600 rfl w6280 w6279
theorem w6283 : PW 2 5 6 64 2488320 = true := PW_step 2 5 6 63 2488320 rfl w6282 w6281
theorem w6286 : W 8 497664 6 = true := W_cons 8 23 497664 6 rfl rfl w6284 w6285
theorem w6288 : W 7 497664 6 = true := W_cons 7 19 497664 6 rfl rfl w6287 w6286
theorem w6290 : W 6 497664 6 = true := W_cons 6 17 497664 6 rfl rfl w6289 w6288
theorem w6292 : W 5 497664 6 = true := W_cons 5 13 497664 6 rfl rfl w6291 w6290
theorem w6294 : W 4 497664 6 = true := W_cons 4 11 497664 6 rfl rfl w6293 w6292
theorem w6296 : W 3 497664 6 = true := W_cons 3 7 497664 6 rfl rfl w6295 w6294
theorem w6297 : W 2 497664 6 = true := W_cons 2 5 497664 6 rfl rfl w6283 w6296
theorem w6300 : PW 2 5 6 63 37324800 = true := PW_step 2 5 6 62 37324800 rfl w6298 w6299
theorem w6302 : PW 2 5 6 64 7464960 = true := PW_step 2 5 6 63 7464960 rfl w6301 w6300
theorem w6305 : W 5 1492992 6 = true := W_cons 5 13 1492992 6 rfl rfl w6303 w6304
theorem w6307 : W 4 1492992 6 = true := W_cons 4 11 1492992 6 rfl rfl w6306 w6305
theorem w6309 : W 3 1492992 6 = true := W_cons 3 7 1492992 6 rfl rfl w6308 w6307
theorem w6310 : W 2 1492992 6 = true := W_cons 2 5 1492992 6 rfl rfl w6302 w6309
theorem w6313 : PW 2 5 6 64 22394880 = true := PW_step 2 5 6 63 22394880 rfl w6311 w6312
theorem w6316 : W 5 4478976 6 = true := W_cons 5 13 4478976 6 rfl rfl w6314 w6315
theorem w6318 : W 4 4478976 6 = true := W_cons 4 11 4478976 6 rfl rfl w6317 w6316
theorem w6320 : W 3 4478976 6 = true := W_cons 3 7 4478976 6 rfl rfl w6319 w6318
theorem w6321 : W 2 4478976 6 = true := W_cons 2 5 4478976 6 rfl rfl w6313 w6320
theorem w6324 : PW 2 5 6 64 67184640 = true := PW_step 2 5 6 63 67184640 rfl w6322 w6323
theorem w6327 : W 4 13436928 6 = true := W_cons 4 11 13436928 6 rfl rfl w6325 w6326
theorem w6329 : W 3 13436928 6 = true := W_cons 3 7 13436928 6 rfl rfl w6328 w6327
theorem w6330 : W 2 13436928 6 = true := W_cons 2 5 13436928 6 rfl rfl w6324 w6329
theorem w6333 : W 4 40310784 6 = true := W_cons 4 11 40310784 6 rfl rfl w6331 w6332
theorem w6335 : W 3 40310784 6 = true := W_cons 3 7 40310784 6 rfl rfl w6334 w6333
theorem w6337 : W 2 40310784 6 = true := W_cons 2 5 40310784 6 rfl rfl w6336 w6335
theorem w6340 : W 3 120932352 6 = true := W_cons 3 7 120932352 6 rfl rfl w6338 w6339
theorem w6342 : W 2 120932352 6 = true := W_cons 2 5 120932352 6 rfl rfl w6341 w6340
theorem w6345 : W 7 362797056 6 = true := W_cons 7 19 362797056 6 rfl rfl w6343 w6344
theorem w6347 : W 6 362797056 6 = true := W_cons 6 17 362797056 6 rfl rfl w6346 w6345
theorem w6349 : W 5 362797056 6 = true := W_cons 5 13 362797056 6 rfl rfl w6348 w6347
theorem w6351 : W 4 362797056 6 = true := W_cons 4 11 362797056 6 rfl rfl w6350 w6349
theorem w6353 : W 3 362797056 6 = true := W_cons 3 7 362797056 6 rfl rfl w6352 w6351
theorem w6355 : W 2 362797056 6 = true := W_cons 2 5 362797056 6 rfl rfl w6354 w6353
theorem w6358 : PW 1 3 2 53 1088391168 = true := PW_step 1 3 2 52 1088391168 rfl w6356 w6357
theorem w6359 : PW 1 3 2 54 362797056 = true := PW_step 1 3 2 53 362797056 rfl w6355 w6358
theorem w6360 : PW 1 3 2 55 120932352 = true := PW_step 1 3 2 54 120932352 rfl w6342 w6359
theorem w6361 : PW 1 3 2 56 40310784 = true := PW_step 1 3 2 55 40310784 rfl w6337 w6360
theorem w6362 : PW 1 3 2 57 13436928 = true := PW_step 1 3 2 56 13436928 rfl w6330 w6361
theorem w6363 : PW 1 3 2 58 4478976 = true := PW_step 1 3 2 57 4478976 rfl w6321 w6362
theorem w6364 : PW 1 3 2 59 1492992 = true := PW_step 1 3 2 58 1492992 rfl w6310 w6363
theorem w6365 : PW 1 3 2 60 497664 = true := PW_step 1 3 2 59 497664 rfl w6297 w6364
theorem w6366 : PW 1 3 2 61 165888 = true := PW_step 1 3 2 60 165888 rfl w6276 w6365
theorem w6367 : PW 1 3 2 62 55296 = true := PW_step 1 3 2 61 55296 rfl w6253 w6366
theorem w6368 : PW 1 3 2 63 18432 = true := PW_step 1 3 2 62 18432 rfl w6234 w6367
theorem w6369 : PW 1 3 2 64 6144 = true := PW_step 1 3 2 63 6144 rfl w6213 w6368
theorem w6372 : W 4 10240 10 = true := W_cons 4 11 10240 10 rfl rfl w6370 w6371
theorem w6374 : W 3 10240 10 = true := W_cons 3 7 10240 10 rfl rfl w6373 w6372
theorem w6377 : W 4 51200 10 = true := W_cons 4 11 51200 10 rfl rfl w6375 w6376
theorem w6379 : W 3 51200 10 = true := W_cons 3 7 51200 10 rfl rfl w6378 w6377
theorem w6382 : W 4 256000 10 = true := W_cons 4 11 256000 10 rfl rfl w6380 w6381
theorem w6384 : W 3 256000 10 = true := W_cons 3 7 256000 10 rfl rfl w6383 w6382
theorem w6387 : W 4 1280000 10 = true := W_cons 4 11 1280000 10 rfl rfl w6385 w6386
theorem w6389 : W 3 1280000 10 = true := W_cons 3 7 1280000 10 rfl rfl w6388 w6387
theorem w6392 : W 3 6400000 10 = true := W_cons 3 7 6400000 10 rfl rfl w6390 w6391
theorem w6395 : W 3 800000000 10 = true := W_cons 3 7 800000000 10 rfl rfl w6393 w6394
theorem w6397 : PW 2 5 2 57 800000000 = true := PW_step 2 5 2 56 800000000 rfl w6395 w6396
theorem w6399 : PW 2 5 2 58 160000000 = true := PW_step 2 5 2 57 160000000 rfl w6398 w6397
theorem w6401 : PW 2 5 2 59 32000000 = true := PW_step 2 5 2 58 32000000 rfl w6400 w6399
theorem w6402 : PW 2 5 2 60 6400000 = true := PW_step 2 5 2 59 6400000 rfl w6392 w6401
theorem w6403 : PW 2 5 2 61 1280000 = true := PW_step 2 5 2 60 1280000 rfl w6389 w6402
theorem w6404 : PW 2 5 2 62 256000 = true := PW_step 2 5 2 61 256000 rfl w6384 w6403
theorem w6405 : PW 2 5 2 63 51200 = true := PW_step 2 5 2 62 51200 rfl w6379 w6404
theorem w6406 : PW 2 5 2 64 10240 = true := PW_step 2 5 2 63 10240 rfl w6374 w6405
theorem w6409 : PW 3 7 2 60 34420736 = true := PW_step 3 7 2 59 34420736 rfl w6407 w6408
theorem w6411 : PW 3 7 2 61 4917248 = true := PW_step 3 7 2 60 4917248 rfl w6410 w6409
theorem w6413 : PW 3 7 2 62 702464 = true := PW_step 3 7 2 61 702464 rfl w6412 w6411
theorem w6415 : PW 3 7 2 63 100352 = true := PW_step 3 7 2 62 100352 rfl w6414 w6413
theorem w6417 : PW 3 7 2 64 14336 = true := PW_step 3 7 2 63 14336 rfl w6416 w6415
theorem w6420 : PW 4 11 2 62 2725888 = true := PW_step 4 11 2 61 2725888 rfl w6418 w6419
theorem w6422 : PW 4 11 2 63 247808 = true := PW_step 4 11 2 62 247808 rfl w6421 w6420
theorem w6424 : PW 4 11 2 64 22528 = true := PW_step 4 11 2 63 22528 rfl w6423 w6422
theorem w6427 : PW 5 13 2 64 26624 = true := PW_step 5 13 2 63 26624 rfl w6425 w6426
theorem w6430 : W 14 2048 2 = true := W_cons 14 47 2048 2 rfl rfl w6428 w6429
theorem w6432 : W 13 2048 2 = true := W_cons 13 43 2048 2 rfl rfl w6431 w6430
theorem w6434 : W 12 2048 2 = true := W_cons 12 41 2048 2 rfl rfl w6433 w6432
theorem w6436 : W 11 2048 2 = true := W_cons 11 37 2048 2 rfl rfl w6435 w6434
theorem w6438 : W 10 2048 2 = true := W_cons 10 31 2048 2 rfl rfl w6437 w6436
theorem w6440 : W 9 2048 2 = true := W_cons 9 29 2048 2 rfl rfl w6439 w6438
theorem w6442 : W 8 2048 2 = true := W_cons 8 23 2048 2 rfl rfl w6441 w6440
theorem w6444 : W 7 2048 2 = true := W_cons 7 19 2048 2 rfl rfl w6443 w6442
theorem w6446 : W 6 2048 2 = true := W_cons 6 17 2048 2 rfl rfl w6445 w6444
theorem w6447 : W 5 2048 2 = true := W_cons 5 13 2048 2 rfl rfl w6427 w6446
theorem w6448 : W 4 2048 2 = true := W_cons 4 11 2048 2 rfl rfl w6424 w6447
theorem w6449 : W 3 2048 2 = true := W_cons 3 7 2048 2 rfl rfl w6417 w6448
theorem w6450 : W 2 2048 2 = true := W_cons 2 5 2048 2 rfl rfl w6406 w6449
theorem w6451 : W 1 2048 2 = true := W_cons 1 3 2048 2 rfl rfl w6369 w6450
theorem w6454 : PW 2 5 6 60 38400000 = true := PW_step 2 5 6 59 38400000 rfl w6452 w6453
theorem w6456 : PW 2 5 6 61 7680000 = true := PW_step 2 5 6 60 7680000 rfl w6455 w6454
theorem w6458 : PW 2 5 6 62 1536000 = true := PW_step 2 5 6 61 1536000 rfl w6457 w6456
theorem w6460 : PW 2 5 6 63 307200 = true := PW_step 2 5 6 62 307200 rfl w6459 w6458
theorem w6462 : PW 2 5 6 64 61440 = true := PW_step 2 5 6 63 61440 rfl w6461 w6460
theorem w6465 : PW 3 7 6 64 86016 = true := PW_step 3 7 6 63 86016 rfl w6463 w6464
theorem w6468 : W 6 12288 6 = true := W_cons 6 17 12288 6 rfl rfl w6466 w6467
theorem w6470 : W 5 12288 6 = true := W_cons 5 13 12288 6 rfl rfl w6469 w6468
theorem w6472 : W 4 12288 6 = true := W_cons 4 11 12288 6 rfl rfl w6471 w6470
theorem w6473 : W 3 12288 6 = true := W_cons 3 7 12288 6 rfl rfl w6465 w6472
theorem w6474 : W 2 12288 6 = true := W_cons 2 5 12288 6 rfl rfl w6462 w6473
theorem w6477 : PW 2 5 6 61 23040000 = true := PW_step 2 5 6 60 23040000 rfl w6475 w6476
theorem w6479 : PW 2 5 6 62 4608000 = true := PW_step 2 5 6 61 4608000 rfl w6478 w6477
theorem w6481 : PW 2 5 6 63 921600 = true := PW_step 2 5 6 62 921600 rfl w6480 w6479
theorem w6483 : PW 2 5 6 64 184320 = true := PW_step 2 5 6 63 184320 rfl w6482 w6481
theorem w6486 : PW 3 7 6 64 258048 = true := PW_step 3 7 6 63 258048 rfl w6484 w6485
theorem w6489 : W 5 36864 6 = true := W_cons 5 13 36864 6 rfl rfl w6487 w6488
theorem w6491 : W 4 36864 6 = true := W_cons 4 11 36864 6 rfl rfl w6490 w6489
theorem w6492 : W 3 36864 6 = true := W_cons 3 7 36864 6 rfl rfl w6486 w6491
theorem w6493 : W 2 36864 6 = true := W_cons 2 5 36864 6 rfl rfl w6483 w6492
theorem w6496 : PW 2 5 6 61 69120000 = true := PW_step 2 5 6 60 69120000 rfl w6494 w6495
theorem w6498 : PW 2 5 6 62 13824000 = true := PW_step 2 5 6 61 13824000 rfl w6497 w6496
theorem w6500 : PW 2 5 6 63 2764800 = true := PW_step 2 5 6 62 2764800 rfl w6499 w6498
theorem w6502 : PW 2 5 6 64 552960 = true := PW_step 2 5 6 63 552960 rfl w6501 w6500
theorem w6505 : W 7 110592 6 = true := W_cons 7 19 110592 6 rfl rfl w6503 w6504
theorem w6507 : W 6 110592 6 = true := W_cons 6 17 110592 6 rfl rfl w6506 w6505
theorem w6509 : W 5 110592 6 = true := W_cons 5 13 110592 6 rfl rfl w6508 w6507
theorem w6511 : W 4 110592 6 = true := W_cons 4 11 110592 6 rfl rfl w6510 w6509
theorem w6513 : W 3 110592 6 = true := W_cons 3 7 110592 6 rfl rfl w6512 w6511
theorem w6514 : W 2 110592 6 = true := W_cons 2 5 110592 6 rfl rfl w6502 w6513
theorem w6517 : PW 2 5 6 62 41472000 = true := PW_step 2 5 6 61 41472000 rfl w6515 w6516
theorem w6519 : PW 2 5 6 63 8294400 = true := PW_step 2 5 6 62 8294400 rfl w6518 w6517
theorem w6521 : PW 2 5 6 64 1658880 = true := PW_step 2 5 6 63 1658880 rfl w6520 w6519
theorem w6524 : W 10 331776 6 = true := W_cons 10 31 331776 6 rfl rfl w6522 w6523
theorem w6526 : W 9 331776 6 = true := W_cons 9 29 331776 6 rfl rfl w6525 w6524
theorem w6528 : W 8 331776 6 = true := W_cons 8 23 331776 6 rfl rfl w6527 w6526
theorem w6530 : W 7 331776 6 = true := W_cons 7 19 331776 6 rfl rfl w6529 w6528
theorem w6532 : W 6 331776 6 = true := W_cons 6 17 331776 6 rfl rfl w6531 w6530
theorem w6534 : W 5 331776 6 = true := W_cons 5 13 331776 6 rfl rfl w6533 w6532
theorem w6536 : W 4 331776 6 = true := W_cons 4 11 331776 6 rfl rfl w6535 w6534
theorem w6538 : W 3 331776 6 = true := W_cons 3 7 331776 6 rfl rfl w6537 w6536
theorem w6539 : W 2 331776 6 = true := W_cons 2 5 331776 6 rfl rfl w6521 w6538
theorem w6542 : PW 2 5 6 63 24883200 = true := PW_step 2 5 6 62 24883200 rfl w6540 w6541
theorem w6544 : PW 2 5 6 64 4976640 = true := PW_step 2 5 6 63 4976640 rfl w6543 w6542
theorem w6547 : W 6 995328 6 = true := W_cons 6 17 995328 6 rfl rfl w6545 w6546
theorem w6549 : W 5 995328 6 = true := W_cons 5 13 995328 6 rfl rfl w6548 w6547
theorem w6551 : W 4 995328 6 = true := W_cons 4 11 995328 6 rfl rfl w6550 w6549
theorem w6553 : W 3 995328 6 = true := W_cons 3 7 995328 6 rfl rfl w6552 w6551
theorem w6554 : W 2 995328 6 = true := W_cons 2 5 995328 6 rfl rfl w6544 w6553
theorem w6557 : PW 2 5 6 63 74649600 = true := PW_step 2 5 6 62 74649600 rfl w6555 w6556
theorem w6559 : PW 2 5 6 64 14929920 = true := PW_step 2 5 6 63 14929920 rfl w6558 w6557
theorem w6562 : W 5 2985984 6 = true := W_cons 5 13 2985984 6 rfl rfl w6560 w6561
theorem w6564 : W 4 2985984 6 = true := W_cons 4 11 2985984 6 rfl rfl w6563 w6562
theorem w6566 : W 3 2985984 6 = true := W_cons 3 7 2985984 6 rfl rfl w6565 w6564
theorem w6567 : W 2 2985984 6 = true := W_cons 2 5 2985984 6 rfl rfl w6559 w6566
theorem w6570 : PW 2 5 6 64 44789760 = true := PW_step 2 5 6 63 44789760 rfl w6568 w6569
theorem w6573 : W 4 8957952 6 = true := W_cons 4 11 8957952 6 rfl rfl w6571 w6572
theorem w6575 : W 3 8957952 6 = true := W_cons 3 7 8957952 6 rfl rfl w6574 w6573
theorem w6576 : W 2 8957952 6 = true := W_cons 2 5 8957952 6 rfl rfl w6570 w6575
theorem w6579 : W 4 26873856 6 = true := W_cons 4 11 26873856 6 rfl rfl w6577 w6578
theorem w6581 : W 3 26873856 6 = true := W_cons 3 7 26873856 6 rfl rfl w6580 w6579
theorem w6583 : W 2 26873856 6 = true := W_cons 2 5 26873856 6 rfl rfl w6582 w6581
theorem w6586 : W 3 80621568 6 = true := W_cons 3 7 80621568 6 rfl rfl w6584 w6585
theorem w6588 : W 2 80621568 6 = true := W_cons 2 5 80621568 6 rfl rfl w6587 w6586
theorem w6591 : W 5 241864704 6 = true := W_cons 5 13 241864704 6 rfl rfl w6589 w6590
theorem w6593 : W 4 241864704 6 = true := W_cons 4 11 241864704 6 rfl rfl w6592 w6591
theorem w6595 : W 3 241864704 6 = true := W_cons 3 7 241864704 6 rfl rfl w6594 w6593
theorem w6597 : W 2 241864704 6 = true := W_cons 2 5 241864704 6 rfl rfl w6596 w6595
theorem w6600 : W 3 725594112 6 = true := W_cons 3 7 725594112 6 rfl rfl w6598 w6599
theorem w6602 : W 2 725594112 6 = true := W_cons 2 5 725594112 6 rfl rfl w6601 w6600
theorem w6604 : PW 1 3 2 54 725594112 = true := PW_step 1 3 2 53 725594112 rfl w6602 w6603
theorem w6605 : PW 1 3 2 55 241864704 = true := PW_step 1 3 2 54 241864704 rfl w6597 w6604
theorem w6606 : PW 1 3 2 56 80621568 = true := PW_step 1 3 2 55 80621568 rfl w6588 w6605
theorem w6607 : PW 1 3 2 57 26873856 = true := PW_step 1 3 2 56 26873856 rfl w6583 w6606
theorem w6608 : PW 1 3 2 58 8957952 = true := PW_step 1 3 2 57 8957952 rfl w6576 w6607
theorem w6609 : PW 1 3 2 59 2985984 = true := PW_step 1 3 2 58 2985984 rfl w6567 w6608
theorem w6610 : PW 1 3 2 60 995328 = true := PW_step 1 3 2 59 995328 rfl w6554 w6609
theorem w6611 : PW 1 3 2 61 331776 = true := PW_step 1 3 2 60 331776 rfl w6539 w6610
theorem w6612 : PW 1 3 2 62 110592 = true := PW_step 1 3 2 61 110592 rfl w6514 w6611
theorem w6613 : PW 1 3 2 63 36864 = true := PW_step 1 3 2 62 36864 rfl w6493 w6612
theorem w6614 : PW 1 3 2 64 12288 = true := PW_step 1 3 2 63 12288 rfl w6474 w6613
theorem w6617 : W 4 20480 10 = true := W_cons 4 11 20480 10 rfl rfl w6615 w6616
theorem w6619 : W 3 20480 10 = true := W_cons 3 7 20480 10 rfl rfl w6618 w6617
theorem w6622 : W 4 102400 10 = true := W_cons 4 11 102400 10 rfl rfl w6620 w6621
theorem w6624 : W 3 102400 10 = true := W_cons 3 7 102400 10 rfl rfl w6623 w6622
theorem w6627 : W 5 512000 10 = true := W_cons 5 13 512000 10 rfl rfl w6625 w6626
theorem w6629 : W 4 512000 10 = true := W_cons 4 11 512000 10 rfl rfl w6628 w6627
theorem w6631 : W 3 512000 10 = true := W_cons 3 7 512000 10 rfl rfl w6630 w6629
theorem w6634 : W 3 2560000 10 = true := W_cons 3 7 2560000 10 rfl rfl w6632 w6633
theorem w6637 : W 3 12800000 10 = true := W_cons 3 7 12800000 10 rfl rfl w6635 w6636
theorem w6640 : PW 2 5 2 58 320000000 = true := PW_step 2 5 2 57 320000000 rfl w6638 w6639
theorem w6642 : PW 2 5 2 59 64000000 = true := PW_step 2 5 2 58 64000000 rfl w6641 w6640
theorem w6643 : PW 2 5 2 60 12800000 = true := PW_step 2 5 2 59 12800000 rfl w6637 w6642
theorem w6644 : PW 2 5 2 61 2560000 = true := PW_step 2 5 2 60 2560000 rfl w6634 w6643
theorem w6645 : PW 2 5 2 62 512000 = true := PW_step 2 5 2 61 512000 rfl w6631 w6644
theorem w6646 : PW 2 5 2 63 102400 = true := PW_step 2 5 2 62 102400 rfl w6624 w6645
theorem w6647 : PW 2 5 2 64 20480 = true := PW_step 2 5 2 63 20480 rfl w6619 w6646
theorem w6650 : PW 3 7 2 60 68841472 = true := PW_step 3 7 2 59 68841472 rfl w6648 w6649
theorem w6652 : PW 3 7 2 61 9834496 = true := PW_step 3 7 2 60 9834496 rfl w6651 w6650
theorem w6654 : PW 3 7 2 62 1404928 = true := PW_step 3 7 2 61 1404928 rfl w6653 w6652
theorem w6656 : PW 3 7 2 63 200704 = true := PW_step 3 7 2 62 200704 rfl w6655 w6654
theorem w6658 : PW 3 7 2 64 28672 = true := PW_step 3 7 2 63 28672 rfl w6657 w6656
theorem w6661 : PW 4 11 2 63 495616 = true := PW_step 4 11 2 62 495616 rfl w6659 w6660
theorem w6663 : PW 4 11 2 64 45056 = true := PW_step 4 11 2 63 45056 rfl w6662 w6661
theorem w6666 : PW 5 13 2 64 53248 = true := PW_step 5 13 2 63 53248 rfl w6664 w6665
theorem w6669 : W 20 4096 2 = true := W_cons 20 73 4096 2 rfl rfl w6667 w6668
theorem w6671 : W 19 4096 2 = true := W_cons 19 71 4096 2 rfl rfl w6670 w6669
theorem w6673 : W 18 4096 2 = true := W_cons 18 67 4096 2 rfl rfl w6672 w6671
theorem w6675 : W 17 4096 2 = true := W_cons 17 61 4096 2 rfl rfl w6674 w6673
theorem w6677 : W 16 4096 2 = true := W_cons 16 59 4096 2 rfl rfl w6676 w6675
theorem w6679 : W 15 4096 2 = true := W_cons 15 53 4096 2 rfl rfl w6678 w6677
theorem w6681 : W 14 4096 2 = true := W_cons 14 47 4096 2 rfl rfl w6680 w6679
theorem w6683 : W 13 4096 2 = true := W_cons 13 43 4096 2 rfl rfl w6682 w6681
theorem w6685 : W 12 4096 2 = true := W_cons 12 41 4096 2 rfl rfl w6684 w6683
theorem w6687 : W 11 4096 2 = true := W_cons 11 37 4096 2 rfl rfl w6686 w6685
theorem w6689 : W 10 4096 2 = true := W_cons 10 31 4096 2 rfl rfl w6688 w6687
theorem w6691 : W 9 4096 2 = true := W_cons 9 29 4096 2 rfl rfl w6690 w6689
theorem w6693 : W 8 4096 2 = true := W_cons 8 23 4096 2 rfl rfl w6692 w6691
theorem w6695 : W 7 4096 2 = true := W_cons 7 19 4096 2 rfl rfl w6694 w6693
theorem w6697 : W 6 4096 2 = true := W_cons 6 17 4096 2 rfl rfl w6696 w6695
theorem w6698 : W 5 4096 2 = true := W_cons 5 13 4096 2 rfl rfl w6666 w6697
theorem w6699 : W 4 4096 2 = true := W_cons 4 11 4096 2 rfl rfl w6663 w6698
theorem w6700 : W 3 4096 2 = true := W_cons 3 7 4096 2 rfl rfl w6658 w6699
theorem w6701 : W 2 4096 2 = true := W_cons 2 5 4096 2 rfl rfl w6647 w6700
theorem w6702 : W 1 4096 2 = true := W_cons 1 3 4096 2 rfl rfl w6614 w6701
theorem w6705 : PW 2 5 6 60 76800000 = true := PW_step 2 5 6 59 76800000 rfl w6703 w6704
theorem w6707 : PW 2 5 6 61 15360000 = true := PW_step 2 5 6 60 15360000 rfl w6706 w6705
theorem w6709 : PW 2 5 6 62 3072000 = true := PW_step 2 5 6 61 3072000 rfl w6708 w6707
theorem w6711 : PW 2 5 6 63 614400 = true := PW_step 2 5 6 62 614400 rfl w6710 w6709
theorem w6713 : PW 2 5 6 64 122880 = true := PW_step 2 5 6 63 122880 rfl w6712 w6711
theorem w6716 : PW 3 7 6 64 172032 = true := PW_step 3 7 6 63 172032 rfl w6714 w6715
theorem w6719 : W 5 24576 6 = true := W_cons 5 13 24576 6 rfl rfl w6717 w6718
theorem w6721 : W 4 24576 6 = true := W_cons 4 11 24576 6 rfl rfl w6720 w6719
theorem w6722 : W 3 24576 6 = true := W_cons 3 7 24576 6 rfl rfl w6716 w6721
theorem w6723 : W 2 24576 6 = true := W_cons 2 5 24576 6 rfl rfl w6713 w6722
theorem w6726 : PW 2 5 6 61 46080000 = true := PW_step 2 5 6 60 46080000 rfl w6724 w6725
theorem w6728 : PW 2 5 6 62 9216000 = true := PW_step 2 5 6 61 9216000 rfl w6727 w6726
theorem w6730 : PW 2 5 6 63 1843200 = true := PW_step 2 5 6 62 1843200 rfl w6729 w6728
theorem w6732 : PW 2 5 6 64 368640 = true := PW_step 2 5 6 63 368640 rfl w6731 w6730
theorem w6735 : W 6 73728 6 = true := W_cons 6 17 73728 6 rfl rfl w6733 w6734
theorem w6737 : W 5 73728 6 = true := W_cons 5 13 73728 6 rfl rfl w6736 w6735
theorem w6739 : W 4 73728 6 = true := W_cons 4 11 73728 6 rfl rfl w6738 w6737
theorem w6741 : W 3 73728 6 = true := W_cons 3 7 73728 6 rfl rfl w6740 w6739
theorem w6742 : W 2 73728 6 = true := W_cons 2 5 73728 6 rfl rfl w6732 w6741
theorem w6745 : PW 2 5 6 62 27648000 = true := PW_step 2 5 6 61 27648000 rfl w6743 w6744
theorem w6747 : PW 2 5 6 63 5529600 = true := PW_step 2 5 6 62 5529600 rfl w6746 w6745
theorem w6749 : PW 2 5 6 64 1105920 = true := PW_step 2 5 6 63 1105920 rfl w6748 w6747
theorem w6752 : W 19 221184 6 = true := W_cons 19 71 221184 6 rfl rfl w6750 w6751
theorem w6754 : W 18 221184 6 = true := W_cons 18 67 221184 6 rfl rfl w6753 w6752
theorem w6756 : W 17 221184 6 = true := W_cons 17 61 221184 6 rfl rfl w6755 w6754
theorem w6758 : W 16 221184 6 = true := W_cons 16 59 221184 6 rfl rfl w6757 w6756
theorem w6760 : W 15 221184 6 = true := W_cons 15 53 221184 6 rfl rfl w6759 w6758
theorem w6762 : W 14 221184 6 = true := W_cons 14 47 221184 6 rfl rfl w6761 w6760
theorem w6764 : W 13 221184 6 = true := W_cons 13 43 221184 6 rfl rfl w6763 w6762
theorem w6766 : W 12 221184 6 = true := W_cons 12 41 221184 6 rfl rfl w6765 w6764
theorem w6768 : W 11 221184 6 = true := W_cons 11 37 221184 6 rfl rfl w6767 w6766
theorem w6770 : W 10 221184 6 = true := W_cons 10 31 221184 6 rfl rfl w6769 w6768
theorem w6772 : W 9 221184 6 = true := W_cons 9 29 221184 6 rfl rfl w6771 w6770
theorem w6774 : W 8 221184 6 = true := W_cons 8 23 221184 6 rfl rfl w6773 w6772
theorem w6776 : W 7 221184 6 = true := W_cons 7 19 221184 6 rfl rfl w6775 w6774
theorem w6778 : W 6 221184 6 = true := W_cons 6 17 221184 6 rfl rfl w6777 w6776
theorem w6780 : W 5 221184 6 = true := W_cons 5 13 221184 6 rfl rfl w6779 w6778
theorem w6782 : W 4 221184 6 = true := W_cons 4 11 221184 6 rfl rfl w6781 w6780
theorem w6784 : W 3 221184 6 = true := W_cons 3 7 221184 6 rfl rfl w6783 w6782
theorem w6785 : W 2 221184 6 = true := W_cons 2 5 221184 6 rfl rfl w6749 w6784
theorem w6788 : PW 2 5 6 62 82944000 = true := PW_step 2 5 6 61 82944000 rfl w6786 w6787
theorem w6790 : PW 2 5 6 63 16588800 = true := PW_step 2 5 6 62 16588800 rfl w6789 w6788
theorem w6792 : PW 2 5 6 64 3317760 = true := PW_step 2 5 6 63 3317760 rfl w6791 w6790
theorem w6795 : W 7 663552 6 = true := W_cons 7 19 663552 6 rfl rfl w6793 w6794
theorem w6797 : W 6 663552 6 = true := W_cons 6 17 663552 6 rfl rfl w6796 w6795
theorem w6799 : W 5 663552 6 = true := W_cons 5 13 663552 6 rfl rfl w6798 w6797
theorem w6801 : W 4 663552 6 = true := W_cons 4 11 663552 6 rfl rfl w6800 w6799
theorem w6803 : W 3 663552 6 = true := W_cons 3 7 663552 6 rfl rfl w6802 w6801
theorem w6804 : W 2 663552 6 = true := W_cons 2 5 663552 6 rfl rfl w6792 w6803
theorem w6807 : PW 2 5 6 63 49766400 = true := PW_step 2 5 6 62 49766400 rfl w6805 w6806
theorem w6809 : PW 2 5 6 64 9953280 = true := PW_step 2 5 6 63 9953280 rfl w6808 w6807
theorem w6812 : W 5 1990656 6 = true := W_cons 5 13 1990656 6 rfl rfl w6810 w6811
theorem w6814 : W 4 1990656 6 = true := W_cons 4 11 1990656 6 rfl rfl w6813 w6812
theorem w6816 : W 3 1990656 6 = true := W_cons 3 7 1990656 6 rfl rfl w6815 w6814
theorem w6817 : W 2 1990656 6 = true := W_cons 2 5 1990656 6 rfl rfl w6809 w6816
theorem w6820 : PW 2 5 6 64 29859840 = true := PW_step 2 5 6 63 29859840 rfl w6818 w6819
theorem w6823 : W 4 5971968 6 = true := W_cons 4 11 5971968 6 rfl rfl w6821 w6822
theorem w6825 : W 3 5971968 6 = true := W_cons 3 7 5971968 6 rfl rfl w6824 w6823
theorem w6826 : W 2 5971968 6 = true := W_cons 2 5 5971968 6 rfl rfl w6820 w6825
theorem w6829 : W 4 17915904 6 = true := W_cons 4 11 17915904 6 rfl rfl w6827 w6828
theorem w6831 : W 3 17915904 6 = true := W_cons 3 7 17915904 6 rfl rfl w6830 w6829
theorem w6833 : W 2 17915904 6 = true := W_cons 2 5 17915904 6 rfl rfl w6832 w6831
theorem w6836 : W 3 53747712 6 = true := W_cons 3 7 53747712 6 rfl rfl w6834 w6835
theorem w6838 : W 2 53747712 6 = true := W_cons 2 5 53747712 6 rfl rfl w6837 w6836
theorem w6841 : W 4 161243136 6 = true := W_cons 4 11 161243136 6 rfl rfl w6839 w6840
theorem w6843 : W 3 161243136 6 = true := W_cons 3 7 161243136 6 rfl rfl w6842 w6841
theorem w6845 : W 2 161243136 6 = true := W_cons 2 5 161243136 6 rfl rfl w6844 w6843
theorem w6848 : W 10 483729408 6 = true := W_cons 10 31 483729408 6 rfl rfl w6846 w6847
theorem w6850 : W 9 483729408 6 = true := W_cons 9 29 483729408 6 rfl rfl w6849 w6848
theorem w6852 : W 8 483729408 6 = true := W_cons 8 23 483729408 6 rfl rfl w6851 w6850
theorem w6854 : W 7 483729408 6 = true := W_cons 7 19 483729408 6 rfl rfl w6853 w6852
theorem w6856 : W 6 483729408 6 = true := W_cons 6 17 483729408 6 rfl rfl w6855 w6854
theorem w6858 : W 5 483729408 6 = true := W_cons 5 13 483729408 6 rfl rfl w6857 w6856
theorem w6860 : W 4 483729408 6 = true := W_cons 4 11 483729408 6 rfl rfl w6859 w6858
theorem w6862 : W 3 483729408 6 = true := W_cons 3 7 483729408 6 rfl rfl w6861 w6860
theorem w6864 : W 2 483729408 6 = true := W_cons 2 5 483729408 6 rfl rfl w6863 w6862
theorem w6867 : PW 1 3 2 54 1451188224 = true := PW_step 1 3 2 53 1451188224 rfl w6865 w6866
theorem w6868 : PW 1 3 2 55 483729408 = true := PW_step 1 3 2 54 483729408 rfl w6864 w6867
theorem w6869 : PW 1 3 2 56 161243136 = true := PW_step 1 3 2 55 161243136 rfl w6845 w6868
theorem w6870 : PW 1 3 2 57 53747712 = true := PW_step 1 3 2 56 53747712 rfl w6838 w6869
theorem w6871 : PW 1 3 2 58 17915904 = true := PW_step 1 3 2 57 17915904 rfl w6833 w6870
theorem w6872 : PW 1 3 2 59 5971968 = true := PW_step 1 3 2 58 5971968 rfl w6826 w6871
theorem w6873 : PW 1 3 2 60 1990656 = true := PW_step 1 3 2 59 1990656 rfl w6817 w6872
theorem w6874 : PW 1 3 2 61 663552 = true := PW_step 1 3 2 60 663552 rfl w6804 w6873
theorem w6875 : PW 1 3 2 62 221184 = true := PW_step 1 3 2 61 221184 rfl w6785 w6874
theorem w6876 : PW 1 3 2 63 73728 = true := PW_step 1 3 2 62 73728 rfl w6742 w6875
theorem w6877 : PW 1 3 2 64 24576 = true := PW_step 1 3 2 63 24576 rfl w6723 w6876
theorem w6880 : W 4 40960 10 = true := W_cons 4 11 40960 10 rfl rfl w6878 w6879
theorem w6882 : W 3 40960 10 = true := W_cons 3 7 40960 10 rfl rfl w6881 w6880
theorem w6885 : W 4 204800 10 = true := W_cons 4 11 204800 10 rfl rfl w6883 w6884
theorem w6887 : W 3 204800 10 = true := W_cons 3 7 204800 10 rfl rfl w6886 w6885
theorem w6890 : W 4 1024000 10 = true := W_cons 4 11 1024000 10 rfl rfl w6888 w6889
theorem w6892 : W 3 1024000 10 = true := W_cons 3 7 1024000 10 rfl rfl w6891 w6890
theorem w6895 : W 3 5120000 10 = true := W_cons 3 7 5120000 10 rfl rfl w6893 w6894
theorem w6898 : PW 2 5 2 58 640000000 = true := PW_step 2 5 2 57 640000000 rfl w6896 w6897
theorem w6900 : PW 2 5 2 59 128000000 = true := PW_step 2 5 2 58 128000000 rfl w6899 w6898
theorem w6902 : PW 2 5 2 60 25600000 = true := PW_step 2 5 2 59 25600000 rfl w6901 w6900
theorem w6903 : PW 2 5 2 61 5120000 = true := PW_step 2 5 2 60 5120000 rfl w6895 w6902
theorem w6904 : PW 2 5 2 62 1024000 = true := PW_step 2 5 2 61 1024000 rfl w6892 w6903
theorem w6905 : PW 2 5 2 63 204800 = true := PW_step 2 5 2 62 204800 rfl w6887 w6904
theorem w6906 : PW 2 5 2 64 40960 = true := PW_step 2 5 2 63 40960 rfl w6882 w6905
theorem w6909 : PW 3 7 2 60 137682944 = true := PW_step 3 7 2 59 137682944 rfl w6907 w6908
theorem w6911 : PW 3 7 2 61 19668992 = true := PW_step 3 7 2 60 19668992 rfl w6910 w6909
theorem w6913 : PW 3 7 2 62 2809856 = true := PW_step 3 7 2 61 2809856 rfl w6912 w6911
theorem w6915 : PW 3 7 2 63 401408 = true := PW_step 3 7 2 62 401408 rfl w6914 w6913
theorem w6917 : PW 3 7 2 64 57344 = true := PW_step 3 7 2 63 57344 rfl w6916 w6915
theorem w6920 : PW 4 11 2 63 991232 = true := PW_step 4 11 2 62 991232 rfl w6918 w6919
theorem w6922 : PW 4 11 2 64 90112 = true := PW_step 4 11 2 63 90112 rfl w6921 w6920
theorem w6925 : W 70 8192 2 = true := W_cons 70 353 8192 2 rfl rfl w6923 w6924
theorem w6927 : W 69 8192 2 = true := W_cons 69 349 8192 2 rfl rfl w6926 w6925
theorem w6929 : W 68 8192 2 = true := W_cons 68 347 8192 2 rfl rfl w6928 w6927
theorem w6931 : W 67 8192 2 = true := W_cons 67 337 8192 2 rfl rfl w6930 w6929
theorem w6933 : W 66 8192 2 = true := W_cons 66 331 8192 2 rfl rfl w6932 w6931
theorem w6935 : W 65 8192 2 = true := W_cons 65 317 8192 2 rfl rfl w6934 w6933
theorem w6937 : W 64 8192 2 = true := W_cons 64 313 8192 2 rfl rfl w6936 w6935
theorem w6939 : W 63 8192 2 = true := W_cons 63 311 8192 2 rfl rfl w6938 w6937
theorem w6941 : W 62 8192 2 = true := W_cons 62 307 8192 2 rfl rfl w6940 w6939
theorem w6943 : W 61 8192 2 = true := W_cons 61 293 8192 2 rfl rfl w6942 w6941
theorem w6945 : W 60 8192 2 = true := W_cons 60 283 8192 2 rfl rfl w6944 w6943
theorem w6947 : W 59 8192 2 = true := W_cons 59 281 8192 2 rfl rfl w6946 w6945
theorem w6949 : W 58 8192 2 = true := W_cons 58 277 8192 2 rfl rfl w6948 w6947
theorem w6951 : W 57 8192 2 = true := W_cons 57 271 8192 2 rfl rfl w6950 w6949
theorem w6953 : W 56 8192 2 = true := W_cons 56 269 8192 2 rfl rfl w6952 w6951
theorem w6955 : W 55 8192 2 = true := W_cons 55 263 8192 2 rfl rfl w6954 w6953
theorem w6957 : W 54 8192 2 = true := W_cons 54 257 8192 2 rfl rfl w6956 w6955
theorem w6959 : W 53 8192 2 = true := W_cons 53 251 8192 2 rfl rfl w6958 w6957
theorem w6961 : W 52 8192 2 = true := W_cons 52 241 8192 2 rfl rfl w6960 w6959
theorem w6963 : W 51 8192 2 = true := W_cons 51 239 8192 2 rfl rfl w6962 w6961
theorem w6965 : W 50 8192 2 = true := W_cons 50 233 8192 2 rfl rfl w6964 w6963
theorem w6967 : W 49 8192 2 = true := W_cons 49 229 8192 2 rfl rfl w6966 w6965
theorem w6969 : W 48 8192 2 = true := W_cons 48 227 8192 2 rfl rfl w6968 w6967
theorem w6971 : W 47 8192 2 = true := W_cons 47 223 8192 2 rfl rfl w6970 w6969
theorem w6973 : W 46 8192 2 = true := W_cons 46 211 8192 2 rfl rfl w6972 w6971
theorem w6975 : W 45 8192 2 = true := W_cons 45 199 8192 2 rfl rfl w6974 w6973
theorem w6977 : W 44 8192 2 = true := W_cons 44 197 8192 2 rfl rfl w6976 w6975
theorem w6979 : W 43 8192 2 = true := W_cons 43 193 8192 2 rfl rfl w6978 w6977
theorem w6981 : W 42 8192 2 = true := W_cons 42 191 8192 2 rfl rfl w6980 w6979
theorem w6983 : W 41 8192 2 = true := W_cons 41 181 8192 2 rfl rfl w6982 w6981
theorem w6985 : W 40 8192 2 = true := W_cons 40 179 8192 2 rfl rfl w6984 w6983
theorem w6987 : W 39 8192 2 = true := W_cons 39 173 8192 2 rfl rfl w6986 w6985
theorem w6989 : W 38 8192 2 = true := W_cons 38 167 8192 2 rfl rfl w6988 w6987
theorem w6991 : W 37 8192 2 = true := W_cons 37 163 8192 2 rfl rfl w6990 w6989
theorem w6993 : W 36 8192 2 = true := W_cons 36 157 8192 2 rfl rfl w6992 w6991
theorem w6995 : W 35 8192 2 = true := W_cons 35 151 8192 2 rfl rfl w6994 w6993
theorem w6997 : W 34 8192 2 = true := W_cons 34 149 8192 2 rfl rfl w6996 w6995
theorem w6999 : W 33 8192 2 = true := W_cons 33 139 8192 2 rfl rfl w6998 w6997
theorem w7001 : W 32 8192 2 = true := W_cons 32 137 8192 2 rfl rfl w7000 w6999
theorem w7003 : W 31 8192 2 = true := W_cons 31 131 8192 2 rfl rfl w7002 w7001
theorem w7005 : W 30 8192 2 = true := W_cons 30 127 8192 2 rfl rfl w7004 w7003
theorem w7007 : W 29 8192 2 = true := W_cons 29 113 8192 2 rfl rfl w7006 w7005
theorem w7009 : W 28 8192 2 = true := W_cons 28 109 8192 2 rfl rfl w7008 w7007
theorem w7011 : W 27 8192 2 = true := W_cons 27 107 8192 2 rfl rfl w7010 w7009
theorem w7013 : W 26 8192 2 = true := W_cons 26 103 8192 2 rfl rfl w7012 w7011
theorem w7015 : W 25 8192 2 = true := W_cons 25 101 8192 2 rfl rfl w7014 w7013
theorem w7017 : W 24 8192 2 = true := W_cons 24 97 8192 2 rfl rfl w7016 w7015
theorem w7019 : W 23 8192 2 = true := W_cons 23 89 8192 2 rfl rfl w7018 w7017
theorem w7021 : W 22 8192 2 = true := W_cons 22 83 8192 2 rfl rfl w7020 w7019
theorem w7023 : W 21 8192 2 = true := W_cons 21 79 8192 2 rfl rfl w7022 w7021
theorem w7025 : W 20 8192 2 = true := W_cons 20 73 8192 2 rfl rfl w7024 w7023
theorem w7027 : W 19 8192 2 = true := W_cons 19 71 8192 2 rfl rfl w7026 w7025
theorem w7029 : W 18 8192 2 = true := W_cons 18 67 8192 2 rfl rfl w7028 w7027
theorem w7031 : W 17 8192 2 = true := W_cons 17 61 8192 2 rfl rfl w7030 w7029
theorem w7033 : W 16 8192 2 = true := W_cons 16 59 8192 2 rfl rfl w7032 w7031
theorem w7035 : W 15 8192 2 = true := W_cons 15 53 8192 2 rfl rfl w7034 w7033
theorem w7037 : W 14 8192 2 = true := W_cons 14 47 8192 2 rfl rfl w7036 w7035
theorem w7039 : W 13 8192 2 = true := W_cons 13 43 8192 2 rfl rfl w7038 w7037
theorem w7041 : W 12 8192 2 = true := W_cons 12 41 8192 2 rfl rfl w7040 w7039
theorem w7043 : W 11 8192 2 = true := W_cons 11 37 8192 2 rfl rfl w7042 w7041
theorem w7045 : W 10 8192 2 = true := W_cons 10 31 8192 2 rfl rfl w7044 w7043
theorem w7047 : W 9 8192 2 = true := W_cons 9 29 8192 2 rfl rfl w7046 w7045
theorem w7049 : W 8 8192 2 = true := W_cons 8 23 8192 2 rfl rfl w7048 w7047
theorem w7051 : W 7 8192 2 = true := W_cons 7 19 8192 2 rfl rfl w7050 w7049
theorem w7053 : W 6 8192 2 = true := W_cons 6 17 8192 2 rfl rfl w7052 w7051
theorem w7055 : W 5 8192 2 = true := W_cons 5 13 8192 2 rfl rfl w7054 w7053
theorem w7056 : W 4 8192 2 = true := W_cons 4 11 8192 2 rfl rfl w6922 w7055
theorem w7057 : W 3 8192 2 = true := W_cons 3 7 8192 2 rfl rfl w6917 w7056
theorem w7058 : W 2 8192 2 = true := W_cons 2 5 8192 2 rfl rfl w6906 w7057
theorem w7059 : W 1 8192 2 = true := W_cons 1 3 8192 2 rfl rfl w6877 w7058
theorem w7062 : PW 2 5 6 61 30720000 = true := PW_step 2 5 6 60 30720000 rfl w7060 w7061
theorem w7064 : PW 2 5 6 62 6144000 = true := PW_step 2 5 6 61 6144000 rfl w7063 w7062
theorem w7066 : PW 2 5 6 63 1228800 = true := PW_step 2 5 6 62 1228800 rfl w7065 w7064
theorem w7068 : PW 2 5 6 64 245760 = true := PW_step 2 5 6 63 245760 rfl w7067 w7066
theorem w7071 : PW 3 7 6 64 344064 = true := PW_step 3 7 6 63 344064 rfl w7069 w7070
theorem w7074 : W 6 49152 6 = true := W_cons 6 17 49152 6 rfl rfl w7072 w7073
theorem w7076 : W 5 49152 6 = true := W_cons 5 13 49152 6 rfl rfl w7075 w7074
theorem w7078 : W 4 49152 6 = true := W_cons 4 11 49152 6 rfl rfl w7077 w7076
theorem w7079 : W 3 49152 6 = true := W_cons 3 7 49152 6 rfl rfl w7071 w7078
theorem w7080 : W 2 49152 6 = true := W_cons 2 5 49152 6 rfl rfl w7068 w7079
theorem w7083 : PW 2 5 6 62 18432000 = true := PW_step 2 5 6 61 18432000 rfl w7081 w7082
theorem w7085 : PW 2 5 6 63 3686400 = true := PW_step 2 5 6 62 3686400 rfl w7084 w7083
theorem w7087 : PW 2 5 6 64 737280 = true := PW_step 2 5 6 63 737280 rfl w7086 w7085
theorem w7090 : W 8 147456 6 = true := W_cons 8 23 147456 6 rfl rfl w7088 w7089
theorem w7092 : W 7 147456 6 = true := W_cons 7 19 147456 6 rfl rfl w7091 w7090
theorem w7094 : W 6 147456 6 = true := W_cons 6 17 147456 6 rfl rfl w7093 w7092
theorem w7096 : W 5 147456 6 = true := W_cons 5 13 147456 6 rfl rfl w7095 w7094
theorem w7098 : W 4 147456 6 = true := W_cons 4 11 147456 6 rfl rfl w7097 w7096
theorem w7100 : W 3 147456 6 = true := W_cons 3 7 147456 6 rfl rfl w7099 w7098
theorem w7101 : W 2 147456 6 = true := W_cons 2 5 147456 6 rfl rfl w7087 w7100
theorem w7104 : PW 2 5 6 62 55296000 = true := PW_step 2 5 6 61 55296000 rfl w7102 w7103
theorem w7106 : PW 2 5 6 63 11059200 = true := PW_step 2 5 6 62 11059200 rfl w7105 w7104
theorem w7108 : PW 2 5 6 64 2211840 = true := PW_step 2 5 6 63 2211840 rfl w7107 w7106
theorem w7111 : W 8 442368 6 = true := W_cons 8 23 442368 6 rfl rfl w7109 w7110
theorem w7113 : W 7 442368 6 = true := W_cons 7 19 442368 6 rfl rfl w7112 w7111
theorem w7115 : W 6 442368 6 = true := W_cons 6 17 442368 6 rfl rfl w7114 w7113
theorem w7117 : W 5 442368 6 = true := W_cons 5 13 442368 6 rfl rfl w7116 w7115
theorem w7119 : W 4 442368 6 = true := W_cons 4 11 442368 6 rfl rfl w7118 w7117
theorem w7121 : W 3 442368 6 = true := W_cons 3 7 442368 6 rfl rfl w7120 w7119
theorem w7122 : W 2 442368 6 = true := W_cons 2 5 442368 6 rfl rfl w7108 w7121
theorem w7125 : PW 2 5 6 63 33177600 = true := PW_step 2 5 6 62 33177600 rfl w7123 w7124
theorem w7127 : PW 2 5 6 64 6635520 = true := PW_step 2 5 6 63 6635520 rfl w7126 w7125
theorem w7130 : W 5 1327104 6 = true := W_cons 5 13 1327104 6 rfl rfl w7128 w7129
theorem w7132 : W 4 1327104 6 = true := W_cons 4 11 1327104 6 rfl rfl w7131 w7130
theorem w7134 : W 3 1327104 6 = true := W_cons 3 7 1327104 6 rfl rfl w7133 w7132
theorem w7135 : W 2 1327104 6 = true := W_cons 2 5 1327104 6 rfl rfl w7127 w7134
theorem w7138 : PW 2 5 6 64 19906560 = true := PW_step 2 5 6 63 19906560 rfl w7136 w7137
theorem w7141 : W 5 3981312 6 = true := W_cons 5 13 3981312 6 rfl rfl w7139 w7140
theorem w7143 : W 4 3981312 6 = true := W_cons 4 11 3981312 6 rfl rfl w7142 w7141
theorem w7145 : W 3 3981312 6 = true := W_cons 3 7 3981312 6 rfl rfl w7144 w7143
theorem w7146 : W 2 3981312 6 = true := W_cons 2 5 3981312 6 rfl rfl w7138 w7145
theorem w7149 : PW 2 5 6 64 59719680 = true := PW_step 2 5 6 63 59719680 rfl w7147 w7148
theorem w7152 : W 4 11943936 6 = true := W_cons 4 11 11943936 6 rfl rfl w7150 w7151
theorem w7154 : W 3 11943936 6 = true := W_cons 3 7 11943936 6 rfl rfl w7153 w7152
theorem w7155 : W 2 11943936 6 = true := W_cons 2 5 11943936 6 rfl rfl w7149 w7154
theorem w7158 : W 4 35831808 6 = true := W_cons 4 11 35831808 6 rfl rfl w7156 w7157
theorem w7160 : W 3 35831808 6 = true := W_cons 3 7 35831808 6 rfl rfl w7159 w7158
theorem w7162 : W 2 35831808 6 = true := W_cons 2 5 35831808 6 rfl rfl w7161 w7160
theorem w7165 : W 3 107495424 6 = true := W_cons 3 7 107495424 6 rfl rfl w7163 w7164
theorem w7167 : W 2 107495424 6 = true := W_cons 2 5 107495424 6 rfl rfl w7166 w7165
theorem w7170 : W 7 322486272 6 = true := W_cons 7 19 322486272 6 rfl rfl w7168 w7169
theorem w7172 : W 6 322486272 6 = true := W_cons 6 17 322486272 6 rfl rfl w7171 w7170
theorem w7174 : W 5 322486272 6 = true := W_cons 5 13 322486272 6 rfl rfl w7173 w7172
theorem w7176 : W 4 322486272 6 = true := W_cons 4 11 322486272 6 rfl rfl w7175 w7174
theorem w7178 : W 3 322486272 6 = true := W_cons 3 7 322486272 6 rfl rfl w7177 w7176
theorem w7180 : W 2 322486272 6 = true := W_cons 2 5 322486272 6 rfl rfl w7179 w7178
theorem w7183 : W 2 967458816 6 = true := W_cons 2 5 967458816 6 rfl rfl w7181 w7182
theorem w7185 : PW 1 3 2 55 967458816 = true := PW_step 1 3 2 54 967458816 rfl w7183 w7184
theorem w7186 : PW 1 3 2 56 322486272 = true := PW_step 1 3 2 55 322486272 rfl w7180 w7185
theorem w7187 : PW 1 3 2 57 107495424 = true := PW_step 1 3 2 56 107495424 rfl w7167 w7186
theorem w7188 : PW 1 3 2 58 35831808 = true := PW_step 1 3 2 57 35831808 rfl w7162 w7187
theorem w7189 : PW 1 3 2 59 11943936 = true := PW_step 1 3 2 58 11943936 rfl w7155 w7188
theorem w7190 : PW 1 3 2 60 3981312 = true := PW_step 1 3 2 59 3981312 rfl w7146 w7189
theorem w7191 : PW 1 3 2 61 1327104 = true := PW_step 1 3 2 60 1327104 rfl w7135 w7190
theorem w7192 : PW 1 3 2 62 442368 = true := PW_step 1 3 2 61 442368 rfl w7122 w7191
theorem w7193 : PW 1 3 2 63 147456 = true := PW_step 1 3 2 62 147456 rfl w7101 w7192
theorem w7194 : PW 1 3 2 64 49152 = true := PW_step 1 3 2 63 49152 rfl w7080 w7193
theorem w7197 : W 4 81920 10 = true := W_cons 4 11 81920 10 rfl rfl w7195 w7196
theorem w7199 : W 3 81920 10 = true := W_cons 3 7 81920 10 rfl rfl w7198 w7197
theorem w7202 : W 4 409600 10 = true := W_cons 4 11 409600 10 rfl rfl w7200 w7201
theorem w7204 : W 3 409600 10 = true := W_cons 3 7 409600 10 rfl rfl w7203 w7202
theorem w7207 : W 3 2048000 10 = true := W_cons 3 7 2048000 10 rfl rfl w7205 w7206
theorem w7210 : W 3 10240000 10 = true := W_cons 3 7 10240000 10 rfl rfl w7208 w7209
theorem w7213 : PW 2 5 2 59 256000000 = true := PW_step 2 5 2 58 256000000 rfl w7211 w7212
theorem w7215 : PW 2 5 2 60 51200000 = true := PW_step 2 5 2 59 51200000 rfl w7214 w7213
theorem w7216 : PW 2 5 2 61 10240000 = true := PW_step 2 5 2 60 10240000 rfl w7210 w7215
theorem w7217 : PW 2 5 2 62 2048000 = true := PW_step 2 5 2 61 2048000 rfl w7207 w7216
theorem w7218 : PW 2 5 2 63 409600 = true := PW_step 2 5 2 62 409600 rfl w7204 w7217
theorem w7219 : PW 2 5 2 64 81920 = true := PW_step 2 5 2 63 81920 rfl w7199 w7218
theorem w7222 : PW 3 7 2 61 39337984 = true := PW_step 3 7 2 60 39337984 rfl w7220 w7221
theorem w7224 : PW 3 7 2 62 5619712 = true := PW_step 3 7 2 61 5619712 rfl w7223 w7222
theorem w7226 : PW 3 7 2 63 802816 = true := PW_step 3 7 2 62 802816 rfl w7225 w7224
theorem w7228 : PW 3 7 2 64 114688 = true := PW_step 3 7 2 63 114688 rfl w7227 w7226
theorem w7231 : PW 4 11 2 63 1982464 = true := PW_step 4 11 2 62 1982464 rfl w7229 w7230
theorem w7233 : PW 4 11 2 64 180224 = true := PW_step 4 11 2 63 180224 rfl w7232 w7231
theorem w7236 : W 280 16384 2 = true := W_cons 280 1823 16384 2 rfl rfl w7234 w7235
theorem w7238 : W 279 16384 2 = true := W_cons 279 1811 16384 2 rfl rfl w7237 w7236
theorem w7240 : W 278 16384 2 = true := W_cons 278 1801 16384 2 rfl rfl w7239 w7238
theorem w7242 : W 277 16384 2 = true := W_cons 277 1789 16384 2 rfl rfl w7241 w7240
theorem w7244 : W 276 16384 2 = true := W_cons 276 1787 16384 2 rfl rfl w7243 w7242
theorem w7246 : W 275 16384 2 = true := W_cons 275 1783 16384 2 rfl rfl w7245 w7244
theorem w7248 : W 274 16384 2 = true := W_cons 274 1777 16384 2 rfl rfl w7247 w7246
theorem w7250 : W 273 16384 2 = true := W_cons 273 1759 16384 2 rfl rfl w7249 w7248
theorem w7252 : W 272 16384 2 = true := W_cons 272 1753 16384 2 rfl rfl w7251 w7250
theorem w7254 : W 271 16384 2 = true := W_cons 271 1747 16384 2 rfl rfl w7253 w7252
theorem w7256 : W 270 16384 2 = true := W_cons 270 1741 16384 2 rfl rfl w7255 w7254
theorem w7258 : W 269 16384 2 = true := W_cons 269 1733 16384 2 rfl rfl w7257 w7256
theorem w7260 : W 268 16384 2 = true := W_cons 268 1723 16384 2 rfl rfl w7259 w7258
theorem w7262 : W 267 16384 2 = true := W_cons 267 1721 16384 2 rfl rfl w7261 w7260
theorem w7264 : W 266 16384 2 = true := W_cons 266 1709 16384 2 rfl rfl w7263 w7262
theorem w7266 : W 265 16384 2 = true := W_cons 265 1699 16384 2 rfl rfl w7265 w7264
theorem w7268 : W 264 16384 2 = true := W_cons 264 1697 16384 2 rfl rfl w7267 w7266
theorem w7270 : W 263 16384 2 = true := W_cons 263 1693 16384 2 rfl rfl w7269 w7268
theorem w7272 : W 262 16384 2 = true := W_cons 262 1669 16384 2 rfl rfl w7271 w7270
theorem w7274 : W 261 16384 2 = true := W_cons 261 1667 16384 2 rfl rfl w7273 w7272
theorem w7276 : W 260 16384 2 = true := W_cons 260 1663 16384 2 rfl rfl w7275 w7274
theorem w7278 : W 259 16384 2 = true := W_cons 259 1657 16384 2 rfl rfl w7277 w7276
theorem w7280 : W 258 16384 2 = true := W_cons 258 1637 16384 2 rfl rfl w7279 w7278
theorem w7282 : W 257 16384 2 = true := W_cons 257 1627 16384 2 rfl rfl w7281 w7280
theorem w7284 : W 256 16384 2 = true := W_cons 256 1621 16384 2 rfl rfl w7283 w7282
theorem w7286 : W 255 16384 2 = true := W_cons 255 1619 16384 2 rfl rfl w7285 w7284
theorem w7288 : W 254 16384 2 = true := W_cons 254 1613 16384 2 rfl rfl w7287 w7286
theorem w7290 : W 253 16384 2 = true := W_cons 253 1609 16384 2 rfl rfl w7289 w7288
theorem w7292 : W 252 16384 2 = true := W_cons 252 1607 16384 2 rfl rfl w7291 w7290
theorem w7294 : W 251 16384 2 = true := W_cons 251 1601 16384 2 rfl rfl w7293 w7292
theorem w7296 : W 250 16384 2 = true := W_cons 250 1597 16384 2 rfl rfl w7295 w7294
theorem w7298 : W 249 16384 2 = true := W_cons 249 1583 16384 2 rfl rfl w7297 w7296
theorem w7300 : W 248 16384 2 = true := W_cons 248 1579 16384 2 rfl rfl w7299 w7298
theorem w7302 : W 247 16384 2 = true := W_cons 247 1571 16384 2 rfl rfl w7301 w7300
theorem w7304 : W 246 16384 2 = true := W_cons 246 1567 16384 2 rfl rfl w7303 w7302
theorem w7306 : W 245 16384 2 = true := W_cons 245 1559 16384 2 rfl rfl w7305 w7304
theorem w7308 : W 244 16384 2 = true := W_cons 244 1553 16384 2 rfl rfl w7307 w7306
theorem w7310 : W 243 16384 2 = true := W_cons 243 1549 16384 2 rfl rfl w7309 w7308
theorem w7312 : W 242 16384 2 = true := W_cons 242 1543 16384 2 rfl rfl w7311 w7310
theorem w7314 : W 241 16384 2 = true := W_cons 241 1531 16384 2 rfl rfl w7313 w7312
theorem w7316 : W 240 16384 2 = true := W_cons 240 1523 16384 2 rfl rfl w7315 w7314
theorem w7318 : W 239 16384 2 = true := W_cons 239 1511 16384 2 rfl rfl w7317 w7316
theorem w7320 : W 238 16384 2 = true := W_cons 238 1499 16384 2 rfl rfl w7319 w7318
theorem w7322 : W 237 16384 2 = true := W_cons 237 1493 16384 2 rfl rfl w7321 w7320
theorem w7324 : W 236 16384 2 = true := W_cons 236 1489 16384 2 rfl rfl w7323 w7322
theorem w7326 : W 235 16384 2 = true := W_cons 235 1487 16384 2 rfl rfl w7325 w7324
theorem w7328 : W 234 16384 2 = true := W_cons 234 1483 16384 2 rfl rfl w7327 w7326
theorem w7330 : W 233 16384 2 = true := W_cons 233 1481 16384 2 rfl rfl w7329 w7328
theorem w7332 : W 232 16384 2 = true := W_cons 232 1471 16384 2 rfl rfl w7331 w7330
theorem w7334 : W 231 16384 2 = true := W_cons 231 1459 16384 2 rfl rfl w7333 w7332
theorem w7336 : W 230 16384 2 = true := W_cons 230 1453 16384 2 rfl rfl w7335 w7334
theorem w7338 : W 229 16384 2 = true := W_cons 229 1451 16384 2 rfl rfl w7337 w7336
theorem w7340 : W 228 16384 2 = true := W_cons 228 1447 16384 2 rfl rfl w7339 w7338
theorem w7342 : W 227 16384 2 = true := W_cons 227 1439 16384 2 rfl rfl w7341 w7340
theorem w7344 : W 226 16384 2 = true := W_cons 226 1433 16384 2 rfl rfl w7343 w7342
theorem w7346 : W 225 16384 2 = true := W_cons 225 1429 16384 2 rfl rfl w7345 w7344
theorem w7348 : W 224 16384 2 = true := W_cons 224 1427 16384 2 rfl rfl w7347 w7346
theorem w7350 : W 223 16384 2 = true := W_cons 223 1423 16384 2 rfl rfl w7349 w7348
theorem w7352 : W 222 16384 2 = true := W_cons 222 1409 16384 2 rfl rfl w7351 w7350
theorem w7354 : W 221 16384 2 = true := W_cons 221 1399 16384 2 rfl rfl w7353 w7352
theorem w7356 : W 220 16384 2 = true := W_cons 220 1381 16384 2 rfl rfl w7355 w7354
theorem w7358 : W 219 16384 2 = true := W_cons 219 1373 16384 2 rfl rfl w7357 w7356
theorem w7360 : W 218 16384 2 = true := W_cons 218 1367 16384 2 rfl rfl w7359 w7358
theorem w7362 : W 217 16384 2 = true := W_cons 217 1361 16384 2 rfl rfl w7361 w7360
theorem w7364 : W 216 16384 2 = true := W_cons 216 1327 16384 2 rfl rfl w7363 w7362
theorem w7366 : W 215 16384 2 = true := W_cons 215 1321 16384 2 rfl rfl w7365 w7364
theorem w7368 : W 214 16384 2 = true := W_cons 214 1319 16384 2 rfl rfl w7367 w7366
theorem w7370 : W 213 16384 2 = true := W_cons 213 1307 16384 2 rfl rfl w7369 w7368
theorem w7372 : W 212 16384 2 = true := W_cons 212 1303 16384 2 rfl rfl w7371 w7370
theorem w7374 : W 211 16384 2 = true := W_cons 211 1301 16384 2 rfl rfl w7373 w7372
theorem w7376 : W 210 16384 2 = true := W_cons 210 1297 16384 2 rfl rfl w7375 w7374
theorem w7378 : W 209 16384 2 = true := W_cons 209 1291 16384 2 rfl rfl w7377 w7376
theorem w7380 : W 208 16384 2 = true := W_cons 208 1289 16384 2 rfl rfl w7379 w7378
theorem w7382 : W 207 16384 2 = true := W_cons 207 1283 16384 2 rfl rfl w7381 w7380
theorem w7384 : W 206 16384 2 = true := W_cons 206 1279 16384 2 rfl rfl w7383 w7382
theorem w7386 : W 205 16384 2 = true := W_cons 205 1277 16384 2 rfl rfl w7385 w7384
theorem w7388 : W 204 16384 2 = true := W_cons 204 1259 16384 2 rfl rfl w7387 w7386
theorem w7390 : W 203 16384 2 = true := W_cons 203 1249 16384 2 rfl rfl w7389 w7388
theorem w7392 : W 202 16384 2 = true := W_cons 202 1237 16384 2 rfl rfl w7391 w7390
theorem w7394 : W 201 16384 2 = true := W_cons 201 1231 16384 2 rfl rfl w7393 w7392
theorem w7396 : W 200 16384 2 = true := W_cons 200 1229 16384 2 rfl rfl w7395 w7394
theorem w7398 : W 199 16384 2 = true := W_cons 199 1223 16384 2 rfl rfl w7397 w7396
theorem w7400 : W 198 16384 2 = true := W_cons 198 1217 16384 2 rfl rfl w7399 w7398
theorem w7402 : W 197 16384 2 = true := W_cons 197 1213 16384 2 rfl rfl w7401 w7400
theorem w7404 : W 196 16384 2 = true := W_cons 196 1201 16384 2 rfl rfl w7403 w7402
theorem w7406 : W 195 16384 2 = true := W_cons 195 1193 16384 2 rfl rfl w7405 w7404
theorem w7408 : W 194 16384 2 = true := W_cons 194 1187 16384 2 rfl rfl w7407 w7406
theorem w7410 : W 193 16384 2 = true := W_cons 193 1181 16384 2 rfl rfl w7409 w7408
theorem w7412 : W 192 16384 2 = true := W_cons 192 1171 16384 2 rfl rfl w7411 w7410
theorem w7414 : W 191 16384 2 = true := W_cons 191 1163 16384 2 rfl rfl w7413 w7412
theorem w7416 : W 190 16384 2 = true := W_cons 190 1153 16384 2 rfl rfl w7415 w7414
theorem w7418 : W 189 16384 2 = true := W_cons 189 1151 16384 2 rfl rfl w7417 w7416
theorem w7420 : W 188 16384 2 = true := W_cons 188 1129 16384 2 rfl rfl w7419 w7418
theorem w7422 : W 187 16384 2 = true := W_cons 187 1123 16384 2 rfl rfl w7421 w7420
theorem w7424 : W 186 16384 2 = true := W_cons 186 1117 16384 2 rfl rfl w7423 w7422
theorem w7426 : W 185 16384 2 = true := W_cons 185 1109 16384 2 rfl rfl w7425 w7424
theorem w7428 : W 184 16384 2 = true := W_cons 184 1103 16384 2 rfl rfl w7427 w7426
theorem w7430 : W 183 16384 2 = true := W_cons 183 1097 16384 2 rfl rfl w7429 w7428
theorem w7432 : W 182 16384 2 = true := W_cons 182 1093 16384 2 rfl rfl w7431 w7430
theorem w7434 : W 181 16384 2 = true := W_cons 181 1091 16384 2 rfl rfl w7433 w7432
theorem w7436 : W 180 16384 2 = true := W_cons 180 1087 16384 2 rfl rfl w7435 w7434
theorem w7438 : W 179 16384 2 = true := W_cons 179 1069 16384 2 rfl rfl w7437 w7436
theorem w7440 : W 178 16384 2 = true := W_cons 178 1063 16384 2 rfl rfl w7439 w7438
theorem w7442 : W 177 16384 2 = true := W_cons 177 1061 16384 2 rfl rfl w7441 w7440
theorem w7444 : W 176 16384 2 = true := W_cons 176 1051 16384 2 rfl rfl w7443 w7442
theorem w7446 : W 175 16384 2 = true := W_cons 175 1049 16384 2 rfl rfl w7445 w7444
theorem w7448 : W 174 16384 2 = true := W_cons 174 1039 16384 2 rfl rfl w7447 w7446
theorem w7450 : W 173 16384 2 = true := W_cons 173 1033 16384 2 rfl rfl w7449 w7448
theorem w7452 : W 172 16384 2 = true := W_cons 172 1031 16384 2 rfl rfl w7451 w7450
theorem w7454 : W 171 16384 2 = true := W_cons 171 1021 16384 2 rfl rfl w7453 w7452
theorem w7456 : W 170 16384 2 = true := W_cons 170 1019 16384 2 rfl rfl w7455 w7454
theorem w7458 : W 169 16384 2 = true := W_cons 169 1013 16384 2 rfl rfl w7457 w7456
theorem w7460 : W 168 16384 2 = true := W_cons 168 1009 16384 2 rfl rfl w7459 w7458
theorem w7462 : W 167 16384 2 = true := W_cons 167 997 16384 2 rfl rfl w7461 w7460
theorem w7464 : W 166 16384 2 = true := W_cons 166 991 16384 2 rfl rfl w7463 w7462
theorem w7466 : W 165 16384 2 = true := W_cons 165 983 16384 2 rfl rfl w7465 w7464
theorem w7468 : W 164 16384 2 = true := W_cons 164 977 16384 2 rfl rfl w7467 w7466
theorem w7470 : W 163 16384 2 = true := W_cons 163 971 16384 2 rfl rfl w7469 w7468
theorem w7472 : W 162 16384 2 = true := W_cons 162 967 16384 2 rfl rfl w7471 w7470
theorem w7474 : W 161 16384 2 = true := W_cons 161 953 16384 2 rfl rfl w7473 w7472
theorem w7476 : W 160 16384 2 = true := W_cons 160 947 16384 2 rfl rfl w7475 w7474
theorem w7478 : W 159 16384 2 = true := W_cons 159 941 16384 2 rfl rfl w7477 w7476
theorem w7480 : W 158 16384 2 = true := W_cons 158 937 16384 2 rfl rfl w7479 w7478
theorem w7482 : W 157 16384 2 = true := W_cons 157 929 16384 2 rfl rfl w7481 w7480
theorem w7484 : W 156 16384 2 = true := W_cons 156 919 16384 2 rfl rfl w7483 w7482
theorem w7486 : W 155 16384 2 = true := W_cons 155 911 16384 2 rfl rfl w7485 w7484
theorem w7488 : W 154 16384 2 = true := W_cons 154 907 16384 2 rfl rfl w7487 w7486
theorem w7490 : W 153 16384 2 = true := W_cons 153 887 16384 2 rfl rfl w7489 w7488
theorem w7492 : W 152 16384 2 = true := W_cons 152 883 16384 2 rfl rfl w7491 w7490
theorem w7494 : W 151 16384 2 = true := W_cons 151 881 16384 2 rfl rfl w7493 w7492
theorem w7496 : W 150 16384 2 = true := W_cons 150 877 16384 2 rfl rfl w7495 w7494
theorem w7498 : W 149 16384 2 = true := W_cons 149 863 16384 2 rfl rfl w7497 w7496
theorem w7500 : W 148 16384 2 = true := W_cons 148 859 16384 2 rfl rfl w7499 w7498
theorem w7502 : W 147 16384 2 = true := W_cons 147 857 16384 2 rfl rfl w7501 w7500
theorem w7504 : W 146 16384 2 = true := W_cons 146 853 16384 2 rfl rfl w7503 w7502
theorem w7506 : W 145 16384 2 = true := W_cons 145 839 16384 2 rfl rfl w7505 w7504
theorem w7508 : W 144 16384 2 = true := W_cons 144 829 16384 2 rfl rfl w7507 w7506
theorem w7510 : W 143 16384 2 = true := W_cons 143 827 16384 2 rfl rfl w7509 w7508
theorem w7512 : W 142 16384 2 = true := W_cons 142 823 16384 2 rfl rfl w7511 w7510
theorem w7514 : W 141 16384 2 = true := W_cons 141 821 16384 2 rfl rfl w7513 w7512
theorem w7516 : W 140 16384 2 = true := W_cons 140 811 16384 2 rfl rfl w7515 w7514
theorem w7518 : W 139 16384 2 = true := W_cons 139 809 16384 2 rfl rfl w7517 w7516
theorem w7520 : W 138 16384 2 = true := W_cons 138 797 16384 2 rfl rfl w7519 w7518
theorem w7522 : W 137 16384 2 = true := W_cons 137 787 16384 2 rfl rfl w7521 w7520
theorem w7524 : W 136 16384 2 = true := W_cons 136 773 16384 2 rfl rfl w7523 w7522
theorem w7526 : W 135 16384 2 = true := W_cons 135 769 16384 2 rfl rfl w7525 w7524
theorem w7528 : W 134 16384 2 = true := W_cons 134 761 16384 2 rfl rfl w7527 w7526
theorem w7530 : W 133 16384 2 = true := W_cons 133 757 16384 2 rfl rfl w7529 w7528
theorem w7532 : W 132 16384 2 = true := W_cons 132 751 16384 2 rfl rfl w7531 w7530
theorem w7534 : W 131 16384 2 = true := W_cons 131 743 16384 2 rfl rfl w7533 w7532
theorem w7536 : W 130 16384 2 = true := W_cons 130 739 16384 2 rfl rfl w7535 w7534
theorem w7538 : W 129 16384 2 = true := W_cons 129 733 16384 2 rfl rfl w7537 w7536
theorem w7540 : W 128 16384 2 = true := W_cons 128 727 16384 2 rfl rfl w7539 w7538
theorem w7542 : W 127 16384 2 = true := W_cons 127 719 16384 2 rfl rfl w7541 w7540
theorem w7544 : W 126 16384 2 = true := W_cons 126 709 16384 2 rfl rfl w7543 w7542
theorem w7546 : W 125 16384 2 = true := W_cons 125 701 16384 2 rfl rfl w7545 w7544
theorem w7548 : W 124 16384 2 = true := W_cons 124 691 16384 2 rfl rfl w7547 w7546
theorem w7550 : W 123 16384 2 = true := W_cons 123 683 16384 2 rfl rfl w7549 w7548
theorem w7552 : W 122 16384 2 = true := W_cons 122 677 16384 2 rfl rfl w7551 w7550
theorem w7554 : W 121 16384 2 = true := W_cons 121 673 16384 2 rfl rfl w7553 w7552
theorem w7556 : W 120 16384 2 = true := W_cons 120 661 16384 2 rfl rfl w7555 w7554
theorem w7558 : W 119 16384 2 = true := W_cons 119 659 16384 2 rfl rfl w7557 w7556
theorem w7560 : W 118 16384 2 = true := W_cons 118 653 16384 2 rfl rfl w7559 w7558
theorem w7562 : W 117 16384 2 = true := W_cons 117 647 16384 2 rfl rfl w7561 w7560
theorem w7564 : W 116 16384 2 = true := W_cons 116 643 16384 2 rfl rfl w7563 w7562
theorem w7566 : W 115 16384 2 = true := W_cons 115 641 16384 2 rfl rfl w7565 w7564
theorem w7568 : W 114 16384 2 = true := W_cons 114 631 16384 2 rfl rfl w7567 w7566
theorem w7570 : W 113 16384 2 = true := W_cons 113 619 16384 2 rfl rfl w7569 w7568
theorem w7572 : W 112 16384 2 = true := W_cons 112 617 16384 2 rfl rfl w7571 w7570
theorem w7574 : W 111 16384 2 = true := W_cons 111 613 16384 2 rfl rfl w7573 w7572
theorem w7576 : W 110 16384 2 = true := W_cons 110 607 16384 2 rfl rfl w7575 w7574
theorem w7578 : W 109 16384 2 = true := W_cons 109 601 16384 2 rfl rfl w7577 w7576
theorem w7580 : W 108 16384 2 = true := W_cons 108 599 16384 2 rfl rfl w7579 w7578
theorem w7582 : W 107 16384 2 = true := W_cons 107 593 16384 2 rfl rfl w7581 w7580
theorem w7584 : W 106 16384 2 = true := W_cons 106 587 16384 2 rfl rfl w7583 w7582
theorem w7586 : W 105 16384 2 = true := W_cons 105 577 16384 2 rfl rfl w7585 w7584
theorem w7588 : W 104 16384 2 = true := W_cons 104 571 16384 2 rfl rfl w7587 w7586
theorem w7590 : W 103 16384 2 = true := W_cons 103 569 16384 2 rfl rfl w7589 w7588
theorem w7592 : W 102 16384 2 = true := W_cons 102 563 16384 2 rfl rfl w7591 w7590
theorem w7594 : W 101 16384 2 = true := W_cons 101 557 16384 2 rfl rfl w7593 w7592
theorem w7596 : W 100 16384 2 = true := W_cons 100 547 16384 2 rfl rfl w7595 w7594
theorem w7598 : W 99 16384 2 = true := W_cons 99 541 16384 2 rfl rfl w7597 w7596
theorem w7600 : W 98 16384 2 = true := W_cons 98 523 16384 2 rfl rfl w7599 w7598
theorem w7602 : W 97 16384 2 = true := W_cons 97 521 16384 2 rfl rfl w7601 w7600
theorem w7604 : W 96 16384 2 = true := W_cons 96 509 16384 2 rfl rfl w7603 w7602
theorem w7606 : W 95 16384 2 = true := W_cons 95 503 16384 2 rfl rfl w7605 w7604
theorem w7608 : W 94 16384 2 = true := W_cons 94 499 16384 2 rfl rfl w7607 w7606
theorem w7610 : W 93 16384 2 = true := W_cons 93 491 16384 2 rfl rfl w7609 w7608
theorem w7612 : W 92 16384 2 = true := W_cons 92 487 16384 2 rfl rfl w7611 w7610
theorem w7614 : W 91 16384 2 = true := W_cons 91 479 16384 2 rfl rfl w7613 w7612
theorem w7616 : W 90 16384 2 = true := W_cons 90 467 16384 2 rfl rfl w7615 w7614
theorem w7618 : W 89 16384 2 = true := W_cons 89 463 16384 2 rfl rfl w7617 w7616
theorem w7620 : W 88 16384 2 = true := W_cons 88 461 16384 2 rfl rfl w7619 w7618
theorem w7622 : W 87 16384 2 = true := W_cons 87 457 16384 2 rfl rfl w7621 w7620
theorem w7624 : W 86 16384 2 = true := W_cons 86 449 16384 2 rfl rfl w7623 w7622
theorem w7626 : W 85 16384 2 = true := W_cons 85 443 16384 2 rfl rfl w7625 w7624
theorem w7628 : W 84 16384 2 = true := W_cons 84 439 16384 2 rfl rfl w7627 w7626
theorem w7630 : W 83 16384 2 = true := W_cons 83 433 16384 2 rfl rfl w7629 w7628
theorem w7632 : W 82 16384 2 = true := W_cons 82 431 16384 2 rfl rfl w7631 w7630
theorem w7634 : W 81 16384 2 = true := W_cons 81 421 16384 2 rfl rfl w7633 w7632
theorem w7636 : W 80 16384 2 = true := W_cons 80 419 16384 2 rfl rfl w7635 w7634
theorem w7638 : W 79 16384 2 = true := W_cons 79 409 16384 2 rfl rfl w7637 w7636
theorem w7640 : W 78 16384 2 = true := W_cons 78 401 16384 2 rfl rfl w7639 w7638
theorem w7642 : W 77 16384 2 = true := W_cons 77 397 16384 2 rfl rfl w7641 w7640
theorem w7644 : W 76 16384 2 = true := W_cons 76 389 16384 2 rfl rfl w7643 w7642
theorem w7646 : W 75 16384 2 = true := W_cons 75 383 16384 2 rfl rfl w7645 w7644
theorem w7648 : W 74 16384 2 = true := W_cons 74 379 16384 2 rfl rfl w7647 w7646
theorem w7650 : W 73 16384 2 = true := W_cons 73 373 16384 2 rfl rfl w7649 w7648
theorem w7652 : W 72 16384 2 = true := W_cons 72 367 16384 2 rfl rfl w7651 w7650
theorem w7654 : W 71 16384 2 = true := W_cons 71 359 16384 2 rfl rfl w7653 w7652
theorem w7656 : W 70 16384 2 = true := W_cons 70 353 16384 2 rfl rfl w7655 w7654
theorem w7658 : W 69 16384 2 = true := W_cons 69 349 16384 2 rfl rfl w7657 w7656
theorem w7660 : W 68 16384 2 = true := W_cons 68 347 16384 2 rfl rfl w7659 w7658
theorem w7662 : W 67 16384 2 = true := W_cons 67 337 16384 2 rfl rfl w7661 w7660
theorem w7664 : W 66 16384 2 = true := W_cons 66 331 16384 2 rfl rfl w7663 w7662
theorem w7666 : W 65 16384 2 = true := W_cons 65 317 16384 2 rfl rfl w7665 w7664
theorem w7668 : W 64 16384 2 = true := W_cons 64 313 16384 2 rfl rfl w7667 w7666
theorem w7670 : W 63 16384 2 = true := W_cons 63 311 16384 2 rfl rfl w7669 w7668
theorem w7672 : W 62 16384 2 = true := W_cons 62 307 16384 2 rfl rfl w7671 w7670
theorem w7674 : W 61 16384 2 = true := W_cons 61 293 16384 2 rfl rfl w7673 w7672
theorem w7676 : W 60 16384 2 = true := W_cons 60 283 16384 2 rfl rfl w7675 w7674
theorem w7678 : W 59 16384 2 = true := W_cons 59 281 16384 2 rfl rfl w7677 w7676
theorem w7680 : W 58 16384 2 = true := W_cons 58 277 16384 2 rfl rfl w7679 w7678
theorem w7682 : W 57 16384 2 = true := W_cons 57 271 16384 2 rfl rfl w7681 w7680
theorem w7684 : W 56 16384 2 = true := W_cons 56 269 16384 2 rfl rfl w7683 w7682
theorem w7686 : W 55 16384 2 = true := W_cons 55 263 16384 2 rfl rfl w7685 w7684
theorem w7688 : W 54 16384 2 = true := W_cons 54 257 16384 2 rfl rfl w7687 w7686
theorem w7690 : W 53 16384 2 = true := W_cons 53 251 16384 2 rfl rfl w7689 w7688
theorem w7692 : W 52 16384 2 = true := W_cons 52 241 16384 2 rfl rfl w7691 w7690
theorem w7694 : W 51 16384 2 = true := W_cons 51 239 16384 2 rfl rfl w7693 w7692
theorem w7696 : W 50 16384 2 = true := W_cons 50 233 16384 2 rfl rfl w7695 w7694
theorem w7698 : W 49 16384 2 = true := W_cons 49 229 16384 2 rfl rfl w7697 w7696
theorem w7700 : W 48 16384 2 = true := W_cons 48 227 16384 2 rfl rfl w7699 w7698
theorem w7702 : W 47 16384 2 = true := W_cons 47 223 16384 2 rfl rfl w7701 w7700
theorem w7704 : W 46 16384 2 = true := W_cons 46 211 16384 2 rfl rfl w7703 w7702
theorem w7706 : W 45 16384 2 = true := W_cons 45 199 16384 2 rfl rfl w7705 w7704
theorem w7708 : W 44 16384 2 = true := W_cons 44 197 16384 2 rfl rfl w7707 w7706
theorem w7710 : W 43 16384 2 = true := W_cons 43 193 16384 2 rfl rfl w7709 w7708
theorem w7712 : W 42 16384 2 = true := W_cons 42 191 16384 2 rfl rfl w7711 w7710
theorem w7714 : W 41 16384 2 = true := W_cons 41 181 16384 2 rfl rfl w7713 w7712
theorem w7716 : W 40 16384 2 = true := W_cons 40 179 16384 2 rfl rfl w7715 w7714
theorem w7718 : W 39 16384 2 = true := W_cons 39 173 16384 2 rfl rfl w7717 w7716
theorem w7720 : W 38 16384 2 = true := W_cons 38 167 16384 2 rfl rfl w7719 w7718
theorem w7722 : W 37 16384 2 = true := W_cons 37 163 16384 2 rfl rfl w7721 w7720
theorem w7724 : W 36 16384 2 = true := W_cons 36 157 16384 2 rfl rfl w7723 w7722
theorem w7726 : W 35 16384 2 = true := W_cons 35 151 16384 2 rfl rfl w7725 w7724
theorem w7728 : W 34 16384 2 = true := W_cons 34 149 16384 2 rfl rfl w7727 w7726
theorem w7730 : W 33 16384 2 = true := W_cons 33 139 16384 2 rfl rfl w7729 w7728
theorem w7732 : W 32 16384 2 = true := W_cons 32 137 16384 2 rfl rfl w7731 w7730
theorem w7734 : W 31 16384 2 = true := W_cons 31 131 16384 2 rfl rfl w7733 w7732
theorem w7736 : W 30 16384 2 = true := W_cons 30 127 16384 2 rfl rfl w7735 w7734
theorem w7738 : W 29 16384 2 = true := W_cons 29 113 16384 2 rfl rfl w7737 w7736
theorem w7740 : W 28 16384 2 = true := W_cons 28 109 16384 2 rfl rfl w7739 w7738
theorem w7742 : W 27 16384 2 = true := W_cons 27 107 16384 2 rfl rfl w7741 w7740
theorem w7744 : W 26 16384 2 = true := W_cons 26 103 16384 2 rfl rfl w7743 w7742
theorem w7746 : W 25 16384 2 = true := W_cons 25 101 16384 2 rfl rfl w7745 w7744
theorem w7748 : W 24 16384 2 = true := W_cons 24 97 16384 2 rfl rfl w7747 w7746
theorem w7750 : W 23 16384 2 = true := W_cons 23 89 16384 2 rfl rfl w7749 w7748
theorem w7752 : W 22 16384 2 = true := W_cons 22 83 16384 2 rfl rfl w7751 w7750
theorem w7754 : W 21 16384 2 = true := W_cons 21 79 16384 2 rfl rfl w7753 w7752
theorem w7756 : W 20 16384 2 = true := W_cons 20 73 16384 2 rfl rfl w7755 w7754
theorem w7758 : W 19 16384 2 = true := W_cons 19 71 16384 2 rfl rfl w7757 w7756
theorem w7760 : W 18 16384 2 = true := W_cons 18 67 16384 2 rfl rfl w7759 w7758
theorem w7762 : W 17 16384 2 = true := W_cons 17 61 16384 2 rfl rfl w7761 w7760
theorem w7764 : W 16 16384 2 = true := W_cons 16 59 16384 2 rfl rfl w7763 w7762
theorem w7766 : W 15 16384 2 = true := W_cons 15 53 16384 2 rfl rfl w7765 w7764
theorem w7768 : W 14 16384 2 = true := W_cons 14 47 16384 2 rfl rfl w7767 w7766
theorem w7770 : W 13 16384 2 = true := W_cons 13 43 16384 2 rfl rfl w7769 w7768
theorem w7772 : W 12 16384 2 = true := W_cons 12 41 16384 2 rfl rfl w7771 w7770
theorem w7774 : W 11 16384 2 = true := W_cons 11 37 16384 2 rfl rfl w7773 w7772
theorem w7776 : W 10 16384 2 = true := W_cons 10 31 16384 2 rfl rfl w7775 w7774
theorem w7778 : W 9 16384 2 = true := W_cons 9 29 16384 2 rfl rfl w7777 w7776
theorem w7780 : W 8 16384 2 = true := W_cons 8 23 16384 2 rfl rfl w7779 w7778
theorem w7782 : W 7 16384 2 = true := W_cons 7 19 16384 2 rfl rfl w7781 w7780
theorem w7784 : W 6 16384 2 = true := W_cons 6 17 16384 2 rfl rfl w7783 w7782
theorem w7786 : W 5 16384 2 = true := W_cons 5 13 16384 2 rfl rfl w7785 w7784
theorem w7787 : W 4 16384 2 = true := W_cons 4 11 16384 2 rfl rfl w7233 w7786
theorem w7788 : W 3 16384 2 = true := W_cons 3 7 16384 2 rfl rfl w7228 w7787
theorem w7789 : W 2 16384 2 = true := W_cons 2 5 16384 2 rfl rfl w7219 w7788
theorem w7790 : W 1 16384 2 = true := W_cons 1 3 16384 2 rfl rfl w7194 w7789
theorem w7793 : PW 2 5 6 61 61440000 = true := PW_step 2 5 6 60 61440000 rfl w7791 w7792
theorem w7795 : PW 2 5 6 62 12288000 = true := PW_step 2 5 6 61 12288000 rfl w7794 w7793
theorem w7797 : PW 2 5 6 63 2457600 = true := PW_step 2 5 6 62 2457600 rfl w7796 w7795
theorem w7799 : PW 2 5 6 64 491520 = true := PW_step 2 5 6 63 491520 rfl w7798 w7797
theorem w7802 : W 6 98304 6 = true := W_cons 6 17 98304 6 rfl rfl w7800 w7801
theorem w7804 : W 5 98304 6 = true := W_cons 5 13 98304 6 rfl rfl w7803 w7802
theorem w7806 : W 4 98304 6 = true := W_cons 4 11 98304 6 rfl rfl w7805 w7804
theorem w7808 : W 3 98304 6 = true := W_cons 3 7 98304 6 rfl rfl w7807 w7806
theorem w7809 : W 2 98304 6 = true := W_cons 2 5 98304 6 rfl rfl w7799 w7808
theorem w7812 : PW 2 5 6 62 36864000 = true := PW_step 2 5 6 61 36864000 rfl w7810 w7811
theorem w7814 : PW 2 5 6 63 7372800 = true := PW_step 2 5 6 62 7372800 rfl w7813 w7812
theorem w7816 : PW 2 5 6 64 1474560 = true := PW_step 2 5 6 63 1474560 rfl w7815 w7814
theorem w7819 : W 11 294912 6 = true := W_cons 11 37 294912 6 rfl rfl w7817 w7818
theorem w7821 : W 10 294912 6 = true := W_cons 10 31 294912 6 rfl rfl w7820 w7819
theorem w7823 : W 9 294912 6 = true := W_cons 9 29 294912 6 rfl rfl w7822 w7821
theorem w7825 : W 8 294912 6 = true := W_cons 8 23 294912 6 rfl rfl w7824 w7823
theorem w7827 : W 7 294912 6 = true := W_cons 7 19 294912 6 rfl rfl w7826 w7825
theorem w7829 : W 6 294912 6 = true := W_cons 6 17 294912 6 rfl rfl w7828 w7827
theorem w7831 : W 5 294912 6 = true := W_cons 5 13 294912 6 rfl rfl w7830 w7829
theorem w7833 : W 4 294912 6 = true := W_cons 4 11 294912 6 rfl rfl w7832 w7831
theorem w7835 : W 3 294912 6 = true := W_cons 3 7 294912 6 rfl rfl w7834 w7833
theorem w7836 : W 2 294912 6 = true := W_cons 2 5 294912 6 rfl rfl w7816 w7835
theorem w7839 : PW 2 5 6 63 22118400 = true := PW_step 2 5 6 62 22118400 rfl w7837 w7838
theorem w7841 : PW 2 5 6 64 4423680 = true := PW_step 2 5 6 63 4423680 rfl w7840 w7839
theorem w7844 : W 6 884736 6 = true := W_cons 6 17 884736 6 rfl rfl w7842 w7843
theorem w7846 : W 5 884736 6 = true := W_cons 5 13 884736 6 rfl rfl w7845 w7844
theorem w7848 : W 4 884736 6 = true := W_cons 4 11 884736 6 rfl rfl w7847 w7846
theorem w7850 : W 3 884736 6 = true := W_cons 3 7 884736 6 rfl rfl w7849 w7848
theorem w7851 : W 2 884736 6 = true := W_cons 2 5 884736 6 rfl rfl w7841 w7850
theorem w7854 : PW 2 5 6 63 66355200 = true := PW_step 2 5 6 62 66355200 rfl w7852 w7853
theorem w7856 : PW 2 5 6 64 13271040 = true := PW_step 2 5 6 63 13271040 rfl w7855 w7854
theorem w7859 : W 5 2654208 6 = true := W_cons 5 13 2654208 6 rfl rfl w7857 w7858
theorem w7861 : W 4 2654208 6 = true := W_cons 4 11 2654208 6 rfl rfl w7860 w7859
theorem w7863 : W 3 2654208 6 = true := W_cons 3 7 2654208 6 rfl rfl w7862 w7861
theorem w7864 : W 2 2654208 6 = true := W_cons 2 5 2654208 6 rfl rfl w7856 w7863
theorem w7867 : PW 2 5 6 64 39813120 = true := PW_step 2 5 6 63 39813120 rfl w7865 w7866
theorem w7870 : W 4 7962624 6 = true := W_cons 4 11 7962624 6 rfl rfl w7868 w7869
theorem w7872 : W 3 7962624 6 = true := W_cons 3 7 7962624 6 rfl rfl w7871 w7870
theorem w7873 : W 2 7962624 6 = true := W_cons 2 5 7962624 6 rfl rfl w7867 w7872
theorem w7876 : W 4 23887872 6 = true := W_cons 4 11 23887872 6 rfl rfl w7874 w7875
theorem w7878 : W 3 23887872 6 = true := W_cons 3 7 23887872 6 rfl rfl w7877 w7876
theorem w7880 : W 2 23887872 6 = true := W_cons 2 5 23887872 6 rfl rfl w7879 w7878
theorem w7883 : W 3 71663616 6 = true := W_cons 3 7 71663616 6 rfl rfl w7881 w7882
theorem w7885 : W 2 71663616 6 = true := W_cons 2 5 71663616 6 rfl rfl w7884 w7883
theorem w7888 : W 4 214990848 6 = true := W_cons 4 11 214990848 6 rfl rfl w7886 w7887
theorem w7890 : W 3 214990848 6 = true := W_cons 3 7 214990848 6 rfl rfl w7889 w7888
theorem w7892 : W 2 214990848 6 = true := W_cons 2 5 214990848 6 rfl rfl w7891 w7890
theorem w7895 : W 5 644972544 6 = true := W_cons 5 13 644972544 6 rfl rfl w7893 w7894
theorem w7897 : W 4 644972544 6 = true := W_cons 4 11 644972544 6 rfl rfl w7896 w7895
theorem w7899 : W 3 644972544 6 = true := W_cons 3 7 644972544 6 rfl rfl w7898 w7897
theorem w7901 : W 2 644972544 6 = true := W_cons 2 5 644972544 6 rfl rfl w7900 w7899
theorem w7903 : PW 1 3 2 56 644972544 = true := PW_step 1 3 2 55 644972544 rfl w7901 w7902
theorem w7904 : PW 1 3 2 57 214990848 = true := PW_step 1 3 2 56 214990848 rfl w7892 w7903
theorem w7905 : PW 1 3 2 58 71663616 = true := PW_step 1 3 2 57 71663616 rfl w7885 w7904
theorem w7906 : PW 1 3 2 59 23887872 = true := PW_step 1 3 2 58 23887872 rfl w7880 w7905
theorem w7907 : PW 1 3 2 60 7962624 = true := PW_step 1 3 2 59 7962624 rfl w7873 w7906
theorem w7908 : PW 1 3 2 61 2654208 = true := PW_step 1 3 2 60 2654208 rfl w7864 w7907
theorem w7909 : PW 1 3 2 62 884736 = true := PW_step 1 3 2 61 884736 rfl w7851 w7908
theorem w7910 : PW 1 3 2 63 294912 = true := PW_step 1 3 2 62 294912 rfl w7836 w7909
theorem w7911 : PW 1 3 2 64 98304 = true := PW_step 1 3 2 63 98304 rfl w7809 w7910
theorem w7914 : W 4 163840 10 = true := W_cons 4 11 163840 10 rfl rfl w7912 w7913
theorem w7916 : W 3 163840 10 = true := W_cons 3 7 163840 10 rfl rfl w7915 w7914
theorem w7919 : W 5 819200 10 = true := W_cons 5 13 819200 10 rfl rfl w7917 w7918
theorem w7921 : W 4 819200 10 = true := W_cons 4 11 819200 10 rfl rfl w7920 w7919
theorem w7923 : W 3 819200 10 = true := W_cons 3 7 819200 10 rfl rfl w7922 w7921
theorem w7926 : W 3 4096000 10 = true := W_cons 3 7 4096000 10 rfl rfl w7924 w7925
theorem w7929 : PW 2 5 2 59 512000000 = true := PW_step 2 5 2 58 512000000 rfl w7927 w7928
theorem w7931 : PW 2 5 2 60 102400000 = true := PW_step 2 5 2 59 102400000 rfl w7930 w7929
theorem w7933 : PW 2 5 2 61 20480000 = true := PW_step 2 5 2 60 20480000 rfl w7932 w7931
theorem w7934 : PW 2 5 2 62 4096000 = true := PW_step 2 5 2 61 4096000 rfl w7926 w7933
theorem w7935 : PW 2 5 2 63 819200 = true := PW_step 2 5 2 62 819200 rfl w7923 w7934
theorem w7936 : PW 2 5 2 64 163840 = true := PW_step 2 5 2 63 163840 rfl w7916 w7935
theorem w7939 : PW 3 7 2 61 78675968 = true := PW_step 3 7 2 60 78675968 rfl w7937 w7938
theorem w7941 : PW 3 7 2 62 11239424 = true := PW_step 3 7 2 61 11239424 rfl w7940 w7939
theorem w7943 : PW 3 7 2 63 1605632 = true := PW_step 3 7 2 62 1605632 rfl w7942 w7941
theorem w7945 : PW 3 7 2 64 229376 = true := PW_step 3 7 2 63 229376 rfl w7944 w7943
theorem w7948 : PW 4 11 2 63 3964928 = true := PW_step 4 11 2 62 3964928 rfl w7946 w7947
theorem w7950 : PW 4 11 2 64 360448 = true := PW_step 4 11 2 63 360448 rfl w7949 w7948
theorem w7953 : W 428 32768 2 = true := W_cons 428 2971 32768 2 rfl rfl w7951 w7952
theorem w7955 : W 427 32768 2 = true := W_cons 427 2969 32768 2 rfl rfl w7954 w7953
theorem w7957 : W 426 32768 2 = true := W_cons 426 2963 32768 2 rfl rfl w7956 w7955
theorem w7959 : W 425 32768 2 = true := W_cons 425 2957 32768 2 rfl rfl w7958 w7957
theorem w7961 : W 424 32768 2 = true := W_cons 424 2953 32768 2 rfl rfl w7960 w7959
theorem w7963 : W 423 32768 2 = true := W_cons 423 2939 32768 2 rfl rfl w7962 w7961
theorem w7965 : W 422 32768 2 = true := W_cons 422 2927 32768 2 rfl rfl w7964 w7963
theorem w7967 : W 421 32768 2 = true := W_cons 421 2917 32768 2 rfl rfl w7966 w7965
theorem w7969 : W 420 32768 2 = true := W_cons 420 2909 32768 2 rfl rfl w7968 w7967
theorem w7971 : W 419 32768 2 = true := W_cons 419 2903 32768 2 rfl rfl w7970 w7969
theorem w7973 : W 418 32768 2 = true := W_cons 418 2897 32768 2 rfl rfl w7972 w7971
theorem w7975 : W 417 32768 2 = true := W_cons 417 2887 32768 2 rfl rfl w7974 w7973
theorem w7977 : W 416 32768 2 = true := W_cons 416 2879 32768 2 rfl rfl w7976 w7975
theorem w7979 : W 415 32768 2 = true := W_cons 415 2861 32768 2 rfl rfl w7978 w7977
theorem w7981 : W 414 32768 2 = true := W_cons 414 2857 32768 2 rfl rfl w7980 w7979
theorem w7983 : W 413 32768 2 = true := W_cons 413 2851 32768 2 rfl rfl w7982 w7981
theorem w7985 : W 412 32768 2 = true := W_cons 412 2843 32768 2 rfl rfl w7984 w7983
theorem w7987 : W 411 32768 2 = true := W_cons 411 2837 32768 2 rfl rfl w7986 w7985
theorem w7989 : W 410 32768 2 = true := W_cons 410 2833 32768 2 rfl rfl w7988 w7987
theorem w7991 : W 409 32768 2 = true := W_cons 409 2819 32768 2 rfl rfl w7990 w7989
theorem w7993 : W 408 32768 2 = true := W_cons 408 2803 32768 2 rfl rfl w7992 w7991
theorem w7995 : W 407 32768 2 = true := W_cons 407 2801 32768 2 rfl rfl w7994 w7993
theorem w7997 : W 406 32768 2 = true := W_cons 406 2797 32768 2 rfl rfl w7996 w7995
theorem w7999 : W 405 32768 2 = true := W_cons 405 2791 32768 2 rfl rfl w7998 w7997
theorem w8001 : W 404 32768 2 = true := W_cons 404 2789 32768 2 rfl rfl w8000 w7999
theorem w8003 : W 403 32768 2 = true := W_cons 403 2777 32768 2 rfl rfl w8002 w8001
theorem w8005 : W 402 32768 2 = true := W_cons 402 2767 32768 2 rfl rfl w8004 w8003
theorem w8007 : W 401 32768 2 = true := W_cons 401 2753 32768 2 rfl rfl w8006 w8005
theorem w8009 : W 400 32768 2 = true := W_cons 400 2749 32768 2 rfl rfl w8008 w8007
theorem w8011 : W 399 32768 2 = true := W_cons 399 2741 32768 2 rfl rfl w8010 w8009
theorem w8013 : W 398 32768 2 = true := W_cons 398 2731 32768 2 rfl rfl w8012 w8011
theorem w8015 : W 397 32768 2 = true := W_cons 397 2729 32768 2 rfl rfl w8014 w8013
theorem w8017 : W 396 32768 2 = true := W_cons 396 2719 32768 2 rfl rfl w8016 w8015
theorem w8019 : W 395 32768 2 = true := W_cons 395 2713 32768 2 rfl rfl w8018 w8017
theorem w8021 : W 394 32768 2 = true := W_cons 394 2711 32768 2 rfl rfl w8020 w8019
theorem w8023 : W 393 32768 2 = true := W_cons 393 2707 32768 2 rfl rfl w8022 w8021
theorem w8025 : W 392 32768 2 = true := W_cons 392 2699 32768 2 rfl rfl w8024 w8023
theorem w8027 : W 391 32768 2 = true := W_cons 391 2693 32768 2 rfl rfl w8026 w8025
theorem w8029 : W 390 32768 2 = true := W_cons 390 2689 32768 2 rfl rfl w8028 w8027
theorem w8031 : W 389 32768 2 = true := W_cons 389 2687 32768 2 rfl rfl w8030 w8029
theorem w8033 : W 388 32768 2 = true := W_cons 388 2683 32768 2 rfl rfl w8032 w8031
theorem w8035 : W 387 32768 2 = true := W_cons 387 2677 32768 2 rfl rfl w8034 w8033
theorem w8037 : W 386 32768 2 = true := W_cons 386 2671 32768 2 rfl rfl w8036 w8035
theorem w8039 : W 385 32768 2 = true := W_cons 385 2663 32768 2 rfl rfl w8038 w8037
theorem w8041 : W 384 32768 2 = true := W_cons 384 2659 32768 2 rfl rfl w8040 w8039
theorem w8043 : W 383 32768 2 = true := W_cons 383 2657 32768 2 rfl rfl w8042 w8041
theorem w8045 : W 382 32768 2 = true := W_cons 382 2647 32768 2 rfl rfl w8044 w8043
theorem w8047 : W 381 32768 2 = true := W_cons 381 2633 32768 2 rfl rfl w8046 w8045
theorem w8049 : W 380 32768 2 = true := W_cons 380 2621 32768 2 rfl rfl w8048 w8047
theorem w8051 : W 379 32768 2 = true := W_cons 379 2617 32768 2 rfl rfl w8050 w8049
theorem w8053 : W 378 32768 2 = true := W_cons 378 2609 32768 2 rfl rfl w8052 w8051
theorem w8055 : W 377 32768 2 = true := W_cons 377 2593 32768 2 rfl rfl w8054 w8053
theorem w8057 : W 376 32768 2 = true := W_cons 376 2591 32768 2 rfl rfl w8056 w8055
theorem w8059 : W 375 32768 2 = true := W_cons 375 2579 32768 2 rfl rfl w8058 w8057
theorem w8061 : W 374 32768 2 = true := W_cons 374 2557 32768 2 rfl rfl w8060 w8059
theorem w8063 : W 373 32768 2 = true := W_cons 373 2551 32768 2 rfl rfl w8062 w8061
theorem w8065 : W 372 32768 2 = true := W_cons 372 2549 32768 2 rfl rfl w8064 w8063
theorem w8067 : W 371 32768 2 = true := W_cons 371 2543 32768 2 rfl rfl w8066 w8065
theorem w8069 : W 370 32768 2 = true := W_cons 370 2539 32768 2 rfl rfl w8068 w8067
theorem w8071 : W 369 32768 2 = true := W_cons 369 2531 32768 2 rfl rfl w8070 w8069
theorem w8073 : W 368 32768 2 = true := W_cons 368 2521 32768 2 rfl rfl w8072 w8071
theorem w8075 : W 367 32768 2 = true := W_cons 367 2503 32768 2 rfl rfl w8074 w8073
theorem w8077 : W 366 32768 2 = true := W_cons 366 2477 32768 2 rfl rfl w8076 w8075
theorem w8079 : W 365 32768 2 = true := W_cons 365 2473 32768 2 rfl rfl w8078 w8077
theorem w8081 : W 364 32768 2 = true := W_cons 364 2467 32768 2 rfl rfl w8080 w8079
theorem w8083 : W 363 32768 2 = true := W_cons 363 2459 32768 2 rfl rfl w8082 w8081
theorem w8085 : W 362 32768 2 = true := W_cons 362 2447 32768 2 rfl rfl w8084 w8083
theorem w8087 : W 361 32768 2 = true := W_cons 361 2441 32768 2 rfl rfl w8086 w8085
theorem w8089 : W 360 32768 2 = true := W_cons 360 2437 32768 2 rfl rfl w8088 w8087
theorem w8091 : W 359 32768 2 = true := W_cons 359 2423 32768 2 rfl rfl w8090 w8089
theorem w8093 : W 358 32768 2 = true := W_cons 358 2417 32768 2 rfl rfl w8092 w8091
theorem w8095 : W 357 32768 2 = true := W_cons 357 2411 32768 2 rfl rfl w8094 w8093
theorem w8097 : W 356 32768 2 = true := W_cons 356 2399 32768 2 rfl rfl w8096 w8095
theorem w8099 : W 355 32768 2 = true := W_cons 355 2393 32768 2 rfl rfl w8098 w8097
theorem w8101 : W 354 32768 2 = true := W_cons 354 2389 32768 2 rfl rfl w8100 w8099
theorem w8103 : W 353 32768 2 = true := W_cons 353 2383 32768 2 rfl rfl w8102 w8101
theorem w8105 : W 352 32768 2 = true := W_cons 352 2381 32768 2 rfl rfl w8104 w8103
theorem w8107 : W 351 32768 2 = true := W_cons 351 2377 32768 2 rfl rfl w8106 w8105
theorem w8109 : W 350 32768 2 = true := W_cons 350 2371 32768 2 rfl rfl w8108 w8107
theorem w8111 : W 349 32768 2 = true := W_cons 349 2357 32768 2 rfl rfl w8110 w8109
theorem w8113 : W 348 32768 2 = true := W_cons 348 2351 32768 2 rfl rfl w8112 w8111
theorem w8115 : W 347 32768 2 = true := W_cons 347 2347 32768 2 rfl rfl w8114 w8113
theorem w8117 : W 346 32768 2 = true := W_cons 346 2341 32768 2 rfl rfl w8116 w8115
theorem w8119 : W 345 32768 2 = true := W_cons 345 2339 32768 2 rfl rfl w8118 w8117
theorem w8121 : W 344 32768 2 = true := W_cons 344 2333 32768 2 rfl rfl w8120 w8119
theorem w8123 : W 343 32768 2 = true := W_cons 343 2311 32768 2 rfl rfl w8122 w8121
theorem w8125 : W 342 32768 2 = true := W_cons 342 2309 32768 2 rfl rfl w8124 w8123
theorem w8127 : W 341 32768 2 = true := W_cons 341 2297 32768 2 rfl rfl w8126 w8125
theorem w8129 : W 340 32768 2 = true := W_cons 340 2293 32768 2 rfl rfl w8128 w8127
theorem w8131 : W 339 32768 2 = true := W_cons 339 2287 32768 2 rfl rfl w8130 w8129
theorem w8133 : W 338 32768 2 = true := W_cons 338 2281 32768 2 rfl rfl w8132 w8131
theorem w8135 : W 337 32768 2 = true := W_cons 337 2273 32768 2 rfl rfl w8134 w8133
theorem w8137 : W 336 32768 2 = true := W_cons 336 2269 32768 2 rfl rfl w8136 w8135
theorem w8139 : W 335 32768 2 = true := W_cons 335 2267 32768 2 rfl rfl w8138 w8137
theorem w8141 : W 334 32768 2 = true := W_cons 334 2251 32768 2 rfl rfl w8140 w8139
theorem w8143 : W 333 32768 2 = true := W_cons 333 2243 32768 2 rfl rfl w8142 w8141
theorem w8145 : W 332 32768 2 = true := W_cons 332 2239 32768 2 rfl rfl w8144 w8143
theorem w8147 : W 331 32768 2 = true := W_cons 331 2237 32768 2 rfl rfl w8146 w8145
theorem w8149 : W 330 32768 2 = true := W_cons 330 2221 32768 2 rfl rfl w8148 w8147
theorem w8151 : W 329 32768 2 = true := W_cons 329 2213 32768 2 rfl rfl w8150 w8149
theorem w8153 : W 328 32768 2 = true := W_cons 328 2207 32768 2 rfl rfl w8152 w8151
theorem w8155 : W 327 32768 2 = true := W_cons 327 2203 32768 2 rfl rfl w8154 w8153
theorem w8157 : W 326 32768 2 = true := W_cons 326 2179 32768 2 rfl rfl w8156 w8155
theorem w8159 : W 325 32768 2 = true := W_cons 325 2161 32768 2 rfl rfl w8158 w8157
theorem w8161 : W 324 32768 2 = true := W_cons 324 2153 32768 2 rfl rfl w8160 w8159
theorem w8163 : W 323 32768 2 = true := W_cons 323 2143 32768 2 rfl rfl w8162 w8161
theorem w8165 : W 322 32768 2 = true := W_cons 322 2141 32768 2 rfl rfl w8164 w8163
theorem w8167 : W 321 32768 2 = true := W_cons 321 2137 32768 2 rfl rfl w8166 w8165
theorem w8169 : W 320 32768 2 = true := W_cons 320 2131 32768 2 rfl rfl w8168 w8167
theorem w8171 : W 319 32768 2 = true := W_cons 319 2129 32768 2 rfl rfl w8170 w8169
theorem w8173 : W 318 32768 2 = true := W_cons 318 2113 32768 2 rfl rfl w8172 w8171
theorem w8175 : W 317 32768 2 = true := W_cons 317 2111 32768 2 rfl rfl w8174 w8173
theorem w8177 : W 316 32768 2 = true := W_cons 316 2099 32768 2 rfl rfl w8176 w8175
theorem w8179 : W 315 32768 2 = true := W_cons 315 2089 32768 2 rfl rfl w8178 w8177
theorem w8181 : W 314 32768 2 = true := W_cons 314 2087 32768 2 rfl rfl w8180 w8179
theorem w8183 : W 313 32768 2 = true := W_cons 313 2083 32768 2 rfl rfl w8182 w8181
theorem w8185 : W 312 32768 2 = true := W_cons 312 2081 32768 2 rfl rfl w8184 w8183
theorem w8187 : W 311 32768 2 = true := W_cons 311 2069 32768 2 rfl rfl w8186 w8185
theorem w8189 : W 310 32768 2 = true := W_cons 310 2063 32768 2 rfl rfl w8188 w8187
theorem w8191 : W 309 32768 2 = true := W_cons 309 2053 32768 2 rfl rfl w8190 w8189
theorem w8193 : W 308 32768 2 = true := W_cons 308 2039 32768 2 rfl rfl w8192 w8191
theorem w8195 : W 307 32768 2 = true := W_cons 307 2029 32768 2 rfl rfl w8194 w8193
theorem w8197 : W 306 32768 2 = true := W_cons 306 2027 32768 2 rfl rfl w8196 w8195
theorem w8199 : W 305 32768 2 = true := W_cons 305 2017 32768 2 rfl rfl w8198 w8197
theorem w8201 : W 304 32768 2 = true := W_cons 304 2011 32768 2 rfl rfl w8200 w8199
theorem w8203 : W 303 32768 2 = true := W_cons 303 2003 32768 2 rfl rfl w8202 w8201
theorem w8205 : W 302 32768 2 = true := W_cons 302 1999 32768 2 rfl rfl w8204 w8203
theorem w8207 : W 301 32768 2 = true := W_cons 301 1997 32768 2 rfl rfl w8206 w8205
theorem w8209 : W 300 32768 2 = true := W_cons 300 1993 32768 2 rfl rfl w8208 w8207
theorem w8211 : W 299 32768 2 = true := W_cons 299 1987 32768 2 rfl rfl w8210 w8209
theorem w8213 : W 298 32768 2 = true := W_cons 298 1979 32768 2 rfl rfl w8212 w8211
theorem w8215 : W 297 32768 2 = true := W_cons 297 1973 32768 2 rfl rfl w8214 w8213
theorem w8217 : W 296 32768 2 = true := W_cons 296 1951 32768 2 rfl rfl w8216 w8215
theorem w8219 : W 295 32768 2 = true := W_cons 295 1949 32768 2 rfl rfl w8218 w8217
theorem w8221 : W 294 32768 2 = true := W_cons 294 1933 32768 2 rfl rfl w8220 w8219
theorem w8223 : W 293 32768 2 = true := W_cons 293 1931 32768 2 rfl rfl w8222 w8221
theorem w8225 : W 292 32768 2 = true := W_cons 292 1913 32768 2 rfl rfl w8224 w8223
theorem w8227 : W 291 32768 2 = true := W_cons 291 1907 32768 2 rfl rfl w8226 w8225
theorem w8229 : W 290 32768 2 = true := W_cons 290 1901 32768 2 rfl rfl w8228 w8227
theorem w8231 : W 289 32768 2 = true := W_cons 289 1889 32768 2 rfl rfl w8230 w8229
theorem w8233 : W 288 32768 2 = true := W_cons 288 1879 32768 2 rfl rfl w8232 w8231
theorem w8235 : W 287 32768 2 = true := W_cons 287 1877 32768 2 rfl rfl w8234 w8233
theorem w8237 : W 286 32768 2 = true := W_cons 286 1873 32768 2 rfl rfl w8236 w8235
theorem w8239 : W 285 32768 2 = true := W_cons 285 1871 32768 2 rfl rfl w8238 w8237
theorem w8241 : W 284 32768 2 = true := W_cons 284 1867 32768 2 rfl rfl w8240 w8239
theorem w8243 : W 283 32768 2 = true := W_cons 283 1861 32768 2 rfl rfl w8242 w8241
theorem w8245 : W 282 32768 2 = true := W_cons 282 1847 32768 2 rfl rfl w8244 w8243
theorem w8247 : W 281 32768 2 = true := W_cons 281 1831 32768 2 rfl rfl w8246 w8245
theorem w8249 : W 280 32768 2 = true := W_cons 280 1823 32768 2 rfl rfl w8248 w8247
theorem w8251 : W 279 32768 2 = true := W_cons 279 1811 32768 2 rfl rfl w8250 w8249
theorem w8253 : W 278 32768 2 = true := W_cons 278 1801 32768 2 rfl rfl w8252 w8251
theorem w8255 : W 277 32768 2 = true := W_cons 277 1789 32768 2 rfl rfl w8254 w8253
theorem w8257 : W 276 32768 2 = true := W_cons 276 1787 32768 2 rfl rfl w8256 w8255
theorem w8259 : W 275 32768 2 = true := W_cons 275 1783 32768 2 rfl rfl w8258 w8257
theorem w8261 : W 274 32768 2 = true := W_cons 274 1777 32768 2 rfl rfl w8260 w8259
theorem w8263 : W 273 32768 2 = true := W_cons 273 1759 32768 2 rfl rfl w8262 w8261
theorem w8265 : W 272 32768 2 = true := W_cons 272 1753 32768 2 rfl rfl w8264 w8263
theorem w8267 : W 271 32768 2 = true := W_cons 271 1747 32768 2 rfl rfl w8266 w8265
theorem w8269 : W 270 32768 2 = true := W_cons 270 1741 32768 2 rfl rfl w8268 w8267
theorem w8271 : W 269 32768 2 = true := W_cons 269 1733 32768 2 rfl rfl w8270 w8269
theorem w8273 : W 268 32768 2 = true := W_cons 268 1723 32768 2 rfl rfl w8272 w8271
theorem w8275 : W 267 32768 2 = true := W_cons 267 1721 32768 2 rfl rfl w8274 w8273
theorem w8277 : W 266 32768 2 = true := W_cons 266 1709 32768 2 rfl rfl w8276 w8275
theorem w8279 : W 265 32768 2 = true := W_cons 265 1699 32768 2 rfl rfl w8278 w8277
theorem w8281 : W 264 32768 2 = true := W_cons 264 1697 32768 2 rfl rfl w8280 w8279
theorem w8283 : W 263 32768 2 = true := W_cons 263 1693 32768 2 rfl rfl w8282 w8281
theorem w8285 : W 262 32768 2 = true := W_cons 262 1669 32768 2 rfl rfl w8284 w8283
theorem w8287 : W 261 32768 2 = true := W_cons 261 1667 32768 2 rfl rfl w8286 w8285
theorem w8289 : W 260 32768 2 = true := W_cons 260 1663 32768 2 rfl rfl w8288 w8287
theorem w8291 : W 259 32768 2 = true := W_cons 259 1657 32768 2 rfl rfl w8290 w8289
theorem w8293 : W 258 32768 2 = true := W_cons 258 1637 32768 2 rfl rfl w8292 w8291
theorem w8295 : W 257 32768 2 = true := W_cons 257 1627 32768 2 rfl rfl w8294 w8293
theorem w8297 : W 256 32768 2 = true := W_cons 256 1621 32768 2 rfl rfl w8296 w8295
theorem w8299 : W 255 32768 2 = true := W_cons 255 1619 32768 2 rfl rfl w8298 w8297
theorem w8301 : W 254 32768 2 = true := W_cons 254 1613 32768 2 rfl rfl w8300 w8299
theorem w8303 : W 253 32768 2 = true := W_cons 253 1609 32768 2 rfl rfl w8302 w8301
theorem w8305 : W 252 32768 2 = true := W_cons 252 1607 32768 2 rfl rfl w8304 w8303
theorem w8307 : W 251 32768 2 = true := W_cons 251 1601 32768 2 rfl rfl w8306 w8305
theorem w8309 : W 250 32768 2 = true := W_cons 250 1597 32768 2 rfl rfl w8308 w8307
theorem w8311 : W 249 32768 2 = true := W_cons 249 1583 32768 2 rfl rfl w8310 w8309
theorem w8313 : W 248 32768 2 = true := W_cons 248 1579 32768 2 rfl rfl w8312 w8311
theorem w8315 : W 247 32768 2 = true := W_cons 247 1571 32768 2 rfl rfl w8314 w8313
theorem w8317 : W 246 32768 2 = true := W_cons 246 1567 32768 2 rfl rfl w8316 w8315
theorem w8319 : W 245 32768 2 = true := W_cons 245 1559 32768 2 rfl rfl w8318 w8317
theorem w8321 : W 244 32768 2 = true := W_cons 244 1553 32768 2 rfl rfl w8320 w8319
theorem w8323 : W 243 32768 2 = true := W_cons 243 1549 32768 2 rfl rfl w8322 w8321
theorem w8325 : W 242 32768 2 = true := W_cons 242 1543 32768 2 rfl rfl w8324 w8323
theorem w8327 : W 241 32768 2 = true := W_cons 241 1531 32768 2 rfl rfl w8326 w8325
theorem w8329 : W 240 32768 2 = true := W_cons 240 1523 32768 2 rfl rfl w8328 w8327
theorem w8331 : W 239 32768 2 = true := W_cons 239 1511 32768 2 rfl rfl w8330 w8329
theorem w8333 : W 238 32768 2 = true := W_cons 238 1499 32768 2 rfl rfl w8332 w8331
theorem w8335 : W 237 32768 2 = true := W_cons 237 1493 32768 2 rfl rfl w8334 w8333
theorem w8337 : W 236 32768 2 = true := W_cons 236 1489 32768 2 rfl rfl w8336 w8335
theorem w8339 : W 235 32768 2 = true := W_cons 235 1487 32768 2 rfl rfl w8338 w8337
theorem w8341 : W 234 32768 2 = true := W_cons 234 1483 32768 2 rfl rfl w8340 w8339
theorem w8343 : W 233 32768 2 = true := W_cons 233 1481 32768 2 rfl rfl w8342 w8341
theorem w8345 : W 232 32768 2 = true := W_cons 232 1471 32768 2 rfl rfl w8344 w8343
theorem w8347 : W 231 32768 2 = true := W_cons 231 1459 32768 2 rfl rfl w8346 w8345
theorem w8349 : W 230 32768 2 = true := W_cons 230 1453 32768 2 rfl rfl w8348 w8347
theorem w8351 : W 229 32768 2 = true := W_cons 229 1451 32768 2 rfl rfl w8350 w8349
theorem w8353 : W 228 32768 2 = true := W_cons 228 1447 32768 2 rfl rfl w8352 w8351
theorem w8355 : W 227 32768 2 = true := W_cons 227 1439 32768 2 rfl rfl w8354 w8353
theorem w8357 : W 226 32768 2 = true := W_cons 226 1433 32768 2 rfl rfl w8356 w8355
theorem w8359 : W 225 32768 2 = true := W_cons 225 1429 32768 2 rfl rfl w8358 w8357
theorem w8361 : W 224 32768 2 = true := W_cons 224 1427 32768 2 rfl rfl w8360 w8359
theorem w8363 : W 223 32768 2 = true := W_cons 223 1423 32768 2 rfl rfl w8362 w8361
theorem w8365 : W 222 32768 2 = true := W_cons 222 1409 32768 2 rfl rfl w8364 w8363
theorem w8367 : W 221 32768 2 = true := W_cons 221 1399 32768 2 rfl rfl w8366 w8365
theorem w8369 : W 220 32768 2 = true := W_cons 220 1381 32768 2 rfl rfl w8368 w8367
theorem w8371 : W 219 32768 2 = true := W_cons 219 1373 32768 2 rfl rfl w8370 w8369
theorem w8373 : W 218 32768 2 = true := W_cons 218 1367 32768 2 rfl rfl w8372 w8371
theorem w8375 : W 217 32768 2 = true := W_cons 217 1361 32768 2 rfl rfl w8374 w8373
theorem w8377 : W 216 32768 2 = true := W_cons 216 1327 32768 2 rfl rfl w8376 w8375
theorem w8379 : W 215 32768 2 = true := W_cons 215 1321 32768 2 rfl rfl w8378 w8377
theorem w8381 : W 214 32768 2 = true := W_cons 214 1319 32768 2 rfl rfl w8380 w8379
theorem w8383 : W 213 32768 2 = true := W_cons 213 1307 32768 2 rfl rfl w8382 w8381
theorem w8385 : W 212 32768 2 = true := W_cons 212 1303 32768 2 rfl rfl w8384 w8383
theorem w8387 : W 211 32768 2 = true := W_cons 211 1301 32768 2 rfl rfl w8386 w8385
theorem w8389 : W 210 32768 2 = true := W_cons 210 1297 32768 2 rfl rfl w8388 w8387
theorem w8391 : W 209 32768 2 = true := W_cons 209 1291 32768 2 rfl rfl w8390 w8389
theorem w8393 : W 208 32768 2 = true := W_cons 208 1289 32768 2 rfl rfl w8392 w8391
theorem w8395 : W 207 32768 2 = true := W_cons 207 1283 32768 2 rfl rfl w8394 w8393
theorem w8397 : W 206 32768 2 = true := W_cons 206 1279 32768 2 rfl rfl w8396 w8395
theorem w8399 : W 205 32768 2 = true := W_cons 205 1277 32768 2 rfl rfl w8398 w8397
theorem w8401 : W 204 32768 2 = true := W_cons 204 1259 32768 2 rfl rfl w8400 w8399
theorem w8403 : W 203 32768 2 = true := W_cons 203 1249 32768 2 rfl rfl w8402 w8401
theorem w8405 : W 202 32768 2 = true := W_cons 202 1237 32768 2 rfl rfl w8404 w8403
theorem w8407 : W 201 32768 2 = true := W_cons 201 1231 32768 2 rfl rfl w8406 w8405
theorem w8409 : W 200 32768 2 = true := W_cons 200 1229 32768 2 rfl rfl w8408 w8407
theorem w8411 : W 199 32768 2 = true := W_cons 199 1223 32768 2 rfl rfl w8410 w8409
theorem w8413 : W 198 32768 2 = true := W_cons 198 1217 32768 2 rfl rfl w8412 w8411
theorem w8415 : W 197 32768 2 = true := W_cons 197 1213 32768 2 rfl rfl w8414 w8413
theorem w8417 : W 196 32768 2 = true := W_cons 196 1201 32768 2 rfl rfl w8416 w8415
theorem w8419 : W 195 32768 2 = true := W_cons 195 1193 32768 2 rfl rfl w8418 w8417
theorem w8421 : W 194 32768 2 = true := W_cons 194 1187 32768 2 rfl rfl w8420 w8419
theorem w8423 : W 193 32768 2 = true := W_cons 193 1181 32768 2 rfl rfl w8422 w8421
theorem w8425 : W 192 32768 2 = true := W_cons 192 1171 32768 2 rfl rfl w8424 w8423
theorem w8427 : W 191 32768 2 = true := W_cons 191 1163 32768 2 rfl rfl w8426 w8425
theorem w8429 : W 190 32768 2 = true := W_cons 190 1153 32768 2 rfl rfl w8428 w8427
theorem w8431 : W 189 32768 2 = true := W_cons 189 1151 32768 2 rfl rfl w8430 w8429
theorem w8433 : W 188 32768 2 = true := W_cons 188 1129 32768 2 rfl rfl w8432 w8431
theorem w8435 : W 187 32768 2 = true := W_cons 187 1123 32768 2 rfl rfl w8434 w8433
theorem w8437 : W 186 32768 2 = true := W_cons 186 1117 32768 2 rfl rfl w8436 w8435
theorem w8439 : W 185 32768 2 = true := W_cons 185 1109 32768 2 rfl rfl w8438 w8437
theorem w8441 : W 184 32768 2 = true := W_cons 184 1103 32768 2 rfl rfl w8440 w8439
theorem w8443 : W 183 32768 2 = true := W_cons 183 1097 32768 2 rfl rfl w8442 w8441
theorem w8445 : W 182 32768 2 = true := W_cons 182 1093 32768 2 rfl rfl w8444 w8443
theorem w8447 : W 181 32768 2 = true := W_cons 181 1091 32768 2 rfl rfl w8446 w8445
theorem w8449 : W 180 32768 2 = true := W_cons 180 1087 32768 2 rfl rfl w8448 w8447
theorem w8451 : W 179 32768 2 = true := W_cons 179 1069 32768 2 rfl rfl w8450 w8449
theorem w8453 : W 178 32768 2 = true := W_cons 178 1063 32768 2 rfl rfl w8452 w8451
theorem w8455 : W 177 32768 2 = true := W_cons 177 1061 32768 2 rfl rfl w8454 w8453
theorem w8457 : W 176 32768 2 = true := W_cons 176 1051 32768 2 rfl rfl w8456 w8455
theorem w8459 : W 175 32768 2 = true := W_cons 175 1049 32768 2 rfl rfl w8458 w8457
theorem w8461 : W 174 32768 2 = true := W_cons 174 1039 32768 2 rfl rfl w8460 w8459
theorem w8463 : W 173 32768 2 = true := W_cons 173 1033 32768 2 rfl rfl w8462 w8461
theorem w8465 : W 172 32768 2 = true := W_cons 172 1031 32768 2 rfl rfl w8464 w8463
theorem w8467 : W 171 32768 2 = true := W_cons 171 1021 32768 2 rfl rfl w8466 w8465
theorem w8469 : W 170 32768 2 = true := W_cons 170 1019 32768 2 rfl rfl w8468 w8467
theorem w8471 : W 169 32768 2 = true := W_cons 169 1013 32768 2 rfl rfl w8470 w8469
theorem w8473 : W 168 32768 2 = true := W_cons 168 1009 32768 2 rfl rfl w8472 w8471
theorem w8475 : W 167 32768 2 = true := W_cons 167 997 32768 2 rfl rfl w8474 w8473
theorem w8477 : W 166 32768 2 = true := W_cons 166 991 32768 2 rfl rfl w8476 w8475
theorem w8479 : W 165 32768 2 = true := W_cons 165 983 32768 2 rfl rfl w8478 w8477
theorem w8481 : W 164 32768 2 = true := W_cons 164 977 32768 2 rfl rfl w8480 w8479
theorem w8483 : W 163 32768 2 = true := W_cons 163 971 32768 2 rfl rfl w8482 w8481
theorem w8485 : W 162 32768 2 = true := W_cons 162 967 32768 2 rfl rfl w8484 w8483
theorem w8487 : W 161 32768 2 = true := W_cons 161 953 32768 2 rfl rfl w8486 w8485
theorem w8489 : W 160 32768 2 = true := W_cons 160 947 32768 2 rfl rfl w8488 w8487
theorem w8491 : W 159 32768 2 = true := W_cons 159 941 32768 2 rfl rfl w8490 w8489
theorem w8493 : W 158 32768 2 = true := W_cons 158 937 32768 2 rfl rfl w8492 w8491
theorem w8495 : W 157 32768 2 = true := W_cons 157 929 32768 2 rfl rfl w8494 w8493
theorem w8497 : W 156 32768 2 = true := W_cons 156 919 32768 2 rfl rfl w8496 w8495
theorem w8499 : W 155 32768 2 = true := W_cons 155 911 32768 2 rfl rfl w8498 w8497
theorem w8501 : W 154 32768 2 = true := W_cons 154 907 32768 2 rfl rfl w8500 w8499
theorem w8503 : W 153 32768 2 = true := W_cons 153 887 32768 2 rfl rfl w8502 w8501
theorem w8505 : W 152 32768 2 = true := W_cons 152 883 32768 2 rfl rfl w8504 w8503
theorem w8507 : W 151 32768 2 = true := W_cons 151 881 32768 2 rfl rfl w8506 w8505
theorem w8509 : W 150 32768 2 = true := W_cons 150 877 32768 2 rfl rfl w8508 w8507
theorem w8511 : W 149 32768 2 = true := W_cons 149 863 32768 2 rfl rfl w8510 w8509
theorem w8513 : W 148 32768 2 = true := W_cons 148 859 32768 2 rfl rfl w8512 w8511
theorem w8515 : W 147 32768 2 = true := W_cons 147 857 32768 2 rfl rfl w8514 w8513
theorem w8517 : W 146 32768 2 = true := W_cons 146 853 32768 2 rfl rfl w8516 w8515
theorem w8519 : W 145 32768 2 = true := W_cons 145 839 32768 2 rfl rfl w8518 w8517
theorem w8521 : W 144 32768 2 = true := W_cons 144 829 32768 2 rfl rfl w8520 w8519
theorem w8523 : W 143 32768 2 = true := W_cons 143 827 32768 2 rfl rfl w8522 w8521
theorem w8525 : W 142 32768 2 = true := W_cons 142 823 32768 2 rfl rfl w8524 w8523
theorem w8527 : W 141 32768 2 = true := W_cons 141 821 32768 2 rfl rfl w8526 w8525
theorem w8529 : W 140 32768 2 = true := W_cons 140 811 32768 2 rfl rfl w8528 w8527
theorem w8531 : W 139 32768 2 = true := W_cons 139 809 32768 2 rfl rfl w8530 w8529
theorem w8533 : W 138 32768 2 = true := W_cons 138 797 32768 2 rfl rfl w8532 w8531
theorem w8535 : W 137 32768 2 = true := W_cons 137 787 32768 2 rfl rfl w8534 w8533
theorem w8537 : W 136 32768 2 = true := W_cons 136 773 32768 2 rfl rfl w8536 w8535
theorem w8539 : W 135 32768 2 = true := W_cons 135 769 32768 2 rfl rfl w8538 w8537
theorem w8541 : W 134 32768 2 = true := W_cons 134 761 32768 2 rfl rfl w8540 w8539
theorem w8543 : W 133 32768 2 = true := W_cons 133 757 32768 2 rfl rfl w8542 w8541
theorem w8545 : W 132 32768 2 = true := W_cons 132 751 32768 2 rfl rfl w8544 w8543
theorem w8547 : W 131 32768 2 = true := W_cons 131 743 32768 2 rfl rfl w8546 w8545
theorem w8549 : W 130 32768 2 = true := W_cons 130 739 32768 2 rfl rfl w8548 w8547
theorem w8551 : W 129 32768 2 = true := W_cons 129 733 32768 2 rfl rfl w8550 w8549
theorem w8553 : W 128 32768 2 = true := W_cons 128 727 32768 2 rfl rfl w8552 w8551
theorem w8555 : W 127 32768 2 = true := W_cons 127 719 32768 2 rfl rfl w8554 w8553
theorem w8557 : W 126 32768 2 = true := W_cons 126 709 32768 2 rfl rfl w8556 w8555
theorem w8559 : W 125 32768 2 = true := W_cons 125 701 32768 2 rfl rfl w8558 w8557
theorem w8561 : W 124 32768 2 = true := W_cons 124 691 32768 2 rfl rfl w8560 w8559
theorem w8563 : W 123 32768 2 = true := W_cons 123 683 32768 2 rfl rfl w8562 w8561
theorem w8565 : W 122 32768 2 = true := W_cons 122 677 32768 2 rfl rfl w8564 w8563
theorem w8567 : W 121 32768 2 = true := W_cons 121 673 32768 2 rfl rfl w8566 w8565
theorem w8569 : W 120 32768 2 = true := W_cons 120 661 32768 2 rfl rfl w8568 w8567
theorem w8571 : W 119 32768 2 = true := W_cons 119 659 32768 2 rfl rfl w8570 w8569
theorem w8573 : W 118 32768 2 = true := W_cons 118 653 32768 2 rfl rfl w8572 w8571
theorem w8575 : W 117 32768 2 = true := W_cons 117 647 32768 2 rfl rfl w8574 w8573
theorem w8577 : W 116 32768 2 = true := W_cons 116 643 32768 2 rfl rfl w8576 w8575
theorem w8579 : W 115 32768 2 = true := W_cons 115 641 32768 2 rfl rfl w8578 w8577
theorem w8581 : W 114 32768 2 = true := W_cons 114 631 32768 2 rfl rfl w8580 w8579
theorem w8583 : W 113 32768 2 = true := W_cons 113 619 32768 2 rfl rfl w8582 w8581
theorem w8585 : W 112 32768 2 = true := W_cons 112 617 32768 2 rfl rfl w8584 w8583
theorem w8587 : W 111 32768 2 = true := W_cons 111 613 32768 2 rfl rfl w8586 w8585
theorem w8589 : W 110 32768 2 = true := W_cons 110 607 32768 2 rfl rfl w8588 w8587
theorem w8591 : W 109 32768 2 = true := W_cons 109 601 32768 2 rfl rfl w8590 w8589
theorem w8593 : W 108 32768 2 = true := W_cons 108 599 32768 2 rfl rfl w8592 w8591
theorem w8595 : W 107 32768 2 = true := W_cons 107 593 32768 2 rfl rfl w8594 w8593
theorem w8597 : W 106 32768 2 = true := W_cons 106 587 32768 2 rfl rfl w8596 w8595
theorem w8599 : W 105 32768 2 = true := W_cons 105 577 32768 2 rfl rfl w8598 w8597
theorem w8601 : W 104 32768 2 = true := W_cons 104 571 32768 2 rfl rfl w8600 w8599
theorem w8603 : W 103 32768 2 = true := W_cons 103 569 32768 2 rfl rfl w8602 w8601
theorem w8605 : W 102 32768 2 = true := W_cons 102 563 32768 2 rfl rfl w8604 w8603
theorem w8607 : W 101 32768 2 = true := W_cons 101 557 32768 2 rfl rfl w8606 w8605
theorem w8609 : W 100 32768 2 = true := W_cons 100 547 32768 2 rfl rfl w8608 w8607
theorem w8611 : W 99 32768 2 = true := W_cons 99 541 32768 2 rfl rfl w8610 w8609
theorem w8613 : W 98 32768 2 = true := W_cons 98 523 32768 2 rfl rfl w8612 w8611
theorem w8615 : W 97 32768 2 = true := W_cons 97 521 32768 2 rfl rfl w8614 w8613
theorem w8617 : W 96 32768 2 = true := W_cons 96 509 32768 2 rfl rfl w8616 w8615
theorem w8619 : W 95 32768 2 = true := W_cons 95 503 32768 2 rfl rfl w8618 w8617
theorem w8621 : W 94 32768 2 = true := W_cons 94 499 32768 2 rfl rfl w8620 w8619
theorem w8623 : W 93 32768 2 = true := W_cons 93 491 32768 2 rfl rfl w8622 w8621
theorem w8625 : W 92 32768 2 = true := W_cons 92 487 32768 2 rfl rfl w8624 w8623
theorem w8627 : W 91 32768 2 = true := W_cons 91 479 32768 2 rfl rfl w8626 w8625
theorem w8629 : W 90 32768 2 = true := W_cons 90 467 32768 2 rfl rfl w8628 w8627
theorem w8631 : W 89 32768 2 = true := W_cons 89 463 32768 2 rfl rfl w8630 w8629
theorem w8633 : W 88 32768 2 = true := W_cons 88 461 32768 2 rfl rfl w8632 w8631
theorem w8635 : W 87 32768 2 = true := W_cons 87 457 32768 2 rfl rfl w8634 w8633
theorem w8637 : W 86 32768 2 = true := W_cons 86 449 32768 2 rfl rfl w8636 w8635
theorem w8639 : W 85 32768 2 = true := W_cons 85 443 32768 2 rfl rfl w8638 w8637
theorem w8641 : W 84 32768 2 = true := W_cons 84 439 32768 2 rfl rfl w8640 w8639
theorem w8643 : W 83 32768 2 = true := W_cons 83 433 32768 2 rfl rfl w8642 w8641
theorem w8645 : W 82 32768 2 = true := W_cons 82 431 32768 2 rfl rfl w8644 w8643
theorem w8647 : W 81 32768 2 = true := W_cons 81 421 32768 2 rfl rfl w8646 w8645
theorem w8649 : W 80 32768 2 = true := W_cons 80 419 32768 2 rfl rfl w8648 w8647
theorem w8651 : W 79 32768 2 = true := W_cons 79 409 32768 2 rfl rfl w8650 w8649
theorem w8653 : W 78 32768 2 = true := W_cons 78 401 32768 2 rfl rfl w8652 w8651
theorem w8655 : W 77 32768 2 = true := W_cons 77 397 32768 2 rfl rfl w8654 w8653
theorem w8657 : W 76 32768 2 = true := W_cons 76 389 32768 2 rfl rfl w8656 w8655
theorem w8659 : W 75 32768 2 = true := W_cons 75 383 32768 2 rfl rfl w8658 w8657
theorem w8661 : W 74 32768 2 = true := W_cons 74 379 32768 2 rfl rfl w8660 w8659
theorem w8663 : W 73 32768 2 = true := W_cons 73 373 32768 2 rfl rfl w8662 w8661
theorem w8665 : W 72 32768 2 = true := W_cons 72 367 32768 2 rfl rfl w8664 w8663
theorem w8667 : W 71 32768 2 = true := W_cons 71 359 32768 2 rfl rfl w8666 w8665
theorem w8669 : W 70 32768 2 = true := W_cons 70 353 32768 2 rfl rfl w8668 w8667
theorem w8671 : W 69 32768 2 = true := W_cons 69 349 32768 2 rfl rfl w8670 w8669
theorem w8673 : W 68 32768 2 = true := W_cons 68 347 32768 2 rfl rfl w8672 w8671
theorem w8675 : W 67 32768 2 = true := W_cons 67 337 32768 2 rfl rfl w8674 w8673
theorem w8677 : W 66 32768 2 = true := W_cons 66 331 32768 2 rfl rfl w8676 w8675
theorem w8679 : W 65 32768 2 = true := W_cons 65 317 32768 2 rfl rfl w8678 w8677
theorem w8681 : W 64 32768 2 = true := W_cons 64 313 32768 2 rfl rfl w8680 w8679
theorem w8683 : W 63 32768 2 = true := W_cons 63 311 32768 2 rfl rfl w8682 w8681
theorem w8685 : W 62 32768 2 = true := W_cons 62 307 32768 2 rfl rfl w8684 w8683
theorem w8687 : W 61 32768 2 = true := W_cons 61 293 32768 2 rfl rfl w8686 w8685
theorem w8689 : W 60 32768 2 = true := W_cons 60 283 32768 2 rfl rfl w8688 w8687
theorem w8691 : W 59 32768 2 = true := W_cons 59 281 32768 2 rfl rfl w8690 w8689
theorem w8693 : W 58 32768 2 = true := W_cons 58 277 32768 2 rfl rfl w8692 w8691
theorem w8695 : W 57 32768 2 = true := W_cons 57 271 32768 2 rfl rfl w8694 w8693
theorem w8697 : W 56 32768 2 = true := W_cons 56 269 32768 2 rfl rfl w8696 w8695
theorem w8699 : W 55 32768 2 = true := W_cons 55 263 32768 2 rfl rfl w8698 w8697
theorem w8701 : W 54 32768 2 = true := W_cons 54 257 32768 2 rfl rfl w8700 w8699
theorem w8703 : W 53 32768 2 = true := W_cons 53 251 32768 2 rfl rfl w8702 w8701
theorem w8705 : W 52 32768 2 = true := W_cons 52 241 32768 2 rfl rfl w8704 w8703
theorem w8707 : W 51 32768 2 = true := W_cons 51 239 32768 2 rfl rfl w8706 w8705
theorem w8709 : W 50 32768 2 = true := W_cons 50 233 32768 2 rfl rfl w8708 w8707
theorem w8711 : W 49 32768 2 = true := W_cons 49 229 32768 2 rfl rfl w8710 w8709
theorem w8713 : W 48 32768 2 = true := W_cons 48 227 32768 2 rfl rfl w8712 w8711
theorem w8715 : W 47 32768 2 = true := W_cons 47 223 32768 2 rfl rfl w8714 w8713
theorem w8717 : W 46 32768 2 = true := W_cons 46 211 32768 2 rfl rfl w8716 w8715
theorem w8719 : W 45 32768 2 = true := W_cons 45 199 32768 2 rfl rfl w8718 w8717
theorem w8721 : W 44 32768 2 = true := W_cons 44 197 32768 2 rfl rfl w8720 w8719
theorem w8723 : W 43 32768 2 = true := W_cons 43 193 32768 2 rfl rfl w8722 w8721
theorem w8725 : W 42 32768 2 = true := W_cons 42 191 32768 2 rfl rfl w8724 w8723
theorem w8727 : W 41 32768 2 = true := W_cons 41 181 32768 2 rfl rfl w8726 w8725
theorem w8729 : W 40 32768 2 = true := W_cons 40 179 32768 2 rfl rfl w8728 w8727
theorem w8731 : W 39 32768 2 = true := W_cons 39 173 32768 2 rfl rfl w8730 w8729
theorem w8733 : W 38 32768 2 = true := W_cons 38 167 32768 2 rfl rfl w8732 w8731
theorem w8735 : W 37 32768 2 = true := W_cons 37 163 32768 2 rfl rfl w8734 w8733
theorem w8737 : W 36 32768 2 = true := W_cons 36 157 32768 2 rfl rfl w8736 w8735
theorem w8739 : W 35 32768 2 = true := W_cons 35 151 32768 2 rfl rfl w8738 w8737
theorem w8741 : W 34 32768 2 = true := W_cons 34 149 32768 2 rfl rfl w8740 w8739
theorem w8743 : W 33 32768 2 = true := W_cons 33 139 32768 2 rfl rfl w8742 w8741
theorem w8745 : W 32 32768 2 = true := W_cons 32 137 32768 2 rfl rfl w8744 w8743
theorem w8747 : W 31 32768 2 = true := W_cons 31 131 32768 2 rfl rfl w8746 w8745
theorem w8749 : W 30 32768 2 = true := W_cons 30 127 32768 2 rfl rfl w8748 w8747
theorem w8751 : W 29 32768 2 = true := W_cons 29 113 32768 2 rfl rfl w8750 w8749
theorem w8753 : W 28 32768 2 = true := W_cons 28 109 32768 2 rfl rfl w8752 w8751
theorem w8755 : W 27 32768 2 = true := W_cons 27 107 32768 2 rfl rfl w8754 w8753
theorem w8757 : W 26 32768 2 = true := W_cons 26 103 32768 2 rfl rfl w8756 w8755
theorem w8759 : W 25 32768 2 = true := W_cons 25 101 32768 2 rfl rfl w8758 w8757
theorem w8761 : W 24 32768 2 = true := W_cons 24 97 32768 2 rfl rfl w8760 w8759
theorem w8763 : W 23 32768 2 = true := W_cons 23 89 32768 2 rfl rfl w8762 w8761
theorem w8765 : W 22 32768 2 = true := W_cons 22 83 32768 2 rfl rfl w8764 w8763
theorem w8767 : W 21 32768 2 = true := W_cons 21 79 32768 2 rfl rfl w8766 w8765
theorem w8769 : W 20 32768 2 = true := W_cons 20 73 32768 2 rfl rfl w8768 w8767
theorem w8771 : W 19 32768 2 = true := W_cons 19 71 32768 2 rfl rfl w8770 w8769
theorem w8773 : W 18 32768 2 = true := W_cons 18 67 32768 2 rfl rfl w8772 w8771
theorem w8775 : W 17 32768 2 = true := W_cons 17 61 32768 2 rfl rfl w8774 w8773
theorem w8777 : W 16 32768 2 = true := W_cons 16 59 32768 2 rfl rfl w8776 w8775
theorem w8779 : W 15 32768 2 = true := W_cons 15 53 32768 2 rfl rfl w8778 w8777
theorem w8781 : W 14 32768 2 = true := W_cons 14 47 32768 2 rfl rfl w8780 w8779
theorem w8783 : W 13 32768 2 = true := W_cons 13 43 32768 2 rfl rfl w8782 w8781
theorem w8785 : W 12 32768 2 = true := W_cons 12 41 32768 2 rfl rfl w8784 w8783
theorem w8787 : W 11 32768 2 = true := W_cons 11 37 32768 2 rfl rfl w8786 w8785
theorem w8789 : W 10 32768 2 = true := W_cons 10 31 32768 2 rfl rfl w8788 w8787
theorem w8791 : W 9 32768 2 = true := W_cons 9 29 32768 2 rfl rfl w8790 w8789
theorem w8793 : W 8 32768 2 = true := W_cons 8 23 32768 2 rfl rfl w8792 w8791
theorem w8795 : W 7 32768 2 = true := W_cons 7 19 32768 2 rfl rfl w8794 w8793
theorem w8797 : W 6 32768 2 = true := W_cons 6 17 32768 2 rfl rfl w8796 w8795
theorem w8799 : W 5 32768 2 = true := W_cons 5 13 32768 2 rfl rfl w8798 w8797
theorem w8800 : W 4 32768 2 = true := W_cons 4 11 32768 2 rfl rfl w7950 w8799
theorem w8801 : W 3 32768 2 = true := W_cons 3 7 32768 2 rfl rfl w7945 w8800
theorem w8802 : W 2 32768 2 = true := W_cons 2 5 32768 2 rfl rfl w7936 w8801
theorem w8803 : W 1 32768 2 = true := W_cons 1 3 32768 2 rfl rfl w7911 w8802
theorem w8806 : PW 2 5 6 62 24576000 = true := PW_step 2 5 6 61 24576000 rfl w8804 w8805
theorem w8808 : PW 2 5 6 63 4915200 = true := PW_step 2 5 6 62 4915200 rfl w8807 w8806
theorem w8810 : PW 2 5 6 64 983040 = true := PW_step 2 5 6 63 983040 rfl w8809 w8808
theorem w8813 : W 11 196608 6 = true := W_cons 11 37 196608 6 rfl rfl w8811 w8812
theorem w8815 : W 10 196608 6 = true := W_cons 10 31 196608 6 rfl rfl w8814 w8813
theorem w8817 : W 9 196608 6 = true := W_cons 9 29 196608 6 rfl rfl w8816 w8815
theorem w8819 : W 8 196608 6 = true := W_cons 8 23 196608 6 rfl rfl w8818 w8817
theorem w8821 : W 7 196608 6 = true := W_cons 7 19 196608 6 rfl rfl w8820 w8819
theorem w8823 : W 6 196608 6 = true := W_cons 6 17 196608 6 rfl rfl w8822 w8821
theorem w8825 : W 5 196608 6 = true := W_cons 5 13 196608 6 rfl rfl w8824 w8823
theorem w8827 : W 4 196608 6 = true := W_cons 4 11 196608 6 rfl rfl w8826 w8825
theorem w8829 : W 3 196608 6 = true := W_cons 3 7 196608 6 rfl rfl w8828 w8827
theorem w8830 : W 2 196608 6 = true := W_cons 2 5 196608 6 rfl rfl w8810 w8829
theorem w8833 : PW 2 5 6 62 73728000 = true := PW_step 2 5 6 61 73728000 rfl w8831 w8832
theorem w8835 : PW 2 5 6 63 14745600 = true := PW_step 2 5 6 62 14745600 rfl w8834 w8833
theorem w8837 : PW 2 5 6 64 2949120 = true := PW_step 2 5 6 63 2949120 rfl w8836 w8835
theorem w8840 : W 7 589824 6 = true := W_cons 7 19 589824 6 rfl rfl w8838 w8839
theorem w8842 : W 6 589824 6 = true := W_cons 6 17 589824 6 rfl rfl w8841 w8840
theorem w8844 : W 5 589824 6 = true := W_cons 5 13 589824 6 rfl rfl w8843 w8842
theorem w8846 : W 4 589824 6 = true := W_cons 4 11 589824 6 rfl rfl w8845 w8844
theorem w8848 : W 3 589824 6 = true := W_cons 3 7 589824 6 rfl rfl w8847 w8846
theorem w8849 : W 2 589824 6 = true := W_cons 2 5 589824 6 rfl rfl w8837 w8848
theorem w8852 : PW 2 5 6 63 44236800 = true := PW_step 2 5 6 62 44236800 rfl w8850 w8851
theorem w8854 : PW 2 5 6 64 8847360 = true := PW_step 2 5 6 63 8847360 rfl w8853 w8852
theorem w8857 : W 5 1769472 6 = true := W_cons 5 13 1769472 6 rfl rfl w8855 w8856
theorem w8859 : W 4 1769472 6 = true := W_cons 4 11 1769472 6 rfl rfl w8858 w8857
theorem w8861 : W 3 1769472 6 = true := W_cons 3 7 1769472 6 rfl rfl w8860 w8859
theorem w8862 : W 2 1769472 6 = true := W_cons 2 5 1769472 6 rfl rfl w8854 w8861
theorem w8865 : PW 2 5 6 64 26542080 = true := PW_step 2 5 6 63 26542080 rfl w8863 w8864
theorem w8868 : W 5 5308416 6 = true := W_cons 5 13 5308416 6 rfl rfl w8866 w8867
theorem w8870 : W 4 5308416 6 = true := W_cons 4 11 5308416 6 rfl rfl w8869 w8868
theorem w8872 : W 3 5308416 6 = true := W_cons 3 7 5308416 6 rfl rfl w8871 w8870
theorem w8873 : W 2 5308416 6 = true := W_cons 2 5 5308416 6 rfl rfl w8865 w8872
theorem w8876 : W 4 15925248 6 = true := W_cons 4 11 15925248 6 rfl rfl w8874 w8875
theorem w8878 : W 3 15925248 6 = true := W_cons 3 7 15925248 6 rfl rfl w8877 w8876
theorem w8880 : W 2 15925248 6 = true := W_cons 2 5 15925248 6 rfl rfl w8879 w8878
theorem w8883 : W 3 47775744 6 = true := W_cons 3 7 47775744 6 rfl rfl w8881 w8882
theorem w8885 : W 2 47775744 6 = true := W_cons 2 5 47775744 6 rfl rfl w8884 w8883
theorem w8888 : W 4 143327232 6 = true := W_cons 4 11 143327232 6 rfl rfl w8886 w8887
theorem w8890 : W 3 143327232 6 = true := W_cons 3 7 143327232 6 rfl rfl w8889 w8888
theorem w8892 : W 2 143327232 6 = true := W_cons 2 5 143327232 6 rfl rfl w8891 w8890
theorem w8895 : W 9 429981696 6 = true := W_cons 9 29 429981696 6 rfl rfl w8893 w8894
theorem w8897 : W 8 429981696 6 = true := W_cons 8 23 429981696 6 rfl rfl w8896 w8895
theorem w8899 : W 7 429981696 6 = true := W_cons 7 19 429981696 6 rfl rfl w8898 w8897
theorem w8901 : W 6 429981696 6 = true := W_cons 6 17 429981696 6 rfl rfl w8900 w8899
theorem w8903 : W 5 429981696 6 = true := W_cons 5 13 429981696 6 rfl rfl w8902 w8901
theorem w8905 : W 4 429981696 6 = true := W_cons 4 11 429981696 6 rfl rfl w8904 w8903
theorem w8907 : W 3 429981696 6 = true := W_cons 3 7 429981696 6 rfl rfl w8906 w8905
theorem w8909 : W 2 429981696 6 = true := W_cons 2 5 429981696 6 rfl rfl w8908 w8907
theorem w8912 : PW 1 3 2 56 1289945088 = true := PW_step 1 3 2 55 1289945088 rfl w8910 w8911
theorem w8913 : PW 1 3 2 57 429981696 = true := PW_step 1 3 2 56 429981696 rfl w8909 w8912
theorem w8914 : PW 1 3 2 58 143327232 = true := PW_step 1 3 2 57 143327232 rfl w8892 w8913
theorem w8915 : PW 1 3 2 59 47775744 = true := PW_step 1 3 2 58 47775744 rfl w8885 w8914
theorem w8916 : PW 1 3 2 60 15925248 = true := PW_step 1 3 2 59 15925248 rfl w8880 w8915
theorem w8917 : PW 1 3 2 61 5308416 = true := PW_step 1 3 2 60 5308416 rfl w8873 w8916
theorem w8918 : PW 1 3 2 62 1769472 = true := PW_step 1 3 2 61 1769472 rfl w8862 w8917
theorem w8919 : PW 1 3 2 63 589824 = true := PW_step 1 3 2 62 589824 rfl w8849 w8918
theorem w8920 : PW 1 3 2 64 196608 = true := PW_step 1 3 2 63 196608 rfl w8830 w8919
theorem w8923 : W 4 327680 10 = true := W_cons 4 11 327680 10 rfl rfl w8921 w8922
theorem w8925 : W 3 327680 10 = true := W_cons 3 7 327680 10 rfl rfl w8924 w8923
theorem w8928 : W 4 1638400 10 = true := W_cons 4 11 1638400 10 rfl rfl w8926 w8927
theorem w8930 : W 3 1638400 10 = true := W_cons 3 7 1638400 10 rfl rfl w8929 w8928
theorem w8933 : W 3 8192000 10 = true := W_cons 3 7 8192000 10 rfl rfl w8931 w8932
theorem w8936 : PW 2 5 2 59 1024000000 = true := PW_step 2 5 2 58 1024000000 rfl w8934 w8935
theorem w8938 : PW 2 5 2 60 204800000 = true := PW_step 2 5 2 59 204800000 rfl w8937 w8936
theorem w8940 : PW 2 5 2 61 40960000 = true := PW_step 2 5 2 60 40960000 rfl w8939 w8938
theorem w8941 : PW 2 5 2 62 8192000 = true := PW_step 2 5 2 61 8192000 rfl w8933 w8940
theorem w8942 : PW 2 5 2 63 1638400 = true := PW_step 2 5 2 62 1638400 rfl w8930 w8941
theorem w8943 : PW 2 5 2 64 327680 = true := PW_step 2 5 2 63 327680 rfl w8925 w8942
theorem w8946 : PW 3 7 2 61 157351936 = true := PW_step 3 7 2 60 157351936 rfl w8944 w8945
theorem w8948 : PW 3 7 2 62 22478848 = true := PW_step 3 7 2 61 22478848 rfl w8947 w8946
theorem w8950 : PW 3 7 2 63 3211264 = true := PW_step 3 7 2 62 3211264 rfl w8949 w8948
theorem w8952 : PW 3 7 2 64 458752 = true := PW_step 3 7 2 63 458752 rfl w8951 w8950
theorem w8955 : PW 4 11 2 64 720896 = true := PW_step 4 11 2 63 720896 rfl w8953 w8954
theorem w8958 : W 249 65536 2 = true := W_cons 249 1583 65536 2 rfl rfl w8956 w8957
theorem w8960 : W 248 65536 2 = true := W_cons 248 1579 65536 2 rfl rfl w8959 w8958
theorem w8962 : W 247 65536 2 = true := W_cons 247 1571 65536 2 rfl rfl w8961 w8960
theorem w8964 : W 246 65536 2 = true := W_cons 246 1567 65536 2 rfl rfl w8963 w8962
theorem w8966 : W 245 65536 2 = true := W_cons 245 1559 65536 2 rfl rfl w8965 w8964
theorem w8968 : W 244 65536 2 = true := W_cons 244 1553 65536 2 rfl rfl w8967 w8966
theorem w8970 : W 243 65536 2 = true := W_cons 243 1549 65536 2 rfl rfl w8969 w8968
theorem w8972 : W 242 65536 2 = true := W_cons 242 1543 65536 2 rfl rfl w8971 w8970
theorem w8974 : W 241 65536 2 = true := W_cons 241 1531 65536 2 rfl rfl w8973 w8972
theorem w8976 : W 240 65536 2 = true := W_cons 240 1523 65536 2 rfl rfl w8975 w8974
theorem w8978 : W 239 65536 2 = true := W_cons 239 1511 65536 2 rfl rfl w8977 w8976
theorem w8980 : W 238 65536 2 = true := W_cons 238 1499 65536 2 rfl rfl w8979 w8978
theorem w8982 : W 237 65536 2 = true := W_cons 237 1493 65536 2 rfl rfl w8981 w8980
theorem w8984 : W 236 65536 2 = true := W_cons 236 1489 65536 2 rfl rfl w8983 w8982
theorem w8986 : W 235 65536 2 = true := W_cons 235 1487 65536 2 rfl rfl w8985 w8984
theorem w8988 : W 234 65536 2 = true := W_cons 234 1483 65536 2 rfl rfl w8987 w8986
theorem w8990 : W 233 65536 2 = true := W_cons 233 1481 65536 2 rfl rfl w8989 w8988
theorem w8992 : W 232 65536 2 = true := W_cons 232 1471 65536 2 rfl rfl w8991 w8990
theorem w8994 : W 231 65536 2 = true := W_cons 231 1459 65536 2 rfl rfl w8993 w8992
theorem w8996 : W 230 65536 2 = true := W_cons 230 1453 65536 2 rfl rfl w8995 w8994
theorem w8998 : W 229 65536 2 = true := W_cons 229 1451 65536 2 rfl rfl w8997 w8996
theorem w9000 : W 228 65536 2 = true := W_cons 228 1447 65536 2 rfl rfl w8999 w8998
theorem w9002 : W 227 65536 2 = true := W_cons 227 1439 65536 2 rfl rfl w9001 w9000
theorem w9004 : W 226 65536 2 = true := W_cons 226 1433 65536 2 rfl rfl w9003 w9002
theorem w9006 : W 225 65536 2 = true := W_cons 225 1429 65536 2 rfl rfl w9005 w9004
theorem w9008 : W 224 65536 2 = true := W_cons 224 1427 65536 2 rfl rfl w9007 w9006
theorem w9010 : W 223 65536 2 = true := W_cons 223 1423 65536 2 rfl rfl w9009 w9008
theorem w9012 : W 222 65536 2 = true := W_cons 222 1409 65536 2 rfl rfl w9011 w9010
theorem w9014 : W 221 65536 2 = true := W_cons 221 1399 65536 2 rfl rfl w9013 w9012
theorem w9016 : W 220 65536 2 = true := W_cons 220 1381 65536 2 rfl rfl w9015 w9014
theorem w9018 : W 219 65536 2 = true := W_cons 219 1373 65536 2 rfl rfl w9017 w9016
theorem w9020 : W 218 65536 2 = true := W_cons 218 1367 65536 2 rfl rfl w9019 w9018
theorem w9022 : W 217 65536 2 = true := W_cons 217 1361 65536 2 rfl rfl w9021 w9020
theorem w9024 : W 216 65536 2 = true := W_cons 216 1327 65536 2 rfl rfl w9023 w9022
theorem w9026 : W 215 65536 2 = true := W_cons 215 1321 65536 2 rfl rfl w9025 w9024
theorem w9028 : W 214 65536 2 = true := W_cons 214 1319 65536 2 rfl rfl w9027 w9026
theorem w9030 : W 213 65536 2 = true := W_cons 213 1307 65536 2 rfl rfl w9029 w9028
theorem w9032 : W 212 65536 2 = true := W_cons 212 1303 65536 2 rfl rfl w9031 w9030
theorem w9034 : W 211 65536 2 = true := W_cons 211 1301 65536 2 rfl rfl w9033 w9032
theorem w9036 : W 210 65536 2 = true := W_cons 210 1297 65536 2 rfl rfl w9035 w9034
theorem w9038 : W 209 65536 2 = true := W_cons 209 1291 65536 2 rfl rfl w9037 w9036
theorem w9040 : W 208 65536 2 = true := W_cons 208 1289 65536 2 rfl rfl w9039 w9038
theorem w9042 : W 207 65536 2 = true := W_cons 207 1283 65536 2 rfl rfl w9041 w9040
theorem w9044 : W 206 65536 2 = true := W_cons 206 1279 65536 2 rfl rfl w9043 w9042
theorem w9046 : W 205 65536 2 = true := W_cons 205 1277 65536 2 rfl rfl w9045 w9044
theorem w9048 : W 204 65536 2 = true := W_cons 204 1259 65536 2 rfl rfl w9047 w9046
theorem w9050 : W 203 65536 2 = true := W_cons 203 1249 65536 2 rfl rfl w9049 w9048
theorem w9052 : W 202 65536 2 = true := W_cons 202 1237 65536 2 rfl rfl w9051 w9050
theorem w9054 : W 201 65536 2 = true := W_cons 201 1231 65536 2 rfl rfl w9053 w9052
theorem w9056 : W 200 65536 2 = true := W_cons 200 1229 65536 2 rfl rfl w9055 w9054
theorem w9058 : W 199 65536 2 = true := W_cons 199 1223 65536 2 rfl rfl w9057 w9056
theorem w9060 : W 198 65536 2 = true := W_cons 198 1217 65536 2 rfl rfl w9059 w9058
theorem w9062 : W 197 65536 2 = true := W_cons 197 1213 65536 2 rfl rfl w9061 w9060
theorem w9064 : W 196 65536 2 = true := W_cons 196 1201 65536 2 rfl rfl w9063 w9062
theorem w9066 : W 195 65536 2 = true := W_cons 195 1193 65536 2 rfl rfl w9065 w9064
theorem w9068 : W 194 65536 2 = true := W_cons 194 1187 65536 2 rfl rfl w9067 w9066
theorem w9070 : W 193 65536 2 = true := W_cons 193 1181 65536 2 rfl rfl w9069 w9068
theorem w9072 : W 192 65536 2 = true := W_cons 192 1171 65536 2 rfl rfl w9071 w9070
theorem w9074 : W 191 65536 2 = true := W_cons 191 1163 65536 2 rfl rfl w9073 w9072
theorem w9076 : W 190 65536 2 = true := W_cons 190 1153 65536 2 rfl rfl w9075 w9074
theorem w9078 : W 189 65536 2 = true := W_cons 189 1151 65536 2 rfl rfl w9077 w9076
theorem w9080 : W 188 65536 2 = true := W_cons 188 1129 65536 2 rfl rfl w9079 w9078
theorem w9082 : W 187 65536 2 = true := W_cons 187 1123 65536 2 rfl rfl w9081 w9080
theorem w9084 : W 186 65536 2 = true := W_cons 186 1117 65536 2 rfl rfl w9083 w9082
theorem w9086 : W 185 65536 2 = true := W_cons 185 1109 65536 2 rfl rfl w9085 w9084
theorem w9088 : W 184 65536 2 = true := W_cons 184 1103 65536 2 rfl rfl w9087 w9086
theorem w9090 : W 183 65536 2 = true := W_cons 183 1097 65536 2 rfl rfl w9089 w9088
theorem w9092 : W 182 65536 2 = true := W_cons 182 1093 65536 2 rfl rfl w9091 w9090
theorem w9094 : W 181 65536 2 = true := W_cons 181 1091 65536 2 rfl rfl w9093 w9092
theorem w9096 : W 180 65536 2 = true := W_cons 180 1087 65536 2 rfl rfl w9095 w9094
theorem w9098 : W 179 65536 2 = true := W_cons 179 1069 65536 2 rfl rfl w9097 w9096
theorem w9100 : W 178 65536 2 = true := W_cons 178 1063 65536 2 rfl rfl w9099 w9098
theorem w9102 : W 177 65536 2 = true := W_cons 177 1061 65536 2 rfl rfl w9101 w9100
theorem w9104 : W 176 65536 2 = true := W_cons 176 1051 65536 2 rfl rfl w9103 w9102
theorem w9106 : W 175 65536 2 = true := W_cons 175 1049 65536 2 rfl rfl w9105 w9104
theorem w9108 : W 174 65536 2 = true := W_cons 174 1039 65536 2 rfl rfl w9107 w9106
theorem w9110 : W 173 65536 2 = true := W_cons 173 1033 65536 2 rfl rfl w9109 w9108
theorem w9112 : W 172 65536 2 = true := W_cons 172 1031 65536 2 rfl rfl w9111 w9110
theorem w9114 : W 171 65536 2 = true := W_cons 171 1021 65536 2 rfl rfl w9113 w9112
theorem w9116 : W 170 65536 2 = true := W_cons 170 1019 65536 2 rfl rfl w9115 w9114
theorem w9118 : W 169 65536 2 = true := W_cons 169 1013 65536 2 rfl rfl w9117 w9116
theorem w9120 : W 168 65536 2 = true := W_cons 168 1009 65536 2 rfl rfl w9119 w9118
theorem w9122 : W 167 65536 2 = true := W_cons 167 997 65536 2 rfl rfl w9121 w9120
theorem w9124 : W 166 65536 2 = true := W_cons 166 991 65536 2 rfl rfl w9123 w9122
theorem w9126 : W 165 65536 2 = true := W_cons 165 983 65536 2 rfl rfl w9125 w9124
theorem w9128 : W 164 65536 2 = true := W_cons 164 977 65536 2 rfl rfl w9127 w9126
theorem w9130 : W 163 65536 2 = true := W_cons 163 971 65536 2 rfl rfl w9129 w9128
theorem w9132 : W 162 65536 2 = true := W_cons 162 967 65536 2 rfl rfl w9131 w9130
theorem w9134 : W 161 65536 2 = true := W_cons 161 953 65536 2 rfl rfl w9133 w9132
theorem w9136 : W 160 65536 2 = true := W_cons 160 947 65536 2 rfl rfl w9135 w9134
theorem w9138 : W 159 65536 2 = true := W_cons 159 941 65536 2 rfl rfl w9137 w9136
theorem w9140 : W 158 65536 2 = true := W_cons 158 937 65536 2 rfl rfl w9139 w9138
theorem w9142 : W 157 65536 2 = true := W_cons 157 929 65536 2 rfl rfl w9141 w9140
theorem w9144 : W 156 65536 2 = true := W_cons 156 919 65536 2 rfl rfl w9143 w9142
theorem w9146 : W 155 65536 2 = true := W_cons 155 911 65536 2 rfl rfl w9145 w9144
theorem w9148 : W 154 65536 2 = true := W_cons 154 907 65536 2 rfl rfl w9147 w9146
theorem w9150 : W 153 65536 2 = true := W_cons 153 887 65536 2 rfl rfl w9149 w9148
theorem w9152 : W 152 65536 2 = true := W_cons 152 883 65536 2 rfl rfl w9151 w9150
theorem w9154 : W 151 65536 2 = true := W_cons 151 881 65536 2 rfl rfl w9153 w9152
theorem w9156 : W 150 65536 2 = true := W_cons 150 877 65536 2 rfl rfl w9155 w9154
theorem w9158 : W 149 65536 2 = true := W_cons 149 863 65536 2 rfl rfl w9157 w9156
theorem w9160 : W 148 65536 2 = true := W_cons 148 859 65536 2 rfl rfl w9159 w9158
theorem w9162 : W 147 65536 2 = true := W_cons 147 857 65536 2 rfl rfl w9161 w9160
theorem w9164 : W 146 65536 2 = true := W_cons 146 853 65536 2 rfl rfl w9163 w9162
theorem w9166 : W 145 65536 2 = true := W_cons 145 839 65536 2 rfl rfl w9165 w9164
theorem w9168 : W 144 65536 2 = true := W_cons 144 829 65536 2 rfl rfl w9167 w9166
theorem w9170 : W 143 65536 2 = true := W_cons 143 827 65536 2 rfl rfl w9169 w9168
theorem w9172 : W 142 65536 2 = true := W_cons 142 823 65536 2 rfl rfl w9171 w9170
theorem w9174 : W 141 65536 2 = true := W_cons 141 821 65536 2 rfl rfl w9173 w9172
theorem w9176 : W 140 65536 2 = true := W_cons 140 811 65536 2 rfl rfl w9175 w9174
theorem w9178 : W 139 65536 2 = true := W_cons 139 809 65536 2 rfl rfl w9177 w9176
theorem w9180 : W 138 65536 2 = true := W_cons 138 797 65536 2 rfl rfl w9179 w9178
theorem w9182 : W 137 65536 2 = true := W_cons 137 787 65536 2 rfl rfl w9181 w9180
theorem w9184 : W 136 65536 2 = true := W_cons 136 773 65536 2 rfl rfl w9183 w9182
theorem w9186 : W 135 65536 2 = true := W_cons 135 769 65536 2 rfl rfl w9185 w9184
theorem w9188 : W 134 65536 2 = true := W_cons 134 761 65536 2 rfl rfl w9187 w9186
theorem w9190 : W 133 65536 2 = true := W_cons 133 757 65536 2 rfl rfl w9189 w9188
theorem w9192 : W 132 65536 2 = true := W_cons 132 751 65536 2 rfl rfl w9191 w9190
theorem w9194 : W 131 65536 2 = true := W_cons 131 743 65536 2 rfl rfl w9193 w9192
theorem w9196 : W 130 65536 2 = true := W_cons 130 739 65536 2 rfl rfl w9195 w9194
theorem w9198 : W 129 65536 2 = true := W_cons 129 733 65536 2 rfl rfl w9197 w9196
theorem w9200 : W 128 65536 2 = true := W_cons 128 727 65536 2 rfl rfl w9199 w9198
theorem w9202 : W 127 65536 2 = true := W_cons 127 719 65536 2 rfl rfl w9201 w9200
theorem w9204 : W 126 65536 2 = true := W_cons 126 709 65536 2 rfl rfl w9203 w9202
theorem w9206 : W 125 65536 2 = true := W_cons 125 701 65536 2 rfl rfl w9205 w9204
theorem w9208 : W 124 65536 2 = true := W_cons 124 691 65536 2 rfl rfl w9207 w9206
theorem w9210 : W 123 65536 2 = true := W_cons 123 683 65536 2 rfl rfl w9209 w9208
theorem w9212 : W 122 65536 2 = true := W_cons 122 677 65536 2 rfl rfl w9211 w9210
theorem w9214 : W 121 65536 2 = true := W_cons 121 673 65536 2 rfl rfl w9213 w9212
theorem w9216 : W 120 65536 2 = true := W_cons 120 661 65536 2 rfl rfl w9215 w9214
theorem w9218 : W 119 65536 2 = true := W_cons 119 659 65536 2 rfl rfl w9217 w9216
theorem w9220 : W 118 65536 2 = true := W_cons 118 653 65536 2 rfl rfl w9219 w9218
theorem w9222 : W 117 65536 2 = true := W_cons 117 647 65536 2 rfl rfl w9221 w9220
theorem w9224 : W 116 65536 2 = true := W_cons 116 643 65536 2 rfl rfl w9223 w9222
theorem w9226 : W 115 65536 2 = true := W_cons 115 641 65536 2 rfl rfl w9225 w9224
theorem w9228 : W 114 65536 2 = true := W_cons 114 631 65536 2 rfl rfl w9227 w9226
theorem w9230 : W 113 65536 2 = true := W_cons 113 619 65536 2 rfl rfl w9229 w9228
theorem w9232 : W 112 65536 2 = true := W_cons 112 617 65536 2 rfl rfl w9231 w9230
theorem w9234 : W 111 65536 2 = true := W_cons 111 613 65536 2 rfl rfl w9233 w9232
theorem w9236 : W 110 65536 2 = true := W_cons 110 607 65536 2 rfl rfl w9235 w9234
theorem w9238 : W 109 65536 2 = true := W_cons 109 601 65536 2 rfl rfl w9237 w9236
theorem w9240 : W 108 65536 2 = true := W_cons 108 599 65536 2 rfl rfl w9239 w9238
theorem w9242 : W 107 65536 2 = true := W_cons 107 593 65536 2 rfl rfl w9241 w9240
theorem w9244 : W 106 65536 2 = true := W_cons 106 587 65536 2 rfl rfl w9243 w9242
theorem w9246 : W 105 65536 2 = true := W_cons 105 577 65536 2 rfl rfl w9245 w9244
theorem w9248 : W 104 65536 2 = true := W_cons 104 571 65536 2 rfl rfl w9247 w9246
theorem w9250 : W 103 65536 2 = true := W_cons 103 569 65536 2 rfl rfl w9249 w9248
theorem w9252 : W 102 65536 2 = true := W_cons 102 563 65536 2 rfl rfl w9251 w9250
theorem w9254 : W 101 65536 2 = true := W_cons 101 557 65536 2 rfl rfl w9253 w9252
theorem w9256 : W 100 65536 2 = true := W_cons 100 547 65536 2 rfl rfl w9255 w9254
theorem w9258 : W 99 65536 2 = true := W_cons 99 541 65536 2 rfl rfl w9257 w9256
theorem w9260 : W 98 65536 2 = true := W_cons 98 523 65536 2 rfl rfl w9259 w9258
theorem w9262 : W 97 65536 2 = true := W_cons 97 521 65536 2 rfl rfl w9261 w9260
theorem w9264 : W 96 65536 2 = true := W_cons 96 509 65536 2 rfl rfl w9263 w9262
theorem w9266 : W 95 65536 2 = true := W_cons 95 503 65536 2 rfl rfl w9265 w9264
theorem w9268 : W 94 65536 2 = true := W_cons 94 499 65536 2 rfl rfl w9267 w9266
theorem w9270 : W 93 65536 2 = true := W_cons 93 491 65536 2 rfl rfl w9269 w9268
theorem w9272 : W 92 65536 2 = true := W_cons 92 487 65536 2 rfl rfl w9271 w9270
theorem w9274 : W 91 65536 2 = true := W_cons 91 479 65536 2 rfl rfl w9273 w9272
theorem w9276 : W 90 65536 2 = true := W_cons 90 467 65536 2 rfl rfl w9275 w9274
theorem w9278 : W 89 65536 2 = true := W_cons 89 463 65536 2 rfl rfl w9277 w9276
theorem w9280 : W 88 65536 2 = true := W_cons 88 461 65536 2 rfl rfl w9279 w9278
theorem w9282 : W 87 65536 2 = true := W_cons 87 457 65536 2 rfl rfl w9281 w9280
theorem w9284 : W 86 65536 2 = true := W_cons 86 449 65536 2 rfl rfl w9283 w9282
theorem w9286 : W 85 65536 2 = true := W_cons 85 443 65536 2 rfl rfl w9285 w9284
theorem w9288 : W 84 65536 2 = true := W_cons 84 439 65536 2 rfl rfl w9287 w9286
theorem w9290 : W 83 65536 2 = true := W_cons 83 433 65536 2 rfl rfl w9289 w9288
theorem w9292 : W 82 65536 2 = true := W_cons 82 431 65536 2 rfl rfl w9291 w9290
theorem w9294 : W 81 65536 2 = true := W_cons 81 421 65536 2 rfl rfl w9293 w9292
theorem w9296 : W 80 65536 2 = true := W_cons 80 419 65536 2 rfl rfl w9295 w9294
theorem w9298 : W 79 65536 2 = true := W_cons 79 409 65536 2 rfl rfl w9297 w9296
theorem w9300 : W 78 65536 2 = true := W_cons 78 401 65536 2 rfl rfl w9299 w9298
theorem w9302 : W 77 65536 2 = true := W_cons 77 397 65536 2 rfl rfl w9301 w9300
theorem w9304 : W 76 65536 2 = true := W_cons 76 389 65536 2 rfl rfl w9303 w9302
theorem w9306 : W 75 65536 2 = true := W_cons 75 383 65536 2 rfl rfl w9305 w9304
theorem w9308 : W 74 65536 2 = true := W_cons 74 379 65536 2 rfl rfl w9307 w9306
theorem w9310 : W 73 65536 2 = true := W_cons 73 373 65536 2 rfl rfl w9309 w9308
theorem w9312 : W 72 65536 2 = true := W_cons 72 367 65536 2 rfl rfl w9311 w9310
theorem w9314 : W 71 65536 2 = true := W_cons 71 359 65536 2 rfl rfl w9313 w9312
theorem w9316 : W 70 65536 2 = true := W_cons 70 353 65536 2 rfl rfl w9315 w9314
theorem w9318 : W 69 65536 2 = true := W_cons 69 349 65536 2 rfl rfl w9317 w9316
theorem w9320 : W 68 65536 2 = true := W_cons 68 347 65536 2 rfl rfl w9319 w9318
theorem w9322 : W 67 65536 2 = true := W_cons 67 337 65536 2 rfl rfl w9321 w9320
theorem w9324 : W 66 65536 2 = true := W_cons 66 331 65536 2 rfl rfl w9323 w9322
theorem w9326 : W 65 65536 2 = true := W_cons 65 317 65536 2 rfl rfl w9325 w9324
theorem w9328 : W 64 65536 2 = true := W_cons 64 313 65536 2 rfl rfl w9327 w9326
theorem w9330 : W 63 65536 2 = true := W_cons 63 311 65536 2 rfl rfl w9329 w9328
theorem w9332 : W 62 65536 2 = true := W_cons 62 307 65536 2 rfl rfl w9331 w9330
theorem w9334 : W 61 65536 2 = true := W_cons 61 293 65536 2 rfl rfl w9333 w9332
theorem w9336 : W 60 65536 2 = true := W_cons 60 283 65536 2 rfl rfl w9335 w9334
theorem w9338 : W 59 65536 2 = true := W_cons 59 281 65536 2 rfl rfl w9337 w9336
theorem w9340 : W 58 65536 2 = true := W_cons 58 277 65536 2 rfl rfl w9339 w9338
theorem w9342 : W 57 65536 2 = true := W_cons 57 271 65536 2 rfl rfl w9341 w9340
theorem w9344 : W 56 65536 2 = true := W_cons 56 269 65536 2 rfl rfl w9343 w9342
theorem w9346 : W 55 65536 2 = true := W_cons 55 263 65536 2 rfl rfl w9345 w9344
theorem w9348 : W 54 65536 2 = true := W_cons 54 257 65536 2 rfl rfl w9347 w9346
theorem w9350 : W 53 65536 2 = true := W_cons 53 251 65536 2 rfl rfl w9349 w9348
theorem w9352 : W 52 65536 2 = true := W_cons 52 241 65536 2 rfl rfl w9351 w9350
theorem w9354 : W 51 65536 2 = true := W_cons 51 239 65536 2 rfl rfl w9353 w9352
theorem w9356 : W 50 65536 2 = true := W_cons 50 233 65536 2 rfl rfl w9355 w9354
theorem w9358 : W 49 65536 2 = true := W_cons 49 229 65536 2 rfl rfl w9357 w9356
theorem w9360 : W 48 65536 2 = true := W_cons 48 227 65536 2 rfl rfl w9359 w9358
theorem w9362 : W 47 65536 2 = true := W_cons 47 223 65536 2 rfl rfl w9361 w9360
theorem w9364 : W 46 65536 2 = true := W_cons 46 211 65536 2 rfl rfl w9363 w9362
theorem w9366 : W 45 65536 2 = true := W_cons 45 199 65536 2 rfl rfl w9365 w9364
theorem w9368 : W 44 65536 2 = true := W_cons 44 197 65536 2 rfl rfl w9367 w9366
theorem w9370 : W 43 65536 2 = true := W_cons 43 193 65536 2 rfl rfl w9369 w9368
theorem w9372 : W 42 65536 2 = true := W_cons 42 191 65536 2 rfl rfl w9371 w9370
theorem w9374 : W 41 65536 2 = true := W_cons 41 181 65536 2 rfl rfl w9373 w9372
theorem w9376 : W 40 65536 2 = true := W_cons 40 179 65536 2 rfl rfl w9375 w9374
theorem w9378 : W 39 65536 2 = true := W_cons 39 173 65536 2 rfl rfl w9377 w9376
theorem w9380 : W 38 65536 2 = true := W_cons 38 167 65536 2 rfl rfl w9379 w9378
theorem w9382 : W 37 65536 2 = true := W_cons 37 163 65536 2 rfl rfl w9381 w9380
theorem w9384 : W 36 65536 2 = true := W_cons 36 157 65536 2 rfl rfl w9383 w9382
theorem w9386 : W 35 65536 2 = true := W_cons 35 151 65536 2 rfl rfl w9385 w9384
theorem w9388 : W 34 65536 2 = true := W_cons 34 149 65536 2 rfl rfl w9387 w9386
theorem w9390 : W 33 65536 2 = true := W_cons 33 139 65536 2 rfl rfl w9389 w9388
theorem w9392 : W 32 65536 2 = true := W_cons 32 137 65536 2 rfl rfl w9391 w9390
theorem w9394 : W 31 65536 2 = true := W_cons 31 131 65536 2 rfl rfl w9393 w9392
theorem w9396 : W 30 65536 2 = true := W_cons 30 127 65536 2 rfl rfl w9395 w9394
theorem w9398 : W 29 65536 2 = true := W_cons 29 113 65536 2 rfl rfl w9397 w9396
theorem w9400 : W 28 65536 2 = true := W_cons 28 109 65536 2 rfl rfl w9399 w9398
theorem w9402 : W 27 65536 2 = true := W_cons 27 107 65536 2 rfl rfl w9401 w9400
theorem w9404 : W 26 65536 2 = true := W_cons 26 103 65536 2 rfl rfl w9403 w9402
theorem w9406 : W 25 65536 2 = true := W_cons 25 101 65536 2 rfl rfl w9405 w9404
theorem w9408 : W 24 65536 2 = true := W_cons 24 97 65536 2 rfl rfl w9407 w9406
theorem w9410 : W 23 65536 2 = true := W_cons 23 89 65536 2 rfl rfl w9409 w9408
theorem w9412 : W 22 65536 2 = true := W_cons 22 83 65536 2 rfl rfl w9411 w9410
theorem w9414 : W 21 65536 2 = true := W_cons 21 79 65536 2 rfl rfl w9413 w9412
theorem w9416 : W 20 65536 2 = true := W_cons 20 73 65536 2 rfl rfl w9415 w9414
theorem w9418 : W 19 65536 2 = true := W_cons 19 71 65536 2 rfl rfl w9417 w9416
theorem w9420 : W 18 65536 2 = true := W_cons 18 67 65536 2 rfl rfl w9419 w9418
theorem w9422 : W 17 65536 2 = true := W_cons 17 61 65536 2 rfl rfl w9421 w9420
theorem w9424 : W 16 65536 2 = true := W_cons 16 59 65536 2 rfl rfl w9423 w9422
theorem w9426 : W 15 65536 2 = true := W_cons 15 53 65536 2 rfl rfl w9425 w9424
theorem w9428 : W 14 65536 2 = true := W_cons 14 47 65536 2 rfl rfl w9427 w9426
theorem w9430 : W 13 65536 2 = true := W_cons 13 43 65536 2 rfl rfl w9429 w9428
theorem w9432 : W 12 65536 2 = true := W_cons 12 41 65536 2 rfl rfl w9431 w9430
theorem w9434 : W 11 65536 2 = true := W_cons 11 37 65536 2 rfl rfl w9433 w9432
theorem w9436 : W 10 65536 2 = true := W_cons 10 31 65536 2 rfl rfl w9435 w9434
theorem w9438 : W 9 65536 2 = true := W_cons 9 29 65536 2 rfl rfl w9437 w9436
theorem w9440 : W 8 65536 2 = true := W_cons 8 23 65536 2 rfl rfl w9439 w9438
theorem w9442 : W 7 65536 2 = true := W_cons 7 19 65536 2 rfl rfl w9441 w9440
theorem w9444 : W 6 65536 2 = true := W_cons 6 17 65536 2 rfl rfl w9443 w9442
theorem w9446 : W 5 65536 2 = true := W_cons 5 13 65536 2 rfl rfl w9445 w9444
theorem w9447 : W 4 65536 2 = true := W_cons 4 11 65536 2 rfl rfl w8955 w9446
theorem w9448 : W 3 65536 2 = true := W_cons 3 7 65536 2 rfl rfl w8952 w9447
theorem w9449 : W 2 65536 2 = true := W_cons 2 5 65536 2 rfl rfl w8943 w9448
theorem w9450 : W 1 65536 2 = true := W_cons 1 3 65536 2 rfl rfl w8920 w9449
theorem w9453 : PW 2 5 6 62 49152000 = true := PW_step 2 5 6 61 49152000 rfl w9451 w9452
theorem w9455 : PW 2 5 6 63 9830400 = true := PW_step 2 5 6 62 9830400 rfl w9454 w9453
theorem w9457 : PW 2 5 6 64 1966080 = true := PW_step 2 5 6 63 1966080 rfl w9456 w9455
theorem w9460 : W 9 393216 6 = true := W_cons 9 29 393216 6 rfl rfl w9458 w9459
theorem w9462 : W 8 393216 6 = true := W_cons 8 23 393216 6 rfl rfl w9461 w9460
theorem w9464 : W 7 393216 6 = true := W_cons 7 19 393216 6 rfl rfl w9463 w9462
theorem w9466 : W 6 393216 6 = true := W_cons 6 17 393216 6 rfl rfl w9465 w9464
theorem w9468 : W 5 393216 6 = true := W_cons 5 13 393216 6 rfl rfl w9467 w9466
theorem w9470 : W 4 393216 6 = true := W_cons 4 11 393216 6 rfl rfl w9469 w9468
theorem w9472 : W 3 393216 6 = true := W_cons 3 7 393216 6 rfl rfl w9471 w9470
theorem w9473 : W 2 393216 6 = true := W_cons 2 5 393216 6 rfl rfl w9457 w9472
theorem w9476 : PW 2 5 6 63 29491200 = true := PW_step 2 5 6 62 29491200 rfl w9474 w9475
theorem w9478 : PW 2 5 6 64 5898240 = true := PW_step 2 5 6 63 5898240 rfl w9477 w9476
theorem w9481 : W 5 1179648 6 = true := W_cons 5 13 1179648 6 rfl rfl w9479 w9480
theorem w9483 : W 4 1179648 6 = true := W_cons 4 11 1179648 6 rfl rfl w9482 w9481
theorem w9485 : W 3 1179648 6 = true := W_cons 3 7 1179648 6 rfl rfl w9484 w9483
theorem w9486 : W 2 1179648 6 = true := W_cons 2 5 1179648 6 rfl rfl w9478 w9485
theorem w9489 : PW 2 5 6 64 17694720 = true := PW_step 2 5 6 63 17694720 rfl w9487 w9488
theorem w9492 : W 5 3538944 6 = true := W_cons 5 13 3538944 6 rfl rfl w9490 w9491
theorem w9494 : W 4 3538944 6 = true := W_cons 4 11 3538944 6 rfl rfl w9493 w9492
theorem w9496 : W 3 3538944 6 = true := W_cons 3 7 3538944 6 rfl rfl w9495 w9494
theorem w9497 : W 2 3538944 6 = true := W_cons 2 5 3538944 6 rfl rfl w9489 w9496
theorem w9500 : PW 2 5 6 64 53084160 = true := PW_step 2 5 6 63 53084160 rfl w9498 w9499
theorem w9503 : W 4 10616832 6 = true := W_cons 4 11 10616832 6 rfl rfl w9501 w9502
theorem w9505 : W 3 10616832 6 = true := W_cons 3 7 10616832 6 rfl rfl w9504 w9503
theorem w9506 : W 2 10616832 6 = true := W_cons 2 5 10616832 6 rfl rfl w9500 w9505
theorem w9509 : W 4 31850496 6 = true := W_cons 4 11 31850496 6 rfl rfl w9507 w9508
theorem w9511 : W 3 31850496 6 = true := W_cons 3 7 31850496 6 rfl rfl w9510 w9509
theorem w9513 : W 2 31850496 6 = true := W_cons 2 5 31850496 6 rfl rfl w9512 w9511
theorem w9516 : W 3 95551488 6 = true := W_cons 3 7 95551488 6 rfl rfl w9514 w9515
theorem w9518 : W 2 95551488 6 = true := W_cons 2 5 95551488 6 rfl rfl w9517 w9516
theorem w9521 : W 6 286654464 6 = true := W_cons 6 17 286654464 6 rfl rfl w9519 w9520
theorem w9523 : W 5 286654464 6 = true := W_cons 5 13 286654464 6 rfl rfl w9522 w9521
theorem w9525 : W 4 286654464 6 = true := W_cons 4 11 286654464 6 rfl rfl w9524 w9523
theorem w9527 : W 3 286654464 6 = true := W_cons 3 7 286654464 6 rfl rfl w9526 w9525
theorem w9529 : W 2 286654464 6 = true := W_cons 2 5 286654464 6 rfl rfl w9528 w9527
theorem w9532 : W 2 859963392 6 = true := W_cons 2 5 859963392 6 rfl rfl w9530 w9531
theorem w9534 : PW 1 3 2 57 859963392 = true := PW_step 1 3 2 56 859963392 rfl w9532 w9533
theorem w9535 : PW 1 3 2 58 286654464 = true := PW_step 1 3 2 57 286654464 rfl w9529 w9534
theorem w9536 : PW 1 3 2 59 95551488 = true := PW_step 1 3 2 58 95551488 rfl w9518 w9535
theorem w9537 : PW 1 3 2 60 31850496 = true := PW_step 1 3 2 59 31850496 rfl w9513 w9536
theorem w9538 : PW 1 3 2 61 10616832 = true := PW_step 1 3 2 60 10616832 rfl w9506 w9537
theorem w9539 : PW 1 3 2 62 3538944 = true := PW_step 1 3 2 61 3538944 rfl w9497 w9538
theorem w9540 : PW 1 3 2 63 1179648 = true := PW_step 1 3 2 62 1179648 rfl w9486 w9539
theorem w9541 : PW 1 3 2 64 393216 = true := PW_step 1 3 2 63 393216 rfl w9473 w9540
theorem w9544 : W 5 655360 10 = true := W_cons 5 13 655360 10 rfl rfl w9542 w9543
theorem w9546 : W 4 655360 10 = true := W_cons 4 11 655360 10 rfl rfl w9545 w9544
theorem w9548 : W 3 655360 10 = true := W_cons 3 7 655360 10 rfl rfl w9547 w9546
theorem w9551 : W 3 3276800 10 = true := W_cons 3 7 3276800 10 rfl rfl w9549 w9550
theorem w9554 : W 3 16384000 10 = true := W_cons 3 7 16384000 10 rfl rfl w9552 w9553
theorem w9557 : PW 2 5 2 60 409600000 = true := PW_step 2 5 2 59 409600000 rfl w9555 w9556
theorem w9559 : PW 2 5 2 61 81920000 = true := PW_step 2 5 2 60 81920000 rfl w9558 w9557
theorem w9560 : PW 2 5 2 62 16384000 = true := PW_step 2 5 2 61 16384000 rfl w9554 w9559
theorem w9561 : PW 2 5 2 63 3276800 = true := PW_step 2 5 2 62 3276800 rfl w9551 w9560
theorem w9562 : PW 2 5 2 64 655360 = true := PW_step 2 5 2 63 655360 rfl w9548 w9561
theorem w9565 : PW 3 7 2 62 44957696 = true := PW_step 3 7 2 61 44957696 rfl w9563 w9564
theorem w9567 : PW 3 7 2 63 6422528 = true := PW_step 3 7 2 62 6422528 rfl w9566 w9565
theorem w9569 : PW 3 7 2 64 917504 = true := PW_step 3 7 2 63 917504 rfl w9568 w9567
theorem w9572 : PW 4 11 2 64 1441792 = true := PW_step 4 11 2 63 1441792 rfl w9570 w9571
theorem w9575 : W 120 131072 2 = true := W_cons 120 661 131072 2 rfl rfl w9573 w9574
theorem w9577 : W 119 131072 2 = true := W_cons 119 659 131072 2 rfl rfl w9576 w9575
theorem w9579 : W 118 131072 2 = true := W_cons 118 653 131072 2 rfl rfl w9578 w9577
theorem w9581 : W 117 131072 2 = true := W_cons 117 647 131072 2 rfl rfl w9580 w9579
theorem w9583 : W 116 131072 2 = true := W_cons 116 643 131072 2 rfl rfl w9582 w9581
theorem w9585 : W 115 131072 2 = true := W_cons 115 641 131072 2 rfl rfl w9584 w9583
theorem w9587 : W 114 131072 2 = true := W_cons 114 631 131072 2 rfl rfl w9586 w9585
theorem w9589 : W 113 131072 2 = true := W_cons 113 619 131072 2 rfl rfl w9588 w9587
theorem w9591 : W 112 131072 2 = true := W_cons 112 617 131072 2 rfl rfl w9590 w9589
theorem w9593 : W 111 131072 2 = true := W_cons 111 613 131072 2 rfl rfl w9592 w9591
theorem w9595 : W 110 131072 2 = true := W_cons 110 607 131072 2 rfl rfl w9594 w9593
theorem w9597 : W 109 131072 2 = true := W_cons 109 601 131072 2 rfl rfl w9596 w9595
theorem w9599 : W 108 131072 2 = true := W_cons 108 599 131072 2 rfl rfl w9598 w9597
theorem w9601 : W 107 131072 2 = true := W_cons 107 593 131072 2 rfl rfl w9600 w9599
theorem w9603 : W 106 131072 2 = true := W_cons 106 587 131072 2 rfl rfl w9602 w9601
theorem w9605 : W 105 131072 2 = true := W_cons 105 577 131072 2 rfl rfl w9604 w9603
theorem w9607 : W 104 131072 2 = true := W_cons 104 571 131072 2 rfl rfl w9606 w9605
theorem w9609 : W 103 131072 2 = true := W_cons 103 569 131072 2 rfl rfl w9608 w9607
theorem w9611 : W 102 131072 2 = true := W_cons 102 563 131072 2 rfl rfl w9610 w9609
theorem w9613 : W 101 131072 2 = true := W_cons 101 557 131072 2 rfl rfl w9612 w9611
theorem w9615 : W 100 131072 2 = true := W_cons 100 547 131072 2 rfl rfl w9614 w9613
theorem w9617 : W 99 131072 2 = true := W_cons 99 541 131072 2 rfl rfl w9616 w9615
theorem w9619 : W 98 131072 2 = true := W_cons 98 523 131072 2 rfl rfl w9618 w9617
theorem w9621 : W 97 131072 2 = true := W_cons 97 521 131072 2 rfl rfl w9620 w9619
theorem w9623 : W 96 131072 2 = true := W_cons 96 509 131072 2 rfl rfl w9622 w9621
theorem w9625 : W 95 131072 2 = true := W_cons 95 503 131072 2 rfl rfl w9624 w9623
theorem w9627 : W 94 131072 2 = true := W_cons 94 499 131072 2 rfl rfl w9626 w9625
theorem w9629 : W 93 131072 2 = true := W_cons 93 491 131072 2 rfl rfl w9628 w9627
theorem w9631 : W 92 131072 2 = true := W_cons 92 487 131072 2 rfl rfl w9630 w9629
theorem w9633 : W 91 131072 2 = true := W_cons 91 479 131072 2 rfl rfl w9632 w9631
theorem w9635 : W 90 131072 2 = true := W_cons 90 467 131072 2 rfl rfl w9634 w9633
theorem w9637 : W 89 131072 2 = true := W_cons 89 463 131072 2 rfl rfl w9636 w9635
theorem w9639 : W 88 131072 2 = true := W_cons 88 461 131072 2 rfl rfl w9638 w9637
theorem w9641 : W 87 131072 2 = true := W_cons 87 457 131072 2 rfl rfl w9640 w9639
theorem w9643 : W 86 131072 2 = true := W_cons 86 449 131072 2 rfl rfl w9642 w9641
theorem w9645 : W 85 131072 2 = true := W_cons 85 443 131072 2 rfl rfl w9644 w9643
theorem w9647 : W 84 131072 2 = true := W_cons 84 439 131072 2 rfl rfl w9646 w9645
theorem w9649 : W 83 131072 2 = true := W_cons 83 433 131072 2 rfl rfl w9648 w9647
theorem w9651 : W 82 131072 2 = true := W_cons 82 431 131072 2 rfl rfl w9650 w9649
theorem w9653 : W 81 131072 2 = true := W_cons 81 421 131072 2 rfl rfl w9652 w9651
theorem w9655 : W 80 131072 2 = true := W_cons 80 419 131072 2 rfl rfl w9654 w9653
theorem w9657 : W 79 131072 2 = true := W_cons 79 409 131072 2 rfl rfl w9656 w9655
theorem w9659 : W 78 131072 2 = true := W_cons 78 401 131072 2 rfl rfl w9658 w9657
theorem w9661 : W 77 131072 2 = true := W_cons 77 397 131072 2 rfl rfl w9660 w9659
theorem w9663 : W 76 131072 2 = true := W_cons 76 389 131072 2 rfl rfl w9662 w9661
theorem w9665 : W 75 131072 2 = true := W_cons 75 383 131072 2 rfl rfl w9664 w9663
theorem w9667 : W 74 131072 2 = true := W_cons 74 379 131072 2 rfl rfl w9666 w9665
theorem w9669 : W 73 131072 2 = true := W_cons 73 373 131072 2 rfl rfl w9668 w9667
theorem w9671 : W 72 131072 2 = true := W_cons 72 367 131072 2 rfl rfl w9670 w9669
theorem w9673 : W 71 131072 2 = true := W_cons 71 359 131072 2 rfl rfl w9672 w9671
theorem w9675 : W 70 131072 2 = true := W_cons 70 353 131072 2 rfl rfl w9674 w9673
theorem w9677 : W 69 131072 2 = true := W_cons 69 349 131072 2 rfl rfl w9676 w9675
theorem w9679 : W 68 131072 2 = true := W_cons 68 347 131072 2 rfl rfl w9678 w9677
theorem w9681 : W 67 131072 2 = true := W_cons 67 337 131072 2 rfl rfl w9680 w9679
theorem w9683 : W 66 131072 2 = true := W_cons 66 331 131072 2 rfl rfl w9682 w9681
theorem w9685 : W 65 131072 2 = true := W_cons 65 317 131072 2 rfl rfl w9684 w9683
theorem w9687 : W 64 131072 2 = true := W_cons 64 313 131072 2 rfl rfl w9686 w9685
theorem w9689 : W 63 131072 2 = true := W_cons 63 311 131072 2 rfl rfl w9688 w9687
theorem w9691 : W 62 131072 2 = true := W_cons 62 307 131072 2 rfl rfl w9690 w9689
theorem w9693 : W 61 131072 2 = true := W_cons 61 293 131072 2 rfl rfl w9692 w9691
theorem w9695 : W 60 131072 2 = true := W_cons 60 283 131072 2 rfl rfl w9694 w9693
theorem w9697 : W 59 131072 2 = true := W_cons 59 281 131072 2 rfl rfl w9696 w9695
theorem w9699 : W 58 131072 2 = true := W_cons 58 277 131072 2 rfl rfl w9698 w9697
theorem w9701 : W 57 131072 2 = true := W_cons 57 271 131072 2 rfl rfl w9700 w9699
theorem w9703 : W 56 131072 2 = true := W_cons 56 269 131072 2 rfl rfl w9702 w9701
theorem w9705 : W 55 131072 2 = true := W_cons 55 263 131072 2 rfl rfl w9704 w9703
theorem w9707 : W 54 131072 2 = true := W_cons 54 257 131072 2 rfl rfl w9706 w9705
theorem w9709 : W 53 131072 2 = true := W_cons 53 251 131072 2 rfl rfl w9708 w9707
theorem w9711 : W 52 131072 2 = true := W_cons 52 241 131072 2 rfl rfl w9710 w9709
theorem w9713 : W 51 131072 2 = true := W_cons 51 239 131072 2 rfl rfl w9712 w9711
theorem w9715 : W 50 131072 2 = true := W_cons 50 233 131072 2 rfl rfl w9714 w9713
theorem w9717 : W 49 131072 2 = true := W_cons 49 229 131072 2 rfl rfl w9716 w9715
theorem w9719 : W 48 131072 2 = true := W_cons 48 227 131072 2 rfl rfl w9718 w9717
theorem w9721 : W 47 131072 2 = true := W_cons 47 223 131072 2 rfl rfl w9720 w9719
theorem w9723 : W 46 131072 2 = true := W_cons 46 211 131072 2 rfl rfl w9722 w9721
theorem w9725 : W 45 131072 2 = true := W_cons 45 199 131072 2 rfl rfl w9724 w9723
theorem w9727 : W 44 131072 2 = true := W_cons 44 197 131072 2 rfl rfl w9726 w9725
theorem w9729 : W 43 131072 2 = true := W_cons 43 193 131072 2 rfl rfl w9728 w9727
theorem w9731 : W 42 131072 2 = true := W_cons 42 191 131072 2 rfl rfl w9730 w9729
theorem w9733 : W 41 131072 2 = true := W_cons 41 181 131072 2 rfl rfl w9732 w9731
theorem w9735 : W 40 131072 2 = true := W_cons 40 179 131072 2 rfl rfl w9734 w9733
theorem w9737 : W 39 131072 2 = true := W_cons 39 173 131072 2 rfl rfl w9736 w9735
theorem w9739 : W 38 131072 2 = true := W_cons 38 167 131072 2 rfl rfl w9738 w9737
theorem w9741 : W 37 131072 2 = true := W_cons 37 163 131072 2 rfl rfl w9740 w9739
theorem w9743 : W 36 131072 2 = true := W_cons 36 157 131072 2 rfl rfl w9742 w9741
theorem w9745 : W 35 131072 2 = true := W_cons 35 151 131072 2 rfl rfl w9744 w9743
theorem w9747 : W 34 131072 2 = true := W_cons 34 149 131072 2 rfl rfl w9746 w9745
theorem w9749 : W 33 131072 2 = true := W_cons 33 139 131072 2 rfl rfl w9748 w9747
theorem w9751 : W 32 131072 2 = true := W_cons 32 137 131072 2 rfl rfl w9750 w9749
theorem w9753 : W 31 131072 2 = true := W_cons 31 131 131072 2 rfl rfl w9752 w9751
theorem w9755 : W 30 131072 2 = true := W_cons 30 127 131072 2 rfl rfl w9754 w9753
theorem w9757 : W 29 131072 2 = true := W_cons 29 113 131072 2 rfl rfl w9756 w9755
theorem w9759 : W 28 131072 2 = true := W_cons 28 109 131072 2 rfl rfl w9758 w9757
theorem w9761 : W 27 131072 2 = true := W_cons 27 107 131072 2 rfl rfl w9760 w9759
theorem w9763 : W 26 131072 2 = true := W_cons 26 103 131072 2 rfl rfl w9762 w9761
theorem w9765 : W 25 131072 2 = true := W_cons 25 101 131072 2 rfl rfl w9764 w9763
theorem w9767 : W 24 131072 2 = true := W_cons 24 97 131072 2 rfl rfl w9766 w9765
theorem w9769 : W 23 131072 2 = true := W_cons 23 89 131072 2 rfl rfl w9768 w9767
theorem w9771 : W 22 131072 2 = true := W_cons 22 83 131072 2 rfl rfl w9770 w9769
theorem w9773 : W 21 131072 2 = true := W_cons 21 79 131072 2 rfl rfl w9772 w9771
theorem w9775 : W 20 131072 2 = true := W_cons 20 73 131072 2 rfl rfl w9774 w9773
theorem w9777 : W 19 131072 2 = true := W_cons 19 71 131072 2 rfl rfl w9776 w9775
theorem w9779 : W 18 131072 2 = true := W_cons 18 67 131072 2 rfl rfl w9778 w9777
theorem w9781 : W 17 131072 2 = true := W_cons 17 61 131072 2 rfl rfl w9780 w9779
theorem w9783 : W 16 131072 2 = true := W_cons 16 59 131072 2 rfl rfl w9782 w9781
theorem w9785 : W 15 131072 2 = true := W_cons 15 53 131072 2 rfl rfl w9784 w9783
theorem w9787 : W 14 131072 2 = true := W_cons 14 47 131072 2 rfl rfl w9786 w9785
theorem w9789 : W 13 131072 2 = true := W_cons 13 43 131072 2 rfl rfl w9788 w9787
theorem w9791 : W 12 131072 2 = true := W_cons 12 41 131072 2 rfl rfl w9790 w9789
theorem w9793 : W 11 131072 2 = true := W_cons 11 37 131072 2 rfl rfl w9792 w9791
theorem w9795 : W 10 131072 2 = true := W_cons 10 31 131072 2 rfl rfl w9794 w9793
theorem w9797 : W 9 131072 2 = true := W_cons 9 29 131072 2 rfl rfl w9796 w9795
theorem w9799 : W 8 131072 2 = true := W_cons 8 23 131072 2 rfl rfl w9798 w9797
theorem w9801 : W 7 131072 2 = true := W_cons 7 19 131072 2 rfl rfl w9800 w9799
theorem w9803 : W 6 131072 2 = true := W_cons 6 17 131072 2 rfl rfl w9802 w9801
theorem w9805 : W 5 131072 2 = true := W_cons 5 13 131072 2 rfl rfl w9804 w9803
theorem w9806 : W 4 131072 2 = true := W_cons 4 11 131072 2 rfl rfl w9572 w9805
theorem w9807 : W 3 131072 2 = true := W_cons 3 7 131072 2 rfl rfl w9569 w9806
theorem w9808 : W 2 131072 2 = true := W_cons 2 5 131072 2 rfl rfl w9562 w9807
theorem w9809 : W 1 131072 2 = true := W_cons 1 3 131072 2 rfl rfl w9541 w9808
theorem w9812 : PW 2 5 6 63 19660800 = true := PW_step 2 5 6 62 19660800 rfl w9810 w9811
theorem w9814 : PW 2 5 6 64 3932160 = true := PW_step 2 5 6 63 3932160 rfl w9813 w9812
theorem w9817 : W 6 786432 6 = true := W_cons 6 17 786432 6 rfl rfl w9815 w9816
theorem w9819 : W 5 786432 6 = true := W_cons 5 13 786432 6 rfl rfl w9818 w9817
theorem w9821 : W 4 786432 6 = true := W_cons 4 11 786432 6 rfl rfl w9820 w9819
theorem w9823 : W 3 786432 6 = true := W_cons 3 7 786432 6 rfl rfl w9822 w9821
theorem w9824 : W 2 786432 6 = true := W_cons 2 5 786432 6 rfl rfl w9814 w9823
theorem w9827 : PW 2 5 6 63 58982400 = true := PW_step 2 5 6 62 58982400 rfl w9825 w9826
theorem w9829 : PW 2 5 6 64 11796480 = true := PW_step 2 5 6 63 11796480 rfl w9828 w9827
theorem w9832 : W 5 2359296 6 = true := W_cons 5 13 2359296 6 rfl rfl w9830 w9831
theorem w9834 : W 4 2359296 6 = true := W_cons 4 11 2359296 6 rfl rfl w9833 w9832
theorem w9836 : W 3 2359296 6 = true := W_cons 3 7 2359296 6 rfl rfl w9835 w9834
theorem w9837 : W 2 2359296 6 = true := W_cons 2 5 2359296 6 rfl rfl w9829 w9836
theorem w9840 : PW 2 5 6 64 35389440 = true := PW_step 2 5 6 63 35389440 rfl w9838 w9839
theorem w9843 : W 4 7077888 6 = true := W_cons 4 11 7077888 6 rfl rfl w9841 w9842
theorem w9845 : W 3 7077888 6 = true := W_cons 3 7 7077888 6 rfl rfl w9844 w9843
theorem w9846 : W 2 7077888 6 = true := W_cons 2 5 7077888 6 rfl rfl w9840 w9845
theorem w9849 : W 4 21233664 6 = true := W_cons 4 11 21233664 6 rfl rfl w9847 w9848
theorem w9851 : W 3 21233664 6 = true := W_cons 3 7 21233664 6 rfl rfl w9850 w9849
theorem w9853 : W 2 21233664 6 = true := W_cons 2 5 21233664 6 rfl rfl w9852 w9851
theorem w9856 : W 3 63700992 6 = true := W_cons 3 7 63700992 6 rfl rfl w9854 w9855
theorem w9858 : W 2 63700992 6 = true := W_cons 2 5 63700992 6 rfl rfl w9857 w9856
theorem w9861 : W 4 191102976 6 = true := W_cons 4 11 191102976 6 rfl rfl w9859 w9860
theorem w9863 : W 3 191102976 6 = true := W_cons 3 7 191102976 6 rfl rfl w9862 w9861
theorem w9865 : W 2 191102976 6 = true := W_cons 2 5 191102976 6 rfl rfl w9864 w9863
theorem w9868 : W 6 573308928 6 = true := W_cons 6 17 573308928 6 rfl rfl w9866 w9867
theorem w9870 : W 5 573308928 6 = true := W_cons 5 13 573308928 6 rfl rfl w9869 w9868
theorem w9872 : W 4 573308928 6 = true := W_cons 4 11 573308928 6 rfl rfl w9871 w9870
theorem w9874 : W 3 573308928 6 = true := W_cons 3 7 573308928 6 rfl rfl w9873 w9872
theorem w9876 : W 2 573308928 6 = true := W_cons 2 5 573308928 6 rfl rfl w9875 w9874
theorem w9878 : PW 1 3 2 58 573308928 = true := PW_step 1 3 2 57 573308928 rfl w9876 w9877
theorem w9879 : PW 1 3 2 59 191102976 = true := PW_step 1 3 2 58 191102976 rfl w9865 w9878
theorem w9880 : PW 1 3 2 60 63700992 = true := PW_step 1 3 2 59 63700992 rfl w9858 w9879
theorem w9881 : PW 1 3 2 61 21233664 = true := PW_step 1 3 2 60 21233664 rfl w9853 w9880
theorem w9882 : PW 1 3 2 62 7077888 = true := PW_step 1 3 2 61 7077888 rfl w9846 w9881
theorem w9883 : PW 1 3 2 63 2359296 = true := PW_step 1 3 2 62 2359296 rfl w9837 w9882
theorem w9884 : PW 1 3 2 64 786432 = true := PW_step 1 3 2 63 786432 rfl w9824 w9883
theorem w9887 : W 4 1310720 10 = true := W_cons 4 11 1310720 10 rfl rfl w9885 w9886
theorem w9889 : W 3 1310720 10 = true := W_cons 3 7 1310720 10 rfl rfl w9888 w9887
theorem w9892 : W 3 6553600 10 = true := W_cons 3 7 6553600 10 rfl rfl w9890 w9891
theorem w9895 : W 3 819200000 10 = true := W_cons 3 7 819200000 10 rfl rfl w9893 w9894
theorem w9897 : PW 2 5 2 60 819200000 = true := PW_step 2 5 2 59 819200000 rfl w9895 w9896
theorem w9899 : PW 2 5 2 61 163840000 = true := PW_step 2 5 2 60 163840000 rfl w9898 w9897
theorem w9901 : PW 2 5 2 62 32768000 = true := PW_step 2 5 2 61 32768000 rfl w9900 w9899
theorem w9902 : PW 2 5 2 63 6553600 = true := PW_step 2 5 2 62 6553600 rfl w9892 w9901
theorem w9903 : PW 2 5 2 64 1310720 = true := PW_step 2 5 2 63 1310720 rfl w9889 w9902
theorem w9906 : PW 3 7 2 62 89915392 = true := PW_step 3 7 2 61 89915392 rfl w9904 w9905
theorem w9908 : PW 3 7 2 63 12845056 = true := PW_step 3 7 2 62 12845056 rfl w9907 w9906
theorem w9910 : PW 3 7 2 64 1835008 = true := PW_step 3 7 2 63 1835008 rfl w9909 w9908
theorem w9913 : PW 4 11 2 64 2883584 = true := PW_step 4 11 2 63 2883584 rfl w9911 w9912
theorem w9916 : W 37 262144 2 = true := W_cons 37 163 262144 2 rfl rfl w9914 w9915
theorem w9918 : W 36 262144 2 = true := W_cons 36 157 262144 2 rfl rfl w9917 w9916
theorem w9920 : W 35 262144 2 = true := W_cons 35 151 262144 2 rfl rfl w9919 w9918
theorem w9922 : W 34 262144 2 = true := W_cons 34 149 262144 2 rfl rfl w9921 w9920
theorem w9924 : W 33 262144 2 = true := W_cons 33 139 262144 2 rfl rfl w9923 w9922
theorem w9926 : W 32 262144 2 = true := W_cons 32 137 262144 2 rfl rfl w9925 w9924
theorem w9928 : W 31 262144 2 = true := W_cons 31 131 262144 2 rfl rfl w9927 w9926
theorem w9930 : W 30 262144 2 = true := W_cons 30 127 262144 2 rfl rfl w9929 w9928
theorem w9932 : W 29 262144 2 = true := W_cons 29 113 262144 2 rfl rfl w9931 w9930
theorem w9934 : W 28 262144 2 = true := W_cons 28 109 262144 2 rfl rfl w9933 w9932
theorem w9936 : W 27 262144 2 = true := W_cons 27 107 262144 2 rfl rfl w9935 w9934
theorem w9938 : W 26 262144 2 = true := W_cons 26 103 262144 2 rfl rfl w9937 w9936
theorem w9940 : W 25 262144 2 = true := W_cons 25 101 262144 2 rfl rfl w9939 w9938
theorem w9942 : W 24 262144 2 = true := W_cons 24 97 262144 2 rfl rfl w9941 w9940
theorem w9944 : W 23 262144 2 = true := W_cons 23 89 262144 2 rfl rfl w9943 w9942
theorem w9946 : W 22 262144 2 = true := W_cons 22 83 262144 2 rfl rfl w9945 w9944
theorem w9948 : W 21 262144 2 = true := W_cons 21 79 262144 2 rfl rfl w9947 w9946
theorem w9950 : W 20 262144 2 = true := W_cons 20 73 262144 2 rfl rfl w9949 w9948
theorem w9952 : W 19 262144 2 = true := W_cons 19 71 262144 2 rfl rfl w9951 w9950
theorem w9954 : W 18 262144 2 = true := W_cons 18 67 262144 2 rfl rfl w9953 w9952
theorem w9956 : W 17 262144 2 = true := W_cons 17 61 262144 2 rfl rfl w9955 w9954
theorem w9958 : W 16 262144 2 = true := W_cons 16 59 262144 2 rfl rfl w9957 w9956
theorem w9960 : W 15 262144 2 = true := W_cons 15 53 262144 2 rfl rfl w9959 w9958
theorem w9962 : W 14 262144 2 = true := W_cons 14 47 262144 2 rfl rfl w9961 w9960
theorem w9964 : W 13 262144 2 = true := W_cons 13 43 262144 2 rfl rfl w9963 w9962
theorem w9966 : W 12 262144 2 = true := W_cons 12 41 262144 2 rfl rfl w9965 w9964
theorem w9968 : W 11 262144 2 = true := W_cons 11 37 262144 2 rfl rfl w9967 w9966
theorem w9970 : W 10 262144 2 = true := W_cons 10 31 262144 2 rfl rfl w9969 w9968
theorem w9972 : W 9 262144 2 = true := W_cons 9 29 262144 2 rfl rfl w9971 w9970
theorem w9974 : W 8 262144 2 = true := W_cons 8 23 262144 2 rfl rfl w9973 w9972
theorem w9976 : W 7 262144 2 = true := W_cons 7 19 262144 2 rfl rfl w9975 w9974
theorem w9978 : W 6 262144 2 = true := W_cons 6 17 262144 2 rfl rfl w9977 w9976
theorem w9980 : W 5 262144 2 = true := W_cons 5 13 262144 2 rfl rfl w9979 w9978
theorem w9981 : W 4 262144 2 = true := W_cons 4 11 262144 2 rfl rfl w9913 w9980
theorem w9982 : W 3 262144 2 = true := W_cons 3 7 262144 2 rfl rfl w9910 w9981
theorem w9983 : W 2 262144 2 = true := W_cons 2 5 262144 2 rfl rfl w9903 w9982
theorem w9984 : W 1 262144 2 = true := W_cons 1 3 262144 2 rfl rfl w9884 w9983
theorem w9987 : PW 2 5 6 63 39321600 = true := PW_step 2 5 6 62 39321600 rfl w9985 w9986
theorem w9989 : PW 2 5 6 64 7864320 = true := PW_step 2 5 6 63 7864320 rfl w9988 w9987
theorem w9992 : W 5 1572864 6 = true := W_cons 5 13 1572864 6 rfl rfl w9990 w9991
theorem w9994 : W 4 1572864 6 = true := W_cons 4 11 1572864 6 rfl rfl w9993 w9992
theorem w9996 : W 3 1572864 6 = true := W_cons 3 7 1572864 6 rfl rfl w9995 w9994
theorem w9997 : W 2 1572864 6 = true := W_cons 2 5 1572864 6 rfl rfl w9989 w9996
theorem w10000 : PW 2 5 6 64 23592960 = true := PW_step 2 5 6 63 23592960 rfl w9998 w9999
theorem w10003 : W 5 4718592 6 = true := W_cons 5 13 4718592 6 rfl rfl w10001 w10002
theorem w10005 : W 4 4718592 6 = true := W_cons 4 11 4718592 6 rfl rfl w10004 w10003
theorem w10007 : W 3 4718592 6 = true := W_cons 3 7 4718592 6 rfl rfl w10006 w10005
theorem w10008 : W 2 4718592 6 = true := W_cons 2 5 4718592 6 rfl rfl w10000 w10007
theorem w10011 : PW 2 5 6 64 70778880 = true := PW_step 2 5 6 63 70778880 rfl w10009 w10010
theorem w10014 : W 4 14155776 6 = true := W_cons 4 11 14155776 6 rfl rfl w10012 w10013
theorem w10016 : W 3 14155776 6 = true := W_cons 3 7 14155776 6 rfl rfl w10015 w10014
theorem w10017 : W 2 14155776 6 = true := W_cons 2 5 14155776 6 rfl rfl w10011 w10016
theorem w10020 : W 4 42467328 6 = true := W_cons 4 11 42467328 6 rfl rfl w10018 w10019
theorem w10022 : W 3 42467328 6 = true := W_cons 3 7 42467328 6 rfl rfl w10021 w10020
theorem w10024 : W 2 42467328 6 = true := W_cons 2 5 42467328 6 rfl rfl w10023 w10022
theorem w10027 : W 3 127401984 6 = true := W_cons 3 7 127401984 6 rfl rfl w10025 w10026
theorem w10029 : W 2 127401984 6 = true := W_cons 2 5 127401984 6 rfl rfl w10028 w10027
theorem w10032 : W 8 382205952 6 = true := W_cons 8 23 382205952 6 rfl rfl w10030 w10031
theorem w10034 : W 7 382205952 6 = true := W_cons 7 19 382205952 6 rfl rfl w10033 w10032
theorem w10036 : W 6 382205952 6 = true := W_cons 6 17 382205952 6 rfl rfl w10035 w10034
theorem w10038 : W 5 382205952 6 = true := W_cons 5 13 382205952 6 rfl rfl w10037 w10036
theorem w10040 : W 4 382205952 6 = true := W_cons 4 11 382205952 6 rfl rfl w10039 w10038
theorem w10042 : W 3 382205952 6 = true := W_cons 3 7 382205952 6 rfl rfl w10041 w10040
theorem w10044 : W 2 382205952 6 = true := W_cons 2 5 382205952 6 rfl rfl w10043 w10042
theorem w10047 : PW 1 3 2 58 1146617856 = true := PW_step 1 3 2 57 1146617856 rfl w10045 w10046
theorem w10048 : PW 1 3 2 59 382205952 = true := PW_step 1 3 2 58 382205952 rfl w10044 w10047
theorem w10049 : PW 1 3 2 60 127401984 = true := PW_step 1 3 2 59 127401984 rfl w10029 w10048
theorem w10050 : PW 1 3 2 61 42467328 = true := PW_step 1 3 2 60 42467328 rfl w10024 w10049
theorem w10051 : PW 1 3 2 62 14155776 = true := PW_step 1 3 2 61 14155776 rfl w10017 w10050
theorem w10052 : PW 1 3 2 63 4718592 = true := PW_step 1 3 2 62 4718592 rfl w10008 w10051
theorem w10053 : PW 1 3 2 64 1572864 = true := PW_step 1 3 2 63 1572864 rfl w9997 w10052
theorem w10056 : W 3 2621440 10 = true := W_cons 3 7 2621440 10 rfl rfl w10054 w10055
theorem w10059 : W 3 13107200 10 = true := W_cons 3 7 13107200 10 rfl rfl w10057 w10058
theorem w10062 : PW 2 5 2 61 327680000 = true := PW_step 2 5 2 60 327680000 rfl w10060 w10061
theorem w10064 : PW 2 5 2 62 65536000 = true := PW_step 2 5 2 61 65536000 rfl w10063 w10062
theorem w10065 : PW 2 5 2 63 13107200 = true := PW_step 2 5 2 62 13107200 rfl w10059 w10064
theorem w10066 : PW 2 5 2 64 2621440 = true := PW_step 2 5 2 63 2621440 rfl w10056 w10065
theorem w10069 : PW 3 7 2 62 179830784 = true := PW_step 3 7 2 61 179830784 rfl w10067 w10068
theorem w10071 : PW 3 7 2 63 25690112 = true := PW_step 3 7 2 62 25690112 rfl w10070 w10069
theorem w10073 : PW 3 7 2 64 3670016 = true := PW_step 3 7 2 63 3670016 rfl w10072 w10071
theorem w10076 : W 16 524288 2 = true := W_cons 16 59 524288 2 rfl rfl w10074 w10075
theorem w10078 : W 15 524288 2 = true := W_cons 15 53 524288 2 rfl rfl w10077 w10076
theorem w10080 : W 14 524288 2 = true := W_cons 14 47 524288 2 rfl rfl w10079 w10078
theorem w10082 : W 13 524288 2 = true := W_cons 13 43 524288 2 rfl rfl w10081 w10080
theorem w10084 : W 12 524288 2 = true := W_cons 12 41 524288 2 rfl rfl w10083 w10082
theorem w10086 : W 11 524288 2 = true := W_cons 11 37 524288 2 rfl rfl w10085 w10084
theorem w10088 : W 10 524288 2 = true := W_cons 10 31 524288 2 rfl rfl w10087 w10086
theorem w10090 : W 9 524288 2 = true := W_cons 9 29 524288 2 rfl rfl w10089 w10088
theorem w10092 : W 8 524288 2 = true := W_cons 8 23 524288 2 rfl rfl w10091 w10090
theorem w10094 : W 7 524288 2 = true := W_cons 7 19 524288 2 rfl rfl w10093 w10092
theorem w10096 : W 6 524288 2 = true := W_cons 6 17 524288 2 rfl rfl w10095 w10094
theorem w10098 : W 5 524288 2 = true := W_cons 5 13 524288 2 rfl rfl w10097 w10096
theorem w10100 : W 4 524288 2 = true := W_cons 4 11 524288 2 rfl rfl w10099 w10098
theorem w10101 : W 3 524288 2 = true := W_cons 3 7 524288 2 rfl rfl w10073 w10100
theorem w10102 : W 2 524288 2 = true := W_cons 2 5 524288 2 rfl rfl w10066 w10101
theorem w10103 : W 1 524288 2 = true := W_cons 1 3 524288 2 rfl rfl w10053 w10102
theorem w10106 : PW 2 5 6 64 15728640 = true := PW_step 2 5 6 63 15728640 rfl w10104 w10105
theorem w10109 : W 5 3145728 6 = true := W_cons 5 13 3145728 6 rfl rfl w10107 w10108
theorem w10111 : W 4 3145728 6 = true := W_cons 4 11 3145728 6 rfl rfl w10110 w10109
theorem w10113 : W 3 3145728 6 = true := W_cons 3 7 3145728 6 rfl rfl w10112 w10111
theorem w10114 : W 2 3145728 6 = true := W_cons 2 5 3145728 6 rfl rfl w10106 w10113
theorem w10117 : PW 2 5 6 64 47185920 = true := PW_step 2 5 6 63 47185920 rfl w10115 w10116
theorem w10120 : W 4 9437184 6 = true := W_cons 4 11 9437184 6 rfl rfl w10118 w10119
theorem w10122 : W 3 9437184 6 = true := W_cons 3 7 9437184 6 rfl rfl w10121 w10120
theorem w10123 : W 2 9437184 6 = true := W_cons 2 5 9437184 6 rfl rfl w10117 w10122
theorem w10126 : W 4 28311552 6 = true := W_cons 4 11 28311552 6 rfl rfl w10124 w10125
theorem w10128 : W 3 28311552 6 = true := W_cons 3 7 28311552 6 rfl rfl w10127 w10126
theorem w10130 : W 2 28311552 6 = true := W_cons 2 5 28311552 6 rfl rfl w10129 w10128
theorem w10133 : W 3 84934656 6 = true := W_cons 3 7 84934656 6 rfl rfl w10131 w10132
theorem w10135 : W 2 84934656 6 = true := W_cons 2 5 84934656 6 rfl rfl w10134 w10133
theorem w10138 : W 5 254803968 6 = true := W_cons 5 13 254803968 6 rfl rfl w10136 w10137
theorem w10140 : W 4 254803968 6 = true := W_cons 4 11 254803968 6 rfl rfl w10139 w10138
theorem w10142 : W 3 254803968 6 = true := W_cons 3 7 254803968 6 rfl rfl w10141 w10140
theorem w10144 : W 2 254803968 6 = true := W_cons 2 5 254803968 6 rfl rfl w10143 w10142
theorem w10147 : W 3 764411904 6 = true := W_cons 3 7 764411904 6 rfl rfl w10145 w10146
theorem w10149 : W 2 764411904 6 = true := W_cons 2 5 764411904 6 rfl rfl w10148 w10147
theorem w10151 : PW 1 3 2 59 764411904 = true := PW_step 1 3 2 58 764411904 rfl w10149 w10150
theorem w10152 : PW 1 3 2 60 254803968 = true := PW_step 1 3 2 59 254803968 rfl w10144 w10151
theorem w10153 : PW 1 3 2 61 84934656 = true := PW_step 1 3 2 60 84934656 rfl w10135 w10152
theorem w10154 : PW 1 3 2 62 28311552 = true := PW_step 1 3 2 61 28311552 rfl w10130 w10153
theorem w10155 : PW 1 3 2 63 9437184 = true := PW_step 1 3 2 62 9437184 rfl w10123 w10154
theorem w10156 : PW 1 3 2 64 3145728 = true := PW_step 1 3 2 63 3145728 rfl w10114 w10155
theorem w10159 : W 3 5242880 10 = true := W_cons 3 7 5242880 10 rfl rfl w10157 w10158
theorem w10162 : PW 2 5 2 61 655360000 = true := PW_step 2 5 2 60 655360000 rfl w10160 w10161
theorem w10164 : PW 2 5 2 62 131072000 = true := PW_step 2 5 2 61 131072000 rfl w10163 w10162
theorem w10166 : PW 2 5 2 63 26214400 = true := PW_step 2 5 2 62 26214400 rfl w10165 w10164
theorem w10167 : PW 2 5 2 64 5242880 = true := PW_step 2 5 2 63 5242880 rfl w10159 w10166
theorem w10170 : PW 3 7 2 63 51380224 = true := PW_step 3 7 2 62 51380224 rfl w10168 w10169
theorem w10172 : PW 3 7 2 64 7340032 = true := PW_step 3 7 2 63 7340032 rfl w10171 w10170
theorem w10175 : W 14 1048576 2 = true := W_cons 14 47 1048576 2 rfl rfl w10173 w10174
theorem w10177 : W 13 1048576 2 = true := W_cons 13 43 1048576 2 rfl rfl w10176 w10175
theorem w10179 : W 12 1048576 2 = true := W_cons 12 41 1048576 2 rfl rfl w10178 w10177
theorem w10181 : W 11 1048576 2 = true := W_cons 11 37 1048576 2 rfl rfl w10180 w10179
theorem w10183 : W 10 1048576 2 = true := W_cons 10 31 1048576 2 rfl rfl w10182 w10181
theorem w10185 : W 9 1048576 2 = true := W_cons 9 29 1048576 2 rfl rfl w10184 w10183
theorem w10187 : W 8 1048576 2 = true := W_cons 8 23 1048576 2 rfl rfl w10186 w10185
theorem w10189 : W 7 1048576 2 = true := W_cons 7 19 1048576 2 rfl rfl w10188 w10187
theorem w10191 : W 6 1048576 2 = true := W_cons 6 17 1048576 2 rfl rfl w10190 w10189
theorem w10193 : W 5 1048576 2 = true := W_cons 5 13 1048576 2 rfl rfl w10192 w10191
theorem w10195 : W 4 1048576 2 = true := W_cons 4 11 1048576 2 rfl rfl w10194 w10193
theorem w10196 : W 3 1048576 2 = true := W_cons 3 7 1048576 2 rfl rfl w10172 w10195
theorem w10197 : W 2 1048576 2 = true := W_cons 2 5 1048576 2 rfl rfl w10167 w10196
theorem w10198 : W 1 1048576 2 = true := W_cons 1 3 1048576 2 rfl rfl w10156 w10197
theorem w10201 : PW 2 5 6 64 31457280 = true := PW_step 2 5 6 63 31457280 rfl w10199 w10200
theorem w10204 : W 4 6291456 6 = true := W_cons 4 11 6291456 6 rfl rfl w10202 w10203
theorem w10206 : W 3 6291456 6 = true := W_cons 3 7 6291456 6 rfl rfl w10205 w10204
theorem w10207 : W 2 6291456 6 = true := W_cons 2 5 6291456 6 rfl rfl w10201 w10206
theorem w10210 : W 4 18874368 6 = true := W_cons 4 11 18874368 6 rfl rfl w10208 w10209
theorem w10212 : W 3 18874368 6 = true := W_cons 3 7 18874368 6 rfl rfl w10211 w10210
theorem w10214 : W 2 18874368 6 = true := W_cons 2 5 18874368 6 rfl rfl w10213 w10212
theorem w10217 : W 3 56623104 6 = true := W_cons 3 7 56623104 6 rfl rfl w10215 w10216
theorem w10219 : W 2 56623104 6 = true := W_cons 2 5 56623104 6 rfl rfl w10218 w10217
theorem w10222 : W 4 169869312 6 = true := W_cons 4 11 169869312 6 rfl rfl w10220 w10221
theorem w10224 : W 3 169869312 6 = true := W_cons 3 7 169869312 6 rfl rfl w10223 w10222
theorem w10226 : W 2 169869312 6 = true := W_cons 2 5 169869312 6 rfl rfl w10225 w10224
theorem w10229 : W 8 509607936 6 = true := W_cons 8 23 509607936 6 rfl rfl w10227 w10228
theorem w10231 : W 7 509607936 6 = true := W_cons 7 19 509607936 6 rfl rfl w10230 w10229
theorem w10233 : W 6 509607936 6 = true := W_cons 6 17 509607936 6 rfl rfl w10232 w10231
theorem w10235 : W 5 509607936 6 = true := W_cons 5 13 509607936 6 rfl rfl w10234 w10233
theorem w10237 : W 4 509607936 6 = true := W_cons 4 11 509607936 6 rfl rfl w10236 w10235
theorem w10239 : W 3 509607936 6 = true := W_cons 3 7 509607936 6 rfl rfl w10238 w10237
theorem w10241 : W 2 509607936 6 = true := W_cons 2 5 509607936 6 rfl rfl w10240 w10239
theorem w10244 : PW 1 3 2 59 1528823808 = true := PW_step 1 3 2 58 1528823808 rfl w10242 w10243
theorem w10245 : PW 1 3 2 60 509607936 = true := PW_step 1 3 2 59 509607936 rfl w10241 w10244
theorem w10246 : PW 1 3 2 61 169869312 = true := PW_step 1 3 2 60 169869312 rfl w10226 w10245
theorem w10247 : PW 1 3 2 62 56623104 = true := PW_step 1 3 2 61 56623104 rfl w10219 w10246
theorem w10248 : PW 1 3 2 63 18874368 = true := PW_step 1 3 2 62 18874368 rfl w10214 w10247
theorem w10249 : PW 1 3 2 64 6291456 = true := PW_step 1 3 2 63 6291456 rfl w10207 w10248
theorem w10252 : W 3 10485760 10 = true := W_cons 3 7 10485760 10 rfl rfl w10250 w10251
theorem w10255 : PW 2 5 2 62 262144000 = true := PW_step 2 5 2 61 262144000 rfl w10253 w10254
theorem w10257 : PW 2 5 2 63 52428800 = true := PW_step 2 5 2 62 52428800 rfl w10256 w10255
theorem w10258 : PW 2 5 2 64 10485760 = true := PW_step 2 5 2 63 10485760 rfl w10252 w10257
theorem w10261 : PW 3 7 2 63 102760448 = true := PW_step 3 7 2 62 102760448 rfl w10259 w10260
theorem w10263 : PW 3 7 2 64 14680064 = true := PW_step 3 7 2 63 14680064 rfl w10262 w10261
theorem w10266 : W 15 2097152 2 = true := W_cons 15 53 2097152 2 rfl rfl w10264 w10265
theorem w10268 : W 14 2097152 2 = true := W_cons 14 47 2097152 2 rfl rfl w10267 w10266
theorem w10270 : W 13 2097152 2 = true := W_cons 13 43 2097152 2 rfl rfl w10269 w10268
theorem w10272 : W 12 2097152 2 = true := W_cons 12 41 2097152 2 rfl rfl w10271 w10270
theorem w10274 : W 11 2097152 2 = true := W_cons 11 37 2097152 2 rfl rfl w10273 w10272
theorem w10276 : W 10 2097152 2 = true := W_cons 10 31 2097152 2 rfl rfl w10275 w10274
theorem w10278 : W 9 2097152 2 = true := W_cons 9 29 2097152 2 rfl rfl w10277 w10276
theorem w10280 : W 8 2097152 2 = true := W_cons 8 23 2097152 2 rfl rfl w10279 w10278
theorem w10282 : W 7 2097152 2 = true := W_cons 7 19 2097152 2 rfl rfl w10281 w10280
theorem w10284 : W 6 2097152 2 = true := W_cons 6 17 2097152 2 rfl rfl w10283 w10282
theorem w10286 : W 5 2097152 2 = true := W_cons 5 13 2097152 2 rfl rfl w10285 w10284
theorem w10288 : W 4 2097152 2 = true := W_cons 4 11 2097152 2 rfl rfl w10287 w10286
theorem w10289 : W 3 2097152 2 = true := W_cons 3 7 2097152 2 rfl rfl w10263 w10288
theorem w10290 : W 2 2097152 2 = true := W_cons 2 5 2097152 2 rfl rfl w10258 w10289
theorem w10291 : W 1 2097152 2 = true := W_cons 1 3 2097152 2 rfl rfl w10249 w10290
theorem w10294 : PW 2 5 6 64 62914560 = true := PW_step 2 5 6 63 62914560 rfl w10292 w10293
theorem w10297 : W 4 12582912 6 = true := W_cons 4 11 12582912 6 rfl rfl w10295 w10296
theorem w10299 : W 3 12582912 6 = true := W_cons 3 7 12582912 6 rfl rfl w10298 w10297
theorem w10300 : W 2 12582912 6 = true := W_cons 2 5 12582912 6 rfl rfl w10294 w10299
theorem w10303 : W 4 37748736 6 = true := W_cons 4 11 37748736 6 rfl rfl w10301 w10302
theorem w10305 : W 3 37748736 6 = true := W_cons 3 7 37748736 6 rfl rfl w10304 w10303
theorem w10307 : W 2 37748736 6 = true := W_cons 2 5 37748736 6 rfl rfl w10306 w10305
theorem w10310 : W 3 113246208 6 = true := W_cons 3 7 113246208 6 rfl rfl w10308 w10309
theorem w10312 : W 2 113246208 6 = true := W_cons 2 5 113246208 6 rfl rfl w10311 w10310
theorem w10315 : W 7 339738624 6 = true := W_cons 7 19 339738624 6 rfl rfl w10313 w10314
theorem w10317 : W 6 339738624 6 = true := W_cons 6 17 339738624 6 rfl rfl w10316 w10315
theorem w10319 : W 5 339738624 6 = true := W_cons 5 13 339738624 6 rfl rfl w10318 w10317
theorem w10321 : W 4 339738624 6 = true := W_cons 4 11 339738624 6 rfl rfl w10320 w10319
theorem w10323 : W 3 339738624 6 = true := W_cons 3 7 339738624 6 rfl rfl w10322 w10321
theorem w10325 : W 2 339738624 6 = true := W_cons 2 5 339738624 6 rfl rfl w10324 w10323
theorem w10328 : W 2 1019215872 6 = true := W_cons 2 5 1019215872 6 rfl rfl w10326 w10327
theorem w10330 : PW 1 3 2 60 1019215872 = true := PW_step 1 3 2 59 1019215872 rfl w10328 w10329
theorem w10331 : PW 1 3 2 61 339738624 = true := PW_step 1 3 2 60 339738624 rfl w10325 w10330
theorem w10332 : PW 1 3 2 62 113246208 = true := PW_step 1 3 2 61 113246208 rfl w10312 w10331
theorem w10333 : PW 1 3 2 63 37748736 = true := PW_step 1 3 2 62 37748736 rfl w10307 w10332
theorem w10334 : PW 1 3 2 64 12582912 = true := PW_step 1 3 2 63 12582912 rfl w10300 w10333
theorem w10337 : PW 2 5 2 62 524288000 = true := PW_step 2 5 2 61 524288000 rfl w10335 w10336
theorem w10339 : PW 2 5 2 63 104857600 = true := PW_step 2 5 2 62 104857600 rfl w10338 w10337
theorem w10341 : PW 2 5 2 64 20971520 = true := PW_step 2 5 2 63 20971520 rfl w10340 w10339
theorem w10344 : PW 3 7 2 64 29360128 = true := PW_step 3 7 2 63 29360128 rfl w10342 w10343
theorem w10347 : W 13 4194304 2 = true := W_cons 13 43 4194304 2 rfl rfl w10345 w10346
theorem w10349 : W 12 4194304 2 = true := W_cons 12 41 4194304 2 rfl rfl w10348 w10347
theorem w10351 : W 11 4194304 2 = true := W_cons 11 37 4194304 2 rfl rfl w10350 w10349
theorem w10353 : W 10 4194304 2 = true := W_cons 10 31 4194304 2 rfl rfl w10352 w10351
theorem w10355 : W 9 4194304 2 = true := W_cons 9 29 4194304 2 rfl rfl w10354 w10353
theorem w10357 : W 8 4194304 2 = true := W_cons 8 23 4194304 2 rfl rfl w10356 w10355
theorem w10359 : W 7 4194304 2 = true := W_cons 7 19 4194304 2 rfl rfl w10358 w10357
theorem w10361 : W 6 4194304 2 = true := W_cons 6 17 4194304 2 rfl rfl w10360 w10359
theorem w10363 : W 5 4194304 2 = true := W_cons 5 13 4194304 2 rfl rfl w10362 w10361
theorem w10365 : W 4 4194304 2 = true := W_cons 4 11 4194304 2 rfl rfl w10364 w10363
theorem w10366 : W 3 4194304 2 = true := W_cons 3 7 4194304 2 rfl rfl w10344 w10365
theorem w10367 : W 2 4194304 2 = true := W_cons 2 5 4194304 2 rfl rfl w10341 w10366
theorem w10368 : W 1 4194304 2 = true := W_cons 1 3 4194304 2 rfl rfl w10334 w10367
theorem w10371 : W 4 25165824 6 = true := W_cons 4 11 25165824 6 rfl rfl w10369 w10370
theorem w10373 : W 3 25165824 6 = true := W_cons 3 7 25165824 6 rfl rfl w10372 w10371
theorem w10375 : W 2 25165824 6 = true := W_cons 2 5 25165824 6 rfl rfl w10374 w10373
theorem w10378 : W 3 75497472 6 = true := W_cons 3 7 75497472 6 rfl rfl w10376 w10377
theorem w10380 : W 2 75497472 6 = true := W_cons 2 5 75497472 6 rfl rfl w10379 w10378
theorem w10383 : W 5 226492416 6 = true := W_cons 5 13 226492416 6 rfl rfl w10381 w10382
theorem w10385 : W 4 226492416 6 = true := W_cons 4 11 226492416 6 rfl rfl w10384 w10383
theorem w10387 : W 3 226492416 6 = true := W_cons 3 7 226492416 6 rfl rfl w10386 w10385
theorem w10389 : W 2 226492416 6 = true := W_cons 2 5 226492416 6 rfl rfl w10388 w10387
theorem w10392 : W 4 679477248 6 = true := W_cons 4 11 679477248 6 rfl rfl w10390 w10391
theorem w10394 : W 3 679477248 6 = true := W_cons 3 7 679477248 6 rfl rfl w10393 w10392
theorem w10396 : W 2 679477248 6 = true := W_cons 2 5 679477248 6 rfl rfl w10395 w10394
theorem w10398 : PW 1 3 2 61 679477248 = true := PW_step 1 3 2 60 679477248 rfl w10396 w10397
theorem w10399 : PW 1 3 2 62 226492416 = true := PW_step 1 3 2 61 226492416 rfl w10389 w10398
theorem w10400 : PW 1 3 2 63 75497472 = true := PW_step 1 3 2 62 75497472 rfl w10380 w10399
theorem w10401 : PW 1 3 2 64 25165824 = true := PW_step 1 3 2 63 25165824 rfl w10375 w10400
theorem w10404 : PW 2 5 2 62 1048576000 = true := PW_step 2 5 2 61 1048576000 rfl w10402 w10403
theorem w10406 : PW 2 5 2 63 209715200 = true := PW_step 2 5 2 62 209715200 rfl w10405 w10404
theorem w10408 : PW 2 5 2 64 41943040 = true := PW_step 2 5 2 63 41943040 rfl w10407 w10406
theorem w10411 : PW 3 7 2 64 58720256 = true := PW_step 3 7 2 63 58720256 rfl w10409 w10410
theorem w10414 : W 13 8388608 2 = true := W_cons 13 43 8388608 2 rfl rfl w10412 w10413
theorem w10416 : W 12 8388608 2 = true := W_cons 12 41 8388608 2 rfl rfl w10415 w10414
theorem w10418 : W 11 8388608 2 = true := W_cons 11 37 8388608 2 rfl rfl w10417 w10416
theorem w10420 : W 10 8388608 2 = true := W_cons 10 31 8388608 2 rfl rfl w10419 w10418
theorem w10422 : W 9 8388608 2 = true := W_cons 9 29 8388608 2 rfl rfl w10421 w10420
theorem w10424 : W 8 8388608 2 = true := W_cons 8 23 8388608 2 rfl rfl w10423 w10422
theorem w10426 : W 7 8388608 2 = true := W_cons 7 19 8388608 2 rfl rfl w10425 w10424
theorem w10428 : W 6 8388608 2 = true := W_cons 6 17 8388608 2 rfl rfl w10427 w10426
theorem w10430 : W 5 8388608 2 = true := W_cons 5 13 8388608 2 rfl rfl w10429 w10428
theorem w10432 : W 4 8388608 2 = true := W_cons 4 11 8388608 2 rfl rfl w10431 w10430
theorem w10433 : W 3 8388608 2 = true := W_cons 3 7 8388608 2 rfl rfl w10411 w10432
theorem w10434 : W 2 8388608 2 = true := W_cons 2 5 8388608 2 rfl rfl w10408 w10433
theorem w10435 : W 1 8388608 2 = true := W_cons 1 3 8388608 2 rfl rfl w10401 w10434
theorem w10438 : W 3 50331648 6 = true := W_cons 3 7 50331648 6 rfl rfl w10436 w10437
theorem w10440 : W 2 50331648 6 = true := W_cons 2 5 50331648 6 rfl rfl w10439 w10438
theorem w10443 : W 4 150994944 6 = true := W_cons 4 11 150994944 6 rfl rfl w10441 w10442
theorem w10445 : W 3 150994944 6 = true := W_cons 3 7 150994944 6 rfl rfl w10444 w10443
theorem w10447 : W 2 150994944 6 = true := W_cons 2 5 150994944 6 rfl rfl w10446 w10445
theorem w10450 : W 10 452984832 6 = true := W_cons 10 31 452984832 6 rfl rfl w10448 w10449
theorem w10452 : W 9 452984832 6 = true := W_cons 9 29 452984832 6 rfl rfl w10451 w10450
theorem w10454 : W 8 452984832 6 = true := W_cons 8 23 452984832 6 rfl rfl w10453 w10452
theorem w10456 : W 7 452984832 6 = true := W_cons 7 19 452984832 6 rfl rfl w10455 w10454
theorem w10458 : W 6 452984832 6 = true := W_cons 6 17 452984832 6 rfl rfl w10457 w10456
theorem w10460 : W 5 452984832 6 = true := W_cons 5 13 452984832 6 rfl rfl w10459 w10458
theorem w10462 : W 4 452984832 6 = true := W_cons 4 11 452984832 6 rfl rfl w10461 w10460
theorem w10464 : W 3 452984832 6 = true := W_cons 3 7 452984832 6 rfl rfl w10463 w10462
theorem w10466 : W 2 452984832 6 = true := W_cons 2 5 452984832 6 rfl rfl w10465 w10464
theorem w10469 : PW 1 3 2 61 1358954496 = true := PW_step 1 3 2 60 1358954496 rfl w10467 w10468
theorem w10470 : PW 1 3 2 62 452984832 = true := PW_step 1 3 2 61 452984832 rfl w10466 w10469
theorem w10471 : PW 1 3 2 63 150994944 = true := PW_step 1 3 2 62 150994944 rfl w10447 w10470
theorem w10472 : PW 1 3 2 64 50331648 = true := PW_step 1 3 2 63 50331648 rfl w10440 w10471
theorem w10475 : PW 2 5 2 63 419430400 = true := PW_step 2 5 2 62 419430400 rfl w10473 w10474
theorem w10477 : PW 2 5 2 64 83886080 = true := PW_step 2 5 2 63 83886080 rfl w10476 w10475
theorem w10480 : PW 3 7 2 64 117440512 = true := PW_step 3 7 2 63 117440512 rfl w10478 w10479
theorem w10483 : W 38 16777216 2 = true := W_cons 38 167 16777216 2 rfl rfl w10481 w10482
theorem w10485 : W 37 16777216 2 = true := W_cons 37 163 16777216 2 rfl rfl w10484 w10483
theorem w10487 : W 36 16777216 2 = true := W_cons 36 157 16777216 2 rfl rfl w10486 w10485
theorem w10489 : W 35 16777216 2 = true := W_cons 35 151 16777216 2 rfl rfl w10488 w10487
theorem w10491 : W 34 16777216 2 = true := W_cons 34 149 16777216 2 rfl rfl w10490 w10489
theorem w10493 : W 33 16777216 2 = true := W_cons 33 139 16777216 2 rfl rfl w10492 w10491
theorem w10495 : W 32 16777216 2 = true := W_cons 32 137 16777216 2 rfl rfl w10494 w10493
theorem w10497 : W 31 16777216 2 = true := W_cons 31 131 16777216 2 rfl rfl w10496 w10495
theorem w10499 : W 30 16777216 2 = true := W_cons 30 127 16777216 2 rfl rfl w10498 w10497
theorem w10501 : W 29 16777216 2 = true := W_cons 29 113 16777216 2 rfl rfl w10500 w10499
theorem w10503 : W 28 16777216 2 = true := W_cons 28 109 16777216 2 rfl rfl w10502 w10501
theorem w10505 : W 27 16777216 2 = true := W_cons 27 107 16777216 2 rfl rfl w10504 w10503
theorem w10507 : W 26 16777216 2 = true := W_cons 26 103 16777216 2 rfl rfl w10506 w10505
theorem w10509 : W 25 16777216 2 = true := W_cons 25 101 16777216 2 rfl rfl w10508 w10507
theorem w10511 : W 24 16777216 2 = true := W_cons 24 97 16777216 2 rfl rfl w10510 w10509
theorem w10513 : W 23 16777216 2 = true := W_cons 23 89 16777216 2 rfl rfl w10512 w10511
theorem w10515 : W 22 16777216 2 = true := W_cons 22 83 16777216 2 rfl rfl w10514 w10513
theorem w10517 : W 21 16777216 2 = true := W_cons 21 79 16777216 2 rfl rfl w10516 w10515
theorem w10519 : W 20 16777216 2 = true := W_cons 20 73 16777216 2 rfl rfl w10518 w10517
theorem w10521 : W 19 16777216 2 = true := W_cons 19 71 16777216 2 rfl rfl w10520 w10519
theorem w10523 : W 18 16777216 2 = true := W_cons 18 67 16777216 2 rfl rfl w10522 w10521
theorem w10525 : W 17 16777216 2 = true := W_cons 17 61 16777216 2 rfl rfl w10524 w10523
theorem w10527 : W 16 16777216 2 = true := W_cons 16 59 16777216 2 rfl rfl w10526 w10525
theorem w10529 : W 15 16777216 2 = true := W_cons 15 53 16777216 2 rfl rfl w10528 w10527
theorem w10531 : W 14 16777216 2 = true := W_cons 14 47 16777216 2 rfl rfl w10530 w10529
theorem w10533 : W 13 16777216 2 = true := W_cons 13 43 16777216 2 rfl rfl w10532 w10531
theorem w10535 : W 12 16777216 2 = true := W_cons 12 41 16777216 2 rfl rfl w10534 w10533
theorem w10537 : W 11 16777216 2 = true := W_cons 11 37 16777216 2 rfl rfl w10536 w10535
theorem w10539 : W 10 16777216 2 = true := W_cons 10 31 16777216 2 rfl rfl w10538 w10537
theorem w10541 : W 9 16777216 2 = true := W_cons 9 29 16777216 2 rfl rfl w10540 w10539
theorem w10543 : W 8 16777216 2 = true := W_cons 8 23 16777216 2 rfl rfl w10542 w10541
theorem w10545 : W 7 16777216 2 = true := W_cons 7 19 16777216 2 rfl rfl w10544 w10543
theorem w10547 : W 6 16777216 2 = true := W_cons 6 17 16777216 2 rfl rfl w10546 w10545
theorem w10549 : W 5 16777216 2 = true := W_cons 5 13 16777216 2 rfl rfl w10548 w10547
theorem w10551 : W 4 16777216 2 = true := W_cons 4 11 16777216 2 rfl rfl w10550 w10549
theorem w10552 : W 3 16777216 2 = true := W_cons 3 7 16777216 2 rfl rfl w10480 w10551
theorem w10553 : W 2 16777216 2 = true := W_cons 2 5 16777216 2 rfl rfl w10477 w10552
theorem w10554 : W 1 16777216 2 = true := W_cons 1 3 16777216 2 rfl rfl w10472 w10553
theorem w10557 : W 3 100663296 6 = true := W_cons 3 7 100663296 6 rfl rfl w10555 w10556
theorem w10559 : W 2 100663296 6 = true := W_cons 2 5 100663296 6 rfl rfl w10558 w10557
theorem w10562 : W 6 301989888 6 = true := W_cons 6 17 301989888 6 rfl rfl w10560 w10561
theorem w10564 : W 5 301989888 6 = true := W_cons 5 13 301989888 6 rfl rfl w10563 w10562
theorem w10566 : W 4 301989888 6 = true := W_cons 4 11 301989888 6 rfl rfl w10565 w10564
theorem w10568 : W 3 301989888 6 = true := W_cons 3 7 301989888 6 rfl rfl w10567 w10566
theorem w10570 : W 2 301989888 6 = true := W_cons 2 5 301989888 6 rfl rfl w10569 w10568
theorem w10573 : W 2 905969664 6 = true := W_cons 2 5 905969664 6 rfl rfl w10571 w10572
theorem w10575 : PW 1 3 2 62 905969664 = true := PW_step 1 3 2 61 905969664 rfl w10573 w10574
theorem w10576 : PW 1 3 2 63 301989888 = true := PW_step 1 3 2 62 301989888 rfl w10570 w10575
theorem w10577 : PW 1 3 2 64 100663296 = true := PW_step 1 3 2 63 100663296 rfl w10559 w10576
theorem w10580 : W 3 838860800 10 = true := W_cons 3 7 838860800 10 rfl rfl w10578 w10579
theorem w10582 : PW 2 5 2 63 838860800 = true := PW_step 2 5 2 62 838860800 rfl w10580 w10581
theorem w10584 : PW 2 5 2 64 167772160 = true := PW_step 2 5 2 63 167772160 rfl w10583 w10582
theorem w10587 : W 126 33554432 2 = true := W_cons 126 709 33554432 2 rfl rfl w10585 w10586
theorem w10589 : W 125 33554432 2 = true := W_cons 125 701 33554432 2 rfl rfl w10588 w10587
theorem w10591 : W 124 33554432 2 = true := W_cons 124 691 33554432 2 rfl rfl w10590 w10589
theorem w10593 : W 123 33554432 2 = true := W_cons 123 683 33554432 2 rfl rfl w10592 w10591
theorem w10595 : W 122 33554432 2 = true := W_cons 122 677 33554432 2 rfl rfl w10594 w10593
theorem w10597 : W 121 33554432 2 = true := W_cons 121 673 33554432 2 rfl rfl w10596 w10595
theorem w10599 : W 120 33554432 2 = true := W_cons 120 661 33554432 2 rfl rfl w10598 w10597
theorem w10601 : W 119 33554432 2 = true := W_cons 119 659 33554432 2 rfl rfl w10600 w10599
theorem w10603 : W 118 33554432 2 = true := W_cons 118 653 33554432 2 rfl rfl w10602 w10601
theorem w10605 : W 117 33554432 2 = true := W_cons 117 647 33554432 2 rfl rfl w10604 w10603
theorem w10607 : W 116 33554432 2 = true := W_cons 116 643 33554432 2 rfl rfl w10606 w10605
theorem w10609 : W 115 33554432 2 = true := W_cons 115 641 33554432 2 rfl rfl w10608 w10607
theorem w10611 : W 114 33554432 2 = true := W_cons 114 631 33554432 2 rfl rfl w10610 w10609
theorem w10613 : W 113 33554432 2 = true := W_cons 113 619 33554432 2 rfl rfl w10612 w10611
theorem w10615 : W 112 33554432 2 = true := W_cons 112 617 33554432 2 rfl rfl w10614 w10613
theorem w10617 : W 111 33554432 2 = true := W_cons 111 613 33554432 2 rfl rfl w10616 w10615
theorem w10619 : W 110 33554432 2 = true := W_cons 110 607 33554432 2 rfl rfl w10618 w10617
theorem w10621 : W 109 33554432 2 = true := W_cons 109 601 33554432 2 rfl rfl w10620 w10619
theorem w10623 : W 108 33554432 2 = true := W_cons 108 599 33554432 2 rfl rfl w10622 w10621
theorem w10625 : W 107 33554432 2 = true := W_cons 107 593 33554432 2 rfl rfl w10624 w10623
theorem w10627 : W 106 33554432 2 = true := W_cons 106 587 33554432 2 rfl rfl w10626 w10625
theorem w10629 : W 105 33554432 2 = true := W_cons 105 577 33554432 2 rfl rfl w10628 w10627
theorem w10631 : W 104 33554432 2 = true := W_cons 104 571 33554432 2 rfl rfl w10630 w10629
theorem w10633 : W 103 33554432 2 = true := W_cons 103 569 33554432 2 rfl rfl w10632 w10631
theorem w10635 : W 102 33554432 2 = true := W_cons 102 563 33554432 2 rfl rfl w10634 w10633
theorem w10637 : W 101 33554432 2 = true := W_cons 101 557 33554432 2 rfl rfl w10636 w10635
theorem w10639 : W 100 33554432 2 = true := W_cons 100 547 33554432 2 rfl rfl w10638 w10637
theorem w10641 : W 99 33554432 2 = true := W_cons 99 541 33554432 2 rfl rfl w10640 w10639
theorem w10643 : W 98 33554432 2 = true := W_cons 98 523 33554432 2 rfl rfl w10642 w10641
theorem w10645 : W 97 33554432 2 = true := W_cons 97 521 33554432 2 rfl rfl w10644 w10643
theorem w10647 : W 96 33554432 2 = true := W_cons 96 509 33554432 2 rfl rfl w10646 w10645
theorem w10649 : W 95 33554432 2 = true := W_cons 95 503 33554432 2 rfl rfl w10648 w10647
theorem w10651 : W 94 33554432 2 = true := W_cons 94 499 33554432 2 rfl rfl w10650 w10649
theorem w10653 : W 93 33554432 2 = true := W_cons 93 491 33554432 2 rfl rfl w10652 w10651
theorem w10655 : W 92 33554432 2 = true := W_cons 92 487 33554432 2 rfl rfl w10654 w10653
theorem w10657 : W 91 33554432 2 = true := W_cons 91 479 33554432 2 rfl rfl w10656 w10655
theorem w10659 : W 90 33554432 2 = true := W_cons 90 467 33554432 2 rfl rfl w10658 w10657
theorem w10661 : W 89 33554432 2 = true := W_cons 89 463 33554432 2 rfl rfl w10660 w10659
theorem w10663 : W 88 33554432 2 = true := W_cons 88 461 33554432 2 rfl rfl w10662 w10661
theorem w10665 : W 87 33554432 2 = true := W_cons 87 457 33554432 2 rfl rfl w10664 w10663
theorem w10667 : W 86 33554432 2 = true := W_cons 86 449 33554432 2 rfl rfl w10666 w10665
theorem w10669 : W 85 33554432 2 = true := W_cons 85 443 33554432 2 rfl rfl w10668 w10667
theorem w10671 : W 84 33554432 2 = true := W_cons 84 439 33554432 2 rfl rfl w10670 w10669
theorem w10673 : W 83 33554432 2 = true := W_cons 83 433 33554432 2 rfl rfl w10672 w10671
theorem w10675 : W 82 33554432 2 = true := W_cons 82 431 33554432 2 rfl rfl w10674 w10673
theorem w10677 : W 81 33554432 2 = true := W_cons 81 421 33554432 2 rfl rfl w10676 w10675
theorem w10679 : W 80 33554432 2 = true := W_cons 80 419 33554432 2 rfl rfl w10678 w10677
theorem w10681 : W 79 33554432 2 = true := W_cons 79 409 33554432 2 rfl rfl w10680 w10679
theorem w10683 : W 78 33554432 2 = true := W_cons 78 401 33554432 2 rfl rfl w10682 w10681
theorem w10685 : W 77 33554432 2 = true := W_cons 77 397 33554432 2 rfl rfl w10684 w10683
theorem w10687 : W 76 33554432 2 = true := W_cons 76 389 33554432 2 rfl rfl w10686 w10685
theorem w10689 : W 75 33554432 2 = true := W_cons 75 383 33554432 2 rfl rfl w10688 w10687
theorem w10691 : W 74 33554432 2 = true := W_cons 74 379 33554432 2 rfl rfl w10690 w10689
theorem w10693 : W 73 33554432 2 = true := W_cons 73 373 33554432 2 rfl rfl w10692 w10691
theorem w10695 : W 72 33554432 2 = true := W_cons 72 367 33554432 2 rfl rfl w10694 w10693
theorem w10697 : W 71 33554432 2 = true := W_cons 71 359 33554432 2 rfl rfl w10696 w10695
theorem w10699 : W 70 33554432 2 = true := W_cons 70 353 33554432 2 rfl rfl w10698 w10697
theorem w10701 : W 69 33554432 2 = true := W_cons 69 349 33554432 2 rfl rfl w10700 w10699
theorem w10703 : W 68 33554432 2 = true := W_cons 68 347 33554432 2 rfl rfl w10702 w10701
theorem w10705 : W 67 33554432 2 = true := W_cons 67 337 33554432 2 rfl rfl w10704 w10703
theorem w10707 : W 66 33554432 2 = true := W_cons 66 331 33554432 2 rfl rfl w10706 w10705
theorem w10709 : W 65 33554432 2 = true := W_cons 65 317 33554432 2 rfl rfl w10708 w10707
theorem w10711 : W 64 33554432 2 = true := W_cons 64 313 33554432 2 rfl rfl w10710 w10709
theorem w10713 : W 63 33554432 2 = true := W_cons 63 311 33554432 2 rfl rfl w10712 w10711
theorem w10715 : W 62 33554432 2 = true := W_cons 62 307 33554432 2 rfl rfl w10714 w10713
theorem w10717 : W 61 33554432 2 = true := W_cons 61 293 33554432 2 rfl rfl w10716 w10715
theorem w10719 : W 60 33554432 2 = true := W_cons 60 283 33554432 2 rfl rfl w10718 w10717
theorem w10721 : W 59 33554432 2 = true := W_cons 59 281 33554432 2 rfl rfl w10720 w10719
theorem w10723 : W 58 33554432 2 = true := W_cons 58 277 33554432 2 rfl rfl w10722 w10721
theorem w10725 : W 57 33554432 2 = true := W_cons 57 271 33554432 2 rfl rfl w10724 w10723
theorem w10727 : W 56 33554432 2 = true := W_cons 56 269 33554432 2 rfl rfl w10726 w10725
theorem w10729 : W 55 33554432 2 = true := W_cons 55 263 33554432 2 rfl rfl w10728 w10727
theorem w10731 : W 54 33554432 2 = true := W_cons 54 257 33554432 2 rfl rfl w10730 w10729
theorem w10733 : W 53 33554432 2 = true := W_cons 53 251 33554432 2 rfl rfl w10732 w10731
theorem w10735 : W 52 33554432 2 = true := W_cons 52 241 33554432 2 rfl rfl w10734 w10733
theorem w10737 : W 51 33554432 2 = true := W_cons 51 239 33554432 2 rfl rfl w10736 w10735
theorem w10739 : W 50 33554432 2 = true := W_cons 50 233 33554432 2 rfl rfl w10738 w10737
theorem w10741 : W 49 33554432 2 = true := W_cons 49 229 33554432 2 rfl rfl w10740 w10739
theorem w10743 : W 48 33554432 2 = true := W_cons 48 227 33554432 2 rfl rfl w10742 w10741
theorem w10745 : W 47 33554432 2 = true := W_cons 47 223 33554432 2 rfl rfl w10744 w10743
theorem w10747 : W 46 33554432 2 = true := W_cons 46 211 33554432 2 rfl rfl w10746 w10745
theorem w10749 : W 45 33554432 2 = true := W_cons 45 199 33554432 2 rfl rfl w10748 w10747
theorem w10751 : W 44 33554432 2 = true := W_cons 44 197 33554432 2 rfl rfl w10750 w10749
theorem w10753 : W 43 33554432 2 = true := W_cons 43 193 33554432 2 rfl rfl w10752 w10751
theorem w10755 : W 42 33554432 2 = true := W_cons 42 191 33554432 2 rfl rfl w10754 w10753
theorem w10757 : W 41 33554432 2 = true := W_cons 41 181 33554432 2 rfl rfl w10756 w10755
theorem w10759 : W 40 33554432 2 = true := W_cons 40 179 33554432 2 rfl rfl w10758 w10757
theorem w10761 : W 39 33554432 2 = true := W_cons 39 173 33554432 2 rfl rfl w10760 w10759
theorem w10763 : W 38 33554432 2 = true := W_cons 38 167 33554432 2 rfl rfl w10762 w10761
theorem w10765 : W 37 33554432 2 = true := W_cons 37 163 33554432 2 rfl rfl w10764 w10763
theorem w10767 : W 36 33554432 2 = true := W_cons 36 157 33554432 2 rfl rfl w10766 w10765
theorem w10769 : W 35 33554432 2 = true := W_cons 35 151 33554432 2 rfl rfl w10768 w10767
theorem w10771 : W 34 33554432 2 = true := W_cons 34 149 33554432 2 rfl rfl w10770 w10769
theorem w10773 : W 33 33554432 2 = true := W_cons 33 139 33554432 2 rfl rfl w10772 w10771
theorem w10775 : W 32 33554432 2 = true := W_cons 32 137 33554432 2 rfl rfl w10774 w10773
theorem w10777 : W 31 33554432 2 = true := W_cons 31 131 33554432 2 rfl rfl w10776 w10775
theorem w10779 : W 30 33554432 2 = true := W_cons 30 127 33554432 2 rfl rfl w10778 w10777
theorem w10781 : W 29 33554432 2 = true := W_cons 29 113 33554432 2 rfl rfl w10780 w10779
theorem w10783 : W 28 33554432 2 = true := W_cons 28 109 33554432 2 rfl rfl w10782 w10781
theorem w10785 : W 27 33554432 2 = true := W_cons 27 107 33554432 2 rfl rfl w10784 w10783
theorem w10787 : W 26 33554432 2 = true := W_cons 26 103 33554432 2 rfl rfl w10786 w10785
theorem w10789 : W 25 33554432 2 = true := W_cons 25 101 33554432 2 rfl rfl w10788 w10787
theorem w10791 : W 24 33554432 2 = true := W_cons 24 97 33554432 2 rfl rfl w10790 w10789
theorem w10793 : W 23 33554432 2 = true := W_cons 23 89 33554432 2 rfl rfl w10792 w10791
theorem w10795 : W 22 33554432 2 = true := W_cons 22 83 33554432 2 rfl rfl w10794 w10793
theorem w10797 : W 21 33554432 2 = true := W_cons 21 79 33554432 2 rfl rfl w10796 w10795
theorem w10799 : W 20 33554432 2 = true := W_cons 20 73 33554432 2 rfl rfl w10798 w10797
theorem w10801 : W 19 33554432 2 = true := W_cons 19 71 33554432 2 rfl rfl w10800 w10799
theorem w10803 : W 18 33554432 2 = true := W_cons 18 67 33554432 2 rfl rfl w10802 w10801
theorem w10805 : W 17 33554432 2 = true := W_cons 17 61 33554432 2 rfl rfl w10804 w10803
theorem w10807 : W 16 33554432 2 = true := W_cons 16 59 33554432 2 rfl rfl w10806 w10805
theorem w10809 : W 15 33554432 2 = true := W_cons 15 53 33554432 2 rfl rfl w10808 w10807
theorem w10811 : W 14 33554432 2 = true := W_cons 14 47 33554432 2 rfl rfl w10810 w10809
theorem w10813 : W 13 33554432 2 = true := W_cons 13 43 33554432 2 rfl rfl w10812 w10811
theorem w10815 : W 12 33554432 2 = true := W_cons 12 41 33554432 2 rfl rfl w10814 w10813
theorem w10817 : W 11 33554432 2 = true := W_cons 11 37 33554432 2 rfl rfl w10816 w10815
theorem w10819 : W 10 33554432 2 = true := W_cons 10 31 33554432 2 rfl rfl w10818 w10817
theorem w10821 : W 9 33554432 2 = true := W_cons 9 29 33554432 2 rfl rfl w10820 w10819
theorem w10823 : W 8 33554432 2 = true := W_cons 8 23 33554432 2 rfl rfl w10822 w10821
theorem w10825 : W 7 33554432 2 = true := W_cons 7 19 33554432 2 rfl rfl w10824 w10823
theorem w10827 : W 6 33554432 2 = true := W_cons 6 17 33554432 2 rfl rfl w10826 w10825
theorem w10829 : W 5 33554432 2 = true := W_cons 5 13 33554432 2 rfl rfl w10828 w10827
theorem w10831 : W 4 33554432 2 = true := W_cons 4 11 33554432 2 rfl rfl w10830 w10829
theorem w10833 : W 3 33554432 2 = true := W_cons 3 7 33554432 2 rfl rfl w10832 w10831
theorem w10834 : W 2 33554432 2 = true := W_cons 2 5 33554432 2 rfl rfl w10584 w10833
theorem w10835 : W 1 33554432 2 = true := W_cons 1 3 33554432 2 rfl rfl w10577 w10834
theorem w10838 : W 4 201326592 6 = true := W_cons 4 11 201326592 6 rfl rfl w10836 w10837
theorem w10840 : W 3 201326592 6 = true := W_cons 3 7 201326592 6 rfl rfl w10839 w10838
theorem w10842 : W 2 201326592 6 = true := W_cons 2 5 201326592 6 rfl rfl w10841 w10840
theorem w10845 : W 5 603979776 6 = true := W_cons 5 13 603979776 6 rfl rfl w10843 w10844
theorem w10847 : W 4 603979776 6 = true := W_cons 4 11 603979776 6 rfl rfl w10846 w10845
theorem w10849 : W 3 603979776 6 = true := W_cons 3 7 603979776 6 rfl rfl w10848 w10847
theorem w10851 : W 2 603979776 6 = true := W_cons 2 5 603979776 6 rfl rfl w10850 w10849
theorem w10853 : PW 1 3 2 63 603979776 = true := PW_step 1 3 2 62 603979776 rfl w10851 w10852
theorem w10854 : PW 1 3 2 64 201326592 = true := PW_step 1 3 2 63 201326592 rfl w10842 w10853
theorem w10857 : PW 2 5 2 64 335544320 = true := PW_step 2 5 2 63 335544320 rfl w10855 w10856
theorem w10860 : W 263 67108864 2 = true := W_cons 263 1693 67108864 2 rfl rfl w10858 w10859
theorem w10862 : W 262 67108864 2 = true := W_cons 262 1669 67108864 2 rfl rfl w10861 w10860
theorem w10864 : W 261 67108864 2 = true := W_cons 261 1667 67108864 2 rfl rfl w10863 w10862
theorem w10866 : W 260 67108864 2 = true := W_cons 260 1663 67108864 2 rfl rfl w10865 w10864
theorem w10868 : W 259 67108864 2 = true := W_cons 259 1657 67108864 2 rfl rfl w10867 w10866
theorem w10870 : W 258 67108864 2 = true := W_cons 258 1637 67108864 2 rfl rfl w10869 w10868
theorem w10872 : W 257 67108864 2 = true := W_cons 257 1627 67108864 2 rfl rfl w10871 w10870
theorem w10874 : W 256 67108864 2 = true := W_cons 256 1621 67108864 2 rfl rfl w10873 w10872
theorem w10876 : W 255 67108864 2 = true := W_cons 255 1619 67108864 2 rfl rfl w10875 w10874
theorem w10878 : W 254 67108864 2 = true := W_cons 254 1613 67108864 2 rfl rfl w10877 w10876
theorem w10880 : W 253 67108864 2 = true := W_cons 253 1609 67108864 2 rfl rfl w10879 w10878
theorem w10882 : W 252 67108864 2 = true := W_cons 252 1607 67108864 2 rfl rfl w10881 w10880
theorem w10884 : W 251 67108864 2 = true := W_cons 251 1601 67108864 2 rfl rfl w10883 w10882
theorem w10886 : W 250 67108864 2 = true := W_cons 250 1597 67108864 2 rfl rfl w10885 w10884
theorem w10888 : W 249 67108864 2 = true := W_cons 249 1583 67108864 2 rfl rfl w10887 w10886
theorem w10890 : W 248 67108864 2 = true := W_cons 248 1579 67108864 2 rfl rfl w10889 w10888
theorem w10892 : W 247 67108864 2 = true := W_cons 247 1571 67108864 2 rfl rfl w10891 w10890
theorem w10894 : W 246 67108864 2 = true := W_cons 246 1567 67108864 2 rfl rfl w10893 w10892
theorem w10896 : W 245 67108864 2 = true := W_cons 245 1559 67108864 2 rfl rfl w10895 w10894
theorem w10898 : W 244 67108864 2 = true := W_cons 244 1553 67108864 2 rfl rfl w10897 w10896
theorem w10900 : W 243 67108864 2 = true := W_cons 243 1549 67108864 2 rfl rfl w10899 w10898
theorem w10902 : W 242 67108864 2 = true := W_cons 242 1543 67108864 2 rfl rfl w10901 w10900
theorem w10904 : W 241 67108864 2 = true := W_cons 241 1531 67108864 2 rfl rfl w10903 w10902
theorem w10906 : W 240 67108864 2 = true := W_cons 240 1523 67108864 2 rfl rfl w10905 w10904
theorem w10908 : W 239 67108864 2 = true := W_cons 239 1511 67108864 2 rfl rfl w10907 w10906
theorem w10910 : W 238 67108864 2 = true := W_cons 238 1499 67108864 2 rfl rfl w10909 w10908
theorem w10912 : W 237 67108864 2 = true := W_cons 237 1493 67108864 2 rfl rfl w10911 w10910
theorem w10914 : W 236 67108864 2 = true := W_cons 236 1489 67108864 2 rfl rfl w10913 w10912
theorem w10916 : W 235 67108864 2 = true := W_cons 235 1487 67108864 2 rfl rfl w10915 w10914
theorem w10918 : W 234 67108864 2 = true := W_cons 234 1483 67108864 2 rfl rfl w10917 w10916
theorem w10920 : W 233 67108864 2 = true := W_cons 233 1481 67108864 2 rfl rfl w10919 w10918
theorem w10922 : W 232 67108864 2 = true := W_cons 232 1471 67108864 2 rfl rfl w10921 w10920
theorem w10924 : W 231 67108864 2 = true := W_cons 231 1459 67108864 2 rfl rfl w10923 w10922
theorem w10926 : W 230 67108864 2 = true := W_cons 230 1453 67108864 2 rfl rfl w10925 w10924
theorem w10928 : W 229 67108864 2 = true := W_cons 229 1451 67108864 2 rfl rfl w10927 w10926
theorem w10930 : W 228 67108864 2 = true := W_cons 228 1447 67108864 2 rfl rfl w10929 w10928
theorem w10932 : W 227 67108864 2 = true := W_cons 227 1439 67108864 2 rfl rfl w10931 w10930
theorem w10934 : W 226 67108864 2 = true := W_cons 226 1433 67108864 2 rfl rfl w10933 w10932
theorem w10936 : W 225 67108864 2 = true := W_cons 225 1429 67108864 2 rfl rfl w10935 w10934
theorem w10938 : W 224 67108864 2 = true := W_cons 224 1427 67108864 2 rfl rfl w10937 w10936
theorem w10940 : W 223 67108864 2 = true := W_cons 223 1423 67108864 2 rfl rfl w10939 w10938
theorem w10942 : W 222 67108864 2 = true := W_cons 222 1409 67108864 2 rfl rfl w10941 w10940
theorem w10944 : W 221 67108864 2 = true := W_cons 221 1399 67108864 2 rfl rfl w10943 w10942
theorem w10946 : W 220 67108864 2 = true := W_cons 220 1381 67108864 2 rfl rfl w10945 w10944
theorem w10948 : W 219 67108864 2 = true := W_cons 219 1373 67108864 2 rfl rfl w10947 w10946
theorem w10950 : W 218 67108864 2 = true := W_cons 218 1367 67108864 2 rfl rfl w10949 w10948
theorem w10952 : W 217 67108864 2 = true := W_cons 217 1361 67108864 2 rfl rfl w10951 w10950
theorem w10954 : W 216 67108864 2 = true := W_cons 216 1327 67108864 2 rfl rfl w10953 w10952
theorem w10956 : W 215 67108864 2 = true := W_cons 215 1321 67108864 2 rfl rfl w10955 w10954
theorem w10958 : W 214 67108864 2 = true := W_cons 214 1319 67108864 2 rfl rfl w10957 w10956
theorem w10960 : W 213 67108864 2 = true := W_cons 213 1307 67108864 2 rfl rfl w10959 w10958
theorem w10962 : W 212 67108864 2 = true := W_cons 212 1303 67108864 2 rfl rfl w10961 w10960
theorem w10964 : W 211 67108864 2 = true := W_cons 211 1301 67108864 2 rfl rfl w10963 w10962
theorem w10966 : W 210 67108864 2 = true := W_cons 210 1297 67108864 2 rfl rfl w10965 w10964
theorem w10968 : W 209 67108864 2 = true := W_cons 209 1291 67108864 2 rfl rfl w10967 w10966
theorem w10970 : W 208 67108864 2 = true := W_cons 208 1289 67108864 2 rfl rfl w10969 w10968
theorem w10972 : W 207 67108864 2 = true := W_cons 207 1283 67108864 2 rfl rfl w10971 w10970
theorem w10974 : W 206 67108864 2 = true := W_cons 206 1279 67108864 2 rfl rfl w10973 w10972
theorem w10976 : W 205 67108864 2 = true := W_cons 205 1277 67108864 2 rfl rfl w10975 w10974
theorem w10978 : W 204 67108864 2 = true := W_cons 204 1259 67108864 2 rfl rfl w10977 w10976
theorem w10980 : W 203 67108864 2 = true := W_cons 203 1249 67108864 2 rfl rfl w10979 w10978
theorem w10982 : W 202 67108864 2 = true := W_cons 202 1237 67108864 2 rfl rfl w10981 w10980
theorem w10984 : W 201 67108864 2 = true := W_cons 201 1231 67108864 2 rfl rfl w10983 w10982
theorem w10986 : W 200 67108864 2 = true := W_cons 200 1229 67108864 2 rfl rfl w10985 w10984
theorem w10988 : W 199 67108864 2 = true := W_cons 199 1223 67108864 2 rfl rfl w10987 w10986
theorem w10990 : W 198 67108864 2 = true := W_cons 198 1217 67108864 2 rfl rfl w10989 w10988
theorem w10992 : W 197 67108864 2 = true := W_cons 197 1213 67108864 2 rfl rfl w10991 w10990
theorem w10994 : W 196 67108864 2 = true := W_cons 196 1201 67108864 2 rfl rfl w10993 w10992
theorem w10996 : W 195 67108864 2 = true := W_cons 195 1193 67108864 2 rfl rfl w10995 w10994
theorem w10998 : W 194 67108864 2 = true := W_cons 194 1187 67108864 2 rfl rfl w10997 w10996
theorem w11000 : W 193 67108864 2 = true := W_cons 193 1181 67108864 2 rfl rfl w10999 w10998
theorem w11002 : W 192 67108864 2 = true := W_cons 192 1171 67108864 2 rfl rfl w11001 w11000
theorem w11004 : W 191 67108864 2 = true := W_cons 191 1163 67108864 2 rfl rfl w11003 w11002
theorem w11006 : W 190 67108864 2 = true := W_cons 190 1153 67108864 2 rfl rfl w11005 w11004
theorem w11008 : W 189 67108864 2 = true := W_cons 189 1151 67108864 2 rfl rfl w11007 w11006
theorem w11010 : W 188 67108864 2 = true := W_cons 188 1129 67108864 2 rfl rfl w11009 w11008
theorem w11012 : W 187 67108864 2 = true := W_cons 187 1123 67108864 2 rfl rfl w11011 w11010
theorem w11014 : W 186 67108864 2 = true := W_cons 186 1117 67108864 2 rfl rfl w11013 w11012
theorem w11016 : W 185 67108864 2 = true := W_cons 185 1109 67108864 2 rfl rfl w11015 w11014
theorem w11018 : W 184 67108864 2 = true := W_cons 184 1103 67108864 2 rfl rfl w11017 w11016
theorem w11020 : W 183 67108864 2 = true := W_cons 183 1097 67108864 2 rfl rfl w11019 w11018
theorem w11022 : W 182 67108864 2 = true := W_cons 182 1093 67108864 2 rfl rfl w11021 w11020
theorem w11024 : W 181 67108864 2 = true := W_cons 181 1091 67108864 2 rfl rfl w11023 w11022
theorem w11026 : W 180 67108864 2 = true := W_cons 180 1087 67108864 2 rfl rfl w11025 w11024
theorem w11028 : W 179 67108864 2 = true := W_cons 179 1069 67108864 2 rfl rfl w11027 w11026
theorem w11030 : W 178 67108864 2 = true := W_cons 178 1063 67108864 2 rfl rfl w11029 w11028
theorem w11032 : W 177 67108864 2 = true := W_cons 177 1061 67108864 2 rfl rfl w11031 w11030
theorem w11034 : W 176 67108864 2 = true := W_cons 176 1051 67108864 2 rfl rfl w11033 w11032
theorem w11036 : W 175 67108864 2 = true := W_cons 175 1049 67108864 2 rfl rfl w11035 w11034
theorem w11038 : W 174 67108864 2 = true := W_cons 174 1039 67108864 2 rfl rfl w11037 w11036
theorem w11040 : W 173 67108864 2 = true := W_cons 173 1033 67108864 2 rfl rfl w11039 w11038
theorem w11042 : W 172 67108864 2 = true := W_cons 172 1031 67108864 2 rfl rfl w11041 w11040
theorem w11044 : W 171 67108864 2 = true := W_cons 171 1021 67108864 2 rfl rfl w11043 w11042
theorem w11046 : W 170 67108864 2 = true := W_cons 170 1019 67108864 2 rfl rfl w11045 w11044
theorem w11048 : W 169 67108864 2 = true := W_cons 169 1013 67108864 2 rfl rfl w11047 w11046
theorem w11050 : W 168 67108864 2 = true := W_cons 168 1009 67108864 2 rfl rfl w11049 w11048
theorem w11052 : W 167 67108864 2 = true := W_cons 167 997 67108864 2 rfl rfl w11051 w11050
theorem w11054 : W 166 67108864 2 = true := W_cons 166 991 67108864 2 rfl rfl w11053 w11052
theorem w11056 : W 165 67108864 2 = true := W_cons 165 983 67108864 2 rfl rfl w11055 w11054
theorem w11058 : W 164 67108864 2 = true := W_cons 164 977 67108864 2 rfl rfl w11057 w11056
theorem w11060 : W 163 67108864 2 = true := W_cons 163 971 67108864 2 rfl rfl w11059 w11058
theorem w11062 : W 162 67108864 2 = true := W_cons 162 967 67108864 2 rfl rfl w11061 w11060
theorem w11064 : W 161 67108864 2 = true := W_cons 161 953 67108864 2 rfl rfl w11063 w11062
theorem w11066 : W 160 67108864 2 = true := W_cons 160 947 67108864 2 rfl rfl w11065 w11064
theorem w11068 : W 159 67108864 2 = true := W_cons 159 941 67108864 2 rfl rfl w11067 w11066
theorem w11070 : W 158 67108864 2 = true := W_cons 158 937 67108864 2 rfl rfl w11069 w11068
theorem w11072 : W 157 67108864 2 = true := W_cons 157 929 67108864 2 rfl rfl w11071 w11070
theorem w11074 : W 156 67108864 2 = true := W_cons 156 919 67108864 2 rfl rfl w11073 w11072
theorem w11076 : W 155 67108864 2 = true := W_cons 155 911 67108864 2 rfl rfl w11075 w11074
theorem w11078 : W 154 67108864 2 = true := W_cons 154 907 67108864 2 rfl rfl w11077 w11076
theorem w11080 : W 153 67108864 2 = true := W_cons 153 887 67108864 2 rfl rfl w11079 w11078
theorem w11082 : W 152 67108864 2 = true := W_cons 152 883 67108864 2 rfl rfl w11081 w11080
theorem w11084 : W 151 67108864 2 = true := W_cons 151 881 67108864 2 rfl rfl w11083 w11082
theorem w11086 : W 150 67108864 2 = true := W_cons 150 877 67108864 2 rfl rfl w11085 w11084
theorem w11088 : W 149 67108864 2 = true := W_cons 149 863 67108864 2 rfl rfl w11087 w11086
theorem w11090 : W 148 67108864 2 = true := W_cons 148 859 67108864 2 rfl rfl w11089 w11088
theorem w11092 : W 147 67108864 2 = true := W_cons 147 857 67108864 2 rfl rfl w11091 w11090
theorem w11094 : W 146 67108864 2 = true := W_cons 146 853 67108864 2 rfl rfl w11093 w11092
theorem w11096 : W 145 67108864 2 = true := W_cons 145 839 67108864 2 rfl rfl w11095 w11094
theorem w11098 : W 144 67108864 2 = true := W_cons 144 829 67108864 2 rfl rfl w11097 w11096
theorem w11100 : W 143 67108864 2 = true := W_cons 143 827 67108864 2 rfl rfl w11099 w11098
theorem w11102 : W 142 67108864 2 = true := W_cons 142 823 67108864 2 rfl rfl w11101 w11100
theorem w11104 : W 141 67108864 2 = true := W_cons 141 821 67108864 2 rfl rfl w11103 w11102
theorem w11106 : W 140 67108864 2 = true := W_cons 140 811 67108864 2 rfl rfl w11105 w11104
theorem w11108 : W 139 67108864 2 = true := W_cons 139 809 67108864 2 rfl rfl w11107 w11106
theorem w11110 : W 138 67108864 2 = true := W_cons 138 797 67108864 2 rfl rfl w11109 w11108
theorem w11112 : W 137 67108864 2 = true := W_cons 137 787 67108864 2 rfl rfl w11111 w11110
theorem w11114 : W 136 67108864 2 = true := W_cons 136 773 67108864 2 rfl rfl w11113 w11112
theorem w11116 : W 135 67108864 2 = true := W_cons 135 769 67108864 2 rfl rfl w11115 w11114
theorem w11118 : W 134 67108864 2 = true := W_cons 134 761 67108864 2 rfl rfl w11117 w11116
theorem w11120 : W 133 67108864 2 = true := W_cons 133 757 67108864 2 rfl rfl w11119 w11118
theorem w11122 : W 132 67108864 2 = true := W_cons 132 751 67108864 2 rfl rfl w11121 w11120
theorem w11124 : W 131 67108864 2 = true := W_cons 131 743 67108864 2 rfl rfl w11123 w11122
theorem w11126 : W 130 67108864 2 = true := W_cons 130 739 67108864 2 rfl rfl w11125 w11124
theorem w11128 : W 129 67108864 2 = true := W_cons 129 733 67108864 2 rfl rfl w11127 w11126
theorem w11130 : W 128 67108864 2 = true := W_cons 128 727 67108864 2 rfl rfl w11129 w11128
theorem w11132 : W 127 67108864 2 = true := W_cons 127 719 67108864 2 rfl rfl w11131 w11130
theorem w11134 : W 126 67108864 2 = true := W_cons 126 709 67108864 2 rfl rfl w11133 w11132
theorem w11136 : W 125 67108864 2 = true := W_cons 125 701 67108864 2 rfl rfl w11135 w11134
theorem w11138 : W 124 67108864 2 = true := W_cons 124 691 67108864 2 rfl rfl w11137 w11136
theorem w11140 : W 123 67108864 2 = true := W_cons 123 683 67108864 2 rfl rfl w11139 w11138
theorem w11142 : W 122 67108864 2 = true := W_cons 122 677 67108864 2 rfl rfl w11141 w11140
theorem w11144 : W 121 67108864 2 = true := W_cons 121 673 67108864 2 rfl rfl w11143 w11142
theorem w11146 : W 120 67108864 2 = true := W_cons 120 661 67108864 2 rfl rfl w11145 w11144
theorem w11148 : W 119 67108864 2 = true := W_cons 119 659 67108864 2 rfl rfl w11147 w11146
theorem w11150 : W 118 67108864 2 = true := W_cons 118 653 67108864 2 rfl rfl w11149 w11148
theorem w11152 : W 117 67108864 2 = true := W_cons 117 647 67108864 2 rfl rfl w11151 w11150
theorem w11154 : W 116 67108864 2 = true := W_cons 116 643 67108864 2 rfl rfl w11153 w11152
theorem w11156 : W 115 67108864 2 = true := W_cons 115 641 67108864 2 rfl rfl w11155 w11154
theorem w11158 : W 114 67108864 2 = true := W_cons 114 631 67108864 2 rfl rfl w11157 w11156
theorem w11160 : W 113 67108864 2 = true := W_cons 113 619 67108864 2 rfl rfl w11159 w11158
theorem w11162 : W 112 67108864 2 = true := W_cons 112 617 67108864 2 rfl rfl w11161 w11160
theorem w11164 : W 111 67108864 2 = true := W_cons 111 613 67108864 2 rfl rfl w11163 w11162
theorem w11166 : W 110 67108864 2 = true := W_cons 110 607 67108864 2 rfl rfl w11165 w11164
theorem w11168 : W 109 67108864 2 = true := W_cons 109 601 67108864 2 rfl rfl w11167 w11166
theorem w11170 : W 108 67108864 2 = true := W_cons 108 599 67108864 2 rfl rfl w11169 w11168
theorem w11172 : W 107 67108864 2 = true := W_cons 107 593 67108864 2 rfl rfl w11171 w11170
theorem w11174 : W 106 67108864 2 = true := W_cons 106 587 67108864 2 rfl rfl w11173 w11172
theorem w11176 : W 105 67108864 2 = true := W_cons 105 577 67108864 2 rfl rfl w11175 w11174
theorem w11178 : W 104 67108864 2 = true := W_cons 104 571 67108864 2 rfl rfl w11177 w11176
theorem w11180 : W 103 67108864 2 = true := W_cons 103 569 67108864 2 rfl rfl w11179 w11178
theorem w11182 : W 102 67108864 2 = true := W_cons 102 563 67108864 2 rfl rfl w11181 w11180
theorem w11184 : W 101 67108864 2 = true := W_cons 101 557 67108864 2 rfl rfl w11183 w11182
theorem w11186 : W 100 67108864 2 = true := W_cons 100 547 67108864 2 rfl rfl w11185 w11184
theorem w11188 : W 99 67108864 2 = true := W_cons 99 541 67108864 2 rfl rfl w11187 w11186
theorem w11190 : W 98 67108864 2 = true := W_cons 98 523 67108864 2 rfl rfl w11189 w11188
theorem w11192 : W 97 67108864 2 = true := W_cons 97 521 67108864 2 rfl rfl w11191 w11190
theorem w11194 : W 96 67108864 2 = true := W_cons 96 509 67108864 2 rfl rfl w11193 w11192
theorem w11196 : W 95 67108864 2 = true := W_cons 95 503 67108864 2 rfl rfl w11195 w11194
theorem w11198 : W 94 67108864 2 = true := W_cons 94 499 67108864 2 rfl rfl w11197 w11196
theorem w11200 : W 93 67108864 2 = true := W_cons 93 491 67108864 2 rfl rfl w11199 w11198
theorem w11202 : W 92 67108864 2 = true := W_cons 92 487 67108864 2 rfl rfl w11201 w11200
theorem w11204 : W 91 67108864 2 = true := W_cons 91 479 67108864 2 rfl rfl w11203 w11202
theorem w11206 : W 90 67108864 2 = true := W_cons 90 467 67108864 2 rfl rfl w11205 w11204
theorem w11208 : W 89 67108864 2 = true := W_cons 89 463 67108864 2 rfl rfl w11207 w11206
theorem w11210 : W 88 67108864 2 = true := W_cons 88 461 67108864 2 rfl rfl w11209 w11208
theorem w11212 : W 87 67108864 2 = true := W_cons 87 457 67108864 2 rfl rfl w11211 w11210
theorem w11214 : W 86 67108864 2 = true := W_cons 86 449 67108864 2 rfl rfl w11213 w11212
theorem w11216 : W 85 67108864 2 = true := W_cons 85 443 67108864 2 rfl rfl w11215 w11214
theorem w11218 : W 84 67108864 2 = true := W_cons 84 439 67108864 2 rfl rfl w11217 w11216
theorem w11220 : W 83 67108864 2 = true := W_cons 83 433 67108864 2 rfl rfl w11219 w11218
theorem w11222 : W 82 67108864 2 = true := W_cons 82 431 67108864 2 rfl rfl w11221 w11220
theorem w11224 : W 81 67108864 2 = true := W_cons 81 421 67108864 2 rfl rfl w11223 w11222
theorem w11226 : W 80 67108864 2 = true := W_cons 80 419 67108864 2 rfl rfl w11225 w11224
theorem w11228 : W 79 67108864 2 = true := W_cons 79 409 67108864 2 rfl rfl w11227 w11226
theorem w11230 : W 78 67108864 2 = true := W_cons 78 401 67108864 2 rfl rfl w11229 w11228
theorem w11232 : W 77 67108864 2 = true := W_cons 77 397 67108864 2 rfl rfl w11231 w11230
theorem w11234 : W 76 67108864 2 = true := W_cons 76 389 67108864 2 rfl rfl w11233 w11232
theorem w11236 : W 75 67108864 2 = true := W_cons 75 383 67108864 2 rfl rfl w11235 w11234
theorem w11238 : W 74 67108864 2 = true := W_cons 74 379 67108864 2 rfl rfl w11237 w11236
theorem w11240 : W 73 67108864 2 = true := W_cons 73 373 67108864 2 rfl rfl w11239 w11238
theorem w11242 : W 72 67108864 2 = true := W_cons 72 367 67108864 2 rfl rfl w11241 w11240
theorem w11244 : W 71 67108864 2 = true := W_cons 71 359 67108864 2 rfl rfl w11243 w11242
theorem w11246 : W 70 67108864 2 = true := W_cons 70 353 67108864 2 rfl rfl w11245 w11244
theorem w11248 : W 69 67108864 2 = true := W_cons 69 349 67108864 2 rfl rfl w11247 w11246
theorem w11250 : W 68 67108864 2 = true := W_cons 68 347 67108864 2 rfl rfl w11249 w11248
theorem w11252 : W 67 67108864 2 = true := W_cons 67 337 67108864 2 rfl rfl w11251 w11250
theorem w11254 : W 66 67108864 2 = true := W_cons 66 331 67108864 2 rfl rfl w11253 w11252
theorem w11256 : W 65 67108864 2 = true := W_cons 65 317 67108864 2 rfl rfl w11255 w11254
theorem w11258 : W 64 67108864 2 = true := W_cons 64 313 67108864 2 rfl rfl w11257 w11256
theorem w11260 : W 63 67108864 2 = true := W_cons 63 311 67108864 2 rfl rfl w11259 w11258
theorem w11262 : W 62 67108864 2 = true := W_cons 62 307 67108864 2 rfl rfl w11261 w11260
theorem w11264 : W 61 67108864 2 = true := W_cons 61 293 67108864 2 rfl rfl w11263 w11262
theorem w11266 : W 60 67108864 2 = true := W_cons 60 283 67108864 2 rfl rfl w11265 w11264
theorem w11268 : W 59 67108864 2 = true := W_cons 59 281 67108864 2 rfl rfl w11267 w11266
theorem w11270 : W 58 67108864 2 = true := W_cons 58 277 67108864 2 rfl rfl w11269 w11268
theorem w11272 : W 57 67108864 2 = true := W_cons 57 271 67108864 2 rfl rfl w11271 w11270
theorem w11274 : W 56 67108864 2 = true := W_cons 56 269 67108864 2 rfl rfl w11273 w11272
theorem w11276 : W 55 67108864 2 = true := W_cons 55 263 67108864 2 rfl rfl w11275 w11274
theorem w11278 : W 54 67108864 2 = true := W_cons 54 257 67108864 2 rfl rfl w11277 w11276
theorem w11280 : W 53 67108864 2 = true := W_cons 53 251 67108864 2 rfl rfl w11279 w11278
theorem w11282 : W 52 67108864 2 = true := W_cons 52 241 67108864 2 rfl rfl w11281 w11280
theorem w11284 : W 51 67108864 2 = true := W_cons 51 239 67108864 2 rfl rfl w11283 w11282
theorem w11286 : W 50 67108864 2 = true := W_cons 50 233 67108864 2 rfl rfl w11285 w11284
theorem w11288 : W 49 67108864 2 = true := W_cons 49 229 67108864 2 rfl rfl w11287 w11286
theorem w11290 : W 48 67108864 2 = true := W_cons 48 227 67108864 2 rfl rfl w11289 w11288
theorem w11292 : W 47 67108864 2 = true := W_cons 47 223 67108864 2 rfl rfl w11291 w11290
theorem w11294 : W 46 67108864 2 = true := W_cons 46 211 67108864 2 rfl rfl w11293 w11292
theorem w11296 : W 45 67108864 2 = true := W_cons 45 199 67108864 2 rfl rfl w11295 w11294
theorem w11298 : W 44 67108864 2 = true := W_cons 44 197 67108864 2 rfl rfl w11297 w11296
theorem w11300 : W 43 67108864 2 = true := W_cons 43 193 67108864 2 rfl rfl w11299 w11298
theorem w11302 : W 42 67108864 2 = true := W_cons 42 191 67108864 2 rfl rfl w11301 w11300
theorem w11304 : W 41 67108864 2 = true := W_cons 41 181 67108864 2 rfl rfl w11303 w11302
theorem w11306 : W 40 67108864 2 = true := W_cons 40 179 67108864 2 rfl rfl w11305 w11304
theorem w11308 : W 39 67108864 2 = true := W_cons 39 173 67108864 2 rfl rfl w11307 w11306
theorem w11310 : W 38 67108864 2 = true := W_cons 38 167 67108864 2 rfl rfl w11309 w11308
theorem w11312 : W 37 67108864 2 = true := W_cons 37 163 67108864 2 rfl rfl w11311 w11310
theorem w11314 : W 36 67108864 2 = true := W_cons 36 157 67108864 2 rfl rfl w11313 w11312
theorem w11316 : W 35 67108864 2 = true := W_cons 35 151 67108864 2 rfl rfl w11315 w11314
theorem w11318 : W 34 67108864 2 = true := W_cons 34 149 67108864 2 rfl rfl w11317 w11316
theorem w11320 : W 33 67108864 2 = true := W_cons 33 139 67108864 2 rfl rfl w11319 w11318
theorem w11322 : W 32 67108864 2 = true := W_cons 32 137 67108864 2 rfl rfl w11321 w11320
theorem w11324 : W 31 67108864 2 = true := W_cons 31 131 67108864 2 rfl rfl w11323 w11322
theorem w11326 : W 30 67108864 2 = true := W_cons 30 127 67108864 2 rfl rfl w11325 w11324
theorem w11328 : W 29 67108864 2 = true := W_cons 29 113 67108864 2 rfl rfl w11327 w11326
theorem w11330 : W 28 67108864 2 = true := W_cons 28 109 67108864 2 rfl rfl w11329 w11328
theorem w11332 : W 27 67108864 2 = true := W_cons 27 107 67108864 2 rfl rfl w11331 w11330
theorem w11334 : W 26 67108864 2 = true := W_cons 26 103 67108864 2 rfl rfl w11333 w11332
theorem w11336 : W 25 67108864 2 = true := W_cons 25 101 67108864 2 rfl rfl w11335 w11334
theorem w11338 : W 24 67108864 2 = true := W_cons 24 97 67108864 2 rfl rfl w11337 w11336
theorem w11340 : W 23 67108864 2 = true := W_cons 23 89 67108864 2 rfl rfl w11339 w11338
theorem w11342 : W 22 67108864 2 = true := W_cons 22 83 67108864 2 rfl rfl w11341 w11340
theorem w11344 : W 21 67108864 2 = true := W_cons 21 79 67108864 2 rfl rfl w11343 w11342
theorem w11346 : W 20 67108864 2 = true := W_cons 20 73 67108864 2 rfl rfl w11345 w11344
theorem w11348 : W 19 67108864 2 = true := W_cons 19 71 67108864 2 rfl rfl w11347 w11346
theorem w11350 : W 18 67108864 2 = true := W_cons 18 67 67108864 2 rfl rfl w11349 w11348
theorem w11352 : W 17 67108864 2 = true := W_cons 17 61 67108864 2 rfl rfl w11351 w11350
theorem w11354 : W 16 67108864 2 = true := W_cons 16 59 67108864 2 rfl rfl w11353 w11352
theorem w11356 : W 15 67108864 2 = true := W_cons 15 53 67108864 2 rfl rfl w11355 w11354
theorem w11358 : W 14 67108864 2 = true := W_cons 14 47 67108864 2 rfl rfl w11357 w11356
theorem w11360 : W 13 67108864 2 = true := W_cons 13 43 67108864 2 rfl rfl w11359 w11358
theorem w11362 : W 12 67108864 2 = true := W_cons 12 41 67108864 2 rfl rfl w11361 w11360
theorem w11364 : W 11 67108864 2 = true := W_cons 11 37 67108864 2 rfl rfl w11363 w11362
theorem w11366 : W 10 67108864 2 = true := W_cons 10 31 67108864 2 rfl rfl w11365 w11364
theorem w11368 : W 9 67108864 2 = true := W_cons 9 29 67108864 2 rfl rfl w11367 w11366
theorem w11370 : W 8 67108864 2 = true := W_cons 8 23 67108864 2 rfl rfl w11369 w11368
theorem w11372 : W 7 67108864 2 = true := W_cons 7 19 67108864 2 rfl rfl w11371 w11370
theorem w11374 : W 6 67108864 2 = true := W_cons 6 17 67108864 2 rfl rfl w11373 w11372
theorem w11376 : W 5 67108864 2 = true := W_cons 5 13 67108864 2 rfl rfl w11375 w11374
theorem w11378 : W 4 67108864 2 = true := W_cons 4 11 67108864 2 rfl rfl w11377 w11376
theorem w11380 : W 3 67108864 2 = true := W_cons 3 7 67108864 2 rfl rfl w11379 w11378
theorem w11381 : W 2 67108864 2 = true := W_cons 2 5 67108864 2 rfl rfl w10857 w11380
theorem w11382 : W 1 67108864 2 = true := W_cons 1 3 67108864 2 rfl rfl w10854 w11381
theorem w11385 : W 8 402653184 6 = true := W_cons 8 23 402653184 6 rfl rfl w11383 w11384
theorem w11387 : W 7 402653184 6 = true := W_cons 7 19 402653184 6 rfl rfl w11386 w11385
theorem w11389 : W 6 402653184 6 = true := W_cons 6 17 402653184 6 rfl rfl w11388 w11387
theorem w11391 : W 5 402653184 6 = true := W_cons 5 13 402653184 6 rfl rfl w11390 w11389
theorem w11393 : W 4 402653184 6 = true := W_cons 4 11 402653184 6 rfl rfl w11392 w11391
theorem w11395 : W 3 402653184 6 = true := W_cons 3 7 402653184 6 rfl rfl w11394 w11393
theorem w11397 : W 2 402653184 6 = true := W_cons 2 5 402653184 6 rfl rfl w11396 w11395
theorem w11400 : PW 1 3 2 63 1207959552 = true := PW_step 1 3 2 62 1207959552 rfl w11398 w11399
theorem w11401 : PW 1 3 2 64 402653184 = true := PW_step 1 3 2 63 402653184 rfl w11397 w11400
theorem w11404 : PW 2 5 2 64 671088640 = true := PW_step 2 5 2 63 671088640 rfl w11402 w11403
theorem w11407 : W 447 134217728 2 = true := W_cons 447 3167 134217728 2 rfl rfl w11405 w11406
theorem w11409 : W 446 134217728 2 = true := W_cons 446 3163 134217728 2 rfl rfl w11408 w11407
theorem w11411 : W 445 134217728 2 = true := W_cons 445 3137 134217728 2 rfl rfl w11410 w11409
theorem w11413 : W 444 134217728 2 = true := W_cons 444 3121 134217728 2 rfl rfl w11412 w11411
theorem w11415 : W 443 134217728 2 = true := W_cons 443 3119 134217728 2 rfl rfl w11414 w11413
theorem w11417 : W 442 134217728 2 = true := W_cons 442 3109 134217728 2 rfl rfl w11416 w11415
theorem w11419 : W 441 134217728 2 = true := W_cons 441 3089 134217728 2 rfl rfl w11418 w11417
theorem w11421 : W 440 134217728 2 = true := W_cons 440 3083 134217728 2 rfl rfl w11420 w11419
theorem w11423 : W 439 134217728 2 = true := W_cons 439 3079 134217728 2 rfl rfl w11422 w11421
theorem w11425 : W 438 134217728 2 = true := W_cons 438 3067 134217728 2 rfl rfl w11424 w11423
theorem w11427 : W 437 134217728 2 = true := W_cons 437 3061 134217728 2 rfl rfl w11426 w11425
theorem w11429 : W 436 134217728 2 = true := W_cons 436 3049 134217728 2 rfl rfl w11428 w11427
theorem w11431 : W 435 134217728 2 = true := W_cons 435 3041 134217728 2 rfl rfl w11430 w11429
theorem w11433 : W 434 134217728 2 = true := W_cons 434 3037 134217728 2 rfl rfl w11432 w11431
theorem w11435 : W 433 134217728 2 = true := W_cons 433 3023 134217728 2 rfl rfl w11434 w11433
theorem w11437 : W 432 134217728 2 = true := W_cons 432 3019 134217728 2 rfl rfl w11436 w11435
theorem w11439 : W 431 134217728 2 = true := W_cons 431 3011 134217728 2 rfl rfl w11438 w11437
theorem w11441 : W 430 134217728 2 = true := W_cons 430 3001 134217728 2 rfl rfl w11440 w11439
theorem w11443 : W 429 134217728 2 = true := W_cons 429 2999 134217728 2 rfl rfl w11442 w11441
theorem w11445 : W 428 134217728 2 = true := W_cons 428 2971 134217728 2 rfl rfl w11444 w11443
theorem w11447 : W 427 134217728 2 = true := W_cons 427 2969 134217728 2 rfl rfl w11446 w11445
theorem w11449 : W 426 134217728 2 = true := W_cons 426 2963 134217728 2 rfl rfl w11448 w11447
theorem w11451 : W 425 134217728 2 = true := W_cons 425 2957 134217728 2 rfl rfl w11450 w11449
theorem w11453 : W 424 134217728 2 = true := W_cons 424 2953 134217728 2 rfl rfl w11452 w11451
theorem w11455 : W 423 134217728 2 = true := W_cons 423 2939 134217728 2 rfl rfl w11454 w11453
theorem w11457 : W 422 134217728 2 = true := W_cons 422 2927 134217728 2 rfl rfl w11456 w11455
theorem w11459 : W 421 134217728 2 = true := W_cons 421 2917 134217728 2 rfl rfl w11458 w11457
theorem w11461 : W 420 134217728 2 = true := W_cons 420 2909 134217728 2 rfl rfl w11460 w11459
theorem w11463 : W 419 134217728 2 = true := W_cons 419 2903 134217728 2 rfl rfl w11462 w11461
theorem w11465 : W 418 134217728 2 = true := W_cons 418 2897 134217728 2 rfl rfl w11464 w11463
theorem w11467 : W 417 134217728 2 = true := W_cons 417 2887 134217728 2 rfl rfl w11466 w11465
theorem w11469 : W 416 134217728 2 = true := W_cons 416 2879 134217728 2 rfl rfl w11468 w11467
theorem w11471 : W 415 134217728 2 = true := W_cons 415 2861 134217728 2 rfl rfl w11470 w11469
theorem w11473 : W 414 134217728 2 = true := W_cons 414 2857 134217728 2 rfl rfl w11472 w11471
theorem w11475 : W 413 134217728 2 = true := W_cons 413 2851 134217728 2 rfl rfl w11474 w11473
theorem w11477 : W 412 134217728 2 = true := W_cons 412 2843 134217728 2 rfl rfl w11476 w11475
theorem w11479 : W 411 134217728 2 = true := W_cons 411 2837 134217728 2 rfl rfl w11478 w11477
theorem w11481 : W 410 134217728 2 = true := W_cons 410 2833 134217728 2 rfl rfl w11480 w11479
theorem w11483 : W 409 134217728 2 = true := W_cons 409 2819 134217728 2 rfl rfl w11482 w11481
theorem w11485 : W 408 134217728 2 = true := W_cons 408 2803 134217728 2 rfl rfl w11484 w11483
theorem w11487 : W 407 134217728 2 = true := W_cons 407 2801 134217728 2 rfl rfl w11486 w11485
theorem w11489 : W 406 134217728 2 = true := W_cons 406 2797 134217728 2 rfl rfl w11488 w11487
theorem w11491 : W 405 134217728 2 = true := W_cons 405 2791 134217728 2 rfl rfl w11490 w11489
theorem w11493 : W 404 134217728 2 = true := W_cons 404 2789 134217728 2 rfl rfl w11492 w11491
theorem w11495 : W 403 134217728 2 = true := W_cons 403 2777 134217728 2 rfl rfl w11494 w11493
theorem w11497 : W 402 134217728 2 = true := W_cons 402 2767 134217728 2 rfl rfl w11496 w11495
theorem w11499 : W 401 134217728 2 = true := W_cons 401 2753 134217728 2 rfl rfl w11498 w11497
theorem w11501 : W 400 134217728 2 = true := W_cons 400 2749 134217728 2 rfl rfl w11500 w11499
theorem w11503 : W 399 134217728 2 = true := W_cons 399 2741 134217728 2 rfl rfl w11502 w11501
theorem w11505 : W 398 134217728 2 = true := W_cons 398 2731 134217728 2 rfl rfl w11504 w11503
theorem w11507 : W 397 134217728 2 = true := W_cons 397 2729 134217728 2 rfl rfl w11506 w11505
theorem w11509 : W 396 134217728 2 = true := W_cons 396 2719 134217728 2 rfl rfl w11508 w11507
theorem w11511 : W 395 134217728 2 = true := W_cons 395 2713 134217728 2 rfl rfl w11510 w11509
theorem w11513 : W 394 134217728 2 = true := W_cons 394 2711 134217728 2 rfl rfl w11512 w11511
theorem w11515 : W 393 134217728 2 = true := W_cons 393 2707 134217728 2 rfl rfl w11514 w11513
theorem w11517 : W 392 134217728 2 = true := W_cons 392 2699 134217728 2 rfl rfl w11516 w11515
theorem w11519 : W 391 134217728 2 = true := W_cons 391 2693 134217728 2 rfl rfl w11518 w11517
theorem w11521 : W 390 134217728 2 = true := W_cons 390 2689 134217728 2 rfl rfl w11520 w11519
theorem w11523 : W 389 134217728 2 = true := W_cons 389 2687 134217728 2 rfl rfl w11522 w11521
theorem w11525 : W 388 134217728 2 = true := W_cons 388 2683 134217728 2 rfl rfl w11524 w11523
theorem w11527 : W 387 134217728 2 = true := W_cons 387 2677 134217728 2 rfl rfl w11526 w11525
theorem w11529 : W 386 134217728 2 = true := W_cons 386 2671 134217728 2 rfl rfl w11528 w11527
theorem w11531 : W 385 134217728 2 = true := W_cons 385 2663 134217728 2 rfl rfl w11530 w11529
theorem w11533 : W 384 134217728 2 = true := W_cons 384 2659 134217728 2 rfl rfl w11532 w11531
theorem w11535 : W 383 134217728 2 = true := W_cons 383 2657 134217728 2 rfl rfl w11534 w11533
theorem w11537 : W 382 134217728 2 = true := W_cons 382 2647 134217728 2 rfl rfl w11536 w11535
theorem w11539 : W 381 134217728 2 = true := W_cons 381 2633 134217728 2 rfl rfl w11538 w11537
theorem w11541 : W 380 134217728 2 = true := W_cons 380 2621 134217728 2 rfl rfl w11540 w11539
theorem w11543 : W 379 134217728 2 = true := W_cons 379 2617 134217728 2 rfl rfl w11542 w11541
theorem w11545 : W 378 134217728 2 = true := W_cons 378 2609 134217728 2 rfl rfl w11544 w11543
theorem w11547 : W 377 134217728 2 = true := W_cons 377 2593 134217728 2 rfl rfl w11546 w11545
theorem w11549 : W 376 134217728 2 = true := W_cons 376 2591 134217728 2 rfl rfl w11548 w11547
theorem w11551 : W 375 134217728 2 = true := W_cons 375 2579 134217728 2 rfl rfl w11550 w11549
theorem w11553 : W 374 134217728 2 = true := W_cons 374 2557 134217728 2 rfl rfl w11552 w11551
theorem w11555 : W 373 134217728 2 = true := W_cons 373 2551 134217728 2 rfl rfl w11554 w11553
theorem w11557 : W 372 134217728 2 = true := W_cons 372 2549 134217728 2 rfl rfl w11556 w11555
theorem w11559 : W 371 134217728 2 = true := W_cons 371 2543 134217728 2 rfl rfl w11558 w11557
theorem w11561 : W 370 134217728 2 = true := W_cons 370 2539 134217728 2 rfl rfl w11560 w11559
theorem w11563 : W 369 134217728 2 = true := W_cons 369 2531 134217728 2 rfl rfl w11562 w11561
theorem w11565 : W 368 134217728 2 = true := W_cons 368 2521 134217728 2 rfl rfl w11564 w11563
theorem w11567 : W 367 134217728 2 = true := W_cons 367 2503 134217728 2 rfl rfl w11566 w11565
theorem w11569 : W 366 134217728 2 = true := W_cons 366 2477 134217728 2 rfl rfl w11568 w11567
theorem w11571 : W 365 134217728 2 = true := W_cons 365 2473 134217728 2 rfl rfl w11570 w11569
theorem w11573 : W 364 134217728 2 = true := W_cons 364 2467 134217728 2 rfl rfl w11572 w11571
theorem w11575 : W 363 134217728 2 = true := W_cons 363 2459 134217728 2 rfl rfl w11574 w11573
theorem w11577 : W 362 134217728 2 = true := W_cons 362 2447 134217728 2 rfl rfl w11576 w11575
theorem w11579 : W 361 134217728 2 = true := W_cons 361 2441 134217728 2 rfl rfl w11578 w11577
theorem w11581 : W 360 134217728 2 = true := W_cons 360 2437 134217728 2 rfl rfl w11580 w11579
theorem w11583 : W 359 134217728 2 = true := W_cons 359 2423 134217728 2 rfl rfl w11582 w11581
theorem w11585 : W 358 134217728 2 = true := W_cons 358 2417 134217728 2 rfl rfl w11584 w11583
theorem w11587 : W 357 134217728 2 = true := W_cons 357 2411 134217728 2 rfl rfl w11586 w11585
theorem w11589 : W 356 134217728 2 = true := W_cons 356 2399 134217728 2 rfl rfl w11588 w11587
theorem w11591 : W 355 134217728 2 = true := W_cons 355 2393 134217728 2 rfl rfl w11590 w11589
theorem w11593 : W 354 134217728 2 = true := W_cons 354 2389 134217728 2 rfl rfl w11592 w11591
theorem w11595 : W 353 134217728 2 = true := W_cons 353 2383 134217728 2 rfl rfl w11594 w11593
theorem w11597 : W 352 134217728 2 = true := W_cons 352 2381 134217728 2 rfl rfl w11596 w11595
theorem w11599 : W 351 134217728 2 = true := W_cons 351 2377 134217728 2 rfl rfl w11598 w11597
theorem w11601 : W 350 134217728 2 = true := W_cons 350 2371 134217728 2 rfl rfl w11600 w11599
theorem w11603 : W 349 134217728 2 = true := W_cons 349 2357 134217728 2 rfl rfl w11602 w11601
theorem w11605 : W 348 134217728 2 = true := W_cons 348 2351 134217728 2 rfl rfl w11604 w11603
theorem w11607 : W 347 134217728 2 = true := W_cons 347 2347 134217728 2 rfl rfl w11606 w11605
theorem w11609 : W 346 134217728 2 = true := W_cons 346 2341 134217728 2 rfl rfl w11608 w11607
theorem w11611 : W 345 134217728 2 = true := W_cons 345 2339 134217728 2 rfl rfl w11610 w11609
theorem w11613 : W 344 134217728 2 = true := W_cons 344 2333 134217728 2 rfl rfl w11612 w11611
theorem w11615 : W 343 134217728 2 = true := W_cons 343 2311 134217728 2 rfl rfl w11614 w11613
theorem w11617 : W 342 134217728 2 = true := W_cons 342 2309 134217728 2 rfl rfl w11616 w11615
theorem w11619 : W 341 134217728 2 = true := W_cons 341 2297 134217728 2 rfl rfl w11618 w11617
theorem w11621 : W 340 134217728 2 = true := W_cons 340 2293 134217728 2 rfl rfl w11620 w11619
theorem w11623 : W 339 134217728 2 = true := W_cons 339 2287 134217728 2 rfl rfl w11622 w11621
theorem w11625 : W 338 134217728 2 = true := W_cons 338 2281 134217728 2 rfl rfl w11624 w11623
theorem w11627 : W 337 134217728 2 = true := W_cons 337 2273 134217728 2 rfl rfl w11626 w11625
theorem w11629 : W 336 134217728 2 = true := W_cons 336 2269 134217728 2 rfl rfl w11628 w11627
theorem w11631 : W 335 134217728 2 = true := W_cons 335 2267 134217728 2 rfl rfl w11630 w11629
theorem w11633 : W 334 134217728 2 = true := W_cons 334 2251 134217728 2 rfl rfl w11632 w11631
theorem w11635 : W 333 134217728 2 = true := W_cons 333 2243 134217728 2 rfl rfl w11634 w11633
theorem w11637 : W 332 134217728 2 = true := W_cons 332 2239 134217728 2 rfl rfl w11636 w11635
theorem w11639 : W 331 134217728 2 = true := W_cons 331 2237 134217728 2 rfl rfl w11638 w11637
theorem w11641 : W 330 134217728 2 = true := W_cons 330 2221 134217728 2 rfl rfl w11640 w11639
theorem w11643 : W 329 134217728 2 = true := W_cons 329 2213 134217728 2 rfl rfl w11642 w11641
theorem w11645 : W 328 134217728 2 = true := W_cons 328 2207 134217728 2 rfl rfl w11644 w11643
theorem w11647 : W 327 134217728 2 = true := W_cons 327 2203 134217728 2 rfl rfl w11646 w11645
theorem w11649 : W 326 134217728 2 = true := W_cons 326 2179 134217728 2 rfl rfl w11648 w11647
theorem w11651 : W 325 134217728 2 = true := W_cons 325 2161 134217728 2 rfl rfl w11650 w11649
theorem w11653 : W 324 134217728 2 = true := W_cons 324 2153 134217728 2 rfl rfl w11652 w11651
theorem w11655 : W 323 134217728 2 = true := W_cons 323 2143 134217728 2 rfl rfl w11654 w11653
theorem w11657 : W 322 134217728 2 = true := W_cons 322 2141 134217728 2 rfl rfl w11656 w11655
theorem w11659 : W 321 134217728 2 = true := W_cons 321 2137 134217728 2 rfl rfl w11658 w11657
theorem w11661 : W 320 134217728 2 = true := W_cons 320 2131 134217728 2 rfl rfl w11660 w11659
theorem w11663 : W 319 134217728 2 = true := W_cons 319 2129 134217728 2 rfl rfl w11662 w11661
theorem w11665 : W 318 134217728 2 = true := W_cons 318 2113 134217728 2 rfl rfl w11664 w11663
theorem w11667 : W 317 134217728 2 = true := W_cons 317 2111 134217728 2 rfl rfl w11666 w11665
theorem w11669 : W 316 134217728 2 = true := W_cons 316 2099 134217728 2 rfl rfl w11668 w11667
theorem w11671 : W 315 134217728 2 = true := W_cons 315 2089 134217728 2 rfl rfl w11670 w11669
theorem w11673 : W 314 134217728 2 = true := W_cons 314 2087 134217728 2 rfl rfl w11672 w11671
theorem w11675 : W 313 134217728 2 = true := W_cons 313 2083 134217728 2 rfl rfl w11674 w11673
theorem w11677 : W 312 134217728 2 = true := W_cons 312 2081 134217728 2 rfl rfl w11676 w11675
theorem w11679 : W 311 134217728 2 = true := W_cons 311 2069 134217728 2 rfl rfl w11678 w11677
theorem w11681 : W 310 134217728 2 = true := W_cons 310 2063 134217728 2 rfl rfl w11680 w11679
theorem w11683 : W 309 134217728 2 = true := W_cons 309 2053 134217728 2 rfl rfl w11682 w11681
theorem w11685 : W 308 134217728 2 = true := W_cons 308 2039 134217728 2 rfl rfl w11684 w11683
theorem w11687 : W 307 134217728 2 = true := W_cons 307 2029 134217728 2 rfl rfl w11686 w11685
theorem w11689 : W 306 134217728 2 = true := W_cons 306 2027 134217728 2 rfl rfl w11688 w11687
theorem w11691 : W 305 134217728 2 = true := W_cons 305 2017 134217728 2 rfl rfl w11690 w11689
theorem w11693 : W 304 134217728 2 = true := W_cons 304 2011 134217728 2 rfl rfl w11692 w11691
theorem w11695 : W 303 134217728 2 = true := W_cons 303 2003 134217728 2 rfl rfl w11694 w11693
theorem w11697 : W 302 134217728 2 = true := W_cons 302 1999 134217728 2 rfl rfl w11696 w11695
theorem w11699 : W 301 134217728 2 = true := W_cons 301 1997 134217728 2 rfl rfl w11698 w11697
theorem w11701 : W 300 134217728 2 = true := W_cons 300 1993 134217728 2 rfl rfl w11700 w11699
theorem w11703 : W 299 134217728 2 = true := W_cons 299 1987 134217728 2 rfl rfl w11702 w11701
theorem w11705 : W 298 134217728 2 = true := W_cons 298 1979 134217728 2 rfl rfl w11704 w11703
theorem w11707 : W 297 134217728 2 = true := W_cons 297 1973 134217728 2 rfl rfl w11706 w11705
theorem w11709 : W 296 134217728 2 = true := W_cons 296 1951 134217728 2 rfl rfl w11708 w11707
theorem w11711 : W 295 134217728 2 = true := W_cons 295 1949 134217728 2 rfl rfl w11710 w11709
theorem w11713 : W 294 134217728 2 = true := W_cons 294 1933 134217728 2 rfl rfl w11712 w11711
theorem w11715 : W 293 134217728 2 = true := W_cons 293 1931 134217728 2 rfl rfl w11714 w11713
theorem w11717 : W 292 134217728 2 = true := W_cons 292 1913 134217728 2 rfl rfl w11716 w11715
theorem w11719 : W 291 134217728 2 = true := W_cons 291 1907 134217728 2 rfl rfl w11718 w11717
theorem w11721 : W 290 134217728 2 = true := W_cons 290 1901 134217728 2 rfl rfl w11720 w11719
theorem w11723 : W 289 134217728 2 = true := W_cons 289 1889 134217728 2 rfl rfl w11722 w11721
theorem w11725 : W 288 134217728 2 = true := W_cons 288 1879 134217728 2 rfl rfl w11724 w11723
theorem w11727 : W 287 134217728 2 = true := W_cons 287 1877 134217728 2 rfl rfl w11726 w11725
theorem w11729 : W 286 134217728 2 = true := W_cons 286 1873 134217728 2 rfl rfl w11728 w11727
theorem w11731 : W 285 134217728 2 = true := W_cons 285 1871 134217728 2 rfl rfl w11730 w11729
theorem w11733 : W 284 134217728 2 = true := W_cons 284 1867 134217728 2 rfl rfl w11732 w11731
theorem w11735 : W 283 134217728 2 = true := W_cons 283 1861 134217728 2 rfl rfl w11734 w11733
theorem w11737 : W 282 134217728 2 = true := W_cons 282 1847 134217728 2 rfl rfl w11736 w11735
theorem w11739 : W 281 134217728 2 = true := W_cons 281 1831 134217728 2 rfl rfl w11738 w11737
theorem w11741 : W 280 134217728 2 = true := W_cons 280 1823 134217728 2 rfl rfl w11740 w11739
theorem w11743 : W 279 134217728 2 = true := W_cons 279 1811 134217728 2 rfl rfl w11742 w11741
theorem w11745 : W 278 134217728 2 = true := W_cons 278 1801 134217728 2 rfl rfl w11744 w11743
theorem w11747 : W 277 134217728 2 = true := W_cons 277 1789 134217728 2 rfl rfl w11746 w11745
theorem w11749 : W 276 134217728 2 = true := W_cons 276 1787 134217728 2 rfl rfl w11748 w11747
theorem w11751 : W 275 134217728 2 = true := W_cons 275 1783 134217728 2 rfl rfl w11750 w11749
theorem w11753 : W 274 134217728 2 = true := W_cons 274 1777 134217728 2 rfl rfl w11752 w11751
theorem w11755 : W 273 134217728 2 = true := W_cons 273 1759 134217728 2 rfl rfl w11754 w11753
theorem w11757 : W 272 134217728 2 = true := W_cons 272 1753 134217728 2 rfl rfl w11756 w11755
theorem w11759 : W 271 134217728 2 = true := W_cons 271 1747 134217728 2 rfl rfl w11758 w11757
theorem w11761 : W 270 134217728 2 = true := W_cons 270 1741 134217728 2 rfl rfl w11760 w11759
theorem w11763 : W 269 134217728 2 = true := W_cons 269 1733 134217728 2 rfl rfl w11762 w11761
theorem w11765 : W 268 134217728 2 = true := W_cons 268 1723 134217728 2 rfl rfl w11764 w11763
theorem w11767 : W 267 134217728 2 = true := W_cons 267 1721 134217728 2 rfl rfl w11766 w11765
theorem w11769 : W 266 134217728 2 = true := W_cons 266 1709 134217728 2 rfl rfl w11768 w11767
theorem w11771 : W 265 134217728 2 = true := W_cons 265 1699 134217728 2 rfl rfl w11770 w11769
theorem w11773 : W 264 134217728 2 = true := W_cons 264 1697 134217728 2 rfl rfl w11772 w11771
theorem w11775 : W 263 134217728 2 = true := W_cons 263 1693 134217728 2 rfl rfl w11774 w11773
theorem w11777 : W 262 134217728 2 = true := W_cons 262 1669 134217728 2 rfl rfl w11776 w11775
theorem w11779 : W 261 134217728 2 = true := W_cons 261 1667 134217728 2 rfl rfl w11778 w11777
theorem w11781 : W 260 134217728 2 = true := W_cons 260 1663 134217728 2 rfl rfl w11780 w11779
theorem w11783 : W 259 134217728 2 = true := W_cons 259 1657 134217728 2 rfl rfl w11782 w11781
theorem w11785 : W 258 134217728 2 = true := W_cons 258 1637 134217728 2 rfl rfl w11784 w11783
theorem w11787 : W 257 134217728 2 = true := W_cons 257 1627 134217728 2 rfl rfl w11786 w11785
theorem w11789 : W 256 134217728 2 = true := W_cons 256 1621 134217728 2 rfl rfl w11788 w11787
theorem w11791 : W 255 134217728 2 = true := W_cons 255 1619 134217728 2 rfl rfl w11790 w11789
theorem w11793 : W 254 134217728 2 = true := W_cons 254 1613 134217728 2 rfl rfl w11792 w11791
theorem w11795 : W 253 134217728 2 = true := W_cons 253 1609 134217728 2 rfl rfl w11794 w11793
theorem w11797 : W 252 134217728 2 = true := W_cons 252 1607 134217728 2 rfl rfl w11796 w11795
theorem w11799 : W 251 134217728 2 = true := W_cons 251 1601 134217728 2 rfl rfl w11798 w11797
theorem w11801 : W 250 134217728 2 = true := W_cons 250 1597 134217728 2 rfl rfl w11800 w11799
theorem w11803 : W 249 134217728 2 = true := W_cons 249 1583 134217728 2 rfl rfl w11802 w11801
theorem w11805 : W 248 134217728 2 = true := W_cons 248 1579 134217728 2 rfl rfl w11804 w11803
theorem w11807 : W 247 134217728 2 = true := W_cons 247 1571 134217728 2 rfl rfl w11806 w11805
theorem w11809 : W 246 134217728 2 = true := W_cons 246 1567 134217728 2 rfl rfl w11808 w11807
theorem w11811 : W 245 134217728 2 = true := W_cons 245 1559 134217728 2 rfl rfl w11810 w11809
theorem w11813 : W 244 134217728 2 = true := W_cons 244 1553 134217728 2 rfl rfl w11812 w11811
theorem w11815 : W 243 134217728 2 = true := W_cons 243 1549 134217728 2 rfl rfl w11814 w11813
theorem w11817 : W 242 134217728 2 = true := W_cons 242 1543 134217728 2 rfl rfl w11816 w11815
theorem w11819 : W 241 134217728 2 = true := W_cons 241 1531 134217728 2 rfl rfl w11818 w11817
theorem w11821 : W 240 134217728 2 = true := W_cons 240 1523 134217728 2 rfl rfl w11820 w11819
theorem w11823 : W 239 134217728 2 = true := W_cons 239 1511 134217728 2 rfl rfl w11822 w11821
theorem w11825 : W 238 134217728 2 = true := W_cons 238 1499 134217728 2 rfl rfl w11824 w11823
theorem w11827 : W 237 134217728 2 = true := W_cons 237 1493 134217728 2 rfl rfl w11826 w11825
theorem w11829 : W 236 134217728 2 = true := W_cons 236 1489 134217728 2 rfl rfl w11828 w11827
theorem w11831 : W 235 134217728 2 = true := W_cons 235 1487 134217728 2 rfl rfl w11830 w11829
theorem w11833 : W 234 134217728 2 = true := W_cons 234 1483 134217728 2 rfl rfl w11832 w11831
theorem w11835 : W 233 134217728 2 = true := W_cons 233 1481 134217728 2 rfl rfl w11834 w11833
theorem w11837 : W 232 134217728 2 = true := W_cons 232 1471 134217728 2 rfl rfl w11836 w11835
theorem w11839 : W 231 134217728 2 = true := W_cons 231 1459 134217728 2 rfl rfl w11838 w11837
theorem w11841 : W 230 134217728 2 = true := W_cons 230 1453 134217728 2 rfl rfl w11840 w11839
theorem w11843 : W 229 134217728 2 = true := W_cons 229 1451 134217728 2 rfl rfl w11842 w11841
theorem w11845 : W 228 134217728 2 = true := W_cons 228 1447 134217728 2 rfl rfl w11844 w11843
theorem w11847 : W 227 134217728 2 = true := W_cons 227 1439 134217728 2 rfl rfl w11846 w11845
theorem w11849 : W 226 134217728 2 = true := W_cons 226 1433 134217728 2 rfl rfl w11848 w11847
theorem w11851 : W 225 134217728 2 = true := W_cons 225 1429 134217728 2 rfl rfl w11850 w11849
theorem w11853 : W 224 134217728 2 = true := W_cons 224 1427 134217728 2 rfl rfl w11852 w11851
theorem w11855 : W 223 134217728 2 = true := W_cons 223 1423 134217728 2 rfl rfl w11854 w11853
theorem w11857 : W 222 134217728 2 = true := W_cons 222 1409 134217728 2 rfl rfl w11856 w11855
theorem w11859 : W 221 134217728 2 = true := W_cons 221 1399 134217728 2 rfl rfl w11858 w11857
theorem w11861 : W 220 134217728 2 = true := W_cons 220 1381 134217728 2 rfl rfl w11860 w11859
theorem w11863 : W 219 134217728 2 = true := W_cons 219 1373 134217728 2 rfl rfl w11862 w11861
theorem w11865 : W 218 134217728 2 = true := W_cons 218 1367 134217728 2 rfl rfl w11864 w11863
theorem w11867 : W 217 134217728 2 = true := W_cons 217 1361 134217728 2 rfl rfl w11866 w11865
theorem w11869 : W 216 134217728 2 = true := W_cons 216 1327 134217728 2 rfl rfl w11868 w11867
theorem w11871 : W 215 134217728 2 = true := W_cons 215 1321 134217728 2 rfl rfl w11870 w11869
theorem w11873 : W 214 134217728 2 = true := W_cons 214 1319 134217728 2 rfl rfl w11872 w11871
theorem w11875 : W 213 134217728 2 = true := W_cons 213 1307 134217728 2 rfl rfl w11874 w11873
theorem w11877 : W 212 134217728 2 = true := W_cons 212 1303 134217728 2 rfl rfl w11876 w11875
theorem w11879 : W 211 134217728 2 = true := W_cons 211 1301 134217728 2 rfl rfl w11878 w11877
theorem w11881 : W 210 134217728 2 = true := W_cons 210 1297 134217728 2 rfl rfl w11880 w11879
theorem w11883 : W 209 134217728 2 = true := W_cons 209 1291 134217728 2 rfl rfl w11882 w11881
theorem w11885 : W 208 134217728 2 = true := W_cons 208 1289 134217728 2 rfl rfl w11884 w11883
theorem w11887 : W 207 134217728 2 = true := W_cons 207 1283 134217728 2 rfl rfl w11886 w11885
theorem w11889 : W 206 134217728 2 = true := W_cons 206 1279 134217728 2 rfl rfl w11888 w11887
theorem w11891 : W 205 134217728 2 = true := W_cons 205 1277 134217728 2 rfl rfl w11890 w11889
theorem w11893 : W 204 134217728 2 = true := W_cons 204 1259 134217728 2 rfl rfl w11892 w11891
theorem w11895 : W 203 134217728 2 = true := W_cons 203 1249 134217728 2 rfl rfl w11894 w11893
theorem w11897 : W 202 134217728 2 = true := W_cons 202 1237 134217728 2 rfl rfl w11896 w11895
theorem w11899 : W 201 134217728 2 = true := W_cons 201 1231 134217728 2 rfl rfl w11898 w11897
theorem w11901 : W 200 134217728 2 = true := W_cons 200 1229 134217728 2 rfl rfl w11900 w11899
theorem w11903 : W 199 134217728 2 = true := W_cons 199 1223 134217728 2 rfl rfl w11902 w11901
theorem w11905 : W 198 134217728 2 = true := W_cons 198 1217 134217728 2 rfl rfl w11904 w11903
theorem w11907 : W 197 134217728 2 = true := W_cons 197 1213 134217728 2 rfl rfl w11906 w11905
theorem w11909 : W 196 134217728 2 = true := W_cons 196 1201 134217728 2 rfl rfl w11908 w11907
theorem w11911 : W 195 134217728 2 = true := W_cons 195 1193 134217728 2 rfl rfl w11910 w11909
theorem w11913 : W 194 134217728 2 = true := W_cons 194 1187 134217728 2 rfl rfl w11912 w11911
theorem w11915 : W 193 134217728 2 = true := W_cons 193 1181 134217728 2 rfl rfl w11914 w11913
theorem w11917 : W 192 134217728 2 = true := W_cons 192 1171 134217728 2 rfl rfl w11916 w11915
theorem w11919 : W 191 134217728 2 = true := W_cons 191 1163 134217728 2 rfl rfl w11918 w11917
theorem w11921 : W 190 134217728 2 = true := W_cons 190 1153 134217728 2 rfl rfl w11920 w11919
theorem w11923 : W 189 134217728 2 = true := W_cons 189 1151 134217728 2 rfl rfl w11922 w11921
theorem w11925 : W 188 134217728 2 = true := W_cons 188 1129 134217728 2 rfl rfl w11924 w11923
theorem w11927 : W 187 134217728 2 = true := W_cons 187 1123 134217728 2 rfl rfl w11926 w11925
theorem w11929 : W 186 134217728 2 = true := W_cons 186 1117 134217728 2 rfl rfl w11928 w11927
theorem w11931 : W 185 134217728 2 = true := W_cons 185 1109 134217728 2 rfl rfl w11930 w11929
theorem w11933 : W 184 134217728 2 = true := W_cons 184 1103 134217728 2 rfl rfl w11932 w11931
theorem w11935 : W 183 134217728 2 = true := W_cons 183 1097 134217728 2 rfl rfl w11934 w11933
theorem w11937 : W 182 134217728 2 = true := W_cons 182 1093 134217728 2 rfl rfl w11936 w11935
theorem w11939 : W 181 134217728 2 = true := W_cons 181 1091 134217728 2 rfl rfl w11938 w11937
theorem w11941 : W 180 134217728 2 = true := W_cons 180 1087 134217728 2 rfl rfl w11940 w11939
theorem w11943 : W 179 134217728 2 = true := W_cons 179 1069 134217728 2 rfl rfl w11942 w11941
theorem w11945 : W 178 134217728 2 = true := W_cons 178 1063 134217728 2 rfl rfl w11944 w11943
theorem w11947 : W 177 134217728 2 = true := W_cons 177 1061 134217728 2 rfl rfl w11946 w11945
theorem w11949 : W 176 134217728 2 = true := W_cons 176 1051 134217728 2 rfl rfl w11948 w11947
theorem w11951 : W 175 134217728 2 = true := W_cons 175 1049 134217728 2 rfl rfl w11950 w11949
theorem w11953 : W 174 134217728 2 = true := W_cons 174 1039 134217728 2 rfl rfl w11952 w11951
theorem w11955 : W 173 134217728 2 = true := W_cons 173 1033 134217728 2 rfl rfl w11954 w11953
theorem w11957 : W 172 134217728 2 = true := W_cons 172 1031 134217728 2 rfl rfl w11956 w11955
theorem w11959 : W 171 134217728 2 = true := W_cons 171 1021 134217728 2 rfl rfl w11958 w11957
theorem w11961 : W 170 134217728 2 = true := W_cons 170 1019 134217728 2 rfl rfl w11960 w11959
theorem w11963 : W 169 134217728 2 = true := W_cons 169 1013 134217728 2 rfl rfl w11962 w11961
theorem w11965 : W 168 134217728 2 = true := W_cons 168 1009 134217728 2 rfl rfl w11964 w11963
theorem w11967 : W 167 134217728 2 = true := W_cons 167 997 134217728 2 rfl rfl w11966 w11965
theorem w11969 : W 166 134217728 2 = true := W_cons 166 991 134217728 2 rfl rfl w11968 w11967
theorem w11971 : W 165 134217728 2 = true := W_cons 165 983 134217728 2 rfl rfl w11970 w11969
theorem w11973 : W 164 134217728 2 = true := W_cons 164 977 134217728 2 rfl rfl w11972 w11971
theorem w11975 : W 163 134217728 2 = true := W_cons 163 971 134217728 2 rfl rfl w11974 w11973
theorem w11977 : W 162 134217728 2 = true := W_cons 162 967 134217728 2 rfl rfl w11976 w11975
theorem w11979 : W 161 134217728 2 = true := W_cons 161 953 134217728 2 rfl rfl w11978 w11977
theorem w11981 : W 160 134217728 2 = true := W_cons 160 947 134217728 2 rfl rfl w11980 w11979
theorem w11983 : W 159 134217728 2 = true := W_cons 159 941 134217728 2 rfl rfl w11982 w11981
theorem w11985 : W 158 134217728 2 = true := W_cons 158 937 134217728 2 rfl rfl w11984 w11983
theorem w11987 : W 157 134217728 2 = true := W_cons 157 929 134217728 2 rfl rfl w11986 w11985
theorem w11989 : W 156 134217728 2 = true := W_cons 156 919 134217728 2 rfl rfl w11988 w11987
theorem w11991 : W 155 134217728 2 = true := W_cons 155 911 134217728 2 rfl rfl w11990 w11989
theorem w11993 : W 154 134217728 2 = true := W_cons 154 907 134217728 2 rfl rfl w11992 w11991
theorem w11995 : W 153 134217728 2 = true := W_cons 153 887 134217728 2 rfl rfl w11994 w11993
theorem w11997 : W 152 134217728 2 = true := W_cons 152 883 134217728 2 rfl rfl w11996 w11995
theorem w11999 : W 151 134217728 2 = true := W_cons 151 881 134217728 2 rfl rfl w11998 w11997
theorem w12001 : W 150 134217728 2 = true := W_cons 150 877 134217728 2 rfl rfl w12000 w11999
theorem w12003 : W 149 134217728 2 = true := W_cons 149 863 134217728 2 rfl rfl w12002 w12001
theorem w12005 : W 148 134217728 2 = true := W_cons 148 859 134217728 2 rfl rfl w12004 w12003
theorem w12007 : W 147 134217728 2 = true := W_cons 147 857 134217728 2 rfl rfl w12006 w12005
theorem w12009 : W 146 134217728 2 = true := W_cons 146 853 134217728 2 rfl rfl w12008 w12007
theorem w12011 : W 145 134217728 2 = true := W_cons 145 839 134217728 2 rfl rfl w12010 w12009
theorem w12013 : W 144 134217728 2 = true := W_cons 144 829 134217728 2 rfl rfl w12012 w12011
theorem w12015 : W 143 134217728 2 = true := W_cons 143 827 134217728 2 rfl rfl w12014 w12013
theorem w12017 : W 142 134217728 2 = true := W_cons 142 823 134217728 2 rfl rfl w12016 w12015
theorem w12019 : W 141 134217728 2 = true := W_cons 141 821 134217728 2 rfl rfl w12018 w12017
theorem w12021 : W 140 134217728 2 = true := W_cons 140 811 134217728 2 rfl rfl w12020 w12019
theorem w12023 : W 139 134217728 2 = true := W_cons 139 809 134217728 2 rfl rfl w12022 w12021
theorem w12025 : W 138 134217728 2 = true := W_cons 138 797 134217728 2 rfl rfl w12024 w12023
theorem w12027 : W 137 134217728 2 = true := W_cons 137 787 134217728 2 rfl rfl w12026 w12025
theorem w12029 : W 136 134217728 2 = true := W_cons 136 773 134217728 2 rfl rfl w12028 w12027
theorem w12031 : W 135 134217728 2 = true := W_cons 135 769 134217728 2 rfl rfl w12030 w12029
theorem w12033 : W 134 134217728 2 = true := W_cons 134 761 134217728 2 rfl rfl w12032 w12031
theorem w12035 : W 133 134217728 2 = true := W_cons 133 757 134217728 2 rfl rfl w12034 w12033
theorem w12037 : W 132 134217728 2 = true := W_cons 132 751 134217728 2 rfl rfl w12036 w12035
theorem w12039 : W 131 134217728 2 = true := W_cons 131 743 134217728 2 rfl rfl w12038 w12037
theorem w12041 : W 130 134217728 2 = true := W_cons 130 739 134217728 2 rfl rfl w12040 w12039
theorem w12043 : W 129 134217728 2 = true := W_cons 129 733 134217728 2 rfl rfl w12042 w12041
theorem w12045 : W 128 134217728 2 = true := W_cons 128 727 134217728 2 rfl rfl w12044 w12043
theorem w12047 : W 127 134217728 2 = true := W_cons 127 719 134217728 2 rfl rfl w12046 w12045
theorem w12049 : W 126 134217728 2 = true := W_cons 126 709 134217728 2 rfl rfl w12048 w12047
theorem w12051 : W 125 134217728 2 = true := W_cons 125 701 134217728 2 rfl rfl w12050 w12049
theorem w12053 : W 124 134217728 2 = true := W_cons 124 691 134217728 2 rfl rfl w12052 w12051
theorem w12055 : W 123 134217728 2 = true := W_cons 123 683 134217728 2 rfl rfl w12054 w12053
theorem w12057 : W 122 134217728 2 = true := W_cons 122 677 134217728 2 rfl rfl w12056 w12055
theorem w12059 : W 121 134217728 2 = true := W_cons 121 673 134217728 2 rfl rfl w12058 w12057
theorem w12061 : W 120 134217728 2 = true := W_cons 120 661 134217728 2 rfl rfl w12060 w12059
theorem w12063 : W 119 134217728 2 = true := W_cons 119 659 134217728 2 rfl rfl w12062 w12061
theorem w12065 : W 118 134217728 2 = true := W_cons 118 653 134217728 2 rfl rfl w12064 w12063
theorem w12067 : W 117 134217728 2 = true := W_cons 117 647 134217728 2 rfl rfl w12066 w12065
theorem w12069 : W 116 134217728 2 = true := W_cons 116 643 134217728 2 rfl rfl w12068 w12067
theorem w12071 : W 115 134217728 2 = true := W_cons 115 641 134217728 2 rfl rfl w12070 w12069
theorem w12073 : W 114 134217728 2 = true := W_cons 114 631 134217728 2 rfl rfl w12072 w12071
theorem w12075 : W 113 134217728 2 = true := W_cons 113 619 134217728 2 rfl rfl w12074 w12073
theorem w12077 : W 112 134217728 2 = true := W_cons 112 617 134217728 2 rfl rfl w12076 w12075
theorem w12079 : W 111 134217728 2 = true := W_cons 111 613 134217728 2 rfl rfl w12078 w12077
theorem w12081 : W 110 134217728 2 = true := W_cons 110 607 134217728 2 rfl rfl w12080 w12079
theorem w12083 : W 109 134217728 2 = true := W_cons 109 601 134217728 2 rfl rfl w12082 w12081
theorem w12085 : W 108 134217728 2 = true := W_cons 108 599 134217728 2 rfl rfl w12084 w12083
theorem w12087 : W 107 134217728 2 = true := W_cons 107 593 134217728 2 rfl rfl w12086 w12085
theorem w12089 : W 106 134217728 2 = true := W_cons 106 587 134217728 2 rfl rfl w12088 w12087
theorem w12091 : W 105 134217728 2 = true := W_cons 105 577 134217728 2 rfl rfl w12090 w12089
theorem w12093 : W 104 134217728 2 = true := W_cons 104 571 134217728 2 rfl rfl w12092 w12091
theorem w12095 : W 103 134217728 2 = true := W_cons 103 569 134217728 2 rfl rfl w12094 w12093
theorem w12097 : W 102 134217728 2 = true := W_cons 102 563 134217728 2 rfl rfl w12096 w12095
theorem w12099 : W 101 134217728 2 = true := W_cons 101 557 134217728 2 rfl rfl w12098 w12097
theorem w12101 : W 100 134217728 2 = true := W_cons 100 547 134217728 2 rfl rfl w12100 w12099
theorem w12103 : W 99 134217728 2 = true := W_cons 99 541 134217728 2 rfl rfl w12102 w12101
theorem w12105 : W 98 134217728 2 = true := W_cons 98 523 134217728 2 rfl rfl w12104 w12103
theorem w12107 : W 97 134217728 2 = true := W_cons 97 521 134217728 2 rfl rfl w12106 w12105
theorem w12109 : W 96 134217728 2 = true := W_cons 96 509 134217728 2 rfl rfl w12108 w12107
theorem w12111 : W 95 134217728 2 = true := W_cons 95 503 134217728 2 rfl rfl w12110 w12109
theorem w12113 : W 94 134217728 2 = true := W_cons 94 499 134217728 2 rfl rfl w12112 w12111
theorem w12115 : W 93 134217728 2 = true := W_cons 93 491 134217728 2 rfl rfl w12114 w12113
theorem w12117 : W 92 134217728 2 = true := W_cons 92 487 134217728 2 rfl rfl w12116 w12115
theorem w12119 : W 91 134217728 2 = true := W_cons 91 479 134217728 2 rfl rfl w12118 w12117
theorem w12121 : W 90 134217728 2 = true := W_cons 90 467 134217728 2 rfl rfl w12120 w12119
theorem w12123 : W 89 134217728 2 = true := W_cons 89 463 134217728 2 rfl rfl w12122 w12121
theorem w12125 : W 88 134217728 2 = true := W_cons 88 461 134217728 2 rfl rfl w12124 w12123
theorem w12127 : W 87 134217728 2 = true := W_cons 87 457 134217728 2 rfl rfl w12126 w12125
theorem w12129 : W 86 134217728 2 = true := W_cons 86 449 134217728 2 rfl rfl w12128 w12127
theorem w12131 : W 85 134217728 2 = true := W_cons 85 443 134217728 2 rfl rfl w12130 w12129
theorem w12133 : W 84 134217728 2 = true := W_cons 84 439 134217728 2 rfl rfl w12132 w12131
theorem w12135 : W 83 134217728 2 = true := W_cons 83 433 134217728 2 rfl rfl w12134 w12133
theorem w12137 : W 82 134217728 2 = true := W_cons 82 431 134217728 2 rfl rfl w12136 w12135
theorem w12139 : W 81 134217728 2 = true := W_cons 81 421 134217728 2 rfl rfl w12138 w12137
theorem w12141 : W 80 134217728 2 = true := W_cons 80 419 134217728 2 rfl rfl w12140 w12139
theorem w12143 : W 79 134217728 2 = true := W_cons 79 409 134217728 2 rfl rfl w12142 w12141
theorem w12145 : W 78 134217728 2 = true := W_cons 78 401 134217728 2 rfl rfl w12144 w12143
theorem w12147 : W 77 134217728 2 = true := W_cons 77 397 134217728 2 rfl rfl w12146 w12145
theorem w12149 : W 76 134217728 2 = true := W_cons 76 389 134217728 2 rfl rfl w12148 w12147
theorem w12151 : W 75 134217728 2 = true := W_cons 75 383 134217728 2 rfl rfl w12150 w12149
theorem w12153 : W 74 134217728 2 = true := W_cons 74 379 134217728 2 rfl rfl w12152 w12151
theorem w12155 : W 73 134217728 2 = true := W_cons 73 373 134217728 2 rfl rfl w12154 w12153
theorem w12157 : W 72 134217728 2 = true := W_cons 72 367 134217728 2 rfl rfl w12156 w12155
theorem w12159 : W 71 134217728 2 = true := W_cons 71 359 134217728 2 rfl rfl w12158 w12157
theorem w12161 : W 70 134217728 2 = true := W_cons 70 353 134217728 2 rfl rfl w12160 w12159
theorem w12163 : W 69 134217728 2 = true := W_cons 69 349 134217728 2 rfl rfl w12162 w12161
theorem w12165 : W 68 134217728 2 = true := W_cons 68 347 134217728 2 rfl rfl w12164 w12163
theorem w12167 : W 67 134217728 2 = true := W_cons 67 337 134217728 2 rfl rfl w12166 w12165
theorem w12169 : W 66 134217728 2 = true := W_cons 66 331 134217728 2 rfl rfl w12168 w12167
theorem w12171 : W 65 134217728 2 = true := W_cons 65 317 134217728 2 rfl rfl w12170 w12169
theorem w12173 : W 64 134217728 2 = true := W_cons 64 313 134217728 2 rfl rfl w12172 w12171
theorem w12175 : W 63 134217728 2 = true := W_cons 63 311 134217728 2 rfl rfl w12174 w12173
theorem w12177 : W 62 134217728 2 = true := W_cons 62 307 134217728 2 rfl rfl w12176 w12175
theorem w12179 : W 61 134217728 2 = true := W_cons 61 293 134217728 2 rfl rfl w12178 w12177
theorem w12181 : W 60 134217728 2 = true := W_cons 60 283 134217728 2 rfl rfl w12180 w12179
theorem w12183 : W 59 134217728 2 = true := W_cons 59 281 134217728 2 rfl rfl w12182 w12181
theorem w12185 : W 58 134217728 2 = true := W_cons 58 277 134217728 2 rfl rfl w12184 w12183
theorem w12187 : W 57 134217728 2 = true := W_cons 57 271 134217728 2 rfl rfl w12186 w12185
theorem w12189 : W 56 134217728 2 = true := W_cons 56 269 134217728 2 rfl rfl w12188 w12187
theorem w12191 : W 55 134217728 2 = true := W_cons 55 263 134217728 2 rfl rfl w12190 w12189
theorem w12193 : W 54 134217728 2 = true := W_cons 54 257 134217728 2 rfl rfl w12192 w12191
theorem w12195 : W 53 134217728 2 = true := W_cons 53 251 134217728 2 rfl rfl w12194 w12193
theorem w12197 : W 52 134217728 2 = true := W_cons 52 241 134217728 2 rfl rfl w12196 w12195
theorem w12199 : W 51 134217728 2 = true := W_cons 51 239 134217728 2 rfl rfl w12198 w12197
theorem w12201 : W 50 134217728 2 = true := W_cons 50 233 134217728 2 rfl rfl w12200 w12199
theorem w12203 : W 49 134217728 2 = true := W_cons 49 229 134217728 2 rfl rfl w12202 w12201
theorem w12205 : W 48 134217728 2 = true := W_cons 48 227 134217728 2 rfl rfl w12204 w12203
theorem w12207 : W 47 134217728 2 = true := W_cons 47 223 134217728 2 rfl rfl w12206 w12205
theorem w12209 : W 46 134217728 2 = true := W_cons 46 211 134217728 2 rfl rfl w12208 w12207
theorem w12211 : W 45 134217728 2 = true := W_cons 45 199 134217728 2 rfl rfl w12210 w12209
theorem w12213 : W 44 134217728 2 = true := W_cons 44 197 134217728 2 rfl rfl w12212 w12211
theorem w12215 : W 43 134217728 2 = true := W_cons 43 193 134217728 2 rfl rfl w12214 w12213
theorem w12217 : W 42 134217728 2 = true := W_cons 42 191 134217728 2 rfl rfl w12216 w12215
theorem w12219 : W 41 134217728 2 = true := W_cons 41 181 134217728 2 rfl rfl w12218 w12217
theorem w12221 : W 40 134217728 2 = true := W_cons 40 179 134217728 2 rfl rfl w12220 w12219
theorem w12223 : W 39 134217728 2 = true := W_cons 39 173 134217728 2 rfl rfl w12222 w12221
theorem w12225 : W 38 134217728 2 = true := W_cons 38 167 134217728 2 rfl rfl w12224 w12223
theorem w12227 : W 37 134217728 2 = true := W_cons 37 163 134217728 2 rfl rfl w12226 w12225
theorem w12229 : W 36 134217728 2 = true := W_cons 36 157 134217728 2 rfl rfl w12228 w12227
theorem w12231 : W 35 134217728 2 = true := W_cons 35 151 134217728 2 rfl rfl w12230 w12229
theorem w12233 : W 34 134217728 2 = true := W_cons 34 149 134217728 2 rfl rfl w12232 w12231
theorem w12235 : W 33 134217728 2 = true := W_cons 33 139 134217728 2 rfl rfl w12234 w12233
theorem w12237 : W 32 134217728 2 = true := W_cons 32 137 134217728 2 rfl rfl w12236 w12235
theorem w12239 : W 31 134217728 2 = true := W_cons 31 131 134217728 2 rfl rfl w12238 w12237
theorem w12241 : W 30 134217728 2 = true := W_cons 30 127 134217728 2 rfl rfl w12240 w12239
theorem w12243 : W 29 134217728 2 = true := W_cons 29 113 134217728 2 rfl rfl w12242 w12241
theorem w12245 : W 28 134217728 2 = true := W_cons 28 109 134217728 2 rfl rfl w12244 w12243
theorem w12247 : W 27 134217728 2 = true := W_cons 27 107 134217728 2 rfl rfl w12246 w12245
theorem w12249 : W 26 134217728 2 = true := W_cons 26 103 134217728 2 rfl rfl w12248 w12247
theorem w12251 : W 25 134217728 2 = true := W_cons 25 101 134217728 2 rfl rfl w12250 w12249
theorem w12253 : W 24 134217728 2 = true := W_cons 24 97 134217728 2 rfl rfl w12252 w12251
theorem w12255 : W 23 134217728 2 = true := W_cons 23 89 134217728 2 rfl rfl w12254 w12253
theorem w12257 : W 22 134217728 2 = true := W_cons 22 83 134217728 2 rfl rfl w12256 w12255
theorem w12259 : W 21 134217728 2 = true := W_cons 21 79 134217728 2 rfl rfl w12258 w12257
theorem w12261 : W 20 134217728 2 = true := W_cons 20 73 134217728 2 rfl rfl w12260 w12259
theorem w12263 : W 19 134217728 2 = true := W_cons 19 71 134217728 2 rfl rfl w12262 w12261
theorem w12265 : W 18 134217728 2 = true := W_cons 18 67 134217728 2 rfl rfl w12264 w12263
theorem w12267 : W 17 134217728 2 = true := W_cons 17 61 134217728 2 rfl rfl w12266 w12265
theorem w12269 : W 16 134217728 2 = true := W_cons 16 59 134217728 2 rfl rfl w12268 w12267
theorem w12271 : W 15 134217728 2 = true := W_cons 15 53 134217728 2 rfl rfl w12270 w12269
theorem w12273 : W 14 134217728 2 = true := W_cons 14 47 134217728 2 rfl rfl w12272 w12271
theorem w12275 : W 13 134217728 2 = true := W_cons 13 43 134217728 2 rfl rfl w12274 w12273
theorem w12277 : W 12 134217728 2 = true := W_cons 12 41 134217728 2 rfl rfl w12276 w12275
theorem w12279 : W 11 134217728 2 = true := W_cons 11 37 134217728 2 rfl rfl w12278 w12277
theorem w12281 : W 10 134217728 2 = true := W_cons 10 31 134217728 2 rfl rfl w12280 w12279
theorem w12283 : W 9 134217728 2 = true := W_cons 9 29 134217728 2 rfl rfl w12282 w12281
theorem w12285 : W 8 134217728 2 = true := W_cons 8 23 134217728 2 rfl rfl w12284 w12283
theorem w12287 : W 7 134217728 2 = true := W_cons 7 19 134217728 2 rfl rfl w12286 w12285
theorem w12289 : W 6 134217728 2 = true := W_cons 6 17 134217728 2 rfl rfl w12288 w12287
theorem w12291 : W 5 134217728 2 = true := W_cons 5 13 134217728 2 rfl rfl w12290 w12289
theorem w12293 : W 4 134217728 2 = true := W_cons 4 11 134217728 2 rfl rfl w12292 w12291
theorem w12295 : W 3 134217728 2 = true := W_cons 3 7 134217728 2 rfl rfl w12294 w12293
theorem w12296 : W 2 134217728 2 = true := W_cons 2 5 134217728 2 rfl rfl w11404 w12295
theorem w12297 : W 1 134217728 2 = true := W_cons 1 3 134217728 2 rfl rfl w11401 w12296
theorem w12300 : W 3 805306368 6 = true := W_cons 3 7 805306368 6 rfl rfl w12298 w12299
theorem w12302 : W 2 805306368 6 = true := W_cons 2 5 805306368 6 rfl rfl w12301 w12300
theorem w12304 : PW 1 3 2 64 805306368 = true := PW_step 1 3 2 63 805306368 rfl w12302 w12303
theorem w12307 : W 202 268435456 2 = true := W_cons 202 1237 268435456 2 rfl rfl w12305 w12306
theorem w12309 : W 201 268435456 2 = true := W_cons 201 1231 268435456 2 rfl rfl w12308 w12307
theorem w12311 : W 200 268435456 2 = true := W_cons 200 1229 268435456 2 rfl rfl w12310 w12309
theorem w12313 : W 199 268435456 2 = true := W_cons 199 1223 268435456 2 rfl rfl w12312 w12311
theorem w12315 : W 198 268435456 2 = true := W_cons 198 1217 268435456 2 rfl rfl w12314 w12313
theorem w12317 : W 197 268435456 2 = true := W_cons 197 1213 268435456 2 rfl rfl w12316 w12315
theorem w12319 : W 196 268435456 2 = true := W_cons 196 1201 268435456 2 rfl rfl w12318 w12317
theorem w12321 : W 195 268435456 2 = true := W_cons 195 1193 268435456 2 rfl rfl w12320 w12319
theorem w12323 : W 194 268435456 2 = true := W_cons 194 1187 268435456 2 rfl rfl w12322 w12321
theorem w12325 : W 193 268435456 2 = true := W_cons 193 1181 268435456 2 rfl rfl w12324 w12323
theorem w12327 : W 192 268435456 2 = true := W_cons 192 1171 268435456 2 rfl rfl w12326 w12325
theorem w12329 : W 191 268435456 2 = true := W_cons 191 1163 268435456 2 rfl rfl w12328 w12327
theorem w12331 : W 190 268435456 2 = true := W_cons 190 1153 268435456 2 rfl rfl w12330 w12329
theorem w12333 : W 189 268435456 2 = true := W_cons 189 1151 268435456 2 rfl rfl w12332 w12331
theorem w12335 : W 188 268435456 2 = true := W_cons 188 1129 268435456 2 rfl rfl w12334 w12333
theorem w12337 : W 187 268435456 2 = true := W_cons 187 1123 268435456 2 rfl rfl w12336 w12335
theorem w12339 : W 186 268435456 2 = true := W_cons 186 1117 268435456 2 rfl rfl w12338 w12337
theorem w12341 : W 185 268435456 2 = true := W_cons 185 1109 268435456 2 rfl rfl w12340 w12339
theorem w12343 : W 184 268435456 2 = true := W_cons 184 1103 268435456 2 rfl rfl w12342 w12341
theorem w12345 : W 183 268435456 2 = true := W_cons 183 1097 268435456 2 rfl rfl w12344 w12343
theorem w12347 : W 182 268435456 2 = true := W_cons 182 1093 268435456 2 rfl rfl w12346 w12345
theorem w12349 : W 181 268435456 2 = true := W_cons 181 1091 268435456 2 rfl rfl w12348 w12347
theorem w12351 : W 180 268435456 2 = true := W_cons 180 1087 268435456 2 rfl rfl w12350 w12349
theorem w12353 : W 179 268435456 2 = true := W_cons 179 1069 268435456 2 rfl rfl w12352 w12351
theorem w12355 : W 178 268435456 2 = true := W_cons 178 1063 268435456 2 rfl rfl w12354 w12353
theorem w12357 : W 177 268435456 2 = true := W_cons 177 1061 268435456 2 rfl rfl w12356 w12355
theorem w12359 : W 176 268435456 2 = true := W_cons 176 1051 268435456 2 rfl rfl w12358 w12357
theorem w12361 : W 175 268435456 2 = true := W_cons 175 1049 268435456 2 rfl rfl w12360 w12359
theorem w12363 : W 174 268435456 2 = true := W_cons 174 1039 268435456 2 rfl rfl w12362 w12361
theorem w12365 : W 173 268435456 2 = true := W_cons 173 1033 268435456 2 rfl rfl w12364 w12363
theorem w12367 : W 172 268435456 2 = true := W_cons 172 1031 268435456 2 rfl rfl w12366 w12365
theorem w12369 : W 171 268435456 2 = true := W_cons 171 1021 268435456 2 rfl rfl w12368 w12367
theorem w12371 : W 170 268435456 2 = true := W_cons 170 1019 268435456 2 rfl rfl w12370 w12369
theorem w12373 : W 169 268435456 2 = true := W_cons 169 1013 268435456 2 rfl rfl w12372 w12371
theorem w12375 : W 168 268435456 2 = true := W_cons 168 1009 268435456 2 rfl rfl w12374 w12373
theorem w12377 : W 167 268435456 2 = true := W_cons 167 997 268435456 2 rfl rfl w12376 w12375
theorem w12379 : W 166 268435456 2 = true := W_cons 166 991 268435456 2 rfl rfl w12378 w12377
theorem w12381 : W 165 268435456 2 = true := W_cons 165 983 268435456 2 rfl rfl w12380 w12379
theorem w12383 : W 164 268435456 2 = true := W_cons 164 977 268435456 2 rfl rfl w12382 w12381
theorem w12385 : W 163 268435456 2 = true := W_cons 163 971 268435456 2 rfl rfl w12384 w12383
theorem w12387 : W 162 268435456 2 = true := W_cons 162 967 268435456 2 rfl rfl w12386 w12385
theorem w12389 : W 161 268435456 2 = true := W_cons 161 953 268435456 2 rfl rfl w12388 w12387
theorem w12391 : W 160 268435456 2 = true := W_cons 160 947 268435456 2 rfl rfl w12390 w12389
theorem w12393 : W 159 268435456 2 = true := W_cons 159 941 268435456 2 rfl rfl w12392 w12391
theorem w12395 : W 158 268435456 2 = true := W_cons 158 937 268435456 2 rfl rfl w12394 w12393
theorem w12397 : W 157 268435456 2 = true := W_cons 157 929 268435456 2 rfl rfl w12396 w12395
theorem w12399 : W 156 268435456 2 = true := W_cons 156 919 268435456 2 rfl rfl w12398 w12397
theorem w12401 : W 155 268435456 2 = true := W_cons 155 911 268435456 2 rfl rfl w12400 w12399
theorem w12403 : W 154 268435456 2 = true := W_cons 154 907 268435456 2 rfl rfl w12402 w12401
theorem w12405 : W 153 268435456 2 = true := W_cons 153 887 268435456 2 rfl rfl w12404 w12403
theorem w12407 : W 152 268435456 2 = true := W_cons 152 883 268435456 2 rfl rfl w12406 w12405
theorem w12409 : W 151 268435456 2 = true := W_cons 151 881 268435456 2 rfl rfl w12408 w12407
theorem w12411 : W 150 268435456 2 = true := W_cons 150 877 268435456 2 rfl rfl w12410 w12409
theorem w12413 : W 149 268435456 2 = true := W_cons 149 863 268435456 2 rfl rfl w12412 w12411
theorem w12415 : W 148 268435456 2 = true := W_cons 148 859 268435456 2 rfl rfl w12414 w12413
theorem w12417 : W 147 268435456 2 = true := W_cons 147 857 268435456 2 rfl rfl w12416 w12415
theorem w12419 : W 146 268435456 2 = true := W_cons 146 853 268435456 2 rfl rfl w12418 w12417
theorem w12421 : W 145 268435456 2 = true := W_cons 145 839 268435456 2 rfl rfl w12420 w12419
theorem w12423 : W 144 268435456 2 = true := W_cons 144 829 268435456 2 rfl rfl w12422 w12421
theorem w12425 : W 143 268435456 2 = true := W_cons 143 827 268435456 2 rfl rfl w12424 w12423
theorem w12427 : W 142 268435456 2 = true := W_cons 142 823 268435456 2 rfl rfl w12426 w12425
theorem w12429 : W 141 268435456 2 = true := W_cons 141 821 268435456 2 rfl rfl w12428 w12427
theorem w12431 : W 140 268435456 2 = true := W_cons 140 811 268435456 2 rfl rfl w12430 w12429
theorem w12433 : W 139 268435456 2 = true := W_cons 139 809 268435456 2 rfl rfl w12432 w12431
theorem w12435 : W 138 268435456 2 = true := W_cons 138 797 268435456 2 rfl rfl w12434 w12433
theorem w12437 : W 137 268435456 2 = true := W_cons 137 787 268435456 2 rfl rfl w12436 w12435
theorem w12439 : W 136 268435456 2 = true := W_cons 136 773 268435456 2 rfl rfl w12438 w12437
theorem w12441 : W 135 268435456 2 = true := W_cons 135 769 268435456 2 rfl rfl w12440 w12439
theorem w12443 : W 134 268435456 2 = true := W_cons 134 761 268435456 2 rfl rfl w12442 w12441
theorem w12445 : W 133 268435456 2 = true := W_cons 133 757 268435456 2 rfl rfl w12444 w12443
theorem w12447 : W 132 268435456 2 = true := W_cons 132 751 268435456 2 rfl rfl w12446 w12445
theorem w12449 : W 131 268435456 2 = true := W_cons 131 743 268435456 2 rfl rfl w12448 w12447
theorem w12451 : W 130 268435456 2 = true := W_cons 130 739 268435456 2 rfl rfl w12450 w12449
theorem w12453 : W 129 268435456 2 = true := W_cons 129 733 268435456 2 rfl rfl w12452 w12451
theorem w12455 : W 128 268435456 2 = true := W_cons 128 727 268435456 2 rfl rfl w12454 w12453
theorem w12457 : W 127 268435456 2 = true := W_cons 127 719 268435456 2 rfl rfl w12456 w12455
theorem w12459 : W 126 268435456 2 = true := W_cons 126 709 268435456 2 rfl rfl w12458 w12457
theorem w12461 : W 125 268435456 2 = true := W_cons 125 701 268435456 2 rfl rfl w12460 w12459
theorem w12463 : W 124 268435456 2 = true := W_cons 124 691 268435456 2 rfl rfl w12462 w12461
theorem w12465 : W 123 268435456 2 = true := W_cons 123 683 268435456 2 rfl rfl w12464 w12463
theorem w12467 : W 122 268435456 2 = true := W_cons 122 677 268435456 2 rfl rfl w12466 w12465
theorem w12469 : W 121 268435456 2 = true := W_cons 121 673 268435456 2 rfl rfl w12468 w12467
theorem w12471 : W 120 268435456 2 = true := W_cons 120 661 268435456 2 rfl rfl w12470 w12469
theorem w12473 : W 119 268435456 2 = true := W_cons 119 659 268435456 2 rfl rfl w12472 w12471
theorem w12475 : W 118 268435456 2 = true := W_cons 118 653 268435456 2 rfl rfl w12474 w12473
theorem w12477 : W 117 268435456 2 = true := W_cons 117 647 268435456 2 rfl rfl w12476 w12475
theorem w12479 : W 116 268435456 2 = true := W_cons 116 643 268435456 2 rfl rfl w12478 w12477
theorem w12481 : W 115 268435456 2 = true := W_cons 115 641 268435456 2 rfl rfl w12480 w12479
theorem w12483 : W 114 268435456 2 = true := W_cons 114 631 268435456 2 rfl rfl w12482 w12481
theorem w12485 : W 113 268435456 2 = true := W_cons 113 619 268435456 2 rfl rfl w12484 w12483
theorem w12487 : W 112 268435456 2 = true := W_cons 112 617 268435456 2 rfl rfl w12486 w12485
theorem w12489 : W 111 268435456 2 = true := W_cons 111 613 268435456 2 rfl rfl w12488 w12487
theorem w12491 : W 110 268435456 2 = true := W_cons 110 607 268435456 2 rfl rfl w12490 w12489
theorem w12493 : W 109 268435456 2 = true := W_cons 109 601 268435456 2 rfl rfl w12492 w12491
theorem w12495 : W 108 268435456 2 = true := W_cons 108 599 268435456 2 rfl rfl w12494 w12493
theorem w12497 : W 107 268435456 2 = true := W_cons 107 593 268435456 2 rfl rfl w12496 w12495
theorem w12499 : W 106 268435456 2 = true := W_cons 106 587 268435456 2 rfl rfl w12498 w12497
theorem w12501 : W 105 268435456 2 = true := W_cons 105 577 268435456 2 rfl rfl w12500 w12499
theorem w12503 : W 104 268435456 2 = true := W_cons 104 571 268435456 2 rfl rfl w12502 w12501
theorem w12505 : W 103 268435456 2 = true := W_cons 103 569 268435456 2 rfl rfl w12504 w12503
theorem w12507 : W 102 268435456 2 = true := W_cons 102 563 268435456 2 rfl rfl w12506 w12505
theorem w12509 : W 101 268435456 2 = true := W_cons 101 557 268435456 2 rfl rfl w12508 w12507
theorem w12511 : W 100 268435456 2 = true := W_cons 100 547 268435456 2 rfl rfl w12510 w12509
theorem w12513 : W 99 268435456 2 = true := W_cons 99 541 268435456 2 rfl rfl w12512 w12511
theorem w12515 : W 98 268435456 2 = true := W_cons 98 523 268435456 2 rfl rfl w12514 w12513
theorem w12517 : W 97 268435456 2 = true := W_cons 97 521 268435456 2 rfl rfl w12516 w12515
theorem w12519 : W 96 268435456 2 = true := W_cons 96 509 268435456 2 rfl rfl w12518 w12517
theorem w12521 : W 95 268435456 2 = true := W_cons 95 503 268435456 2 rfl rfl w12520 w12519
theorem w12523 : W 94 268435456 2 = true := W_cons 94 499 268435456 2 rfl rfl w12522 w12521
theorem w12525 : W 93 268435456 2 = true := W_cons 93 491 268435456 2 rfl rfl w12524 w12523
theorem w12527 : W 92 268435456 2 = true := W_cons 92 487 268435456 2 rfl rfl w12526 w12525
theorem w12529 : W 91 268435456 2 = true := W_cons 91 479 268435456 2 rfl rfl w12528 w12527
theorem w12531 : W 90 268435456 2 = true := W_cons 90 467 268435456 2 rfl rfl w12530 w12529
theorem w12533 : W 89 268435456 2 = true := W_cons 89 463 268435456 2 rfl rfl w12532 w12531
theorem w12535 : W 88 268435456 2 = true := W_cons 88 461 268435456 2 rfl rfl w12534 w12533
theorem w12537 : W 87 268435456 2 = true := W_cons 87 457 268435456 2 rfl rfl w12536 w12535
theorem w12539 : W 86 268435456 2 = true := W_cons 86 449 268435456 2 rfl rfl w12538 w12537
theorem w12541 : W 85 268435456 2 = true := W_cons 85 443 268435456 2 rfl rfl w12540 w12539
theorem w12543 : W 84 268435456 2 = true := W_cons 84 439 268435456 2 rfl rfl w12542 w12541
theorem w12545 : W 83 268435456 2 = true := W_cons 83 433 268435456 2 rfl rfl w12544 w12543
theorem w12547 : W 82 268435456 2 = true := W_cons 82 431 268435456 2 rfl rfl w12546 w12545
theorem w12549 : W 81 268435456 2 = true := W_cons 81 421 268435456 2 rfl rfl w12548 w12547
theorem w12551 : W 80 268435456 2 = true := W_cons 80 419 268435456 2 rfl rfl w12550 w12549
theorem w12553 : W 79 268435456 2 = true := W_cons 79 409 268435456 2 rfl rfl w12552 w12551
theorem w12555 : W 78 268435456 2 = true := W_cons 78 401 268435456 2 rfl rfl w12554 w12553
theorem w12557 : W 77 268435456 2 = true := W_cons 77 397 268435456 2 rfl rfl w12556 w12555
theorem w12559 : W 76 268435456 2 = true := W_cons 76 389 268435456 2 rfl rfl w12558 w12557
theorem w12561 : W 75 268435456 2 = true := W_cons 75 383 268435456 2 rfl rfl w12560 w12559
theorem w12563 : W 74 268435456 2 = true := W_cons 74 379 268435456 2 rfl rfl w12562 w12561
theorem w12565 : W 73 268435456 2 = true := W_cons 73 373 268435456 2 rfl rfl w12564 w12563
theorem w12567 : W 72 268435456 2 = true := W_cons 72 367 268435456 2 rfl rfl w12566 w12565
theorem w12569 : W 71 268435456 2 = true := W_cons 71 359 268435456 2 rfl rfl w12568 w12567
theorem w12571 : W 70 268435456 2 = true := W_cons 70 353 268435456 2 rfl rfl w12570 w12569
theorem w12573 : W 69 268435456 2 = true := W_cons 69 349 268435456 2 rfl rfl w12572 w12571
theorem w12575 : W 68 268435456 2 = true := W_cons 68 347 268435456 2 rfl rfl w12574 w12573
theorem w12577 : W 67 268435456 2 = true := W_cons 67 337 268435456 2 rfl rfl w12576 w12575
theorem w12579 : W 66 268435456 2 = true := W_cons 66 331 268435456 2 rfl rfl w12578 w12577
theorem w12581 : W 65 268435456 2 = true := W_cons 65 317 268435456 2 rfl rfl w12580 w12579
theorem w12583 : W 64 268435456 2 = true := W_cons 64 313 268435456 2 rfl rfl w12582 w12581
theorem w12585 : W 63 268435456 2 = true := W_cons 63 311 268435456 2 rfl rfl w12584 w12583
theorem w12587 : W 62 268435456 2 = true := W_cons 62 307 268435456 2 rfl rfl w12586 w12585
theorem w12589 : W 61 268435456 2 = true := W_cons 61 293 268435456 2 rfl rfl w12588 w12587
theorem w12591 : W 60 268435456 2 = true := W_cons 60 283 268435456 2 rfl rfl w12590 w12589
theorem w12593 : W 59 268435456 2 = true := W_cons 59 281 268435456 2 rfl rfl w12592 w12591
theorem w12595 : W 58 268435456 2 = true := W_cons 58 277 268435456 2 rfl rfl w12594 w12593
theorem w12597 : W 57 268435456 2 = true := W_cons 57 271 268435456 2 rfl rfl w12596 w12595
theorem w12599 : W 56 268435456 2 = true := W_cons 56 269 268435456 2 rfl rfl w12598 w12597
theorem w12601 : W 55 268435456 2 = true := W_cons 55 263 268435456 2 rfl rfl w12600 w12599
theorem w12603 : W 54 268435456 2 = true := W_cons 54 257 268435456 2 rfl rfl w12602 w12601
theorem w12605 : W 53 268435456 2 = true := W_cons 53 251 268435456 2 rfl rfl w12604 w12603
theorem w12607 : W 52 268435456 2 = true := W_cons 52 241 268435456 2 rfl rfl w12606 w12605
theorem w12609 : W 51 268435456 2 = true := W_cons 51 239 268435456 2 rfl rfl w12608 w12607
theorem w12611 : W 50 268435456 2 = true := W_cons 50 233 268435456 2 rfl rfl w12610 w12609
theorem w12613 : W 49 268435456 2 = true := W_cons 49 229 268435456 2 rfl rfl w12612 w12611
theorem w12615 : W 48 268435456 2 = true := W_cons 48 227 268435456 2 rfl rfl w12614 w12613
theorem w12617 : W 47 268435456 2 = true := W_cons 47 223 268435456 2 rfl rfl w12616 w12615
theorem w12619 : W 46 268435456 2 = true := W_cons 46 211 268435456 2 rfl rfl w12618 w12617
theorem w12621 : W 45 268435456 2 = true := W_cons 45 199 268435456 2 rfl rfl w12620 w12619
theorem w12623 : W 44 268435456 2 = true := W_cons 44 197 268435456 2 rfl rfl w12622 w12621
theorem w12625 : W 43 268435456 2 = true := W_cons 43 193 268435456 2 rfl rfl w12624 w12623
theorem w12627 : W 42 268435456 2 = true := W_cons 42 191 268435456 2 rfl rfl w12626 w12625
theorem w12629 : W 41 268435456 2 = true := W_cons 41 181 268435456 2 rfl rfl w12628 w12627
theorem w12631 : W 40 268435456 2 = true := W_cons 40 179 268435456 2 rfl rfl w12630 w12629
theorem w12633 : W 39 268435456 2 = true := W_cons 39 173 268435456 2 rfl rfl w12632 w12631
theorem w12635 : W 38 268435456 2 = true := W_cons 38 167 268435456 2 rfl rfl w12634 w12633
theorem w12637 : W 37 268435456 2 = true := W_cons 37 163 268435456 2 rfl rfl w12636 w12635
theorem w12639 : W 36 268435456 2 = true := W_cons 36 157 268435456 2 rfl rfl w12638 w12637
theorem w12641 : W 35 268435456 2 = true := W_cons 35 151 268435456 2 rfl rfl w12640 w12639
theorem w12643 : W 34 268435456 2 = true := W_cons 34 149 268435456 2 rfl rfl w12642 w12641
theorem w12645 : W 33 268435456 2 = true := W_cons 33 139 268435456 2 rfl rfl w12644 w12643
theorem w12647 : W 32 268435456 2 = true := W_cons 32 137 268435456 2 rfl rfl w12646 w12645
theorem w12649 : W 31 268435456 2 = true := W_cons 31 131 268435456 2 rfl rfl w12648 w12647
theorem w12651 : W 30 268435456 2 = true := W_cons 30 127 268435456 2 rfl rfl w12650 w12649
theorem w12653 : W 29 268435456 2 = true := W_cons 29 113 268435456 2 rfl rfl w12652 w12651
theorem w12655 : W 28 268435456 2 = true := W_cons 28 109 268435456 2 rfl rfl w12654 w12653
theorem w12657 : W 27 268435456 2 = true := W_cons 27 107 268435456 2 rfl rfl w12656 w12655
theorem w12659 : W 26 268435456 2 = true := W_cons 26 103 268435456 2 rfl rfl w12658 w12657
theorem w12661 : W 25 268435456 2 = true := W_cons 25 101 268435456 2 rfl rfl w12660 w12659
theorem w12663 : W 24 268435456 2 = true := W_cons 24 97 268435456 2 rfl rfl w12662 w12661
theorem w12665 : W 23 268435456 2 = true := W_cons 23 89 268435456 2 rfl rfl w12664 w12663
theorem w12667 : W 22 268435456 2 = true := W_cons 22 83 268435456 2 rfl rfl w12666 w12665
theorem w12669 : W 21 268435456 2 = true := W_cons 21 79 268435456 2 rfl rfl w12668 w12667
theorem w12671 : W 20 268435456 2 = true := W_cons 20 73 268435456 2 rfl rfl w12670 w12669
theorem w12673 : W 19 268435456 2 = true := W_cons 19 71 268435456 2 rfl rfl w12672 w12671
theorem w12675 : W 18 268435456 2 = true := W_cons 18 67 268435456 2 rfl rfl w12674 w12673
theorem w12677 : W 17 268435456 2 = true := W_cons 17 61 268435456 2 rfl rfl w12676 w12675
theorem w12679 : W 16 268435456 2 = true := W_cons 16 59 268435456 2 rfl rfl w12678 w12677
theorem w12681 : W 15 268435456 2 = true := W_cons 15 53 268435456 2 rfl rfl w12680 w12679
theorem w12683 : W 14 268435456 2 = true := W_cons 14 47 268435456 2 rfl rfl w12682 w12681
theorem w12685 : W 13 268435456 2 = true := W_cons 13 43 268435456 2 rfl rfl w12684 w12683
theorem w12687 : W 12 268435456 2 = true := W_cons 12 41 268435456 2 rfl rfl w12686 w12685
theorem w12689 : W 11 268435456 2 = true := W_cons 11 37 268435456 2 rfl rfl w12688 w12687
theorem w12691 : W 10 268435456 2 = true := W_cons 10 31 268435456 2 rfl rfl w12690 w12689
theorem w12693 : W 9 268435456 2 = true := W_cons 9 29 268435456 2 rfl rfl w12692 w12691
theorem w12695 : W 8 268435456 2 = true := W_cons 8 23 268435456 2 rfl rfl w12694 w12693
theorem w12697 : W 7 268435456 2 = true := W_cons 7 19 268435456 2 rfl rfl w12696 w12695
theorem w12699 : W 6 268435456 2 = true := W_cons 6 17 268435456 2 rfl rfl w12698 w12697
theorem w12701 : W 5 268435456 2 = true := W_cons 5 13 268435456 2 rfl rfl w12700 w12699
theorem w12703 : W 4 268435456 2 = true := W_cons 4 11 268435456 2 rfl rfl w12702 w12701
theorem w12705 : W 3 268435456 2 = true := W_cons 3 7 268435456 2 rfl rfl w12704 w12703
theorem w12707 : W 2 268435456 2 = true := W_cons 2 5 268435456 2 rfl rfl w12706 w12705
theorem w12708 : W 1 268435456 2 = true := W_cons 1 3 268435456 2 rfl rfl w12304 w12707
theorem w12711 : W 7 536870912 2 = true := W_cons 7 19 536870912 2 rfl rfl w12709 w12710
theorem w12713 : W 6 536870912 2 = true := W_cons 6 17 536870912 2 rfl rfl w12712 w12711
theorem w12715 : W 5 536870912 2 = true := W_cons 5 13 536870912 2 rfl rfl w12714 w12713
theorem w12717 : W 4 536870912 2 = true := W_cons 4 11 536870912 2 rfl rfl w12716 w12715
theorem w12719 : W 3 536870912 2 = true := W_cons 3 7 536870912 2 rfl rfl w12718 w12717
theorem w12721 : W 2 536870912 2 = true := W_cons 2 5 536870912 2 rfl rfl w12720 w12719
theorem w12723 : W 1 536870912 2 = true := W_cons 1 3 536870912 2 rfl rfl w12722 w12721
theorem w12726 : W 1 1073741824 2 = true := W_cons 1 3 1073741824 2 rfl rfl w12724 w12725
theorem w12729 : PW 0 2 1 34 2147483648 = true := PW_step 0 2 1 33 2147483648 rfl w12727 w12728
theorem w12730 : PW 0 2 1 35 1073741824 = true := PW_step 0 2 1 34 1073741824 rfl w12726 w12729
theorem w12731 : PW 0 2 1 36 536870912 = true := PW_step 0 2 1 35 536870912 rfl w12723 w12730
theorem w12732 : PW 0 2 1 37 268435456 = true := PW_step 0 2 1 36 268435456 rfl w12708 w12731
theorem w12733 : PW 0 2 1 38 134217728 = true := PW_step 0 2 1 37 134217728 rfl w12297 w12732
theorem w12734 : PW 0 2 1 39 67108864 = true := PW_step 0 2 1 38 67108864 rfl w11382 w12733
theorem w12735 : PW 0 2 1 40 33554432 = true := PW_step 0 2 1 39 33554432 rfl w10835 w12734
theorem w12736 : PW 0 2 1 41 16777216 = true := PW_step 0 2 1 40 16777216 rfl w10554 w12735
theorem w12737 : PW 0 2 1 42 8388608 = true := PW_step 0 2 1 41 8388608 rfl w10435 w12736
theorem w12738 : PW 0 2 1 43 4194304 = true := PW_step 0 2 1 42 4194304 rfl w10368 w12737
theorem w12739 : PW 0 2 1 44 2097152 = true := PW_step 0 2 1 43 2097152 rfl w10291 w12738
theorem w12740 : PW 0 2 1 45 1048576 = true := PW_step 0 2 1 44 1048576 rfl w10198 w12739
theorem w12741 : PW 0 2 1 46 524288 = true := PW_step 0 2 1 45 524288 rfl w10103 w12740
theorem w12742 : PW 0 2 1 47 262144 = true := PW_step 0 2 1 46 262144 rfl w9984 w12741
theorem w12743 : PW 0 2 1 48 131072 = true := PW_step 0 2 1 47 131072 rfl w9809 w12742
theorem w12744 : PW 0 2 1 49 65536 = true := PW_step 0 2 1 48 65536 rfl w9450 w12743
theorem w12745 : PW 0 2 1 50 32768 = true := PW_step 0 2 1 49 32768 rfl w8803 w12744
theorem w12746 : PW 0 2 1 51 16384 = true := PW_step 0 2 1 50 16384 rfl w7790 w12745
theorem w12747 : PW 0 2 1 52 8192 = true := PW_step 0 2 1 51 8192 rfl w7059 w12746
theorem w12748 : PW 0 2 1 53 4096 = true := PW_step 0 2 1 52 4096 rfl w6702 w12747
theorem w12749 : PW 0 2 1 54 2048 = true := PW_step 0 2 1 53 2048 rfl w6451 w12748
theorem w12750 : PW 0 2 1 55 1024 = true := PW_step 0 2 1 54 1024 rfl w6188 w12749
theorem w12751 : PW 0 2 1 56 512 = true := PW_step 0 2 1 55 512 rfl w5893 w12750
theorem w12752 : PW 0 2 1 57 256 = true := PW_step 0 2 1 56 256 rfl w5580 w12751
theorem w12753 : PW 0 2 1 58 128 = true := PW_step 0 2 1 57 128 rfl w5215 w12752
theorem w12754 : PW 0 2 1 59 64 = true := PW_step 0 2 1 58 64 rfl w4766 w12753
theorem w12755 : PW 0 2 1 60 32 = true := PW_step 0 2 1 59 32 rfl w4169 w12754
theorem w12756 : PW 0 2 1 61 16 = true := PW_step 0 2 1 60 16 rfl w3396 w12755
theorem w12757 : PW 0 2 1 62 8 = true := PW_step 0 2 1 61 8 rfl w2373 w12756
theorem w12758 : PW 0 2 1 63 4 = true := PW_step 0 2 1 62 4 rfl w1132 w12757
theorem w12759 : PW 0 2 1 64 2 = true := PW_step 0 2 1 63 2 rfl w587 w12758
theorem w12762 : W 4 15 15 = true := W_cons 4 11 15 15 rfl rfl w12760 w12761
theorem w12764 : W 3 15 15 = true := W_cons 3 7 15 15 rfl rfl w12763 w12762
theorem w12767 : W 3 75 15 = true := W_cons 3 7 75 15 rfl rfl w12765 w12766
theorem w12770 : W 3 375 15 = true := W_cons 3 7 375 15 rfl rfl w12768 w12769
theorem w12773 : W 4 1875 15 = true := W_cons 4 11 1875 15 rfl rfl w12771 w12772
theorem w12775 : W 3 1875 15 = true := W_cons 3 7 1875 15 rfl rfl w12774 w12773
theorem w12778 : W 3 9375 15 = true := W_cons 3 7 9375 15 rfl rfl w12776 w12777
theorem w12781 : W 3 46875 15 = true := W_cons 3 7 46875 15 rfl rfl w12779 w12780
theorem w12784 : W 3 234375 15 = true := W_cons 3 7 234375 15 rfl rfl w12782 w12783
theorem w12787 : W 3 1171875 15 = true := W_cons 3 7 1171875 15 rfl rfl w12785 w12786
theorem w12790 : PW 2 5 3 54 146484375 = true := PW_step 2 5 3 53 146484375 rfl w12788 w12789
theorem w12792 : PW 2 5 3 55 29296875 = true := PW_step 2 5 3 54 29296875 rfl w12791 w12790
theorem w12794 : PW 2 5 3 56 5859375 = true := PW_step 2 5 3 55 5859375 rfl w12793 w12792
theorem w12795 : PW 2 5 3 57 1171875 = true := PW_step 2 5 3 56 1171875 rfl w12787 w12794
theorem w12796 : PW 2 5 3 58 234375 = true := PW_step 2 5 3 57 234375 rfl w12784 w12795
theorem w12797 : PW 2 5 3 59 46875 = true := PW_step 2 5 3 58 46875 rfl w12781 w12796
theorem w12798 : PW 2 5 3 60 9375 = true := PW_step 2 5 3 59 9375 rfl w12778 w12797
theorem w12799 : PW 2 5 3 61 1875 = true := PW_step 2 5 3 60 1875 rfl w12775 w12798
theorem w12800 : PW 2 5 3 62 375 = true := PW_step 2 5 3 61 375 rfl w12770 w12799
theorem w12801 : PW 2 5 3 63 75 = true := PW_step 2 5 3 62 75 rfl w12767 w12800
theorem w12802 : PW 2 5 3 64 15 = true := PW_step 2 5 3 63 15 rfl w12764 w12801
theorem w12805 : PW 3 7 3 57 17294403 = true := PW_step 3 7 3 56 17294403 rfl w12803 w12804
theorem w12807 : PW 3 7 3 58 2470629 = true := PW_step 3 7 3 57 2470629 rfl w12806 w12805
theorem w12809 : PW 3 7 3 59 352947 = true := PW_step 3 7 3 58 352947 rfl w12808 w12807
theorem w12811 : PW 3 7 3 60 50421 = true := PW_step 3 7 3 59 50421 rfl w12810 w12809
theorem w12813 : PW 3 7 3 61 7203 = true := PW_step 3 7 3 60 7203 rfl w12812 w12811
theorem w12815 : PW 3 7 3 62 1029 = true := PW_step 3 7 3 61 1029 rfl w12814 w12813
theorem w12817 : PW 3 7 3 63 147 = true := PW_step 3 7 3 62 147 rfl w12816 w12815
theorem w12819 : PW 3 7 3 64 21 = true := PW_step 3 7 3 63 21 rfl w12818 w12817
theorem w12822 : PW 4 11 3 61 43923 = true := PW_step 4 11 3 60 43923 rfl w12820 w12821
theorem w12824 : PW 4 11 3 62 3993 = true := PW_step 4 11 3 61 3993 rfl w12823 w12822
theorem w12826 : PW 4 11 3 63 363 = true := PW_step 4 11 3 62 363 rfl w12825 w12824
theorem w12828 : PW 4 11 3 64 33 = true := PW_step 4 11 3 63 33 rfl w12827 w12826
theorem w12831 : PW 5 13 3 63 507 = true := PW_step 5 13 3 62 507 rfl w12829 w12830
theorem w12833 : PW 5 13 3 64 39 = true := PW_step 5 13 3 63 39 rfl w12832 w12831
theorem w12836 : W 11 3 3 = true := W_cons 11 37 3 3 rfl rfl w12834 w12835
theorem w12838 : W 10 3 3 = true := W_cons 10 31 3 3 rfl rfl w12837 w12836
theorem w12840 : W 9 3 3 = true := W_cons 9 29 3 3 rfl rfl w12839 w12838
theorem w12842 : W 8 3 3 = true := W_cons 8 23 3 3 rfl rfl w12841 w12840
theorem w12844 : W 7 3 3 = true := W_cons 7 19 3 3 rfl rfl w12843 w12842
theorem w12846 : W 6 3 3 = true := W_cons 6 17 3 3 rfl rfl w12845 w12844
theorem w12847 : W 5 3 3 = true := W_cons 5 13 3 3 rfl rfl w12833 w12846
theorem w12848 : W 4 3 3 = true := W_cons 4 11 3 3 rfl rfl w12828 w12847
theorem w12849 : W 3 3 3 = true := W_cons 3 7 3 3 rfl rfl w12819 w12848
theorem w12850 : W 2 3 3 = true := W_cons 2 5 3 3 rfl rfl w12802 w12849
theorem w12853 : W 4 45 15 = true := W_cons 4 11 45 15 rfl rfl w12851 w12852
theorem w12855 : W 3 45 15 = true := W_cons 3 7 45 15 rfl rfl w12854 w12853
theorem w12858 : W 3 225 15 = true := W_cons 3 7 225 15 rfl rfl w12856 w12857
theorem w12861 : W 3 1125 15 = true := W_cons 3 7 1125 15 rfl rfl w12859 w12860
theorem w12864 : W 3 5625 15 = true := W_cons 3 7 5625 15 rfl rfl w12862 w12863
theorem w12867 : W 3 28125 15 = true := W_cons 3 7 28125 15 rfl rfl w12865 w12866
theorem w12870 : W 3 140625 15 = true := W_cons 3 7 140625 15 rfl rfl w12868 w12869
theorem w12873 : W 3 703125 15 = true := W_cons 3 7 703125 15 rfl rfl w12871 w12872
theorem w12876 : PW 2 5 3 55 87890625 = true := PW_step 2 5 3 54 87890625 rfl w12874 w12875
theorem w12878 : PW 2 5 3 56 17578125 = true := PW_step 2 5 3 55 17578125 rfl w12877 w12876
theorem w12880 : PW 2 5 3 57 3515625 = true := PW_step 2 5 3 56 3515625 rfl w12879 w12878
theorem w12881 : PW 2 5 3 58 703125 = true := PW_step 2 5 3 57 703125 rfl w12873 w12880
theorem w12882 : PW 2 5 3 59 140625 = true := PW_step 2 5 3 58 140625 rfl w12870 w12881
theorem w12883 : PW 2 5 3 60 28125 = true := PW_step 2 5 3 59 28125 rfl w12867 w12882
theorem w12884 : PW 2 5 3 61 5625 = true := PW_step 2 5 3 60 5625 rfl w12864 w12883
theorem w12885 : PW 2 5 3 62 1125 = true := PW_step 2 5 3 61 1125 rfl w12861 w12884
theorem w12886 : PW 2 5 3 63 225 = true := PW_step 2 5 3 62 225 rfl w12858 w12885
theorem w12887 : PW 2 5 3 64 45 = true := PW_step 2 5 3 63 45 rfl w12855 w12886
theorem w12890 : PW 3 7 3 58 7411887 = true := PW_step 3 7 3 57 7411887 rfl w12888 w12889
theorem w12892 : PW 3 7 3 59 1058841 = true := PW_step 3 7 3 58 1058841 rfl w12891 w12890
theorem w12894 : PW 3 7 3 60 151263 = true := PW_step 3 7 3 59 151263 rfl w12893 w12892
theorem w12896 : PW 3 7 3 61 21609 = true := PW_step 3 7 3 60 21609 rfl w12895 w12894
theorem w12898 : PW 3 7 3 62 3087 = true := PW_step 3 7 3 61 3087 rfl w12897 w12896
theorem w12900 : PW 3 7 3 63 441 = true := PW_step 3 7 3 62 441 rfl w12899 w12898
theorem w12902 : PW 3 7 3 64 63 = true := PW_step 3 7 3 63 63 rfl w12901 w12900
theorem w12905 : PW 4 11 3 62 11979 = true := PW_step 4 11 3 61 11979 rfl w12903 w12904
theorem w12907 : PW 4 11 3 63 1089 = true := PW_step 4 11 3 62 1089 rfl w12906 w12905
theorem w12909 : PW 4 11 3 64 99 = true := PW_step 4 11 3 63 99 rfl w12908 w12907
theorem w12912 : PW 5 13 3 64 117 = true := PW_step 5 13 3 63 117 rfl w12910 w12911
theorem w12915 : W 10 9 3 = true := W_cons 10 31 9 3 rfl rfl w12913 w12914
theorem w12917 : W 9 9 3 = true := W_cons 9 29 9 3 rfl rfl w12916 w12915
theorem w12919 : W 8 9 3 = true := W_cons 8 23 9 3 rfl rfl w12918 w12917
theorem w12921 : W 7 9 3 = true := W_cons 7 19 9 3 rfl rfl w12920 w12919
theorem w12923 : W 6 9 3 = true := W_cons 6 17 9 3 rfl rfl w12922 w12921
theorem w12924 : W 5 9 3 = true := W_cons 5 13 9 3 rfl rfl w12912 w12923
theorem w12925 : W 4 9 3 = true := W_cons 4 11 9 3 rfl rfl w12909 w12924
theorem w12926 : W 3 9 3 = true := W_cons 3 7 9 3 rfl rfl w12902 w12925
theorem w12927 : W 2 9 3 = true := W_cons 2 5 9 3 rfl rfl w12887 w12926
theorem w12930 : W 3 135 15 = true := W_cons 3 7 135 15 rfl rfl w12928 w12929
theorem w12933 : W 3 675 15 = true := W_cons 3 7 675 15 rfl rfl w12931 w12932
theorem w12936 : W 4 3375 15 = true := W_cons 4 11 3375 15 rfl rfl w12934 w12935
theorem w12938 : W 3 3375 15 = true := W_cons 3 7 3375 15 rfl rfl w12937 w12936
theorem w12941 : W 3 16875 15 = true := W_cons 3 7 16875 15 rfl rfl w12939 w12940
theorem w12944 : W 3 84375 15 = true := W_cons 3 7 84375 15 rfl rfl w12942 w12943
theorem w12947 : W 3 2109375 15 = true := W_cons 3 7 2109375 15 rfl rfl w12945 w12946
theorem w12950 : PW 2 5 3 55 263671875 = true := PW_step 2 5 3 54 263671875 rfl w12948 w12949
theorem w12952 : PW 2 5 3 56 52734375 = true := PW_step 2 5 3 55 52734375 rfl w12951 w12950
theorem w12954 : PW 2 5 3 57 10546875 = true := PW_step 2 5 3 56 10546875 rfl w12953 w12952
theorem w12955 : PW 2 5 3 58 2109375 = true := PW_step 2 5 3 57 2109375 rfl w12947 w12954
theorem w12957 : PW 2 5 3 59 421875 = true := PW_step 2 5 3 58 421875 rfl w12956 w12955
theorem w12958 : PW 2 5 3 60 84375 = true := PW_step 2 5 3 59 84375 rfl w12944 w12957
theorem w12959 : PW 2 5 3 61 16875 = true := PW_step 2 5 3 60 16875 rfl w12941 w12958
theorem w12960 : PW 2 5 3 62 3375 = true := PW_step 2 5 3 61 3375 rfl w12938 w12959
theorem w12961 : PW 2 5 3 63 675 = true := PW_step 2 5 3 62 675 rfl w12933 w12960
theorem w12962 : PW 2 5 3 64 135 = true := PW_step 2 5 3 63 135 rfl w12930 w12961
theorem w12965 : PW 3 7 3 58 22235661 = true := PW_step 3 7 3 57 22235661 rfl w12963 w12964
theorem w12967 : PW 3 7 3 59 3176523 = true := PW_step 3 7 3 58 3176523 rfl w12966 w12965
theorem w12969 : PW 3 7 3 60 453789 = true := PW_step 3 7 3 59 453789 rfl w12968 w12967
theorem w12971 : PW 3 7 3 61 64827 = true := PW_step 3 7 3 60 64827 rfl w12970 w12969
theorem w12973 : PW 3 7 3 62 9261 = true := PW_step 3 7 3 61 9261 rfl w12972 w12971
theorem w12975 : PW 3 7 3 63 1323 = true := PW_step 3 7 3 62 1323 rfl w12974 w12973
theorem w12977 : PW 3 7 3 64 189 = true := PW_step 3 7 3 63 189 rfl w12976 w12975
theorem w12980 : PW 4 11 3 62 35937 = true := PW_step 4 11 3 61 35937 rfl w12978 w12979
theorem w12982 : PW 4 11 3 63 3267 = true := PW_step 4 11 3 62 3267 rfl w12981 w12980
theorem w12984 : PW 4 11 3 64 297 = true := PW_step 4 11 3 63 297 rfl w12983 w12982
theorem w12987 : PW 5 13 3 64 351 = true := PW_step 5 13 3 63 351 rfl w12985 w12986
theorem w12990 : W 181 27 3 = true := W_cons 181 1091 27 3 rfl rfl w12988 w12989
theorem w12992 : W 180 27 3 = true := W_cons 180 1087 27 3 rfl rfl w12991 w12990
theorem w12994 : W 179 27 3 = true := W_cons 179 1069 27 3 rfl rfl w12993 w12992
theorem w12996 : W 178 27 3 = true := W_cons 178 1063 27 3 rfl rfl w12995 w12994
theorem w12998 : W 177 27 3 = true := W_cons 177 1061 27 3 rfl rfl w12997 w12996
theorem w13000 : W 176 27 3 = true := W_cons 176 1051 27 3 rfl rfl w12999 w12998
theorem w13002 : W 175 27 3 = true := W_cons 175 1049 27 3 rfl rfl w13001 w13000
theorem w13004 : W 174 27 3 = true := W_cons 174 1039 27 3 rfl rfl w13003 w13002
theorem w13006 : W 173 27 3 = true := W_cons 173 1033 27 3 rfl rfl w13005 w13004
theorem w13008 : W 172 27 3 = true := W_cons 172 1031 27 3 rfl rfl w13007 w13006
theorem w13010 : W 171 27 3 = true := W_cons 171 1021 27 3 rfl rfl w13009 w13008
theorem w13012 : W 170 27 3 = true := W_cons 170 1019 27 3 rfl rfl w13011 w13010
theorem w13014 : W 169 27 3 = true := W_cons 169 1013 27 3 rfl rfl w13013 w13012
theorem w13016 : W 168 27 3 = true := W_cons 168 1009 27 3 rfl rfl w13015 w13014
theorem w13018 : W 167 27 3 = true := W_cons 167 997 27 3 rfl rfl w13017 w13016
theorem w13020 : W 166 27 3 = true := W_cons 166 991 27 3 rfl rfl w13019 w13018
theorem w13022 : W 165 27 3 = true := W_cons 165 983 27 3 rfl rfl w13021 w13020
theorem w13024 : W 164 27 3 = true := W_cons 164 977 27 3 rfl rfl w13023 w13022
theorem w13026 : W 163 27 3 = true := W_cons 163 971 27 3 rfl rfl w13025 w13024
theorem w13028 : W 162 27 3 = true := W_cons 162 967 27 3 rfl rfl w13027 w13026
theorem w13030 : W 161 27 3 = true := W_cons 161 953 27 3 rfl rfl w13029 w13028
theorem w13032 : W 160 27 3 = true := W_cons 160 947 27 3 rfl rfl w13031 w13030
theorem w13034 : W 159 27 3 = true := W_cons 159 941 27 3 rfl rfl w13033 w13032
theorem w13036 : W 158 27 3 = true := W_cons 158 937 27 3 rfl rfl w13035 w13034
theorem w13038 : W 157 27 3 = true := W_cons 157 929 27 3 rfl rfl w13037 w13036
theorem w13040 : W 156 27 3 = true := W_cons 156 919 27 3 rfl rfl w13039 w13038
theorem w13042 : W 155 27 3 = true := W_cons 155 911 27 3 rfl rfl w13041 w13040
theorem w13044 : W 154 27 3 = true := W_cons 154 907 27 3 rfl rfl w13043 w13042
theorem w13046 : W 153 27 3 = true := W_cons 153 887 27 3 rfl rfl w13045 w13044
theorem w13048 : W 152 27 3 = true := W_cons 152 883 27 3 rfl rfl w13047 w13046
theorem w13050 : W 151 27 3 = true := W_cons 151 881 27 3 rfl rfl w13049 w13048
theorem w13052 : W 150 27 3 = true := W_cons 150 877 27 3 rfl rfl w13051 w13050
theorem w13054 : W 149 27 3 = true := W_cons 149 863 27 3 rfl rfl w13053 w13052
theorem w13056 : W 148 27 3 = true := W_cons 148 859 27 3 rfl rfl w13055 w13054
theorem w13058 : W 147 27 3 = true := W_cons 147 857 27 3 rfl rfl w13057 w13056
theorem w13060 : W 146 27 3 = true := W_cons 146 853 27 3 rfl rfl w13059 w13058
theorem w13062 : W 145 27 3 = true := W_cons 145 839 27 3 rfl rfl w13061 w13060
theorem w13064 : W 144 27 3 = true := W_cons 144 829 27 3 rfl rfl w13063 w13062
theorem w13066 : W 143 27 3 = true := W_cons 143 827 27 3 rfl rfl w13065 w13064
theorem w13068 : W 142 27 3 = true := W_cons 142 823 27 3 rfl rfl w13067 w13066
theorem w13070 : W 141 27 3 = true := W_cons 141 821 27 3 rfl rfl w13069 w13068
theorem w13072 : W 140 27 3 = true := W_cons 140 811 27 3 rfl rfl w13071 w13070
theorem w13074 : W 139 27 3 = true := W_cons 139 809 27 3 rfl rfl w13073 w13072
theorem w13076 : W 138 27 3 = true := W_cons 138 797 27 3 rfl rfl w13075 w13074
theorem w13078 : W 137 27 3 = true := W_cons 137 787 27 3 rfl rfl w13077 w13076
theorem w13080 : W 136 27 3 = true := W_cons 136 773 27 3 rfl rfl w13079 w13078
theorem w13082 : W 135 27 3 = true := W_cons 135 769 27 3 rfl rfl w13081 w13080
theorem w13084 : W 134 27 3 = true := W_cons 134 761 27 3 rfl rfl w13083 w13082
theorem w13086 : W 133 27 3 = true := W_cons 133 757 27 3 rfl rfl w13085 w13084
theorem w13088 : W 132 27 3 = true := W_cons 132 751 27 3 rfl rfl w13087 w13086
theorem w13090 : W 131 27 3 = true := W_cons 131 743 27 3 rfl rfl w13089 w13088
theorem w13092 : W 130 27 3 = true := W_cons 130 739 27 3 rfl rfl w13091 w13090
theorem w13094 : W 129 27 3 = true := W_cons 129 733 27 3 rfl rfl w13093 w13092
theorem w13096 : W 128 27 3 = true := W_cons 128 727 27 3 rfl rfl w13095 w13094
theorem w13098 : W 127 27 3 = true := W_cons 127 719 27 3 rfl rfl w13097 w13096
theorem w13100 : W 126 27 3 = true := W_cons 126 709 27 3 rfl rfl w13099 w13098
theorem w13102 : W 125 27 3 = true := W_cons 125 701 27 3 rfl rfl w13101 w13100
theorem w13104 : W 124 27 3 = true := W_cons 124 691 27 3 rfl rfl w13103 w13102
theorem w13106 : W 123 27 3 = true := W_cons 123 683 27 3 rfl rfl w13105 w13104
theorem w13108 : W 122 27 3 = true := W_cons 122 677 27 3 rfl rfl w13107 w13106
theorem w13110 : W 121 27 3 = true := W_cons 121 673 27 3 rfl rfl w13109 w13108
theorem w13112 : W 120 27 3 = true := W_cons 120 661 27 3 rfl rfl w13111 w13110
theorem w13114 : W 119 27 3 = true := W_cons 119 659 27 3 rfl rfl w13113 w13112
theorem w13116 : W 118 27 3 = true := W_cons 118 653 27 3 rfl rfl w13115 w13114
theorem w13118 : W 117 27 3 = true := W_cons 117 647 27 3 rfl rfl w13117 w13116
theorem w13120 : W 116 27 3 = true := W_cons 116 643 27 3 rfl rfl w13119 w13118
theorem w13122 : W 115 27 3 = true := W_cons 115 641 27 3 rfl rfl w13121 w13120
theorem w13124 : W 114 27 3 = true := W_cons 114 631 27 3 rfl rfl w13123 w13122
theorem w13126 : W 113 27 3 = true := W_cons 113 619 27 3 rfl rfl w13125 w13124
theorem w13128 : W 112 27 3 = true := W_cons 112 617 27 3 rfl rfl w13127 w13126
theorem w13130 : W 111 27 3 = true := W_cons 111 613 27 3 rfl rfl w13129 w13128
theorem w13132 : W 110 27 3 = true := W_cons 110 607 27 3 rfl rfl w13131 w13130
theorem w13134 : W 109 27 3 = true := W_cons 109 601 27 3 rfl rfl w13133 w13132
theorem w13136 : W 108 27 3 = true := W_cons 108 599 27 3 rfl rfl w13135 w13134
theorem w13138 : W 107 27 3 = true := W_cons 107 593 27 3 rfl rfl w13137 w13136
theorem w13140 : W 106 27 3 = true := W_cons 106 587 27 3 rfl rfl w13139 w13138
theorem w13142 : W 105 27 3 = true := W_cons 105 577 27 3 rfl rfl w13141 w13140
theorem w13144 : W 104 27 3 = true := W_cons 104 571 27 3 rfl rfl w13143 w13142
theorem w13146 : W 103 27 3 = true := W_cons 103 569 27 3 rfl rfl w13145 w13144
theorem w13148 : W 102 27 3 = true := W_cons 102 563 27 3 rfl rfl w13147 w13146
theorem w13150 : W 101 27 3 = true := W_cons 101 557 27 3 rfl rfl w13149 w13148
theorem w13152 : W 100 27 3 = true := W_cons 100 547 27 3 rfl rfl w13151 w13150
theorem w13154 : W 99 27 3 = true := W_cons 99 541 27 3 rfl rfl w13153 w13152
theorem w13156 : W 98 27 3 = true := W_cons 98 523 27 3 rfl rfl w13155 w13154
theorem w13158 : W 97 27 3 = true := W_cons 97 521 27 3 rfl rfl w13157 w13156
theorem w13160 : W 96 27 3 = true := W_cons 96 509 27 3 rfl rfl w13159 w13158
theorem w13162 : W 95 27 3 = true := W_cons 95 503 27 3 rfl rfl w13161 w13160
theorem w13164 : W 94 27 3 = true := W_cons 94 499 27 3 rfl rfl w13163 w13162
theorem w13166 : W 93 27 3 = true := W_cons 93 491 27 3 rfl rfl w13165 w13164
theorem w13168 : W 92 27 3 = true := W_cons 92 487 27 3 rfl rfl w13167 w13166
theorem w13170 : W 91 27 3 = true := W_cons 91 479 27 3 rfl rfl w13169 w13168
theorem w13172 : W 90 27 3 = true := W_cons 90 467 27 3 rfl rfl w13171 w13170
theorem w13174 : W 89 27 3 = true := W_cons 89 463 27 3 rfl rfl w13173 w13172
theorem w13176 : W 88 27 3 = true := W_cons 88 461 27 3 rfl rfl w13175 w13174
theorem w13178 : W 87 27 3 = true := W_cons 87 457 27 3 rfl rfl w13177 w13176
theorem w13180 : W 86 27 3 = true := W_cons 86 449 27 3 rfl rfl w13179 w13178
theorem w13182 : W 85 27 3 = true := W_cons 85 443 27 3 rfl rfl w13181 w13180
theorem w13184 : W 84 27 3 = true := W_cons 84 439 27 3 rfl rfl w13183 w13182
theorem w13186 : W 83 27 3 = true := W_cons 83 433 27 3 rfl rfl w13185 w13184
theorem w13188 : W 82 27 3 = true := W_cons 82 431 27 3 rfl rfl w13187 w13186
theorem w13190 : W 81 27 3 = true := W_cons 81 421 27 3 rfl rfl w13189 w13188
theorem w13192 : W 80 27 3 = true := W_cons 80 419 27 3 rfl rfl w13191 w13190
theorem w13194 : W 79 27 3 = true := W_cons 79 409 27 3 rfl rfl w13193 w13192
theorem w13196 : W 78 27 3 = true := W_cons 78 401 27 3 rfl rfl w13195 w13194
theorem w13198 : W 77 27 3 = true := W_cons 77 397 27 3 rfl rfl w13197 w13196
theorem w13200 : W 76 27 3 = true := W_cons 76 389 27 3 rfl rfl w13199 w13198
theorem w13202 : W 75 27 3 = true := W_cons 75 383 27 3 rfl rfl w13201 w13200
theorem w13204 : W 74 27 3 = true := W_cons 74 379 27 3 rfl rfl w13203 w13202
theorem w13206 : W 73 27 3 = true := W_cons 73 373 27 3 rfl rfl w13205 w13204
theorem w13208 : W 72 27 3 = true := W_cons 72 367 27 3 rfl rfl w13207 w13206
theorem w13210 : W 71 27 3 = true := W_cons 71 359 27 3 rfl rfl w13209 w13208
theorem w13212 : W 70 27 3 = true := W_cons 70 353 27 3 rfl rfl w13211 w13210
theorem w13214 : W 69 27 3 = true := W_cons 69 349 27 3 rfl rfl w13213 w13212
theorem w13216 : W 68 27 3 = true := W_cons 68 347 27 3 rfl rfl w13215 w13214
theorem w13218 : W 67 27 3 = true := W_cons 67 337 27 3 rfl rfl w13217 w13216
theorem w13220 : W 66 27 3 = true := W_cons 66 331 27 3 rfl rfl w13219 w13218
theorem w13222 : W 65 27 3 = true := W_cons 65 317 27 3 rfl rfl w13221 w13220
theorem w13224 : W 64 27 3 = true := W_cons 64 313 27 3 rfl rfl w13223 w13222
theorem w13226 : W 63 27 3 = true := W_cons 63 311 27 3 rfl rfl w13225 w13224
theorem w13228 : W 62 27 3 = true := W_cons 62 307 27 3 rfl rfl w13227 w13226
theorem w13230 : W 61 27 3 = true := W_cons 61 293 27 3 rfl rfl w13229 w13228
theorem w13232 : W 60 27 3 = true := W_cons 60 283 27 3 rfl rfl w13231 w13230
theorem w13234 : W 59 27 3 = true := W_cons 59 281 27 3 rfl rfl w13233 w13232
theorem w13236 : W 58 27 3 = true := W_cons 58 277 27 3 rfl rfl w13235 w13234
theorem w13238 : W 57 27 3 = true := W_cons 57 271 27 3 rfl rfl w13237 w13236
theorem w13240 : W 56 27 3 = true := W_cons 56 269 27 3 rfl rfl w13239 w13238
theorem w13242 : W 55 27 3 = true := W_cons 55 263 27 3 rfl rfl w13241 w13240
theorem w13244 : W 54 27 3 = true := W_cons 54 257 27 3 rfl rfl w13243 w13242
theorem w13246 : W 53 27 3 = true := W_cons 53 251 27 3 rfl rfl w13245 w13244
theorem w13248 : W 52 27 3 = true := W_cons 52 241 27 3 rfl rfl w13247 w13246
theorem w13250 : W 51 27 3 = true := W_cons 51 239 27 3 rfl rfl w13249 w13248
theorem w13252 : W 50 27 3 = true := W_cons 50 233 27 3 rfl rfl w13251 w13250
theorem w13254 : W 49 27 3 = true := W_cons 49 229 27 3 rfl rfl w13253 w13252
theorem w13256 : W 48 27 3 = true := W_cons 48 227 27 3 rfl rfl w13255 w13254
theorem w13258 : W 47 27 3 = true := W_cons 47 223 27 3 rfl rfl w13257 w13256
theorem w13260 : W 46 27 3 = true := W_cons 46 211 27 3 rfl rfl w13259 w13258
theorem w13262 : W 45 27 3 = true := W_cons 45 199 27 3 rfl rfl w13261 w13260
theorem w13264 : W 44 27 3 = true := W_cons 44 197 27 3 rfl rfl w13263 w13262
theorem w13266 : W 43 27 3 = true := W_cons 43 193 27 3 rfl rfl w13265 w13264
theorem w13268 : W 42 27 3 = true := W_cons 42 191 27 3 rfl rfl w13267 w13266
theorem w13270 : W 41 27 3 = true := W_cons 41 181 27 3 rfl rfl w13269 w13268
theorem w13272 : W 40 27 3 = true := W_cons 40 179 27 3 rfl rfl w13271 w13270
theorem w13274 : W 39 27 3 = true := W_cons 39 173 27 3 rfl rfl w13273 w13272
theorem w13276 : W 38 27 3 = true := W_cons 38 167 27 3 rfl rfl w13275 w13274
theorem w13278 : W 37 27 3 = true := W_cons 37 163 27 3 rfl rfl w13277 w13276
theorem w13280 : W 36 27 3 = true := W_cons 36 157 27 3 rfl rfl w13279 w13278
theorem w13282 : W 35 27 3 = true := W_cons 35 151 27 3 rfl rfl w13281 w13280
theorem w13284 : W 34 27 3 = true := W_cons 34 149 27 3 rfl rfl w13283 w13282
theorem w13286 : W 33 27 3 = true := W_cons 33 139 27 3 rfl rfl w13285 w13284
theorem w13288 : W 32 27 3 = true := W_cons 32 137 27 3 rfl rfl w13287 w13286
theorem w13290 : W 31 27 3 = true := W_cons 31 131 27 3 rfl rfl w13289 w13288
theorem w13292 : W 30 27 3 = true := W_cons 30 127 27 3 rfl rfl w13291 w13290
theorem w13294 : W 29 27 3 = true := W_cons 29 113 27 3 rfl rfl w13293 w13292
theorem w13296 : W 28 27 3 = true := W_cons 28 109 27 3 rfl rfl w13295 w13294
theorem w13298 : W 27 27 3 = true := W_cons 27 107 27 3 rfl rfl w13297 w13296
theorem w13300 : W 26 27 3 = true := W_cons 26 103 27 3 rfl rfl w13299 w13298
theorem w13302 : W 25 27 3 = true := W_cons 25 101 27 3 rfl rfl w13301 w13300
theorem w13304 : W 24 27 3 = true := W_cons 24 97 27 3 rfl rfl w13303 w13302
theorem w13306 : W 23 27 3 = true := W_cons 23 89 27 3 rfl rfl w13305 w13304
theorem w13308 : W 22 27 3 = true := W_cons 22 83 27 3 rfl rfl w13307 w13306
theorem w13310 : W 21 27 3 = true := W_cons 21 79 27 3 rfl rfl w13309 w13308
theorem w13312 : W 20 27 3 = true := W_cons 20 73 27 3 rfl rfl w13311 w13310
theorem w13314 : W 19 27 3 = true := W_cons 19 71 27 3 rfl rfl w13313 w13312
theorem w13316 : W 18 27 3 = true := W_cons 18 67 27 3 rfl rfl w13315 w13314
theorem w13318 : W 17 27 3 = true := W_cons 17 61 27 3 rfl rfl w13317 w13316
theorem w13320 : W 16 27 3 = true := W_cons 16 59 27 3 rfl rfl w13319 w13318
theorem w13322 : W 15 27 3 = true := W_cons 15 53 27 3 rfl rfl w13321 w13320
theorem w13324 : W 14 27 3 = true := W_cons 14 47 27 3 rfl rfl w13323 w13322
theorem w13326 : W 13 27 3 = true := W_cons 13 43 27 3 rfl rfl w13325 w13324
theorem w13328 : W 12 27 3 = true := W_cons 12 41 27 3 rfl rfl w13327 w13326
theorem w13330 : W 11 27 3 = true := W_cons 11 37 27 3 rfl rfl w13329 w13328
theorem w13332 : W 10 27 3 = true := W_cons 10 31 27 3 rfl rfl w13331 w13330
theorem w13334 : W 9 27 3 = true := W_cons 9 29 27 3 rfl rfl w13333 w13332
theorem w13336 : W 8 27 3 = true := W_cons 8 23 27 3 rfl rfl w13335 w13334
theorem w13338 : W 7 27 3 = true := W_cons 7 19 27 3 rfl rfl w13337 w13336
theorem w13340 : W 6 27 3 = true := W_cons 6 17 27 3 rfl rfl w13339 w13338
theorem w13341 : W 5 27 3 = true := W_cons 5 13 27 3 rfl rfl w12987 w13340
theorem w13342 : W 4 27 3 = true := W_cons 4 11 27 3 rfl rfl w12984 w13341
theorem w13343 : W 3 27 3 = true := W_cons 3 7 27 3 rfl rfl w12977 w13342
theorem w13344 : W 2 27 3 = true := W_cons 2 5 27 3 rfl rfl w12962 w13343
theorem w13347 : W 3 405 15 = true := W_cons 3 7 405 15 rfl rfl w13345 w13346
theorem w13350 : W 4 2025 15 = true := W_cons 4 11 2025 15 rfl rfl w13348 w13349
theorem w13352 : W 3 2025 15 = true := W_cons 3 7 2025 15 rfl rfl w13351 w13350
theorem w13355 : W 3 10125 15 = true := W_cons 3 7 10125 15 rfl rfl w13353 w13354
theorem w13358 : W 3 50625 15 = true := W_cons 3 7 50625 15 rfl rfl w13356 w13357
theorem w13361 : W 3 1265625 15 = true := W_cons 3 7 1265625 15 rfl rfl w13359 w13360
theorem w13364 : PW 2 5 3 56 158203125 = true := PW_step 2 5 3 55 158203125 rfl w13362 w13363
theorem w13366 : PW 2 5 3 57 31640625 = true := PW_step 2 5 3 56 31640625 rfl w13365 w13364
theorem w13368 : PW 2 5 3 58 6328125 = true := PW_step 2 5 3 57 6328125 rfl w13367 w13366
theorem w13369 : PW 2 5 3 59 1265625 = true := PW_step 2 5 3 58 1265625 rfl w13361 w13368
theorem w13371 : PW 2 5 3 60 253125 = true := PW_step 2 5 3 59 253125 rfl w13370 w13369
theorem w13372 : PW 2 5 3 61 50625 = true := PW_step 2 5 3 60 50625 rfl w13358 w13371
theorem w13373 : PW 2 5 3 62 10125 = true := PW_step 2 5 3 61 10125 rfl w13355 w13372
theorem w13374 : PW 2 5 3 63 2025 = true := PW_step 2 5 3 62 2025 rfl w13352 w13373
theorem w13375 : PW 2 5 3 64 405 = true := PW_step 2 5 3 63 405 rfl w13347 w13374
theorem w13378 : PW 3 7 3 59 9529569 = true := PW_step 3 7 3 58 9529569 rfl w13376 w13377
theorem w13380 : PW 3 7 3 60 1361367 = true := PW_step 3 7 3 59 1361367 rfl w13379 w13378
theorem w13382 : PW 3 7 3 61 194481 = true := PW_step 3 7 3 60 194481 rfl w13381 w13380
theorem w13384 : PW 3 7 3 62 27783 = true := PW_step 3 7 3 61 27783 rfl w13383 w13382
theorem w13386 : PW 3 7 3 63 3969 = true := PW_step 3 7 3 62 3969 rfl w13385 w13384
theorem w13388 : PW 3 7 3 64 567 = true := PW_step 3 7 3 63 567 rfl w13387 w13386
theorem w13391 : PW 4 11 3 62 107811 = true := PW_step 4 11 3 61 107811 rfl w13389 w13390
theorem w13393 : PW 4 11 3 63 9801 = true := PW_step 4 11 3 62 9801 rfl w13392 w13391
theorem w13395 : PW 4 11 3 64 891 = true := PW_step 4 11 3 63 891 rfl w13394 w13393
theorem w13398 : W 66 81 3 = true := W_cons 66 331 81 3 rfl rfl w13396 w13397
theorem w13400 : W 65 81 3 = true := W_cons 65 317 81 3 rfl rfl w13399 w13398
theorem w13402 : W 64 81 3 = true := W_cons 64 313 81 3 rfl rfl w13401 w13400
theorem w13404 : W 63 81 3 = true := W_cons 63 311 81 3 rfl rfl w13403 w13402
theorem w13406 : W 62 81 3 = true := W_cons 62 307 81 3 rfl rfl w13405 w13404
theorem w13408 : W 61 81 3 = true := W_cons 61 293 81 3 rfl rfl w13407 w13406
theorem w13410 : W 60 81 3 = true := W_cons 60 283 81 3 rfl rfl w13409 w13408
theorem w13412 : W 59 81 3 = true := W_cons 59 281 81 3 rfl rfl w13411 w13410
theorem w13414 : W 58 81 3 = true := W_cons 58 277 81 3 rfl rfl w13413 w13412
theorem w13416 : W 57 81 3 = true := W_cons 57 271 81 3 rfl rfl w13415 w13414
theorem w13418 : W 56 81 3 = true := W_cons 56 269 81 3 rfl rfl w13417 w13416
theorem w13420 : W 55 81 3 = true := W_cons 55 263 81 3 rfl rfl w13419 w13418
theorem w13422 : W 54 81 3 = true := W_cons 54 257 81 3 rfl rfl w13421 w13420
theorem w13424 : W 53 81 3 = true := W_cons 53 251 81 3 rfl rfl w13423 w13422
theorem w13426 : W 52 81 3 = true := W_cons 52 241 81 3 rfl rfl w13425 w13424
theorem w13428 : W 51 81 3 = true := W_cons 51 239 81 3 rfl rfl w13427 w13426
theorem w13430 : W 50 81 3 = true := W_cons 50 233 81 3 rfl rfl w13429 w13428
theorem w13432 : W 49 81 3 = true := W_cons 49 229 81 3 rfl rfl w13431 w13430
theorem w13434 : W 48 81 3 = true := W_cons 48 227 81 3 rfl rfl w13433 w13432
theorem w13436 : W 47 81 3 = true := W_cons 47 223 81 3 rfl rfl w13435 w13434
theorem w13438 : W 46 81 3 = true := W_cons 46 211 81 3 rfl rfl w13437 w13436
theorem w13440 : W 45 81 3 = true := W_cons 45 199 81 3 rfl rfl w13439 w13438
theorem w13442 : W 44 81 3 = true := W_cons 44 197 81 3 rfl rfl w13441 w13440
theorem w13444 : W 43 81 3 = true := W_cons 43 193 81 3 rfl rfl w13443 w13442
theorem w13446 : W 42 81 3 = true := W_cons 42 191 81 3 rfl rfl w13445 w13444
theorem w13448 : W 41 81 3 = true := W_cons 41 181 81 3 rfl rfl w13447 w13446
theorem w13450 : W 40 81 3 = true := W_cons 40 179 81 3 rfl rfl w13449 w13448
theorem w13452 : W 39 81 3 = true := W_cons 39 173 81 3 rfl rfl w13451 w13450
theorem w13454 : W 38 81 3 = true := W_cons 38 167 81 3 rfl rfl w13453 w13452
theorem w13456 : W 37 81 3 = true := W_cons 37 163 81 3 rfl rfl w13455 w13454
theorem w13458 : W 36 81 3 = true := W_cons 36 157 81 3 rfl rfl w13457 w13456
theorem w13460 : W 35 81 3 = true := W_cons 35 151 81 3 rfl rfl w13459 w13458
theorem w13462 : W 34 81 3 = true := W_cons 34 149 81 3 rfl rfl w13461 w13460
theorem w13464 : W 33 81 3 = true := W_cons 33 139 81 3 rfl rfl w13463 w13462
theorem w13466 : W 32 81 3 = true := W_cons 32 137 81 3 rfl rfl w13465 w13464
theorem w13468 : W 31 81 3 = true := W_cons 31 131 81 3 rfl rfl w13467 w13466
theorem w13470 : W 30 81 3 = true := W_cons 30 127 81 3 rfl rfl w13469 w13468
theorem w13472 : W 29 81 3 = true := W_cons 29 113 81 3 rfl rfl w13471 w13470
theorem w13474 : W 28 81 3 = true := W_cons 28 109 81 3 rfl rfl w13473 w13472
theorem w13476 : W 27 81 3 = true := W_cons 27 107 81 3 rfl rfl w13475 w13474
theorem w13478 : W 26 81 3 = true := W_cons 26 103 81 3 rfl rfl w13477 w13476
theorem w13480 : W 25 81 3 = true := W_cons 25 101 81 3 rfl rfl w13479 w13478
theorem w13482 : W 24 81 3 = true := W_cons 24 97 81 3 rfl rfl w13481 w13480
theorem w13484 : W 23 81 3 = true := W_cons 23 89 81 3 rfl rfl w13483 w13482
theorem w13486 : W 22 81 3 = true := W_cons 22 83 81 3 rfl rfl w13485 w13484
theorem w13488 : W 21 81 3 = true := W_cons 21 79 81 3 rfl rfl w13487 w13486
theorem w13490 : W 20 81 3 = true := W_cons 20 73 81 3 rfl rfl w13489 w13488
theorem w13492 : W 19 81 3 = true := W_cons 19 71 81 3 rfl rfl w13491 w13490
theorem w13494 : W 18 81 3 = true := W_cons 18 67 81 3 rfl rfl w13493 w13492
theorem w13496 : W 17 81 3 = true := W_cons 17 61 81 3 rfl rfl w13495 w13494
theorem w13498 : W 16 81 3 = true := W_cons 16 59 81 3 rfl rfl w13497 w13496
theorem w13500 : W 15 81 3 = true := W_cons 15 53 81 3 rfl rfl w13499 w13498
theorem w13502 : W 14 81 3 = true := W_cons 14 47 81 3 rfl rfl w13501 w13500
theorem w13504 : W 13 81 3 = true := W_cons 13 43 81 3 rfl rfl w13503 w13502
theorem w13506 : W 12 81 3 = true := W_cons 12 41 81 3 rfl rfl w13505 w13504
theorem w13508 : W 11 81 3 = true := W_cons 11 37 81 3 rfl rfl w13507 w13506
theorem w13510 : W 10 81 3 = true := W_cons 10 31 81 3 rfl rfl w13509 w13508
theorem w13512 : W 9 81 3 = true := W_cons 9 29 81 3 rfl rfl w13511 w13510
theorem w13514 : W 8 81 3 = true := W_cons 8 23 81 3 rfl rfl w13513 w13512
theorem w13516 : W 7 81 3 = true := W_cons 7 19 81 3 rfl rfl w13515 w13514
theorem w13518 : W 6 81 3 = true := W_cons 6 17 81 3 rfl rfl w13517 w13516
theorem w13520 : W 5 81 3 = true := W_cons 5 13 81 3 rfl rfl w13519 w13518
theorem w13521 : W 4 81 3 = true := W_cons 4 11 81 3 rfl rfl w13395 w13520
theorem w13522 : W 3 81 3 = true := W_cons 3 7 81 3 rfl rfl w13388 w13521
theorem w13523 : W 2 81 3 = true := W_cons 2 5 81 3 rfl rfl w13375 w13522
theorem w13526 : W 3 1215 15 = true := W_cons 3 7 1215 15 rfl rfl w13524 w13525
theorem w13529 : W 3 6075 15 = true := W_cons 3 7 6075 15 rfl rfl w13527 w13528
theorem w13532 : W 3 30375 15 = true := W_cons 3 7 30375 15 rfl rfl w13530 w13531
theorem w13535 : W 3 151875 15 = true := W_cons 3 7 151875 15 rfl rfl w13533 w13534
theorem w13538 : W 3 759375 15 = true := W_cons 3 7 759375 15 rfl rfl w13536 w13537
theorem w13541 : PW 2 5 3 57 94921875 = true := PW_step 2 5 3 56 94921875 rfl w13539 w13540
theorem w13543 : PW 2 5 3 58 18984375 = true := PW_step 2 5 3 57 18984375 rfl w13542 w13541
theorem w13545 : PW 2 5 3 59 3796875 = true := PW_step 2 5 3 58 3796875 rfl w13544 w13543
theorem w13546 : PW 2 5 3 60 759375 = true := PW_step 2 5 3 59 759375 rfl w13538 w13545
theorem w13547 : PW 2 5 3 61 151875 = true := PW_step 2 5 3 60 151875 rfl w13535 w13546
theorem w13548 : PW 2 5 3 62 30375 = true := PW_step 2 5 3 61 30375 rfl w13532 w13547
theorem w13549 : PW 2 5 3 63 6075 = true := PW_step 2 5 3 62 6075 rfl w13529 w13548
theorem w13550 : PW 2 5 3 64 1215 = true := PW_step 2 5 3 63 1215 rfl w13526 w13549
theorem w13553 : PW 3 7 3 59 28588707 = true := PW_step 3 7 3 58 28588707 rfl w13551 w13552
theorem w13555 : PW 3 7 3 60 4084101 = true := PW_step 3 7 3 59 4084101 rfl w13554 w13553
theorem w13557 : PW 3 7 3 61 583443 = true := PW_step 3 7 3 60 583443 rfl w13556 w13555
theorem w13559 : PW 3 7 3 62 83349 = true := PW_step 3 7 3 61 83349 rfl w13558 w13557
theorem w13561 : PW 3 7 3 63 11907 = true := PW_step 3 7 3 62 11907 rfl w13560 w13559
theorem w13563 : PW 3 7 3 64 1701 = true := PW_step 3 7 3 63 1701 rfl w13562 w13561
theorem w13566 : PW 4 11 3 63 29403 = true := PW_step 4 11 3 62 29403 rfl w13564 w13565
theorem w13568 : PW 4 11 3 64 2673 = true := PW_step 4 11 3 63 2673 rfl w13567 w13566
theorem w13571 : W 18 243 3 = true := W_cons 18 67 243 3 rfl rfl w13569 w13570
theorem w13573 : W 17 243 3 = true := W_cons 17 61 243 3 rfl rfl w13572 w13571
theorem w13575 : W 16 243 3 = true := W_cons 16 59 243 3 rfl rfl w13574 w13573
theorem w13577 : W 15 243 3 = true := W_cons 15 53 243 3 rfl rfl w13576 w13575
theorem w13579 : W 14 243 3 = true := W_cons 14 47 243 3 rfl rfl w13578 w13577
theorem w13581 : W 13 243 3 = true := W_cons 13 43 243 3 rfl rfl w13580 w13579
theorem w13583 : W 12 243 3 = true := W_cons 12 41 243 3 rfl rfl w13582 w13581
theorem w13585 : W 11 243 3 = true := W_cons 11 37 243 3 rfl rfl w13584 w13583
theorem w13587 : W 10 243 3 = true := W_cons 10 31 243 3 rfl rfl w13586 w13585
theorem w13589 : W 9 243 3 = true := W_cons 9 29 243 3 rfl rfl w13588 w13587
theorem w13591 : W 8 243 3 = true := W_cons 8 23 243 3 rfl rfl w13590 w13589
theorem w13593 : W 7 243 3 = true := W_cons 7 19 243 3 rfl rfl w13592 w13591
theorem w13595 : W 6 243 3 = true := W_cons 6 17 243 3 rfl rfl w13594 w13593
theorem w13597 : W 5 243 3 = true := W_cons 5 13 243 3 rfl rfl w13596 w13595
theorem w13598 : W 4 243 3 = true := W_cons 4 11 243 3 rfl rfl w13568 w13597
theorem w13599 : W 3 243 3 = true := W_cons 3 7 243 3 rfl rfl w13563 w13598
theorem w13600 : W 2 243 3 = true := W_cons 2 5 243 3 rfl rfl w13550 w13599
theorem w13603 : W 4 3645 15 = true := W_cons 4 11 3645 15 rfl rfl w13601 w13602
theorem w13605 : W 3 3645 15 = true := W_cons 3 7 3645 15 rfl rfl w13604 w13603
theorem w13608 : W 3 18225 15 = true := W_cons 3 7 18225 15 rfl rfl w13606 w13607
theorem w13611 : W 3 91125 15 = true := W_cons 3 7 91125 15 rfl rfl w13609 w13610
theorem w13614 : W 3 2278125 15 = true := W_cons 3 7 2278125 15 rfl rfl w13612 w13613
theorem w13617 : PW 2 5 3 57 284765625 = true := PW_step 2 5 3 56 284765625 rfl w13615 w13616
theorem w13619 : PW 2 5 3 58 56953125 = true := PW_step 2 5 3 57 56953125 rfl w13618 w13617
theorem w13621 : PW 2 5 3 59 11390625 = true := PW_step 2 5 3 58 11390625 rfl w13620 w13619
theorem w13622 : PW 2 5 3 60 2278125 = true := PW_step 2 5 3 59 2278125 rfl w13614 w13621
theorem w13624 : PW 2 5 3 61 455625 = true := PW_step 2 5 3 60 455625 rfl w13623 w13622
theorem w13625 : PW 2 5 3 62 91125 = true := PW_step 2 5 3 61 91125 rfl w13611 w13624
theorem w13626 : PW 2 5 3 63 18225 = true := PW_step 2 5 3 62 18225 rfl w13608 w13625
theorem w13627 : PW 2 5 3 64 3645 = true := PW_step 2 5 3 63 3645 rfl w13605 w13626
theorem w13630 : PW 3 7 3 60 12252303 = true := PW_step 3 7 3 59 12252303 rfl w13628 w13629
theorem w13632 : PW 3 7 3 61 1750329 = true := PW_step 3 7 3 60 1750329 rfl w13631 w13630
theorem w13634 : PW 3 7 3 62 250047 = true := PW_step 3 7 3 61 250047 rfl w13633 w13632
theorem w13636 : PW 3 7 3 63 35721 = true := PW_step 3 7 3 62 35721 rfl w13635 w13634
theorem w13638 : PW 3 7 3 64 5103 = true := PW_step 3 7 3 63 5103 rfl w13637 w13636
theorem w13641 : PW 4 11 3 63 88209 = true := PW_step 4 11 3 62 88209 rfl w13639 w13640
theorem w13643 : PW 4 11 3 64 8019 = true := PW_step 4 11 3 63 8019 rfl w13642 w13641
theorem w13646 : W 12 729 3 = true := W_cons 12 41 729 3 rfl rfl w13644 w13645
theorem w13648 : W 11 729 3 = true := W_cons 11 37 729 3 rfl rfl w13647 w13646
theorem w13650 : W 10 729 3 = true := W_cons 10 31 729 3 rfl rfl w13649 w13648
theorem w13652 : W 9 729 3 = true := W_cons 9 29 729 3 rfl rfl w13651 w13650
theorem w13654 : W 8 729 3 = true := W_cons 8 23 729 3 rfl rfl w13653 w13652
theorem w13656 : W 7 729 3 = true := W_cons 7 19 729 3 rfl rfl w13655 w13654
theorem w13658 : W 6 729 3 = true := W_cons 6 17 729 3 rfl rfl w13657 w13656
theorem w13660 : W 5 729 3 = true := W_cons 5 13 729 3 rfl rfl w13659 w13658
theorem w13661 : W 4 729 3 = true := W_cons 4 11 729 3 rfl rfl w13643 w13660
theorem w13662 : W 3 729 3 = true := W_cons 3 7 729 3 rfl rfl w13638 w13661
theorem w13663 : W 2 729 3 = true := W_cons 2 5 729 3 rfl rfl w13627 w13662
theorem w13666 : W 3 10935 15 = true := W_cons 3 7 10935 15 rfl rfl w13664 w13665
theorem w13669 : W 3 54675 15 = true := W_cons 3 7 54675 15 rfl rfl w13667 w13668
theorem w13672 : W 3 1366875 15 = true := W_cons 3 7 1366875 15 rfl rfl w13670 w13671
theorem w13675 : PW 2 5 3 58 170859375 = true := PW_step 2 5 3 57 170859375 rfl w13673 w13674
theorem w13677 : PW 2 5 3 59 34171875 = true := PW_step 2 5 3 58 34171875 rfl w13676 w13675
theorem w13679 : PW 2 5 3 60 6834375 = true := PW_step 2 5 3 59 6834375 rfl w13678 w13677
theorem w13680 : PW 2 5 3 61 1366875 = true := PW_step 2 5 3 60 1366875 rfl w13672 w13679
theorem w13682 : PW 2 5 3 62 273375 = true := PW_step 2 5 3 61 273375 rfl w13681 w13680
theorem w13683 : PW 2 5 3 63 54675 = true := PW_step 2 5 3 62 54675 rfl w13669 w13682
theorem w13684 : PW 2 5 3 64 10935 = true := PW_step 2 5 3 63 10935 rfl w13666 w13683
theorem w13687 : PW 3 7 3 60 36756909 = true := PW_step 3 7 3 59 36756909 rfl w13685 w13686
theorem w13689 : PW 3 7 3 61 5250987 = true := PW_step 3 7 3 60 5250987 rfl w13688 w13687
theorem w13691 : PW 3 7 3 62 750141 = true := PW_step 3 7 3 61 750141 rfl w13690 w13689
theorem w13693 : PW 3 7 3 63 107163 = true := PW_step 3 7 3 62 107163 rfl w13692 w13691
theorem w13695 : PW 3 7 3 64 15309 = true := PW_step 3 7 3 63 15309 rfl w13694 w13693
theorem w13698 : PW 4 11 3 64 24057 = true := PW_step 4 11 3 63 24057 rfl w13696 w13697
theorem w13701 : W 11 2187 3 = true := W_cons 11 37 2187 3 rfl rfl w13699 w13700
theorem w13703 : W 10 2187 3 = true := W_cons 10 31 2187 3 rfl rfl w13702 w13701
theorem w13705 : W 9 2187 3 = true := W_cons 9 29 2187 3 rfl rfl w13704 w13703
theorem w13707 : W 8 2187 3 = true := W_cons 8 23 2187 3 rfl rfl w13706 w13705
theorem w13709 : W 7 2187 3 = true := W_cons 7 19 2187 3 rfl rfl w13708 w13707
theorem w13711 : W 6 2187 3 = true := W_cons 6 17 2187 3 rfl rfl w13710 w13709
theorem w13713 : W 5 2187 3 = true := W_cons 5 13 2187 3 rfl rfl w13712 w13711
theorem w13714 : W 4 2187 3 = true := W_cons 4 11 2187 3 rfl rfl w13698 w13713
theorem w13715 : W 3 2187 3 = true := W_cons 3 7 2187 3 rfl rfl w13695 w13714
theorem w13716 : W 2 2187 3 = true := W_cons 2 5 2187 3 rfl rfl w13684 w13715
theorem w13719 : W 3 32805 15 = true := W_cons 3 7 32805 15 rfl rfl w13717 w13718
theorem w13722 : W 3 164025 15 = true := W_cons 3 7 164025 15 rfl rfl w13720 w13721
theorem w13725 : W 3 820125 15 = true := W_cons 3 7 820125 15 rfl rfl w13723 w13724
theorem w13728 : PW 2 5 3 59 102515625 = true := PW_step 2 5 3 58 102515625 rfl w13726 w13727
theorem w13730 : PW 2 5 3 60 20503125 = true := PW_step 2 5 3 59 20503125 rfl w13729 w13728
theorem w13732 : PW 2 5 3 61 4100625 = true := PW_step 2 5 3 60 4100625 rfl w13731 w13730
theorem w13733 : PW 2 5 3 62 820125 = true := PW_step 2 5 3 61 820125 rfl w13725 w13732
theorem w13734 : PW 2 5 3 63 164025 = true := PW_step 2 5 3 62 164025 rfl w13722 w13733
theorem w13735 : PW 2 5 3 64 32805 = true := PW_step 2 5 3 63 32805 rfl w13719 w13734
theorem w13738 : PW 3 7 3 61 15752961 = true := PW_step 3 7 3 60 15752961 rfl w13736 w13737
theorem w13740 : PW 3 7 3 62 2250423 = true := PW_step 3 7 3 61 2250423 rfl w13739 w13738
theorem w13742 : PW 3 7 3 63 321489 = true := PW_step 3 7 3 62 321489 rfl w13741 w13740
theorem w13744 : PW 3 7 3 64 45927 = true := PW_step 3 7 3 63 45927 rfl w13743 w13742
theorem w13747 : PW 4 11 3 64 72171 = true := PW_step 4 11 3 63 72171 rfl w13745 w13746
theorem w13750 : W 10 6561 3 = true := W_cons 10 31 6561 3 rfl rfl w13748 w13749
theorem w13752 : W 9 6561 3 = true := W_cons 9 29 6561 3 rfl rfl w13751 w13750
theorem w13754 : W 8 6561 3 = true := W_cons 8 23 6561 3 rfl rfl w13753 w13752
theorem w13756 : W 7 6561 3 = true := W_cons 7 19 6561 3 rfl rfl w13755 w13754
theorem w13758 : W 6 6561 3 = true := W_cons 6 17 6561 3 rfl rfl w13757 w13756
theorem w13760 : W 5 6561 3 = true := W_cons 5 13 6561 3 rfl rfl w13759 w13758
theorem w13761 : W 4 6561 3 = true := W_cons 4 11 6561 3 rfl rfl w13747 w13760
theorem w13762 : W 3 6561 3 = true := W_cons 3 7 6561 3 rfl rfl w13744 w13761
theorem w13763 : W 2 6561 3 = true := W_cons 2 5 6561 3 rfl rfl w13735 w13762
theorem w13766 : W 3 98415 15 = true := W_cons 3 7 98415 15 rfl rfl w13764 w13765
theorem w13769 : W 3 492075 15 = true := W_cons 3 7 492075 15 rfl rfl w13767 w13768
theorem w13772 : W 3 2460375 15 = true := W_cons 3 7 2460375 15 rfl rfl w13770 w13771
theorem w13775 : PW 2 5 3 59 307546875 = true := PW_step 2 5 3 58 307546875 rfl w13773 w13774
theorem w13777 : PW 2 5 3 60 61509375 = true := PW_step 2 5 3 59 61509375 rfl w13776 w13775
theorem w13779 : PW 2 5 3 61 12301875 = true := PW_step 2 5 3 60 12301875 rfl w13778 w13777
theorem w13780 : PW 2 5 3 62 2460375 = true := PW_step 2 5 3 61 2460375 rfl w13772 w13779
theorem w13781 : PW 2 5 3 63 492075 = true := PW_step 2 5 3 62 492075 rfl w13769 w13780
theorem w13782 : PW 2 5 3 64 98415 = true := PW_step 2 5 3 63 98415 rfl w13766 w13781
theorem w13785 : PW 3 7 3 62 6751269 = true := PW_step 3 7 3 61 6751269 rfl w13783 w13784
theorem w13787 : PW 3 7 3 63 964467 = true := PW_step 3 7 3 62 964467 rfl w13786 w13785
theorem w13789 : PW 3 7 3 64 137781 = true := PW_step 3 7 3 63 137781 rfl w13788 w13787
theorem w13792 : W 16 19683 3 = true := W_cons 16 59 19683 3 rfl rfl w13790 w13791
theorem w13794 : W 15 19683 3 = true := W_cons 15 53 19683 3 rfl rfl w13793 w13792
theorem w13796 : W 14 19683 3 = true := W_cons 14 47 19683 3 rfl rfl w13795 w13794
theorem w13798 : W 13 19683 3 = true := W_cons 13 43 19683 3 rfl rfl w13797 w13796
theorem w13800 : W 12 19683 3 = true := W_cons 12 41 19683 3 rfl rfl w13799 w13798
theorem w13802 : W 11 19683 3 = true := W_cons 11 37 19683 3 rfl rfl w13801 w13800
theorem w13804 : W 10 19683 3 = true := W_cons 10 31 19683 3 rfl rfl w13803 w13802
theorem w13806 : W 9 19683 3 = true := W_cons 9 29 19683 3 rfl rfl w13805 w13804
theorem w13808 : W 8 19683 3 = true := W_cons 8 23 19683 3 rfl rfl w13807 w13806
theorem w13810 : W 7 19683 3 = true := W_cons 7 19 19683 3 rfl rfl w13809 w13808
theorem w13812 : W 6 19683 3 = true := W_cons 6 17 19683 3 rfl rfl w13811 w13810
theorem w13814 : W 5 19683 3 = true := W_cons 5 13 19683 3 rfl rfl w13813 w13812
theorem w13816 : W 4 19683 3 = true := W_cons 4 11 19683 3 rfl rfl w13815 w13814
theorem w13817 : W 3 19683 3 = true := W_cons 3 7 19683 3 rfl rfl w13789 w13816
theorem w13818 : W 2 19683 3 = true := W_cons 2 5 19683 3 rfl rfl w13782 w13817
theorem w13821 : W 3 1476225 15 = true := W_cons 3 7 1476225 15 rfl rfl w13819 w13820
theorem w13824 : PW 2 5 3 60 184528125 = true := PW_step 2 5 3 59 184528125 rfl w13822 w13823
theorem w13826 : PW 2 5 3 61 36905625 = true := PW_step 2 5 3 60 36905625 rfl w13825 w13824
theorem w13828 : PW 2 5 3 62 7381125 = true := PW_step 2 5 3 61 7381125 rfl w13827 w13826
theorem w13829 : PW 2 5 3 63 1476225 = true := PW_step 2 5 3 62 1476225 rfl w13821 w13828
theorem w13831 : PW 2 5 3 64 295245 = true := PW_step 2 5 3 63 295245 rfl w13830 w13829
theorem w13834 : PW 3 7 3 62 20253807 = true := PW_step 3 7 3 61 20253807 rfl w13832 w13833
theorem w13836 : PW 3 7 3 63 2893401 = true := PW_step 3 7 3 62 2893401 rfl w13835 w13834
theorem w13838 : PW 3 7 3 64 413343 = true := PW_step 3 7 3 63 413343 rfl w13837 w13836
theorem w13841 : W 259 59049 3 = true := W_cons 259 1657 59049 3 rfl rfl w13839 w13840
theorem w13843 : W 258 59049 3 = true := W_cons 258 1637 59049 3 rfl rfl w13842 w13841
theorem w13845 : W 257 59049 3 = true := W_cons 257 1627 59049 3 rfl rfl w13844 w13843
theorem w13847 : W 256 59049 3 = true := W_cons 256 1621 59049 3 rfl rfl w13846 w13845
theorem w13849 : W 255 59049 3 = true := W_cons 255 1619 59049 3 rfl rfl w13848 w13847
theorem w13851 : W 254 59049 3 = true := W_cons 254 1613 59049 3 rfl rfl w13850 w13849
theorem w13853 : W 253 59049 3 = true := W_cons 253 1609 59049 3 rfl rfl w13852 w13851
theorem w13855 : W 252 59049 3 = true := W_cons 252 1607 59049 3 rfl rfl w13854 w13853
theorem w13857 : W 251 59049 3 = true := W_cons 251 1601 59049 3 rfl rfl w13856 w13855
theorem w13859 : W 250 59049 3 = true := W_cons 250 1597 59049 3 rfl rfl w13858 w13857
theorem w13861 : W 249 59049 3 = true := W_cons 249 1583 59049 3 rfl rfl w13860 w13859
theorem w13863 : W 248 59049 3 = true := W_cons 248 1579 59049 3 rfl rfl w13862 w13861
theorem w13865 : W 247 59049 3 = true := W_cons 247 1571 59049 3 rfl rfl w13864 w13863
theorem w13867 : W 246 59049 3 = true := W_cons 246 1567 59049 3 rfl rfl w13866 w13865
theorem w13869 : W 245 59049 3 = true := W_cons 245 1559 59049 3 rfl rfl w13868 w13867
theorem w13871 : W 244 59049 3 = true := W_cons 244 1553 59049 3 rfl rfl w13870 w13869
theorem w13873 : W 243 59049 3 = true := W_cons 243 1549 59049 3 rfl rfl w13872 w13871
theorem w13875 : W 242 59049 3 = true := W_cons 242 1543 59049 3 rfl rfl w13874 w13873
theorem w13877 : W 241 59049 3 = true := W_cons 241 1531 59049 3 rfl rfl w13876 w13875
theorem w13879 : W 240 59049 3 = true := W_cons 240 1523 59049 3 rfl rfl w13878 w13877
theorem w13881 : W 239 59049 3 = true := W_cons 239 1511 59049 3 rfl rfl w13880 w13879
theorem w13883 : W 238 59049 3 = true := W_cons 238 1499 59049 3 rfl rfl w13882 w13881
theorem w13885 : W 237 59049 3 = true := W_cons 237 1493 59049 3 rfl rfl w13884 w13883
theorem w13887 : W 236 59049 3 = true := W_cons 236 1489 59049 3 rfl rfl w13886 w13885
theorem w13889 : W 235 59049 3 = true := W_cons 235 1487 59049 3 rfl rfl w13888 w13887
theorem w13891 : W 234 59049 3 = true := W_cons 234 1483 59049 3 rfl rfl w13890 w13889
theorem w13893 : W 233 59049 3 = true := W_cons 233 1481 59049 3 rfl rfl w13892 w13891
theorem w13895 : W 232 59049 3 = true := W_cons 232 1471 59049 3 rfl rfl w13894 w13893
theorem w13897 : W 231 59049 3 = true := W_cons 231 1459 59049 3 rfl rfl w13896 w13895
theorem w13899 : W 230 59049 3 = true := W_cons 230 1453 59049 3 rfl rfl w13898 w13897
theorem w13901 : W 229 59049 3 = true := W_cons 229 1451 59049 3 rfl rfl w13900 w13899
theorem w13903 : W 228 59049 3 = true := W_cons 228 1447 59049 3 rfl rfl w13902 w13901
theorem w13905 : W 227 59049 3 = true := W_cons 227 1439 59049 3 rfl rfl w13904 w13903
theorem w13907 : W 226 59049 3 = true := W_cons 226 1433 59049 3 rfl rfl w13906 w13905
theorem w13909 : W 225 59049 3 = true := W_cons 225 1429 59049 3 rfl rfl w13908 w13907
theorem w13911 : W 224 59049 3 = true := W_cons 224 1427 59049 3 rfl rfl w13910 w13909
theorem w13913 : W 223 59049 3 = true := W_cons 223 1423 59049 3 rfl rfl w13912 w13911
theorem w13915 : W 222 59049 3 = true := W_cons 222 1409 59049 3 rfl rfl w13914 w13913
theorem w13917 : W 221 59049 3 = true := W_cons 221 1399 59049 3 rfl rfl w13916 w13915
theorem w13919 : W 220 59049 3 = true := W_cons 220 1381 59049 3 rfl rfl w13918 w13917
theorem w13921 : W 219 59049 3 = true := W_cons 219 1373 59049 3 rfl rfl w13920 w13919
theorem w13923 : W 218 59049 3 = true := W_cons 218 1367 59049 3 rfl rfl w13922 w13921
theorem w13925 : W 217 59049 3 = true := W_cons 217 1361 59049 3 rfl rfl w13924 w13923
theorem w13927 : W 216 59049 3 = true := W_cons 216 1327 59049 3 rfl rfl w13926 w13925
theorem w13929 : W 215 59049 3 = true := W_cons 215 1321 59049 3 rfl rfl w13928 w13927
theorem w13931 : W 214 59049 3 = true := W_cons 214 1319 59049 3 rfl rfl w13930 w13929
theorem w13933 : W 213 59049 3 = true := W_cons 213 1307 59049 3 rfl rfl w13932 w13931
theorem w13935 : W 212 59049 3 = true := W_cons 212 1303 59049 3 rfl rfl w13934 w13933
theorem w13937 : W 211 59049 3 = true := W_cons 211 1301 59049 3 rfl rfl w13936 w13935
theorem w13939 : W 210 59049 3 = true := W_cons 210 1297 59049 3 rfl rfl w13938 w13937
theorem w13941 : W 209 59049 3 = true := W_cons 209 1291 59049 3 rfl rfl w13940 w13939
theorem w13943 : W 208 59049 3 = true := W_cons 208 1289 59049 3 rfl rfl w13942 w13941
theorem w13945 : W 207 59049 3 = true := W_cons 207 1283 59049 3 rfl rfl w13944 w13943
theorem w13947 : W 206 59049 3 = true := W_cons 206 1279 59049 3 rfl rfl w13946 w13945
theorem w13949 : W 205 59049 3 = true := W_cons 205 1277 59049 3 rfl rfl w13948 w13947
theorem w13951 : W 204 59049 3 = true := W_cons 204 1259 59049 3 rfl rfl w13950 w13949
theorem w13953 : W 203 59049 3 = true := W_cons 203 1249 59049 3 rfl rfl w13952 w13951
theorem w13955 : W 202 59049 3 = true := W_cons 202 1237 59049 3 rfl rfl w13954 w13953
theorem w13957 : W 201 59049 3 = true := W_cons 201 1231 59049 3 rfl rfl w13956 w13955
theorem w13959 : W 200 59049 3 = true := W_cons 200 1229 59049 3 rfl rfl w13958 w13957
theorem w13961 : W 199 59049 3 = true := W_cons 199 1223 59049 3 rfl rfl w13960 w13959
theorem w13963 : W 198 59049 3 = true := W_cons 198 1217 59049 3 rfl rfl w13962 w13961
theorem w13965 : W 197 59049 3 = true := W_cons 197 1213 59049 3 rfl rfl w13964 w13963
theorem w13967 : W 196 59049 3 = true := W_cons 196 1201 59049 3 rfl rfl w13966 w13965
theorem w13969 : W 195 59049 3 = true := W_cons 195 1193 59049 3 rfl rfl w13968 w13967
theorem w13971 : W 194 59049 3 = true := W_cons 194 1187 59049 3 rfl rfl w13970 w13969
theorem w13973 : W 193 59049 3 = true := W_cons 193 1181 59049 3 rfl rfl w13972 w13971
theorem w13975 : W 192 59049 3 = true := W_cons 192 1171 59049 3 rfl rfl w13974 w13973
theorem w13977 : W 191 59049 3 = true := W_cons 191 1163 59049 3 rfl rfl w13976 w13975
theorem w13979 : W 190 59049 3 = true := W_cons 190 1153 59049 3 rfl rfl w13978 w13977
theorem w13981 : W 189 59049 3 = true := W_cons 189 1151 59049 3 rfl rfl w13980 w13979
theorem w13983 : W 188 59049 3 = true := W_cons 188 1129 59049 3 rfl rfl w13982 w13981
theorem w13985 : W 187 59049 3 = true := W_cons 187 1123 59049 3 rfl rfl w13984 w13983
theorem w13987 : W 186 59049 3 = true := W_cons 186 1117 59049 3 rfl rfl w13986 w13985
theorem w13989 : W 185 59049 3 = true := W_cons 185 1109 59049 3 rfl rfl w13988 w13987
theorem w13991 : W 184 59049 3 = true := W_cons 184 1103 59049 3 rfl rfl w13990 w13989
theorem w13993 : W 183 59049 3 = true := W_cons 183 1097 59049 3 rfl rfl w13992 w13991
theorem w13995 : W 182 59049 3 = true := W_cons 182 1093 59049 3 rfl rfl w13994 w13993
theorem w13997 : W 181 59049 3 = true := W_cons 181 1091 59049 3 rfl rfl w13996 w13995
theorem w13999 : W 180 59049 3 = true := W_cons 180 1087 59049 3 rfl rfl w13998 w13997
theorem w14001 : W 179 59049 3 = true := W_cons 179 1069 59049 3 rfl rfl w14000 w13999
theorem w14003 : W 178 59049 3 = true := W_cons 178 1063 59049 3 rfl rfl w14002 w14001
theorem w14005 : W 177 59049 3 = true := W_cons 177 1061 59049 3 rfl rfl w14004 w14003
theorem w14007 : W 176 59049 3 = true := W_cons 176 1051 59049 3 rfl rfl w14006 w14005
theorem w14009 : W 175 59049 3 = true := W_cons 175 1049 59049 3 rfl rfl w14008 w14007
theorem w14011 : W 174 59049 3 = true := W_cons 174 1039 59049 3 rfl rfl w14010 w14009
theorem w14013 : W 173 59049 3 = true := W_cons 173 1033 59049 3 rfl rfl w14012 w14011
theorem w14015 : W 172 59049 3 = true := W_cons 172 1031 59049 3 rfl rfl w14014 w14013
theorem w14017 : W 171 59049 3 = true := W_cons 171 1021 59049 3 rfl rfl w14016 w14015
theorem w14019 : W 170 59049 3 = true := W_cons 170 1019 59049 3 rfl rfl w14018 w14017
theorem w14021 : W 169 59049 3 = true := W_cons 169 1013 59049 3 rfl rfl w14020 w14019
theorem w14023 : W 168 59049 3 = true := W_cons 168 1009 59049 3 rfl rfl w14022 w14021
theorem w14025 : W 167 59049 3 = true := W_cons 167 997 59049 3 rfl rfl w14024 w14023
theorem w14027 : W 166 59049 3 = true := W_cons 166 991 59049 3 rfl rfl w14026 w14025
theorem w14029 : W 165 59049 3 = true := W_cons 165 983 59049 3 rfl rfl w14028 w14027
theorem w14031 : W 164 59049 3 = true := W_cons 164 977 59049 3 rfl rfl w14030 w14029
theorem w14033 : W 163 59049 3 = true := W_cons 163 971 59049 3 rfl rfl w14032 w14031
theorem w14035 : W 162 59049 3 = true := W_cons 162 967 59049 3 rfl rfl w14034 w14033
theorem w14037 : W 161 59049 3 = true := W_cons 161 953 59049 3 rfl rfl w14036 w14035
theorem w14039 : W 160 59049 3 = true := W_cons 160 947 59049 3 rfl rfl w14038 w14037
theorem w14041 : W 159 59049 3 = true := W_cons 159 941 59049 3 rfl rfl w14040 w14039
theorem w14043 : W 158 59049 3 = true := W_cons 158 937 59049 3 rfl rfl w14042 w14041
theorem w14045 : W 157 59049 3 = true := W_cons 157 929 59049 3 rfl rfl w14044 w14043
theorem w14047 : W 156 59049 3 = true := W_cons 156 919 59049 3 rfl rfl w14046 w14045
theorem w14049 : W 155 59049 3 = true := W_cons 155 911 59049 3 rfl rfl w14048 w14047
theorem w14051 : W 154 59049 3 = true := W_cons 154 907 59049 3 rfl rfl w14050 w14049
theorem w14053 : W 153 59049 3 = true := W_cons 153 887 59049 3 rfl rfl w14052 w14051
theorem w14055 : W 152 59049 3 = true := W_cons 152 883 59049 3 rfl rfl w14054 w14053
theorem w14057 : W 151 59049 3 = true := W_cons 151 881 59049 3 rfl rfl w14056 w14055
theorem w14059 : W 150 59049 3 = true := W_cons 150 877 59049 3 rfl rfl w14058 w14057
theorem w14061 : W 149 59049 3 = true := W_cons 149 863 59049 3 rfl rfl w14060 w14059
theorem w14063 : W 148 59049 3 = true := W_cons 148 859 59049 3 rfl rfl w14062 w14061
theorem w14065 : W 147 59049 3 = true := W_cons 147 857 59049 3 rfl rfl w14064 w14063
theorem w14067 : W 146 59049 3 = true := W_cons 146 853 59049 3 rfl rfl w14066 w14065
theorem w14069 : W 145 59049 3 = true := W_cons 145 839 59049 3 rfl rfl w14068 w14067
theorem w14071 : W 144 59049 3 = true := W_cons 144 829 59049 3 rfl rfl w14070 w14069
theorem w14073 : W 143 59049 3 = true := W_cons 143 827 59049 3 rfl rfl w14072 w14071
theorem w14075 : W 142 59049 3 = true := W_cons 142 823 59049 3 rfl rfl w14074 w14073
theorem w14077 : W 141 59049 3 = true := W_cons 141 821 59049 3 rfl rfl w14076 w14075
theorem w14079 : W 140 59049 3 = true := W_cons 140 811 59049 3 rfl rfl w14078 w14077
theorem w14081 : W 139 59049 3 = true := W_cons 139 809 59049 3 rfl rfl w14080 w14079
theorem w14083 : W 138 59049 3 = true := W_cons 138 797 59049 3 rfl rfl w14082 w14081
theorem w14085 : W 137 59049 3 = true := W_cons 137 787 59049 3 rfl rfl w14084 w14083
theorem w14087 : W 136 59049 3 = true := W_cons 136 773 59049 3 rfl rfl w14086 w14085
theorem w14089 : W 135 59049 3 = true := W_cons 135 769 59049 3 rfl rfl w14088 w14087
theorem w14091 : W 134 59049 3 = true := W_cons 134 761 59049 3 rfl rfl w14090 w14089
theorem w14093 : W 133 59049 3 = true := W_cons 133 757 59049 3 rfl rfl w14092 w14091
theorem w14095 : W 132 59049 3 = true := W_cons 132 751 59049 3 rfl rfl w14094 w14093
theorem w14097 : W 131 59049 3 = true := W_cons 131 743 59049 3 rfl rfl w14096 w14095
theorem w14099 : W 130 59049 3 = true := W_cons 130 739 59049 3 rfl rfl w14098 w14097
theorem w14101 : W 129 59049 3 = true := W_cons 129 733 59049 3 rfl rfl w14100 w14099
theorem w14103 : W 128 59049 3 = true := W_cons 128 727 59049 3 rfl rfl w14102 w14101
theorem w14105 : W 127 59049 3 = true := W_cons 127 719 59049 3 rfl rfl w14104 w14103
theorem w14107 : W 126 59049 3 = true := W_cons 126 709 59049 3 rfl rfl w14106 w14105
theorem w14109 : W 125 59049 3 = true := W_cons 125 701 59049 3 rfl rfl w14108 w14107
theorem w14111 : W 124 59049 3 = true := W_cons 124 691 59049 3 rfl rfl w14110 w14109
theorem w14113 : W 123 59049 3 = true := W_cons 123 683 59049 3 rfl rfl w14112 w14111
theorem w14115 : W 122 59049 3 = true := W_cons 122 677 59049 3 rfl rfl w14114 w14113
theorem w14117 : W 121 59049 3 = true := W_cons 121 673 59049 3 rfl rfl w14116 w14115
theorem w14119 : W 120 59049 3 = true := W_cons 120 661 59049 3 rfl rfl w14118 w14117
theorem w14121 : W 119 59049 3 = true := W_cons 119 659 59049 3 rfl rfl w14120 w14119
theorem w14123 : W 118 59049 3 = true := W_cons 118 653 59049 3 rfl rfl w14122 w14121
theorem w14125 : W 117 59049 3 = true := W_cons 117 647 59049 3 rfl rfl w14124 w14123
theorem w14127 : W 116 59049 3 = true := W_cons 116 643 59049 3 rfl rfl w14126 w14125
theorem w14129 : W 115 59049 3 = true := W_cons 115 641 59049 3 rfl rfl w14128 w14127
theorem w14131 : W 114 59049 3 = true := W_cons 114 631 59049 3 rfl rfl w14130 w14129
theorem w14133 : W 113 59049 3 = true := W_cons 113 619 59049 3 rfl rfl w14132 w14131
theorem w14135 : W 112 59049 3 = true := W_cons 112 617 59049 3 rfl rfl w14134 w14133
theorem w14137 : W 111 59049 3 = true := W_cons 111 613 59049 3 rfl rfl w14136 w14135
theorem w14139 : W 110 59049 3 = true := W_cons 110 607 59049 3 rfl rfl w14138 w14137
theorem w14141 : W 109 59049 3 = true := W_cons 109 601 59049 3 rfl rfl w14140 w14139
theorem w14143 : W 108 59049 3 = true := W_cons 108 599 59049 3 rfl rfl w14142 w14141
theorem w14145 : W 107 59049 3 = true := W_cons 107 593 59049 3 rfl rfl w14144 w14143
theorem w14147 : W 106 59049 3 = true := W_cons 106 587 59049 3 rfl rfl w14146 w14145
theorem w14149 : W 105 59049 3 = true := W_cons 105 577 59049 3 rfl rfl w14148 w14147
theorem w14151 : W 104 59049 3 = true := W_cons 104 571 59049 3 rfl rfl w14150 w14149
theorem w14153 : W 103 59049 3 = true := W_cons 103 569 59049 3 rfl rfl w14152 w14151
theorem w14155 : W 102 59049 3 = true := W_cons 102 563 59049 3 rfl rfl w14154 w14153
theorem w14157 : W 101 59049 3 = true := W_cons 101 557 59049 3 rfl rfl w14156 w14155
theorem w14159 : W 100 59049 3 = true := W_cons 100 547 59049 3 rfl rfl w14158 w14157
theorem w14161 : W 99 59049 3 = true := W_cons 99 541 59049 3 rfl rfl w14160 w14159
theorem w14163 : W 98 59049 3 = true := W_cons 98 523 59049 3 rfl rfl w14162 w14161
theorem w14165 : W 97 59049 3 = true := W_cons 97 521 59049 3 rfl rfl w14164 w14163
theorem w14167 : W 96 59049 3 = true := W_cons 96 509 59049 3 rfl rfl w14166 w14165
theorem w14169 : W 95 59049 3 = true := W_cons 95 503 59049 3 rfl rfl w14168 w14167
theorem w14171 : W 94 59049 3 = true := W_cons 94 499 59049 3 rfl rfl w14170 w14169
theorem w14173 : W 93 59049 3 = true := W_cons 93 491 59049 3 rfl rfl w14172 w14171
theorem w14175 : W 92 59049 3 = true := W_cons 92 487 59049 3 rfl rfl w14174 w14173
theorem w14177 : W 91 59049 3 = true := W_cons 91 479 59049 3 rfl rfl w14176 w14175
theorem w14179 : W 90 59049 3 = true := W_cons 90 467 59049 3 rfl rfl w14178 w14177
theorem w14181 : W 89 59049 3 = true := W_cons 89 463 59049 3 rfl rfl w14180 w14179
theorem w14183 : W 88 59049 3 = true := W_cons 88 461 59049 3 rfl rfl w14182 w14181
theorem w14185 : W 87 59049 3 = true := W_cons 87 457 59049 3 rfl rfl w14184 w14183
theorem w14187 : W 86 59049 3 = true := W_cons 86 449 59049 3 rfl rfl w14186 w14185
theorem w14189 : W 85 59049 3 = true := W_cons 85 443 59049 3 rfl rfl w14188 w14187
theorem w14191 : W 84 59049 3 = true := W_cons 84 439 59049 3 rfl rfl w14190 w14189
theorem w14193 : W 83 59049 3 = true := W_cons 83 433 59049 3 rfl rfl w14192 w14191
theorem w14195 : W 82 59049 3 = true := W_cons 82 431 59049 3 rfl rfl w14194 w14193
theorem w14197 : W 81 59049 3 = true := W_cons 81 421 59049 3 rfl rfl w14196 w14195
theorem w14199 : W 80 59049 3 = true := W_cons 80 419 59049 3 rfl rfl w14198 w14197
theorem w14201 : W 79 59049 3 = true := W_cons 79 409 59049 3 rfl rfl w14200 w14199
theorem w14203 : W 78 59049 3 = true := W_cons 78 401 59049 3 rfl rfl w14202 w14201
theorem w14205 : W 77 59049 3 = true := W_cons 77 397 59049 3 rfl rfl w14204 w14203
theorem w14207 : W 76 59049 3 = true := W_cons 76 389 59049 3 rfl rfl w14206 w14205
theorem w14209 : W 75 59049 3 = true := W_cons 75 383 59049 3 rfl rfl w14208 w14207
theorem w14211 : W 74 59049 3 = true := W_cons 74 379 59049 3 rfl rfl w14210 w14209
theorem w14213 : W 73 59049 3 = true := W_cons 73 373 59049 3 rfl rfl w14212 w14211
theorem w14215 : W 72 59049 3 = true := W_cons 72 367 59049 3 rfl rfl w14214 w14213
theorem w14217 : W 71 59049 3 = true := W_cons 71 359 59049 3 rfl rfl w14216 w14215
theorem w14219 : W 70 59049 3 = true := W_cons 70 353 59049 3 rfl rfl w14218 w14217
theorem w14221 : W 69 59049 3 = true := W_cons 69 349 59049 3 rfl rfl w14220 w14219
theorem w14223 : W 68 59049 3 = true := W_cons 68 347 59049 3 rfl rfl w14222 w14221
theorem w14225 : W 67 59049 3 = true := W_cons 67 337 59049 3 rfl rfl w14224 w14223
theorem w14227 : W 66 59049 3 = true := W_cons 66 331 59049 3 rfl rfl w14226 w14225
theorem w14229 : W 65 59049 3 = true := W_cons 65 317 59049 3 rfl rfl w14228 w14227
theorem w14231 : W 64 59049 3 = true := W_cons 64 313 59049 3 rfl rfl w14230 w14229
theorem w14233 : W 63 59049 3 = true := W_cons 63 311 59049 3 rfl rfl w14232 w14231
theorem w14235 : W 62 59049 3 = true := W_cons 62 307 59049 3 rfl rfl w14234 w14233
theorem w14237 : W 61 59049 3 = true := W_cons 61 293 59049 3 rfl rfl w14236 w14235
theorem w14239 : W 60 59049 3 = true := W_cons 60 283 59049 3 rfl rfl w14238 w14237
theorem w14241 : W 59 59049 3 = true := W_cons 59 281 59049 3 rfl rfl w14240 w14239
theorem w14243 : W 58 59049 3 = true := W_cons 58 277 59049 3 rfl rfl w14242 w14241
theorem w14245 : W 57 59049 3 = true := W_cons 57 271 59049 3 rfl rfl w14244 w14243
theorem w14247 : W 56 59049 3 = true := W_cons 56 269 59049 3 rfl rfl w14246 w14245
theorem w14249 : W 55 59049 3 = true := W_cons 55 263 59049 3 rfl rfl w14248 w14247
theorem w14251 : W 54 59049 3 = true := W_cons 54 257 59049 3 rfl rfl w14250 w14249
theorem w14253 : W 53 59049 3 = true := W_cons 53 251 59049 3 rfl rfl w14252 w14251
theorem w14255 : W 52 59049 3 = true := W_cons 52 241 59049 3 rfl rfl w14254 w14253
theorem w14257 : W 51 59049 3 = true := W_cons 51 239 59049 3 rfl rfl w14256 w14255
theorem w14259 : W 50 59049 3 = true := W_cons 50 233 59049 3 rfl rfl w14258 w14257
theorem w14261 : W 49 59049 3 = true := W_cons 49 229 59049 3 rfl rfl w14260 w14259
theorem w14263 : W 48 59049 3 = true := W_cons 48 227 59049 3 rfl rfl w14262 w14261
theorem w14265 : W 47 59049 3 = true := W_cons 47 223 59049 3 rfl rfl w14264 w14263
theorem w14267 : W 46 59049 3 = true := W_cons 46 211 59049 3 rfl rfl w14266 w14265
theorem w14269 : W 45 59049 3 = true := W_cons 45 199 59049 3 rfl rfl w14268 w14267
theorem w14271 : W 44 59049 3 = true := W_cons 44 197 59049 3 rfl rfl w14270 w14269
theorem w14273 : W 43 59049 3 = true := W_cons 43 193 59049 3 rfl rfl w14272 w14271
theorem w14275 : W 42 59049 3 = true := W_cons 42 191 59049 3 rfl rfl w14274 w14273
theorem w14277 : W 41 59049 3 = true := W_cons 41 181 59049 3 rfl rfl w14276 w14275
theorem w14279 : W 40 59049 3 = true := W_cons 40 179 59049 3 rfl rfl w14278 w14277
theorem w14281 : W 39 59049 3 = true := W_cons 39 173 59049 3 rfl rfl w14280 w14279
theorem w14283 : W 38 59049 3 = true := W_cons 38 167 59049 3 rfl rfl w14282 w14281
theorem w14285 : W 37 59049 3 = true := W_cons 37 163 59049 3 rfl rfl w14284 w14283
theorem w14287 : W 36 59049 3 = true := W_cons 36 157 59049 3 rfl rfl w14286 w14285
theorem w14289 : W 35 59049 3 = true := W_cons 35 151 59049 3 rfl rfl w14288 w14287
theorem w14291 : W 34 59049 3 = true := W_cons 34 149 59049 3 rfl rfl w14290 w14289
theorem w14293 : W 33 59049 3 = true := W_cons 33 139 59049 3 rfl rfl w14292 w14291
theorem w14295 : W 32 59049 3 = true := W_cons 32 137 59049 3 rfl rfl w14294 w14293
theorem w14297 : W 31 59049 3 = true := W_cons 31 131 59049 3 rfl rfl w14296 w14295
theorem w14299 : W 30 59049 3 = true := W_cons 30 127 59049 3 rfl rfl w14298 w14297
theorem w14301 : W 29 59049 3 = true := W_cons 29 113 59049 3 rfl rfl w14300 w14299
theorem w14303 : W 28 59049 3 = true := W_cons 28 109 59049 3 rfl rfl w14302 w14301
theorem w14305 : W 27 59049 3 = true := W_cons 27 107 59049 3 rfl rfl w14304 w14303
theorem w14307 : W 26 59049 3 = true := W_cons 26 103 59049 3 rfl rfl w14306 w14305
theorem w14309 : W 25 59049 3 = true := W_cons 25 101 59049 3 rfl rfl w14308 w14307
theorem w14311 : W 24 59049 3 = true := W_cons 24 97 59049 3 rfl rfl w14310 w14309
theorem w14313 : W 23 59049 3 = true := W_cons 23 89 59049 3 rfl rfl w14312 w14311
theorem w14315 : W 22 59049 3 = true := W_cons 22 83 59049 3 rfl rfl w14314 w14313
theorem w14317 : W 21 59049 3 = true := W_cons 21 79 59049 3 rfl rfl w14316 w14315
theorem w14319 : W 20 59049 3 = true := W_cons 20 73 59049 3 rfl rfl w14318 w14317
theorem w14321 : W 19 59049 3 = true := W_cons 19 71 59049 3 rfl rfl w14320 w14319
theorem w14323 : W 18 59049 3 = true := W_cons 18 67 59049 3 rfl rfl w14322 w14321
theorem w14325 : W 17 59049 3 = true := W_cons 17 61 59049 3 rfl rfl w14324 w14323
theorem w14327 : W 16 59049 3 = true := W_cons 16 59 59049 3 rfl rfl w14326 w14325
theorem w14329 : W 15 59049 3 = true := W_cons 15 53 59049 3 rfl rfl w14328 w14327
theorem w14331 : W 14 59049 3 = true := W_cons 14 47 59049 3 rfl rfl w14330 w14329
theorem w14333 : W 13 59049 3 = true := W_cons 13 43 59049 3 rfl rfl w14332 w14331
theorem w14335 : W 12 59049 3 = true := W_cons 12 41 59049 3 rfl rfl w14334 w14333
theorem w14337 : W 11 59049 3 = true := W_cons 11 37 59049 3 rfl rfl w14336 w14335
theorem w14339 : W 10 59049 3 = true := W_cons 10 31 59049 3 rfl rfl w14338 w14337
theorem w14341 : W 9 59049 3 = true := W_cons 9 29 59049 3 rfl rfl w14340 w14339
theorem w14343 : W 8 59049 3 = true := W_cons 8 23 59049 3 rfl rfl w14342 w14341
theorem w14345 : W 7 59049 3 = true := W_cons 7 19 59049 3 rfl rfl w14344 w14343
theorem w14347 : W 6 59049 3 = true := W_cons 6 17 59049 3 rfl rfl w14346 w14345
theorem w14349 : W 5 59049 3 = true := W_cons 5 13 59049 3 rfl rfl w14348 w14347
theorem w14351 : W 4 59049 3 = true := W_cons 4 11 59049 3 rfl rfl w14350 w14349
theorem w14352 : W 3 59049 3 = true := W_cons 3 7 59049 3 rfl rfl w13838 w14351
theorem w14353 : W 2 59049 3 = true := W_cons 2 5 59049 3 rfl rfl w13831 w14352
theorem w14356 : W 3 885735 15 = true := W_cons 3 7 885735 15 rfl rfl w14354 w14355
theorem w14359 : PW 2 5 3 61 110716875 = true := PW_step 2 5 3 60 110716875 rfl w14357 w14358
theorem w14361 : PW 2 5 3 62 22143375 = true := PW_step 2 5 3 61 22143375 rfl w14360 w14359
theorem w14363 : PW 2 5 3 63 4428675 = true := PW_step 2 5 3 62 4428675 rfl w14362 w14361
theorem w14364 : PW 2 5 3 64 885735 = true := PW_step 2 5 3 63 885735 rfl w14356 w14363
theorem w14367 : PW 3 7 3 63 8680203 = true := PW_step 3 7 3 62 8680203 rfl w14365 w14366
theorem w14369 : PW 3 7 3 64 1240029 = true := PW_step 3 7 3 63 1240029 rfl w14368 w14367
theorem w14372 : W 57 177147 3 = true := W_cons 57 271 177147 3 rfl rfl w14370 w14371
theorem w14374 : W 56 177147 3 = true := W_cons 56 269 177147 3 rfl rfl w14373 w14372
theorem w14376 : W 55 177147 3 = true := W_cons 55 263 177147 3 rfl rfl w14375 w14374
theorem w14378 : W 54 177147 3 = true := W_cons 54 257 177147 3 rfl rfl w14377 w14376
theorem w14380 : W 53 177147 3 = true := W_cons 53 251 177147 3 rfl rfl w14379 w14378
theorem w14382 : W 52 177147 3 = true := W_cons 52 241 177147 3 rfl rfl w14381 w14380
theorem w14384 : W 51 177147 3 = true := W_cons 51 239 177147 3 rfl rfl w14383 w14382
theorem w14386 : W 50 177147 3 = true := W_cons 50 233 177147 3 rfl rfl w14385 w14384
theorem w14388 : W 49 177147 3 = true := W_cons 49 229 177147 3 rfl rfl w14387 w14386
theorem w14390 : W 48 177147 3 = true := W_cons 48 227 177147 3 rfl rfl w14389 w14388
theorem w14392 : W 47 177147 3 = true := W_cons 47 223 177147 3 rfl rfl w14391 w14390
theorem w14394 : W 46 177147 3 = true := W_cons 46 211 177147 3 rfl rfl w14393 w14392
theorem w14396 : W 45 177147 3 = true := W_cons 45 199 177147 3 rfl rfl w14395 w14394
theorem w14398 : W 44 177147 3 = true := W_cons 44 197 177147 3 rfl rfl w14397 w14396
theorem w14400 : W 43 177147 3 = true := W_cons 43 193 177147 3 rfl rfl w14399 w14398
theorem w14402 : W 42 177147 3 = true := W_cons 42 191 177147 3 rfl rfl w14401 w14400
theorem w14404 : W 41 177147 3 = true := W_cons 41 181 177147 3 rfl rfl w14403 w14402
theorem w14406 : W 40 177147 3 = true := W_cons 40 179 177147 3 rfl rfl w14405 w14404
theorem w14408 : W 39 177147 3 = true := W_cons 39 173 177147 3 rfl rfl w14407 w14406
theorem w14410 : W 38 177147 3 = true := W_cons 38 167 177147 3 rfl rfl w14409 w14408
theorem w14412 : W 37 177147 3 = true := W_cons 37 163 177147 3 rfl rfl w14411 w14410
theorem w14414 : W 36 177147 3 = true := W_cons 36 157 177147 3 rfl rfl w14413 w14412
theorem w14416 : W 35 177147 3 = true := W_cons 35 151 177147 3 rfl rfl w14415 w14414
theorem w14418 : W 34 177147 3 = true := W_cons 34 149 177147 3 rfl rfl w14417 w14416
theorem w14420 : W 33 177147 3 = true := W_cons 33 139 177147 3 rfl rfl w14419 w14418
theorem w14422 : W 32 177147 3 = true := W_cons 32 137 177147 3 rfl rfl w14421 w14420
theorem w14424 : W 31 177147 3 = true := W_cons 31 131 177147 3 rfl rfl w14423 w14422
theorem w14426 : W 30 177147 3 = true := W_cons 30 127 177147 3 rfl rfl w14425 w14424
theorem w14428 : W 29 177147 3 = true := W_cons 29 113 177147 3 rfl rfl w14427 w14426
theorem w14430 : W 28 177147 3 = true := W_cons 28 109 177147 3 rfl rfl w14429 w14428
theorem w14432 : W 27 177147 3 = true := W_cons 27 107 177147 3 rfl rfl w14431 w14430
theorem w14434 : W 26 177147 3 = true := W_cons 26 103 177147 3 rfl rfl w14433 w14432
theorem w14436 : W 25 177147 3 = true := W_cons 25 101 177147 3 rfl rfl w14435 w14434
theorem w14438 : W 24 177147 3 = true := W_cons 24 97 177147 3 rfl rfl w14437 w14436
theorem w14440 : W 23 177147 3 = true := W_cons 23 89 177147 3 rfl rfl w14439 w14438
theorem w14442 : W 22 177147 3 = true := W_cons 22 83 177147 3 rfl rfl w14441 w14440
theorem w14444 : W 21 177147 3 = true := W_cons 21 79 177147 3 rfl rfl w14443 w14442
theorem w14446 : W 20 177147 3 = true := W_cons 20 73 177147 3 rfl rfl w14445 w14444
theorem w14448 : W 19 177147 3 = true := W_cons 19 71 177147 3 rfl rfl w14447 w14446
theorem w14450 : W 18 177147 3 = true := W_cons 18 67 177147 3 rfl rfl w14449 w14448
theorem w14452 : W 17 177147 3 = true := W_cons 17 61 177147 3 rfl rfl w14451 w14450
theorem w14454 : W 16 177147 3 = true := W_cons 16 59 177147 3 rfl rfl w14453 w14452
theorem w14456 : W 15 177147 3 = true := W_cons 15 53 177147 3 rfl rfl w14455 w14454
theorem w14458 : W 14 177147 3 = true := W_cons 14 47 177147 3 rfl rfl w14457 w14456
theorem w14460 : W 13 177147 3 = true := W_cons 13 43 177147 3 rfl rfl w14459 w14458
theorem w14462 : W 12 177147 3 = true := W_cons 12 41 177147 3 rfl rfl w14461 w14460
theorem w14464 : W 11 177147 3 = true := W_cons 11 37 177147 3 rfl rfl w14463 w14462
theorem w14466 : W 10 177147 3 = true := W_cons 10 31 177147 3 rfl rfl w14465 w14464
theorem w14468 : W 9 177147 3 = true := W_cons 9 29 177147 3 rfl rfl w14467 w14466
theorem w14470 : W 8 177147 3 = true := W_cons 8 23 177147 3 rfl rfl w14469 w14468
theorem w14472 : W 7 177147 3 = true := W_cons 7 19 177147 3 rfl rfl w14471 w14470
theorem w14474 : W 6 177147 3 = true := W_cons 6 17 177147 3 rfl rfl w14473 w14472
theorem w14476 : W 5 177147 3 = true := W_cons 5 13 177147 3 rfl rfl w14475 w14474
theorem w14478 : W 4 177147 3 = true := W_cons 4 11 177147 3 rfl rfl w14477 w14476
theorem w14479 : W 3 177147 3 = true := W_cons 3 7 177147 3 rfl rfl w14369 w14478
theorem w14480 : W 2 177147 3 = true := W_cons 2 5 177147 3 rfl rfl w14364 w14479
theorem w14483 : PW 2 5 3 61 332150625 = true := PW_step 2 5 3 60 332150625 rfl w14481 w14482
theorem w14485 : PW 2 5 3 62 66430125 = true := PW_step 2 5 3 61 66430125 rfl w14484 w14483
theorem w14487 : PW 2 5 3 63 13286025 = true := PW_step 2 5 3 62 13286025 rfl w14486 w14485
theorem w14489 : PW 2 5 3 64 2657205 = true := PW_step 2 5 3 63 2657205 rfl w14488 w14487
theorem w14492 : PW 3 7 3 63 26040609 = true := PW_step 3 7 3 62 26040609 rfl w14490 w14491
theorem w14494 : PW 3 7 3 64 3720087 = true := PW_step 3 7 3 63 3720087 rfl w14493 w14492
theorem w14497 : W 10 531441 3 = true := W_cons 10 31 531441 3 rfl rfl w14495 w14496
theorem w14499 : W 9 531441 3 = true := W_cons 9 29 531441 3 rfl rfl w14498 w14497
theorem w14501 : W 8 531441 3 = true := W_cons 8 23 531441 3 rfl rfl w14500 w14499
theorem w14503 : W 7 531441 3 = true := W_cons 7 19 531441 3 rfl rfl w14502 w14501
theorem w14505 : W 6 531441 3 = true := W_cons 6 17 531441 3 rfl rfl w14504 w14503
theorem w14507 : W 5 531441 3 = true := W_cons 5 13 531441 3 rfl rfl w14506 w14505
theorem w14509 : W 4 531441 3 = true := W_cons 4 11 531441 3 rfl rfl w14508 w14507
theorem w14510 : W 3 531441 3 = true := W_cons 3 7 531441 3 rfl rfl w14494 w14509
theorem w14511 : W 2 531441 3 = true := W_cons 2 5 531441 3 rfl rfl w14489 w14510
theorem w14514 : PW 2 5 3 62 199290375 = true := PW_step 2 5 3 61 199290375 rfl w14512 w14513
theorem w14516 : PW 2 5 3 63 39858075 = true := PW_step 2 5 3 62 39858075 rfl w14515 w14514
theorem w14518 : PW 2 5 3 64 7971615 = true := PW_step 2 5 3 63 7971615 rfl w14517 w14516
theorem w14521 : PW 3 7 3 64 11160261 = true := PW_step 3 7 3 63 11160261 rfl w14519 w14520
theorem w14524 : W 9 1594323 3 = true := W_cons 9 29 1594323 3 rfl rfl w14522 w14523
theorem w14526 : W 8 1594323 3 = true := W_cons 8 23 1594323 3 rfl rfl w14525 w14524
theorem w14528 : W 7 1594323 3 = true := W_cons 7 19 1594323 3 rfl rfl w14527 w14526
theorem w14530 : W 6 1594323 3 = true := W_cons 6 17 1594323 3 rfl rfl w14529 w14528
theorem w14532 : W 5 1594323 3 = true := W_cons 5 13 1594323 3 rfl rfl w14531 w14530
theorem w14534 : W 4 1594323 3 = true := W_cons 4 11 1594323 3 rfl rfl w14533 w14532
theorem w14535 : W 3 1594323 3 = true := W_cons 3 7 1594323 3 rfl rfl w14521 w14534
theorem w14536 : W 2 1594323 3 = true := W_cons 2 5 1594323 3 rfl rfl w14518 w14535
theorem w14539 : PW 2 5 3 63 119574225 = true := PW_step 2 5 3 62 119574225 rfl w14537 w14538
theorem w14541 : PW 2 5 3 64 23914845 = true := PW_step 2 5 3 63 23914845 rfl w14540 w14539
theorem w14544 : PW 3 7 3 64 33480783 = true := PW_step 3 7 3 63 33480783 rfl w14542 w14543
theorem w14547 : W 9 4782969 3 = true := W_cons 9 29 4782969 3 rfl rfl w14545 w14546
theorem w14549 : W 8 4782969 3 = true := W_cons 8 23 4782969 3 rfl rfl w14548 w14547
theorem w14551 : W 7 4782969 3 = true := W_cons 7 19 4782969 3 rfl rfl w14550 w14549
theorem w14553 : W 6 4782969 3 = true := W_cons 6 17 4782969 3 rfl rfl w14552 w14551
theorem w14555 : W 5 4782969 3 = true := W_cons 5 13 4782969 3 rfl rfl w14554 w14553
theorem w14557 : W 4 4782969 3 = true := W_cons 4 11 4782969 3 rfl rfl w14556 w14555
theorem w14558 : W 3 4782969 3 = true := W_cons 3 7 4782969 3 rfl rfl w14544 w14557
theorem w14559 : W 2 4782969 3 = true := W_cons 2 5 4782969 3 rfl rfl w14541 w14558
theorem w14562 : PW 2 5 3 63 358722675 = true := PW_step 2 5 3 62 358722675 rfl w14560 w14561
theorem w14564 : PW 2 5 3 64 71744535 = true := PW_step 2 5 3 63 71744535 rfl w14563 w14562
theorem w14567 : W 8 14348907 3 = true := W_cons 8 23 14348907 3 rfl rfl w14565 w14566
theorem w14569 : W 7 14348907 3 = true := W_cons 7 19 14348907 3 rfl rfl w14568 w14567
theorem w14571 : W 6 14348907 3 = true := W_cons 6 17 14348907 3 rfl rfl w14570 w14569
theorem w14573 : W 5 14348907 3 = true := W_cons 5 13 14348907 3 rfl rfl w14572 w14571
theorem w14575 : W 4 14348907 3 = true := W_cons 4 11 14348907 3 rfl rfl w14574 w14573
theorem w14577 : W 3 14348907 3 = true := W_cons 3 7 14348907 3 rfl rfl w14576 w14575
theorem w14578 : W 2 14348907 3 = true := W_cons 2 5 14348907 3 rfl rfl w14564 w14577
theorem w14581 : PW 2 5 3 64 215233605 = true := PW_step 2 5 3 63 215233605 rfl w14579 w14580
theorem w14584 : W 10 43046721 3 = true := W_cons 10 31 43046721 3 rfl rfl w14582 w14583
theorem w14586 : W 9 43046721 3 = true := W_cons 9 29 43046721 3 rfl rfl w14585 w14584
theorem w14588 : W 8 43046721 3 = true := W_cons 8 23 43046721 3 rfl rfl w14587 w14586
theorem w14590 : W 7 43046721 3 = true := W_cons 7 19 43046721 3 rfl rfl w14589 w14588
theorem w14592 : W 6 43046721 3 = true := W_cons 6 17 43046721 3 rfl rfl w14591 w14590
theorem w14594 : W 5 43046721 3 = true := W_cons 5 13 43046721 3 rfl rfl w14593 w14592
theorem w14596 : W 4 43046721 3 = true := W_cons 4 11 43046721 3 rfl rfl w14595 w14594
theorem w14598 : W 3 43046721 3 = true := W_cons 3 7 43046721 3 rfl rfl w14597 w14596
theorem w14599 : W 2 43046721 3 = true := W_cons 2 5 43046721 3 rfl rfl w14581 w14598
theorem w14602 : W 133 129140163 3 = true := W_cons 133 757 129140163 3 rfl rfl w14600 w14601
theorem w14604 : W 132 129140163 3 = true := W_cons 132 751 129140163 3 rfl rfl w14603 w14602
theorem w14606 : W 131 129140163 3 = true := W_cons 131 743 129140163 3 rfl rfl w14605 w14604
theorem w14608 : W 130 129140163 3 = true := W_cons 130 739 129140163 3 rfl rfl w14607 w14606
theorem w14610 : W 129 129140163 3 = true := W_cons 129 733 129140163 3 rfl rfl w14609 w14608
theorem w14612 : W 128 129140163 3 = true := W_cons 128 727 129140163 3 rfl rfl w14611 w14610
theorem w14614 : W 127 129140163 3 = true := W_cons 127 719 129140163 3 rfl rfl w14613 w14612
theorem w14616 : W 126 129140163 3 = true := W_cons 126 709 129140163 3 rfl rfl w14615 w14614
theorem w14618 : W 125 129140163 3 = true := W_cons 125 701 129140163 3 rfl rfl w14617 w14616
theorem w14620 : W 124 129140163 3 = true := W_cons 124 691 129140163 3 rfl rfl w14619 w14618
theorem w14622 : W 123 129140163 3 = true := W_cons 123 683 129140163 3 rfl rfl w14621 w14620
theorem w14624 : W 122 129140163 3 = true := W_cons 122 677 129140163 3 rfl rfl w14623 w14622
theorem w14626 : W 121 129140163 3 = true := W_cons 121 673 129140163 3 rfl rfl w14625 w14624
theorem w14628 : W 120 129140163 3 = true := W_cons 120 661 129140163 3 rfl rfl w14627 w14626
theorem w14630 : W 119 129140163 3 = true := W_cons 119 659 129140163 3 rfl rfl w14629 w14628
theorem w14632 : W 118 129140163 3 = true := W_cons 118 653 129140163 3 rfl rfl w14631 w14630
theorem w14634 : W 117 129140163 3 = true := W_cons 117 647 129140163 3 rfl rfl w14633 w14632
theorem w14636 : W 116 129140163 3 = true := W_cons 116 643 129140163 3 rfl rfl w14635 w14634
theorem w14638 : W 115 129140163 3 = true := W_cons 115 641 129140163 3 rfl rfl w14637 w14636
theorem w14640 : W 114 129140163 3 = true := W_cons 114 631 129140163 3 rfl rfl w14639 w14638
theorem w14642 : W 113 129140163 3 = true := W_cons 113 619 129140163 3 rfl rfl w14641 w14640
theorem w14644 : W 112 129140163 3 = true := W_cons 112 617 129140163 3 rfl rfl w14643 w14642
theorem w14646 : W 111 129140163 3 = true := W_cons 111 613 129140163 3 rfl rfl w14645 w14644
theorem w14648 : W 110 129140163 3 = true := W_cons 110 607 129140163 3 rfl rfl w14647 w14646
theorem w14650 : W 109 129140163 3 = true := W_cons 109 601 129140163 3 rfl rfl w14649 w14648
theorem w14652 : W 108 129140163 3 = true := W_cons 108 599 129140163 3 rfl rfl w14651 w14650
theorem w14654 : W 107 129140163 3 = true := W_cons 107 593 129140163 3 rfl rfl w14653 w14652
theorem w14656 : W 106 129140163 3 = true := W_cons 106 587 129140163 3 rfl rfl w14655 w14654
theorem w14658 : W 105 129140163 3 = true := W_cons 105 577 129140163 3 rfl rfl w14657 w14656
theorem w14660 : W 104 129140163 3 = true := W_cons 104 571 129140163 3 rfl rfl w14659 w14658
theorem w14662 : W 103 129140163 3 = true := W_cons 103 569 129140163 3 rfl rfl w14661 w14660
theorem w14664 : W 102 129140163 3 = true := W_cons 102 563 129140163 3 rfl rfl w14663 w14662
theorem w14666 : W 101 129140163 3 = true := W_cons 101 557 129140163 3 rfl rfl w14665 w14664
theorem w14668 : W 100 129140163 3 = true := W_cons 100 547 129140163 3 rfl rfl w14667 w14666
theorem w14670 : W 99 129140163 3 = true := W_cons 99 541 129140163 3 rfl rfl w14669 w14668
theorem w14672 : W 98 129140163 3 = true := W_cons 98 523 129140163 3 rfl rfl w14671 w14670
theorem w14674 : W 97 129140163 3 = true := W_cons 97 521 129140163 3 rfl rfl w14673 w14672
theorem w14676 : W 96 129140163 3 = true := W_cons 96 509 129140163 3 rfl rfl w14675 w14674
theorem w14678 : W 95 129140163 3 = true := W_cons 95 503 129140163 3 rfl rfl w14677 w14676
theorem w14680 : W 94 129140163 3 = true := W_cons 94 499 129140163 3 rfl rfl w14679 w14678
theorem w14682 : W 93 129140163 3 = true := W_cons 93 491 129140163 3 rfl rfl w14681 w14680
theorem w14684 : W 92 129140163 3 = true := W_cons 92 487 129140163 3 rfl rfl w14683 w14682
theorem w14686 : W 91 129140163 3 = true := W_cons 91 479 129140163 3 rfl rfl w14685 w14684
theorem w14688 : W 90 129140163 3 = true := W_cons 90 467 129140163 3 rfl rfl w14687 w14686
theorem w14690 : W 89 129140163 3 = true := W_cons 89 463 129140163 3 rfl rfl w14689 w14688
theorem w14692 : W 88 129140163 3 = true := W_cons 88 461 129140163 3 rfl rfl w14691 w14690
theorem w14694 : W 87 129140163 3 = true := W_cons 87 457 129140163 3 rfl rfl w14693 w14692
theorem w14696 : W 86 129140163 3 = true := W_cons 86 449 129140163 3 rfl rfl w14695 w14694
theorem w14698 : W 85 129140163 3 = true := W_cons 85 443 129140163 3 rfl rfl w14697 w14696
theorem w14700 : W 84 129140163 3 = true := W_cons 84 439 129140163 3 rfl rfl w14699 w14698
theorem w14702 : W 83 129140163 3 = true := W_cons 83 433 129140163 3 rfl rfl w14701 w14700
theorem w14704 : W 82 129140163 3 = true := W_cons 82 431 129140163 3 rfl rfl w14703 w14702
theorem w14706 : W 81 129140163 3 = true := W_cons 81 421 129140163 3 rfl rfl w14705 w14704
theorem w14708 : W 80 129140163 3 = true := W_cons 80 419 129140163 3 rfl rfl w14707 w14706
theorem w14710 : W 79 129140163 3 = true := W_cons 79 409 129140163 3 rfl rfl w14709 w14708
theorem w14712 : W 78 129140163 3 = true := W_cons 78 401 129140163 3 rfl rfl w14711 w14710
theorem w14714 : W 77 129140163 3 = true := W_cons 77 397 129140163 3 rfl rfl w14713 w14712
theorem w14716 : W 76 129140163 3 = true := W_cons 76 389 129140163 3 rfl rfl w14715 w14714
theorem w14718 : W 75 129140163 3 = true := W_cons 75 383 129140163 3 rfl rfl w14717 w14716
theorem w14720 : W 74 129140163 3 = true := W_cons 74 379 129140163 3 rfl rfl w14719 w14718
theorem w14722 : W 73 129140163 3 = true := W_cons 73 373 129140163 3 rfl rfl w14721 w14720
theorem w14724 : W 72 129140163 3 = true := W_cons 72 367 129140163 3 rfl rfl w14723 w14722
theorem w14726 : W 71 129140163 3 = true := W_cons 71 359 129140163 3 rfl rfl w14725 w14724
theorem w14728 : W 70 129140163 3 = true := W_cons 70 353 129140163 3 rfl rfl w14727 w14726
theorem w14730 : W 69 129140163 3 = true := W_cons 69 349 129140163 3 rfl rfl w14729 w14728
theorem w14732 : W 68 129140163 3 = true := W_cons 68 347 129140163 3 rfl rfl w14731 w14730
theorem w14734 : W 67 129140163 3 = true := W_cons 67 337 129140163 3 rfl rfl w14733 w14732
theorem w14736 : W 66 129140163 3 = true := W_cons 66 331 129140163 3 rfl rfl w14735 w14734
theorem w14738 : W 65 129140163 3 = true := W_cons 65 317 129140163 3 rfl rfl w14737 w14736
theorem w14740 : W 64 129140163 3 = true := W_cons 64 313 129140163 3 rfl rfl w14739 w14738
theorem w14742 : W 63 129140163 3 = true := W_cons 63 311 129140163 3 rfl rfl w14741 w14740
theorem w14744 : W 62 129140163 3 = true := W_cons 62 307 129140163 3 rfl rfl w14743 w14742
theorem w14746 : W 61 129140163 3 = true := W_cons 61 293 129140163 3 rfl rfl w14745 w14744
theorem w14748 : W 60 129140163 3 = true := W_cons 60 283 129140163 3 rfl rfl w14747 w14746
theorem w14750 : W 59 129140163 3 = true := W_cons 59 281 129140163 3 rfl rfl w14749 w14748
theorem w14752 : W 58 129140163 3 = true := W_cons 58 277 129140163 3 rfl rfl w14751 w14750
theorem w14754 : W 57 129140163 3 = true := W_cons 57 271 129140163 3 rfl rfl w14753 w14752
theorem w14756 : W 56 129140163 3 = true := W_cons 56 269 129140163 3 rfl rfl w14755 w14754
theorem w14758 : W 55 129140163 3 = true := W_cons 55 263 129140163 3 rfl rfl w14757 w14756
theorem w14760 : W 54 129140163 3 = true := W_cons 54 257 129140163 3 rfl rfl w14759 w14758
theorem w14762 : W 53 129140163 3 = true := W_cons 53 251 129140163 3 rfl rfl w14761 w14760
theorem w14764 : W 52 129140163 3 = true := W_cons 52 241 129140163 3 rfl rfl w14763 w14762
theorem w14766 : W 51 129140163 3 = true := W_cons 51 239 129140163 3 rfl rfl w14765 w14764
theorem w14768 : W 50 129140163 3 = true := W_cons 50 233 129140163 3 rfl rfl w14767 w14766
theorem w14770 : W 49 129140163 3 = true := W_cons 49 229 129140163 3 rfl rfl w14769 w14768
theorem w14772 : W 48 129140163 3 = true := W_cons 48 227 129140163 3 rfl rfl w14771 w14770
theorem w14774 : W 47 129140163 3 = true := W_cons 47 223 129140163 3 rfl rfl w14773 w14772
theorem w14776 : W 46 129140163 3 = true := W_cons 46 211 129140163 3 rfl rfl w14775 w14774
theorem w14778 : W 45 129140163 3 = true := W_cons 45 199 129140163 3 rfl rfl w14777 w14776
theorem w14780 : W 44 129140163 3 = true := W_cons 44 197 129140163 3 rfl rfl w14779 w14778
theorem w14782 : W 43 129140163 3 = true := W_cons 43 193 129140163 3 rfl rfl w14781 w14780
theorem w14784 : W 42 129140163 3 = true := W_cons 42 191 129140163 3 rfl rfl w14783 w14782
theorem w14786 : W 41 129140163 3 = true := W_cons 41 181 129140163 3 rfl rfl w14785 w14784
theorem w14788 : W 40 129140163 3 = true := W_cons 40 179 129140163 3 rfl rfl w14787 w14786
theorem w14790 : W 39 129140163 3 = true := W_cons 39 173 129140163 3 rfl rfl w14789 w14788
theorem w14792 : W 38 129140163 3 = true := W_cons 38 167 129140163 3 rfl rfl w14791 w14790
theorem w14794 : W 37 129140163 3 = true := W_cons 37 163 129140163 3 rfl rfl w14793 w14792
theorem w14796 : W 36 129140163 3 = true := W_cons 36 157 129140163 3 rfl rfl w14795 w14794
theorem w14798 : W 35 129140163 3 = true := W_cons 35 151 129140163 3 rfl rfl w14797 w14796
theorem w14800 : W 34 129140163 3 = true := W_cons 34 149 129140163 3 rfl rfl w14799 w14798
theorem w14802 : W 33 129140163 3 = true := W_cons 33 139 129140163 3 rfl rfl w14801 w14800
theorem w14804 : W 32 129140163 3 = true := W_cons 32 137 129140163 3 rfl rfl w14803 w14802
theorem w14806 : W 31 129140163 3 = true := W_cons 31 131 129140163 3 rfl rfl w14805 w14804
theorem w14808 : W 30 129140163 3 = true := W_cons 30 127 129140163 3 rfl rfl w14807 w14806
theorem w14810 : W 29 129140163 3 = true := W_cons 29 113 129140163 3 rfl rfl w14809 w14808
theorem w14812 : W 28 129140163 3 = true := W_cons 28 109 129140163 3 rfl rfl w14811 w14810
theorem w14814 : W 27 129140163 3 = true := W_cons 27 107 129140163 3 rfl rfl w14813 w14812
theorem w14816 : W 26 129140163 3 = true := W_cons 26 103 129140163 3 rfl rfl w14815 w14814
theorem w14818 : W 25 129140163 3 = true := W_cons 25 101 129140163 3 rfl rfl w14817 w14816
theorem w14820 : W 24 129140163 3 = true := W_cons 24 97 129140163 3 rfl rfl w14819 w14818
theorem w14822 : W 23 129140163 3 = true := W_cons 23 89 129140163 3 rfl rfl w14821 w14820
theorem w14824 : W 22 129140163 3 = true := W_cons 22 83 129140163 3 rfl rfl w14823 w14822
theorem w14826 : W 21 129140163 3 = true := W_cons 21 79 129140163 3 rfl rfl w14825 w14824
theorem w14828 : W 20 129140163 3 = true := W_cons 20 73 129140163 3 rfl rfl w14827 w14826
theorem w14830 : W 19 129140163 3 = true := W_cons 19 71 129140163 3 rfl rfl w14829 w14828
theorem w14832 : W 18 129140163 3 = true := W_cons 18 67 129140163 3 rfl rfl w14831 w14830
theorem w14834 : W 17 129140163 3 = true := W_cons 17 61 129140163 3 rfl rfl w14833 w14832
theorem w14836 : W 16 129140163 3 = true := W_cons 16 59 129140163 3 rfl rfl w14835 w14834
theorem w14838 : W 15 129140163 3 = true := W_cons 15 53 129140163 3 rfl rfl w14837 w14836
theorem w14840 : W 14 129140163 3 = true := W_cons 14 47 129140163 3 rfl rfl w14839 w14838
theorem w14842 : W 13 129140163 3 = true := W_cons 13 43 129140163 3 rfl rfl w14841 w14840
theorem w14844 : W 12 129140163 3 = true := W_cons 12 41 129140163 3 rfl rfl w14843 w14842
theorem w14846 : W 11 129140163 3 = true := W_cons 11 37 129140163 3 rfl rfl w14845 w14844
theorem w14848 : W 10 129140163 3 = true := W_cons 10 31 129140163 3 rfl rfl w14847 w14846
theorem w14850 : W 9 129140163 3 = true := W_cons 9 29 129140163 3 rfl rfl w14849 w14848
theorem w14852 : W 8 129140163 3 = true := W_cons 8 23 129140163 3 rfl rfl w14851 w14850
theorem w14854 : W 7 129140163 3 = true := W_cons 7 19 129140163 3 rfl rfl w14853 w14852
theorem w14856 : W 6 129140163 3 = true := W_cons 6 17 129140163 3 rfl rfl w14855 w14854
theorem w14858 : W 5 129140163 3 = true := W_cons 5 13 129140163 3 rfl rfl w14857 w14856
theorem w14860 : W 4 129140163 3 = true := W_cons 4 11 129140163 3 rfl rfl w14859 w14858
theorem w14862 : W 3 129140163 3 = true := W_cons 3 7 129140163 3 rfl rfl w14861 w14860
theorem w14864 : W 2 129140163 3 = true := W_cons 2 5 129140163 3 rfl rfl w14863 w14862
theorem w14867 : W 59 387420489 3 = true := W_cons 59 281 387420489 3 rfl rfl w14865 w14866
theorem w14869 : W 58 387420489 3 = true := W_cons 58 277 387420489 3 rfl rfl w14868 w14867
theorem w14871 : W 57 387420489 3 = true := W_cons 57 271 387420489 3 rfl rfl w14870 w14869
theorem w14873 : W 56 387420489 3 = true := W_cons 56 269 387420489 3 rfl rfl w14872 w14871
theorem w14875 : W 55 387420489 3 = true := W_cons 55 263 387420489 3 rfl rfl w14874 w14873
theorem w14877 : W 54 387420489 3 = true := W_cons 54 257 387420489 3 rfl rfl w14876 w14875
theorem w14879 : W 53 387420489 3 = true := W_cons 53 251 387420489 3 rfl rfl w14878 w14877
theorem w14881 : W 52 387420489 3 = true := W_cons 52 241 387420489 3 rfl rfl w14880 w14879
theorem w14883 : W 51 387420489 3 = true := W_cons 51 239 387420489 3 rfl rfl w14882 w14881
theorem w14885 : W 50 387420489 3 = true := W_cons 50 233 387420489 3 rfl rfl w14884 w14883
theorem w14887 : W 49 387420489 3 = true := W_cons 49 229 387420489 3 rfl rfl w14886 w14885
theorem w14889 : W 48 387420489 3 = true := W_cons 48 227 387420489 3 rfl rfl w14888 w14887
theorem w14891 : W 47 387420489 3 = true := W_cons 47 223 387420489 3 rfl rfl w14890 w14889
theorem w14893 : W 46 387420489 3 = true := W_cons 46 211 387420489 3 rfl rfl w14892 w14891
theorem w14895 : W 45 387420489 3 = true := W_cons 45 199 387420489 3 rfl rfl w14894 w14893
theorem w14897 : W 44 387420489 3 = true := W_cons 44 197 387420489 3 rfl rfl w14896 w14895
theorem w14899 : W 43 387420489 3 = true := W_cons 43 193 387420489 3 rfl rfl w14898 w14897
theorem w14901 : W 42 387420489 3 = true := W_cons 42 191 387420489 3 rfl rfl w14900 w14899
theorem w14903 : W 41 387420489 3 = true := W_cons 41 181 387420489 3 rfl rfl w14902 w14901
theorem w14905 : W 40 387420489 3 = true := W_cons 40 179 387420489 3 rfl rfl w14904 w14903
theorem w14907 : W 39 387420489 3 = true := W_cons 39 173 387420489 3 rfl rfl w14906 w14905
theorem w14909 : W 38 387420489 3 = true := W_cons 38 167 387420489 3 rfl rfl w14908 w14907
theorem w14911 : W 37 387420489 3 = true := W_cons 37 163 387420489 3 rfl rfl w14910 w14909
theorem w14913 : W 36 387420489 3 = true := W_cons 36 157 387420489 3 rfl rfl w14912 w14911
theorem w14915 : W 35 387420489 3 = true := W_cons 35 151 387420489 3 rfl rfl w14914 w14913
theorem w14917 : W 34 387420489 3 = true := W_cons 34 149 387420489 3 rfl rfl w14916 w14915
theorem w14919 : W 33 387420489 3 = true := W_cons 33 139 387420489 3 rfl rfl w14918 w14917
theorem w14921 : W 32 387420489 3 = true := W_cons 32 137 387420489 3 rfl rfl w14920 w14919
theorem w14923 : W 31 387420489 3 = true := W_cons 31 131 387420489 3 rfl rfl w14922 w14921
theorem w14925 : W 30 387420489 3 = true := W_cons 30 127 387420489 3 rfl rfl w14924 w14923
theorem w14927 : W 29 387420489 3 = true := W_cons 29 113 387420489 3 rfl rfl w14926 w14925
theorem w14929 : W 28 387420489 3 = true := W_cons 28 109 387420489 3 rfl rfl w14928 w14927
theorem w14931 : W 27 387420489 3 = true := W_cons 27 107 387420489 3 rfl rfl w14930 w14929
theorem w14933 : W 26 387420489 3 = true := W_cons 26 103 387420489 3 rfl rfl w14932 w14931
theorem w14935 : W 25 387420489 3 = true := W_cons 25 101 387420489 3 rfl rfl w14934 w14933
theorem w14937 : W 24 387420489 3 = true := W_cons 24 97 387420489 3 rfl rfl w14936 w14935
theorem w14939 : W 23 387420489 3 = true := W_cons 23 89 387420489 3 rfl rfl w14938 w14937
theorem w14941 : W 22 387420489 3 = true := W_cons 22 83 387420489 3 rfl rfl w14940 w14939
theorem w14943 : W 21 387420489 3 = true := W_cons 21 79 387420489 3 rfl rfl w14942 w14941
theorem w14945 : W 20 387420489 3 = true := W_cons 20 73 387420489 3 rfl rfl w14944 w14943
theorem w14947 : W 19 387420489 3 = true := W_cons 19 71 387420489 3 rfl rfl w14946 w14945
theorem w14949 : W 18 387420489 3 = true := W_cons 18 67 387420489 3 rfl rfl w14948 w14947
theorem w14951 : W 17 387420489 3 = true := W_cons 17 61 387420489 3 rfl rfl w14950 w14949
theorem w14953 : W 16 387420489 3 = true := W_cons 16 59 387420489 3 rfl rfl w14952 w14951
theorem w14955 : W 15 387420489 3 = true := W_cons 15 53 387420489 3 rfl rfl w14954 w14953
theorem w14957 : W 14 387420489 3 = true := W_cons 14 47 387420489 3 rfl rfl w14956 w14955
theorem w14959 : W 13 387420489 3 = true := W_cons 13 43 387420489 3 rfl rfl w14958 w14957
theorem w14961 : W 12 387420489 3 = true := W_cons 12 41 387420489 3 rfl rfl w14960 w14959
theorem w14963 : W 11 387420489 3 = true := W_cons 11 37 387420489 3 rfl rfl w14962 w14961
theorem w14965 : W 10 387420489 3 = true := W_cons 10 31 387420489 3 rfl rfl w14964 w14963
theorem w14967 : W 9 387420489 3 = true := W_cons 9 29 387420489 3 rfl rfl w14966 w14965
theorem w14969 : W 8 387420489 3 = true := W_cons 8 23 387420489 3 rfl rfl w14968 w14967
theorem w14971 : W 7 387420489 3 = true := W_cons 7 19 387420489 3 rfl rfl w14970 w14969
theorem w14973 : W 6 387420489 3 = true := W_cons 6 17 387420489 3 rfl rfl w14972 w14971
theorem w14975 : W 5 387420489 3 = true := W_cons 5 13 387420489 3 rfl rfl w14974 w14973
theorem w14977 : W 4 387420489 3 = true := W_cons 4 11 387420489 3 rfl rfl w14976 w14975
theorem w14979 : W 3 387420489 3 = true := W_cons 3 7 387420489 3 rfl rfl w14978 w14977
theorem w14981 : W 2 387420489 3 = true := W_cons 2 5 387420489 3 rfl rfl w14980 w14979
theorem w14984 : PW 1 3 1 46 1162261467 = true := PW_step 1 3 1 45 1162261467 rfl w14982 w14983
theorem w14985 : PW 1 3 1 47 387420489 = true := PW_step 1 3 1 46 387420489 rfl w14981 w14984
theorem w14986 : PW 1 3 1 48 129140163 = true := PW_step 1 3 1 47 129140163 rfl w14864 w14985
theorem w14987 : PW 1 3 1 49 43046721 = true := PW_step 1 3 1 48 43046721 rfl w14599 w14986
theorem w14988 : PW 1 3 1 50 14348907 = true := PW_step 1 3 1 49 14348907 rfl w14578 w14987
theorem w14989 : PW 1 3 1 51 4782969 = true := PW_step 1 3 1 50 4782969 rfl w14559 w14988
theorem w14990 : PW 1 3 1 52 1594323 = true := PW_step 1 3 1 51 1594323 rfl w14536 w14989
theorem w14991 : PW 1 3 1 53 531441 = true := PW_step 1 3 1 52 531441 rfl w14511 w14990
theorem w14992 : PW 1 3 1 54 177147 = true := PW_step 1 3 1 53 177147 rfl w14480 w14991
theorem w14993 : PW 1 3 1 55 59049 = true := PW_step 1 3 1 54 59049 rfl w14353 w14992
theorem w14994 : PW 1 3 1 56 19683 = true := PW_step 1 3 1 55 19683 rfl w13818 w14993
theorem w14995 : PW 1 3 1 57 6561 = true := PW_step 1 3 1 56 6561 rfl w13763 w14994
theorem w14996 : PW 1 3 1 58 2187 = true := PW_step 1 3 1 57 2187 rfl w13716 w14995
theorem w14997 : PW 1 3 1 59 729 = true := PW_step 1 3 1 58 729 rfl w13663 w14996
theorem w14998 : PW 1 3 1 60 243 = true := PW_step 1 3 1 59 243 rfl w13600 w14997
theorem w14999 : PW 1 3 1 61 81 = true := PW_step 1 3 1 60 81 rfl w13523 w14998
theorem w15000 : PW 1 3 1 62 27 = true := PW_step 1 3 1 61 27 rfl w13344 w14999
theorem w15001 : PW 1 3 1 63 9 = true := PW_step 1 3 1 62 9 rfl w12927 w15000
theorem w15002 : PW 1 3 1 64 3 = true := PW_step 1 3 1 63 3 rfl w12850 w15001
theorem w15005 : PW 3 7 5 59 588245 = true := PW_step 3 7 5 58 588245 rfl w15003 w15004
theorem w15007 : PW 3 7 5 60 84035 = true := PW_step 3 7 5 59 84035 rfl w15006 w15005
theorem w15009 : PW 3 7 5 61 12005 = true := PW_step 3 7 5 60 12005 rfl w15008 w15007
theorem w15011 : PW 3 7 5 62 1715 = true := PW_step 3 7 5 61 1715 rfl w15010 w15009
theorem w15013 : PW 3 7 5 63 245 = true := PW_step 3 7 5 62 245 rfl w15012 w15011
theorem w15015 : PW 3 7 5 64 35 = true := PW_step 3 7 5 63 35 rfl w15014 w15013
theorem w15018 : W 8 5 5 = true := W_cons 8 23 5 5 rfl rfl w15016 w15017
theorem w15020 : W 7 5 5 = true := W_cons 7 19 5 5 rfl rfl w15019 w15018
theorem w15022 : W 6 5 5 = true := W_cons 6 17 5 5 rfl rfl w15021 w15020
theorem w15024 : W 5 5 5 = true := W_cons 5 13 5 5 rfl rfl w15023 w15022
theorem w15026 : W 4 5 5 = true := W_cons 4 11 5 5 rfl rfl w15025 w15024
theorem w15027 : W 3 5 5 = true := W_cons 3 7 5 5 rfl rfl w15015 w15026
theorem w15030 : PW 3 7 5 60 420175 = true := PW_step 3 7 5 59 420175 rfl w15028 w15029
theorem w15032 : PW 3 7 5 61 60025 = true := PW_step 3 7 5 60 60025 rfl w15031 w15030
theorem w15034 : PW 3 7 5 62 8575 = true := PW_step 3 7 5 61 8575 rfl w15033 w15032
theorem w15036 : PW 3 7 5 63 1225 = true := PW_step 3 7 5 62 1225 rfl w15035 w15034
theorem w15038 : PW 3 7 5 64 175 = true := PW_step 3 7 5 63 175 rfl w15037 w15036
theorem w15041 : W 7 25 5 = true := W_cons 7 19 25 5 rfl rfl w15039 w15040
theorem w15043 : W 6 25 5 = true := W_cons 6 17 25 5 rfl rfl w15042 w15041
theorem w15045 : W 5 25 5 = true := W_cons 5 13 25 5 rfl rfl w15044 w15043
theorem w15047 : W 4 25 5 = true := W_cons 4 11 25 5 rfl rfl w15046 w15045
theorem w15048 : W 3 25 5 = true := W_cons 3 7 25 5 rfl rfl w15038 w15047
theorem w15051 : PW 3 7 5 61 300125 = true := PW_step 3 7 5 60 300125 rfl w15049 w15050
theorem w15053 : PW 3 7 5 62 42875 = true := PW_step 3 7 5 61 42875 rfl w15052 w15051
theorem w15055 : PW 3 7 5 63 6125 = true := PW_step 3 7 5 62 6125 rfl w15054 w15053
theorem w15057 : PW 3 7 5 64 875 = true := PW_step 3 7 5 63 875 rfl w15056 w15055
theorem w15060 : W 35 125 5 = true := W_cons 35 151 125 5 rfl rfl w15058 w15059
theorem w15062 : W 34 125 5 = true := W_cons 34 149 125 5 rfl rfl w15061 w15060
theorem w15064 : W 33 125 5 = true := W_cons 33 139 125 5 rfl rfl w15063 w15062
theorem w15066 : W 32 125 5 = true := W_cons 32 137 125 5 rfl rfl w15065 w15064
theorem w15068 : W 31 125 5 = true := W_cons 31 131 125 5 rfl rfl w15067 w15066
theorem w15070 : W 30 125 5 = true := W_cons 30 127 125 5 rfl rfl w15069 w15068
theorem w15072 : W 29 125 5 = true := W_cons 29 113 125 5 rfl rfl w15071 w15070
theorem w15074 : W 28 125 5 = true := W_cons 28 109 125 5 rfl rfl w15073 w15072
theorem w15076 : W 27 125 5 = true := W_cons 27 107 125 5 rfl rfl w15075 w15074
theorem w15078 : W 26 125 5 = true := W_cons 26 103 125 5 rfl rfl w15077 w15076
theorem w15080 : W 25 125 5 = true := W_cons 25 101 125 5 rfl rfl w15079 w15078
theorem w15082 : W 24 125 5 = true := W_cons 24 97 125 5 rfl rfl w15081 w15080
theorem w15084 : W 23 125 5 = true := W_cons 23 89 125 5 rfl rfl w15083 w15082
theorem w15086 : W 22 125 5 = true := W_cons 22 83 125 5 rfl rfl w15085 w15084
theorem w15088 : W 21 125 5 = true := W_cons 21 79 125 5 rfl rfl w15087 w15086
theorem w15090 : W 20 125 5 = true := W_cons 20 73 125 5 rfl rfl w15089 w15088
theorem w15092 : W 19 125 5 = true := W_cons 19 71 125 5 rfl rfl w15091 w15090
theorem w15094 : W 18 125 5 = true := W_cons 18 67 125 5 rfl rfl w15093 w15092
theorem w15096 : W 17 125 5 = true := W_cons 17 61 125 5 rfl rfl w15095 w15094
theorem w15098 : W 16 125 5 = true := W_cons 16 59 125 5 rfl rfl w15097 w15096
theorem w15100 : W 15 125 5 = true := W_cons 15 53 125 5 rfl rfl w15099 w15098
theorem w15102 : W 14 125 5 = true := W_cons 14 47 125 5 rfl rfl w15101 w15100
theorem w15104 : W 13 125 5 = true := W_cons 13 43 125 5 rfl rfl w15103 w15102
theorem w15106 : W 12 125 5 = true := W_cons 12 41 125 5 rfl rfl w15105 w15104
theorem w15108 : W 11 125 5 = true := W_cons 11 37 125 5 rfl rfl w15107 w15106
theorem w15110 : W 10 125 5 = true := W_cons 10 31 125 5 rfl rfl w15109 w15108
theorem w15112 : W 9 125 5 = true := W_cons 9 29 125 5 rfl rfl w15111 w15110
theorem w15114 : W 8 125 5 = true := W_cons 8 23 125 5 rfl rfl w15113 w15112
theorem w15116 : W 7 125 5 = true := W_cons 7 19 125 5 rfl rfl w15115 w15114
theorem w15118 : W 6 125 5 = true := W_cons 6 17 125 5 rfl rfl w15117 w15116
theorem w15120 : W 5 125 5 = true := W_cons 5 13 125 5 rfl rfl w15119 w15118
theorem w15122 : W 4 125 5 = true := W_cons 4 11 125 5 rfl rfl w15121 w15120
theorem w15123 : W 3 125 5 = true := W_cons 3 7 125 5 rfl rfl w15057 w15122
theorem w15126 : PW 3 7 5 61 1500625 = true := PW_step 3 7 5 60 1500625 rfl w15124 w15125
theorem w15128 : PW 3 7 5 62 214375 = true := PW_step 3 7 5 61 214375 rfl w15127 w15126
theorem w15130 : PW 3 7 5 63 30625 = true := PW_step 3 7 5 62 30625 rfl w15129 w15128
theorem w15132 : PW 3 7 5 64 4375 = true := PW_step 3 7 5 63 4375 rfl w15131 w15130
theorem w15135 : W 8 625 5 = true := W_cons 8 23 625 5 rfl rfl w15133 w15134
theorem w15137 : W 7 625 5 = true := W_cons 7 19 625 5 rfl rfl w15136 w15135
theorem w15139 : W 6 625 5 = true := W_cons 6 17 625 5 rfl rfl w15138 w15137
theorem w15141 : W 5 625 5 = true := W_cons 5 13 625 5 rfl rfl w15140 w15139
theorem w15143 : W 4 625 5 = true := W_cons 4 11 625 5 rfl rfl w15142 w15141
theorem w15144 : W 3 625 5 = true := W_cons 3 7 625 5 rfl rfl w15132 w15143
theorem w15147 : PW 3 7 5 62 1071875 = true := PW_step 3 7 5 61 1071875 rfl w15145 w15146
theorem w15149 : PW 3 7 5 63 153125 = true := PW_step 3 7 5 62 153125 rfl w15148 w15147
theorem w15151 : PW 3 7 5 64 21875 = true := PW_step 3 7 5 63 21875 rfl w15150 w15149
theorem w15154 : W 7 3125 5 = true := W_cons 7 19 3125 5 rfl rfl w15152 w15153
theorem w15156 : W 6 3125 5 = true := W_cons 6 17 3125 5 rfl rfl w15155 w15154
theorem w15158 : W 5 3125 5 = true := W_cons 5 13 3125 5 rfl rfl w15157 w15156
theorem w15160 : W 4 3125 5 = true := W_cons 4 11 3125 5 rfl rfl w15159 w15158
theorem w15161 : W 3 3125 5 = true := W_cons 3 7 3125 5 rfl rfl w15151 w15160
theorem w15164 : PW 3 7 5 63 765625 = true := PW_step 3 7 5 62 765625 rfl w15162 w15163
theorem w15166 : PW 3 7 5 64 109375 = true := PW_step 3 7 5 63 109375 rfl w15165 w15164
theorem w15169 : W 6 15625 5 = true := W_cons 6 17 15625 5 rfl rfl w15167 w15168
theorem w15171 : W 5 15625 5 = true := W_cons 5 13 15625 5 rfl rfl w15170 w15169
theorem w15173 : W 4 15625 5 = true := W_cons 4 11 15625 5 rfl rfl w15172 w15171
theorem w15174 : W 3 15625 5 = true := W_cons 3 7 15625 5 rfl rfl w15166 w15173
theorem w15177 : PW 3 7 5 64 546875 = true := PW_step 3 7 5 63 546875 rfl w15175 w15176
theorem w15180 : W 8 78125 5 = true := W_cons 8 23 78125 5 rfl rfl w15178 w15179
theorem w15182 : W 7 78125 5 = true := W_cons 7 19 78125 5 rfl rfl w15181 w15180
theorem w15184 : W 6 78125 5 = true := W_cons 6 17 78125 5 rfl rfl w15183 w15182
theorem w15186 : W 5 78125 5 = true := W_cons 5 13 78125 5 rfl rfl w15185 w15184
theorem w15188 : W 4 78125 5 = true := W_cons 4 11 78125 5 rfl rfl w15187 w15186
theorem w15189 : W 3 78125 5 = true := W_cons 3 7 78125 5 rfl rfl w15177 w15188
theorem w15192 : W 10 390625 5 = true := W_cons 10 31 390625 5 rfl rfl w15190 w15191
theorem w15194 : W 9 390625 5 = true := W_cons 9 29 390625 5 rfl rfl w15193 w15192
theorem w15196 : W 8 390625 5 = true := W_cons 8 23 390625 5 rfl rfl w15195 w15194
theorem w15198 : W 7 390625 5 = true := W_cons 7 19 390625 5 rfl rfl w15197 w15196
theorem w15200 : W 6 390625 5 = true := W_cons 6 17 390625 5 rfl rfl w15199 w15198
theorem w15202 : W 5 390625 5 = true := W_cons 5 13 390625 5 rfl rfl w15201 w15200
theorem w15204 : W 4 390625 5 = true := W_cons 4 11 390625 5 rfl rfl w15203 w15202
theorem w15206 : W 3 390625 5 = true := W_cons 3 7 390625 5 rfl rfl w15205 w15204
theorem w15209 : W 6 1953125 5 = true := W_cons 6 17 1953125 5 rfl rfl w15207 w15208
theorem w15211 : W 5 1953125 5 = true := W_cons 5 13 1953125 5 rfl rfl w15210 w15209
theorem w15213 : W 4 1953125 5 = true := W_cons 4 11 1953125 5 rfl rfl w15212 w15211
theorem w15215 : W 3 1953125 5 = true := W_cons 3 7 1953125 5 rfl rfl w15214 w15213
theorem w15218 : W 5 9765625 5 = true := W_cons 5 13 9765625 5 rfl rfl w15216 w15217
theorem w15220 : W 4 9765625 5 = true := W_cons 4 11 9765625 5 rfl rfl w15219 w15218
theorem w15222 : W 3 9765625 5 = true := W_cons 3 7 9765625 5 rfl rfl w15221 w15220
theorem w15225 : W 4 48828125 5 = true := W_cons 4 11 48828125 5 rfl rfl w15223 w15224
theorem w15227 : W 3 48828125 5 = true := W_cons 3 7 48828125 5 rfl rfl w15226 w15225
theorem w15230 : W 9 244140625 5 = true := W_cons 9 29 244140625 5 rfl rfl w15228 w15229
theorem w15232 : W 8 244140625 5 = true := W_cons 8 23 244140625 5 rfl rfl w15231 w15230
theorem w15234 : W 7 244140625 5 = true := W_cons 7 19 244140625 5 rfl rfl w15233 w15232
theorem w15236 : W 6 244140625 5 = true := W_cons 6 17 244140625 5 rfl rfl w15235 w15234
theorem w15238 : W 5 244140625 5 = true := W_cons 5 13 244140625 5 rfl rfl w15237 w15236
theorem w15240 : W 4 244140625 5 = true := W_cons 4 11 244140625 5 rfl rfl w15239 w15238
theorem w15242 : W 3 244140625 5 = true := W_cons 3 7 244140625 5 rfl rfl w15241 w15240
theorem w15244 : PW 2 5 1 53 244140625 = true := PW_step 2 5 1 52 244140625 rfl w15242 w15243
theorem w15245 : PW 2 5 1 54 48828125 = true := PW_step 2 5 1 53 48828125 rfl w15227 w15244
theorem w15246 : PW 2 5 1 55 9765625 = true := PW_step 2 5 1 54 9765625 rfl w15222 w15245
theorem w15247 : PW 2 5 1 56 1953125 = true := PW_step 2 5 1 55 1953125 rfl w15215 w15246
theorem w15248 : PW 2 5 1 57 390625 = true := PW_step 2 5 1 56 390625 rfl w15206 w15247
theorem w15249 : PW 2 5 1 58 78125 = true := PW_step 2 5 1 57 78125 rfl w15189 w15248
theorem w15250 : PW 2 5 1 59 15625 = true := PW_step 2 5 1 58 15625 rfl w15174 w15249
theorem w15251 : PW 2 5 1 60 3125 = true := PW_step 2 5 1 59 3125 rfl w15161 w15250
theorem w15252 : PW 2 5 1 61 625 = true := PW_step 2 5 1 60 625 rfl w15144 w15251
theorem w15253 : PW 2 5 1 62 125 = true := PW_step 2 5 1 61 125 rfl w15123 w15252
theorem w15254 : PW 2 5 1 63 25 = true := PW_step 2 5 1 62 25 rfl w15048 w15253
theorem w15255 : PW 2 5 1 64 5 = true := PW_step 2 5 1 63 5 rfl w15027 w15254
theorem w15258 : W 7 7 7 = true := W_cons 7 19 7 7 rfl rfl w15256 w15257
theorem w15260 : W 6 7 7 = true := W_cons 6 17 7 7 rfl rfl w15259 w15258
theorem w15262 : W 5 7 7 = true := W_cons 5 13 7 7 rfl rfl w15261 w15260
theorem w15264 : W 4 7 7 = true := W_cons 4 11 7 7 rfl rfl w15263 w15262
theorem w15267 : W 6 49 7 = true := W_cons 6 17 49 7 rfl rfl w15265 w15266
theorem w15269 : W 5 49 7 = true := W_cons 5 13 49 7 rfl rfl w15268 w15267
theorem w15271 : W 4 49 7 = true := W_cons 4 11 49 7 rfl rfl w15270 w15269
theorem w15274 : W 9 343 7 = true := W_cons 9 29 343 7 rfl rfl w15272 w15273
theorem w15276 : W 8 343 7 = true := W_cons 8 23 343 7 rfl rfl w15275 w15274
theorem w15278 : W 7 343 7 = true := W_cons 7 19 343 7 rfl rfl w15277 w15276
theorem w15280 : W 6 343 7 = true := W_cons 6 17 343 7 rfl rfl w15279 w15278
theorem w15282 : W 5 343 7 = true := W_cons 5 13 343 7 rfl rfl w15281 w15280
theorem w15284 : W 4 343 7 = true := W_cons 4 11 343 7 rfl rfl w15283 w15282
theorem w15287 : W 6 2401 7 = true := W_cons 6 17 2401 7 rfl rfl w15285 w15286
theorem w15289 : W 5 2401 7 = true := W_cons 5 13 2401 7 rfl rfl w15288 w15287
theorem w15291 : W 4 2401 7 = true := W_cons 4 11 2401 7 rfl rfl w15290 w15289
theorem w15294 : W 5 16807 7 = true := W_cons 5 13 16807 7 rfl rfl w15292 w15293
theorem w15296 : W 4 16807 7 = true := W_cons 4 11 16807 7 rfl rfl w15295 w15294
theorem w15299 : W 5 117649 7 = true := W_cons 5 13 117649 7 rfl rfl w15297 w15298
theorem w15301 : W 4 117649 7 = true := W_cons 4 11 117649 7 rfl rfl w15300 w15299
theorem w15304 : W 6 823543 7 = true := W_cons 6 17 823543 7 rfl rfl w15302 w15303
theorem w15306 : W 5 823543 7 = true := W_cons 5 13 823543 7 rfl rfl w15305 w15304
theorem w15308 : W 4 823543 7 = true := W_cons 4 11 823543 7 rfl rfl w15307 w15306
theorem w15311 : W 4 5764801 7 = true := W_cons 4 11 5764801 7 rfl rfl w15309 w15310
theorem w15314 : W 4 282475249 7 = true := W_cons 4 11 282475249 7 rfl rfl w15312 w15313
theorem w15316 : PW 3 7 1 55 282475249 = true := PW_step 3 7 1 54 282475249 rfl w15314 w15315
theorem w15318 : PW 3 7 1 56 40353607 = true := PW_step 3 7 1 55 40353607 rfl w15317 w15316
theorem w15319 : PW 3 7 1 57 5764801 = true := PW_step 3 7 1 56 5764801 rfl w15311 w15318
theorem w15320 : PW 3 7 1 58 823543 = true := PW_step 3 7 1 57 823543 rfl w15308 w15319
theorem w15321 : PW 3 7 1 59 117649 = true := PW_step 3 7 1 58 117649 rfl w15301 w15320
theorem w15322 : PW 3 7 1 60 16807 = true := PW_step 3 7 1 59 16807 rfl w15296 w15321
theorem w15323 : PW 3 7 1 61 2401 = true := PW_step 3 7 1 60 2401 rfl w15291 w15322
theorem w15324 : PW 3 7 1 62 343 = true := PW_step 3 7 1 61 343 rfl w15284 w15323
theorem w15325 : PW 3 7 1 63 49 = true := PW_step 3 7 1 62 49 rfl w15271 w15324
theorem w15326 : PW 3 7 1 64 7 = true := PW_step 3 7 1 63 7 rfl w15264 w15325
theorem w15329 : W 5 11 11 = true := W_cons 5 13 11 11 rfl rfl w15327 w15328
theorem w15332 : W 5 1331 11 = true := W_cons 5 13 1331 11 rfl rfl w15330 w15331
theorem w15335 : PW 4 11 1 58 19487171 = true := PW_step 4 11 1 57 19487171 rfl w15333 w15334
theorem w15337 : PW 4 11 1 59 1771561 = true := PW_step 4 11 1 58 1771561 rfl w15336 w15335
theorem w15339 : PW 4 11 1 60 161051 = true := PW_step 4 11 1 59 161051 rfl w15338 w15337
theorem w15341 : PW 4 11 1 61 14641 = true := PW_step 4 11 1 60 14641 rfl w15340 w15339
theorem w15342 : PW 4 11 1 62 1331 = true := PW_step 4 11 1 61 1331 rfl w15332 w15341
theorem w15344 : PW 4 11 1 63 121 = true := PW_step 4 11 1 62 121 rfl w15343 w15342
theorem w15345 : PW 4 11 1 64 11 = true := PW_step 4 11 1 63 11 rfl w15329 w15344
theorem w15348 : PW 5 13 1 59 4826809 = true := PW_step 5 13 1 58 4826809 rfl w15346 w15347
theorem w15350 : PW 5 13 1 60 371293 = true := PW_step 5 13 1 59 371293 rfl w15349 w15348
theorem w15352 : PW 5 13 1 61 28561 = true := PW_step 5 13 1 60 28561 rfl w15351 w15350
theorem w15354 : PW 5 13 1 62 2197 = true := PW_step 5 13 1 61 2197 rfl w15353 w15352
theorem w15356 : PW 5 13 1 63 169 = true := PW_step 5 13 1 62 169 rfl w15355 w15354
theorem w15358 : PW 5 13 1 64 13 = true := PW_step 5 13 1 63 13 rfl w15357 w15356
theorem w15361 : PW 6 17 1 61 83521 = true := PW_step 6 17 1 60 83521 rfl w15359 w15360
theorem w15363 : PW 6 17 1 62 4913 = true := PW_step 6 17 1 61 4913 rfl w15362 w15361
theorem w15365 : PW 6 17 1 63 289 = true := PW_step 6 17 1 62 289 rfl w15364 w15363
theorem w15367 : PW 6 17 1 64 17 = true := PW_step 6 17 1 63 17 rfl w15366 w15365
theorem w15370 : PW 7 19 1 61 130321 = true := PW_step 7 19 1 60 130321 rfl w15368 w15369
theorem w15372 : PW 7 19 1 62 6859 = true := PW_step 7 19 1 61 6859 rfl w15371 w15370
theorem w15374 : PW 7 19 1 63 361 = true := PW_step 7 19 1 62 361 rfl w15373 w15372
theorem w15376 : PW 7 19 1 64 19 = true := PW_step 7 19 1 63 19 rfl w15375 w15374
theorem w15379 : PW 8 23 1 62 12167 = true := PW_step 8 23 1 61 12167 rfl w15377 w15378
theorem w15381 : PW 8 23 1 63 529 = true := PW_step 8 23 1 62 529 rfl w15380 w15379
theorem w15383 : PW 8 23 1 64 23 = true := PW_step 8 23 1 63 23 rfl w15382 w15381
theorem w15386 : W 956 1 1 = true := W_cons 956 7547 1 1 rfl rfl w15384 w15385
theorem w15388 : W 955 1 1 = true := W_cons 955 7541 1 1 rfl rfl w15387 w15386
theorem w15390 : W 954 1 1 = true := W_cons 954 7537 1 1 rfl rfl w15389 w15388
theorem w15392 : W 953 1 1 = true := W_cons 953 7529 1 1 rfl rfl w15391 w15390
theorem w15394 : W 952 1 1 = true := W_cons 952 7523 1 1 rfl rfl w15393 w15392
theorem w15396 : W 951 1 1 = true := W_cons 951 7517 1 1 rfl rfl w15395 w15394
theorem w15398 : W 950 1 1 = true := W_cons 950 7507 1 1 rfl rfl w15397 w15396
theorem w15400 : W 949 1 1 = true := W_cons 949 7499 1 1 rfl rfl w15399 w15398
theorem w15402 : W 948 1 1 = true := W_cons 948 7489 1 1 rfl rfl w15401 w15400
theorem w15404 : W 947 1 1 = true := W_cons 947 7487 1 1 rfl rfl w15403 w15402
theorem w15406 : W 946 1 1 = true := W_cons 946 7481 1 1 rfl rfl w15405 w15404
theorem w15408 : W 945 1 1 = true := W_cons 945 7477 1 1 rfl rfl w15407 w15406
theorem w15410 : W 944 1 1 = true := W_cons 944 7459 1 1 rfl rfl w15409 w15408
theorem w15412 : W 943 1 1 = true := W_cons 943 7457 1 1 rfl rfl w15411 w15410
theorem w15414 : W 942 1 1 = true := W_cons 942 7451 1 1 rfl rfl w15413 w15412
theorem w15416 : W 941 1 1 = true := W_cons 941 7433 1 1 rfl rfl w15415 w15414
theorem w15418 : W 940 1 1 = true := W_cons 940 7417 1 1 rfl rfl w15417 w15416
theorem w15420 : W 939 1 1 = true := W_cons 939 7411 1 1 rfl rfl w15419 w15418
theorem w15422 : W 938 1 1 = true := W_cons 938 7393 1 1 rfl rfl w15421 w15420
theorem w15424 : W 937 1 1 = true := W_cons 937 7369 1 1 rfl rfl w15423 w15422
theorem w15426 : W 936 1 1 = true := W_cons 936 7351 1 1 rfl rfl w15425 w15424
theorem w15428 : W 935 1 1 = true := W_cons 935 7349 1 1 rfl rfl w15427 w15426
theorem w15430 : W 934 1 1 = true := W_cons 934 7333 1 1 rfl rfl w15429 w15428
theorem w15432 : W 933 1 1 = true := W_cons 933 7331 1 1 rfl rfl w15431 w15430
theorem w15434 : W 932 1 1 = true := W_cons 932 7321 1 1 rfl rfl w15433 w15432
theorem w15436 : W 931 1 1 = true := W_cons 931 7309 1 1 rfl rfl w15435 w15434
theorem w15438 : W 930 1 1 = true := W_cons 930 7307 1 1 rfl rfl w15437 w15436
theorem w15440 : W 929 1 1 = true := W_cons 929 7297 1 1 rfl rfl w15439 w15438
theorem w15442 : W 928 1 1 = true := W_cons 928 7283 1 1 rfl rfl w15441 w15440
theorem w15444 : W 927 1 1 = true := W_cons 927 7253 1 1 rfl rfl w15443 w15442
theorem w15446 : W 926 1 1 = true := W_cons 926 7247 1 1 rfl rfl w15445 w15444
theorem w15448 : W 925 1 1 = true := W_cons 925 7243 1 1 rfl rfl w15447 w15446
theorem w15450 : W 924 1 1 = true := W_cons 924 7237 1 1 rfl rfl w15449 w15448
theorem w15452 : W 923 1 1 = true := W_cons 923 7229 1 1 rfl rfl w15451 w15450
theorem w15454 : W 922 1 1 = true := W_cons 922 7219 1 1 rfl rfl w15453 w15452
theorem w15456 : W 921 1 1 = true := W_cons 921 7213 1 1 rfl rfl w15455 w15454
theorem w15458 : W 920 1 1 = true := W_cons 920 7211 1 1 rfl rfl w15457 w15456
theorem w15460 : W 919 1 1 = true := W_cons 919 7207 1 1 rfl rfl w15459 w15458
theorem w15462 : W 918 1 1 = true := W_cons 918 7193 1 1 rfl rfl w15461 w15460
theorem w15464 : W 917 1 1 = true := W_cons 917 7187 1 1 rfl rfl w15463 w15462
theorem w15466 : W 916 1 1 = true := W_cons 916 7177 1 1 rfl rfl w15465 w15464
theorem w15468 : W 915 1 1 = true := W_cons 915 7159 1 1 rfl rfl w15467 w15466
theorem w15470 : W 914 1 1 = true := W_cons 914 7151 1 1 rfl rfl w15469 w15468
theorem w15472 : W 913 1 1 = true := W_cons 913 7129 1 1 rfl rfl w15471 w15470
theorem w15474 : W 912 1 1 = true := W_cons 912 7127 1 1 rfl rfl w15473 w15472
theorem w15476 : W 911 1 1 = true := W_cons 911 7121 1 1 rfl rfl w15475 w15474
theorem w15478 : W 910 1 1 = true := W_cons 910 7109 1 1 rfl rfl w15477 w15476
theorem w15480 : W 909 1 1 = true := W_cons 909 7103 1 1 rfl rfl w15479 w15478
theorem w15482 : W 908 1 1 = true := W_cons 908 7079 1 1 rfl rfl w15481 w15480
theorem w15484 : W 907 1 1 = true := W_cons 907 7069 1 1 rfl rfl w15483 w15482
theorem w15486 : W 906 1 1 = true := W_cons 906 7057 1 1 rfl rfl w15485 w15484
theorem w15488 : W 905 1 1 = true := W_cons 905 7043 1 1 rfl rfl w15487 w15486
theorem w15490 : W 904 1 1 = true := W_cons 904 7039 1 1 rfl rfl w15489 w15488
theorem w15492 : W 903 1 1 = true := W_cons 903 7027 1 1 rfl rfl w15491 w15490
theorem w15494 : W 902 1 1 = true := W_cons 902 7019 1 1 rfl rfl w15493 w15492
theorem w15496 : W 901 1 1 = true := W_cons 901 7013 1 1 rfl rfl w15495 w15494
theorem w15498 : W 900 1 1 = true := W_cons 900 7001 1 1 rfl rfl w15497 w15496
theorem w15500 : W 899 1 1 = true := W_cons 899 6997 1 1 rfl rfl w15499 w15498
theorem w15502 : W 898 1 1 = true := W_cons 898 6991 1 1 rfl rfl w15501 w15500
theorem w15504 : W 897 1 1 = true := W_cons 897 6983 1 1 rfl rfl w15503 w15502
theorem w15506 : W 896 1 1 = true := W_cons 896 6977 1 1 rfl rfl w15505 w15504
theorem w15508 : W 895 1 1 = true := W_cons 895 6971 1 1 rfl rfl w15507 w15506
theorem w15510 : W 894 1 1 = true := W_cons 894 6967 1 1 rfl rfl w15509 w15508
theorem w15512 : W 893 1 1 = true := W_cons 893 6961 1 1 rfl rfl w15511 w15510
theorem w15514 : W 892 1 1 = true := W_cons 892 6959 1 1 rfl rfl w15513 w15512
theorem w15516 : W 891 1 1 = true := W_cons 891 6949 1 1 rfl rfl w15515 w15514
theorem w15518 : W 890 1 1 = true := W_cons 890 6947 1 1 rfl rfl w15517 w15516
theorem w15520 : W 889 1 1 = true := W_cons 889 6917 1 1 rfl rfl w15519 w15518
theorem w15522 : W 888 1 1 = true := W_cons 888 6911 1 1 rfl rfl w15521 w15520
theorem w15524 : W 887 1 1 = true := W_cons 887 6907 1 1 rfl rfl w15523 w15522
theorem w15526 : W 886 1 1 = true := W_cons 886 6899 1 1 rfl rfl w15525 w15524
theorem w15528 : W 885 1 1 = true := W_cons 885 6883 1 1 rfl rfl w15527 w15526
theorem w15530 : W 884 1 1 = true := W_cons 884 6871 1 1 rfl rfl w15529 w15528
theorem w15532 : W 883 1 1 = true := W_cons 883 6869 1 1 rfl rfl w15531 w15530
theorem w15534 : W 882 1 1 = true := W_cons 882 6863 1 1 rfl rfl w15533 w15532
theorem w15536 : W 881 1 1 = true := W_cons 881 6857 1 1 rfl rfl w15535 w15534
theorem w15538 : W 880 1 1 = true := W_cons 880 6841 1 1 rfl rfl w15537 w15536
theorem w15540 : W 879 1 1 = true := W_cons 879 6833 1 1 rfl rfl w15539 w15538
theorem w15542 : W 878 1 1 = true := W_cons 878 6829 1 1 rfl rfl w15541 w15540
theorem w15544 : W 877 1 1 = true := W_cons 877 6827 1 1 rfl rfl w15543 w15542
theorem w15546 : W 876 1 1 = true := W_cons 876 6823 1 1 rfl rfl w15545 w15544
theorem w15548 : W 875 1 1 = true := W_cons 875 6803 1 1 rfl rfl w15547 w15546
theorem w15550 : W 874 1 1 = true := W_cons 874 6793 1 1 rfl rfl w15549 w15548
theorem w15552 : W 873 1 1 = true := W_cons 873 6791 1 1 rfl rfl w15551 w15550
theorem w15554 : W 872 1 1 = true := W_cons 872 6781 1 1 rfl rfl w15553 w15552
theorem w15556 : W 871 1 1 = true := W_cons 871 6779 1 1 rfl rfl w15555 w15554
theorem w15558 : W 870 1 1 = true := W_cons 870 6763 1 1 rfl rfl w15557 w15556
theorem w15560 : W 869 1 1 = true := W_cons 869 6761 1 1 rfl rfl w15559 w15558
theorem w15562 : W 868 1 1 = true := W_cons 868 6737 1 1 rfl rfl w15561 w15560
theorem w15564 : W 867 1 1 = true := W_cons 867 6733 1 1 rfl rfl w15563 w15562
theorem w15566 : W 866 1 1 = true := W_cons 866 6719 1 1 rfl rfl w15565 w15564
theorem w15568 : W 865 1 1 = true := W_cons 865 6709 1 1 rfl rfl w15567 w15566
theorem w15570 : W 864 1 1 = true := W_cons 864 6703 1 1 rfl rfl w15569 w15568
theorem w15572 : W 863 1 1 = true := W_cons 863 6701 1 1 rfl rfl w15571 w15570
theorem w15574 : W 862 1 1 = true := W_cons 862 6691 1 1 rfl rfl w15573 w15572
theorem w15576 : W 861 1 1 = true := W_cons 861 6689 1 1 rfl rfl w15575 w15574
theorem w15578 : W 860 1 1 = true := W_cons 860 6679 1 1 rfl rfl w15577 w15576
theorem w15580 : W 859 1 1 = true := W_cons 859 6673 1 1 rfl rfl w15579 w15578
theorem w15582 : W 858 1 1 = true := W_cons 858 6661 1 1 rfl rfl w15581 w15580
theorem w15584 : W 857 1 1 = true := W_cons 857 6659 1 1 rfl rfl w15583 w15582
theorem w15586 : W 856 1 1 = true := W_cons 856 6653 1 1 rfl rfl w15585 w15584
theorem w15588 : W 855 1 1 = true := W_cons 855 6637 1 1 rfl rfl w15587 w15586
theorem w15590 : W 854 1 1 = true := W_cons 854 6619 1 1 rfl rfl w15589 w15588
theorem w15592 : W 853 1 1 = true := W_cons 853 6607 1 1 rfl rfl w15591 w15590
theorem w15594 : W 852 1 1 = true := W_cons 852 6599 1 1 rfl rfl w15593 w15592
theorem w15596 : W 851 1 1 = true := W_cons 851 6581 1 1 rfl rfl w15595 w15594
theorem w15598 : W 850 1 1 = true := W_cons 850 6577 1 1 rfl rfl w15597 w15596
theorem w15600 : W 849 1 1 = true := W_cons 849 6571 1 1 rfl rfl w15599 w15598
theorem w15602 : W 848 1 1 = true := W_cons 848 6569 1 1 rfl rfl w15601 w15600
theorem w15604 : W 847 1 1 = true := W_cons 847 6563 1 1 rfl rfl w15603 w15602
theorem w15606 : W 846 1 1 = true := W_cons 846 6553 1 1 rfl rfl w15605 w15604
theorem w15608 : W 845 1 1 = true := W_cons 845 6551 1 1 rfl rfl w15607 w15606
theorem w15610 : W 844 1 1 = true := W_cons 844 6547 1 1 rfl rfl w15609 w15608
theorem w15612 : W 843 1 1 = true := W_cons 843 6529 1 1 rfl rfl w15611 w15610
theorem w15614 : W 842 1 1 = true := W_cons 842 6521 1 1 rfl rfl w15613 w15612
theorem w15616 : W 841 1 1 = true := W_cons 841 6491 1 1 rfl rfl w15615 w15614
theorem w15618 : W 840 1 1 = true := W_cons 840 6481 1 1 rfl rfl w15617 w15616
theorem w15620 : W 839 1 1 = true := W_cons 839 6473 1 1 rfl rfl w15619 w15618
theorem w15622 : W 838 1 1 = true := W_cons 838 6469 1 1 rfl rfl w15621 w15620
theorem w15624 : W 837 1 1 = true := W_cons 837 6451 1 1 rfl rfl w15623 w15622
theorem w15626 : W 836 1 1 = true := W_cons 836 6449 1 1 rfl rfl w15625 w15624
theorem w15628 : W 835 1 1 = true := W_cons 835 6427 1 1 rfl rfl w15627 w15626
theorem w15630 : W 834 1 1 = true := W_cons 834 6421 1 1 rfl rfl w15629 w15628
theorem w15632 : W 833 1 1 = true := W_cons 833 6397 1 1 rfl rfl w15631 w15630
theorem w15634 : W 832 1 1 = true := W_cons 832 6389 1 1 rfl rfl w15633 w15632
theorem w15636 : W 831 1 1 = true := W_cons 831 6379 1 1 rfl rfl w15635 w15634
theorem w15638 : W 830 1 1 = true := W_cons 830 6373 1 1 rfl rfl w15637 w15636
theorem w15640 : W 829 1 1 = true := W_cons 829 6367 1 1 rfl rfl w15639 w15638
theorem w15642 : W 828 1 1 = true := W_cons 828 6361 1 1 rfl rfl w15641 w15640
theorem w15644 : W 827 1 1 = true := W_cons 827 6359 1 1 rfl rfl w15643 w15642
theorem w15646 : W 826 1 1 = true := W_cons 826 6353 1 1 rfl rfl w15645 w15644
theorem w15648 : W 825 1 1 = true := W_cons 825 6343 1 1 rfl rfl w15647 w15646
theorem w15650 : W 824 1 1 = true := W_cons 824 6337 1 1 rfl rfl w15649 w15648
theorem w15652 : W 823 1 1 = true := W_cons 823 6329 1 1 rfl rfl w15651 w15650
theorem w15654 : W 822 1 1 = true := W_cons 822 6323 1 1 rfl rfl w15653 w15652
theorem w15656 : W 821 1 1 = true := W_cons 821 6317 1 1 rfl rfl w15655 w15654
theorem w15658 : W 820 1 1 = true := W_cons 820 6311 1 1 rfl rfl w15657 w15656
theorem w15660 : W 819 1 1 = true := W_cons 819 6301 1 1 rfl rfl w15659 w15658
theorem w15662 : W 818 1 1 = true := W_cons 818 6299 1 1 rfl rfl w15661 w15660
theorem w15664 : W 817 1 1 = true := W_cons 817 6287 1 1 rfl rfl w15663 w15662
theorem w15666 : W 816 1 1 = true := W_cons 816 6277 1 1 rfl rfl w15665 w15664
theorem w15668 : W 815 1 1 = true := W_cons 815 6271 1 1 rfl rfl w15667 w15666
theorem w15670 : W 814 1 1 = true := W_cons 814 6269 1 1 rfl rfl w15669 w15668
theorem w15672 : W 813 1 1 = true := W_cons 813 6263 1 1 rfl rfl w15671 w15670
theorem w15674 : W 812 1 1 = true := W_cons 812 6257 1 1 rfl rfl w15673 w15672
theorem w15676 : W 811 1 1 = true := W_cons 811 6247 1 1 rfl rfl w15675 w15674
theorem w15678 : W 810 1 1 = true := W_cons 810 6229 1 1 rfl rfl w15677 w15676
theorem w15680 : W 809 1 1 = true := W_cons 809 6221 1 1 rfl rfl w15679 w15678
theorem w15682 : W 808 1 1 = true := W_cons 808 6217 1 1 rfl rfl w15681 w15680
theorem w15684 : W 807 1 1 = true := W_cons 807 6211 1 1 rfl rfl w15683 w15682
theorem w15686 : W 806 1 1 = true := W_cons 806 6203 1 1 rfl rfl w15685 w15684
theorem w15688 : W 805 1 1 = true := W_cons 805 6199 1 1 rfl rfl w15687 w15686
theorem w15690 : W 804 1 1 = true := W_cons 804 6197 1 1 rfl rfl w15689 w15688
theorem w15692 : W 803 1 1 = true := W_cons 803 6173 1 1 rfl rfl w15691 w15690
theorem w15694 : W 802 1 1 = true := W_cons 802 6163 1 1 rfl rfl w15693 w15692
theorem w15696 : W 801 1 1 = true := W_cons 801 6151 1 1 rfl rfl w15695 w15694
theorem w15698 : W 800 1 1 = true := W_cons 800 6143 1 1 rfl rfl w15697 w15696
theorem w15700 : W 799 1 1 = true := W_cons 799 6133 1 1 rfl rfl w15699 w15698
theorem w15702 : W 798 1 1 = true := W_cons 798 6131 1 1 rfl rfl w15701 w15700
theorem w15704 : W 797 1 1 = true := W_cons 797 6121 1 1 rfl rfl w15703 w15702
theorem w15706 : W 796 1 1 = true := W_cons 796 6113 1 1 rfl rfl w15705 w15704
theorem w15708 : W 795 1 1 = true := W_cons 795 6101 1 1 rfl rfl w15707 w15706
theorem w15710 : W 794 1 1 = true := W_cons 794 6091 1 1 rfl rfl w15709 w15708
theorem w15712 : W 793 1 1 = true := W_cons 793 6089 1 1 rfl rfl w15711 w15710
theorem w15714 : W 792 1 1 = true := W_cons 792 6079 1 1 rfl rfl w15713 w15712
theorem w15716 : W 791 1 1 = true := W_cons 791 6073 1 1 rfl rfl w15715 w15714
theorem w15718 : W 790 1 1 = true := W_cons 790 6067 1 1 rfl rfl w15717 w15716
theorem w15720 : W 789 1 1 = true := W_cons 789 6053 1 1 rfl rfl w15719 w15718
theorem w15722 : W 788 1 1 = true := W_cons 788 6047 1 1 rfl rfl w15721 w15720
theorem w15724 : W 787 1 1 = true := W_cons 787 6043 1 1 rfl rfl w15723 w15722
theorem w15726 : W 786 1 1 = true := W_cons 786 6037 1 1 rfl rfl w15725 w15724
theorem w15728 : W 785 1 1 = true := W_cons 785 6029 1 1 rfl rfl w15727 w15726
theorem w15730 : W 784 1 1 = true := W_cons 784 6011 1 1 rfl rfl w15729 w15728
theorem w15732 : W 783 1 1 = true := W_cons 783 6007 1 1 rfl rfl w15731 w15730
theorem w15734 : W 782 1 1 = true := W_cons 782 5987 1 1 rfl rfl w15733 w15732
theorem w15736 : W 781 1 1 = true := W_cons 781 5981 1 1 rfl rfl w15735 w15734
theorem w15738 : W 780 1 1 = true := W_cons 780 5953 1 1 rfl rfl w15737 w15736
theorem w15740 : W 779 1 1 = true := W_cons 779 5939 1 1 rfl rfl w15739 w15738
theorem w15742 : W 778 1 1 = true := W_cons 778 5927 1 1 rfl rfl w15741 w15740
theorem w15744 : W 777 1 1 = true := W_cons 777 5923 1 1 rfl rfl w15743 w15742
theorem w15746 : W 776 1 1 = true := W_cons 776 5903 1 1 rfl rfl w15745 w15744
theorem w15748 : W 775 1 1 = true := W_cons 775 5897 1 1 rfl rfl w15747 w15746
theorem w15750 : W 774 1 1 = true := W_cons 774 5881 1 1 rfl rfl w15749 w15748
theorem w15752 : W 773 1 1 = true := W_cons 773 5879 1 1 rfl rfl w15751 w15750
theorem w15754 : W 772 1 1 = true := W_cons 772 5869 1 1 rfl rfl w15753 w15752
theorem w15756 : W 771 1 1 = true := W_cons 771 5867 1 1 rfl rfl w15755 w15754
theorem w15758 : W 770 1 1 = true := W_cons 770 5861 1 1 rfl rfl w15757 w15756
theorem w15760 : W 769 1 1 = true := W_cons 769 5857 1 1 rfl rfl w15759 w15758
theorem w15762 : W 768 1 1 = true := W_cons 768 5851 1 1 rfl rfl w15761 w15760
theorem w15764 : W 767 1 1 = true := W_cons 767 5849 1 1 rfl rfl w15763 w15762
theorem w15766 : W 766 1 1 = true := W_cons 766 5843 1 1 rfl rfl w15765 w15764
theorem w15768 : W 765 1 1 = true := W_cons 765 5839 1 1 rfl rfl w15767 w15766
theorem w15770 : W 764 1 1 = true := W_cons 764 5827 1 1 rfl rfl w15769 w15768
theorem w15772 : W 763 1 1 = true := W_cons 763 5821 1 1 rfl rfl w15771 w15770
theorem w15774 : W 762 1 1 = true := W_cons 762 5813 1 1 rfl rfl w15773 w15772
theorem w15776 : W 761 1 1 = true := W_cons 761 5807 1 1 rfl rfl w15775 w15774
theorem w15778 : W 760 1 1 = true := W_cons 760 5801 1 1 rfl rfl w15777 w15776
theorem w15780 : W 759 1 1 = true := W_cons 759 5791 1 1 rfl rfl w15779 w15778
theorem w15782 : W 758 1 1 = true := W_cons 758 5783 1 1 rfl rfl w15781 w15780
theorem w15784 : W 757 1 1 = true := W_cons 757 5779 1 1 rfl rfl w15783 w15782
theorem w15786 : W 756 1 1 = true := W_cons 756 5749 1 1 rfl rfl w15785 w15784
theorem w15788 : W 755 1 1 = true := W_cons 755 5743 1 1 rfl rfl w15787 w15786
theorem w15790 : W 754 1 1 = true := W_cons 754 5741 1 1 rfl rfl w15789 w15788
theorem w15792 : W 753 1 1 = true := W_cons 753 5737 1 1 rfl rfl w15791 w15790
theorem w15794 : W 752 1 1 = true := W_cons 752 5717 1 1 rfl rfl w15793 w15792
theorem w15796 : W 751 1 1 = true := W_cons 751 5711 1 1 rfl rfl w15795 w15794
theorem w15798 : W 750 1 1 = true := W_cons 750 5701 1 1 rfl rfl w15797 w15796
theorem w15800 : W 749 1 1 = true := W_cons 749 5693 1 1 rfl rfl w15799 w15798
theorem w15802 : W 748 1 1 = true := W_cons 748 5689 1 1 rfl rfl w15801 w15800
theorem w15804 : W 747 1 1 = true := W_cons 747 5683 1 1 rfl rfl w15803 w15802
theorem w15806 : W 746 1 1 = true := W_cons 746 5669 1 1 rfl rfl w15805 w15804
theorem w15808 : W 745 1 1 = true := W_cons 745 5659 1 1 rfl rfl w15807 w15806
theorem w15810 : W 744 1 1 = true := W_cons 744 5657 1 1 rfl rfl w15809 w15808
theorem w15812 : W 743 1 1 = true := W_cons 743 5653 1 1 rfl rfl w15811 w15810
theorem w15814 : W 742 1 1 = true := W_cons 742 5651 1 1 rfl rfl w15813 w15812
theorem w15816 : W 741 1 1 = true := W_cons 741 5647 1 1 rfl rfl w15815 w15814
theorem w15818 : W 740 1 1 = true := W_cons 740 5641 1 1 rfl rfl w15817 w15816
theorem w15820 : W 739 1 1 = true := W_cons 739 5639 1 1 rfl rfl w15819 w15818
theorem w15822 : W 738 1 1 = true := W_cons 738 5623 1 1 rfl rfl w15821 w15820
theorem w15824 : W 737 1 1 = true := W_cons 737 5591 1 1 rfl rfl w15823 w15822
theorem w15826 : W 736 1 1 = true := W_cons 736 5581 1 1 rfl rfl w15825 w15824
theorem w15828 : W 735 1 1 = true := W_cons 735 5573 1 1 rfl rfl w15827 w15826
theorem w15830 : W 734 1 1 = true := W_cons 734 5569 1 1 rfl rfl w15829 w15828
theorem w15832 : W 733 1 1 = true := W_cons 733 5563 1 1 rfl rfl w15831 w15830
theorem w15834 : W 732 1 1 = true := W_cons 732 5557 1 1 rfl rfl w15833 w15832
theorem w15836 : W 731 1 1 = true := W_cons 731 5531 1 1 rfl rfl w15835 w15834
theorem w15838 : W 730 1 1 = true := W_cons 730 5527 1 1 rfl rfl w15837 w15836
theorem w15840 : W 729 1 1 = true := W_cons 729 5521 1 1 rfl rfl w15839 w15838
theorem w15842 : W 728 1 1 = true := W_cons 728 5519 1 1 rfl rfl w15841 w15840
theorem w15844 : W 727 1 1 = true := W_cons 727 5507 1 1 rfl rfl w15843 w15842
theorem w15846 : W 726 1 1 = true := W_cons 726 5503 1 1 rfl rfl w15845 w15844
theorem w15848 : W 725 1 1 = true := W_cons 725 5501 1 1 rfl rfl w15847 w15846
theorem w15850 : W 724 1 1 = true := W_cons 724 5483 1 1 rfl rfl w15849 w15848
theorem w15852 : W 723 1 1 = true := W_cons 723 5479 1 1 rfl rfl w15851 w15850
theorem w15854 : W 722 1 1 = true := W_cons 722 5477 1 1 rfl rfl w15853 w15852
theorem w15856 : W 721 1 1 = true := W_cons 721 5471 1 1 rfl rfl w15855 w15854
theorem w15858 : W 720 1 1 = true := W_cons 720 5449 1 1 rfl rfl w15857 w15856
theorem w15860 : W 719 1 1 = true := W_cons 719 5443 1 1 rfl rfl w15859 w15858
theorem w15862 : W 718 1 1 = true := W_cons 718 5441 1 1 rfl rfl w15861 w15860
theorem w15864 : W 717 1 1 = true := W_cons 717 5437 1 1 rfl rfl w15863 w15862
theorem w15866 : W 716 1 1 = true := W_cons 716 5431 1 1 rfl rfl w15865 w15864
theorem w15868 : W 715 1 1 = true := W_cons 715 5419 1 1 rfl rfl w15867 w15866
theorem w15870 : W 714 1 1 = true := W_cons 714 5417 1 1 rfl rfl w15869 w15868
theorem w15872 : W 713 1 1 = true := W_cons 713 5413 1 1 rfl rfl w15871 w15870
theorem w15874 : W 712 1 1 = true := W_cons 712 5407 1 1 rfl rfl w15873 w15872
theorem w15876 : W 711 1 1 = true := W_cons 711 5399 1 1 rfl rfl w15875 w15874
theorem w15878 : W 710 1 1 = true := W_cons 710 5393 1 1 rfl rfl w15877 w15876
theorem w15880 : W 709 1 1 = true := W_cons 709 5387 1 1 rfl rfl w15879 w15878
theorem w15882 : W 708 1 1 = true := W_cons 708 5381 1 1 rfl rfl w15881 w15880
theorem w15884 : W 707 1 1 = true := W_cons 707 5351 1 1 rfl rfl w15883 w15882
theorem w15886 : W 706 1 1 = true := W_cons 706 5347 1 1 rfl rfl w15885 w15884
theorem w15888 : W 705 1 1 = true := W_cons 705 5333 1 1 rfl rfl w15887 w15886
theorem w15890 : W 704 1 1 = true := W_cons 704 5323 1 1 rfl rfl w15889 w15888
theorem w15892 : W 703 1 1 = true := W_cons 703 5309 1 1 rfl rfl w15891 w15890
theorem w15894 : W 702 1 1 = true := W_cons 702 5303 1 1 rfl rfl w15893 w15892
theorem w15896 : W 701 1 1 = true := W_cons 701 5297 1 1 rfl rfl w15895 w15894
theorem w15898 : W 700 1 1 = true := W_cons 700 5281 1 1 rfl rfl w15897 w15896
theorem w15900 : W 699 1 1 = true := W_cons 699 5279 1 1 rfl rfl w15899 w15898
theorem w15902 : W 698 1 1 = true := W_cons 698 5273 1 1 rfl rfl w15901 w15900
theorem w15904 : W 697 1 1 = true := W_cons 697 5261 1 1 rfl rfl w15903 w15902
theorem w15906 : W 696 1 1 = true := W_cons 696 5237 1 1 rfl rfl w15905 w15904
theorem w15908 : W 695 1 1 = true := W_cons 695 5233 1 1 rfl rfl w15907 w15906
theorem w15910 : W 694 1 1 = true := W_cons 694 5231 1 1 rfl rfl w15909 w15908
theorem w15912 : W 693 1 1 = true := W_cons 693 5227 1 1 rfl rfl w15911 w15910
theorem w15914 : W 692 1 1 = true := W_cons 692 5209 1 1 rfl rfl w15913 w15912
theorem w15916 : W 691 1 1 = true := W_cons 691 5197 1 1 rfl rfl w15915 w15914
theorem w15918 : W 690 1 1 = true := W_cons 690 5189 1 1 rfl rfl w15917 w15916
theorem w15920 : W 689 1 1 = true := W_cons 689 5179 1 1 rfl rfl w15919 w15918
theorem w15922 : W 688 1 1 = true := W_cons 688 5171 1 1 rfl rfl w15921 w15920
theorem w15924 : W 687 1 1 = true := W_cons 687 5167 1 1 rfl rfl w15923 w15922
theorem w15926 : W 686 1 1 = true := W_cons 686 5153 1 1 rfl rfl w15925 w15924
theorem w15928 : W 685 1 1 = true := W_cons 685 5147 1 1 rfl rfl w15927 w15926
theorem w15930 : W 684 1 1 = true := W_cons 684 5119 1 1 rfl rfl w15929 w15928
theorem w15932 : W 683 1 1 = true := W_cons 683 5113 1 1 rfl rfl w15931 w15930
theorem w15934 : W 682 1 1 = true := W_cons 682 5107 1 1 rfl rfl w15933 w15932
theorem w15936 : W 681 1 1 = true := W_cons 681 5101 1 1 rfl rfl w15935 w15934
theorem w15938 : W 680 1 1 = true := W_cons 680 5099 1 1 rfl rfl w15937 w15936
theorem w15940 : W 679 1 1 = true := W_cons 679 5087 1 1 rfl rfl w15939 w15938
theorem w15942 : W 678 1 1 = true := W_cons 678 5081 1 1 rfl rfl w15941 w15940
theorem w15944 : W 677 1 1 = true := W_cons 677 5077 1 1 rfl rfl w15943 w15942
theorem w15946 : W 676 1 1 = true := W_cons 676 5059 1 1 rfl rfl w15945 w15944
theorem w15948 : W 675 1 1 = true := W_cons 675 5051 1 1 rfl rfl w15947 w15946
theorem w15950 : W 674 1 1 = true := W_cons 674 5039 1 1 rfl rfl w15949 w15948
theorem w15952 : W 673 1 1 = true := W_cons 673 5023 1 1 rfl rfl w15951 w15950
theorem w15954 : W 672 1 1 = true := W_cons 672 5021 1 1 rfl rfl w15953 w15952
theorem w15956 : W 671 1 1 = true := W_cons 671 5011 1 1 rfl rfl w15955 w15954
theorem w15958 : W 670 1 1 = true := W_cons 670 5009 1 1 rfl rfl w15957 w15956
theorem w15960 : W 669 1 1 = true := W_cons 669 5003 1 1 rfl rfl w15959 w15958
theorem w15962 : W 668 1 1 = true := W_cons 668 4999 1 1 rfl rfl w15961 w15960
theorem w15964 : W 667 1 1 = true := W_cons 667 4993 1 1 rfl rfl w15963 w15962
theorem w15966 : W 666 1 1 = true := W_cons 666 4987 1 1 rfl rfl w15965 w15964
theorem w15968 : W 665 1 1 = true := W_cons 665 4973 1 1 rfl rfl w15967 w15966
theorem w15970 : W 664 1 1 = true := W_cons 664 4969 1 1 rfl rfl w15969 w15968
theorem w15972 : W 663 1 1 = true := W_cons 663 4967 1 1 rfl rfl w15971 w15970
theorem w15974 : W 662 1 1 = true := W_cons 662 4957 1 1 rfl rfl w15973 w15972
theorem w15976 : W 661 1 1 = true := W_cons 661 4951 1 1 rfl rfl w15975 w15974
theorem w15978 : W 660 1 1 = true := W_cons 660 4943 1 1 rfl rfl w15977 w15976
theorem w15980 : W 659 1 1 = true := W_cons 659 4937 1 1 rfl rfl w15979 w15978
theorem w15982 : W 658 1 1 = true := W_cons 658 4933 1 1 rfl rfl w15981 w15980
theorem w15984 : W 657 1 1 = true := W_cons 657 4931 1 1 rfl rfl w15983 w15982
theorem w15986 : W 656 1 1 = true := W_cons 656 4919 1 1 rfl rfl w15985 w15984
theorem w15988 : W 655 1 1 = true := W_cons 655 4909 1 1 rfl rfl w15987 w15986
theorem w15990 : W 654 1 1 = true := W_cons 654 4903 1 1 rfl rfl w15989 w15988
theorem w15992 : W 653 1 1 = true := W_cons 653 4889 1 1 rfl rfl w15991 w15990
theorem w15994 : W 652 1 1 = true := W_cons 652 4877 1 1 rfl rfl w15993 w15992
theorem w15996 : W 651 1 1 = true := W_cons 651 4871 1 1 rfl rfl w15995 w15994
theorem w15998 : W 650 1 1 = true := W_cons 650 4861 1 1 rfl rfl w15997 w15996
theorem w16000 : W 649 1 1 = true := W_cons 649 4831 1 1 rfl rfl w15999 w15998
theorem w16002 : W 648 1 1 = true := W_cons 648 4817 1 1 rfl rfl w16001 w16000
theorem w16004 : W 647 1 1 = true := W_cons 647 4813 1 1 rfl rfl w16003 w16002
theorem w16006 : W 646 1 1 = true := W_cons 646 4801 1 1 rfl rfl w16005 w16004
theorem w16008 : W 645 1 1 = true := W_cons 645 4799 1 1 rfl rfl w16007 w16006
theorem w16010 : W 644 1 1 = true := W_cons 644 4793 1 1 rfl rfl w16009 w16008
theorem w16012 : W 643 1 1 = true := W_cons 643 4789 1 1 rfl rfl w16011 w16010
theorem w16014 : W 642 1 1 = true := W_cons 642 4787 1 1 rfl rfl w16013 w16012
theorem w16016 : W 641 1 1 = true := W_cons 641 4783 1 1 rfl rfl w16015 w16014
theorem w16018 : W 640 1 1 = true := W_cons 640 4759 1 1 rfl rfl w16017 w16016
theorem w16020 : W 639 1 1 = true := W_cons 639 4751 1 1 rfl rfl w16019 w16018
theorem w16022 : W 638 1 1 = true := W_cons 638 4733 1 1 rfl rfl w16021 w16020
theorem w16024 : W 637 1 1 = true := W_cons 637 4729 1 1 rfl rfl w16023 w16022
theorem w16026 : W 636 1 1 = true := W_cons 636 4723 1 1 rfl rfl w16025 w16024
theorem w16028 : W 635 1 1 = true := W_cons 635 4721 1 1 rfl rfl w16027 w16026
theorem w16030 : W 634 1 1 = true := W_cons 634 4703 1 1 rfl rfl w16029 w16028
theorem w16032 : W 633 1 1 = true := W_cons 633 4691 1 1 rfl rfl w16031 w16030
theorem w16034 : W 632 1 1 = true := W_cons 632 4679 1 1 rfl rfl w16033 w16032
theorem w16036 : W 631 1 1 = true := W_cons 631 4673 1 1 rfl rfl w16035 w16034
theorem w16038 : W 630 1 1 = true := W_cons 630 4663 1 1 rfl rfl w16037 w16036
theorem w16040 : W 629 1 1 = true := W_cons 629 4657 1 1 rfl rfl w16039 w16038
theorem w16042 : W 628 1 1 = true := W_cons 628 4651 1 1 rfl rfl w16041 w16040
theorem w16044 : W 627 1 1 = true := W_cons 627 4649 1 1 rfl rfl w16043 w16042
theorem w16046 : W 626 1 1 = true := W_cons 626 4643 1 1 rfl rfl w16045 w16044
theorem w16048 : W 625 1 1 = true := W_cons 625 4639 1 1 rfl rfl w16047 w16046
theorem w16050 : W 624 1 1 = true := W_cons 624 4637 1 1 rfl rfl w16049 w16048
theorem w16052 : W 623 1 1 = true := W_cons 623 4621 1 1 rfl rfl w16051 w16050
theorem w16054 : W 622 1 1 = true := W_cons 622 4603 1 1 rfl rfl w16053 w16052
theorem w16056 : W 621 1 1 = true := W_cons 621 4597 1 1 rfl rfl w16055 w16054
theorem w16058 : W 620 1 1 = true := W_cons 620 4591 1 1 rfl rfl w16057 w16056
theorem w16060 : W 619 1 1 = true := W_cons 619 4583 1 1 rfl rfl w16059 w16058
theorem w16062 : W 618 1 1 = true := W_cons 618 4567 1 1 rfl rfl w16061 w16060
theorem w16064 : W 617 1 1 = true := W_cons 617 4561 1 1 rfl rfl w16063 w16062
theorem w16066 : W 616 1 1 = true := W_cons 616 4549 1 1 rfl rfl w16065 w16064
theorem w16068 : W 615 1 1 = true := W_cons 615 4547 1 1 rfl rfl w16067 w16066
theorem w16070 : W 614 1 1 = true := W_cons 614 4523 1 1 rfl rfl w16069 w16068
theorem w16072 : W 613 1 1 = true := W_cons 613 4519 1 1 rfl rfl w16071 w16070
theorem w16074 : W 612 1 1 = true := W_cons 612 4517 1 1 rfl rfl w16073 w16072
theorem w16076 : W 611 1 1 = true := W_cons 611 4513 1 1 rfl rfl w16075 w16074
theorem w16078 : W 610 1 1 = true := W_cons 610 4507 1 1 rfl rfl w16077 w16076
theorem w16080 : W 609 1 1 = true := W_cons 609 4493 1 1 rfl rfl w16079 w16078
theorem w16082 : W 608 1 1 = true := W_cons 608 4483 1 1 rfl rfl w16081 w16080
theorem w16084 : W 607 1 1 = true := W_cons 607 4481 1 1 rfl rfl w16083 w16082
theorem w16086 : W 606 1 1 = true := W_cons 606 4463 1 1 rfl rfl w16085 w16084
theorem w16088 : W 605 1 1 = true := W_cons 605 4457 1 1 rfl rfl w16087 w16086
theorem w16090 : W 604 1 1 = true := W_cons 604 4451 1 1 rfl rfl w16089 w16088
theorem w16092 : W 603 1 1 = true := W_cons 603 4447 1 1 rfl rfl w16091 w16090
theorem w16094 : W 602 1 1 = true := W_cons 602 4441 1 1 rfl rfl w16093 w16092
theorem w16096 : W 601 1 1 = true := W_cons 601 4423 1 1 rfl rfl w16095 w16094
theorem w16098 : W 600 1 1 = true := W_cons 600 4421 1 1 rfl rfl w16097 w16096
theorem w16100 : W 599 1 1 = true := W_cons 599 4409 1 1 rfl rfl w16099 w16098
theorem w16102 : W 598 1 1 = true := W_cons 598 4397 1 1 rfl rfl w16101 w16100
theorem w16104 : W 597 1 1 = true := W_cons 597 4391 1 1 rfl rfl w16103 w16102
theorem w16106 : W 596 1 1 = true := W_cons 596 4373 1 1 rfl rfl w16105 w16104
theorem w16108 : W 595 1 1 = true := W_cons 595 4363 1 1 rfl rfl w16107 w16106
theorem w16110 : W 594 1 1 = true := W_cons 594 4357 1 1 rfl rfl w16109 w16108
theorem w16112 : W 593 1 1 = true := W_cons 593 4349 1 1 rfl rfl w16111 w16110
theorem w16114 : W 592 1 1 = true := W_cons 592 4339 1 1 rfl rfl w16113 w16112
theorem w16116 : W 591 1 1 = true := W_cons 591 4337 1 1 rfl rfl w16115 w16114
theorem w16118 : W 590 1 1 = true := W_cons 590 4327 1 1 rfl rfl w16117 w16116
theorem w16120 : W 589 1 1 = true := W_cons 589 4297 1 1 rfl rfl w16119 w16118
theorem w16122 : W 588 1 1 = true := W_cons 588 4289 1 1 rfl rfl w16121 w16120
theorem w16124 : W 587 1 1 = true := W_cons 587 4283 1 1 rfl rfl w16123 w16122
theorem w16126 : W 586 1 1 = true := W_cons 586 4273 1 1 rfl rfl w16125 w16124
theorem w16128 : W 585 1 1 = true := W_cons 585 4271 1 1 rfl rfl w16127 w16126
theorem w16130 : W 584 1 1 = true := W_cons 584 4261 1 1 rfl rfl w16129 w16128
theorem w16132 : W 583 1 1 = true := W_cons 583 4259 1 1 rfl rfl w16131 w16130
theorem w16134 : W 582 1 1 = true := W_cons 582 4253 1 1 rfl rfl w16133 w16132
theorem w16136 : W 581 1 1 = true := W_cons 581 4243 1 1 rfl rfl w16135 w16134
theorem w16138 : W 580 1 1 = true := W_cons 580 4241 1 1 rfl rfl w16137 w16136
theorem w16140 : W 579 1 1 = true := W_cons 579 4231 1 1 rfl rfl w16139 w16138
theorem w16142 : W 578 1 1 = true := W_cons 578 4229 1 1 rfl rfl w16141 w16140
theorem w16144 : W 577 1 1 = true := W_cons 577 4219 1 1 rfl rfl w16143 w16142
theorem w16146 : W 576 1 1 = true := W_cons 576 4217 1 1 rfl rfl w16145 w16144
theorem w16148 : W 575 1 1 = true := W_cons 575 4211 1 1 rfl rfl w16147 w16146
theorem w16150 : W 574 1 1 = true := W_cons 574 4201 1 1 rfl rfl w16149 w16148
theorem w16152 : W 573 1 1 = true := W_cons 573 4177 1 1 rfl rfl w16151 w16150
theorem w16154 : W 572 1 1 = true := W_cons 572 4159 1 1 rfl rfl w16153 w16152
theorem w16156 : W 571 1 1 = true := W_cons 571 4157 1 1 rfl rfl w16155 w16154
theorem w16158 : W 570 1 1 = true := W_cons 570 4153 1 1 rfl rfl w16157 w16156
theorem w16160 : W 569 1 1 = true := W_cons 569 4139 1 1 rfl rfl w16159 w16158
theorem w16162 : W 568 1 1 = true := W_cons 568 4133 1 1 rfl rfl w16161 w16160
theorem w16164 : W 567 1 1 = true := W_cons 567 4129 1 1 rfl rfl w16163 w16162
theorem w16166 : W 566 1 1 = true := W_cons 566 4127 1 1 rfl rfl w16165 w16164
theorem w16168 : W 565 1 1 = true := W_cons 565 4111 1 1 rfl rfl w16167 w16166
theorem w16170 : W 564 1 1 = true := W_cons 564 4099 1 1 rfl rfl w16169 w16168
theorem w16172 : W 563 1 1 = true := W_cons 563 4093 1 1 rfl rfl w16171 w16170
theorem w16174 : W 562 1 1 = true := W_cons 562 4091 1 1 rfl rfl w16173 w16172
theorem w16176 : W 561 1 1 = true := W_cons 561 4079 1 1 rfl rfl w16175 w16174
theorem w16178 : W 560 1 1 = true := W_cons 560 4073 1 1 rfl rfl w16177 w16176
theorem w16180 : W 559 1 1 = true := W_cons 559 4057 1 1 rfl rfl w16179 w16178
theorem w16182 : W 558 1 1 = true := W_cons 558 4051 1 1 rfl rfl w16181 w16180
theorem w16184 : W 557 1 1 = true := W_cons 557 4049 1 1 rfl rfl w16183 w16182
theorem w16186 : W 556 1 1 = true := W_cons 556 4027 1 1 rfl rfl w16185 w16184
theorem w16188 : W 555 1 1 = true := W_cons 555 4021 1 1 rfl rfl w16187 w16186
theorem w16190 : W 554 1 1 = true := W_cons 554 4019 1 1 rfl rfl w16189 w16188
theorem w16192 : W 553 1 1 = true := W_cons 553 4013 1 1 rfl rfl w16191 w16190
theorem w16194 : W 552 1 1 = true := W_cons 552 4007 1 1 rfl rfl w16193 w16192
theorem w16196 : W 551 1 1 = true := W_cons 551 4003 1 1 rfl rfl w16195 w16194
theorem w16198 : W 550 1 1 = true := W_cons 550 4001 1 1 rfl rfl w16197 w16196
theorem w16200 : W 549 1 1 = true := W_cons 549 3989 1 1 rfl rfl w16199 w16198
theorem w16202 : W 548 1 1 = true := W_cons 548 3967 1 1 rfl rfl w16201 w16200
theorem w16204 : W 547 1 1 = true := W_cons 547 3947 1 1 rfl rfl w16203 w16202
theorem w16206 : W 546 1 1 = true := W_cons 546 3943 1 1 rfl rfl w16205 w16204
theorem w16208 : W 545 1 1 = true := W_cons 545 3931 1 1 rfl rfl w16207 w16206
theorem w16210 : W 544 1 1 = true := W_cons 544 3929 1 1 rfl rfl w16209 w16208
theorem w16212 : W 543 1 1 = true := W_cons 543 3923 1 1 rfl rfl w16211 w16210
theorem w16214 : W 542 1 1 = true := W_cons 542 3919 1 1 rfl rfl w16213 w16212
theorem w16216 : W 541 1 1 = true := W_cons 541 3917 1 1 rfl rfl w16215 w16214
theorem w16218 : W 540 1 1 = true := W_cons 540 3911 1 1 rfl rfl w16217 w16216
theorem w16220 : W 539 1 1 = true := W_cons 539 3907 1 1 rfl rfl w16219 w16218
theorem w16222 : W 538 1 1 = true := W_cons 538 3889 1 1 rfl rfl w16221 w16220
theorem w16224 : W 537 1 1 = true := W_cons 537 3881 1 1 rfl rfl w16223 w16222
theorem w16226 : W 536 1 1 = true := W_cons 536 3877 1 1 rfl rfl w16225 w16224
theorem w16228 : W 535 1 1 = true := W_cons 535 3863 1 1 rfl rfl w16227 w16226
theorem w16230 : W 534 1 1 = true := W_cons 534 3853 1 1 rfl rfl w16229 w16228
theorem w16232 : W 533 1 1 = true := W_cons 533 3851 1 1 rfl rfl w16231 w16230
theorem w16234 : W 532 1 1 = true := W_cons 532 3847 1 1 rfl rfl w16233 w16232
theorem w16236 : W 531 1 1 = true := W_cons 531 3833 1 1 rfl rfl w16235 w16234
theorem w16238 : W 530 1 1 = true := W_cons 530 3823 1 1 rfl rfl w16237 w16236
theorem w16240 : W 529 1 1 = true := W_cons 529 3821 1 1 rfl rfl w16239 w16238
theorem w16242 : W 528 1 1 = true := W_cons 528 3803 1 1 rfl rfl w16241 w16240
theorem w16244 : W 527 1 1 = true := W_cons 527 3797 1 1 rfl rfl w16243 w16242
theorem w16246 : W 526 1 1 = true := W_cons 526 3793 1 1 rfl rfl w16245 w16244
theorem w16248 : W 525 1 1 = true := W_cons 525 3779 1 1 rfl rfl w16247 w16246
theorem w16250 : W 524 1 1 = true := W_cons 524 3769 1 1 rfl rfl w16249 w16248
theorem w16252 : W 523 1 1 = true := W_cons 523 3767 1 1 rfl rfl w16251 w16250
theorem w16254 : W 522 1 1 = true := W_cons 522 3761 1 1 rfl rfl w16253 w16252
theorem w16256 : W 521 1 1 = true := W_cons 521 3739 1 1 rfl rfl w16255 w16254
theorem w16258 : W 520 1 1 = true := W_cons 520 3733 1 1 rfl rfl w16257 w16256
theorem w16260 : W 519 1 1 = true := W_cons 519 3727 1 1 rfl rfl w16259 w16258
theorem w16262 : W 518 1 1 = true := W_cons 518 3719 1 1 rfl rfl w16261 w16260
theorem w16264 : W 517 1 1 = true := W_cons 517 3709 1 1 rfl rfl w16263 w16262
theorem w16266 : W 516 1 1 = true := W_cons 516 3701 1 1 rfl rfl w16265 w16264
theorem w16268 : W 515 1 1 = true := W_cons 515 3697 1 1 rfl rfl w16267 w16266
theorem w16270 : W 514 1 1 = true := W_cons 514 3691 1 1 rfl rfl w16269 w16268
theorem w16272 : W 513 1 1 = true := W_cons 513 3677 1 1 rfl rfl w16271 w16270
theorem w16274 : W 512 1 1 = true := W_cons 512 3673 1 1 rfl rfl w16273 w16272
theorem w16276 : W 511 1 1 = true := W_cons 511 3671 1 1 rfl rfl w16275 w16274
theorem w16278 : W 510 1 1 = true := W_cons 510 3659 1 1 rfl rfl w16277 w16276
theorem w16280 : W 509 1 1 = true := W_cons 509 3643 1 1 rfl rfl w16279 w16278
theorem w16282 : W 508 1 1 = true := W_cons 508 3637 1 1 rfl rfl w16281 w16280
theorem w16284 : W 507 1 1 = true := W_cons 507 3631 1 1 rfl rfl w16283 w16282
theorem w16286 : W 506 1 1 = true := W_cons 506 3623 1 1 rfl rfl w16285 w16284
theorem w16288 : W 505 1 1 = true := W_cons 505 3617 1 1 rfl rfl w16287 w16286
theorem w16290 : W 504 1 1 = true := W_cons 504 3613 1 1 rfl rfl w16289 w16288
theorem w16292 : W 503 1 1 = true := W_cons 503 3607 1 1 rfl rfl w16291 w16290
theorem w16294 : W 502 1 1 = true := W_cons 502 3593 1 1 rfl rfl w16293 w16292
theorem w16296 : W 501 1 1 = true := W_cons 501 3583 1 1 rfl rfl w16295 w16294
theorem w16298 : W 500 1 1 = true := W_cons 500 3581 1 1 rfl rfl w16297 w16296
theorem w16300 : W 499 1 1 = true := W_cons 499 3571 1 1 rfl rfl w16299 w16298
theorem w16302 : W 498 1 1 = true := W_cons 498 3559 1 1 rfl rfl w16301 w16300
theorem w16304 : W 497 1 1 = true := W_cons 497 3557 1 1 rfl rfl w16303 w16302
theorem w16306 : W 496 1 1 = true := W_cons 496 3547 1 1 rfl rfl w16305 w16304
theorem w16308 : W 495 1 1 = true := W_cons 495 3541 1 1 rfl rfl w16307 w16306
theorem w16310 : W 494 1 1 = true := W_cons 494 3539 1 1 rfl rfl w16309 w16308
theorem w16312 : W 493 1 1 = true := W_cons 493 3533 1 1 rfl rfl w16311 w16310
theorem w16314 : W 492 1 1 = true := W_cons 492 3529 1 1 rfl rfl w16313 w16312
theorem w16316 : W 491 1 1 = true := W_cons 491 3527 1 1 rfl rfl w16315 w16314
theorem w16318 : W 490 1 1 = true := W_cons 490 3517 1 1 rfl rfl w16317 w16316
theorem w16320 : W 489 1 1 = true := W_cons 489 3511 1 1 rfl rfl w16319 w16318
theorem w16322 : W 488 1 1 = true := W_cons 488 3499 1 1 rfl rfl w16321 w16320
theorem w16324 : W 487 1 1 = true := W_cons 487 3491 1 1 rfl rfl w16323 w16322
theorem w16326 : W 486 1 1 = true := W_cons 486 3469 1 1 rfl rfl w16325 w16324
theorem w16328 : W 485 1 1 = true := W_cons 485 3467 1 1 rfl rfl w16327 w16326
theorem w16330 : W 484 1 1 = true := W_cons 484 3463 1 1 rfl rfl w16329 w16328
theorem w16332 : W 483 1 1 = true := W_cons 483 3461 1 1 rfl rfl w16331 w16330
theorem w16334 : W 482 1 1 = true := W_cons 482 3457 1 1 rfl rfl w16333 w16332
theorem w16336 : W 481 1 1 = true := W_cons 481 3449 1 1 rfl rfl w16335 w16334
theorem w16338 : W 480 1 1 = true := W_cons 480 3433 1 1 rfl rfl w16337 w16336
theorem w16340 : W 479 1 1 = true := W_cons 479 3413 1 1 rfl rfl w16339 w16338
theorem w16342 : W 478 1 1 = true := W_cons 478 3407 1 1 rfl rfl w16341 w16340
theorem w16344 : W 477 1 1 = true := W_cons 477 3391 1 1 rfl rfl w16343 w16342
theorem w16346 : W 476 1 1 = true := W_cons 476 3389 1 1 rfl rfl w16345 w16344
theorem w16348 : W 475 1 1 = true := W_cons 475 3373 1 1 rfl rfl w16347 w16346
theorem w16350 : W 474 1 1 = true := W_cons 474 3371 1 1 rfl rfl w16349 w16348
theorem w16352 : W 473 1 1 = true := W_cons 473 3361 1 1 rfl rfl w16351 w16350
theorem w16354 : W 472 1 1 = true := W_cons 472 3359 1 1 rfl rfl w16353 w16352
theorem w16356 : W 471 1 1 = true := W_cons 471 3347 1 1 rfl rfl w16355 w16354
theorem w16358 : W 470 1 1 = true := W_cons 470 3343 1 1 rfl rfl w16357 w16356
theorem w16360 : W 469 1 1 = true := W_cons 469 3331 1 1 rfl rfl w16359 w16358
theorem w16362 : W 468 1 1 = true := W_cons 468 3329 1 1 rfl rfl w16361 w16360
theorem w16364 : W 467 1 1 = true := W_cons 467 3323 1 1 rfl rfl w16363 w16362
theorem w16366 : W 466 1 1 = true := W_cons 466 3319 1 1 rfl rfl w16365 w16364
theorem w16368 : W 465 1 1 = true := W_cons 465 3313 1 1 rfl rfl w16367 w16366
theorem w16370 : W 464 1 1 = true := W_cons 464 3307 1 1 rfl rfl w16369 w16368
theorem w16372 : W 463 1 1 = true := W_cons 463 3301 1 1 rfl rfl w16371 w16370
theorem w16374 : W 462 1 1 = true := W_cons 462 3299 1 1 rfl rfl w16373 w16372
theorem w16376 : W 461 1 1 = true := W_cons 461 3271 1 1 rfl rfl w16375 w16374
theorem w16378 : W 460 1 1 = true := W_cons 460 3259 1 1 rfl rfl w16377 w16376
theorem w16380 : W 459 1 1 = true := W_cons 459 3257 1 1 rfl rfl w16379 w16378
theorem w16382 : W 458 1 1 = true := W_cons 458 3253 1 1 rfl rfl w16381 w16380
theorem w16384 : W 457 1 1 = true := W_cons 457 3251 1 1 rfl rfl w16383 w16382
theorem w16386 : W 456 1 1 = true := W_cons 456 3229 1 1 rfl rfl w16385 w16384
theorem w16388 : W 455 1 1 = true := W_cons 455 3221 1 1 rfl rfl w16387 w16386
theorem w16390 : W 454 1 1 = true := W_cons 454 3217 1 1 rfl rfl w16389 w16388
theorem w16392 : W 453 1 1 = true := W_cons 453 3209 1 1 rfl rfl w16391 w16390
theorem w16394 : W 452 1 1 = true := W_cons 452 3203 1 1 rfl rfl w16393 w16392
theorem w16396 : W 451 1 1 = true := W_cons 451 3191 1 1 rfl rfl w16395 w16394
theorem w16398 : W 450 1 1 = true := W_cons 450 3187 1 1 rfl rfl w16397 w16396
theorem w16400 : W 449 1 1 = true := W_cons 449 3181 1 1 rfl rfl w16399 w16398
theorem w16402 : W 448 1 1 = true := W_cons 448 3169 1 1 rfl rfl w16401 w16400
theorem w16404 : W 447 1 1 = true := W_cons 447 3167 1 1 rfl rfl w16403 w16402
theorem w16406 : W 446 1 1 = true := W_cons 446 3163 1 1 rfl rfl w16405 w16404
theorem w16408 : W 445 1 1 = true := W_cons 445 3137 1 1 rfl rfl w16407 w16406
theorem w16410 : W 444 1 1 = true := W_cons 444 3121 1 1 rfl rfl w16409 w16408
theorem w16412 : W 443 1 1 = true := W_cons 443 3119 1 1 rfl rfl w16411 w16410
theorem w16414 : W 442 1 1 = true := W_cons 442 3109 1 1 rfl rfl w16413 w16412
theorem w16416 : W 441 1 1 = true := W_cons 441 3089 1 1 rfl rfl w16415 w16414
theorem w16418 : W 440 1 1 = true := W_cons 440 3083 1 1 rfl rfl w16417 w16416
theorem w16420 : W 439 1 1 = true := W_cons 439 3079 1 1 rfl rfl w16419 w16418
theorem w16422 : W 438 1 1 = true := W_cons 438 3067 1 1 rfl rfl w16421 w16420
theorem w16424 : W 437 1 1 = true := W_cons 437 3061 1 1 rfl rfl w16423 w16422
theorem w16426 : W 436 1 1 = true := W_cons 436 3049 1 1 rfl rfl w16425 w16424
theorem w16428 : W 435 1 1 = true := W_cons 435 3041 1 1 rfl rfl w16427 w16426
theorem w16430 : W 434 1 1 = true := W_cons 434 3037 1 1 rfl rfl w16429 w16428
theorem w16432 : W 433 1 1 = true := W_cons 433 3023 1 1 rfl rfl w16431 w16430
theorem w16434 : W 432 1 1 = true := W_cons 432 3019 1 1 rfl rfl w16433 w16432
theorem w16436 : W 431 1 1 = true := W_cons 431 3011 1 1 rfl rfl w16435 w16434
theorem w16438 : W 430 1 1 = true := W_cons 430 3001 1 1 rfl rfl w16437 w16436
theorem w16440 : W 429 1 1 = true := W_cons 429 2999 1 1 rfl rfl w16439 w16438
theorem w16442 : W 428 1 1 = true := W_cons 428 2971 1 1 rfl rfl w16441 w16440
theorem w16444 : W 427 1 1 = true := W_cons 427 2969 1 1 rfl rfl w16443 w16442
theorem w16446 : W 426 1 1 = true := W_cons 426 2963 1 1 rfl rfl w16445 w16444
theorem w16448 : W 425 1 1 = true := W_cons 425 2957 1 1 rfl rfl w16447 w16446
theorem w16450 : W 424 1 1 = true := W_cons 424 2953 1 1 rfl rfl w16449 w16448
theorem w16452 : W 423 1 1 = true := W_cons 423 2939 1 1 rfl rfl w16451 w16450
theorem w16454 : W 422 1 1 = true := W_cons 422 2927 1 1 rfl rfl w16453 w16452
theorem w16456 : W 421 1 1 = true := W_cons 421 2917 1 1 rfl rfl w16455 w16454
theorem w16458 : W 420 1 1 = true := W_cons 420 2909 1 1 rfl rfl w16457 w16456
theorem w16460 : W 419 1 1 = true := W_cons 419 2903 1 1 rfl rfl w16459 w16458
theorem w16462 : W 418 1 1 = true := W_cons 418 2897 1 1 rfl rfl w16461 w16460
theorem w16464 : W 417 1 1 = true := W_cons 417 2887 1 1 rfl rfl w16463 w16462
theorem w16466 : W 416 1 1 = true := W_cons 416 2879 1 1 rfl rfl w16465 w16464
theorem w16468 : W 415 1 1 = true := W_cons 415 2861 1 1 rfl rfl w16467 w16466
theorem w16470 : W 414 1 1 = true := W_cons 414 2857 1 1 rfl rfl w16469 w16468
theorem w16472 : W 413 1 1 = true := W_cons 413 2851 1 1 rfl rfl w16471 w16470
theorem w16474 : W 412 1 1 = true := W_cons 412 2843 1 1 rfl rfl w16473 w16472
theorem w16476 : W 411 1 1 = true := W_cons 411 2837 1 1 rfl rfl w16475 w16474
theorem w16478 : W 410 1 1 = true := W_cons 410 2833 1 1 rfl rfl w16477 w16476
theorem w16480 : W 409 1 1 = true := W_cons 409 2819 1 1 rfl rfl w16479 w16478
theorem w16482 : W 408 1 1 = true := W_cons 408 2803 1 1 rfl rfl w16481 w16480
theorem w16484 : W 407 1 1 = true := W_cons 407 2801 1 1 rfl rfl w16483 w16482
theorem w16486 : W 406 1 1 = true := W_cons 406 2797 1 1 rfl rfl w16485 w16484
theorem w16488 : W 405 1 1 = true := W_cons 405 2791 1 1 rfl rfl w16487 w16486
theorem w16490 : W 404 1 1 = true := W_cons 404 2789 1 1 rfl rfl w16489 w16488
theorem w16492 : W 403 1 1 = true := W_cons 403 2777 1 1 rfl rfl w16491 w16490
theorem w16494 : W 402 1 1 = true := W_cons 402 2767 1 1 rfl rfl w16493 w16492
theorem w16496 : W 401 1 1 = true := W_cons 401 2753 1 1 rfl rfl w16495 w16494
theorem w16498 : W 400 1 1 = true := W_cons 400 2749 1 1 rfl rfl w16497 w16496
theorem w16500 : W 399 1 1 = true := W_cons 399 2741 1 1 rfl rfl w16499 w16498
theorem w16502 : W 398 1 1 = true := W_cons 398 2731 1 1 rfl rfl w16501 w16500
theorem w16504 : W 397 1 1 = true := W_cons 397 2729 1 1 rfl rfl w16503 w16502
theorem w16506 : W 396 1 1 = true := W_cons 396 2719 1 1 rfl rfl w16505 w16504
theorem w16508 : W 395 1 1 = true := W_cons 395 2713 1 1 rfl rfl w16507 w16506
theorem w16510 : W 394 1 1 = true := W_cons 394 2711 1 1 rfl rfl w16509 w16508
theorem w16512 : W 393 1 1 = true := W_cons 393 2707 1 1 rfl rfl w16511 w16510
theorem w16514 : W 392 1 1 = true := W_cons 392 2699 1 1 rfl rfl w16513 w16512
theorem w16516 : W 391 1 1 = true := W_cons 391 2693 1 1 rfl rfl w16515 w16514
theorem w16518 : W 390 1 1 = true := W_cons 390 2689 1 1 rfl rfl w16517 w16516
theorem w16520 : W 389 1 1 = true := W_cons 389 2687 1 1 rfl rfl w16519 w16518
theorem w16522 : W 388 1 1 = true := W_cons 388 2683 1 1 rfl rfl w16521 w16520
theorem w16524 : W 387 1 1 = true := W_cons 387 2677 1 1 rfl rfl w16523 w16522
theorem w16526 : W 386 1 1 = true := W_cons 386 2671 1 1 rfl rfl w16525 w16524
theorem w16528 : W 385 1 1 = true := W_cons 385 2663 1 1 rfl rfl w16527 w16526
theorem w16530 : W 384 1 1 = true := W_cons 384 2659 1 1 rfl rfl w16529 w16528
theorem w16532 : W 383 1 1 = true := W_cons 383 2657 1 1 rfl rfl w16531 w16530
theorem w16534 : W 382 1 1 = true := W_cons 382 2647 1 1 rfl rfl w16533 w16532
theorem w16536 : W 381 1 1 = true := W_cons 381 2633 1 1 rfl rfl w16535 w16534
theorem w16538 : W 380 1 1 = true := W_cons 380 2621 1 1 rfl rfl w16537 w16536
theorem w16540 : W 379 1 1 = true := W_cons 379 2617 1 1 rfl rfl w16539 w16538
theorem w16542 : W 378 1 1 = true := W_cons 378 2609 1 1 rfl rfl w16541 w16540
theorem w16544 : W 377 1 1 = true := W_cons 377 2593 1 1 rfl rfl w16543 w16542
theorem w16546 : W 376 1 1 = true := W_cons 376 2591 1 1 rfl rfl w16545 w16544
theorem w16548 : W 375 1 1 = true := W_cons 375 2579 1 1 rfl rfl w16547 w16546
theorem w16550 : W 374 1 1 = true := W_cons 374 2557 1 1 rfl rfl w16549 w16548
theorem w16552 : W 373 1 1 = true := W_cons 373 2551 1 1 rfl rfl w16551 w16550
theorem w16554 : W 372 1 1 = true := W_cons 372 2549 1 1 rfl rfl w16553 w16552
theorem w16556 : W 371 1 1 = true := W_cons 371 2543 1 1 rfl rfl w16555 w16554
theorem w16558 : W 370 1 1 = true := W_cons 370 2539 1 1 rfl rfl w16557 w16556
theorem w16560 : W 369 1 1 = true := W_cons 369 2531 1 1 rfl rfl w16559 w16558
theorem w16562 : W 368 1 1 = true := W_cons 368 2521 1 1 rfl rfl w16561 w16560
theorem w16564 : W 367 1 1 = true := W_cons 367 2503 1 1 rfl rfl w16563 w16562
theorem w16566 : W 366 1 1 = true := W_cons 366 2477 1 1 rfl rfl w16565 w16564
theorem w16568 : W 365 1 1 = true := W_cons 365 2473 1 1 rfl rfl w16567 w16566
theorem w16570 : W 364 1 1 = true := W_cons 364 2467 1 1 rfl rfl w16569 w16568
theorem w16572 : W 363 1 1 = true := W_cons 363 2459 1 1 rfl rfl w16571 w16570
theorem w16574 : W 362 1 1 = true := W_cons 362 2447 1 1 rfl rfl w16573 w16572
theorem w16576 : W 361 1 1 = true := W_cons 361 2441 1 1 rfl rfl w16575 w16574
theorem w16578 : W 360 1 1 = true := W_cons 360 2437 1 1 rfl rfl w16577 w16576
theorem w16580 : W 359 1 1 = true := W_cons 359 2423 1 1 rfl rfl w16579 w16578
theorem w16582 : W 358 1 1 = true := W_cons 358 2417 1 1 rfl rfl w16581 w16580
theorem w16584 : W 357 1 1 = true := W_cons 357 2411 1 1 rfl rfl w16583 w16582
theorem w16586 : W 356 1 1 = true := W_cons 356 2399 1 1 rfl rfl w16585 w16584
theorem w16588 : W 355 1 1 = true := W_cons 355 2393 1 1 rfl rfl w16587 w16586
theorem w16590 : W 354 1 1 = true := W_cons 354 2389 1 1 rfl rfl w16589 w16588
theorem w16592 : W 353 1 1 = true := W_cons 353 2383 1 1 rfl rfl w16591 w16590
theorem w16594 : W 352 1 1 = true := W_cons 352 2381 1 1 rfl rfl w16593 w16592
theorem w16596 : W 351 1 1 = true := W_cons 351 2377 1 1 rfl rfl w16595 w16594
theorem w16598 : W 350 1 1 = true := W_cons 350 2371 1 1 rfl rfl w16597 w16596
theorem w16600 : W 349 1 1 = true := W_cons 349 2357 1 1 rfl rfl w16599 w16598
theorem w16602 : W 348 1 1 = true := W_cons 348 2351 1 1 rfl rfl w16601 w16600
theorem w16604 : W 347 1 1 = true := W_cons 347 2347 1 1 rfl rfl w16603 w16602
theorem w16606 : W 346 1 1 = true := W_cons 346 2341 1 1 rfl rfl w16605 w16604
theorem w16608 : W 345 1 1 = true := W_cons 345 2339 1 1 rfl rfl w16607 w16606
theorem w16610 : W 344 1 1 = true := W_cons 344 2333 1 1 rfl rfl w16609 w16608
theorem w16612 : W 343 1 1 = true := W_cons 343 2311 1 1 rfl rfl w16611 w16610
theorem w16614 : W 342 1 1 = true := W_cons 342 2309 1 1 rfl rfl w16613 w16612
theorem w16616 : W 341 1 1 = true := W_cons 341 2297 1 1 rfl rfl w16615 w16614
theorem w16618 : W 340 1 1 = true := W_cons 340 2293 1 1 rfl rfl w16617 w16616
theorem w16620 : W 339 1 1 = true := W_cons 339 2287 1 1 rfl rfl w16619 w16618
theorem w16622 : W 338 1 1 = true := W_cons 338 2281 1 1 rfl rfl w16621 w16620
theorem w16624 : W 337 1 1 = true := W_cons 337 2273 1 1 rfl rfl w16623 w16622
theorem w16626 : W 336 1 1 = true := W_cons 336 2269 1 1 rfl rfl w16625 w16624
theorem w16628 : W 335 1 1 = true := W_cons 335 2267 1 1 rfl rfl w16627 w16626
theorem w16630 : W 334 1 1 = true := W_cons 334 2251 1 1 rfl rfl w16629 w16628
theorem w16632 : W 333 1 1 = true := W_cons 333 2243 1 1 rfl rfl w16631 w16630
theorem w16634 : W 332 1 1 = true := W_cons 332 2239 1 1 rfl rfl w16633 w16632
theorem w16636 : W 331 1 1 = true := W_cons 331 2237 1 1 rfl rfl w16635 w16634
theorem w16638 : W 330 1 1 = true := W_cons 330 2221 1 1 rfl rfl w16637 w16636
theorem w16640 : W 329 1 1 = true := W_cons 329 2213 1 1 rfl rfl w16639 w16638
theorem w16642 : W 328 1 1 = true := W_cons 328 2207 1 1 rfl rfl w16641 w16640
theorem w16644 : W 327 1 1 = true := W_cons 327 2203 1 1 rfl rfl w16643 w16642
theorem w16646 : W 326 1 1 = true := W_cons 326 2179 1 1 rfl rfl w16645 w16644
theorem w16648 : W 325 1 1 = true := W_cons 325 2161 1 1 rfl rfl w16647 w16646
theorem w16650 : W 324 1 1 = true := W_cons 324 2153 1 1 rfl rfl w16649 w16648
theorem w16652 : W 323 1 1 = true := W_cons 323 2143 1 1 rfl rfl w16651 w16650
theorem w16654 : W 322 1 1 = true := W_cons 322 2141 1 1 rfl rfl w16653 w16652
theorem w16656 : W 321 1 1 = true := W_cons 321 2137 1 1 rfl rfl w16655 w16654
theorem w16658 : W 320 1 1 = true := W_cons 320 2131 1 1 rfl rfl w16657 w16656
theorem w16660 : W 319 1 1 = true := W_cons 319 2129 1 1 rfl rfl w16659 w16658
theorem w16662 : W 318 1 1 = true := W_cons 318 2113 1 1 rfl rfl w16661 w16660
theorem w16664 : W 317 1 1 = true := W_cons 317 2111 1 1 rfl rfl w16663 w16662
theorem w16666 : W 316 1 1 = true := W_cons 316 2099 1 1 rfl rfl w16665 w16664
theorem w16668 : W 315 1 1 = true := W_cons 315 2089 1 1 rfl rfl w16667 w16666
theorem w16670 : W 314 1 1 = true := W_cons 314 2087 1 1 rfl rfl w16669 w16668
theorem w16672 : W 313 1 1 = true := W_cons 313 2083 1 1 rfl rfl w16671 w16670
theorem w16674 : W 312 1 1 = true := W_cons 312 2081 1 1 rfl rfl w16673 w16672
theorem w16676 : W 311 1 1 = true := W_cons 311 2069 1 1 rfl rfl w16675 w16674
theorem w16678 : W 310 1 1 = true := W_cons 310 2063 1 1 rfl rfl w16677 w16676
theorem w16680 : W 309 1 1 = true := W_cons 309 2053 1 1 rfl rfl w16679 w16678
theorem w16682 : W 308 1 1 = true := W_cons 308 2039 1 1 rfl rfl w16681 w16680
theorem w16684 : W 307 1 1 = true := W_cons 307 2029 1 1 rfl rfl w16683 w16682
theorem w16686 : W 306 1 1 = true := W_cons 306 2027 1 1 rfl rfl w16685 w16684
theorem w16688 : W 305 1 1 = true := W_cons 305 2017 1 1 rfl rfl w16687 w16686
theorem w16690 : W 304 1 1 = true := W_cons 304 2011 1 1 rfl rfl w16689 w16688
theorem w16692 : W 303 1 1 = true := W_cons 303 2003 1 1 rfl rfl w16691 w16690
theorem w16694 : W 302 1 1 = true := W_cons 302 1999 1 1 rfl rfl w16693 w16692
theorem w16696 : W 301 1 1 = true := W_cons 301 1997 1 1 rfl rfl w16695 w16694
theorem w16698 : W 300 1 1 = true := W_cons 300 1993 1 1 rfl rfl w16697 w16696
theorem w16700 : W 299 1 1 = true := W_cons 299 1987 1 1 rfl rfl w16699 w16698
theorem w16702 : W 298 1 1 = true := W_cons 298 1979 1 1 rfl rfl w16701 w16700
theorem w16704 : W 297 1 1 = true := W_cons 297 1973 1 1 rfl rfl w16703 w16702
theorem w16706 : W 296 1 1 = true := W_cons 296 1951 1 1 rfl rfl w16705 w16704
theorem w16708 : W 295 1 1 = true := W_cons 295 1949 1 1 rfl rfl w16707 w16706
theorem w16710 : W 294 1 1 = true := W_cons 294 1933 1 1 rfl rfl w16709 w16708
theorem w16712 : W 293 1 1 = true := W_cons 293 1931 1 1 rfl rfl w16711 w16710
theorem w16714 : W 292 1 1 = true := W_cons 292 1913 1 1 rfl rfl w16713 w16712
theorem w16716 : W 291 1 1 = true := W_cons 291 1907 1 1 rfl rfl w16715 w16714
theorem w16718 : W 290 1 1 = true := W_cons 290 1901 1 1 rfl rfl w16717 w16716
theorem w16720 : W 289 1 1 = true := W_cons 289 1889 1 1 rfl rfl w16719 w16718
theorem w16722 : W 288 1 1 = true := W_cons 288 1879 1 1 rfl rfl w16721 w16720
theorem w16724 : W 287 1 1 = true := W_cons 287 1877 1 1 rfl rfl w16723 w16722
theorem w16726 : W 286 1 1 = true := W_cons 286 1873 1 1 rfl rfl w16725 w16724
theorem w16728 : W 285 1 1 = true := W_cons 285 1871 1 1 rfl rfl w16727 w16726
theorem w16730 : W 284 1 1 = true := W_cons 284 1867 1 1 rfl rfl w16729 w16728
theorem w16732 : W 283 1 1 = true := W_cons 283 1861 1 1 rfl rfl w16731 w16730
theorem w16734 : W 282 1 1 = true := W_cons 282 1847 1 1 rfl rfl w16733 w16732
theorem w16736 : W 281 1 1 = true := W_cons 281 1831 1 1 rfl rfl w16735 w16734
theorem w16738 : W 280 1 1 = true := W_cons 280 1823 1 1 rfl rfl w16737 w16736
theorem w16740 : W 279 1 1 = true := W_cons 279 1811 1 1 rfl rfl w16739 w16738
theorem w16742 : W 278 1 1 = true := W_cons 278 1801 1 1 rfl rfl w16741 w16740
theorem w16744 : W 277 1 1 = true := W_cons 277 1789 1 1 rfl rfl w16743 w16742
theorem w16746 : W 276 1 1 = true := W_cons 276 1787 1 1 rfl rfl w16745 w16744
theorem w16748 : W 275 1 1 = true := W_cons 275 1783 1 1 rfl rfl w16747 w16746
theorem w16750 : W 274 1 1 = true := W_cons 274 1777 1 1 rfl rfl w16749 w16748
theorem w16752 : W 273 1 1 = true := W_cons 273 1759 1 1 rfl rfl w16751 w16750
theorem w16754 : W 272 1 1 = true := W_cons 272 1753 1 1 rfl rfl w16753 w16752
theorem w16756 : W 271 1 1 = true := W_cons 271 1747 1 1 rfl rfl w16755 w16754
theorem w16758 : W 270 1 1 = true := W_cons 270 1741 1 1 rfl rfl w16757 w16756
theorem w16760 : W 269 1 1 = true := W_cons 269 1733 1 1 rfl rfl w16759 w16758
theorem w16762 : W 268 1 1 = true := W_cons 268 1723 1 1 rfl rfl w16761 w16760
theorem w16764 : W 267 1 1 = true := W_cons 267 1721 1 1 rfl rfl w16763 w16762
theorem w16766 : W 266 1 1 = true := W_cons 266 1709 1 1 rfl rfl w16765 w16764
theorem w16768 : W 265 1 1 = true := W_cons 265 1699 1 1 rfl rfl w16767 w16766
theorem w16770 : W 264 1 1 = true := W_cons 264 1697 1 1 rfl rfl w16769 w16768
theorem w16772 : W 263 1 1 = true := W_cons 263 1693 1 1 rfl rfl w16771 w16770
theorem w16774 : W 262 1 1 = true := W_cons 262 1669 1 1 rfl rfl w16773 w16772
theorem w16776 : W 261 1 1 = true := W_cons 261 1667 1 1 rfl rfl w16775 w16774
theorem w16778 : W 260 1 1 = true := W_cons 260 1663 1 1 rfl rfl w16777 w16776
theorem w16780 : W 259 1 1 = true := W_cons 259 1657 1 1 rfl rfl w16779 w16778
theorem w16782 : W 258 1 1 = true := W_cons 258 1637 1 1 rfl rfl w16781 w16780
theorem w16784 : W 257 1 1 = true := W_cons 257 1627 1 1 rfl rfl w16783 w16782
theorem w16786 : W 256 1 1 = true := W_cons 256 1621 1 1 rfl rfl w16785 w16784
theorem w16788 : W 255 1 1 = true := W_cons 255 1619 1 1 rfl rfl w16787 w16786
theorem w16790 : W 254 1 1 = true := W_cons 254 1613 1 1 rfl rfl w16789 w16788
theorem w16792 : W 253 1 1 = true := W_cons 253 1609 1 1 rfl rfl w16791 w16790
theorem w16794 : W 252 1 1 = true := W_cons 252 1607 1 1 rfl rfl w16793 w16792
theorem w16796 : W 251 1 1 = true := W_cons 251 1601 1 1 rfl rfl w16795 w16794
theorem w16798 : W 250 1 1 = true := W_cons 250 1597 1 1 rfl rfl w16797 w16796
theorem w16800 : W 249 1 1 = true := W_cons 249 1583 1 1 rfl rfl w16799 w16798
theorem w16802 : W 248 1 1 = true := W_cons 248 1579 1 1 rfl rfl w16801 w16800
theorem w16804 : W 247 1 1 = true := W_cons 247 1571 1 1 rfl rfl w16803 w16802
theorem w16806 : W 246 1 1 = true := W_cons 246 1567 1 1 rfl rfl w16805 w16804
theorem w16808 : W 245 1 1 = true := W_cons 245 1559 1 1 rfl rfl w16807 w16806
theorem w16810 : W 244 1 1 = true := W_cons 244 1553 1 1 rfl rfl w16809 w16808
theorem w16812 : W 243 1 1 = true := W_cons 243 1549 1 1 rfl rfl w16811 w16810
theorem w16814 : W 242 1 1 = true := W_cons 242 1543 1 1 rfl rfl w16813 w16812
theorem w16816 : W 241 1 1 = true := W_cons 241 1531 1 1 rfl rfl w16815 w16814
theorem w16818 : W 240 1 1 = true := W_cons 240 1523 1 1 rfl rfl w16817 w16816
theorem w16820 : W 239 1 1 = true := W_cons 239 1511 1 1 rfl rfl w16819 w16818
theorem w16822 : W 238 1 1 = true := W_cons 238 1499 1 1 rfl rfl w16821 w16820
theorem w16824 : W 237 1 1 = true := W_cons 237 1493 1 1 rfl rfl w16823 w16822
theorem w16826 : W 236 1 1 = true := W_cons 236 1489 1 1 rfl rfl w16825 w16824
theorem w16828 : W 235 1 1 = true := W_cons 235 1487 1 1 rfl rfl w16827 w16826
theorem w16830 : W 234 1 1 = true := W_cons 234 1483 1 1 rfl rfl w16829 w16828
theorem w16832 : W 233 1 1 = true := W_cons 233 1481 1 1 rfl rfl w16831 w16830
theorem w16834 : W 232 1 1 = true := W_cons 232 1471 1 1 rfl rfl w16833 w16832
theorem w16836 : W 231 1 1 = true := W_cons 231 1459 1 1 rfl rfl w16835 w16834
theorem w16838 : W 230 1 1 = true := W_cons 230 1453 1 1 rfl rfl w16837 w16836
theorem w16840 : W 229 1 1 = true := W_cons 229 1451 1 1 rfl rfl w16839 w16838
theorem w16842 : W 228 1 1 = true := W_cons 228 1447 1 1 rfl rfl w16841 w16840
theorem w16844 : W 227 1 1 = true := W_cons 227 1439 1 1 rfl rfl w16843 w16842
theorem w16846 : W 226 1 1 = true := W_cons 226 1433 1 1 rfl rfl w16845 w16844
theorem w16848 : W 225 1 1 = true := W_cons 225 1429 1 1 rfl rfl w16847 w16846
theorem w16850 : W 224 1 1 = true := W_cons 224 1427 1 1 rfl rfl w16849 w16848
theorem w16852 : W 223 1 1 = true := W_cons 223 1423 1 1 rfl rfl w16851 w16850
theorem w16854 : W 222 1 1 = true := W_cons 222 1409 1 1 rfl rfl w16853 w16852
theorem w16856 : W 221 1 1 = true := W_cons 221 1399 1 1 rfl rfl w16855 w16854
theorem w16858 : W 220 1 1 = true := W_cons 220 1381 1 1 rfl rfl w16857 w16856
theorem w16860 : W 219 1 1 = true := W_cons 219 1373 1 1 rfl rfl w16859 w16858
theorem w16862 : W 218 1 1 = true := W_cons 218 1367 1 1 rfl rfl w16861 w16860
theorem w16864 : W 217 1 1 = true := W_cons 217 1361 1 1 rfl rfl w16863 w16862
theorem w16866 : W 216 1 1 = true := W_cons 216 1327 1 1 rfl rfl w16865 w16864
theorem w16868 : W 215 1 1 = true := W_cons 215 1321 1 1 rfl rfl w16867 w16866
theorem w16870 : W 214 1 1 = true := W_cons 214 1319 1 1 rfl rfl w16869 w16868
theorem w16872 : W 213 1 1 = true := W_cons 213 1307 1 1 rfl rfl w16871 w16870
theorem w16874 : W 212 1 1 = true := W_cons 212 1303 1 1 rfl rfl w16873 w16872
theorem w16876 : W 211 1 1 = true := W_cons 211 1301 1 1 rfl rfl w16875 w16874
theorem w16878 : W 210 1 1 = true := W_cons 210 1297 1 1 rfl rfl w16877 w16876
theorem w16880 : W 209 1 1 = true := W_cons 209 1291 1 1 rfl rfl w16879 w16878
theorem w16882 : W 208 1 1 = true := W_cons 208 1289 1 1 rfl rfl w16881 w16880
theorem w16884 : W 207 1 1 = true := W_cons 207 1283 1 1 rfl rfl w16883 w16882
theorem w16886 : W 206 1 1 = true := W_cons 206 1279 1 1 rfl rfl w16885 w16884
theorem w16888 : W 205 1 1 = true := W_cons 205 1277 1 1 rfl rfl w16887 w16886
theorem w16890 : W 204 1 1 = true := W_cons 204 1259 1 1 rfl rfl w16889 w16888
theorem w16892 : W 203 1 1 = true := W_cons 203 1249 1 1 rfl rfl w16891 w16890
theorem w16894 : W 202 1 1 = true := W_cons 202 1237 1 1 rfl rfl w16893 w16892
theorem w16896 : W 201 1 1 = true := W_cons 201 1231 1 1 rfl rfl w16895 w16894
theorem w16898 : W 200 1 1 = true := W_cons 200 1229 1 1 rfl rfl w16897 w16896
theorem w16900 : W 199 1 1 = true := W_cons 199 1223 1 1 rfl rfl w16899 w16898
theorem w16902 : W 198 1 1 = true := W_cons 198 1217 1 1 rfl rfl w16901 w16900
theorem w16904 : W 197 1 1 = true := W_cons 197 1213 1 1 rfl rfl w16903 w16902
theorem w16906 : W 196 1 1 = true := W_cons 196 1201 1 1 rfl rfl w16905 w16904
theorem w16908 : W 195 1 1 = true := W_cons 195 1193 1 1 rfl rfl w16907 w16906
theorem w16910 : W 194 1 1 = true := W_cons 194 1187 1 1 rfl rfl w16909 w16908
theorem w16912 : W 193 1 1 = true := W_cons 193 1181 1 1 rfl rfl w16911 w16910
theorem w16914 : W 192 1 1 = true := W_cons 192 1171 1 1 rfl rfl w16913 w16912
theorem w16916 : W 191 1 1 = true := W_cons 191 1163 1 1 rfl rfl w16915 w16914
theorem w16918 : W 190 1 1 = true := W_cons 190 1153 1 1 rfl rfl w16917 w16916
theorem w16920 : W 189 1 1 = true := W_cons 189 1151 1 1 rfl rfl w16919 w16918
theorem w16922 : W 188 1 1 = true := W_cons 188 1129 1 1 rfl rfl w16921 w16920
theorem w16924 : W 187 1 1 = true := W_cons 187 1123 1 1 rfl rfl w16923 w16922
theorem w16926 : W 186 1 1 = true := W_cons 186 1117 1 1 rfl rfl w16925 w16924
theorem w16928 : W 185 1 1 = true := W_cons 185 1109 1 1 rfl rfl w16927 w16926
theorem w16930 : W 184 1 1 = true := W_cons 184 1103 1 1 rfl rfl w16929 w16928
theorem w16932 : W 183 1 1 = true := W_cons 183 1097 1 1 rfl rfl w16931 w16930
theorem w16934 : W 182 1 1 = true := W_cons 182 1093 1 1 rfl rfl w16933 w16932
theorem w16936 : W 181 1 1 = true := W_cons 181 1091 1 1 rfl rfl w16935 w16934
theorem w16938 : W 180 1 1 = true := W_cons 180 1087 1 1 rfl rfl w16937 w16936
theorem w16940 : W 179 1 1 = true := W_cons 179 1069 1 1 rfl rfl w16939 w16938
theorem w16942 : W 178 1 1 = true := W_cons 178 1063 1 1 rfl rfl w16941 w16940
theorem w16944 : W 177 1 1 = true := W_cons 177 1061 1 1 rfl rfl w16943 w16942
theorem w16946 : W 176 1 1 = true := W_cons 176 1051 1 1 rfl rfl w16945 w16944
theorem w16948 : W 175 1 1 = true := W_cons 175 1049 1 1 rfl rfl w16947 w16946
theorem w16950 : W 174 1 1 = true := W_cons 174 1039 1 1 rfl rfl w16949 w16948
theorem w16952 : W 173 1 1 = true := W_cons 173 1033 1 1 rfl rfl w16951 w16950
theorem w16954 : W 172 1 1 = true := W_cons 172 1031 1 1 rfl rfl w16953 w16952
theorem w16956 : W 171 1 1 = true := W_cons 171 1021 1 1 rfl rfl w16955 w16954
theorem w16958 : W 170 1 1 = true := W_cons 170 1019 1 1 rfl rfl w16957 w16956
theorem w16960 : W 169 1 1 = true := W_cons 169 1013 1 1 rfl rfl w16959 w16958
theorem w16962 : W 168 1 1 = true := W_cons 168 1009 1 1 rfl rfl w16961 w16960
theorem w16964 : W 167 1 1 = true := W_cons 167 997 1 1 rfl rfl w16963 w16962
theorem w16966 : W 166 1 1 = true := W_cons 166 991 1 1 rfl rfl w16965 w16964
theorem w16968 : W 165 1 1 = true := W_cons 165 983 1 1 rfl rfl w16967 w16966
theorem w16970 : W 164 1 1 = true := W_cons 164 977 1 1 rfl rfl w16969 w16968
theorem w16972 : W 163 1 1 = true := W_cons 163 971 1 1 rfl rfl w16971 w16970
theorem w16974 : W 162 1 1 = true := W_cons 162 967 1 1 rfl rfl w16973 w16972
theorem w16976 : W 161 1 1 = true := W_cons 161 953 1 1 rfl rfl w16975 w16974
theorem w16978 : W 160 1 1 = true := W_cons 160 947 1 1 rfl rfl w16977 w16976
theorem w16980 : W 159 1 1 = true := W_cons 159 941 1 1 rfl rfl w16979 w16978
theorem w16982 : W 158 1 1 = true := W_cons 158 937 1 1 rfl rfl w16981 w16980
theorem w16984 : W 157 1 1 = true := W_cons 157 929 1 1 rfl rfl w16983 w16982
theorem w16986 : W 156 1 1 = true := W_cons 156 919 1 1 rfl rfl w16985 w16984
theorem w16988 : W 155 1 1 = true := W_cons 155 911 1 1 rfl rfl w16987 w16986
theorem w16990 : W 154 1 1 = true := W_cons 154 907 1 1 rfl rfl w16989 w16988
theorem w16992 : W 153 1 1 = true := W_cons 153 887 1 1 rfl rfl w16991 w16990
theorem w16994 : W 152 1 1 = true := W_cons 152 883 1 1 rfl rfl w16993 w16992
theorem w16996 : W 151 1 1 = true := W_cons 151 881 1 1 rfl rfl w16995 w16994
theorem w16998 : W 150 1 1 = true := W_cons 150 877 1 1 rfl rfl w16997 w16996
theorem w17000 : W 149 1 1 = true := W_cons 149 863 1 1 rfl rfl w16999 w16998
theorem w17002 : W 148 1 1 = true := W_cons 148 859 1 1 rfl rfl w17001 w17000
theorem w17004 : W 147 1 1 = true := W_cons 147 857 1 1 rfl rfl w17003 w17002
theorem w17006 : W 146 1 1 = true := W_cons 146 853 1 1 rfl rfl w17005 w17004
theorem w17008 : W 145 1 1 = true := W_cons 145 839 1 1 rfl rfl w17007 w17006
theorem w17010 : W 144 1 1 = true := W_cons 144 829 1 1 rfl rfl w17009 w17008
theorem w17012 : W 143 1 1 = true := W_cons 143 827 1 1 rfl rfl w17011 w17010
theorem w17014 : W 142 1 1 = true := W_cons 142 823 1 1 rfl rfl w17013 w17012
theorem w17016 : W 141 1 1 = true := W_cons 141 821 1 1 rfl rfl w17015 w17014
theorem w17018 : W 140 1 1 = true := W_cons 140 811 1 1 rfl rfl w17017 w17016
theorem w17020 : W 139 1 1 = true := W_cons 139 809 1 1 rfl rfl w17019 w17018
theorem w17022 : W 138 1 1 = true := W_cons 138 797 1 1 rfl rfl w17021 w17020
theorem w17024 : W 137 1 1 = true := W_cons 137 787 1 1 rfl rfl w17023 w17022
theorem w17026 : W 136 1 1 = true := W_cons 136 773 1 1 rfl rfl w17025 w17024
theorem w17028 : W 135 1 1 = true := W_cons 135 769 1 1 rfl rfl w17027 w17026
theorem w17030 : W 134 1 1 = true := W_cons 134 761 1 1 rfl rfl w17029 w17028
theorem w17032 : W 133 1 1 = true := W_cons 133 757 1 1 rfl rfl w17031 w17030
theorem w17034 : W 132 1 1 = true := W_cons 132 751 1 1 rfl rfl w17033 w17032
theorem w17036 : W 131 1 1 = true := W_cons 131 743 1 1 rfl rfl w17035 w17034
theorem w17038 : W 130 1 1 = true := W_cons 130 739 1 1 rfl rfl w17037 w17036
theorem w17040 : W 129 1 1 = true := W_cons 129 733 1 1 rfl rfl w17039 w17038
theorem w17042 : W 128 1 1 = true := W_cons 128 727 1 1 rfl rfl w17041 w17040
theorem w17044 : W 127 1 1 = true := W_cons 127 719 1 1 rfl rfl w17043 w17042
theorem w17046 : W 126 1 1 = true := W_cons 126 709 1 1 rfl rfl w17045 w17044
theorem w17048 : W 125 1 1 = true := W_cons 125 701 1 1 rfl rfl w17047 w17046
theorem w17050 : W 124 1 1 = true := W_cons 124 691 1 1 rfl rfl w17049 w17048
theorem w17052 : W 123 1 1 = true := W_cons 123 683 1 1 rfl rfl w17051 w17050
theorem w17054 : W 122 1 1 = true := W_cons 122 677 1 1 rfl rfl w17053 w17052
theorem w17056 : W 121 1 1 = true := W_cons 121 673 1 1 rfl rfl w17055 w17054
theorem w17058 : W 120 1 1 = true := W_cons 120 661 1 1 rfl rfl w17057 w17056
theorem w17060 : W 119 1 1 = true := W_cons 119 659 1 1 rfl rfl w17059 w17058
theorem w17062 : W 118 1 1 = true := W_cons 118 653 1 1 rfl rfl w17061 w17060
theorem w17064 : W 117 1 1 = true := W_cons 117 647 1 1 rfl rfl w17063 w17062
theorem w17066 : W 116 1 1 = true := W_cons 116 643 1 1 rfl rfl w17065 w17064
theorem w17068 : W 115 1 1 = true := W_cons 115 641 1 1 rfl rfl w17067 w17066
theorem w17070 : W 114 1 1 = true := W_cons 114 631 1 1 rfl rfl w17069 w17068
theorem w17072 : W 113 1 1 = true := W_cons 113 619 1 1 rfl rfl w17071 w17070
theorem w17074 : W 112 1 1 = true := W_cons 112 617 1 1 rfl rfl w17073 w17072
theorem w17076 : W 111 1 1 = true := W_cons 111 613 1 1 rfl rfl w17075 w17074
theorem w17078 : W 110 1 1 = true := W_cons 110 607 1 1 rfl rfl w17077 w17076
theorem w17080 : W 109 1 1 = true := W_cons 109 601 1 1 rfl rfl w17079 w17078
theorem w17082 : W 108 1 1 = true := W_cons 108 599 1 1 rfl rfl w17081 w17080
theorem w17084 : W 107 1 1 = true := W_cons 107 593 1 1 rfl rfl w17083 w17082
theorem w17086 : W 106 1 1 = true := W_cons 106 587 1 1 rfl rfl w17085 w17084
theorem w17088 : W 105 1 1 = true := W_cons 105 577 1 1 rfl rfl w17087 w17086
theorem w17090 : W 104 1 1 = true := W_cons 104 571 1 1 rfl rfl w17089 w17088
theorem w17092 : W 103 1 1 = true := W_cons 103 569 1 1 rfl rfl w17091 w17090
theorem w17094 : W 102 1 1 = true := W_cons 102 563 1 1 rfl rfl w17093 w17092
theorem w17096 : W 101 1 1 = true := W_cons 101 557 1 1 rfl rfl w17095 w17094
theorem w17098 : W 100 1 1 = true := W_cons 100 547 1 1 rfl rfl w17097 w17096
theorem w17100 : W 99 1 1 = true := W_cons 99 541 1 1 rfl rfl w17099 w17098
theorem w17102 : W 98 1 1 = true := W_cons 98 523 1 1 rfl rfl w17101 w17100
theorem w17104 : W 97 1 1 = true := W_cons 97 521 1 1 rfl rfl w17103 w17102
theorem w17106 : W 96 1 1 = true := W_cons 96 509 1 1 rfl rfl w17105 w17104
theorem w17108 : W 95 1 1 = true := W_cons 95 503 1 1 rfl rfl w17107 w17106
theorem w17110 : W 94 1 1 = true := W_cons 94 499 1 1 rfl rfl w17109 w17108
theorem w17112 : W 93 1 1 = true := W_cons 93 491 1 1 rfl rfl w17111 w17110
theorem w17114 : W 92 1 1 = true := W_cons 92 487 1 1 rfl rfl w17113 w17112
theorem w17116 : W 91 1 1 = true := W_cons 91 479 1 1 rfl rfl w17115 w17114
theorem w17118 : W 90 1 1 = true := W_cons 90 467 1 1 rfl rfl w17117 w17116
theorem w17120 : W 89 1 1 = true := W_cons 89 463 1 1 rfl rfl w17119 w17118
theorem w17122 : W 88 1 1 = true := W_cons 88 461 1 1 rfl rfl w17121 w17120
theorem w17124 : W 87 1 1 = true := W_cons 87 457 1 1 rfl rfl w17123 w17122
theorem w17126 : W 86 1 1 = true := W_cons 86 449 1 1 rfl rfl w17125 w17124
theorem w17128 : W 85 1 1 = true := W_cons 85 443 1 1 rfl rfl w17127 w17126
theorem w17130 : W 84 1 1 = true := W_cons 84 439 1 1 rfl rfl w17129 w17128
theorem w17132 : W 83 1 1 = true := W_cons 83 433 1 1 rfl rfl w17131 w17130
theorem w17134 : W 82 1 1 = true := W_cons 82 431 1 1 rfl rfl w17133 w17132
theorem w17136 : W 81 1 1 = true := W_cons 81 421 1 1 rfl rfl w17135 w17134
theorem w17138 : W 80 1 1 = true := W_cons 80 419 1 1 rfl rfl w17137 w17136
theorem w17140 : W 79 1 1 = true := W_cons 79 409 1 1 rfl rfl w17139 w17138
theorem w17142 : W 78 1 1 = true := W_cons 78 401 1 1 rfl rfl w17141 w17140
theorem w17144 : W 77 1 1 = true := W_cons 77 397 1 1 rfl rfl w17143 w17142
theorem w17146 : W 76 1 1 = true := W_cons 76 389 1 1 rfl rfl w17145 w17144
theorem w17148 : W 75 1 1 = true := W_cons 75 383 1 1 rfl rfl w17147 w17146
theorem w17150 : W 74 1 1 = true := W_cons 74 379 1 1 rfl rfl w17149 w17148
theorem w17152 : W 73 1 1 = true := W_cons 73 373 1 1 rfl rfl w17151 w17150
theorem w17154 : W 72 1 1 = true := W_cons 72 367 1 1 rfl rfl w17153 w17152
theorem w17156 : W 71 1 1 = true := W_cons 71 359 1 1 rfl rfl w17155 w17154
theorem w17158 : W 70 1 1 = true := W_cons 70 353 1 1 rfl rfl w17157 w17156
theorem w17160 : W 69 1 1 = true := W_cons 69 349 1 1 rfl rfl w17159 w17158
theorem w17162 : W 68 1 1 = true := W_cons 68 347 1 1 rfl rfl w17161 w17160
theorem w17164 : W 67 1 1 = true := W_cons 67 337 1 1 rfl rfl w17163 w17162
theorem w17166 : W 66 1 1 = true := W_cons 66 331 1 1 rfl rfl w17165 w17164
theorem w17168 : W 65 1 1 = true := W_cons 65 317 1 1 rfl rfl w17167 w17166
theorem w17170 : W 64 1 1 = true := W_cons 64 313 1 1 rfl rfl w17169 w17168
theorem w17172 : W 63 1 1 = true := W_cons 63 311 1 1 rfl rfl w17171 w17170
theorem w17174 : W 62 1 1 = true := W_cons 62 307 1 1 rfl rfl w17173 w17172
theorem w17176 : W 61 1 1 = true := W_cons 61 293 1 1 rfl rfl w17175 w17174
theorem w17178 : W 60 1 1 = true := W_cons 60 283 1 1 rfl rfl w17177 w17176
theorem w17180 : W 59 1 1 = true := W_cons 59 281 1 1 rfl rfl w17179 w17178
theorem w17182 : W 58 1 1 = true := W_cons 58 277 1 1 rfl rfl w17181 w17180
theorem w17184 : W 57 1 1 = true := W_cons 57 271 1 1 rfl rfl w17183 w17182
theorem w17186 : W 56 1 1 = true := W_cons 56 269 1 1 rfl rfl w17185 w17184
theorem w17188 : W 55 1 1 = true := W_cons 55 263 1 1 rfl rfl w17187 w17186
theorem w17190 : W 54 1 1 = true := W_cons 54 257 1 1 rfl rfl w17189 w17188
theorem w17192 : W 53 1 1 = true := W_cons 53 251 1 1 rfl rfl w17191 w17190
theorem w17194 : W 52 1 1 = true := W_cons 52 241 1 1 rfl rfl w17193 w17192
theorem w17196 : W 51 1 1 = true := W_cons 51 239 1 1 rfl rfl w17195 w17194
theorem w17198 : W 50 1 1 = true := W_cons 50 233 1 1 rfl rfl w17197 w17196
theorem w17200 : W 49 1 1 = true := W_cons 49 229 1 1 rfl rfl w17199 w17198
theorem w17202 : W 48 1 1 = true := W_cons 48 227 1 1 rfl rfl w17201 w17200
theorem w17204 : W 47 1 1 = true := W_cons 47 223 1 1 rfl rfl w17203 w17202
theorem w17206 : W 46 1 1 = true := W_cons 46 211 1 1 rfl rfl w17205 w17204
theorem w17208 : W 45 1 1 = true := W_cons 45 199 1 1 rfl rfl w17207 w17206
theorem w17210 : W 44 1 1 = true := W_cons 44 197 1 1 rfl rfl w17209 w17208
theorem w17212 : W 43 1 1 = true := W_cons 43 193 1 1 rfl rfl w17211 w17210
theorem w17214 : W 42 1 1 = true := W_cons 42 191 1 1 rfl rfl w17213 w17212
theorem w17216 : W 41 1 1 = true := W_cons 41 181 1 1 rfl rfl w17215 w17214
theorem w17218 : W 40 1 1 = true := W_cons 40 179 1 1 rfl rfl w17217 w17216
theorem w17220 : W 39 1 1 = true := W_cons 39 173 1 1 rfl rfl w17219 w17218
theorem w17222 : W 38 1 1 = true := W_cons 38 167 1 1 rfl rfl w17221 w17220
theorem w17224 : W 37 1 1 = true := W_cons 37 163 1 1 rfl rfl w17223 w17222
theorem w17226 : W 36 1 1 = true := W_cons 36 157 1 1 rfl rfl w17225 w17224
theorem w17228 : W 35 1 1 = true := W_cons 35 151 1 1 rfl rfl w17227 w17226
theorem w17230 : W 34 1 1 = true := W_cons 34 149 1 1 rfl rfl w17229 w17228
theorem w17232 : W 33 1 1 = true := W_cons 33 139 1 1 rfl rfl w17231 w17230
theorem w17234 : W 32 1 1 = true := W_cons 32 137 1 1 rfl rfl w17233 w17232
theorem w17236 : W 31 1 1 = true := W_cons 31 131 1 1 rfl rfl w17235 w17234
theorem w17238 : W 30 1 1 = true := W_cons 30 127 1 1 rfl rfl w17237 w17236
theorem w17240 : W 29 1 1 = true := W_cons 29 113 1 1 rfl rfl w17239 w17238
theorem w17242 : W 28 1 1 = true := W_cons 28 109 1 1 rfl rfl w17241 w17240
theorem w17244 : W 27 1 1 = true := W_cons 27 107 1 1 rfl rfl w17243 w17242
theorem w17246 : W 26 1 1 = true := W_cons 26 103 1 1 rfl rfl w17245 w17244
theorem w17248 : W 25 1 1 = true := W_cons 25 101 1 1 rfl rfl w17247 w17246
theorem w17250 : W 24 1 1 = true := W_cons 24 97 1 1 rfl rfl w17249 w17248
theorem w17252 : W 23 1 1 = true := W_cons 23 89 1 1 rfl rfl w17251 w17250
theorem w17254 : W 22 1 1 = true := W_cons 22 83 1 1 rfl rfl w17253 w17252
theorem w17256 : W 21 1 1 = true := W_cons 21 79 1 1 rfl rfl w17255 w17254
theorem w17258 : W 20 1 1 = true := W_cons 20 73 1 1 rfl rfl w17257 w17256
theorem w17260 : W 19 1 1 = true := W_cons 19 71 1 1 rfl rfl w17259 w17258
theorem w17262 : W 18 1 1 = true := W_cons 18 67 1 1 rfl rfl w17261 w17260
theorem w17264 : W 17 1 1 = true := W_cons 17 61 1 1 rfl rfl w17263 w17262
theorem w17266 : W 16 1 1 = true := W_cons 16 59 1 1 rfl rfl w17265 w17264
theorem w17268 : W 15 1 1 = true := W_cons 15 53 1 1 rfl rfl w17267 w17266
theorem w17270 : W 14 1 1 = true := W_cons 14 47 1 1 rfl rfl w17269 w17268
theorem w17272 : W 13 1 1 = true := W_cons 13 43 1 1 rfl rfl w17271 w17270
theorem w17274 : W 12 1 1 = true := W_cons 12 41 1 1 rfl rfl w17273 w17272
theorem w17276 : W 11 1 1 = true := W_cons 11 37 1 1 rfl rfl w17275 w17274
theorem w17278 : W 10 1 1 = true := W_cons 10 31 1 1 rfl rfl w17277 w17276
theorem w17280 : W 9 1 1 = true := W_cons 9 29 1 1 rfl rfl w17279 w17278
theorem w17281 : W 8 1 1 = true := W_cons 8 23 1 1 rfl rfl w15383 w17280
theorem w17282 : W 7 1 1 = true := W_cons 7 19 1 1 rfl rfl w15376 w17281
theorem w17283 : W 6 1 1 = true := W_cons 6 17 1 1 rfl rfl w15367 w17282
theorem w17284 : W 5 1 1 = true := W_cons 5 13 1 1 rfl rfl w15358 w17283
theorem w17285 : W 4 1 1 = true := W_cons 4 11 1 1 rfl rfl w15345 w17284
theorem w17286 : W 3 1 1 = true := W_cons 3 7 1 1 rfl rfl w15326 w17285
theorem w17287 : W 2 1 1 = true := W_cons 2 5 1 1 rfl rfl w15255 w17286
theorem w17288 : W 1 1 1 = true := W_cons 1 3 1 1 rfl rfl w15002 w17287
theorem w17289 : W 0 1 1 = true := W_cons 0 2 1 1 rfl rfl w12759 w17288

theorem walk_all : walk Rbn LLn Tn Pl 1 1 = true := w17289

theorem erdos_850_bound : ∀ x y : ℕ, x ≠ y → x ≤ 1000000000000 → y ≤ 1000000000000 →
    ¬ (x.primeFactors = y.primeFactors ∧ (x + 1).primeFactors = (y + 1).primeFactors
      ∧ (x + 2).primeFactors = (y + 2).primeFactors) :=
  bounded (Pl := Pl) (M := Ml) (Rb := 12600) (N := 1000000000000) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by norm_num) (by norm_num) walk_all

/-- negative control: the same check rejects an impossible strengthening (lcm ≥ 4y fails at y = 2). -/
theorem neg_ctrl : okY Ml (12600 * 12600 * 12600) 2 = true ∧ ¬ (4 * 2 ≤ Nat.lcm (Nat.lcm (bval Ml 2) (bval Ml 3)) (bval Ml 4)) := by
  decide +kernel

end Erdos850Smart

#print axioms Erdos850Smart.erdos_850_bound
