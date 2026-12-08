import CensusLib

/-!
# Benelux pairs of both kinds below `N` are exactly an explicit list (certificate, second half)

For every census member `y` the kernel
* certifies the exact radicals `Q = rad y`, `P = rad (y+1)` (`okR`: squarefree divisor `b` of `n` with `n ∣ b^64`);
* tries every `t` with `x = y − t·PQ` (kind 1) and `x = t·PQ − y − 1` (kind 2) up to `2y/PQ + 2`, and for each `x`
  satisfying the radical conditions checks that `(kind, x, y)` is in the list.
`pairs_complete` then says: every pair `(x, y)` with `x < y ≤ N` of either kind is in the list.
-/

namespace Erdos850Smart

/-- If the primes of `n` are among the primes of `b` and `n < 2^64`, then `n ∣ b^64`. -/
theorem dvd_pow64 {n b : ℕ} (hn : 0 < n) (hb : 0 < b) (hlt : n < 2 ^ 64)
    (hs : n.primeFactors ⊆ b.primeFactors) : n ∣ b ^ 64 := by
  rw [← Nat.factorization_le_iff_dvd hn.ne' (pow_ne_zero _ hb.ne'), Finsupp.le_def]
  intro p
  by_cases hp : p.Prime
  · by_cases hpn : p ∣ n
    · have hpb : p ∣ b := Nat.mem_primeFactors.mp (hs (Nat.mem_primeFactors.mpr ⟨hp, hpn, hn.ne'⟩)) |>.2.1
      have h1 : 1 ≤ b.factorization p := (hp.dvd_iff_one_le_factorization hb.ne').mp hpb
      have h2 : p ^ n.factorization p ∣ n := Nat.ordProj_dvd n p
      have h3 : p ^ n.factorization p ≤ n := Nat.le_of_dvd hn h2
      have h4 : 2 ^ n.factorization p ≤ p ^ n.factorization p := Nat.pow_le_pow_left hp.two_le _
      have h5 : n.factorization p < 64 := by
        by_contra hge
        push Not at hge
        have : 2 ^ 64 ≤ 2 ^ n.factorization p := Nat.pow_le_pow_right (by norm_num) hge
        omega
      rw [Nat.factorization_pow]
      simp only [Finsupp.smul_apply, smul_eq_mul]
      nlinarith
    · simp [Nat.factorization_eq_zero_of_not_dvd hpn]
  · simp [Nat.factorization_eq_zero_of_not_prime n hp]

theorem primeFactors_rad (n : ℕ) : (rad n).primeFactors = n.primeFactors := by
  unfold rad
  exact Nat.primeFactors_prod (fun p hp => Nat.prime_of_mem_primeFactors hp)

def okR (M R3 n : ℕ) : Bool := okN M R3 n && Nat.beq (bval M n ^ 64 % n) 0

theorem okR_sound {Rb M R3 : ℕ} (hM : Squarefree M) (hMc : ∀ q, q.Prime → q < Rb → q ∣ M)
    (hR3 : R3 ≤ Rb * Rb * Rb) {n : ℕ} (hn : 0 < n) (h : okR M R3 n = true) : bval M n = rad n := by
  simp only [okR, Bool.and_eq_true, Nat.beq_eq] at h
  obtain ⟨hN, hd⟩ := h
  obtain ⟨s, d⟩ := okN_sound hM hMc hR3 hn hN
  have hnb : n ∣ bval M n ^ 64 := Nat.dvd_of_mod_eq_zero hd
  have h1 : bval M n ∣ rad n := sqf_dvd_rad s hn.ne' d
  have h2 : rad n ∣ bval M n := by
    unfold rad
    apply Finset.prod_primes_dvd
    · intro a ha; exact (Nat.prime_of_mem_primeFactors ha).prime
    · intro a ha
      have hap : a.Prime := Nat.prime_of_mem_primeFactors ha
      have han : a ∣ n := Nat.dvd_of_mem_primeFactors ha
      exact hap.prime.dvd_of_dvd_pow (dvd_trans han hnb)
  exact Nat.dvd_antisymm h1 h2

def isP1 (Q P x y : ℕ) : Bool :=
  Nat.ble 1 x && Nat.blt x y && Nat.beq (x % Q) 0 && Nat.beq (Q ^ 64 % x) 0 &&
    Nat.beq ((x + 1) % P) 0 && Nat.beq (P ^ 64 % (x + 1)) 0

def isP2 (Q P x y : ℕ) : Bool :=
  Nat.ble 1 x && Nat.blt x y && Nat.beq (x % P) 0 && Nat.beq (P ^ 64 % x) 0 &&
    Nat.beq ((x + 1) % Q) 0 && Nat.beq (Q ^ 64 % (x + 1)) 0

theorem isP1_of_pair {x y : ℕ} (hx : 1 ≤ x) (hxy : x < y) (hy : y < 2 ^ 64)
    (h0 : x.primeFactors = y.primeFactors) (h1 : (x + 1).primeFactors = (y + 1).primeFactors) :
    isP1 (rad y) (rad (y + 1)) x y = true := by
  have rx : rad x = rad y := by unfold rad; rw [h0]
  have rx1 : rad (x + 1) = rad (y + 1) := by unfold rad; rw [h1]
  simp only [isP1, Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq, Nat.beq_eq]
  refine ⟨⟨⟨⟨⟨hx, hxy⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩
  · rw [← rx]; exact Nat.mod_eq_zero_of_dvd (rad_dvd x)
  · apply Nat.mod_eq_zero_of_dvd
    apply dvd_pow64 (by omega) (rad_pos y) (by omega)
    rw [primeFactors_rad, h0]
  · rw [← rx1]; exact Nat.mod_eq_zero_of_dvd (rad_dvd (x + 1))
  · apply Nat.mod_eq_zero_of_dvd
    apply dvd_pow64 (by omega) (rad_pos _) (by omega)
    rw [primeFactors_rad, h1]

theorem isP2_of_pair {x y : ℕ} (hx : 1 ≤ x) (hxy : x < y) (hy : y + 1 < 2 ^ 64)
    (h0 : x.primeFactors = (y + 1).primeFactors) (h1 : (x + 1).primeFactors = y.primeFactors) :
    isP2 (rad y) (rad (y + 1)) x y = true := by
  have rx : rad x = rad (y + 1) := by unfold rad; rw [h0]
  have rx1 : rad (x + 1) = rad y := by unfold rad; rw [h1]
  simp only [isP2, Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq, Nat.beq_eq]
  refine ⟨⟨⟨⟨⟨hx, hxy⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩
  · rw [← rx]; exact Nat.mod_eq_zero_of_dvd (rad_dvd x)
  · apply Nat.mod_eq_zero_of_dvd
    apply dvd_pow64 (by omega) (rad_pos _) (by omega)
    rw [primeFactors_rad, h0]
  · rw [← rx1]; exact Nat.mod_eq_zero_of_dvd (rad_dvd (x + 1))
  · apply Nat.mod_eq_zero_of_dvd
    apply dvd_pow64 (by omega) (rad_pos y) (by omega)
    rw [primeFactors_rad, h1]

theorem benelux1_dvd {x y : ℕ} (hxy : x < y)
    (h0 : x.primeFactors = y.primeFactors) (h1 : (x + 1).primeFactors = (y + 1).primeFactors) :
    rad y * rad (y + 1) ∣ y - x := by
  have a : rad y ∣ y - x := by simpa using rad_dvd_sub (i := 0) hxy (by simpa using h0)
  have b : rad (y + 1) ∣ y - x := rad_dvd_sub (i := 1) hxy h1
  exact (coprime_rad_succ y).mul_dvd_of_dvd_of_dvd a b

theorem benelux2_dvd {x y : ℕ} (hxy : x < y)
    (h0 : x.primeFactors = (y + 1).primeFactors) (h1 : (x + 1).primeFactors = y.primeFactors) :
    rad y * rad (y + 1) ∣ x + y + 1 := by
  have hr0 : rad (y + 1) = rad x := by unfold rad; rw [h0]
  have hr1 : rad y = rad (x + 1) := by unfold rad; rw [h1]
  have hP : rad (y + 1) ∣ x + y + 1 := by
    have h2 : rad (y + 1) ∣ x := by rw [hr0]; exact rad_dvd x
    have := Nat.dvd_add h2 (rad_dvd (y + 1))
    rwa [show x + (y + 1) = x + y + 1 by omega] at this
  have hQ : rad y ∣ x + y + 1 := by
    have h2 : rad y ∣ x + 1 := by rw [hr1]; exact rad_dvd _
    have := Nat.dvd_add h2 (rad_dvd y)
    rwa [show x + 1 + y = x + y + 1 by omega] at this
  exact (coprime_rad_succ y).mul_dvd_of_dvd_of_dvd hQ hP


/-! ## Search over the progression and the final theorem -/

def memP (Ps : List (ℕ × ℕ × ℕ)) (k x y : ℕ) : Bool :=
  Ps.any (fun a => Nat.beq a.1 k && Nat.beq a.2.1 x && Nat.beq a.2.2 y)

theorem memP_sound {Ps : List (ℕ × ℕ × ℕ)} {k x y : ℕ} (h : memP Ps k x y = true) :
    (k, x, y) ∈ Ps := by
  unfold memP at h
  rw [List.any_eq_true] at h
  obtain ⟨a, ha, hb⟩ := h
  simp only [Bool.and_eq_true, Nat.beq_eq] at hb
  obtain ⟨⟨h1, h2⟩, h3⟩ := hb
  have : a = (k, x, y) := Prod.ext h1 (Prod.ext h2 h3)
  exact this ▸ ha

def loopT (f : ℕ → Bool) : ℕ → ℕ → Bool
  | 0, _ => true
  | k + 1, t => f t && loopT f k (t + 1)

theorem loopT_sound (f : ℕ → Bool) :
    ∀ k t, loopT f k t = true → ∀ s, t ≤ s → s < t + k → f s = true := by
  intro k
  induction k with
  | zero => intro t _ s h1 h2; omega
  | succ k ih =>
    intro t h s h1 h2
    unfold loopT at h
    rw [Bool.and_eq_true] at h
    rcases Nat.eq_or_lt_of_le h1 with rfl | hlt
    · exact h.1
    · exact ih (t + 1) h.2 s hlt (by omega)

def pairTest (Ps : List (ℕ × ℕ × ℕ)) (Q P y t : ℕ) : Bool :=
  (!(Nat.blt (t * (Q * P)) y && isP1 Q P (y - t * (Q * P)) y) || memP Ps 1 (y - t * (Q * P)) y) &&
  (!(Nat.ble (y + 2) (t * (Q * P)) && isP2 Q P (t * (Q * P) - y - 1) y) ||
    memP Ps 2 (t * (Q * P) - y - 1) y)

def okPairs (M R3 : ℕ) (Ps : List (ℕ × ℕ × ℕ)) (y : ℕ) : Bool :=
  okR M R3 y && okR M R3 (y + 1) &&
    loopT (pairTest Ps (bval M y) (bval M (y + 1)) y) (2 * y / (bval M y * bval M (y + 1)) + 2) 1

theorem pairs_complete {Rb M R3 N : ℕ} {Ls : List ℕ} {Ps : List (ℕ × ℕ × ℕ)}
    (hM : Squarefree M) (hMc : ∀ q, q.Prime → q < Rb → q ∣ M) (hR3 : R3 ≤ Rb * Rb * Rb)
    (hL : N + 1 < 2 ^ 64)
    (hcen : ∀ y, 1 ≤ y → y ≤ N → rad y * rad (y + 1) ≤ 2 * y → y ∈ Ls)
    (hall : Ls.all (okPairs M R3 Ps) = true) :
    ∀ x y, 1 ≤ x → x < y → y ≤ N →
      ((x.primeFactors = y.primeFactors ∧ (x + 1).primeFactors = (y + 1).primeFactors →
          (1, x, y) ∈ Ps) ∧
       (x.primeFactors = (y + 1).primeFactors ∧ (x + 1).primeFactors = y.primeFactors →
          (2, x, y) ∈ Ps)) := by
  intro x y hx hxy hyN
  -- unpack the certificate at y, once y is known to be in the census
  have unpack : y ∈ Ls → loopT (pairTest Ps (rad y) (rad (y + 1)) y)
      (2 * y / (rad y * rad (y + 1)) + 2) 1 = true := by
    intro hy
    have h := (List.all_eq_true.mp hall) y hy
    simp only [okPairs, Bool.and_eq_true] at h
    obtain ⟨⟨a, b⟩, c⟩ := h
    have e0 := okR_sound hM hMc hR3 (by omega : 0 < y) a
    have e1 := okR_sound hM hMc hR3 (by omega : 0 < y + 1) b
    rw [e0, e1] at c
    exact c
  have hQP : 0 < rad y * rad (y + 1) := Nat.mul_pos (rad_pos y) (rad_pos _)
  constructor
  · rintro ⟨h0, h1⟩
    have hb := benelux1_bound hxy h0 h1
    have hd := benelux1_dvd hxy h0 h1
    have hmem : y ∈ Ls := hcen y (by omega) hyN (by omega)
    have hl := unpack hmem
    obtain ⟨t, ht⟩ := hd
    have htR : t * (rad y * rad (y + 1)) = y - x := by rw [ht]; ring
    have ht1 : 1 ≤ t := by
      rcases Nat.eq_zero_or_pos t with h | h
      · rw [h] at htR; omega
      · exact h
    have htb : t ≤ 2 * y / (rad y * rad (y + 1)) := by
      rw [Nat.le_div_iff_mul_le hQP]; omega
    have key := loopT_sound _ _ _ hl t (by omega) (by omega)
    unfold pairTest at key
    rw [Bool.and_eq_true] at key
    obtain ⟨k1, _⟩ := key
    rw [Bool.or_eq_true] at k1
    have hP1 : isP1 (rad y) (rad (y + 1)) x y = true :=
      isP1_of_pair hx hxy (by omega) h0 h1
    rcases k1 with k1 | k1
    · have hA : (y - x).blt y = true := by rw [Nat.blt_eq]; omega
      rw [htR, show y - (y - x) = x by omega, hP1, hA] at k1
      simp at k1
    · rw [htR, show y - (y - x) = x by omega] at k1
      exact memP_sound k1
  · rintro ⟨h0, h1⟩
    have hb := benelux2_bound hxy h0 h1
    have hd := benelux2_dvd hxy h0 h1
    have hmem : y ∈ Ls := hcen y (by omega) hyN hb
    have hl := unpack hmem
    obtain ⟨t, ht⟩ := hd
    have htR : t * (rad y * rad (y + 1)) = x + y + 1 := by rw [mul_comm]; exact ht.symm
    have ht1 : 1 ≤ t := by
      rcases Nat.eq_zero_or_pos t with h | h
      · rw [h] at htR; omega
      · exact h
    have htb : t ≤ 2 * y / (rad y * rad (y + 1)) := by
      rw [Nat.le_div_iff_mul_le hQP]; omega
    have key := loopT_sound _ _ _ hl t (by omega) (by omega)
    unfold pairTest at key
    rw [Bool.and_eq_true] at key
    obtain ⟨_, k2⟩ := key
    rw [Bool.or_eq_true] at k2
    have hP2 : isP2 (rad y) (rad (y + 1)) x y = true :=
      isP2_of_pair hx hxy (by omega) h0 h1
    rcases k2 with k2 | k2
    · have hA : (y + 2).ble (x + y + 1) = true := by rw [Nat.ble_eq]; omega
      rw [htR, show x + y + 1 - y - 1 = x by omega, hP2, hA] at k2
      simp at k2
    · rw [htR, show x + y + 1 - y - 1 = x by omega] at k2
      exact memP_sound k2

/-- Facts about the prime-product `M` used by the certificates (as in `census_complete`). -/
theorem M_facts {Pl : List ℕ} {M Rb : ℕ}
    (hch : Pl.IsChain (· < ·)) (hpr : allPrime Pl = true) (hcov : cover Pl 0 Rb = true)
    (hMe : M = Pl.prod) : Squarefree M ∧ ∀ q, q.Prime → q < Rb → q ∣ M := by
  have hP := allPrime_sound Pl hpr
  have hC : ∀ q, q.Prime → q < Rb → q ∈ Pl := fun q hq hlt =>
    cover_sound Rb Pl 0 hcov q (Nat.zero_le _) (by omega) hq
  exact ⟨hMe ▸ sqf_prod Pl (List.isChain_iff_pairwise.mp hch) hP,
    fun q hq hlt => hMe ▸ List.dvd_prod (hC q hq hlt)⟩

/-! ## Converse: every listed pair is genuine -/

def pairValid (M R3 : ℕ) : ℕ × ℕ × ℕ → Bool
  | (k, x, y) =>
    Nat.ble 1 x && Nat.blt x y && okR M R3 x && okR M R3 y && okR M R3 (x + 1) && okR M R3 (y + 1) &&
      (bif Nat.beq k 1 then Nat.beq (bval M x) (bval M y) && Nat.beq (bval M (x + 1)) (bval M (y + 1))
       else Nat.beq (bval M x) (bval M (y + 1)) && Nat.beq (bval M (x + 1)) (bval M y))

theorem pairValid_sound {Rb M R3 : ℕ} (hM : Squarefree M) (hMc : ∀ q, q.Prime → q < Rb → q ∣ M)
    (hR3 : R3 ≤ Rb * Rb * Rb) {k x y : ℕ} (h : pairValid M R3 (k, x, y) = true) :
    (k = 1 → x.primeFactors = y.primeFactors ∧ (x + 1).primeFactors = (y + 1).primeFactors) ∧
    (k ≠ 1 → x.primeFactors = (y + 1).primeFactors ∧ (x + 1).primeFactors = y.primeFactors) := by
  simp only [pairValid, Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨hx, hxy⟩, o1⟩, o2⟩, o3⟩, o4⟩, hk⟩ := h
  have r1 := okR_sound hM hMc hR3 (by omega : 0 < x) o1
  have r2 := okR_sound hM hMc hR3 (by omega : 0 < y) o2
  have r3 := okR_sound hM hMc hR3 (by omega : 0 < x + 1) o3
  have r4 := okR_sound hM hMc hR3 (by omega : 0 < y + 1) o4
  have pf : ∀ a b : ℕ, rad a = rad b → a.primeFactors = b.primeFactors := fun a b hab => by
    rw [← primeFactors_rad a, ← primeFactors_rad b, hab]
  constructor
  · intro hk1
    subst hk1
    have hb : Nat.beq 1 1 = true := by decide
    simp only [hb, Bool.cond_true, Bool.and_eq_true, Nat.beq_eq] at hk
    exact ⟨pf _ _ (by rw [← r1, ← r2]; exact hk.1), pf _ _ (by rw [← r3, ← r4]; exact hk.2)⟩
  · intro hk1
    have : Nat.beq k 1 = false := by
      cases hb : Nat.beq k 1
      · rfl
      · exact absurd (Nat.beq_eq.mp hb) hk1
    simp only [this, Bool.cond_false, Bool.and_eq_true, Nat.beq_eq] at hk
    exact ⟨pf _ _ (by rw [← r1, ← r4]; exact hk.1), pf _ _ (by rw [← r3, ← r2]; exact hk.2)⟩

/-- The final statement: for `x < y ≤ N`, the pairs of either kind are exactly the listed ones. -/
theorem pairs_exact {Rb M R3 N : ℕ} {Ls : List ℕ} {Ps : List (ℕ × ℕ × ℕ)}
    (hM : Squarefree M) (hMc : ∀ q, q.Prime → q < Rb → q ∣ M) (hR3 : R3 ≤ Rb * Rb * Rb)
    (hL : N + 1 < 2 ^ 64)
    (hcen : ∀ y, 1 ≤ y → y ≤ N → rad y * rad (y + 1) ≤ 2 * y → y ∈ Ls)
    (hall : Ls.all (okPairs M R3 Ps) = true) (hvalid : Ps.all (pairValid M R3) = true) :
    ∀ x y, 1 ≤ x → x < y → y ≤ N →
      ((x.primeFactors = y.primeFactors ∧ (x + 1).primeFactors = (y + 1).primeFactors ↔
          (1, x, y) ∈ Ps) ∧
       (x.primeFactors = (y + 1).primeFactors ∧ (x + 1).primeFactors = y.primeFactors ↔
          (2, x, y) ∈ Ps)) := by
  intro x y hx hxy hyN
  have hc := pairs_complete hM hMc hR3 hL hcen hall x y hx hxy hyN
  refine ⟨⟨hc.1, fun hm => ?_⟩, ⟨hc.2, fun hm => ?_⟩⟩
  · exact (pairValid_sound hM hMc hR3 ((List.all_eq_true.mp hvalid) _ hm)).1 rfl
  · exact (pairValid_sound hM hMc hR3 ((List.all_eq_true.mp hvalid) _ hm)).2 (by norm_num)

end Erdos850Smart

#print axioms Erdos850Smart.pairs_complete
#print axioms Erdos850Smart.pairs_exact
