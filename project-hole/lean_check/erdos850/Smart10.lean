import Erdos850SmartLib

namespace Erdos850Smart

/-! ## Instance: N = 10000000000 (Rb = 2715, 396 primes, cost limit 20000) -/

def Pl : List ℕ := [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97, 101, 103, 107, 109, 113, 127, 131, 137, 139, 149, 151, 157, 163, 167, 173, 179, 181, 191, 193, 197, 199, 211, 223, 227, 229, 233, 239, 241, 251, 257, 263, 269, 271, 277, 281, 283, 293, 307, 311, 313, 317, 331, 337, 347, 349, 353, 359, 367, 373, 379, 383, 389, 397, 401, 409, 419, 421, 431, 433, 439, 443, 449, 457, 461, 463, 467, 479, 487, 491, 499, 503, 509, 521, 523, 541, 547, 557, 563, 569, 571, 577, 587, 593, 599, 601, 607, 613, 617, 619, 631, 641, 643, 647, 653, 659, 661, 673, 677, 683, 691, 701, 709, 719, 727, 733, 739, 743, 751, 757, 761, 769, 773, 787, 797, 809, 811, 821, 823, 827, 829, 839, 853, 857, 859, 863, 877, 881, 883, 887, 907, 911, 919, 929, 937, 941, 947, 953, 967, 971, 977, 983, 991, 997, 1009, 1013, 1019, 1021, 1031, 1033, 1039, 1049, 1051, 1061, 1063, 1069, 1087, 1091, 1093, 1097, 1103, 1109, 1117, 1123, 1129, 1151, 1153, 1163, 1171, 1181, 1187, 1193, 1201, 1213, 1217, 1223, 1229, 1231, 1237, 1249, 1259, 1277, 1279, 1283, 1289, 1291, 1297, 1301, 1303, 1307, 1319, 1321, 1327, 1361, 1367, 1373, 1381, 1399, 1409, 1423, 1427, 1429, 1433, 1439, 1447, 1451, 1453, 1459, 1471, 1481, 1483, 1487, 1489, 1493, 1499, 1511, 1523, 1531, 1543, 1549, 1553, 1559, 1567, 1571, 1579, 1583, 1597, 1601, 1607, 1609, 1613, 1619, 1621, 1627, 1637, 1657, 1663, 1667, 1669, 1693, 1697, 1699, 1709, 1721, 1723, 1733, 1741, 1747, 1753, 1759, 1777, 1783, 1787, 1789, 1801, 1811, 1823, 1831, 1847, 1861, 1867, 1871, 1873, 1877, 1879, 1889, 1901, 1907, 1913, 1931, 1933, 1949, 1951, 1973, 1979, 1987, 1993, 1997, 1999, 2003, 2011, 2017, 2027, 2029, 2039, 2053, 2063, 2069, 2081, 2083, 2087, 2089, 2099, 2111, 2113, 2129, 2131, 2137, 2141, 2143, 2153, 2161, 2179, 2203, 2207, 2213, 2221, 2237, 2239, 2243, 2251, 2267, 2269, 2273, 2281, 2287, 2293, 2297, 2309, 2311, 2333, 2339, 2341, 2347, 2351, 2357, 2371, 2377, 2381, 2383, 2389, 2393, 2399, 2411, 2417, 2423, 2437, 2441, 2447, 2459, 2467, 2473, 2477, 2503, 2521, 2531, 2539, 2543, 2549, 2551, 2557, 2579, 2591, 2593, 2609, 2617, 2621, 2633, 2647, 2657, 2659, 2663, 2671, 2677, 2683, 2687, 2689, 2693, 2699, 2707, 2711, 2713]
def Ml : ℕ := 11113550982916221362565580214604010901929317176550847059331146535942769353039437709007965549061126609491091596647699547732573966337867493918761907716151515767131111423966476233057701905511232723370539938299213119749131597830638317869463907241361491257339438932730668480987056272584770059213266325824528676010381565186987781620482633190164487765513104712159031274127236420960406773003563052739950848082744340312863506343266441231190413361385478390178565256238949910367198212843167275823751948607069328937090473385659773426611055061515438101239545098711156357892570328106139484648550927319037183554329321165892514323851422410960810007916091524713707837039363341294319440219707147788932160580195297443372582951311454318760052139671117987559926507998759340645295431621068347153760356981598829770316921103037519328202059704112168359743932387909312396308327417329187319349762394058005171121237849181998510661839315115993088020863084679754144790663560612758008423371145496797014964021695169056573029954714175460826666816024602969739184607618977011037129534125373141570301941973069250378760089082092390412585972905594137219760825818792151488655014639026440673863890
def Rbn : ℕ := 2715
def LLn : ℕ := 10000000002
def Tn : ℕ → ℕ → Bool := tst Ml (2715 * 2715 * 2715)

def W (i v r : ℕ) : Bool := walk Rbn LLn Tn (Pl.drop i) v r
def PW (i p r k w : ℕ) : Bool := pows (fun w => walk Rbn LLn Tn (Pl.drop (i + 1)) w (r * p)) p LLn k w

theorem W_cons (i p v r : ℕ) (hd : Pl.drop i = p :: Pl.drop (i + 1))
    (hc : (Nat.ble Rbn (r * p) || Nat.blt LLn (v * p)) = false)
    (h1 : PW i p r 64 (v * p) = true) (h2 : W (i + 1) v r = true) : W i v r = true := by
  unfold W PW at *
  rw [hd]
  simp only [walk, hc, Bool.cond_false, Bool.and_eq_true]
  exact ⟨h1, h2⟩

theorem PW_step (i p r k w : ℕ) (hc : Nat.blt LLn w = false)
    (h1 : walk Rbn LLn Tn (Pl.drop (i + 1)) w (r * p) = true) (h2 : PW i p r k (w * p) = true) :
    PW i p r (k + 1) w = true := by
  unfold PW at *
  simp only [pows, hc, Bool.cond_false, Bool.and_eq_true]
  exact ⟨h1, h2⟩

theorem w1 : PW 2 5 6 64 30 = true := by decide +kernel
theorem w2 : W 3 6 6 = true := by decide +kernel
theorem w3 : W 2 6 6 = true := W_cons 2 5 6 6 rfl rfl w1 w2
theorem w4 : PW 2 5 6 64 90 = true := by decide +kernel
theorem w5 : W 3 18 6 = true := by decide +kernel
theorem w6 : W 2 18 6 = true := W_cons 2 5 18 6 rfl rfl w4 w5
theorem w7 : PW 2 5 6 64 270 = true := by decide +kernel
theorem w8 : W 3 54 6 = true := by decide +kernel
theorem w9 : W 2 54 6 = true := W_cons 2 5 54 6 rfl rfl w7 w8
theorem w10 : PW 2 5 6 64 810 = true := by decide +kernel
theorem w11 : W 3 162 6 = true := by decide +kernel
theorem w12 : W 2 162 6 = true := W_cons 2 5 162 6 rfl rfl w10 w11
theorem w13 : PW 2 5 6 64 2430 = true := by decide +kernel
theorem w14 : W 3 486 6 = true := by decide +kernel
theorem w15 : W 2 486 6 = true := W_cons 2 5 486 6 rfl rfl w13 w14
theorem w16 : PW 2 5 6 64 7290 = true := by decide +kernel
theorem w17 : W 3 1458 6 = true := by decide +kernel
theorem w18 : W 2 1458 6 = true := W_cons 2 5 1458 6 rfl rfl w16 w17
theorem w19 : W 2 3188646 6 = true := by decide +kernel
theorem w20 : PW 1 3 2 51 9565938 = true := by decide +kernel
theorem w21 : PW 1 3 2 52 3188646 = true := PW_step 1 3 2 51 3188646 rfl w19 w20
theorem w22 : W 2 1062882 6 = true := by decide +kernel
theorem w23 : PW 1 3 2 53 1062882 = true := PW_step 1 3 2 52 1062882 rfl w22 w21
theorem w24 : W 2 354294 6 = true := by decide +kernel
theorem w25 : PW 1 3 2 54 354294 = true := PW_step 1 3 2 53 354294 rfl w24 w23
theorem w26 : W 2 118098 6 = true := by decide +kernel
theorem w27 : PW 1 3 2 55 118098 = true := PW_step 1 3 2 54 118098 rfl w26 w25
theorem w28 : W 2 39366 6 = true := by decide +kernel
theorem w29 : PW 1 3 2 56 39366 = true := PW_step 1 3 2 55 39366 rfl w28 w27
theorem w30 : W 2 13122 6 = true := by decide +kernel
theorem w31 : PW 1 3 2 57 13122 = true := PW_step 1 3 2 56 13122 rfl w30 w29
theorem w32 : W 2 4374 6 = true := by decide +kernel
theorem w33 : PW 1 3 2 58 4374 = true := PW_step 1 3 2 57 4374 rfl w32 w31
theorem w34 : PW 1 3 2 59 1458 = true := PW_step 1 3 2 58 1458 rfl w18 w33
theorem w35 : PW 1 3 2 60 486 = true := PW_step 1 3 2 59 486 rfl w15 w34
theorem w36 : PW 1 3 2 61 162 = true := PW_step 1 3 2 60 162 rfl w12 w35
theorem w37 : PW 1 3 2 62 54 = true := PW_step 1 3 2 61 54 rfl w9 w36
theorem w38 : PW 1 3 2 63 18 = true := PW_step 1 3 2 62 18 rfl w6 w37
theorem w39 : PW 1 3 2 64 6 = true := PW_step 1 3 2 63 6 rfl w3 w38
theorem w40 : W 3 156250 10 = true := by decide +kernel
theorem w41 : PW 2 5 2 57 781250 = true := by decide +kernel
theorem w42 : PW 2 5 2 58 156250 = true := PW_step 2 5 2 57 156250 rfl w40 w41
theorem w43 : W 3 31250 10 = true := by decide +kernel
theorem w44 : PW 2 5 2 59 31250 = true := PW_step 2 5 2 58 31250 rfl w43 w42
theorem w45 : W 3 6250 10 = true := by decide +kernel
theorem w46 : PW 2 5 2 60 6250 = true := PW_step 2 5 2 59 6250 rfl w45 w44
theorem w47 : W 3 1250 10 = true := by decide +kernel
theorem w48 : PW 2 5 2 61 1250 = true := PW_step 2 5 2 60 1250 rfl w47 w46
theorem w49 : W 3 250 10 = true := by decide +kernel
theorem w50 : PW 2 5 2 62 250 = true := PW_step 2 5 2 61 250 rfl w49 w48
theorem w51 : W 3 50 10 = true := by decide +kernel
theorem w52 : PW 2 5 2 63 50 = true := PW_step 2 5 2 62 50 rfl w51 w50
theorem w53 : W 3 10 10 = true := by decide +kernel
theorem w54 : PW 2 5 2 64 10 = true := PW_step 2 5 2 63 10 rfl w53 w52
theorem w55 : W 4 14 14 = true := by decide +kernel
theorem w56 : PW 3 7 2 63 98 = true := by decide +kernel
theorem w57 : PW 3 7 2 64 14 = true := PW_step 3 7 2 63 14 rfl w55 w56
theorem w58 : PW 5 13 2 64 26 = true := by decide +kernel
theorem w59 : W 6 2 2 = true := by decide +kernel
theorem w60 : W 5 2 2 = true := W_cons 5 13 2 2 rfl rfl w58 w59
theorem w61 : PW 4 11 2 64 22 = true := by decide +kernel
theorem w62 : W 4 2 2 = true := W_cons 4 11 2 2 rfl rfl w61 w60
theorem w63 : W 3 2 2 = true := W_cons 3 7 2 2 rfl rfl w57 w62
theorem w64 : W 2 2 2 = true := W_cons 2 5 2 2 rfl rfl w54 w63
theorem w65 : W 1 2 2 = true := W_cons 1 3 2 2 rfl rfl w39 w64
theorem w66 : PW 2 5 6 64 60 = true := by decide +kernel
theorem w67 : W 3 12 6 = true := by decide +kernel
theorem w68 : W 2 12 6 = true := W_cons 2 5 12 6 rfl rfl w66 w67
theorem w69 : PW 2 5 6 64 180 = true := by decide +kernel
theorem w70 : W 3 36 6 = true := by decide +kernel
theorem w71 : W 2 36 6 = true := W_cons 2 5 36 6 rfl rfl w69 w70
theorem w72 : PW 2 5 6 64 540 = true := by decide +kernel
theorem w73 : W 3 108 6 = true := by decide +kernel
theorem w74 : W 2 108 6 = true := W_cons 2 5 108 6 rfl rfl w72 w73
theorem w75 : PW 2 5 6 64 1620 = true := by decide +kernel
theorem w76 : W 3 324 6 = true := by decide +kernel
theorem w77 : W 2 324 6 = true := W_cons 2 5 324 6 rfl rfl w75 w76
theorem w78 : PW 2 5 6 64 4860 = true := by decide +kernel
theorem w79 : W 3 972 6 = true := by decide +kernel
theorem w80 : W 2 972 6 = true := W_cons 2 5 972 6 rfl rfl w78 w79
theorem w81 : W 2 6377292 6 = true := by decide +kernel
theorem w82 : PW 1 3 2 51 19131876 = true := by decide +kernel
theorem w83 : PW 1 3 2 52 6377292 = true := PW_step 1 3 2 51 6377292 rfl w81 w82
theorem w84 : W 2 2125764 6 = true := by decide +kernel
theorem w85 : PW 1 3 2 53 2125764 = true := PW_step 1 3 2 52 2125764 rfl w84 w83
theorem w86 : W 2 708588 6 = true := by decide +kernel
theorem w87 : PW 1 3 2 54 708588 = true := PW_step 1 3 2 53 708588 rfl w86 w85
theorem w88 : W 2 236196 6 = true := by decide +kernel
theorem w89 : PW 1 3 2 55 236196 = true := PW_step 1 3 2 54 236196 rfl w88 w87
theorem w90 : W 2 78732 6 = true := by decide +kernel
theorem w91 : PW 1 3 2 56 78732 = true := PW_step 1 3 2 55 78732 rfl w90 w89
theorem w92 : W 2 26244 6 = true := by decide +kernel
theorem w93 : PW 1 3 2 57 26244 = true := PW_step 1 3 2 56 26244 rfl w92 w91
theorem w94 : W 2 8748 6 = true := by decide +kernel
theorem w95 : PW 1 3 2 58 8748 = true := PW_step 1 3 2 57 8748 rfl w94 w93
theorem w96 : W 2 2916 6 = true := by decide +kernel
theorem w97 : PW 1 3 2 59 2916 = true := PW_step 1 3 2 58 2916 rfl w96 w95
theorem w98 : PW 1 3 2 60 972 = true := PW_step 1 3 2 59 972 rfl w80 w97
theorem w99 : PW 1 3 2 61 324 = true := PW_step 1 3 2 60 324 rfl w77 w98
theorem w100 : PW 1 3 2 62 108 = true := PW_step 1 3 2 61 108 rfl w74 w99
theorem w101 : PW 1 3 2 63 36 = true := PW_step 1 3 2 62 36 rfl w71 w100
theorem w102 : PW 1 3 2 64 12 = true := PW_step 1 3 2 63 12 rfl w68 w101
theorem w103 : W 3 62500 10 = true := by decide +kernel
theorem w104 : PW 2 5 2 58 312500 = true := by decide +kernel
theorem w105 : PW 2 5 2 59 62500 = true := PW_step 2 5 2 58 62500 rfl w103 w104
theorem w106 : W 3 12500 10 = true := by decide +kernel
theorem w107 : PW 2 5 2 60 12500 = true := PW_step 2 5 2 59 12500 rfl w106 w105
theorem w108 : W 3 2500 10 = true := by decide +kernel
theorem w109 : PW 2 5 2 61 2500 = true := PW_step 2 5 2 60 2500 rfl w108 w107
theorem w110 : W 3 500 10 = true := by decide +kernel
theorem w111 : PW 2 5 2 62 500 = true := PW_step 2 5 2 61 500 rfl w110 w109
theorem w112 : W 3 100 10 = true := by decide +kernel
theorem w113 : PW 2 5 2 63 100 = true := PW_step 2 5 2 62 100 rfl w112 w111
theorem w114 : W 3 20 10 = true := by decide +kernel
theorem w115 : PW 2 5 2 64 20 = true := PW_step 2 5 2 63 20 rfl w114 w113
theorem w116 : PW 4 11 2 64 44 = true := by decide +kernel
theorem w117 : W 5 4 2 = true := by decide +kernel
theorem w118 : W 4 4 2 = true := W_cons 4 11 4 2 rfl rfl w116 w117
theorem w119 : PW 3 7 2 64 28 = true := by decide +kernel
theorem w120 : W 3 4 2 = true := W_cons 3 7 4 2 rfl rfl w119 w118
theorem w121 : W 2 4 2 = true := W_cons 2 5 4 2 rfl rfl w115 w120
theorem w122 : W 1 4 2 = true := W_cons 1 3 4 2 rfl rfl w102 w121
theorem w123 : PW 2 5 6 64 120 = true := by decide +kernel
theorem w124 : W 3 24 6 = true := by decide +kernel
theorem w125 : W 2 24 6 = true := W_cons 2 5 24 6 rfl rfl w123 w124
theorem w126 : PW 2 5 6 64 360 = true := by decide +kernel
theorem w127 : W 3 72 6 = true := by decide +kernel
theorem w128 : W 2 72 6 = true := W_cons 2 5 72 6 rfl rfl w126 w127
theorem w129 : PW 2 5 6 64 1080 = true := by decide +kernel
theorem w130 : W 3 216 6 = true := by decide +kernel
theorem w131 : W 2 216 6 = true := W_cons 2 5 216 6 rfl rfl w129 w130
theorem w132 : PW 2 5 6 64 3240 = true := by decide +kernel
theorem w133 : W 3 648 6 = true := by decide +kernel
theorem w134 : W 2 648 6 = true := W_cons 2 5 648 6 rfl rfl w132 w133
theorem w135 : PW 2 5 6 64 9720 = true := by decide +kernel
theorem w136 : W 3 1944 6 = true := by decide +kernel
theorem w137 : W 2 1944 6 = true := W_cons 2 5 1944 6 rfl rfl w135 w136
theorem w138 : W 2 4251528 6 = true := by decide +kernel
theorem w139 : PW 1 3 2 52 12754584 = true := by decide +kernel
theorem w140 : PW 1 3 2 53 4251528 = true := PW_step 1 3 2 52 4251528 rfl w138 w139
theorem w141 : W 2 1417176 6 = true := by decide +kernel
theorem w142 : PW 1 3 2 54 1417176 = true := PW_step 1 3 2 53 1417176 rfl w141 w140
theorem w143 : W 2 472392 6 = true := by decide +kernel
theorem w144 : PW 1 3 2 55 472392 = true := PW_step 1 3 2 54 472392 rfl w143 w142
theorem w145 : W 2 157464 6 = true := by decide +kernel
theorem w146 : PW 1 3 2 56 157464 = true := PW_step 1 3 2 55 157464 rfl w145 w144
theorem w147 : W 2 52488 6 = true := by decide +kernel
theorem w148 : PW 1 3 2 57 52488 = true := PW_step 1 3 2 56 52488 rfl w147 w146
theorem w149 : W 2 17496 6 = true := by decide +kernel
theorem w150 : PW 1 3 2 58 17496 = true := PW_step 1 3 2 57 17496 rfl w149 w148
theorem w151 : W 2 5832 6 = true := by decide +kernel
theorem w152 : PW 1 3 2 59 5832 = true := PW_step 1 3 2 58 5832 rfl w151 w150
theorem w153 : PW 1 3 2 60 1944 = true := PW_step 1 3 2 59 1944 rfl w137 w152
theorem w154 : PW 1 3 2 61 648 = true := PW_step 1 3 2 60 648 rfl w134 w153
theorem w155 : PW 1 3 2 62 216 = true := PW_step 1 3 2 61 216 rfl w131 w154
theorem w156 : PW 1 3 2 63 72 = true := PW_step 1 3 2 62 72 rfl w128 w155
theorem w157 : PW 1 3 2 64 24 = true := PW_step 1 3 2 63 24 rfl w125 w156
theorem w158 : W 3 125000 10 = true := by decide +kernel
theorem w159 : PW 2 5 2 58 625000 = true := by decide +kernel
theorem w160 : PW 2 5 2 59 125000 = true := PW_step 2 5 2 58 125000 rfl w158 w159
theorem w161 : W 3 25000 10 = true := by decide +kernel
theorem w162 : PW 2 5 2 60 25000 = true := PW_step 2 5 2 59 25000 rfl w161 w160
theorem w163 : W 3 5000 10 = true := by decide +kernel
theorem w164 : PW 2 5 2 61 5000 = true := PW_step 2 5 2 60 5000 rfl w163 w162
theorem w165 : W 3 1000 10 = true := by decide +kernel
theorem w166 : PW 2 5 2 62 1000 = true := PW_step 2 5 2 61 1000 rfl w165 w164
theorem w167 : W 3 200 10 = true := by decide +kernel
theorem w168 : PW 2 5 2 63 200 = true := PW_step 2 5 2 62 200 rfl w167 w166
theorem w169 : W 3 40 10 = true := by decide +kernel
theorem w170 : PW 2 5 2 64 40 = true := PW_step 2 5 2 63 40 rfl w169 w168
theorem w171 : PW 6 17 2 64 136 = true := by decide +kernel
theorem w172 : W 7 8 2 = true := by decide +kernel
theorem w173 : W 6 8 2 = true := W_cons 6 17 8 2 rfl rfl w171 w172
theorem w174 : PW 5 13 2 64 104 = true := by decide +kernel
theorem w175 : W 5 8 2 = true := W_cons 5 13 8 2 rfl rfl w174 w173
theorem w176 : PW 4 11 2 64 88 = true := by decide +kernel
theorem w177 : W 4 8 2 = true := W_cons 4 11 8 2 rfl rfl w176 w175
theorem w178 : PW 3 7 2 64 56 = true := by decide +kernel
theorem w179 : W 3 8 2 = true := W_cons 3 7 8 2 rfl rfl w178 w177
theorem w180 : W 2 8 2 = true := W_cons 2 5 8 2 rfl rfl w170 w179
theorem w181 : W 1 8 2 = true := W_cons 1 3 8 2 rfl rfl w157 w180
theorem w182 : PW 2 5 6 64 240 = true := by decide +kernel
theorem w183 : W 3 48 6 = true := by decide +kernel
theorem w184 : W 2 48 6 = true := W_cons 2 5 48 6 rfl rfl w182 w183
theorem w185 : PW 2 5 6 64 720 = true := by decide +kernel
theorem w186 : W 3 144 6 = true := by decide +kernel
theorem w187 : W 2 144 6 = true := W_cons 2 5 144 6 rfl rfl w185 w186
theorem w188 : PW 2 5 6 64 2160 = true := by decide +kernel
theorem w189 : W 3 432 6 = true := by decide +kernel
theorem w190 : W 2 432 6 = true := W_cons 2 5 432 6 rfl rfl w188 w189
theorem w191 : PW 2 5 6 64 6480 = true := by decide +kernel
theorem w192 : W 3 1296 6 = true := by decide +kernel
theorem w193 : W 2 1296 6 = true := W_cons 2 5 1296 6 rfl rfl w191 w192
theorem w194 : W 2 2834352 6 = true := by decide +kernel
theorem w195 : PW 1 3 2 53 8503056 = true := by decide +kernel
theorem w196 : PW 1 3 2 54 2834352 = true := PW_step 1 3 2 53 2834352 rfl w194 w195
theorem w197 : W 2 944784 6 = true := by decide +kernel
theorem w198 : PW 1 3 2 55 944784 = true := PW_step 1 3 2 54 944784 rfl w197 w196
theorem w199 : W 2 314928 6 = true := by decide +kernel
theorem w200 : PW 1 3 2 56 314928 = true := PW_step 1 3 2 55 314928 rfl w199 w198
theorem w201 : W 2 104976 6 = true := by decide +kernel
theorem w202 : PW 1 3 2 57 104976 = true := PW_step 1 3 2 56 104976 rfl w201 w200
theorem w203 : W 2 34992 6 = true := by decide +kernel
theorem w204 : PW 1 3 2 58 34992 = true := PW_step 1 3 2 57 34992 rfl w203 w202
theorem w205 : W 2 11664 6 = true := by decide +kernel
theorem w206 : PW 1 3 2 59 11664 = true := PW_step 1 3 2 58 11664 rfl w205 w204
theorem w207 : W 2 3888 6 = true := by decide +kernel
theorem w208 : PW 1 3 2 60 3888 = true := PW_step 1 3 2 59 3888 rfl w207 w206
theorem w209 : PW 1 3 2 61 1296 = true := PW_step 1 3 2 60 1296 rfl w193 w208
theorem w210 : PW 1 3 2 62 432 = true := PW_step 1 3 2 61 432 rfl w190 w209
theorem w211 : PW 1 3 2 63 144 = true := PW_step 1 3 2 62 144 rfl w187 w210
theorem w212 : PW 1 3 2 64 48 = true := PW_step 1 3 2 63 48 rfl w184 w211
theorem w213 : W 3 50000 10 = true := by decide +kernel
theorem w214 : PW 2 5 2 59 250000 = true := by decide +kernel
theorem w215 : PW 2 5 2 60 50000 = true := PW_step 2 5 2 59 50000 rfl w213 w214
theorem w216 : W 3 10000 10 = true := by decide +kernel
theorem w217 : PW 2 5 2 61 10000 = true := PW_step 2 5 2 60 10000 rfl w216 w215
theorem w218 : W 3 2000 10 = true := by decide +kernel
theorem w219 : PW 2 5 2 62 2000 = true := PW_step 2 5 2 61 2000 rfl w218 w217
theorem w220 : W 3 400 10 = true := by decide +kernel
theorem w221 : PW 2 5 2 63 400 = true := PW_step 2 5 2 62 400 rfl w220 w219
theorem w222 : W 3 80 10 = true := by decide +kernel
theorem w223 : PW 2 5 2 64 80 = true := PW_step 2 5 2 63 80 rfl w222 w221
theorem w224 : PW 5 13 2 64 208 = true := by decide +kernel
theorem w225 : W 6 16 2 = true := by decide +kernel
theorem w226 : W 5 16 2 = true := W_cons 5 13 16 2 rfl rfl w224 w225
theorem w227 : PW 4 11 2 64 176 = true := by decide +kernel
theorem w228 : W 4 16 2 = true := W_cons 4 11 16 2 rfl rfl w227 w226
theorem w229 : PW 3 7 2 64 112 = true := by decide +kernel
theorem w230 : W 3 16 2 = true := W_cons 3 7 16 2 rfl rfl w229 w228
theorem w231 : W 2 16 2 = true := W_cons 2 5 16 2 rfl rfl w223 w230
theorem w232 : W 1 16 2 = true := W_cons 1 3 16 2 rfl rfl w212 w231
theorem w233 : PW 2 5 6 64 480 = true := by decide +kernel
theorem w234 : W 3 96 6 = true := by decide +kernel
theorem w235 : W 2 96 6 = true := W_cons 2 5 96 6 rfl rfl w233 w234
theorem w236 : PW 2 5 6 64 1440 = true := by decide +kernel
theorem w237 : W 3 288 6 = true := by decide +kernel
theorem w238 : W 2 288 6 = true := W_cons 2 5 288 6 rfl rfl w236 w237
theorem w239 : PW 2 5 6 64 4320 = true := by decide +kernel
theorem w240 : W 3 864 6 = true := by decide +kernel
theorem w241 : W 2 864 6 = true := W_cons 2 5 864 6 rfl rfl w239 w240
theorem w242 : W 2 5668704 6 = true := by decide +kernel
theorem w243 : PW 1 3 2 53 17006112 = true := by decide +kernel
theorem w244 : PW 1 3 2 54 5668704 = true := PW_step 1 3 2 53 5668704 rfl w242 w243
theorem w245 : W 2 1889568 6 = true := by decide +kernel
theorem w246 : PW 1 3 2 55 1889568 = true := PW_step 1 3 2 54 1889568 rfl w245 w244
theorem w247 : W 2 629856 6 = true := by decide +kernel
theorem w248 : PW 1 3 2 56 629856 = true := PW_step 1 3 2 55 629856 rfl w247 w246
theorem w249 : W 2 209952 6 = true := by decide +kernel
theorem w250 : PW 1 3 2 57 209952 = true := PW_step 1 3 2 56 209952 rfl w249 w248
theorem w251 : W 2 69984 6 = true := by decide +kernel
theorem w252 : PW 1 3 2 58 69984 = true := PW_step 1 3 2 57 69984 rfl w251 w250
theorem w253 : W 2 23328 6 = true := by decide +kernel
theorem w254 : PW 1 3 2 59 23328 = true := PW_step 1 3 2 58 23328 rfl w253 w252
theorem w255 : W 2 7776 6 = true := by decide +kernel
theorem w256 : PW 1 3 2 60 7776 = true := PW_step 1 3 2 59 7776 rfl w255 w254
theorem w257 : W 2 2592 6 = true := by decide +kernel
theorem w258 : PW 1 3 2 61 2592 = true := PW_step 1 3 2 60 2592 rfl w257 w256
theorem w259 : PW 1 3 2 62 864 = true := PW_step 1 3 2 61 864 rfl w241 w258
theorem w260 : PW 1 3 2 63 288 = true := PW_step 1 3 2 62 288 rfl w238 w259
theorem w261 : PW 1 3 2 64 96 = true := PW_step 1 3 2 63 96 rfl w235 w260
theorem w262 : W 3 100000 10 = true := by decide +kernel
theorem w263 : PW 2 5 2 59 500000 = true := by decide +kernel
theorem w264 : PW 2 5 2 60 100000 = true := PW_step 2 5 2 59 100000 rfl w262 w263
theorem w265 : W 3 20000 10 = true := by decide +kernel
theorem w266 : PW 2 5 2 61 20000 = true := PW_step 2 5 2 60 20000 rfl w265 w264
theorem w267 : W 3 4000 10 = true := by decide +kernel
theorem w268 : PW 2 5 2 62 4000 = true := PW_step 2 5 2 61 4000 rfl w267 w266
theorem w269 : W 3 800 10 = true := by decide +kernel
theorem w270 : PW 2 5 2 63 800 = true := PW_step 2 5 2 62 800 rfl w269 w268
theorem w271 : W 3 160 10 = true := by decide +kernel
theorem w272 : PW 2 5 2 64 160 = true := PW_step 2 5 2 63 160 rfl w271 w270
theorem w273 : PW 5 13 2 64 416 = true := by decide +kernel
theorem w274 : W 6 32 2 = true := by decide +kernel
theorem w275 : W 5 32 2 = true := W_cons 5 13 32 2 rfl rfl w273 w274
theorem w276 : PW 4 11 2 64 352 = true := by decide +kernel
theorem w277 : W 4 32 2 = true := W_cons 4 11 32 2 rfl rfl w276 w275
theorem w278 : PW 3 7 2 64 224 = true := by decide +kernel
theorem w279 : W 3 32 2 = true := W_cons 3 7 32 2 rfl rfl w278 w277
theorem w280 : W 2 32 2 = true := W_cons 2 5 32 2 rfl rfl w272 w279
theorem w281 : W 1 32 2 = true := W_cons 1 3 32 2 rfl rfl w261 w280
theorem w282 : PW 2 5 6 64 960 = true := by decide +kernel
theorem w283 : W 3 192 6 = true := by decide +kernel
theorem w284 : W 2 192 6 = true := W_cons 2 5 192 6 rfl rfl w282 w283
theorem w285 : PW 2 5 6 64 2880 = true := by decide +kernel
theorem w286 : W 3 576 6 = true := by decide +kernel
theorem w287 : W 2 576 6 = true := W_cons 2 5 576 6 rfl rfl w285 w286
theorem w288 : PW 2 5 6 64 8640 = true := by decide +kernel
theorem w289 : W 3 1728 6 = true := by decide +kernel
theorem w290 : W 2 1728 6 = true := W_cons 2 5 1728 6 rfl rfl w288 w289
theorem w291 : W 2 3779136 6 = true := by decide +kernel
theorem w292 : PW 1 3 2 54 11337408 = true := by decide +kernel
theorem w293 : PW 1 3 2 55 3779136 = true := PW_step 1 3 2 54 3779136 rfl w291 w292
theorem w294 : W 2 1259712 6 = true := by decide +kernel
theorem w295 : PW 1 3 2 56 1259712 = true := PW_step 1 3 2 55 1259712 rfl w294 w293
theorem w296 : W 2 419904 6 = true := by decide +kernel
theorem w297 : PW 1 3 2 57 419904 = true := PW_step 1 3 2 56 419904 rfl w296 w295
theorem w298 : W 2 139968 6 = true := by decide +kernel
theorem w299 : PW 1 3 2 58 139968 = true := PW_step 1 3 2 57 139968 rfl w298 w297
theorem w300 : W 2 46656 6 = true := by decide +kernel
theorem w301 : PW 1 3 2 59 46656 = true := PW_step 1 3 2 58 46656 rfl w300 w299
theorem w302 : W 2 15552 6 = true := by decide +kernel
theorem w303 : PW 1 3 2 60 15552 = true := PW_step 1 3 2 59 15552 rfl w302 w301
theorem w304 : W 2 5184 6 = true := by decide +kernel
theorem w305 : PW 1 3 2 61 5184 = true := PW_step 1 3 2 60 5184 rfl w304 w303
theorem w306 : PW 1 3 2 62 1728 = true := PW_step 1 3 2 61 1728 rfl w290 w305
theorem w307 : PW 1 3 2 63 576 = true := PW_step 1 3 2 62 576 rfl w287 w306
theorem w308 : PW 1 3 2 64 192 = true := PW_step 1 3 2 63 192 rfl w284 w307
theorem w309 : W 3 40000 10 = true := by decide +kernel
theorem w310 : PW 2 5 2 60 200000 = true := by decide +kernel
theorem w311 : PW 2 5 2 61 40000 = true := PW_step 2 5 2 60 40000 rfl w309 w310
theorem w312 : W 3 8000 10 = true := by decide +kernel
theorem w313 : PW 2 5 2 62 8000 = true := PW_step 2 5 2 61 8000 rfl w312 w311
theorem w314 : W 3 1600 10 = true := by decide +kernel
theorem w315 : PW 2 5 2 63 1600 = true := PW_step 2 5 2 62 1600 rfl w314 w313
theorem w316 : W 3 320 10 = true := by decide +kernel
theorem w317 : PW 2 5 2 64 320 = true := PW_step 2 5 2 63 320 rfl w316 w315
theorem w318 : PW 4 11 2 64 704 = true := by decide +kernel
theorem w319 : W 5 64 2 = true := by decide +kernel
theorem w320 : W 4 64 2 = true := W_cons 4 11 64 2 rfl rfl w318 w319
theorem w321 : PW 3 7 2 64 448 = true := by decide +kernel
theorem w322 : W 3 64 2 = true := W_cons 3 7 64 2 rfl rfl w321 w320
theorem w323 : W 2 64 2 = true := W_cons 2 5 64 2 rfl rfl w317 w322
theorem w324 : W 1 64 2 = true := W_cons 1 3 64 2 rfl rfl w308 w323
theorem w325 : PW 2 5 6 64 1920 = true := by decide +kernel
theorem w326 : W 3 384 6 = true := by decide +kernel
theorem w327 : W 2 384 6 = true := W_cons 2 5 384 6 rfl rfl w325 w326
theorem w328 : PW 2 5 6 64 5760 = true := by decide +kernel
theorem w329 : W 3 1152 6 = true := by decide +kernel
theorem w330 : W 2 1152 6 = true := W_cons 2 5 1152 6 rfl rfl w328 w329
theorem w331 : W 2 7558272 6 = true := by decide +kernel
theorem w332 : PW 1 3 2 54 22674816 = true := by decide +kernel
theorem w333 : PW 1 3 2 55 7558272 = true := PW_step 1 3 2 54 7558272 rfl w331 w332
theorem w334 : W 2 2519424 6 = true := by decide +kernel
theorem w335 : PW 1 3 2 56 2519424 = true := PW_step 1 3 2 55 2519424 rfl w334 w333
theorem w336 : W 2 839808 6 = true := by decide +kernel
theorem w337 : PW 1 3 2 57 839808 = true := PW_step 1 3 2 56 839808 rfl w336 w335
theorem w338 : W 2 279936 6 = true := by decide +kernel
theorem w339 : PW 1 3 2 58 279936 = true := PW_step 1 3 2 57 279936 rfl w338 w337
theorem w340 : W 2 93312 6 = true := by decide +kernel
theorem w341 : PW 1 3 2 59 93312 = true := PW_step 1 3 2 58 93312 rfl w340 w339
theorem w342 : W 2 31104 6 = true := by decide +kernel
theorem w343 : PW 1 3 2 60 31104 = true := PW_step 1 3 2 59 31104 rfl w342 w341
theorem w344 : W 2 10368 6 = true := by decide +kernel
theorem w345 : PW 1 3 2 61 10368 = true := PW_step 1 3 2 60 10368 rfl w344 w343
theorem w346 : W 2 3456 6 = true := by decide +kernel
theorem w347 : PW 1 3 2 62 3456 = true := PW_step 1 3 2 61 3456 rfl w346 w345
theorem w348 : PW 1 3 2 63 1152 = true := PW_step 1 3 2 62 1152 rfl w330 w347
theorem w349 : PW 1 3 2 64 384 = true := PW_step 1 3 2 63 384 rfl w327 w348
theorem w350 : W 3 80000 10 = true := by decide +kernel
theorem w351 : PW 2 5 2 60 400000 = true := by decide +kernel
theorem w352 : PW 2 5 2 61 80000 = true := PW_step 2 5 2 60 80000 rfl w350 w351
theorem w353 : W 3 16000 10 = true := by decide +kernel
theorem w354 : PW 2 5 2 62 16000 = true := PW_step 2 5 2 61 16000 rfl w353 w352
theorem w355 : W 3 3200 10 = true := by decide +kernel
theorem w356 : PW 2 5 2 63 3200 = true := PW_step 2 5 2 62 3200 rfl w355 w354
theorem w357 : W 3 640 10 = true := by decide +kernel
theorem w358 : PW 2 5 2 64 640 = true := PW_step 2 5 2 63 640 rfl w357 w356
theorem w359 : PW 4 11 2 64 1408 = true := by decide +kernel
theorem w360 : W 5 128 2 = true := by decide +kernel
theorem w361 : W 4 128 2 = true := W_cons 4 11 128 2 rfl rfl w359 w360
theorem w362 : PW 3 7 2 64 896 = true := by decide +kernel
theorem w363 : W 3 128 2 = true := W_cons 3 7 128 2 rfl rfl w362 w361
theorem w364 : W 2 128 2 = true := W_cons 2 5 128 2 rfl rfl w358 w363
theorem w365 : W 1 128 2 = true := W_cons 1 3 128 2 rfl rfl w349 w364
theorem w366 : PW 2 5 6 64 3840 = true := by decide +kernel
theorem w367 : W 3 768 6 = true := by decide +kernel
theorem w368 : W 2 768 6 = true := W_cons 2 5 768 6 rfl rfl w366 w367
theorem w369 : W 2 5038848 6 = true := by decide +kernel
theorem w370 : PW 1 3 2 55 15116544 = true := by decide +kernel
theorem w371 : PW 1 3 2 56 5038848 = true := PW_step 1 3 2 55 5038848 rfl w369 w370
theorem w372 : W 2 1679616 6 = true := by decide +kernel
theorem w373 : PW 1 3 2 57 1679616 = true := PW_step 1 3 2 56 1679616 rfl w372 w371
theorem w374 : W 2 559872 6 = true := by decide +kernel
theorem w375 : PW 1 3 2 58 559872 = true := PW_step 1 3 2 57 559872 rfl w374 w373
theorem w376 : W 2 186624 6 = true := by decide +kernel
theorem w377 : PW 1 3 2 59 186624 = true := PW_step 1 3 2 58 186624 rfl w376 w375
theorem w378 : W 2 62208 6 = true := by decide +kernel
theorem w379 : PW 1 3 2 60 62208 = true := PW_step 1 3 2 59 62208 rfl w378 w377
theorem w380 : W 2 20736 6 = true := by decide +kernel
theorem w381 : PW 1 3 2 61 20736 = true := PW_step 1 3 2 60 20736 rfl w380 w379
theorem w382 : W 2 6912 6 = true := by decide +kernel
theorem w383 : PW 1 3 2 62 6912 = true := PW_step 1 3 2 61 6912 rfl w382 w381
theorem w384 : W 2 2304 6 = true := by decide +kernel
theorem w385 : PW 1 3 2 63 2304 = true := PW_step 1 3 2 62 2304 rfl w384 w383
theorem w386 : PW 1 3 2 64 768 = true := PW_step 1 3 2 63 768 rfl w368 w385
theorem w387 : W 3 32000 10 = true := by decide +kernel
theorem w388 : PW 2 5 2 61 160000 = true := by decide +kernel
theorem w389 : PW 2 5 2 62 32000 = true := PW_step 2 5 2 61 32000 rfl w387 w388
theorem w390 : W 3 6400 10 = true := by decide +kernel
theorem w391 : PW 2 5 2 63 6400 = true := PW_step 2 5 2 62 6400 rfl w390 w389
theorem w392 : W 3 1280 10 = true := by decide +kernel
theorem w393 : PW 2 5 2 64 1280 = true := PW_step 2 5 2 63 1280 rfl w392 w391
theorem w394 : PW 4 11 2 64 2816 = true := by decide +kernel
theorem w395 : W 5 256 2 = true := by decide +kernel
theorem w396 : W 4 256 2 = true := W_cons 4 11 256 2 rfl rfl w394 w395
theorem w397 : PW 3 7 2 64 1792 = true := by decide +kernel
theorem w398 : W 3 256 2 = true := W_cons 3 7 256 2 rfl rfl w397 w396
theorem w399 : W 2 256 2 = true := W_cons 2 5 256 2 rfl rfl w393 w398
theorem w400 : W 1 256 2 = true := W_cons 1 3 256 2 rfl rfl w386 w399
theorem w401 : PW 2 5 6 64 7680 = true := by decide +kernel
theorem w402 : W 3 1536 6 = true := by decide +kernel
theorem w403 : W 2 1536 6 = true := W_cons 2 5 1536 6 rfl rfl w401 w402
theorem w404 : W 2 3359232 6 = true := by decide +kernel
theorem w405 : PW 1 3 2 56 10077696 = true := by decide +kernel
theorem w406 : PW 1 3 2 57 3359232 = true := PW_step 1 3 2 56 3359232 rfl w404 w405
theorem w407 : W 2 1119744 6 = true := by decide +kernel
theorem w408 : PW 1 3 2 58 1119744 = true := PW_step 1 3 2 57 1119744 rfl w407 w406
theorem w409 : W 2 373248 6 = true := by decide +kernel
theorem w410 : PW 1 3 2 59 373248 = true := PW_step 1 3 2 58 373248 rfl w409 w408
theorem w411 : W 2 124416 6 = true := by decide +kernel
theorem w412 : PW 1 3 2 60 124416 = true := PW_step 1 3 2 59 124416 rfl w411 w410
theorem w413 : W 2 41472 6 = true := by decide +kernel
theorem w414 : PW 1 3 2 61 41472 = true := PW_step 1 3 2 60 41472 rfl w413 w412
theorem w415 : W 2 13824 6 = true := by decide +kernel
theorem w416 : PW 1 3 2 62 13824 = true := PW_step 1 3 2 61 13824 rfl w415 w414
theorem w417 : W 2 4608 6 = true := by decide +kernel
theorem w418 : PW 1 3 2 63 4608 = true := PW_step 1 3 2 62 4608 rfl w417 w416
theorem w419 : PW 1 3 2 64 1536 = true := PW_step 1 3 2 63 1536 rfl w403 w418
theorem w420 : W 3 64000 10 = true := by decide +kernel
theorem w421 : PW 2 5 2 61 320000 = true := by decide +kernel
theorem w422 : PW 2 5 2 62 64000 = true := PW_step 2 5 2 61 64000 rfl w420 w421
theorem w423 : W 3 12800 10 = true := by decide +kernel
theorem w424 : PW 2 5 2 63 12800 = true := PW_step 2 5 2 62 12800 rfl w423 w422
theorem w425 : W 3 2560 10 = true := by decide +kernel
theorem w426 : PW 2 5 2 64 2560 = true := PW_step 2 5 2 63 2560 rfl w425 w424
theorem w427 : PW 4 11 2 64 5632 = true := by decide +kernel
theorem w428 : W 5 512 2 = true := by decide +kernel
theorem w429 : W 4 512 2 = true := W_cons 4 11 512 2 rfl rfl w427 w428
theorem w430 : PW 3 7 2 64 3584 = true := by decide +kernel
theorem w431 : W 3 512 2 = true := W_cons 3 7 512 2 rfl rfl w430 w429
theorem w432 : W 2 512 2 = true := W_cons 2 5 512 2 rfl rfl w426 w431
theorem w433 : W 1 512 2 = true := W_cons 1 3 512 2 rfl rfl w419 w432
theorem w434 : W 2 6718464 6 = true := by decide +kernel
theorem w435 : PW 1 3 2 56 20155392 = true := by decide +kernel
theorem w436 : PW 1 3 2 57 6718464 = true := PW_step 1 3 2 56 6718464 rfl w434 w435
theorem w437 : W 2 2239488 6 = true := by decide +kernel
theorem w438 : PW 1 3 2 58 2239488 = true := PW_step 1 3 2 57 2239488 rfl w437 w436
theorem w439 : W 2 746496 6 = true := by decide +kernel
theorem w440 : PW 1 3 2 59 746496 = true := PW_step 1 3 2 58 746496 rfl w439 w438
theorem w441 : W 2 248832 6 = true := by decide +kernel
theorem w442 : PW 1 3 2 60 248832 = true := PW_step 1 3 2 59 248832 rfl w441 w440
theorem w443 : W 2 82944 6 = true := by decide +kernel
theorem w444 : PW 1 3 2 61 82944 = true := PW_step 1 3 2 60 82944 rfl w443 w442
theorem w445 : W 2 27648 6 = true := by decide +kernel
theorem w446 : PW 1 3 2 62 27648 = true := PW_step 1 3 2 61 27648 rfl w445 w444
theorem w447 : W 2 9216 6 = true := by decide +kernel
theorem w448 : PW 1 3 2 63 9216 = true := PW_step 1 3 2 62 9216 rfl w447 w446
theorem w449 : W 2 3072 6 = true := by decide +kernel
theorem w450 : PW 1 3 2 64 3072 = true := PW_step 1 3 2 63 3072 rfl w449 w448
theorem w451 : W 3 128000 10 = true := by decide +kernel
theorem w452 : PW 2 5 2 61 640000 = true := by decide +kernel
theorem w453 : PW 2 5 2 62 128000 = true := PW_step 2 5 2 61 128000 rfl w451 w452
theorem w454 : W 3 25600 10 = true := by decide +kernel
theorem w455 : PW 2 5 2 63 25600 = true := PW_step 2 5 2 62 25600 rfl w454 w453
theorem w456 : W 3 5120 10 = true := by decide +kernel
theorem w457 : PW 2 5 2 64 5120 = true := PW_step 2 5 2 63 5120 rfl w456 w455
theorem w458 : PW 4 11 2 64 11264 = true := by decide +kernel
theorem w459 : W 5 1024 2 = true := by decide +kernel
theorem w460 : W 4 1024 2 = true := W_cons 4 11 1024 2 rfl rfl w458 w459
theorem w461 : PW 3 7 2 64 7168 = true := by decide +kernel
theorem w462 : W 3 1024 2 = true := W_cons 3 7 1024 2 rfl rfl w461 w460
theorem w463 : W 2 1024 2 = true := W_cons 2 5 1024 2 rfl rfl w457 w462
theorem w464 : W 1 1024 2 = true := W_cons 1 3 1024 2 rfl rfl w450 w463
theorem w465 : W 2 4478976 6 = true := by decide +kernel
theorem w466 : PW 1 3 2 57 13436928 = true := by decide +kernel
theorem w467 : PW 1 3 2 58 4478976 = true := PW_step 1 3 2 57 4478976 rfl w465 w466
theorem w468 : W 2 1492992 6 = true := by decide +kernel
theorem w469 : PW 1 3 2 59 1492992 = true := PW_step 1 3 2 58 1492992 rfl w468 w467
theorem w470 : W 2 497664 6 = true := by decide +kernel
theorem w471 : PW 1 3 2 60 497664 = true := PW_step 1 3 2 59 497664 rfl w470 w469
theorem w472 : W 2 165888 6 = true := by decide +kernel
theorem w473 : PW 1 3 2 61 165888 = true := PW_step 1 3 2 60 165888 rfl w472 w471
theorem w474 : W 2 55296 6 = true := by decide +kernel
theorem w475 : PW 1 3 2 62 55296 = true := PW_step 1 3 2 61 55296 rfl w474 w473
theorem w476 : W 2 18432 6 = true := by decide +kernel
theorem w477 : PW 1 3 2 63 18432 = true := PW_step 1 3 2 62 18432 rfl w476 w475
theorem w478 : W 2 6144 6 = true := by decide +kernel
theorem w479 : PW 1 3 2 64 6144 = true := PW_step 1 3 2 63 6144 rfl w478 w477
theorem w480 : W 3 51200 10 = true := by decide +kernel
theorem w481 : PW 2 5 2 62 256000 = true := by decide +kernel
theorem w482 : PW 2 5 2 63 51200 = true := PW_step 2 5 2 62 51200 rfl w480 w481
theorem w483 : W 3 10240 10 = true := by decide +kernel
theorem w484 : PW 2 5 2 64 10240 = true := PW_step 2 5 2 63 10240 rfl w483 w482
theorem w485 : PW 4 11 2 64 22528 = true := by decide +kernel
theorem w486 : W 5 2048 2 = true := by decide +kernel
theorem w487 : W 4 2048 2 = true := W_cons 4 11 2048 2 rfl rfl w485 w486
theorem w488 : PW 3 7 2 64 14336 = true := by decide +kernel
theorem w489 : W 3 2048 2 = true := W_cons 3 7 2048 2 rfl rfl w488 w487
theorem w490 : W 2 2048 2 = true := W_cons 2 5 2048 2 rfl rfl w484 w489
theorem w491 : W 1 2048 2 = true := W_cons 1 3 2048 2 rfl rfl w479 w490
theorem w492 : W 2 2985984 6 = true := by decide +kernel
theorem w493 : PW 1 3 2 58 8957952 = true := by decide +kernel
theorem w494 : PW 1 3 2 59 2985984 = true := PW_step 1 3 2 58 2985984 rfl w492 w493
theorem w495 : W 2 995328 6 = true := by decide +kernel
theorem w496 : PW 1 3 2 60 995328 = true := PW_step 1 3 2 59 995328 rfl w495 w494
theorem w497 : W 2 331776 6 = true := by decide +kernel
theorem w498 : PW 1 3 2 61 331776 = true := PW_step 1 3 2 60 331776 rfl w497 w496
theorem w499 : W 2 110592 6 = true := by decide +kernel
theorem w500 : PW 1 3 2 62 110592 = true := PW_step 1 3 2 61 110592 rfl w499 w498
theorem w501 : W 2 36864 6 = true := by decide +kernel
theorem w502 : PW 1 3 2 63 36864 = true := PW_step 1 3 2 62 36864 rfl w501 w500
theorem w503 : W 2 12288 6 = true := by decide +kernel
theorem w504 : PW 1 3 2 64 12288 = true := PW_step 1 3 2 63 12288 rfl w503 w502
theorem w505 : W 3 102400 10 = true := by decide +kernel
theorem w506 : PW 2 5 2 62 512000 = true := by decide +kernel
theorem w507 : PW 2 5 2 63 102400 = true := PW_step 2 5 2 62 102400 rfl w505 w506
theorem w508 : W 3 20480 10 = true := by decide +kernel
theorem w509 : PW 2 5 2 64 20480 = true := PW_step 2 5 2 63 20480 rfl w508 w507
theorem w510 : PW 5 13 2 64 53248 = true := by decide +kernel
theorem w511 : W 6 4096 2 = true := by decide +kernel
theorem w512 : W 5 4096 2 = true := W_cons 5 13 4096 2 rfl rfl w510 w511
theorem w513 : PW 4 11 2 64 45056 = true := by decide +kernel
theorem w514 : W 4 4096 2 = true := W_cons 4 11 4096 2 rfl rfl w513 w512
theorem w515 : PW 3 7 2 64 28672 = true := by decide +kernel
theorem w516 : W 3 4096 2 = true := W_cons 3 7 4096 2 rfl rfl w515 w514
theorem w517 : W 2 4096 2 = true := W_cons 2 5 4096 2 rfl rfl w509 w516
theorem w518 : W 1 4096 2 = true := W_cons 1 3 4096 2 rfl rfl w504 w517
theorem w519 : W 2 5971968 6 = true := by decide +kernel
theorem w520 : PW 1 3 2 58 17915904 = true := by decide +kernel
theorem w521 : PW 1 3 2 59 5971968 = true := PW_step 1 3 2 58 5971968 rfl w519 w520
theorem w522 : W 2 1990656 6 = true := by decide +kernel
theorem w523 : PW 1 3 2 60 1990656 = true := PW_step 1 3 2 59 1990656 rfl w522 w521
theorem w524 : W 2 663552 6 = true := by decide +kernel
theorem w525 : PW 1 3 2 61 663552 = true := PW_step 1 3 2 60 663552 rfl w524 w523
theorem w526 : W 2 221184 6 = true := by decide +kernel
theorem w527 : PW 1 3 2 62 221184 = true := PW_step 1 3 2 61 221184 rfl w526 w525
theorem w528 : W 2 73728 6 = true := by decide +kernel
theorem w529 : PW 1 3 2 63 73728 = true := PW_step 1 3 2 62 73728 rfl w528 w527
theorem w530 : W 2 24576 6 = true := by decide +kernel
theorem w531 : PW 1 3 2 64 24576 = true := PW_step 1 3 2 63 24576 rfl w530 w529
theorem w532 : W 3 40960 10 = true := by decide +kernel
theorem w533 : PW 2 5 2 63 204800 = true := by decide +kernel
theorem w534 : PW 2 5 2 64 40960 = true := PW_step 2 5 2 63 40960 rfl w532 w533
theorem w535 : PW 5 13 2 64 106496 = true := by decide +kernel
theorem w536 : W 6 8192 2 = true := by decide +kernel
theorem w537 : W 5 8192 2 = true := W_cons 5 13 8192 2 rfl rfl w535 w536
theorem w538 : PW 4 11 2 64 90112 = true := by decide +kernel
theorem w539 : W 4 8192 2 = true := W_cons 4 11 8192 2 rfl rfl w538 w537
theorem w540 : PW 3 7 2 64 57344 = true := by decide +kernel
theorem w541 : W 3 8192 2 = true := W_cons 3 7 8192 2 rfl rfl w540 w539
theorem w542 : W 2 8192 2 = true := W_cons 2 5 8192 2 rfl rfl w534 w541
theorem w543 : W 1 8192 2 = true := W_cons 1 3 8192 2 rfl rfl w531 w542
theorem w544 : W 2 3981312 6 = true := by decide +kernel
theorem w545 : PW 1 3 2 59 11943936 = true := by decide +kernel
theorem w546 : PW 1 3 2 60 3981312 = true := PW_step 1 3 2 59 3981312 rfl w544 w545
theorem w547 : W 2 1327104 6 = true := by decide +kernel
theorem w548 : PW 1 3 2 61 1327104 = true := PW_step 1 3 2 60 1327104 rfl w547 w546
theorem w549 : W 2 442368 6 = true := by decide +kernel
theorem w550 : PW 1 3 2 62 442368 = true := PW_step 1 3 2 61 442368 rfl w549 w548
theorem w551 : W 2 147456 6 = true := by decide +kernel
theorem w552 : PW 1 3 2 63 147456 = true := PW_step 1 3 2 62 147456 rfl w551 w550
theorem w553 : W 2 49152 6 = true := by decide +kernel
theorem w554 : PW 1 3 2 64 49152 = true := PW_step 1 3 2 63 49152 rfl w553 w552
theorem w555 : W 3 81920 10 = true := by decide +kernel
theorem w556 : PW 2 5 2 63 409600 = true := by decide +kernel
theorem w557 : PW 2 5 2 64 81920 = true := PW_step 2 5 2 63 81920 rfl w555 w556
theorem w558 : PW 4 11 2 64 180224 = true := by decide +kernel
theorem w559 : W 5 16384 2 = true := by decide +kernel
theorem w560 : W 4 16384 2 = true := W_cons 4 11 16384 2 rfl rfl w558 w559
theorem w561 : PW 3 7 2 64 114688 = true := by decide +kernel
theorem w562 : W 3 16384 2 = true := W_cons 3 7 16384 2 rfl rfl w561 w560
theorem w563 : W 2 16384 2 = true := W_cons 2 5 16384 2 rfl rfl w557 w562
theorem w564 : W 1 16384 2 = true := W_cons 1 3 16384 2 rfl rfl w554 w563
theorem w565 : W 2 7962624 6 = true := by decide +kernel
theorem w566 : PW 1 3 2 59 23887872 = true := by decide +kernel
theorem w567 : PW 1 3 2 60 7962624 = true := PW_step 1 3 2 59 7962624 rfl w565 w566
theorem w568 : W 2 2654208 6 = true := by decide +kernel
theorem w569 : PW 1 3 2 61 2654208 = true := PW_step 1 3 2 60 2654208 rfl w568 w567
theorem w570 : W 2 884736 6 = true := by decide +kernel
theorem w571 : PW 1 3 2 62 884736 = true := PW_step 1 3 2 61 884736 rfl w570 w569
theorem w572 : W 2 294912 6 = true := by decide +kernel
theorem w573 : PW 1 3 2 63 294912 = true := PW_step 1 3 2 62 294912 rfl w572 w571
theorem w574 : W 2 98304 6 = true := by decide +kernel
theorem w575 : PW 1 3 2 64 98304 = true := PW_step 1 3 2 63 98304 rfl w574 w573
theorem w576 : PW 3 7 2 64 229376 = true := by decide +kernel
theorem w577 : W 4 32768 2 = true := by decide +kernel
theorem w578 : W 3 32768 2 = true := W_cons 3 7 32768 2 rfl rfl w576 w577
theorem w579 : PW 2 5 2 64 163840 = true := by decide +kernel
theorem w580 : W 2 32768 2 = true := W_cons 2 5 32768 2 rfl rfl w579 w578
theorem w581 : W 1 32768 2 = true := W_cons 1 3 32768 2 rfl rfl w575 w580
theorem w582 : W 2 5308416 6 = true := by decide +kernel
theorem w583 : PW 1 3 2 60 15925248 = true := by decide +kernel
theorem w584 : PW 1 3 2 61 5308416 = true := PW_step 1 3 2 60 5308416 rfl w582 w583
theorem w585 : W 2 1769472 6 = true := by decide +kernel
theorem w586 : PW 1 3 2 62 1769472 = true := PW_step 1 3 2 61 1769472 rfl w585 w584
theorem w587 : W 2 589824 6 = true := by decide +kernel
theorem w588 : PW 1 3 2 63 589824 = true := PW_step 1 3 2 62 589824 rfl w587 w586
theorem w589 : W 2 196608 6 = true := by decide +kernel
theorem w590 : PW 1 3 2 64 196608 = true := PW_step 1 3 2 63 196608 rfl w589 w588
theorem w591 : PW 3 7 2 64 458752 = true := by decide +kernel
theorem w592 : W 4 65536 2 = true := by decide +kernel
theorem w593 : W 3 65536 2 = true := W_cons 3 7 65536 2 rfl rfl w591 w592
theorem w594 : PW 2 5 2 64 327680 = true := by decide +kernel
theorem w595 : W 2 65536 2 = true := W_cons 2 5 65536 2 rfl rfl w594 w593
theorem w596 : W 1 65536 2 = true := W_cons 1 3 65536 2 rfl rfl w590 w595
theorem w597 : W 2 3538944 6 = true := by decide +kernel
theorem w598 : PW 1 3 2 61 10616832 = true := by decide +kernel
theorem w599 : PW 1 3 2 62 3538944 = true := PW_step 1 3 2 61 3538944 rfl w597 w598
theorem w600 : W 2 1179648 6 = true := by decide +kernel
theorem w601 : PW 1 3 2 63 1179648 = true := PW_step 1 3 2 62 1179648 rfl w600 w599
theorem w602 : W 2 393216 6 = true := by decide +kernel
theorem w603 : PW 1 3 2 64 393216 = true := PW_step 1 3 2 63 393216 rfl w602 w601
theorem w604 : PW 3 7 2 64 917504 = true := by decide +kernel
theorem w605 : W 4 131072 2 = true := by decide +kernel
theorem w606 : W 3 131072 2 = true := W_cons 3 7 131072 2 rfl rfl w604 w605
theorem w607 : PW 2 5 2 64 655360 = true := by decide +kernel
theorem w608 : W 2 131072 2 = true := W_cons 2 5 131072 2 rfl rfl w607 w606
theorem w609 : W 1 131072 2 = true := W_cons 1 3 131072 2 rfl rfl w603 w608
theorem w610 : W 2 7077888 6 = true := by decide +kernel
theorem w611 : PW 1 3 2 61 21233664 = true := by decide +kernel
theorem w612 : PW 1 3 2 62 7077888 = true := PW_step 1 3 2 61 7077888 rfl w610 w611
theorem w613 : W 2 2359296 6 = true := by decide +kernel
theorem w614 : PW 1 3 2 63 2359296 = true := PW_step 1 3 2 62 2359296 rfl w613 w612
theorem w615 : W 2 786432 6 = true := by decide +kernel
theorem w616 : PW 1 3 2 64 786432 = true := PW_step 1 3 2 63 786432 rfl w615 w614
theorem w617 : PW 2 5 2 64 1310720 = true := by decide +kernel
theorem w618 : W 3 262144 2 = true := by decide +kernel
theorem w619 : W 2 262144 2 = true := W_cons 2 5 262144 2 rfl rfl w617 w618
theorem w620 : W 1 262144 2 = true := W_cons 1 3 262144 2 rfl rfl w616 w619
theorem w621 : W 2 4718592 6 = true := by decide +kernel
theorem w622 : PW 1 3 2 62 14155776 = true := by decide +kernel
theorem w623 : PW 1 3 2 63 4718592 = true := PW_step 1 3 2 62 4718592 rfl w621 w622
theorem w624 : W 2 1572864 6 = true := by decide +kernel
theorem w625 : PW 1 3 2 64 1572864 = true := PW_step 1 3 2 63 1572864 rfl w624 w623
theorem w626 : PW 2 5 2 64 2621440 = true := by decide +kernel
theorem w627 : W 3 524288 2 = true := by decide +kernel
theorem w628 : W 2 524288 2 = true := W_cons 2 5 524288 2 rfl rfl w626 w627
theorem w629 : W 1 524288 2 = true := W_cons 1 3 524288 2 rfl rfl w625 w628
theorem w630 : W 2 3145728 6 = true := by decide +kernel
theorem w631 : PW 1 3 2 63 9437184 = true := by decide +kernel
theorem w632 : PW 1 3 2 64 3145728 = true := PW_step 1 3 2 63 3145728 rfl w630 w631
theorem w633 : PW 2 5 2 64 5242880 = true := by decide +kernel
theorem w634 : W 3 1048576 2 = true := by decide +kernel
theorem w635 : W 2 1048576 2 = true := W_cons 2 5 1048576 2 rfl rfl w633 w634
theorem w636 : W 1 1048576 2 = true := W_cons 1 3 1048576 2 rfl rfl w632 w635
theorem w637 : W 2 6291456 6 = true := by decide +kernel
theorem w638 : PW 1 3 2 63 18874368 = true := by decide +kernel
theorem w639 : PW 1 3 2 64 6291456 = true := PW_step 1 3 2 63 6291456 rfl w637 w638
theorem w640 : PW 2 5 2 64 10485760 = true := by decide +kernel
theorem w641 : W 3 2097152 2 = true := by decide +kernel
theorem w642 : W 2 2097152 2 = true := W_cons 2 5 2097152 2 rfl rfl w640 w641
theorem w643 : W 1 2097152 2 = true := W_cons 1 3 2097152 2 rfl rfl w639 w642
theorem w644 : PW 2 5 2 64 20971520 = true := by decide +kernel
theorem w645 : W 3 4194304 2 = true := by decide +kernel
theorem w646 : W 2 4194304 2 = true := W_cons 2 5 4194304 2 rfl rfl w644 w645
theorem w647 : PW 1 3 2 64 12582912 = true := by decide +kernel
theorem w648 : W 1 4194304 2 = true := W_cons 1 3 4194304 2 rfl rfl w647 w646
theorem w649 : PW 3 7 2 64 58720256 = true := by decide +kernel
theorem w650 : W 4 8388608 2 = true := by decide +kernel
theorem w651 : W 3 8388608 2 = true := W_cons 3 7 8388608 2 rfl rfl w649 w650
theorem w652 : PW 2 5 2 64 41943040 = true := by decide +kernel
theorem w653 : W 2 8388608 2 = true := W_cons 2 5 8388608 2 rfl rfl w652 w651
theorem w654 : PW 1 3 2 64 25165824 = true := by decide +kernel
theorem w655 : W 1 8388608 2 = true := W_cons 1 3 8388608 2 rfl rfl w654 w653
theorem w656 : W 1 16777216 2 = true := by decide +kernel
theorem w657 : PW 0 2 1 40 33554432 = true := by decide +kernel
theorem w658 : PW 0 2 1 41 16777216 = true := PW_step 0 2 1 40 16777216 rfl w656 w657
theorem w659 : PW 0 2 1 42 8388608 = true := PW_step 0 2 1 41 8388608 rfl w655 w658
theorem w660 : PW 0 2 1 43 4194304 = true := PW_step 0 2 1 42 4194304 rfl w648 w659
theorem w661 : PW 0 2 1 44 2097152 = true := PW_step 0 2 1 43 2097152 rfl w643 w660
theorem w662 : PW 0 2 1 45 1048576 = true := PW_step 0 2 1 44 1048576 rfl w636 w661
theorem w663 : PW 0 2 1 46 524288 = true := PW_step 0 2 1 45 524288 rfl w629 w662
theorem w664 : PW 0 2 1 47 262144 = true := PW_step 0 2 1 46 262144 rfl w620 w663
theorem w665 : PW 0 2 1 48 131072 = true := PW_step 0 2 1 47 131072 rfl w609 w664
theorem w666 : PW 0 2 1 49 65536 = true := PW_step 0 2 1 48 65536 rfl w596 w665
theorem w667 : PW 0 2 1 50 32768 = true := PW_step 0 2 1 49 32768 rfl w581 w666
theorem w668 : PW 0 2 1 51 16384 = true := PW_step 0 2 1 50 16384 rfl w564 w667
theorem w669 : PW 0 2 1 52 8192 = true := PW_step 0 2 1 51 8192 rfl w543 w668
theorem w670 : PW 0 2 1 53 4096 = true := PW_step 0 2 1 52 4096 rfl w518 w669
theorem w671 : PW 0 2 1 54 2048 = true := PW_step 0 2 1 53 2048 rfl w491 w670
theorem w672 : PW 0 2 1 55 1024 = true := PW_step 0 2 1 54 1024 rfl w464 w671
theorem w673 : PW 0 2 1 56 512 = true := PW_step 0 2 1 55 512 rfl w433 w672
theorem w674 : PW 0 2 1 57 256 = true := PW_step 0 2 1 56 256 rfl w400 w673
theorem w675 : PW 0 2 1 58 128 = true := PW_step 0 2 1 57 128 rfl w365 w674
theorem w676 : PW 0 2 1 59 64 = true := PW_step 0 2 1 58 64 rfl w324 w675
theorem w677 : PW 0 2 1 60 32 = true := PW_step 0 2 1 59 32 rfl w281 w676
theorem w678 : PW 0 2 1 61 16 = true := PW_step 0 2 1 60 16 rfl w232 w677
theorem w679 : PW 0 2 1 62 8 = true := PW_step 0 2 1 61 8 rfl w181 w678
theorem w680 : PW 0 2 1 63 4 = true := PW_step 0 2 1 62 4 rfl w122 w679
theorem w681 : PW 0 2 1 64 2 = true := PW_step 0 2 1 63 2 rfl w65 w680
theorem w682 : W 3 1875 15 = true := by decide +kernel
theorem w683 : PW 2 5 3 60 9375 = true := by decide +kernel
theorem w684 : PW 2 5 3 61 1875 = true := PW_step 2 5 3 60 1875 rfl w682 w683
theorem w685 : W 3 375 15 = true := by decide +kernel
theorem w686 : PW 2 5 3 62 375 = true := PW_step 2 5 3 61 375 rfl w685 w684
theorem w687 : W 3 75 15 = true := by decide +kernel
theorem w688 : PW 2 5 3 63 75 = true := PW_step 2 5 3 62 75 rfl w687 w686
theorem w689 : W 3 15 15 = true := by decide +kernel
theorem w690 : PW 2 5 3 64 15 = true := PW_step 2 5 3 63 15 rfl w689 w688
theorem w691 : PW 3 7 3 64 21 = true := by decide +kernel
theorem w692 : W 4 3 3 = true := by decide +kernel
theorem w693 : W 3 3 3 = true := W_cons 3 7 3 3 rfl rfl w691 w692
theorem w694 : W 2 3 3 = true := W_cons 2 5 3 3 rfl rfl w690 w693
theorem w695 : W 3 5625 15 = true := by decide +kernel
theorem w696 : PW 2 5 3 60 28125 = true := by decide +kernel
theorem w697 : PW 2 5 3 61 5625 = true := PW_step 2 5 3 60 5625 rfl w695 w696
theorem w698 : W 3 1125 15 = true := by decide +kernel
theorem w699 : PW 2 5 3 62 1125 = true := PW_step 2 5 3 61 1125 rfl w698 w697
theorem w700 : W 3 225 15 = true := by decide +kernel
theorem w701 : PW 2 5 3 63 225 = true := PW_step 2 5 3 62 225 rfl w700 w699
theorem w702 : W 3 45 15 = true := by decide +kernel
theorem w703 : PW 2 5 3 64 45 = true := PW_step 2 5 3 63 45 rfl w702 w701
theorem w704 : PW 3 7 3 64 63 = true := by decide +kernel
theorem w705 : W 4 9 3 = true := by decide +kernel
theorem w706 : W 3 9 3 = true := W_cons 3 7 9 3 rfl rfl w704 w705
theorem w707 : W 2 9 3 = true := W_cons 2 5 9 3 rfl rfl w703 w706
theorem w708 : W 3 3375 15 = true := by decide +kernel
theorem w709 : PW 2 5 3 61 16875 = true := by decide +kernel
theorem w710 : PW 2 5 3 62 3375 = true := PW_step 2 5 3 61 3375 rfl w708 w709
theorem w711 : W 3 675 15 = true := by decide +kernel
theorem w712 : PW 2 5 3 63 675 = true := PW_step 2 5 3 62 675 rfl w711 w710
theorem w713 : W 3 135 15 = true := by decide +kernel
theorem w714 : PW 2 5 3 64 135 = true := PW_step 2 5 3 63 135 rfl w713 w712
theorem w715 : PW 4 11 3 64 297 = true := by decide +kernel
theorem w716 : W 5 27 3 = true := by decide +kernel
theorem w717 : W 4 27 3 = true := W_cons 4 11 27 3 rfl rfl w715 w716
theorem w718 : PW 3 7 3 64 189 = true := by decide +kernel
theorem w719 : W 3 27 3 = true := W_cons 3 7 27 3 rfl rfl w718 w717
theorem w720 : W 2 27 3 = true := W_cons 2 5 27 3 rfl rfl w714 w719
theorem w721 : W 3 2025 15 = true := by decide +kernel
theorem w722 : PW 2 5 3 62 10125 = true := by decide +kernel
theorem w723 : PW 2 5 3 63 2025 = true := PW_step 2 5 3 62 2025 rfl w721 w722
theorem w724 : W 3 405 15 = true := by decide +kernel
theorem w725 : PW 2 5 3 64 405 = true := PW_step 2 5 3 63 405 rfl w724 w723
theorem w726 : PW 3 7 3 64 567 = true := by decide +kernel
theorem w727 : W 4 81 3 = true := by decide +kernel
theorem w728 : W 3 81 3 = true := W_cons 3 7 81 3 rfl rfl w726 w727
theorem w729 : W 2 81 3 = true := W_cons 2 5 81 3 rfl rfl w725 w728
theorem w730 : W 3 6075 15 = true := by decide +kernel
theorem w731 : PW 2 5 3 62 30375 = true := by decide +kernel
theorem w732 : PW 2 5 3 63 6075 = true := PW_step 2 5 3 62 6075 rfl w730 w731
theorem w733 : W 3 1215 15 = true := by decide +kernel
theorem w734 : PW 2 5 3 64 1215 = true := PW_step 2 5 3 63 1215 rfl w733 w732
theorem w735 : PW 3 7 3 64 1701 = true := by decide +kernel
theorem w736 : W 4 243 3 = true := by decide +kernel
theorem w737 : W 3 243 3 = true := W_cons 3 7 243 3 rfl rfl w735 w736
theorem w738 : W 2 243 3 = true := W_cons 2 5 243 3 rfl rfl w734 w737
theorem w739 : W 3 3645 15 = true := by decide +kernel
theorem w740 : PW 2 5 3 63 18225 = true := by decide +kernel
theorem w741 : PW 2 5 3 64 3645 = true := PW_step 2 5 3 63 3645 rfl w739 w740
theorem w742 : PW 3 7 3 64 5103 = true := by decide +kernel
theorem w743 : W 4 729 3 = true := by decide +kernel
theorem w744 : W 3 729 3 = true := W_cons 3 7 729 3 rfl rfl w742 w743
theorem w745 : W 2 729 3 = true := W_cons 2 5 729 3 rfl rfl w741 w744
theorem w746 : PW 3 7 3 64 15309 = true := by decide +kernel
theorem w747 : W 4 2187 3 = true := by decide +kernel
theorem w748 : W 3 2187 3 = true := W_cons 3 7 2187 3 rfl rfl w746 w747
theorem w749 : PW 2 5 3 64 10935 = true := by decide +kernel
theorem w750 : W 2 2187 3 = true := W_cons 2 5 2187 3 rfl rfl w749 w748
theorem w751 : PW 3 7 3 64 45927 = true := by decide +kernel
theorem w752 : W 4 6561 3 = true := by decide +kernel
theorem w753 : W 3 6561 3 = true := W_cons 3 7 6561 3 rfl rfl w751 w752
theorem w754 : PW 2 5 3 64 32805 = true := by decide +kernel
theorem w755 : W 2 6561 3 = true := W_cons 2 5 6561 3 rfl rfl w754 w753
theorem w756 : PW 3 7 3 64 137781 = true := by decide +kernel
theorem w757 : W 4 19683 3 = true := by decide +kernel
theorem w758 : W 3 19683 3 = true := W_cons 3 7 19683 3 rfl rfl w756 w757
theorem w759 : PW 2 5 3 64 98415 = true := by decide +kernel
theorem w760 : W 2 19683 3 = true := W_cons 2 5 19683 3 rfl rfl w759 w758
theorem w761 : PW 2 5 3 64 295245 = true := by decide +kernel
theorem w762 : W 3 59049 3 = true := by decide +kernel
theorem w763 : W 2 59049 3 = true := W_cons 2 5 59049 3 rfl rfl w761 w762
theorem w764 : PW 2 5 3 64 885735 = true := by decide +kernel
theorem w765 : W 3 177147 3 = true := by decide +kernel
theorem w766 : W 2 177147 3 = true := W_cons 2 5 177147 3 rfl rfl w764 w765
theorem w767 : PW 2 5 3 64 2657205 = true := by decide +kernel
theorem w768 : W 3 531441 3 = true := by decide +kernel
theorem w769 : W 2 531441 3 = true := W_cons 2 5 531441 3 rfl rfl w767 w768
theorem w770 : W 2 14348907 3 = true := by decide +kernel
theorem w771 : PW 1 3 1 49 43046721 = true := by decide +kernel
theorem w772 : PW 1 3 1 50 14348907 = true := PW_step 1 3 1 49 14348907 rfl w770 w771
theorem w773 : W 2 4782969 3 = true := by decide +kernel
theorem w774 : PW 1 3 1 51 4782969 = true := PW_step 1 3 1 50 4782969 rfl w773 w772
theorem w775 : W 2 1594323 3 = true := by decide +kernel
theorem w776 : PW 1 3 1 52 1594323 = true := PW_step 1 3 1 51 1594323 rfl w775 w774
theorem w777 : PW 1 3 1 53 531441 = true := PW_step 1 3 1 52 531441 rfl w769 w776
theorem w778 : PW 1 3 1 54 177147 = true := PW_step 1 3 1 53 177147 rfl w766 w777
theorem w779 : PW 1 3 1 55 59049 = true := PW_step 1 3 1 54 59049 rfl w763 w778
theorem w780 : PW 1 3 1 56 19683 = true := PW_step 1 3 1 55 19683 rfl w760 w779
theorem w781 : PW 1 3 1 57 6561 = true := PW_step 1 3 1 56 6561 rfl w755 w780
theorem w782 : PW 1 3 1 58 2187 = true := PW_step 1 3 1 57 2187 rfl w750 w781
theorem w783 : PW 1 3 1 59 729 = true := PW_step 1 3 1 58 729 rfl w745 w782
theorem w784 : PW 1 3 1 60 243 = true := PW_step 1 3 1 59 243 rfl w738 w783
theorem w785 : PW 1 3 1 61 81 = true := PW_step 1 3 1 60 81 rfl w729 w784
theorem w786 : PW 1 3 1 62 27 = true := PW_step 1 3 1 61 27 rfl w720 w785
theorem w787 : PW 1 3 1 63 9 = true := PW_step 1 3 1 62 9 rfl w707 w786
theorem w788 : PW 1 3 1 64 3 = true := PW_step 1 3 1 63 3 rfl w694 w787
theorem w789 : W 3 390625 5 = true := by decide +kernel
theorem w790 : PW 2 5 1 56 1953125 = true := by decide +kernel
theorem w791 : PW 2 5 1 57 390625 = true := PW_step 2 5 1 56 390625 rfl w789 w790
theorem w792 : W 3 78125 5 = true := by decide +kernel
theorem w793 : PW 2 5 1 58 78125 = true := PW_step 2 5 1 57 78125 rfl w792 w791
theorem w794 : W 3 15625 5 = true := by decide +kernel
theorem w795 : PW 2 5 1 59 15625 = true := PW_step 2 5 1 58 15625 rfl w794 w793
theorem w796 : W 3 3125 5 = true := by decide +kernel
theorem w797 : PW 2 5 1 60 3125 = true := PW_step 2 5 1 59 3125 rfl w796 w795
theorem w798 : W 3 625 5 = true := by decide +kernel
theorem w799 : PW 2 5 1 61 625 = true := PW_step 2 5 1 60 625 rfl w798 w797
theorem w800 : W 3 125 5 = true := by decide +kernel
theorem w801 : PW 2 5 1 62 125 = true := PW_step 2 5 1 61 125 rfl w800 w799
theorem w802 : W 3 25 5 = true := by decide +kernel
theorem w803 : PW 2 5 1 63 25 = true := PW_step 2 5 1 62 25 rfl w802 w801
theorem w804 : W 3 5 5 = true := by decide +kernel
theorem w805 : PW 2 5 1 64 5 = true := PW_step 2 5 1 63 5 rfl w804 w803
theorem w806 : W 4 16807 7 = true := by decide +kernel
theorem w807 : PW 3 7 1 59 117649 = true := by decide +kernel
theorem w808 : PW 3 7 1 60 16807 = true := PW_step 3 7 1 59 16807 rfl w806 w807
theorem w809 : W 4 2401 7 = true := by decide +kernel
theorem w810 : PW 3 7 1 61 2401 = true := PW_step 3 7 1 60 2401 rfl w809 w808
theorem w811 : W 4 343 7 = true := by decide +kernel
theorem w812 : PW 3 7 1 62 343 = true := PW_step 3 7 1 61 343 rfl w811 w810
theorem w813 : W 4 49 7 = true := by decide +kernel
theorem w814 : PW 3 7 1 63 49 = true := PW_step 3 7 1 62 49 rfl w813 w812
theorem w815 : W 4 7 7 = true := by decide +kernel
theorem w816 : PW 3 7 1 64 7 = true := PW_step 3 7 1 63 7 rfl w815 w814
theorem w817 : W 5 11 11 = true := by decide +kernel
theorem w818 : PW 4 11 1 63 121 = true := by decide +kernel
theorem w819 : PW 4 11 1 64 11 = true := PW_step 4 11 1 63 11 rfl w817 w818
theorem w820 : PW 48 227 1 64 227 = true := by decide +kernel
theorem w821 : W 49 1 1 = true := by decide +kernel
theorem w822 : W 48 1 1 = true := W_cons 48 227 1 1 rfl rfl w820 w821
theorem w823 : PW 47 223 1 64 223 = true := by decide +kernel
theorem w824 : W 47 1 1 = true := W_cons 47 223 1 1 rfl rfl w823 w822
theorem w825 : PW 46 211 1 64 211 = true := by decide +kernel
theorem w826 : W 46 1 1 = true := W_cons 46 211 1 1 rfl rfl w825 w824
theorem w827 : PW 45 199 1 64 199 = true := by decide +kernel
theorem w828 : W 45 1 1 = true := W_cons 45 199 1 1 rfl rfl w827 w826
theorem w829 : PW 44 197 1 64 197 = true := by decide +kernel
theorem w830 : W 44 1 1 = true := W_cons 44 197 1 1 rfl rfl w829 w828
theorem w831 : PW 43 193 1 64 193 = true := by decide +kernel
theorem w832 : W 43 1 1 = true := W_cons 43 193 1 1 rfl rfl w831 w830
theorem w833 : PW 42 191 1 64 191 = true := by decide +kernel
theorem w834 : W 42 1 1 = true := W_cons 42 191 1 1 rfl rfl w833 w832
theorem w835 : PW 41 181 1 64 181 = true := by decide +kernel
theorem w836 : W 41 1 1 = true := W_cons 41 181 1 1 rfl rfl w835 w834
theorem w837 : PW 40 179 1 64 179 = true := by decide +kernel
theorem w838 : W 40 1 1 = true := W_cons 40 179 1 1 rfl rfl w837 w836
theorem w839 : PW 39 173 1 64 173 = true := by decide +kernel
theorem w840 : W 39 1 1 = true := W_cons 39 173 1 1 rfl rfl w839 w838
theorem w841 : PW 38 167 1 64 167 = true := by decide +kernel
theorem w842 : W 38 1 1 = true := W_cons 38 167 1 1 rfl rfl w841 w840
theorem w843 : PW 37 163 1 64 163 = true := by decide +kernel
theorem w844 : W 37 1 1 = true := W_cons 37 163 1 1 rfl rfl w843 w842
theorem w845 : PW 36 157 1 64 157 = true := by decide +kernel
theorem w846 : W 36 1 1 = true := W_cons 36 157 1 1 rfl rfl w845 w844
theorem w847 : PW 35 151 1 64 151 = true := by decide +kernel
theorem w848 : W 35 1 1 = true := W_cons 35 151 1 1 rfl rfl w847 w846
theorem w849 : PW 34 149 1 64 149 = true := by decide +kernel
theorem w850 : W 34 1 1 = true := W_cons 34 149 1 1 rfl rfl w849 w848
theorem w851 : PW 33 139 1 64 139 = true := by decide +kernel
theorem w852 : W 33 1 1 = true := W_cons 33 139 1 1 rfl rfl w851 w850
theorem w853 : PW 32 137 1 64 137 = true := by decide +kernel
theorem w854 : W 32 1 1 = true := W_cons 32 137 1 1 rfl rfl w853 w852
theorem w855 : PW 31 131 1 64 131 = true := by decide +kernel
theorem w856 : W 31 1 1 = true := W_cons 31 131 1 1 rfl rfl w855 w854
theorem w857 : PW 30 127 1 64 127 = true := by decide +kernel
theorem w858 : W 30 1 1 = true := W_cons 30 127 1 1 rfl rfl w857 w856
theorem w859 : PW 29 113 1 64 113 = true := by decide +kernel
theorem w860 : W 29 1 1 = true := W_cons 29 113 1 1 rfl rfl w859 w858
theorem w861 : PW 28 109 1 64 109 = true := by decide +kernel
theorem w862 : W 28 1 1 = true := W_cons 28 109 1 1 rfl rfl w861 w860
theorem w863 : PW 27 107 1 64 107 = true := by decide +kernel
theorem w864 : W 27 1 1 = true := W_cons 27 107 1 1 rfl rfl w863 w862
theorem w865 : PW 26 103 1 64 103 = true := by decide +kernel
theorem w866 : W 26 1 1 = true := W_cons 26 103 1 1 rfl rfl w865 w864
theorem w867 : PW 25 101 1 64 101 = true := by decide +kernel
theorem w868 : W 25 1 1 = true := W_cons 25 101 1 1 rfl rfl w867 w866
theorem w869 : PW 24 97 1 64 97 = true := by decide +kernel
theorem w870 : W 24 1 1 = true := W_cons 24 97 1 1 rfl rfl w869 w868
theorem w871 : PW 23 89 1 64 89 = true := by decide +kernel
theorem w872 : W 23 1 1 = true := W_cons 23 89 1 1 rfl rfl w871 w870
theorem w873 : PW 22 83 1 64 83 = true := by decide +kernel
theorem w874 : W 22 1 1 = true := W_cons 22 83 1 1 rfl rfl w873 w872
theorem w875 : PW 21 79 1 64 79 = true := by decide +kernel
theorem w876 : W 21 1 1 = true := W_cons 21 79 1 1 rfl rfl w875 w874
theorem w877 : PW 20 73 1 64 73 = true := by decide +kernel
theorem w878 : W 20 1 1 = true := W_cons 20 73 1 1 rfl rfl w877 w876
theorem w879 : PW 19 71 1 64 71 = true := by decide +kernel
theorem w880 : W 19 1 1 = true := W_cons 19 71 1 1 rfl rfl w879 w878
theorem w881 : PW 18 67 1 64 67 = true := by decide +kernel
theorem w882 : W 18 1 1 = true := W_cons 18 67 1 1 rfl rfl w881 w880
theorem w883 : PW 17 61 1 64 61 = true := by decide +kernel
theorem w884 : W 17 1 1 = true := W_cons 17 61 1 1 rfl rfl w883 w882
theorem w885 : PW 16 59 1 64 59 = true := by decide +kernel
theorem w886 : W 16 1 1 = true := W_cons 16 59 1 1 rfl rfl w885 w884
theorem w887 : PW 15 53 1 64 53 = true := by decide +kernel
theorem w888 : W 15 1 1 = true := W_cons 15 53 1 1 rfl rfl w887 w886
theorem w889 : PW 14 47 1 64 47 = true := by decide +kernel
theorem w890 : W 14 1 1 = true := W_cons 14 47 1 1 rfl rfl w889 w888
theorem w891 : PW 13 43 1 64 43 = true := by decide +kernel
theorem w892 : W 13 1 1 = true := W_cons 13 43 1 1 rfl rfl w891 w890
theorem w893 : PW 12 41 1 64 41 = true := by decide +kernel
theorem w894 : W 12 1 1 = true := W_cons 12 41 1 1 rfl rfl w893 w892
theorem w895 : PW 11 37 1 64 37 = true := by decide +kernel
theorem w896 : W 11 1 1 = true := W_cons 11 37 1 1 rfl rfl w895 w894
theorem w897 : PW 10 31 1 64 31 = true := by decide +kernel
theorem w898 : W 10 1 1 = true := W_cons 10 31 1 1 rfl rfl w897 w896
theorem w899 : PW 9 29 1 64 29 = true := by decide +kernel
theorem w900 : W 9 1 1 = true := W_cons 9 29 1 1 rfl rfl w899 w898
theorem w901 : PW 8 23 1 64 23 = true := by decide +kernel
theorem w902 : W 8 1 1 = true := W_cons 8 23 1 1 rfl rfl w901 w900
theorem w903 : PW 7 19 1 64 19 = true := by decide +kernel
theorem w904 : W 7 1 1 = true := W_cons 7 19 1 1 rfl rfl w903 w902
theorem w905 : PW 6 17 1 64 17 = true := by decide +kernel
theorem w906 : W 6 1 1 = true := W_cons 6 17 1 1 rfl rfl w905 w904
theorem w907 : PW 5 13 1 64 13 = true := by decide +kernel
theorem w908 : W 5 1 1 = true := W_cons 5 13 1 1 rfl rfl w907 w906
theorem w909 : W 4 1 1 = true := W_cons 4 11 1 1 rfl rfl w819 w908
theorem w910 : W 3 1 1 = true := W_cons 3 7 1 1 rfl rfl w816 w909
theorem w911 : W 2 1 1 = true := W_cons 2 5 1 1 rfl rfl w805 w910
theorem w912 : W 1 1 1 = true := W_cons 1 3 1 1 rfl rfl w788 w911
theorem w913 : W 0 1 1 = true := W_cons 0 2 1 1 rfl rfl w681 w912

theorem walk_all : walk Rbn LLn Tn Pl 1 1 = true := w913

theorem erdos_850_bound : ∀ x y : ℕ, x ≠ y → x ≤ 10000000000 → y ≤ 10000000000 →
    ¬ (x.primeFactors = y.primeFactors ∧ (x + 1).primeFactors = (y + 1).primeFactors
      ∧ (x + 2).primeFactors = (y + 2).primeFactors) :=
  bounded (Pl := Pl) (M := Ml) (Rb := 2715) (N := 10000000000) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by norm_num) (by norm_num) walk_all

/-- negative control: the same check rejects an impossible strengthening (lcm ≥ 4y fails at y = 2). -/
theorem neg_ctrl : okY Ml (2715 * 2715 * 2715) 2 = true ∧ ¬ (4 * 2 ≤ Nat.lcm (Nat.lcm (bval Ml 2) (bval Ml 3)) (bval Ml 4)) := by
  decide +kernel

end Erdos850Smart

#print axioms Erdos850Smart.erdos_850_bound
