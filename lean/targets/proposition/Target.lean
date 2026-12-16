import Mathlib

def wishpool_target_prop : Prop :=
  let IsAffineLine : Set (ℝ × ℝ) → Prop := fun L =>
    ∃ a b c : ℝ, (a ≠ 0 ∨ b ≠ 0) ∧
      L = {p : ℝ × ℝ | a * p.1 + b * p.2 = c}
  let pointsOnLine : Finset (ℝ × ℝ) → Set (ℝ × ℝ) → ℕ := fun S L =>
    Set.ncard ((S : Set (ℝ × ℝ)) ∩ L)
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ S : Finset (ℝ × ℝ),
    N ≤ S.card →
    (∀ L : Set (ℝ × ℝ), IsAffineLine L → pointsOnLine S L ≤ 4) →
    (Set.ncard {L : Set (ℝ × ℝ) | IsAffineLine L ∧ pointsOnLine S L = 4} : ℝ) ≤
      ε * (S.card : ℝ) ^ 2
