import Mathlib

def MazorchukXuTarget.triangle (n : ℕ) : Finset (ℕ × ℕ) :=
  ((Finset.range (n + 1)).product (Finset.range (n + 1))).filter
    (fun p => p.1 ≤ p.2)

def MazorchukXuTarget.Star (Y : Finset (ℕ × ℕ)) : Prop :=
  ∀ (a b c d e f : ℕ), (a, b) ∈ Y → (c, d) ∈ Y → (e, f) ∈ Y →
    a ≤ c → c ≤ b → a ≤ e → e ≤ b → b ≤ d → b ≤ f →
      (max c e, max d f) ∈ Y ∧
        (b < min d f → (b + 1, min d f) ∈ Y)

def MazorchukXuTarget.firstColumnCard (Y : Finset (ℕ × ℕ)) : ℕ :=
  (Y.filter (fun p => p.1 = 0)).card

noncomputable def MazorchukXuTarget.family (n k : ℕ) : Finset (Finset (ℕ × ℕ)) := by
  classical
  exact (MazorchukXuTarget.triangle n).powerset.filter (fun Y => MazorchukXuTarget.Star Y ∧ MazorchukXuTarget.firstColumnCard Y = k)

noncomputable def MazorchukXuTarget.count (n k : ℕ) : ℕ := (MazorchukXuTarget.family n k).card

/-- The counting conjecture of Mazorchuk and Xu, §5.7. -/
def wishpool_target_prop : Prop :=
  ∀ i : ℕ, ∃ p : Polynomial ℚ,
    p.natDegree = 2 * i ∧ p.leadingCoeff = (i.factorial : ℚ)⁻¹ ∧
      ∀ n : ℕ, i ≤ n + 1 → p.eval (n : ℚ) = (MazorchukXuTarget.count n (n + 1 - i) : ℚ)
