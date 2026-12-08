import Erdos850SmartLib

namespace Erdos850Smart

/-! ## Instance: N = 1000000 (Rb = 126, 30 primes, cost limit 300) -/

def Pl : List ℕ := [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97, 101, 103, 107, 109, 113]
def Ml : ℕ := 31610054640417607788145206291543662493274686990
def Rbn : ℕ := 126
def LLn : ℕ := 1000002
def Tn : ℕ → ℕ → Bool := tst Ml (126 * 126 * 126)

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

end Erdos850Smart
