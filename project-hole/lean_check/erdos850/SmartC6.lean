import SmartC6.Part0
import SmartC6.Part1
import SmartC6.Part2
import SmartC6.Part3

namespace Erdos850Smart

theorem w3 : W 2 6 6 = true := W_cons 2 5 6 6 rfl rfl w1 w2
theorem w6 : W 2 18 6 = true := W_cons 2 5 18 6 rfl rfl w4 w5
theorem w9 : W 2 54 6 = true := W_cons 2 5 54 6 rfl rfl w7 w8
theorem w12 : W 3 162 6 = true := W_cons 3 7 162 6 rfl rfl w10 w11
theorem w14 : W 2 162 6 = true := W_cons 2 5 162 6 rfl rfl w13 w12
theorem w17 : W 2 486 6 = true := W_cons 2 5 486 6 rfl rfl w15 w16
theorem w20 : W 3 1458 6 = true := W_cons 3 7 1458 6 rfl rfl w18 w19
theorem w22 : W 2 1458 6 = true := W_cons 2 5 1458 6 rfl rfl w21 w20
theorem w25 : W 2 4374 6 = true := W_cons 2 5 4374 6 rfl rfl w23 w24
theorem w28 : W 2 13122 6 = true := W_cons 2 5 13122 6 rfl rfl w26 w27
theorem w31 : W 4 39366 6 = true := W_cons 4 11 39366 6 rfl rfl w29 w30
theorem w33 : W 3 39366 6 = true := W_cons 3 7 39366 6 rfl rfl w32 w31
theorem w35 : W 2 39366 6 = true := W_cons 2 5 39366 6 rfl rfl w34 w33
theorem w37 : PW 1 3 2 56 39366 = true := PW_step 1 3 2 55 39366 rfl w35 w36
theorem w38 : PW 1 3 2 57 13122 = true := PW_step 1 3 2 56 13122 rfl w28 w37
theorem w39 : PW 1 3 2 58 4374 = true := PW_step 1 3 2 57 4374 rfl w25 w38
theorem w40 : PW 1 3 2 59 1458 = true := PW_step 1 3 2 58 1458 rfl w22 w39
theorem w41 : PW 1 3 2 60 486 = true := PW_step 1 3 2 59 486 rfl w17 w40
theorem w42 : PW 1 3 2 61 162 = true := PW_step 1 3 2 60 162 rfl w14 w41
theorem w43 : PW 1 3 2 62 54 = true := PW_step 1 3 2 61 54 rfl w9 w42
theorem w44 : PW 1 3 2 63 18 = true := PW_step 1 3 2 62 18 rfl w6 w43
theorem w45 : PW 1 3 2 64 6 = true := PW_step 1 3 2 63 6 rfl w3 w44
theorem w48 : PW 2 5 2 60 6250 = true := PW_step 2 5 2 59 6250 rfl w46 w47
theorem w50 : PW 2 5 2 61 1250 = true := PW_step 2 5 2 60 1250 rfl w49 w48
theorem w52 : PW 2 5 2 62 250 = true := PW_step 2 5 2 61 250 rfl w51 w50
theorem w54 : PW 2 5 2 63 50 = true := PW_step 2 5 2 62 50 rfl w53 w52
theorem w56 : PW 2 5 2 64 10 = true := PW_step 2 5 2 63 10 rfl w55 w54
theorem w59 : W 5 2 2 = true := W_cons 5 13 2 2 rfl rfl w57 w58
theorem w61 : W 4 2 2 = true := W_cons 4 11 2 2 rfl rfl w60 w59
theorem w63 : W 3 2 2 = true := W_cons 3 7 2 2 rfl rfl w62 w61
theorem w64 : W 2 2 2 = true := W_cons 2 5 2 2 rfl rfl w56 w63
theorem w65 : W 1 2 2 = true := W_cons 1 3 2 2 rfl rfl w45 w64
theorem w68 : W 2 12 6 = true := W_cons 2 5 12 6 rfl rfl w66 w67
theorem w71 : W 2 36 6 = true := W_cons 2 5 36 6 rfl rfl w69 w70
theorem w74 : W 3 324 6 = true := W_cons 3 7 324 6 rfl rfl w72 w73
theorem w76 : W 2 324 6 = true := W_cons 2 5 324 6 rfl rfl w75 w74
theorem w79 : W 2 972 6 = true := W_cons 2 5 972 6 rfl rfl w77 w78
theorem w82 : W 3 2916 6 = true := W_cons 3 7 2916 6 rfl rfl w80 w81
theorem w84 : W 2 2916 6 = true := W_cons 2 5 2916 6 rfl rfl w83 w82
theorem w87 : W 2 8748 6 = true := W_cons 2 5 8748 6 rfl rfl w85 w86
theorem w90 : W 2 26244 6 = true := W_cons 2 5 26244 6 rfl rfl w88 w89
theorem w93 : PW 1 3 2 56 78732 = true := PW_step 1 3 2 55 78732 rfl w91 w92
theorem w94 : PW 1 3 2 57 26244 = true := PW_step 1 3 2 56 26244 rfl w90 w93
theorem w95 : PW 1 3 2 58 8748 = true := PW_step 1 3 2 57 8748 rfl w87 w94
theorem w96 : PW 1 3 2 59 2916 = true := PW_step 1 3 2 58 2916 rfl w84 w95
theorem w97 : PW 1 3 2 60 972 = true := PW_step 1 3 2 59 972 rfl w79 w96
theorem w98 : PW 1 3 2 61 324 = true := PW_step 1 3 2 60 324 rfl w76 w97
theorem w100 : PW 1 3 2 62 108 = true := PW_step 1 3 2 61 108 rfl w99 w98
theorem w101 : PW 1 3 2 63 36 = true := PW_step 1 3 2 62 36 rfl w71 w100
theorem w102 : PW 1 3 2 64 12 = true := PW_step 1 3 2 63 12 rfl w68 w101
theorem w105 : PW 2 5 2 60 12500 = true := PW_step 2 5 2 59 12500 rfl w103 w104
theorem w107 : PW 2 5 2 61 2500 = true := PW_step 2 5 2 60 2500 rfl w106 w105
theorem w109 : PW 2 5 2 62 500 = true := PW_step 2 5 2 61 500 rfl w108 w107
theorem w111 : PW 2 5 2 63 100 = true := PW_step 2 5 2 62 100 rfl w110 w109
theorem w113 : PW 2 5 2 64 20 = true := PW_step 2 5 2 63 20 rfl w112 w111
theorem w116 : W 4 4 2 = true := W_cons 4 11 4 2 rfl rfl w114 w115
theorem w118 : W 3 4 2 = true := W_cons 3 7 4 2 rfl rfl w117 w116
theorem w119 : W 2 4 2 = true := W_cons 2 5 4 2 rfl rfl w113 w118
theorem w120 : W 1 4 2 = true := W_cons 1 3 4 2 rfl rfl w102 w119
theorem w123 : W 2 24 6 = true := W_cons 2 5 24 6 rfl rfl w121 w122
theorem w126 : W 3 216 6 = true := W_cons 3 7 216 6 rfl rfl w124 w125
theorem w128 : W 2 216 6 = true := W_cons 2 5 216 6 rfl rfl w127 w126
theorem w131 : W 2 648 6 = true := W_cons 2 5 648 6 rfl rfl w129 w130
theorem w134 : W 3 1944 6 = true := W_cons 3 7 1944 6 rfl rfl w132 w133
theorem w136 : W 2 1944 6 = true := W_cons 2 5 1944 6 rfl rfl w135 w134
theorem w139 : W 3 5832 6 = true := W_cons 3 7 5832 6 rfl rfl w137 w138
theorem w141 : W 2 5832 6 = true := W_cons 2 5 5832 6 rfl rfl w140 w139
theorem w144 : W 2 17496 6 = true := W_cons 2 5 17496 6 rfl rfl w142 w143
theorem w147 : W 4 52488 6 = true := W_cons 4 11 52488 6 rfl rfl w145 w146
theorem w149 : W 3 52488 6 = true := W_cons 3 7 52488 6 rfl rfl w148 w147
theorem w151 : W 2 52488 6 = true := W_cons 2 5 52488 6 rfl rfl w150 w149
theorem w153 : PW 1 3 2 57 52488 = true := PW_step 1 3 2 56 52488 rfl w151 w152
theorem w154 : PW 1 3 2 58 17496 = true := PW_step 1 3 2 57 17496 rfl w144 w153
theorem w155 : PW 1 3 2 59 5832 = true := PW_step 1 3 2 58 5832 rfl w141 w154
theorem w156 : PW 1 3 2 60 1944 = true := PW_step 1 3 2 59 1944 rfl w136 w155
theorem w157 : PW 1 3 2 61 648 = true := PW_step 1 3 2 60 648 rfl w131 w156
theorem w158 : PW 1 3 2 62 216 = true := PW_step 1 3 2 61 216 rfl w128 w157
theorem w160 : PW 1 3 2 63 72 = true := PW_step 1 3 2 62 72 rfl w159 w158
theorem w161 : PW 1 3 2 64 24 = true := PW_step 1 3 2 63 24 rfl w123 w160
theorem w164 : PW 2 5 2 60 25000 = true := PW_step 2 5 2 59 25000 rfl w162 w163
theorem w166 : PW 2 5 2 61 5000 = true := PW_step 2 5 2 60 5000 rfl w165 w164
theorem w168 : PW 2 5 2 62 1000 = true := PW_step 2 5 2 61 1000 rfl w167 w166
theorem w170 : PW 2 5 2 63 200 = true := PW_step 2 5 2 62 200 rfl w169 w168
theorem w172 : PW 2 5 2 64 40 = true := PW_step 2 5 2 63 40 rfl w171 w170
theorem w175 : W 11 8 2 = true := W_cons 11 37 8 2 rfl rfl w173 w174
theorem w177 : W 10 8 2 = true := W_cons 10 31 8 2 rfl rfl w176 w175
theorem w179 : W 9 8 2 = true := W_cons 9 29 8 2 rfl rfl w178 w177
theorem w181 : W 8 8 2 = true := W_cons 8 23 8 2 rfl rfl w180 w179
theorem w183 : W 7 8 2 = true := W_cons 7 19 8 2 rfl rfl w182 w181
theorem w185 : W 6 8 2 = true := W_cons 6 17 8 2 rfl rfl w184 w183
theorem w187 : W 5 8 2 = true := W_cons 5 13 8 2 rfl rfl w186 w185
theorem w189 : W 4 8 2 = true := W_cons 4 11 8 2 rfl rfl w188 w187
theorem w191 : W 3 8 2 = true := W_cons 3 7 8 2 rfl rfl w190 w189
theorem w192 : W 2 8 2 = true := W_cons 2 5 8 2 rfl rfl w172 w191
theorem w193 : W 1 8 2 = true := W_cons 1 3 8 2 rfl rfl w161 w192
theorem w196 : W 2 48 6 = true := W_cons 2 5 48 6 rfl rfl w194 w195
theorem w199 : W 4 144 6 = true := W_cons 4 11 144 6 rfl rfl w197 w198
theorem w201 : W 3 144 6 = true := W_cons 3 7 144 6 rfl rfl w200 w199
theorem w203 : W 2 144 6 = true := W_cons 2 5 144 6 rfl rfl w202 w201
theorem w206 : W 2 432 6 = true := W_cons 2 5 432 6 rfl rfl w204 w205
theorem w209 : W 2 1296 6 = true := W_cons 2 5 1296 6 rfl rfl w207 w208
theorem w212 : W 2 3888 6 = true := W_cons 2 5 3888 6 rfl rfl w210 w211
theorem w215 : W 2 11664 6 = true := W_cons 2 5 11664 6 rfl rfl w213 w214
theorem w218 : W 3 34992 6 = true := W_cons 3 7 34992 6 rfl rfl w216 w217
theorem w220 : W 2 34992 6 = true := W_cons 2 5 34992 6 rfl rfl w219 w218
theorem w223 : PW 1 3 2 57 104976 = true := PW_step 1 3 2 56 104976 rfl w221 w222
theorem w224 : PW 1 3 2 58 34992 = true := PW_step 1 3 2 57 34992 rfl w220 w223
theorem w225 : PW 1 3 2 59 11664 = true := PW_step 1 3 2 58 11664 rfl w215 w224
theorem w226 : PW 1 3 2 60 3888 = true := PW_step 1 3 2 59 3888 rfl w212 w225
theorem w227 : PW 1 3 2 61 1296 = true := PW_step 1 3 2 60 1296 rfl w209 w226
theorem w228 : PW 1 3 2 62 432 = true := PW_step 1 3 2 61 432 rfl w206 w227
theorem w229 : PW 1 3 2 63 144 = true := PW_step 1 3 2 62 144 rfl w203 w228
theorem w230 : PW 1 3 2 64 48 = true := PW_step 1 3 2 63 48 rfl w196 w229
theorem w233 : PW 2 5 2 61 10000 = true := PW_step 2 5 2 60 10000 rfl w231 w232
theorem w235 : PW 2 5 2 62 2000 = true := PW_step 2 5 2 61 2000 rfl w234 w233
theorem w237 : PW 2 5 2 63 400 = true := PW_step 2 5 2 62 400 rfl w236 w235
theorem w239 : PW 2 5 2 64 80 = true := PW_step 2 5 2 63 80 rfl w238 w237
theorem w242 : W 8 16 2 = true := W_cons 8 23 16 2 rfl rfl w240 w241
theorem w244 : W 7 16 2 = true := W_cons 7 19 16 2 rfl rfl w243 w242
theorem w246 : W 6 16 2 = true := W_cons 6 17 16 2 rfl rfl w245 w244
theorem w248 : W 5 16 2 = true := W_cons 5 13 16 2 rfl rfl w247 w246
theorem w250 : W 4 16 2 = true := W_cons 4 11 16 2 rfl rfl w249 w248
theorem w252 : W 3 16 2 = true := W_cons 3 7 16 2 rfl rfl w251 w250
theorem w253 : W 2 16 2 = true := W_cons 2 5 16 2 rfl rfl w239 w252
theorem w254 : W 1 16 2 = true := W_cons 1 3 16 2 rfl rfl w230 w253
theorem w257 : W 3 288 6 = true := W_cons 3 7 288 6 rfl rfl w255 w256
theorem w259 : W 2 288 6 = true := W_cons 2 5 288 6 rfl rfl w258 w257
theorem w262 : W 2 864 6 = true := W_cons 2 5 864 6 rfl rfl w260 w261
theorem w265 : W 4 2592 6 = true := W_cons 4 11 2592 6 rfl rfl w263 w264
theorem w267 : W 3 2592 6 = true := W_cons 3 7 2592 6 rfl rfl w266 w265
theorem w269 : W 2 2592 6 = true := W_cons 2 5 2592 6 rfl rfl w268 w267
theorem w272 : W 2 7776 6 = true := W_cons 2 5 7776 6 rfl rfl w270 w271
theorem w275 : W 2 23328 6 = true := W_cons 2 5 23328 6 rfl rfl w273 w274
theorem w278 : W 2 69984 6 = true := W_cons 2 5 69984 6 rfl rfl w276 w277
theorem w280 : PW 1 3 2 58 69984 = true := PW_step 1 3 2 57 69984 rfl w278 w279
theorem w281 : PW 1 3 2 59 23328 = true := PW_step 1 3 2 58 23328 rfl w275 w280
theorem w282 : PW 1 3 2 60 7776 = true := PW_step 1 3 2 59 7776 rfl w272 w281
theorem w283 : PW 1 3 2 61 2592 = true := PW_step 1 3 2 60 2592 rfl w269 w282
theorem w284 : PW 1 3 2 62 864 = true := PW_step 1 3 2 61 864 rfl w262 w283
theorem w285 : PW 1 3 2 63 288 = true := PW_step 1 3 2 62 288 rfl w259 w284
theorem w287 : PW 1 3 2 64 96 = true := PW_step 1 3 2 63 96 rfl w286 w285
theorem w290 : PW 2 5 2 61 20000 = true := PW_step 2 5 2 60 20000 rfl w288 w289
theorem w292 : PW 2 5 2 62 4000 = true := PW_step 2 5 2 61 4000 rfl w291 w290
theorem w294 : PW 2 5 2 63 800 = true := PW_step 2 5 2 62 800 rfl w293 w292
theorem w296 : PW 2 5 2 64 160 = true := PW_step 2 5 2 63 160 rfl w295 w294
theorem w299 : W 8 32 2 = true := W_cons 8 23 32 2 rfl rfl w297 w298
theorem w301 : W 7 32 2 = true := W_cons 7 19 32 2 rfl rfl w300 w299
theorem w303 : W 6 32 2 = true := W_cons 6 17 32 2 rfl rfl w302 w301
theorem w305 : W 5 32 2 = true := W_cons 5 13 32 2 rfl rfl w304 w303
theorem w307 : W 4 32 2 = true := W_cons 4 11 32 2 rfl rfl w306 w305
theorem w309 : W 3 32 2 = true := W_cons 3 7 32 2 rfl rfl w308 w307
theorem w310 : W 2 32 2 = true := W_cons 2 5 32 2 rfl rfl w296 w309
theorem w311 : W 1 32 2 = true := W_cons 1 3 32 2 rfl rfl w287 w310
theorem w314 : W 3 192 6 = true := W_cons 3 7 192 6 rfl rfl w312 w313
theorem w316 : W 2 192 6 = true := W_cons 2 5 192 6 rfl rfl w315 w314
theorem w319 : W 2 576 6 = true := W_cons 2 5 576 6 rfl rfl w317 w318
theorem w322 : W 3 1728 6 = true := W_cons 3 7 1728 6 rfl rfl w320 w321
theorem w324 : W 2 1728 6 = true := W_cons 2 5 1728 6 rfl rfl w323 w322
theorem w327 : W 2 5184 6 = true := W_cons 2 5 5184 6 rfl rfl w325 w326
theorem w330 : W 2 15552 6 = true := W_cons 2 5 15552 6 rfl rfl w328 w329
theorem w333 : W 4 46656 6 = true := W_cons 4 11 46656 6 rfl rfl w331 w332
theorem w335 : W 3 46656 6 = true := W_cons 3 7 46656 6 rfl rfl w334 w333
theorem w337 : W 2 46656 6 = true := W_cons 2 5 46656 6 rfl rfl w336 w335
theorem w339 : PW 1 3 2 59 46656 = true := PW_step 1 3 2 58 46656 rfl w337 w338
theorem w340 : PW 1 3 2 60 15552 = true := PW_step 1 3 2 59 15552 rfl w330 w339
theorem w341 : PW 1 3 2 61 5184 = true := PW_step 1 3 2 60 5184 rfl w327 w340
theorem w342 : PW 1 3 2 62 1728 = true := PW_step 1 3 2 61 1728 rfl w324 w341
theorem w343 : PW 1 3 2 63 576 = true := PW_step 1 3 2 62 576 rfl w319 w342
theorem w344 : PW 1 3 2 64 192 = true := PW_step 1 3 2 63 192 rfl w316 w343
theorem w347 : PW 2 5 2 62 8000 = true := PW_step 2 5 2 61 8000 rfl w345 w346
theorem w349 : PW 2 5 2 63 1600 = true := PW_step 2 5 2 62 1600 rfl w348 w347
theorem w351 : PW 2 5 2 64 320 = true := PW_step 2 5 2 63 320 rfl w350 w349
theorem w354 : W 6 64 2 = true := W_cons 6 17 64 2 rfl rfl w352 w353
theorem w356 : W 5 64 2 = true := W_cons 5 13 64 2 rfl rfl w355 w354
theorem w358 : W 4 64 2 = true := W_cons 4 11 64 2 rfl rfl w357 w356
theorem w360 : W 3 64 2 = true := W_cons 3 7 64 2 rfl rfl w359 w358
theorem w361 : W 2 64 2 = true := W_cons 2 5 64 2 rfl rfl w351 w360
theorem w362 : W 1 64 2 = true := W_cons 1 3 64 2 rfl rfl w344 w361
theorem w365 : W 3 384 6 = true := W_cons 3 7 384 6 rfl rfl w363 w364
theorem w367 : W 2 384 6 = true := W_cons 2 5 384 6 rfl rfl w366 w365
theorem w370 : W 2 1152 6 = true := W_cons 2 5 1152 6 rfl rfl w368 w369
theorem w373 : W 3 3456 6 = true := W_cons 3 7 3456 6 rfl rfl w371 w372
theorem w375 : W 2 3456 6 = true := W_cons 2 5 3456 6 rfl rfl w374 w373
theorem w378 : W 2 10368 6 = true := W_cons 2 5 10368 6 rfl rfl w376 w377
theorem w381 : W 2 31104 6 = true := W_cons 2 5 31104 6 rfl rfl w379 w380
theorem w384 : PW 1 3 2 59 93312 = true := PW_step 1 3 2 58 93312 rfl w382 w383
theorem w385 : PW 1 3 2 60 31104 = true := PW_step 1 3 2 59 31104 rfl w381 w384
theorem w386 : PW 1 3 2 61 10368 = true := PW_step 1 3 2 60 10368 rfl w378 w385
theorem w387 : PW 1 3 2 62 3456 = true := PW_step 1 3 2 61 3456 rfl w375 w386
theorem w388 : PW 1 3 2 63 1152 = true := PW_step 1 3 2 62 1152 rfl w370 w387
theorem w389 : PW 1 3 2 64 384 = true := PW_step 1 3 2 63 384 rfl w367 w388
theorem w392 : PW 2 5 2 62 16000 = true := PW_step 2 5 2 61 16000 rfl w390 w391
theorem w394 : PW 2 5 2 63 3200 = true := PW_step 2 5 2 62 3200 rfl w393 w392
theorem w396 : PW 2 5 2 64 640 = true := PW_step 2 5 2 63 640 rfl w395 w394
theorem w399 : W 7 128 2 = true := W_cons 7 19 128 2 rfl rfl w397 w398
theorem w401 : W 6 128 2 = true := W_cons 6 17 128 2 rfl rfl w400 w399
theorem w403 : W 5 128 2 = true := W_cons 5 13 128 2 rfl rfl w402 w401
theorem w405 : W 4 128 2 = true := W_cons 4 11 128 2 rfl rfl w404 w403
theorem w407 : W 3 128 2 = true := W_cons 3 7 128 2 rfl rfl w406 w405
theorem w408 : W 2 128 2 = true := W_cons 2 5 128 2 rfl rfl w396 w407
theorem w409 : W 1 128 2 = true := W_cons 1 3 128 2 rfl rfl w389 w408
theorem w412 : W 2 768 6 = true := W_cons 2 5 768 6 rfl rfl w410 w411
theorem w415 : W 4 2304 6 = true := W_cons 4 11 2304 6 rfl rfl w413 w414
theorem w417 : W 3 2304 6 = true := W_cons 3 7 2304 6 rfl rfl w416 w415
theorem w419 : W 2 2304 6 = true := W_cons 2 5 2304 6 rfl rfl w418 w417
theorem w422 : W 2 6912 6 = true := W_cons 2 5 6912 6 rfl rfl w420 w421
theorem w425 : W 2 20736 6 = true := W_cons 2 5 20736 6 rfl rfl w423 w424
theorem w428 : W 2 62208 6 = true := W_cons 2 5 62208 6 rfl rfl w426 w427
theorem w430 : PW 1 3 2 60 62208 = true := PW_step 1 3 2 59 62208 rfl w428 w429
theorem w431 : PW 1 3 2 61 20736 = true := PW_step 1 3 2 60 20736 rfl w425 w430
theorem w432 : PW 1 3 2 62 6912 = true := PW_step 1 3 2 61 6912 rfl w422 w431
theorem w433 : PW 1 3 2 63 2304 = true := PW_step 1 3 2 62 2304 rfl w419 w432
theorem w434 : PW 1 3 2 64 768 = true := PW_step 1 3 2 63 768 rfl w412 w433
theorem w437 : PW 2 5 2 63 6400 = true := PW_step 2 5 2 62 6400 rfl w435 w436
theorem w439 : PW 2 5 2 64 1280 = true := PW_step 2 5 2 63 1280 rfl w438 w437
theorem w442 : W 14 256 2 = true := W_cons 14 47 256 2 rfl rfl w440 w441
theorem w444 : W 13 256 2 = true := W_cons 13 43 256 2 rfl rfl w443 w442
theorem w446 : W 12 256 2 = true := W_cons 12 41 256 2 rfl rfl w445 w444
theorem w448 : W 11 256 2 = true := W_cons 11 37 256 2 rfl rfl w447 w446
theorem w450 : W 10 256 2 = true := W_cons 10 31 256 2 rfl rfl w449 w448
theorem w452 : W 9 256 2 = true := W_cons 9 29 256 2 rfl rfl w451 w450
theorem w454 : W 8 256 2 = true := W_cons 8 23 256 2 rfl rfl w453 w452
theorem w456 : W 7 256 2 = true := W_cons 7 19 256 2 rfl rfl w455 w454
theorem w458 : W 6 256 2 = true := W_cons 6 17 256 2 rfl rfl w457 w456
theorem w460 : W 5 256 2 = true := W_cons 5 13 256 2 rfl rfl w459 w458
theorem w462 : W 4 256 2 = true := W_cons 4 11 256 2 rfl rfl w461 w460
theorem w464 : W 3 256 2 = true := W_cons 3 7 256 2 rfl rfl w463 w462
theorem w465 : W 2 256 2 = true := W_cons 2 5 256 2 rfl rfl w439 w464
theorem w466 : W 1 256 2 = true := W_cons 1 3 256 2 rfl rfl w434 w465
theorem w469 : W 3 1536 6 = true := W_cons 3 7 1536 6 rfl rfl w467 w468
theorem w471 : W 2 1536 6 = true := W_cons 2 5 1536 6 rfl rfl w470 w469
theorem w474 : W 2 4608 6 = true := W_cons 2 5 4608 6 rfl rfl w472 w473
theorem w477 : W 2 13824 6 = true := W_cons 2 5 13824 6 rfl rfl w475 w476
theorem w480 : W 4 41472 6 = true := W_cons 4 11 41472 6 rfl rfl w478 w479
theorem w482 : W 3 41472 6 = true := W_cons 3 7 41472 6 rfl rfl w481 w480
theorem w484 : W 2 41472 6 = true := W_cons 2 5 41472 6 rfl rfl w483 w482
theorem w486 : PW 1 3 2 61 41472 = true := PW_step 1 3 2 60 41472 rfl w484 w485
theorem w487 : PW 1 3 2 62 13824 = true := PW_step 1 3 2 61 13824 rfl w477 w486
theorem w488 : PW 1 3 2 63 4608 = true := PW_step 1 3 2 62 4608 rfl w474 w487
theorem w489 : PW 1 3 2 64 1536 = true := PW_step 1 3 2 63 1536 rfl w471 w488
theorem w492 : PW 2 5 2 63 12800 = true := PW_step 2 5 2 62 12800 rfl w490 w491
theorem w494 : PW 2 5 2 64 2560 = true := PW_step 2 5 2 63 2560 rfl w493 w492
theorem w497 : W 10 512 2 = true := W_cons 10 31 512 2 rfl rfl w495 w496
theorem w499 : W 9 512 2 = true := W_cons 9 29 512 2 rfl rfl w498 w497
theorem w501 : W 8 512 2 = true := W_cons 8 23 512 2 rfl rfl w500 w499
theorem w503 : W 7 512 2 = true := W_cons 7 19 512 2 rfl rfl w502 w501
theorem w505 : W 6 512 2 = true := W_cons 6 17 512 2 rfl rfl w504 w503
theorem w507 : W 5 512 2 = true := W_cons 5 13 512 2 rfl rfl w506 w505
theorem w509 : W 4 512 2 = true := W_cons 4 11 512 2 rfl rfl w508 w507
theorem w511 : W 3 512 2 = true := W_cons 3 7 512 2 rfl rfl w510 w509
theorem w512 : W 2 512 2 = true := W_cons 2 5 512 2 rfl rfl w494 w511
theorem w513 : W 1 512 2 = true := W_cons 1 3 512 2 rfl rfl w489 w512
theorem w516 : W 3 3072 6 = true := W_cons 3 7 3072 6 rfl rfl w514 w515
theorem w518 : W 2 3072 6 = true := W_cons 2 5 3072 6 rfl rfl w517 w516
theorem w521 : W 2 9216 6 = true := W_cons 2 5 9216 6 rfl rfl w519 w520
theorem w524 : W 2 27648 6 = true := W_cons 2 5 27648 6 rfl rfl w522 w523
theorem w527 : PW 1 3 2 61 82944 = true := PW_step 1 3 2 60 82944 rfl w525 w526
theorem w528 : PW 1 3 2 62 27648 = true := PW_step 1 3 2 61 27648 rfl w524 w527
theorem w529 : PW 1 3 2 63 9216 = true := PW_step 1 3 2 62 9216 rfl w521 w528
theorem w530 : PW 1 3 2 64 3072 = true := PW_step 1 3 2 63 3072 rfl w518 w529
theorem w533 : PW 2 5 2 63 25600 = true := PW_step 2 5 2 62 25600 rfl w531 w532
theorem w535 : PW 2 5 2 64 5120 = true := PW_step 2 5 2 63 5120 rfl w534 w533
theorem w538 : W 7 1024 2 = true := W_cons 7 19 1024 2 rfl rfl w536 w537
theorem w540 : W 6 1024 2 = true := W_cons 6 17 1024 2 rfl rfl w539 w538
theorem w542 : W 5 1024 2 = true := W_cons 5 13 1024 2 rfl rfl w541 w540
theorem w544 : W 4 1024 2 = true := W_cons 4 11 1024 2 rfl rfl w543 w542
theorem w546 : W 3 1024 2 = true := W_cons 3 7 1024 2 rfl rfl w545 w544
theorem w547 : W 2 1024 2 = true := W_cons 2 5 1024 2 rfl rfl w535 w546
theorem w548 : W 1 1024 2 = true := W_cons 1 3 1024 2 rfl rfl w530 w547
theorem w551 : W 2 6144 6 = true := W_cons 2 5 6144 6 rfl rfl w549 w550
theorem w554 : W 3 18432 6 = true := W_cons 3 7 18432 6 rfl rfl w552 w553
theorem w556 : W 2 18432 6 = true := W_cons 2 5 18432 6 rfl rfl w555 w554
theorem w559 : W 3 55296 6 = true := W_cons 3 7 55296 6 rfl rfl w557 w558
theorem w561 : W 2 55296 6 = true := W_cons 2 5 55296 6 rfl rfl w560 w559
theorem w563 : PW 1 3 2 62 55296 = true := PW_step 1 3 2 61 55296 rfl w561 w562
theorem w564 : PW 1 3 2 63 18432 = true := PW_step 1 3 2 62 18432 rfl w556 w563
theorem w565 : PW 1 3 2 64 6144 = true := PW_step 1 3 2 63 6144 rfl w551 w564
theorem w568 : PW 2 5 2 64 10240 = true := PW_step 2 5 2 63 10240 rfl w566 w567
theorem w571 : W 6 2048 2 = true := W_cons 6 17 2048 2 rfl rfl w569 w570
theorem w573 : W 5 2048 2 = true := W_cons 5 13 2048 2 rfl rfl w572 w571
theorem w575 : W 4 2048 2 = true := W_cons 4 11 2048 2 rfl rfl w574 w573
theorem w577 : W 3 2048 2 = true := W_cons 3 7 2048 2 rfl rfl w576 w575
theorem w578 : W 2 2048 2 = true := W_cons 2 5 2048 2 rfl rfl w568 w577
theorem w579 : W 1 2048 2 = true := W_cons 1 3 2048 2 rfl rfl w565 w578
theorem w582 : W 2 12288 6 = true := W_cons 2 5 12288 6 rfl rfl w580 w581
theorem w585 : W 3 36864 6 = true := W_cons 3 7 36864 6 rfl rfl w583 w584
theorem w587 : W 2 36864 6 = true := W_cons 2 5 36864 6 rfl rfl w586 w585
theorem w590 : PW 1 3 2 62 110592 = true := PW_step 1 3 2 61 110592 rfl w588 w589
theorem w591 : PW 1 3 2 63 36864 = true := PW_step 1 3 2 62 36864 rfl w587 w590
theorem w592 : PW 1 3 2 64 12288 = true := PW_step 1 3 2 63 12288 rfl w582 w591
theorem w595 : W 7 4096 2 = true := W_cons 7 19 4096 2 rfl rfl w593 w594
theorem w597 : W 6 4096 2 = true := W_cons 6 17 4096 2 rfl rfl w596 w595
theorem w599 : W 5 4096 2 = true := W_cons 5 13 4096 2 rfl rfl w598 w597
theorem w601 : W 4 4096 2 = true := W_cons 4 11 4096 2 rfl rfl w600 w599
theorem w603 : W 3 4096 2 = true := W_cons 3 7 4096 2 rfl rfl w602 w601
theorem w605 : W 2 4096 2 = true := W_cons 2 5 4096 2 rfl rfl w604 w603
theorem w606 : W 1 4096 2 = true := W_cons 1 3 4096 2 rfl rfl w592 w605
theorem w609 : W 2 24576 6 = true := W_cons 2 5 24576 6 rfl rfl w607 w608
theorem w612 : W 2 73728 6 = true := W_cons 2 5 73728 6 rfl rfl w610 w611
theorem w614 : PW 1 3 2 63 73728 = true := PW_step 1 3 2 62 73728 rfl w612 w613
theorem w615 : PW 1 3 2 64 24576 = true := PW_step 1 3 2 63 24576 rfl w609 w614
theorem w618 : W 10 8192 2 = true := W_cons 10 31 8192 2 rfl rfl w616 w617
theorem w620 : W 9 8192 2 = true := W_cons 9 29 8192 2 rfl rfl w619 w618
theorem w622 : W 8 8192 2 = true := W_cons 8 23 8192 2 rfl rfl w621 w620
theorem w624 : W 7 8192 2 = true := W_cons 7 19 8192 2 rfl rfl w623 w622
theorem w626 : W 6 8192 2 = true := W_cons 6 17 8192 2 rfl rfl w625 w624
theorem w628 : W 5 8192 2 = true := W_cons 5 13 8192 2 rfl rfl w627 w626
theorem w630 : W 4 8192 2 = true := W_cons 4 11 8192 2 rfl rfl w629 w628
theorem w632 : W 3 8192 2 = true := W_cons 3 7 8192 2 rfl rfl w631 w630
theorem w634 : W 2 8192 2 = true := W_cons 2 5 8192 2 rfl rfl w633 w632
theorem w635 : W 1 8192 2 = true := W_cons 1 3 8192 2 rfl rfl w615 w634
theorem w638 : W 4 49152 6 = true := W_cons 4 11 49152 6 rfl rfl w636 w637
theorem w640 : W 3 49152 6 = true := W_cons 3 7 49152 6 rfl rfl w639 w638
theorem w642 : W 2 49152 6 = true := W_cons 2 5 49152 6 rfl rfl w641 w640
theorem w644 : PW 1 3 2 64 49152 = true := PW_step 1 3 2 63 49152 rfl w642 w643
theorem w647 : W 14 16384 2 = true := W_cons 14 47 16384 2 rfl rfl w645 w646
theorem w649 : W 13 16384 2 = true := W_cons 13 43 16384 2 rfl rfl w648 w647
theorem w651 : W 12 16384 2 = true := W_cons 12 41 16384 2 rfl rfl w650 w649
theorem w653 : W 11 16384 2 = true := W_cons 11 37 16384 2 rfl rfl w652 w651
theorem w655 : W 10 16384 2 = true := W_cons 10 31 16384 2 rfl rfl w654 w653
theorem w657 : W 9 16384 2 = true := W_cons 9 29 16384 2 rfl rfl w656 w655
theorem w659 : W 8 16384 2 = true := W_cons 8 23 16384 2 rfl rfl w658 w657
theorem w661 : W 7 16384 2 = true := W_cons 7 19 16384 2 rfl rfl w660 w659
theorem w663 : W 6 16384 2 = true := W_cons 6 17 16384 2 rfl rfl w662 w661
theorem w665 : W 5 16384 2 = true := W_cons 5 13 16384 2 rfl rfl w664 w663
theorem w667 : W 4 16384 2 = true := W_cons 4 11 16384 2 rfl rfl w666 w665
theorem w669 : W 3 16384 2 = true := W_cons 3 7 16384 2 rfl rfl w668 w667
theorem w671 : W 2 16384 2 = true := W_cons 2 5 16384 2 rfl rfl w670 w669
theorem w672 : W 1 16384 2 = true := W_cons 1 3 16384 2 rfl rfl w644 w671
theorem w675 : PW 1 3 2 64 98304 = true := PW_step 1 3 2 63 98304 rfl w673 w674
theorem w678 : W 6 32768 2 = true := W_cons 6 17 32768 2 rfl rfl w676 w677
theorem w680 : W 5 32768 2 = true := W_cons 5 13 32768 2 rfl rfl w679 w678
theorem w682 : W 4 32768 2 = true := W_cons 4 11 32768 2 rfl rfl w681 w680
theorem w684 : W 3 32768 2 = true := W_cons 3 7 32768 2 rfl rfl w683 w682
theorem w686 : W 2 32768 2 = true := W_cons 2 5 32768 2 rfl rfl w685 w684
theorem w687 : W 1 32768 2 = true := W_cons 1 3 32768 2 rfl rfl w675 w686
theorem w690 : W 2 65536 2 = true := W_cons 2 5 65536 2 rfl rfl w688 w689
theorem w692 : W 1 65536 2 = true := W_cons 1 3 65536 2 rfl rfl w691 w690
theorem w695 : PW 0 2 1 48 131072 = true := PW_step 0 2 1 47 131072 rfl w693 w694
theorem w696 : PW 0 2 1 49 65536 = true := PW_step 0 2 1 48 65536 rfl w692 w695
theorem w697 : PW 0 2 1 50 32768 = true := PW_step 0 2 1 49 32768 rfl w687 w696
theorem w698 : PW 0 2 1 51 16384 = true := PW_step 0 2 1 50 16384 rfl w672 w697
theorem w699 : PW 0 2 1 52 8192 = true := PW_step 0 2 1 51 8192 rfl w635 w698
theorem w700 : PW 0 2 1 53 4096 = true := PW_step 0 2 1 52 4096 rfl w606 w699
theorem w701 : PW 0 2 1 54 2048 = true := PW_step 0 2 1 53 2048 rfl w579 w700
theorem w702 : PW 0 2 1 55 1024 = true := PW_step 0 2 1 54 1024 rfl w548 w701
theorem w703 : PW 0 2 1 56 512 = true := PW_step 0 2 1 55 512 rfl w513 w702
theorem w704 : PW 0 2 1 57 256 = true := PW_step 0 2 1 56 256 rfl w466 w703
theorem w705 : PW 0 2 1 58 128 = true := PW_step 0 2 1 57 128 rfl w409 w704
theorem w706 : PW 0 2 1 59 64 = true := PW_step 0 2 1 58 64 rfl w362 w705
theorem w707 : PW 0 2 1 60 32 = true := PW_step 0 2 1 59 32 rfl w311 w706
theorem w708 : PW 0 2 1 61 16 = true := PW_step 0 2 1 60 16 rfl w254 w707
theorem w709 : PW 0 2 1 62 8 = true := PW_step 0 2 1 61 8 rfl w193 w708
theorem w710 : PW 0 2 1 63 4 = true := PW_step 0 2 1 62 4 rfl w120 w709
theorem w711 : PW 0 2 1 64 2 = true := PW_step 0 2 1 63 2 rfl w65 w710
theorem w714 : PW 2 5 3 61 1875 = true := PW_step 2 5 3 60 1875 rfl w712 w713
theorem w716 : PW 2 5 3 62 375 = true := PW_step 2 5 3 61 375 rfl w715 w714
theorem w718 : PW 2 5 3 63 75 = true := PW_step 2 5 3 62 75 rfl w717 w716
theorem w720 : PW 2 5 3 64 15 = true := PW_step 2 5 3 63 15 rfl w719 w718
theorem w723 : W 5 3 3 = true := W_cons 5 13 3 3 rfl rfl w721 w722
theorem w725 : W 4 3 3 = true := W_cons 4 11 3 3 rfl rfl w724 w723
theorem w727 : W 3 3 3 = true := W_cons 3 7 3 3 rfl rfl w726 w725
theorem w728 : W 2 3 3 = true := W_cons 2 5 3 3 rfl rfl w720 w727
theorem w731 : PW 2 5 3 61 5625 = true := PW_step 2 5 3 60 5625 rfl w729 w730
theorem w733 : PW 2 5 3 62 1125 = true := PW_step 2 5 3 61 1125 rfl w732 w731
theorem w735 : PW 2 5 3 63 225 = true := PW_step 2 5 3 62 225 rfl w734 w733
theorem w737 : PW 2 5 3 64 45 = true := PW_step 2 5 3 63 45 rfl w736 w735
theorem w740 : W 3 9 3 = true := W_cons 3 7 9 3 rfl rfl w738 w739
theorem w741 : W 2 9 3 = true := W_cons 2 5 9 3 rfl rfl w737 w740
theorem w744 : PW 2 5 3 61 16875 = true := PW_step 2 5 3 60 16875 rfl w742 w743
theorem w746 : PW 2 5 3 62 3375 = true := PW_step 2 5 3 61 3375 rfl w745 w744
theorem w748 : PW 2 5 3 63 675 = true := PW_step 2 5 3 62 675 rfl w747 w746
theorem w750 : PW 2 5 3 64 135 = true := PW_step 2 5 3 63 135 rfl w749 w748
theorem w753 : W 7 27 3 = true := W_cons 7 19 27 3 rfl rfl w751 w752
theorem w755 : W 6 27 3 = true := W_cons 6 17 27 3 rfl rfl w754 w753
theorem w757 : W 5 27 3 = true := W_cons 5 13 27 3 rfl rfl w756 w755
theorem w759 : W 4 27 3 = true := W_cons 4 11 27 3 rfl rfl w758 w757
theorem w761 : W 3 27 3 = true := W_cons 3 7 27 3 rfl rfl w760 w759
theorem w762 : W 2 27 3 = true := W_cons 2 5 27 3 rfl rfl w750 w761
theorem w765 : PW 2 5 3 63 2025 = true := PW_step 2 5 3 62 2025 rfl w763 w764
theorem w767 : PW 2 5 3 64 405 = true := PW_step 2 5 3 63 405 rfl w766 w765
theorem w770 : W 5 81 3 = true := W_cons 5 13 81 3 rfl rfl w768 w769
theorem w772 : W 4 81 3 = true := W_cons 4 11 81 3 rfl rfl w771 w770
theorem w774 : W 3 81 3 = true := W_cons 3 7 81 3 rfl rfl w773 w772
theorem w775 : W 2 81 3 = true := W_cons 2 5 81 3 rfl rfl w767 w774
theorem w778 : W 4 243 3 = true := W_cons 4 11 243 3 rfl rfl w776 w777
theorem w780 : W 3 243 3 = true := W_cons 3 7 243 3 rfl rfl w779 w778
theorem w782 : W 2 243 3 = true := W_cons 2 5 243 3 rfl rfl w781 w780
theorem w785 : PW 2 5 3 63 18225 = true := PW_step 2 5 3 62 18225 rfl w783 w784
theorem w787 : PW 2 5 3 64 3645 = true := PW_step 2 5 3 63 3645 rfl w786 w785
theorem w790 : W 8 729 3 = true := W_cons 8 23 729 3 rfl rfl w788 w789
theorem w792 : W 7 729 3 = true := W_cons 7 19 729 3 rfl rfl w791 w790
theorem w794 : W 6 729 3 = true := W_cons 6 17 729 3 rfl rfl w793 w792
theorem w796 : W 5 729 3 = true := W_cons 5 13 729 3 rfl rfl w795 w794
theorem w798 : W 4 729 3 = true := W_cons 4 11 729 3 rfl rfl w797 w796
theorem w800 : W 3 729 3 = true := W_cons 3 7 729 3 rfl rfl w799 w798
theorem w801 : W 2 729 3 = true := W_cons 2 5 729 3 rfl rfl w787 w800
theorem w804 : W 4 2187 3 = true := W_cons 4 11 2187 3 rfl rfl w802 w803
theorem w806 : W 3 2187 3 = true := W_cons 3 7 2187 3 rfl rfl w805 w804
theorem w808 : W 2 2187 3 = true := W_cons 2 5 2187 3 rfl rfl w807 w806
theorem w811 : W 4 6561 3 = true := W_cons 4 11 6561 3 rfl rfl w809 w810
theorem w813 : W 3 6561 3 = true := W_cons 3 7 6561 3 rfl rfl w812 w811
theorem w815 : W 2 6561 3 = true := W_cons 2 5 6561 3 rfl rfl w814 w813
theorem w818 : W 8 19683 3 = true := W_cons 8 23 19683 3 rfl rfl w816 w817
theorem w820 : W 7 19683 3 = true := W_cons 7 19 19683 3 rfl rfl w819 w818
theorem w822 : W 6 19683 3 = true := W_cons 6 17 19683 3 rfl rfl w821 w820
theorem w824 : W 5 19683 3 = true := W_cons 5 13 19683 3 rfl rfl w823 w822
theorem w826 : W 4 19683 3 = true := W_cons 4 11 19683 3 rfl rfl w825 w824
theorem w828 : W 3 19683 3 = true := W_cons 3 7 19683 3 rfl rfl w827 w826
theorem w830 : W 2 19683 3 = true := W_cons 2 5 19683 3 rfl rfl w829 w828
theorem w833 : W 2 59049 3 = true := W_cons 2 5 59049 3 rfl rfl w831 w832
theorem w835 : PW 1 3 1 55 59049 = true := PW_step 1 3 1 54 59049 rfl w833 w834
theorem w836 : PW 1 3 1 56 19683 = true := PW_step 1 3 1 55 19683 rfl w830 w835
theorem w837 : PW 1 3 1 57 6561 = true := PW_step 1 3 1 56 6561 rfl w815 w836
theorem w838 : PW 1 3 1 58 2187 = true := PW_step 1 3 1 57 2187 rfl w808 w837
theorem w839 : PW 1 3 1 59 729 = true := PW_step 1 3 1 58 729 rfl w801 w838
theorem w840 : PW 1 3 1 60 243 = true := PW_step 1 3 1 59 243 rfl w782 w839
theorem w841 : PW 1 3 1 61 81 = true := PW_step 1 3 1 60 81 rfl w775 w840
theorem w842 : PW 1 3 1 62 27 = true := PW_step 1 3 1 61 27 rfl w762 w841
theorem w843 : PW 1 3 1 63 9 = true := PW_step 1 3 1 62 9 rfl w741 w842
theorem w844 : PW 1 3 1 64 3 = true := PW_step 1 3 1 63 3 rfl w728 w843
theorem w847 : W 3 5 5 = true := W_cons 3 7 5 5 rfl rfl w845 w846
theorem w850 : W 4 125 5 = true := W_cons 4 11 125 5 rfl rfl w848 w849
theorem w852 : W 3 125 5 = true := W_cons 3 7 125 5 rfl rfl w851 w850
theorem w855 : W 3 3125 5 = true := W_cons 3 7 3125 5 rfl rfl w853 w854
theorem w858 : W 3 15625 5 = true := W_cons 3 7 15625 5 rfl rfl w856 w857
theorem w860 : PW 2 5 1 59 15625 = true := PW_step 2 5 1 58 15625 rfl w858 w859
theorem w861 : PW 2 5 1 60 3125 = true := PW_step 2 5 1 59 3125 rfl w855 w860
theorem w863 : PW 2 5 1 61 625 = true := PW_step 2 5 1 60 625 rfl w862 w861
theorem w864 : PW 2 5 1 62 125 = true := PW_step 2 5 1 61 125 rfl w852 w863
theorem w866 : PW 2 5 1 63 25 = true := PW_step 2 5 1 62 25 rfl w865 w864
theorem w867 : PW 2 5 1 64 5 = true := PW_step 2 5 1 63 5 rfl w847 w866
theorem w870 : PW 3 7 1 61 2401 = true := PW_step 3 7 1 60 2401 rfl w868 w869
theorem w872 : PW 3 7 1 62 343 = true := PW_step 3 7 1 61 343 rfl w871 w870
theorem w874 : PW 3 7 1 63 49 = true := PW_step 3 7 1 62 49 rfl w873 w872
theorem w876 : PW 3 7 1 64 7 = true := PW_step 3 7 1 63 7 rfl w875 w874
theorem w879 : W 21 1 1 = true := W_cons 21 79 1 1 rfl rfl w877 w878
theorem w881 : W 20 1 1 = true := W_cons 20 73 1 1 rfl rfl w880 w879
theorem w883 : W 19 1 1 = true := W_cons 19 71 1 1 rfl rfl w882 w881
theorem w885 : W 18 1 1 = true := W_cons 18 67 1 1 rfl rfl w884 w883
theorem w887 : W 17 1 1 = true := W_cons 17 61 1 1 rfl rfl w886 w885
theorem w889 : W 16 1 1 = true := W_cons 16 59 1 1 rfl rfl w888 w887
theorem w891 : W 15 1 1 = true := W_cons 15 53 1 1 rfl rfl w890 w889
theorem w893 : W 14 1 1 = true := W_cons 14 47 1 1 rfl rfl w892 w891
theorem w895 : W 13 1 1 = true := W_cons 13 43 1 1 rfl rfl w894 w893
theorem w897 : W 12 1 1 = true := W_cons 12 41 1 1 rfl rfl w896 w895
theorem w899 : W 11 1 1 = true := W_cons 11 37 1 1 rfl rfl w898 w897
theorem w901 : W 10 1 1 = true := W_cons 10 31 1 1 rfl rfl w900 w899
theorem w903 : W 9 1 1 = true := W_cons 9 29 1 1 rfl rfl w902 w901
theorem w905 : W 8 1 1 = true := W_cons 8 23 1 1 rfl rfl w904 w903
theorem w907 : W 7 1 1 = true := W_cons 7 19 1 1 rfl rfl w906 w905
theorem w909 : W 6 1 1 = true := W_cons 6 17 1 1 rfl rfl w908 w907
theorem w911 : W 5 1 1 = true := W_cons 5 13 1 1 rfl rfl w910 w909
theorem w913 : W 4 1 1 = true := W_cons 4 11 1 1 rfl rfl w912 w911
theorem w914 : W 3 1 1 = true := W_cons 3 7 1 1 rfl rfl w876 w913
theorem w915 : W 2 1 1 = true := W_cons 2 5 1 1 rfl rfl w867 w914
theorem w916 : W 1 1 1 = true := W_cons 1 3 1 1 rfl rfl w844 w915
theorem w917 : W 0 1 1 = true := W_cons 0 2 1 1 rfl rfl w711 w916

theorem walk_all : walk Rbn LLn Tn Pl 1 1 = true := w917

theorem erdos_850_bound : ∀ x y : ℕ, x ≠ y → x ≤ 1000000 → y ≤ 1000000 →
    ¬ (x.primeFactors = y.primeFactors ∧ (x + 1).primeFactors = (y + 1).primeFactors
      ∧ (x + 2).primeFactors = (y + 2).primeFactors) :=
  bounded (Pl := Pl) (M := Ml) (Rb := 126) (N := 1000000) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by norm_num) (by norm_num) walk_all

/-- negative control: the same check rejects an impossible strengthening (lcm ≥ 4y fails at y = 2). -/
theorem neg_ctrl : okY Ml (126 * 126 * 126) 2 = true ∧ ¬ (4 * 2 ≤ Nat.lcm (Nat.lcm (bval Ml 2) (bval Ml 3)) (bval Ml 4)) := by
  decide +kernel

end Erdos850Smart

#print axioms Erdos850Smart.erdos_850_bound
