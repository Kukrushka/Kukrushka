import Mathlib

/-!
# Erdős Problem 20 (sunflowers) from OpenAI's fixed-petal sunflower theorem

`OAIStatement` is the statement of `OAI.Combinatorics.Sunflower.erdosRadoSunflower`, copied verbatim
from `openai/math` `lean/ComparatorChallenges/Sunflower.lean` (commit 231fff3d), at universe 0.

`FC.f` and `FC.IsSunflower` are copied verbatim from google-deepmind/formal-conjectures
(`FormalConjectures/ErdosProblems/20.lean` and
`FormalConjecturesForMathlib/Combinatorics/SetFamily/Sunflower.lean`, commit 599cfdf),
where `erdos_20` is stated as `research open`.

Main result: `erdos_20_of_oai : OAIStatement → FC.Erdos20`. With OpenAI's proof of
`erdosRadoSunflower`, this closes the Formal Conjectures statement `Erdos20.erdos_20` as stated there.
-/

open scoped Classical

/-- The statement of OpenAI's `erdosRadoSunflower`, verbatim, universe 0. -/
def OAIStatement : Prop :=
  ∀ (r : ℕ) (_hr : 3 ≤ r),
    ∃ C : ℕ, 1 ≤ C ∧ ∀ (k : ℕ) (α : Type) (F : Finset (Finset α)),
      (∀ A ∈ F, A.card = k) → C ^ k < F.card →
      ∃ G ⊆ F, G.card = r ∧ ∃ K : Finset α,
        ∀ A ∈ G, ∀ B ∈ G, A ≠ B → A ∩ B = K

namespace FC

variable {α : Type*}

def IsSunflowerWithKernel (F : Set (Set α)) (S : Set α) : Prop :=
  F.Pairwise (fun A B => A ∩ B = S)

def IsSunflower (F : Set (Set α)) : Prop := ∃ S, IsSunflowerWithKernel F S

noncomputable def f (n k : ℕ) : ℕ :=
  sInf {m | ∀ {α : Type}, ∀ (F : Set (Set α)),
    ((∀ f ∈ F, f.ncard = n) ∧ m ≤ F.ncard) → ∃ S ⊆ F, S.ncard = k ∧ IsSunflower S}

/-- `Erdos20.erdos_20` from Formal Conjectures, verbatim. -/
def Erdos20 : Prop := ∃ (c : ℕ → ℕ), ∀ n k, n > 0 → f n k < (c k) ^ n

end FC

open FC

/-- If `M` is in the defining set, `f n k ≤ M`. -/
theorem f_le {n k M : ℕ}
    (h : ∀ {α : Type}, ∀ (F : Set (Set α)),
      ((∀ f ∈ F, f.ncard = n) ∧ M ≤ F.ncard) → ∃ S ⊆ F, S.ncard = k ∧ IsSunflower S) :
    f n k ≤ M :=
  Nat.sInf_le (fun {_} F hF => h F hF)

/-- Small petal numbers: `f n k ≤ 2` for `k ≤ 2`. -/
theorem f_le_two (n : ℕ) {k : ℕ} (hk : k ≤ 2) : f n k ≤ 2 := by
  apply f_le
  intro α F ⟨_, hF⟩
  have hfin : F.Finite := Set.finite_of_ncard_pos (by omega)
  interval_cases k
  · exact ⟨∅, Set.empty_subset _, Set.ncard_empty _, ⟨∅, by simp [IsSunflowerWithKernel]⟩⟩
  · obtain ⟨A, hA⟩ := Set.nonempty_of_ncard_ne_zero (s := F) (by omega)
    exact ⟨{A}, Set.singleton_subset_iff.mpr hA, Set.ncard_singleton A,
      ⟨∅, by simp [IsSunflowerWithKernel]⟩⟩
  · obtain ⟨A, B, hA, hB, hAB⟩ := Set.one_lt_ncard_iff hfin |>.mp (by omega)
    refine ⟨{A, B}, Set.insert_subset hA (Set.singleton_subset_iff.mpr hB),
      Set.ncard_pair hAB, ⟨A ∩ B, ?_⟩⟩
    intro X hX Y hY hXY
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hX hY
    rcases hX with rfl | rfl <;> rcases hY with rfl | rfl
    · exact absurd rfl hXY
    · rfl
    · exact Set.inter_comm _ _
    · exact absurd rfl hXY

/-- From the Finset statement: a finite family of `n`-sets with more than `C ^ n` members
contains a `k`-sunflower, in the Set formulation of Formal Conjectures. -/
theorem f_le_of_finset {n k C : ℕ} (hn : 0 < n)
    (H : ∀ (α : Type) (F : Finset (Finset α)),
      (∀ A ∈ F, A.card = n) → C ^ n < F.card →
      ∃ G ⊆ F, G.card = k ∧ ∃ K : Finset α, ∀ A ∈ G, ∀ B ∈ G, A ≠ B → A ∩ B = K) :
    f n k ≤ C ^ n + 1 := by
  apply f_le
  intro α F ⟨hcard, hF⟩
  have hFfin : F.Finite := Set.finite_of_ncard_pos (by omega)
  have hmem : ∀ A ∈ F, A.Finite := fun A hA =>
    Set.finite_of_ncard_pos (by rw [hcard A hA]; exact hn)
  -- the family as a `Finset (Finset α)`
  let toFs : Set α → Finset α := fun A => if h : A.Finite then h.toFinset else ∅
  have htoFs : ∀ A ∈ F, ((toFs A : Finset α) : Set α) = A := by
    intro A hA; simp [toFs, hmem A hA]
  have hinj : Set.InjOn toFs F := by
    intro A hA B hB h
    rw [← htoFs A hA, ← htoFs B hB, h]
  let G0 : Finset (Finset α) := hFfin.toFinset.image toFs
  have hG0card : G0.card = F.ncard := by
    rw [Finset.card_image_of_injOn (by simpa using hinj), Set.ncard_eq_toFinset_card F hFfin]
  have hG0mem : ∀ A ∈ G0, A.card = n := by
    intro A hA
    simp only [G0, Finset.mem_image, Set.Finite.mem_toFinset] at hA
    obtain ⟨B, hB, rfl⟩ := hA
    have e := Set.ncard_coe_finset (toFs B)
    rw [htoFs B hB] at e
    rw [← e, hcard B hB]
  obtain ⟨G, hGsub, hGcard, K, hK⟩ := H α G0 hG0mem (by rw [hG0card]; omega)
  have hGF : ∀ A ∈ G, (A : Set α) ∈ F := by
    intro A hA
    have := hGsub hA
    simp only [G0, Finset.mem_image, Set.Finite.mem_toFinset] at this
    obtain ⟨B, hB, rfl⟩ := this
    rwa [htoFs B hB]
  refine ⟨(fun A : Finset α => (A : Set α)) '' (G : Set (Finset α)), ?_, ?_, ⟨(K : Set α), ?_⟩⟩
  · rintro _ ⟨A, hA, rfl⟩; exact hGF A hA
  · rw [Set.ncard_image_of_injective _ Finset.coe_injective, Set.ncard_coe_finset, hGcard]
  · rintro _ ⟨A, hA, rfl⟩ _ ⟨B, hB, rfl⟩ hAB
    have hne : A ≠ B := fun h => hAB (by rw [h])
    simp only
    rw [← Finset.coe_inter, hK A hA B hB hne]

/-- **Erdős Problem 20, as stated in Formal Conjectures, follows from OpenAI's theorem.** -/
theorem erdos_20_of_oai (H : OAIStatement) : FC.Erdos20 := by
  classical
  let C : ℕ → ℕ := fun k => if h : 3 ≤ k then (H k h).choose else 1
  refine ⟨fun k => C k + 2, fun n k hn => ?_⟩
  show f n k < (C k + 2) ^ n
  by_cases hk : 3 ≤ k
  · have hC := (H k hk).choose_spec
    have hCk : C k = (H k hk).choose := by simp [C, hk]
    have h1 : f n k ≤ C k ^ n + 1 := by
      rw [hCk]; exact f_le_of_finset hn (fun α F h1 h2 => hC.2 n α F h1 h2)
    have h2 : C k ^ n < (C k + 1) ^ n := Nat.pow_lt_pow_left (by omega) (by omega)
    have h3 : (C k + 1) ^ n < (C k + 2) ^ n := Nat.pow_lt_pow_left (by omega) (by omega)
    omega
  · have h1 := f_le_two n (k := k) (by omega)
    have h2 : 3 ≤ (C k + 2) ^ n := by
      calc 3 ≤ C k + 2 := by simp [C, hk]
        _ = (C k + 2) ^ 1 := (pow_one _).symm
        _ ≤ (C k + 2) ^ n := Nat.pow_le_pow_right (by omega) hn
    omega

#print axioms erdos_20_of_oai
