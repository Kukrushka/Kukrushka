import BeneluxLib

/-!
# Verified census: every `y ≤ N` with `rad y * rad (y+1) ≤ 2 y` is in an explicit list

Certificate (kernel-checked, no native code):
* `walk` enumerates every `n ≤ N+1` with `rad n < Rb` (`walk_sound`), where `Rb² > 2 (N+1)`, so it
  contains every `n` with `rad(n)² ≤ 2n` (`census_candidate` says one of `y`, `y+1` is such an `n`).
* At each candidate `n` the kernel checks `okC` at `y = n` and `y = n - 1`: both `y` and `y+1` have an
  explicit squarefree divisor `bval`, and either `y` is in the list or `bval y * bval (y+1) > 2 y`.
  Since `bval ∣ rad`, then `rad y * rad (y+1) > 2 y`.
-/

namespace Erdos850Smart

theorem sqf_dvd_rad {b n : ℕ} (hb : Squarefree b) (hn : n ≠ 0) (h : b ∣ n) : b ∣ rad n := by
  apply sqf_dvd hb (rad_pos n).ne'
  intro p hp hpb
  have hpn : p ∈ n.primeFactors := Nat.mem_primeFactors.mpr ⟨hp, dvd_trans hpb h, hn⟩
  exact Finset.dvd_prod_of_mem _ hpn

def inL (Ls : List ℕ) (y : ℕ) : Bool := Ls.any (Nat.beq y)

theorem inL_sound {Ls : List ℕ} {y : ℕ} (h : inL Ls y = true) : y ∈ Ls := by
  unfold inL at h
  rw [List.any_eq_true] at h
  obtain ⟨a, ha, hb⟩ := h
  rw [Nat.beq_eq] at hb
  exact hb ▸ ha

def okC (M R3 : ℕ) (Ls : List ℕ) (y : ℕ) : Bool :=
  okN M R3 y && okN M R3 (y + 1) && (inL Ls y || Nat.blt (2 * y) (bval M y * bval M (y + 1)))

theorem okC_sound {Rb M R3 : ℕ} {Ls : List ℕ} (hM : Squarefree M)
    (hMc : ∀ q, q.Prime → q < Rb → q ∣ M) (hR3 : R3 ≤ Rb * Rb * Rb) {y : ℕ} (hy : 0 < y)
    (h : okC M R3 Ls y = true) : y ∈ Ls ∨ 2 * y < rad y * rad (y + 1) := by
  simp only [okC, Bool.and_eq_true, Bool.or_eq_true, Nat.blt_eq] at h
  obtain ⟨⟨o0, o1⟩, h2⟩ := h
  rcases h2 with h2 | h2
  · exact Or.inl (inL_sound h2)
  · right
    obtain ⟨s0, d0⟩ := okN_sound hM hMc hR3 hy o0
    obtain ⟨s1, d1⟩ := okN_sound hM hMc hR3 (by omega) o1
    have r0 : bval M y ≤ rad y := Nat.le_of_dvd (rad_pos y) (sqf_dvd_rad s0 (by omega) d0)
    have r1 : bval M (y + 1) ≤ rad (y + 1) :=
      Nat.le_of_dvd (rad_pos _) (sqf_dvd_rad s1 (by omega) d1)
    exact lt_of_lt_of_le h2 (Nat.mul_le_mul r0 r1)

def tstC (M R3 : ℕ) (Ls : List ℕ) (v r : ℕ) : Bool :=
  Nat.blt (2 * v) (r * r) || (okC M R3 Ls v && (Nat.ble v 1 || okC M R3 Ls (v - 1)))

theorem census_complete {Pl : List ℕ} {M Rb N : ℕ} {Ls : List ℕ}
    (hch : Pl.IsChain (· < ·)) (hpr : allPrime Pl = true) (hcov : cover Pl 0 Rb = true)
    (hMe : M = Pl.prod) (hR : 2 * (N + 1) < Rb * Rb) (hL : N + 1 < 2 ^ 64)
    (hw : walk Rb (N + 1) (tstC M (Rb * Rb * Rb) Ls) Pl 1 1 = true)
    {y : ℕ} (hy1 : 1 ≤ y) (hyN : y ≤ N) (h : rad y * rad (y + 1) ≤ 2 * y) : y ∈ Ls := by
  have hP := allPrime_sound Pl hpr
  have hC : ∀ q, q.Prime → q < Rb → q ∈ Pl := fun q hq hlt =>
    cover_sound Rb Pl 0 hcov q (Nat.zero_le _) (by omega) hq
  have hM : Squarefree M := hMe ▸ sqf_prod Pl (List.isChain_iff_pairwise.mp hch) hP
  have hMc : ∀ q, q.Prime → q < Rb → q ∣ M := fun q hq hlt => hMe ▸ List.dvd_prod (hC q hq hlt)
  have cand : ∀ n, 1 ≤ n → n ≤ N + 1 → rad n * rad n ≤ 2 * n →
      okC M (Rb * Rb * Rb) Ls n = true ∧ (n ≤ 1 ∨ okC M (Rb * Rb * Rb) Ls (n - 1) = true) := by
    intro n hn1 hnL hrn
    have hrad : rad n < Rb := by
      by_contra hge
      push Not at hge
      have := Nat.mul_le_mul hge hge
      omega
    have hq : ∀ q ∈ n.primeFactors, q ∈ Pl := fun q hqn =>
      hC q (Nat.prime_of_mem_primeFactors hqn) (lt_of_le_of_lt (le_rad hqn) hrad)
    have ht := walk_sound Rb (N + 1) _ hL Pl hch hP 1 1 (by norm_num) (by norm_num) hw n
      (by omega) hq (by omega) (by omega)
    simp only [one_mul] at ht
    simp only [tstC, Bool.or_eq_true, Bool.and_eq_true, Nat.blt_eq, Nat.ble_eq] at ht
    rcases ht with ht | ⟨t0, t1⟩
    · omega
    · exact ⟨t0, t1⟩
  rcases census_candidate h with hA | hB
  · obtain ⟨c0, _⟩ := cand y hy1 (by omega) hA
    rcases okC_sound hM hMc le_rfl (by omega) c0 with hin | hlt
    · exact hin
    · omega
  · obtain ⟨_, c1⟩ := cand (y + 1) (by omega) (by omega) hB
    rcases c1 with c1 | c1
    · omega
    · have c1' : okC M (Rb * Rb * Rb) Ls y = true := by simpa using c1
      rcases okC_sound hM hMc le_rfl (by omega) c1' with hin | hlt
      · exact hin
      · omega

end Erdos850Smart

#print axioms Erdos850Smart.census_complete
