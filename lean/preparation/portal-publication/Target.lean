import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (m delta : ℕ), 2 ≤ m →
    let lower : ℝ := 1 / (m : ℝ)
    let upper : ℝ := 1 - lower
    let entropyTerm : ℝ → ℝ := fun p => -(p * Real.log p)
    let mass (c : Fin delta → ℝ) (k : ℕ) : ℝ :=
      Finset.sum ((Finset.univ : Finset (Fin delta)).powersetCard k) fun selected =>
        Finset.prod selected (fun i => c i) *
          Finset.prod (Finset.univ \ selected) (fun i => 1 - c i)
    let configurationalEntropy (c : Fin delta → ℝ) : ℝ :=
      Finset.sum Finset.univ (fun i => entropyTerm (c i) + entropyTerm (1 - c i)) -
        Finset.sum (Finset.range (delta + 1)) (fun k => entropyTerm (mass c k))
    ∀ (lowerCount : ℕ),
      (lowerCount = delta / 2 ∨ lowerCount = (delta + 1) / 2) →
      let balanced : Fin delta → ℝ := fun i =>
        if i.val < lowerCount then lower else upper
      (∀ i, balanced i ∈ Set.Icc lower upper) ∧
        ∀ (c : Fin delta → ℝ), (∀ i, c i ∈ Set.Icc lower upper) →
          configurationalEntropy balanced ≤ configurationalEntropy c
